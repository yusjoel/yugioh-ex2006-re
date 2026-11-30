# Saving extension: exact historical fullrollback definitions follow; new dispatch is below.
# -*- coding: ascii -*-
#@runtime Jython
# Fullrollback-only entry. No grant, commit, save or source mutation path.
import gc
import hashlib
import json
import os
import re
import traceback
try:
    (long,unicode,basestring)
except NameError:
    long,unicode,basestring=(int,str,str)

MANIFEST_NAME='f18-seg10-fullrollback-inputs-v1.json'
REVIEW_NAME='f18-seg10-fullrollback-implementation-review-v1.json'
FINAL_NAME='f18-seg10-fullrollback-final-v1.json'
FAILURE_NAME='f18-seg10-fullrollback-failure-v1.json'
PHASES=('before','R4-B1','ordinary-POST','restored')
COMPONENTS=('bundle','global-identities','explicit-edge','diagnostics')
OUTPUT_NAMES=set('f18-seg10-fullrollback-'+p+'-'+c+'-v1.json' for p in PHASES for c in COMPONENTS)|set((FINAL_NAME,FAILURE_NAME,'f18-seg10-fullrollback-USER-bindings-v1.json'))

def digest(raw):
    return hashlib.sha256(raw).hexdigest()


def sized_record(path):
    raw=open(path,'rb').read()
    return dict(path=os.path.relpath(path,ROOT).replace(os.sep,'/'),size=len(raw),sha256=digest(raw))


def checked(row):
    if type(row) is not dict or set(row)!=set(('path','size','sha256')):
        raise RuntimeError('Exact frozen record fields')
    if type(row['size']) not in (int,long) or row['size']<0 or re.match('^[0-9a-f]{64}$',row['sha256']) is None:
        raise RuntimeError('Strict frozen size/hash')
    path=os.path.realpath(os.path.join(ROOT,row['path']))
    if not path.startswith(ROOT+os.sep) or sized_record(path)!=row:
        raise RuntimeError('Frozen input record changed: '+row['path'])
    return path


def load(row):
    return json.loads(open(checked(row),'rb').read())


def code(row,name):
    scope={'__name__':name}
    exec(compile(open(checked(row),'rb').read(),row['path'],'exec'),scope)
    return scope


def dump(name,value):
    if name not in OUTPUT_NAMES or os.path.basename(name)!=name:
        raise RuntimeError('Exact immutable fullrollback output basename')
    fd=os.open(os.path.join(RUN,name),os.O_WRONLY|os.O_CREAT|os.O_EXCL,0o600)
    with os.fdopen(fd,'wb') as stream:
        stream.write((json.dumps(value,ensure_ascii=True,indent=2)+'\n').encode('ascii'))
        stream.flush();os.fsync(stream.fileno())


def profile():
    ns=code(INPUTS['collector'],'seg10_fullrollback_collector')
    counts=dict(functions=573,words=2986,slots=31192,equates=178,property_slots=30987,nullable_property_heads=9275,closure_seeds=31193)
    before=load(INPUTS['before']);props=load(before['instruction_properties_before'])
    static,dynamic=load(before['all_static_ids']),load(before['all_dynamic_ids'])
    contract=dict(schema='F18_READONLY_COLLECTOR_CONTRACT_V1',module_range=['0x080d5e84','0x080df368'],
        scope_counts=counts,equate_names=ROLES['equates'],global_counts=static['counts'],
        maximum_static_id=static['maximum_static_id'],properties_query_kind=props['query_kind'],
        tiny_query_kind=load(before['label_closure'])['query_kind'],nullable_defined_states=[load(INPUTS['defined_before'])])
    ns['configure_contract'](contract)
    ns['_configure_scope_checked'](ROLES['functions'],ROLES['words'],ROLES['slots'],ROLES['equates'],
        ROLES['property_slots'],ROLES['nullable_heads'],ROLES['closure_seeds'],static,dynamic)
    ns['bind_program'](currentProgram,toAddr)
    del before,props,static,dynamic
    gc.collect()
    return ns


def observe(phase,mutation_error=None,mutation=None):
    # No phase acceptance before all successful raw captures have been fsynced.
    captured={};errors={};diagnostics={}
    try:
        captured['bundle'],diagnostics=R4['raw_post_observation'](NS)
        dump('f18-seg10-fullrollback-'+phase+'-bundle-v1.json',captured['bundle'])
    except Exception:
        errors['bundle']=traceback.format_exc()
    try:
        captured['global-identities']=R4['full_id_observation'](NS)
        dump('f18-seg10-fullrollback-'+phase+'-global-identities-v1.json',captured['global-identities'])
    except Exception:
        errors['global-identities']=traceback.format_exc()
    try:
        captured['explicit-edge']=EDGE['capture_explicit_pointer_edge'](NS)
        dump('f18-seg10-fullrollback-'+phase+'-explicit-edge-v1.json',captured['explicit-edge'])
    except Exception:
        errors['explicit-edge']=traceback.format_exc()
    dump('f18-seg10-fullrollback-'+phase+'-diagnostics-v1.json',dict(
        phase=phase,raw_property_diagnostics=diagnostics,capture_errors=errors,
        mutation_error=mutation_error,mutation_result=mutation,
        transaction=R4['current_transaction'](currentProgram),persistent_apply_authorized=False,saved_apply=0))
    if errors:
        raise RuntimeError('Actual '+phase+' capture incomplete; retain every written observation: '+repr(errors))
    return captured,diagnostics


def release(captured):
    captured.clear();gc.collect()


def phase_properties(diagnostics,after):
    E('no requested Function missing',diagnostics['missing_Function_entries'],[])
    expected=load(INPUTS['defined_after' if after else 'defined_before'])
    E('exact defined nullable addresses',diagnostics['actual_defined_nullable_heads'],expected)
    nullable=set(row['address'] for row in ROLES['nullable_heads'])
    absent=sorted(nullable-set(expected))
    E('exact absent nullable addresses',diagnostics['actual_absent_property_requests'],absent)
    E('phase nullable count',len(expected),1040 if after else 45)
    E('phase absent count',len(absent),8235 if after else 9230)


def compare_before(actual):
    before=load(INPUTS['before'])
    for key,field in (('native','canonical'),('instruction_properties','instruction_properties_before'),('label_closure','label_closure')):
        expected=load(before[field]);E('full B0.'+key,actual['bundle'][key],expected);del expected
    E('B0 bundle status',actual['bundle']['status'],'F18_GENERIC_READONLY_NATIVE_BUNDLE_V1')
    E('B0 global count',actual['bundle']['function_count'],5415)
    E('full all84473 B0 identities/names',actual['global-identities'],load(INPUTS['B0_global']))
    E('full actual E1 before/restored',actual['explicit-edge'],load(INPUTS['E1_before']))


def compare_R4(actual):
    frozen=load(INPUTS['R4_B1'])
    E('entire admitted R4 actual B1 three trees',actual['bundle'],frozen)
    del frozen;gc.collect()
    expected=load(INPUTS['R4_global'])
    E('entire admitted R4 global IDs/names',actual['global-identities'],expected)
    protected=set(row['id'] for row in expected['named_symbols'])
    if len(protected)!=84613:
        raise RuntimeError('Full admitted B1 must contain84613 distinct identities')
    del expected;gc.collect()
    E('actual R4 B1 E1 admitted noninterference bridge',actual['explicit-edge'],load(INPUTS['E1_before']))
    E('actual B1 Properties complete rows',len(actual['bundle']['instruction_properties']['rows']),59083)
    return protected


def live_namespace_preflight(primitive):
    if long(NS['global_ns'].getID())!=0:
        raise RuntimeError('Actual Global namespace0 required')
    wanted=dict((row['name_after'],int(row['address'],16)) for row in primitive['primary_changes'])
    for row in primitive['FUNC_RENAME']:
        if row['after_name'] in wanted:
            raise RuntimeError('Approved names must be unique')
        wanted[row['after_name']]=int(row['address'],16)
    if len(wanted)!=125:
        raise RuntimeError('Exact125 approved after-names')
    iterator=NS['symbols'].getAllSymbols(True)
    while iterator.hasNext():
        item=iterator.next()
        if unicode(item.getName()) in wanted or unicode(item.getName(True)) in wanted:
            raise RuntimeError('Actual API after-name collision: '+unicode(item.getName(True)))


def actual_USER_bindings(protected):
    names=MODEL_INPUTS['unknown_USER_labels']
    if len(names)!=120:
        raise RuntimeError('Exact120 model USER labels')
    binding={};ids=[]
    for address,name in names.items():
        at=toAddr(int(address,16));symbol=NS['symbols'].getPrimarySymbol(at)
        if symbol is None:
            raise RuntimeError('Actual final USER primary missing')
        identity=symbol.getID()
        if type(identity) not in (int,long) or type(identity) is bool or not 0<identity<2**63:
            raise RuntimeError('Actual USER identity strict int/long excluding bool')
        row=NS['symbol_row'](symbol)
        E('actual USER name/type/source/namespace',[row['name'],row['qualified_name'],row['type'],row['source'],row['namespace_id'],row['primary']],
          [name,name,'Label','USER_DEFINED',0,True])
        E('actual whole singleton USER bag',[NS['symbol_row'](item) for item in NS['symbols'].getSymbols(at)],[row])
        ids.append(long(identity));binding['DYNAMIC_USER_ID:'+name]=long(identity)
    if len(set(ids))!=120 or set(ids)&protected:
        raise RuntimeError('120 actual USER IDs must be distinct and disjoint complete84613 B1 IDs')
    dump('f18-seg10-fullrollback-USER-bindings-v1.json',dict(bindings=binding,
        actual_count=120,disjoint_complete_B1_count=84613,no_maximum_or_contiguity_assumed=True))
    return binding


def bind_expected(value,binding,field=None):
    if isinstance(value,basestring) and value.startswith('DYNAMIC_USER_ID:'):
        if field not in ('id','target_primary_id') or value not in binding:
            raise RuntimeError('Unknown/misplaced reviewed identity token')
        return binding[value]
    if type(value) is dict:
        for key in list(value):value[key]=bind_expected(value[key],binding,key)
    elif type(value) is list:
        for index in range(len(value)):value[index]=bind_expected(value[index],binding,None)
    return value


def final_global(expected):
    rows=expected['named_symbols'];identities=[row['id'] for row in rows]
    if any(type(x) not in (int,long) or type(x) is bool or not 0<x<2**63 for x in identities) or len(set(identities))!=len(identities):
        raise RuntimeError('Complete bound global IDs strict and unique')
    rows.sort(key=lambda row:row['id'])
    static=[];dynamic=[]
    for row in rows:
        out=dict((key,row[key]) for key in ('id','address','type','source','dynamic','namespace_id'))
        if row['dynamic'] is True:dynamic.append(out)
        elif row['dynamic'] is False:
            out.update(name=row['name'],qualified_name=row['qualified_name']);static.append(out)
        else:raise RuntimeError('Global dynamic flag must be boolean')
    E('complete bound static count',len(static),expected['counts']['static'])
    E('complete bound dynamic count',len(dynamic),expected['counts']['dynamic'])
    E('complete bound iterated count',len(rows),expected['counts']['iterated'])
    expected['rows']=static;expected['dynamic_rows']=dynamic
    return expected


def compare_final(actual,binding):
    for key in ('native','instruction_properties','label_closure'):
        expected=bind_expected(load(MANIFEST['expected'][key]),binding)
        E('whole final expected.'+key,actual['bundle'][key],expected)
        del expected;del actual['bundle'][key];gc.collect()
    expected=bind_expected(load(MANIFEST['expected']['explicit_typed_pointer_edge']),binding)
    E('whole final expected.E1',actual['explicit-edge'],expected);del expected
    expected=final_global(bind_expected(load(MANIFEST['expected']['global_names']),binding))
    E('whole final expected global static/dynamic/names',actual['global-identities'],expected)
    del expected;gc.collect()


def run_fullrollback(script):
    actual,diagnostics=observe('before')
    phase_properties(diagnostics,False);compare_before(actual)
    old_ids=set(row['id'] for row in actual['global-identities']['named_symbols'])
    if len(old_ids)!=84473:raise RuntimeError('Exact complete original84473 IDs')
    release(actual)
    if R4['current_transaction'](currentProgram) is None:
        raise RuntimeError('Managed Script transaction expected')
    script.end(False)
    E('managed transaction fully ended',R4['current_transaction'](currentProgram),None)
    # A second full prestate read after ending managed transaction cannot mutate anything.
    again,diag=R4['raw_post_observation'](NS)
    before=load(INPUTS['before'])
    for key,field in (('native','canonical'),('instruction_properties','instruction_properties_before'),('label_closure','label_closure')):
        E('managed-end B0.'+key,again[key],load(before[field]))
        del again[key];gc.collect()
    E('managed-end all B0 names/IDs',R4['full_id_observation'](NS),load(INPUTS['B0_global']))
    E('managed-end live E1',EDGE['capture_explicit_pointer_edge'](NS),load(INPUTS['E1_before']))
    del again,before;gc.collect()
    tx=currentProgram.startTransaction('F18-Seg-10 readonly fullrollback R4 then ordinary')
    primary_error=None;restored_error=None;ordinary_counts=None
    try:
        if R4['current_transaction'](currentProgram) is None:raise RuntimeError('Owned transaction inactive')
        mutation=None;error=None
        try:mutation=R4['mutate_exact_r4'](NS,OPERATION,monitor)
        except Exception:error=traceback.format_exc()
        actual,diagnostics=observe('R4-B1',error,mutation)
        if error is not None:raise RuntimeError(error)
        phase_properties(diagnostics,True)
        protected=compare_R4(actual)
        automatic=protected-old_ids
        if len(automatic)!=140 or not old_ids<=protected:raise RuntimeError('Exact admitted R4new140, all old IDs retained')
        B1_native=actual['bundle']['native'];del actual['bundle']['native'];release(actual)
        live_namespace_preflight(PRIMITIVE)
        error=None;ordinary_result=None
        ordinary_api=dict(NS)
        ordinary_api['address_state']=NS['native_state']
        try:ordinary_result=ORDINARY['apply_ordinary'](ordinary_api,PRIMITIVE,B1_native,old_ids,automatic)
        except Exception:error=traceback.format_exc()
        for key in ('EFFECTIVE_BEFORE_STATES','EFFECTIVE_BEFORE_FUNCTIONS'):
            if key in ORDINARY:ORDINARY[key].clear()
        del B1_native;gc.collect()
        actual,diagnostics=observe('ordinary-POST',error)
        if error is not None:raise RuntimeError(error)
        phase_properties(diagnostics,True)
        bindings=actual_USER_bindings(protected)
        compare_final(actual,bindings)
        ordinary_counts=ordinary_result['counts'];release(actual)
    except Exception:
        primary_error=traceback.format_exc()
    finally:
        try:
            currentProgram.endTransaction(tx,False)
            E('owned transaction ended with rollback',R4['current_transaction'](currentProgram),None)
        except Exception:restored_error=traceback.format_exc()
        try:
            restored,diag=observe('restored',primary_error)
            phase_properties(diag,False);compare_before(restored);release(restored)
            NS['capture_before_inventory']()
        except Exception:
            restored_error=(restored_error or '')+'\n'+traceback.format_exc()
    if primary_error or restored_error:
        raise RuntimeError('Fullrollback rejected. primary='+str(primary_error)+' restore='+str(restored_error))
    return dict(status='ROOT_F18_SEG10_FULLROLLBACK_COMPLETE_NO_SAVE',mode='fullrollback',
        complete_B0_compared=True,complete_B1_compared_before_ordinary=True,
        complete_ordinary_POST_5_models_compared=True,actual_USERs=120,
        forced_ownedFalse_rollback=True,complete_B0_and_E1_and_all84473_names_IDs_restored=True,
        ordinary_counts=ordinary_counts,transaction_committed=False,saved_apply=0,
        persistent_apply_authorized=False,source_execution_authorized=False)



# Saving extension begins here; every function above is the exact historical core.
SAVE_INPUTS_NAME='f18-seg10-save-inputs-v2.json'
SAVE_REVIEW_NAME='f18-seg10-save-extension-implementation-review-v2.json'
GRANT_NAME='root-f18-seg10-implementation-gate-v2.json'
ATTEMPT_NAME='f18-seg10-apply-once-v2.json'
CLAIM_NAME='f18-seg10-script-apply-claim-v2.json'
APPLY_NAME='f18-seg10-apply-v2.json'
BINDINGS_NAME='f18-seg10-apply-USER-bindings-v2.json'
VERIFIED_NAME='f18-seg10-apply-post-verified-v2.json'
CHECK_NAME='f18-seg10-persisted-check-v2.json'
SAVE_DB_NAME='f18-seg10-db-after-apply-v2.json'
EXTRA_NAMES=set((CLAIM_NAME,APPLY_NAME,VERIFIED_NAME,CHECK_NAME,'f18-seg10-apply-failure-v2.json'))


def strict_int(value,wanted=None,minimum=0):
    return type(value) in (int,long) and minimum<=value<2**63 and (wanted is None or value==wanted)


def hex64(value):
    return isinstance(value,basestring) and re.match('^[0-9a-f]{64}$',value) is not None


def named_record(name):
    path=os.path.join(RUN,name)
    if os.path.basename(name)!=name or not os.path.isfile(path):raise RuntimeError('Missing exact persistent artifact: '+name)
    return sized_record(path)


def read_named(name):return load(named_record(name))


def ext_write(name,value):
    mapped=set(n.replace('f18-seg10-fullrollback-','f18-seg10-'+MODE+'-').replace('-v1.json','-v2.json') for n in OUTPUT_NAMES)
    if name not in EXTRA_NAMES|mapped or os.path.basename(name)!=name:
        raise RuntimeError('Exact extension output basename whitelist')
    fd=os.open(os.path.join(RUN,name),os.O_WRONLY|os.O_CREAT|os.O_EXCL,0o600)
    with os.fdopen(fd,'wb') as stream:
        stream.write((json.dumps(value,ensure_ascii=True,indent=2)+'\n').encode('ascii'))
        stream.flush();os.fsync(stream.fileno())
    return named_record(name)


# Only the output-name receiver changes. Historical observation/core functions remain exact.
legacy_dump=dump

def mapped_dump(name,value):
    if name not in OUTPUT_NAMES:raise RuntimeError('Unexpected historical logical output name')
    return ext_write(name.replace('f18-seg10-fullrollback-','f18-seg10-'+MODE+'-').replace('-v1.json','-v2.json'),value)

dump=mapped_dump


def save_bindings():
    return dict(manifest=MANIFEST_RECORD,script=INPUTS['script'],source_snapshot=INPUTS['snapshot'],
        implementation_review=REVIEW_RECORD,fullrollback_review=INPUTS['fullrollback_review'],
        historical_final=INPUTS['historical_final'],historical_physical=INPUTS['historical_physical'],
        model_inputs=INPUTS['model_inputs'],model_review=INPUTS['model_review'],
        semantic_review=INPUTS['semantic_review'],primitive=INPUTS['primitive'],firststage=INPUTS['firststage'],
        roles=INPUTS['roles'],E1_review=INPUTS['E1_review'],contract=INPUTS['save_contract'])


def validate_grant(path,sha):
    if os.path.realpath(path)!=os.path.join(RUN,GRANT_NAME) or not hex64(sha):raise RuntimeError('Exact grant path/hash')
    row=named_record(GRANT_NAME)
    if row['sha256']!=sha:raise RuntimeError('Grant CLI SHA mismatch')
    grant=load(row)
    expected_keys=set(('schema','status','segment','authorized_mode','apply_authorized','max_saved_apply',
                       'already_saved_apply','evidence_version','gate_nonce','bindings'))
    if type(grant) is not dict or set(grant)!=expected_keys:raise RuntimeError('Exact grant schema')
    E('grant constants',[grant['schema'],grant['status'],grant['segment'],grant['authorized_mode'],grant['apply_authorized']],
      ['F18_SEG10_ROOT_ONCE_SAVE_GATE_V2','ROOT_F18_SEG10_SAVE_GATE_PASS','F18-Seg-10','apply',True])
    if not strict_int(grant['max_saved_apply'],1) or not strict_int(grant['already_saved_apply'],0) or not strict_int(grant['evidence_version'],2) or not hex64(grant['gate_nonce']):
        raise RuntimeError('Grant strict once-only integer/nonce boundary')
    E('all current grant record bindings',grant['bindings'],save_bindings())
    contract=load(INPUTS['save_contract'])
    E('once-save contract',contract,dict(schema='F18_SEG10_ROOT_ONCE_SAVE_CONTRACT_V2',segment='F18-Seg-10',
        evidence_version=2,max_saved_apply=1,already_saved_apply=0,atomic_claim_required=True,retry_after_claim_allowed=False))
    return dict(grant=grant,grant_record=row,gate_nonce=grant['gate_nonce'])


def attempt_payload(auth,status):
    return dict(status=status,segment='F18-Seg-10',evidence_version=2,
        grant_sha256=auth['grant_record']['sha256'],gate_nonce=auth['gate_nonce'],
        script_sha256=INPUTS['script']['sha256'],save_inputs_sha256=MANIFEST_RECORD['sha256'])


def validate_attempt(auth):E('exact Root attempt',read_named(ATTEMPT_NAME),attempt_payload(auth,'ROOT_APPLY_ATTEMPT_STARTED'))


def validate_claim(auth):
    row=named_record(CLAIM_NAME);E('exact atomic claim',load(row),attempt_payload(auth,'CLAIMED_BEFORE_MUTATION'));return row


def consume_apply(auth):
    validate_attempt(auth)
    for name in (CLAIM_NAME,APPLY_NAME,BINDINGS_NAME,VERIFIED_NAME,CHECK_NAME):
        if os.path.exists(os.path.join(RUN,name)):raise RuntimeError('Persistent attempt already claimed or executed: '+name)
    return ext_write(CLAIM_NAME,attempt_payload(auth,'CLAIMED_BEFORE_MUTATION'))


def validated_saved_bindings(row):
    if row['path']!='output/refine-run-20261128-f18/'+BINDINGS_NAME:raise RuntimeError('Exact apply binding artifact')
    doc=load(row)
    E('binding record schema',sorted(doc),sorted(['bindings','actual_count','disjoint_complete_B1_count','no_maximum_or_contiguity_assumed']))
    if not strict_int(doc['actual_count'],120) or not strict_int(doc['disjoint_complete_B1_count'],84613) or doc['no_maximum_or_contiguity_assumed'] is not True:
        raise RuntimeError('Actual saved binding profile')
    binding=doc['bindings'];wanted=set('DYNAMIC_USER_ID:'+x for x in MODEL_INPUTS['unknown_USER_labels'].values())
    if type(binding) is not dict or set(binding)!=wanted:raise RuntimeError('Exact120 approved saved token names')
    ids=list(binding.values())
    if any(not strict_int(x,minimum=1) for x in ids) or len(set(ids))!=120:raise RuntimeError('Strict distinct saved IDs')
    frozen=load(INPUTS['R4_global']);protected=set(x['id'] for x in frozen['named_symbols']);del frozen;gc.collect()
    if len(protected)!=84613 or set(ids)&protected:raise RuntimeError('Saved USER IDs overlap admitted B1')
    return binding


def validate_apply_receipt(auth,claim):
    row=named_record(APPLY_NAME);doc=load(row)
    keys=set(('schema','status','mode','evidence_version','saved_apply_count','semantic_actions_applied','post_verified',
        'post_pass','transaction_committed','end_transaction_return','grant','gate_nonce','claim','bindings',
        'USER_bindings','post_verified_record','counts','owned_transaction_id','txn_before_managed_end',
        'txn_after_managed_end','txn_after_own_start','txn_before_own_end','txn_after_own_end'))
    if set(doc)!=keys:raise RuntimeError('Exact successful apply receipt schema')
    E('apply receipt constants',[doc['schema'],doc['status'],doc['mode']],['F18_SEG10_SINGLE_SAVED_APPLY_RECEIPT_V2','PASS','apply'])
    if not strict_int(doc['evidence_version'],2) or not strict_int(doc['saved_apply_count'],1) or not strict_int(doc['owned_transaction_id']):raise RuntimeError('Strict apply counters/transaction ID')
    for key in ('semantic_actions_applied','post_verified','post_pass','transaction_committed','end_transaction_return'):
        if doc[key] is not True:raise RuntimeError('Successful apply control must be true: '+key)
    E('apply authorization bindings',doc['bindings'],save_bindings())
    E('apply grant/claim',[doc['grant'],doc['gate_nonce'],doc['claim']],[auth['grant_record'],auth['gate_nonce'],claim])
    E('apply counts',doc['counts'],ORDINARY['EXPECTED_ORDINARY_COUNTS'])
    if doc['txn_before_managed_end'] is None or doc['txn_after_managed_end'] is not None or doc['txn_after_own_start'] is None or doc['txn_after_own_end'] is not None:
        raise RuntimeError('Apply transaction ownership boundaries')
    E('owned transaction unchanged until commit',doc['txn_before_own_end'],doc['txn_after_own_start'])
    E('apply USER binding row',doc['USER_bindings'],named_record(BINDINGS_NAME))
    verified=load(doc['post_verified_record'])
    E('precommit proof binding',[verified['status'],verified['grant'],verified['claim'],verified['USER_bindings'],verified['expected5']],
      ['PASS',auth['grant_record'],claim,doc['USER_bindings'],MANIFEST['expected']])
    validated_saved_bindings(doc['USER_bindings'])
    return row,doc


def prepare_B0_apply(script):
    actual,diagnostics=observe('before');phase_properties(diagnostics,False);compare_before(actual)
    old_ids=set(row['id'] for row in actual['global-identities']['named_symbols'])
    if len(old_ids)!=84473:raise RuntimeError('Exact original84473 identities')
    release(actual)
    before_managed=R4['current_transaction'](currentProgram)
    if before_managed is None:raise RuntimeError('Managed Script transaction expected')
    script.end(False);E('managed transaction ended',R4['current_transaction'](currentProgram),None)
    again,diag=R4['raw_post_observation'](NS);before=load(INPUTS['before'])
    for key,field in (('native','canonical'),('instruction_properties','instruction_properties_before'),('label_closure','label_closure')):
        E('managed-end B0.'+key,again[key],load(before[field]));del again[key];gc.collect()
    E('managed-end complete IDs/names',R4['full_id_observation'](NS),load(INPUTS['B0_global']))
    E('managed-end E1',EDGE['capture_explicit_pointer_edge'](NS),load(INPUTS['E1_before']))
    del again,before;gc.collect()
    return old_ids,before_managed


def run_apply(script,auth):
    claim=consume_apply(auth)
    old_ids,before_managed=prepare_B0_apply(script)
    tx=currentProgram.startTransaction('F18-Seg-10 grant-bound once-only apply')
    owned=True;committed=False;mutation_error=None
    try:
        after_start=R4['current_transaction'](currentProgram)
        if after_start is None:raise RuntimeError('Owned transaction inactive')
        mutation=None;error=None
        try:mutation=R4['mutate_exact_r4'](NS,OPERATION,monitor)
        except Exception:error=traceback.format_exc()
        actual,diag=observe('R4-B1',error,mutation)
        if error is not None:raise RuntimeError(error)
        phase_properties(diag,True);protected=compare_R4(actual)
        automatic=protected-old_ids
        if len(automatic)!=140 or not old_ids<=protected:raise RuntimeError('Actual R4new140 and complete old identities')
        B1_native=actual['bundle']['native'];del actual['bundle']['native'];release(actual)
        live_namespace_preflight(PRIMITIVE);ordinary_api=dict(NS);ordinary_api['address_state']=NS['native_state']
        error=None;ordinary_result=None
        try:ordinary_result=ORDINARY['apply_ordinary'](ordinary_api,PRIMITIVE,B1_native,old_ids,automatic)
        except Exception:error=traceback.format_exc()
        for key in ('EFFECTIVE_BEFORE_STATES','EFFECTIVE_BEFORE_FUNCTIONS'):
            if key in ORDINARY:ORDINARY[key].clear()
        del B1_native;gc.collect()
        actual,diag=observe('ordinary-POST',error)
        if error is not None:raise RuntimeError(error)
        phase_properties(diag,True);binding=actual_USER_bindings(protected)
        compare_final(actual,binding);release(actual)
        binding_row=named_record(BINDINGS_NAME);validated_saved_bindings(binding_row)
        E('ordinary counters',ordinary_result['counts'],ORDINARY['EXPECTED_ORDINARY_COUNTS'])
        before_end=R4['current_transaction'](currentProgram);E('owned transaction before commit',before_end,after_start)
        # Re-read every internal grant binding and Root attempt immediately before the sole commit.
        validate_grant(GRANT_PATH,GRANT_SHA);validate_attempt(auth);E('same consumed claim',validate_claim(auth),claim)
        verified=ext_write(VERIFIED_NAME,dict(status='PASS',grant=auth['grant_record'],claim=claim,
            USER_bindings=binding_row,expected5=MANIFEST['expected'],counts=ordinary_result['counts']))
        end_return=bool(currentProgram.endTransaction(tx,True))
        owned=False
        if end_return is not True:raise RuntimeError('Owned apply did not commit')
        committed=True;after_end=R4['current_transaction'](currentProgram)
        E('owned transaction ended after commit',after_end,None)
        receipt=dict(schema='F18_SEG10_SINGLE_SAVED_APPLY_RECEIPT_V2',status='PASS',mode='apply',evidence_version=2,
            saved_apply_count=1,semantic_actions_applied=True,post_verified=True,post_pass=True,
            transaction_committed=True,end_transaction_return=True,grant=auth['grant_record'],gate_nonce=auth['gate_nonce'],
            claim=claim,bindings=save_bindings(),USER_bindings=binding_row,post_verified_record=verified,
            counts=ordinary_result['counts'],owned_transaction_id=long(tx),txn_before_managed_end=before_managed,
            txn_after_managed_end=None,txn_after_own_start=after_start,txn_before_own_end=before_end,txn_after_own_end=after_end)
        ext_write(APPLY_NAME,receipt)
        return receipt
    except Exception:
        mutation_error=traceback.format_exc()
        if owned:
            try:
                currentProgram.endTransaction(tx,False);owned=False
                E('failed apply ownedFalse',R4['current_transaction'](currentProgram),None)
                restored,diag=observe('restored',mutation_error);phase_properties(diag,False);compare_before(restored);release(restored)
                NS['capture_before_inventory']()
            except Exception:mutation_error+='\nRESTORE_ERROR\n'+traceback.format_exc()
        ext_write('f18-seg10-apply-failure-v2.json',dict(status='FAIL',error=mutation_error,
            transaction_committed=committed,claim=claim,grant=auth['grant_record'],saved_apply_count=1 if committed else 0))
        raise


def validate_saved_DB(row,apply_row,receipt):
    doc=load(row)
    E('saved DB manifest status',doc['status'],'ACTUAL_DB15_CAPTURED_PENDING_FRESH_CHECK')
    if doc['source']!='ghidra/Yu-Gi-Oh WCT 2006.rep' or not strict_int(doc['file_count'],15) or not strict_int(doc['saved_apply_count'],1):raise RuntimeError('Exact saved DB15 scope')
    E('saved DB bound apply state',[doc['script'],doc['source_snapshot'],doc['apply_receipt'],doc['bindings']],
      [INPUTS['script'],INPUTS['snapshot'],apply_row,receipt['USER_bindings']])
    files=doc['files']
    if type(files) is not list or len(files)!=15 or len(set(x['path'] for x in files))!=15:raise RuntimeError('Complete saved DB15 list')
    base=os.path.join(ROOT,'ghidra','Yu-Gi-Oh WCT 2006.rep');actual=[]
    for directory,subdirs,names in os.walk(base):
        for name in names:
            path=os.path.join(directory,name);raw=open(path,'rb').read()
            actual.append(dict(path=os.path.relpath(path,base).replace(os.sep,'/'),size=len(raw),sha256=digest(raw)))
    E('entire actual saved DB file tree',sorted(actual,key=lambda x:x['path']),files)


def run_saved_check(auth,saved_DB_row):
    validate_attempt(auth);claim=validate_claim(auth);apply_row,receipt=validate_apply_receipt(auth,claim)
    validate_saved_DB(saved_DB_row,apply_row,receipt)
    actual,diag=observe('ordinary-POST');phase_properties(diag,True)
    binding=validated_saved_bindings(receipt['USER_bindings'])
    # Never call actual_USER_bindings in check mode: IDs come only from the committed receipt.
    compare_final(actual,binding);release(actual)
    validate_saved_DB(saved_DB_row,apply_row,receipt)
    result=dict(status='PASS',mode='check',evidence_version=2,saved_apply_count=1,
        semantic_actions_applied=False,post_verified=True,grant=auth['grant_record'],claim=claim,
        apply_receipt=apply_row,USER_bindings=receipt['USER_bindings'],saved_DB15=saved_DB_row,
        bindings=save_bindings(),expected5=MANIFEST['expected'])
    ext_write(CHECK_NAME,result);return result


args=list(getScriptArgs())
if len(args) not in (5,7,9) or args[0] not in ('fullrollback','apply','check'):
    raise RuntimeError('Exact fullrollback/apply/check extension CLI')
MODE=args[0]
if len(args)!={'fullrollback':5,'apply':7,'check':9}[MODE]:raise RuntimeError('Exact mode argument count')
if any(not hex64(args[i]) for i in range(2,len(args),2)):raise RuntimeError('Strict CLI SHA values')
manifest_path=os.path.realpath(args[1]);review_path=os.path.realpath(args[3]);RUN=os.path.dirname(manifest_path);ROOT=os.path.realpath(os.path.join(RUN,'..','..'))
if os.path.basename(manifest_path)!=SAVE_INPUTS_NAME or os.path.basename(review_path)!=SAVE_REVIEW_NAME or os.path.dirname(review_path)!=RUN:raise RuntimeError('Exact save extension input paths')
raw=open(manifest_path,'rb').read()
if digest(raw)!=args[2]:raise RuntimeError('Save inputs SHA mismatch')
MANIFEST=json.loads(raw);INPUTS=MANIFEST['records'];MANIFEST_RECORD=sized_record(manifest_path)
rr=open(review_path,'rb').read()
if digest(rr)!=args[4]:raise RuntimeError('Save extension review SHA mismatch')
REVIEW_RECORD=sized_record(review_path);review=json.loads(rr)
if review['status']!='PASS' or type(review['finding_count']) is not int or review['finding_count']!=0 or review['save_extension_implementation_pass'] is not True or review['fullrollback_core_bytes_unchanged'] is not True or review['persistent_apply_authorized'] is not False:raise RuntimeError('Actual extension/core inheritance review required')
if review['current_save_inputs']!=MANIFEST_RECORD or review['current_script']!=INPUTS['script'] or review['current_historical_script']!=INPUTS['historical_script_copy']:raise RuntimeError('Exact reviewed extension identities')
if MANIFEST['schema']!='ROOT_F18_SEG10_SAVE_EXTENSION_INPUTS_V2' or MANIFEST['saved_apply']!=0 or MANIFEST['persistent_apply_authorized'] is not False:raise RuntimeError('Exact preparation-only save inputs')
for row in INPUTS.values():checked(row)
for row in MANIFEST['expected'].values():checked(row)
actual_source=os.path.realpath(str(getSourceFile().getAbsolutePath()))
if actual_source!=checked(INPUTS['script']):raise RuntimeError('Actual executing Script identity mismatch')
MODEL_INPUTS=load(INPUTS['model_inputs']);quality=load(INPUTS['model_review'])
if quality['status']!='PASS' or type(quality['finding_count']) is not int or quality['finding_count']!=0 or quality['full_model_review_pass'] is not True or quality['current_model_inputs']!=INPUTS['model_inputs'] or quality['current_expected']!=MANIFEST['expected']:raise RuntimeError('Independent actual model5 PASS required')
for actual_key,model_key in (('semantic_review','semantic_review'),('primitive','primitive'),('firststage','firststage'),('before','before'),('R4_review','R4_actual_review'),('R4_B1','R4_B1'),('R4_global','R4_global'),('E1_review','E1_review'),('E1_before','E1_actual_before')):
    if INPUTS[actual_key]!=MODEL_INPUTS['records'][model_key]:raise RuntimeError('Frozen model role mismatch')
semantic=load(INPUTS['semantic_review'])
if semantic['status']!='PASS' or type(semantic['finding_count']) is not int or semantic['finding_count']!=0 or semantic['semantic_pass'] is not True:raise RuntimeError('Actual semantic quality PASS required')
final_review=load(INPUTS['fullrollback_review'])
if final_review['status']!='PASS' or type(final_review['finding_count']) is not int or final_review['finding_count']!=0 or final_review['final_fullrollback_pass'] is not True or final_review['persistent_apply_authorized'] is not False or not strict_int(final_review['saved_apply_count'],0):raise RuntimeError('Actual no-save complete rehearsal review required')
if final_review['current_fullrollback_final']!=INPUTS['historical_final'] or final_review['current_fullrollback_physical']!=INPUTS['historical_physical']:raise RuntimeError('No-save review must bind actual whole rehearsal')
legacy_final=load(INPUTS['historical_final'])
if legacy_final['forced_ownedFalse_rollback'] is not True or legacy_final['complete_B0_and_E1_and_all84473_names_IDs_restored'] is not True or legacy_final['saved_apply']!=0 or legacy_final['transaction_committed'] is not False:raise RuntimeError('Historical core rehearsal must be actual complete rollback')
R4=code(INPUTS['R4_kernel'],'seg10_saved_R4');E=R4['exact']
ROLES=dict((key,load(row)) for key,row in MANIFEST['roles'].items());OPERATION=load(INPUTS['operation']);R4['operation_catalog'](OPERATION)
NS=profile();ORDINARY=code(INPUTS['ordinary_kernel'],'seg10_saved_ordinary');EDGE=code(INPUTS['E1_getter'],'seg10_saved_E1');PRIMITIVE=load(INPUTS['primitive'])
for logical in OUTPUT_NAMES:
    actual=logical.replace('f18-seg10-fullrollback-','f18-seg10-'+MODE+'-').replace('-v1.json','-v2.json')
    if os.path.exists(os.path.join(RUN,actual)):raise RuntimeError('Immutable epoch2 observation collision')
if MODE=='fullrollback':
    result=run_fullrollback(this);result.update(manifest=MANIFEST_RECORD,implementation_review=REVIEW_RECORD)
    mapped_dump(FINAL_NAME,result)
elif MODE=='apply':
    GRANT_PATH,GRANT_SHA=os.path.realpath(args[5]),args[6]
    run_apply(this,validate_grant(GRANT_PATH,GRANT_SHA))
else:
    GRANT_PATH,GRANT_SHA=os.path.realpath(args[5]),args[6]
    saved_path=os.path.realpath(args[7]);saved_row=sized_record(saved_path)
    if os.path.basename(saved_path)!=SAVE_DB_NAME or os.path.dirname(saved_path)!=RUN or saved_row['sha256']!=args[8]:raise RuntimeError('Exact saved DB15 authority CLI')
    run_saved_check(validate_grant(GRANT_PATH,GRANT_SHA),saved_row)
