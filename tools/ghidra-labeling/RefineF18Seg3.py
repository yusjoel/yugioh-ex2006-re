# -*- coding: ascii -*-
#@runtime Jython
#@category Ygo-ex2006.Refine
# F18-Seg3 approved labels/equates/comments/renames and exact previous-module17 protection; only the approved R7 NULL DWORD; no code/ABI/body writes. Root controls every native invocation.
import csv,json,os,traceback,hashlib,re
from collections import Counter
from ghidra.program.model.listing import CodeUnit
from ghidra.program.model.data import DWordDataType
from ghidra.program.model.symbol import RefType,SourceType
csv.field_size_limit(2**27)
ARGS=list(getScriptArgs());MODE=ARGS[0].lower() if ARGS else 'dry'
if MODE not in ('prestate','dry','fullrollback','apply','check'):raise RuntimeError('Unknown mode')
if MODE in ('apply','check'):
 if len(ARGS)!=2:raise RuntimeError('Explicit Root grant SHA256 required')
 SAVE_GRANT_SHA_ARG=ARGS[1]
else:
 if len(ARGS)>1:raise RuntimeError('Save grant forbidden in readonly phase')
 SAVE_GRANT_SHA_ARG=None
ROOT=os.path.abspath(os.path.join(str(getSourceFile().getParentFile()),'..','..'))
RUN=os.path.join(ROOT,'output','refine-run-20261128-f18')
EVIDENCE_VERSION='v1'
PLAN_NAME='f18-seg3-plan-v1.json'
PRESTATE_NAME='f18-seg3-fresh-full-prestate-v1.json'
SNAPSHOT_NAME='f18-seg3-source-snapshot-preapply-v1.json'
FRESH_PROOF_NAME='f18-seg3-fresh-canonical-proof-v1.json'
AUTH_CONTRACT_NAME='f18-seg3-once-save-contract-v1.json'
GRANT_NAME='root-f18-seg3-implementation-gate-v1.json'
ROOT_ATTEMPT_NAME='f18-seg3-apply-once-v1.json'
SCRIPT_CLAIM_NAME='f18-seg3-script-apply-claim-v1.json'
APPLY_RECEIPT_NAME='f18-seg3-apply-v1.json'
PHASE1A_MANIFEST_NAME='f18-seg3-phase1a-manifest-v1.json'
PHASE1_MANIFEST_NAME='f18-seg3-phase1-manifest-v1.json'
PHASE1_AUDIT_NAME='f18-seg3-phase1-static-review-v1.json'
FAILS=[]
is_lower_hex64=lambda value:isinstance(value,basestring) and len(value)==64 and re.match(r'^[0-9a-f]{64}$',value) is not None


INPUT_HASHES = {'doc/dev/refine/F18-Seg-3.plates.md': '2be57c499477e23231be30ecaf8847f1c7844727edc1c7aa57a9c119cbdbecbb', 'doc/dev/refine/F18-Seg-3.proposal.md': '8a49f6cc7873c6d7961207e88a0b05f701cc0ad1b6a1a7c34609099d79dd7f69', 'doc/dev/refine/F18-Seg-3.review.md': '1d3828b67fc36dff021cd33fa6eb0afd8055c38c45eb84d5be926b6b88dbdd26', 'doc/dev/refine/F18-Seg-3.slots.md': '8a8743a63fd5ebd5b558a4ec9125da3aef467f5234bfcd8ff052cc4de85ed738', 'output/refine-run-20261128-f18/f18-seg3-collector-before-static-final-v1.json': '695eb57f5df7439766064f5a82b444b24c63ce8ecafc9bccabd0871b1e444087', 'output/refine-run-20261128-f18/f18-seg3-collector-post-static-final-v1.json': '4cb22e12ef0c975b54afc78ef869c6a9bec65ed443e462875bd006e55f0cc1c5', 'output/refine-run-20261128-f18/f18-seg3-constant-aliases-partial-v1.json': '67eab367f20b721409e6dd00f8a70ab0b0e7ae57bde5651e2df94e8ec56e7497', 'output/refine-run-20261128-f18/f18-seg3-expected-closure-model-v1.json': '4107cca8250a9b13cfb57db46216e52ba130da1f93e77344db50e48c51e05148', 'output/refine-run-20261128-f18/f18-seg3-expected-native-model-v1.json': '6db5bda2341d1475565b210ddefb3a166f12fcf2d2a1c84c21836a6670600047', 'output/refine-run-20261128-f18/f18-seg3-expected-properties-model-v1.json': 'b624542a67e2771b4fc8bcfc10131659ade8158ab7e4786522feaf2ac946b6c8', 'output/refine-run-20261128-f18/f18-seg3-full-exporter-renderer-AST-partial-v1.json': 'de5bf598c8c9d304e342087db784867ccca42737cd0670efe6c779e78a6e8f2e', 'output/refine-run-20261128-f18/f18-seg3-full-scope-final-v3.json': 'a61fb5bd45809d8c95d96738d188089411644155805f9c86846511d059768062', 'output/refine-run-20261128-f18/f18-seg3-gas-projections-v1.json': '4080dc0789b91ec77f857b730aed6666e438ed752e5dade8d08f50074db538fc', 'output/refine-run-20261128-f18/f18-seg3-instruction-eol-partial-v2.json': '79261f2f0d8850498f9e0154e9c60aac68a651f919150de0e40c5f9b6def4c51', 'output/refine-run-20261128-f18/f18-seg3-mode-a-docs-archive-final-v1.json': 'dbf52ab1af3f91f9294af32ee84599df812d69f84ddced30784316eaae3da1bd', 'output/refine-run-20261128-f18/f18-seg3-mode-b-inputs-v1.json': '415b95e4c3a34bf38c657bcea26584c1fccc4941c76f45d99e1f113a32522059', 'output/refine-run-20261128-f18/f18-seg3-model-inputs-v1.json': 'd9dbc497ddb61b24f8b34cab15a1e835efb8a9bf844cb8897d029971bb4a26a6', 'output/refine-run-20261128-f18/f18-seg3-model-partial-final-v1.json': 'd955e2677bd99852d8d534b36a297c2b545bf063b0609931b200d34b77056cc7', 'output/refine-run-20261128-f18/f18-seg3-model-static-checks-v1.json': '6b50f5fee9383efb0d8ac7939d68fd7982f944f8252aaed7d8577ff887be5ebd', 'output/refine-run-20261128-f18/f18-seg3-model-text-revision-notes-final-v1.json': '31fa646c3014ceb6433618dcc99b822de38e3d1ebb22d029754f0f6a6e1f0010', 'output/refine-run-20261128-f18/f18-seg3-nf1-mode-a-delta-final-v1.json': 'a4941c294f5ff7bb4df27bcd35099c0cf8664849d9e5949f1cec5f94ef7e8261', 'output/refine-run-20261128-f18/f18-seg3-once-save-contract-v1.json': '059c9d1b6ce4c4fabd307b0d12bbc0b5fa6194a8e4abf1cd35eeb77af6503ebc', 'output/refine-run-20261128-f18/f18-seg3-plates-partial-v3.json': 'cc82fcdd4a06e3718fc38432ecd71d79767a1e8c07c645842b438706b1da4e04', 'output/refine-run-20261128-f18/f18-seg3-post-model-v1.py': 'b9448df1399649303a2b61ea79c12eff38e05ec20336323f42fc229d2a1525e6', 'output/refine-run-20261128-f18/f18-seg3-r6-r8-evidence-partial-v2.json': '6f1f226d4629bf59072ebcc80c017ad43f4579a74701cb7f636a3691730af504', 'output/refine-run-20261128-f18/f18-seg3-readonly-collector-contract-v1.json': 'a52e2cca77e75f2ccabb4e023399ecd612176be1353ae4923faa5ba21d1e089c', 'output/refine-run-20261128-f18/f18-seg3-readonly-collector-preparation-v1.json': '8fc489848dd446d6edbacdf5bcd61d8e91e216d9261cfe1555d79098694b32a7', 'output/refine-run-20261128-f18/f18-seg3-readonly-scope-review-v1.json': 'aa48a6f5c8ff8f12ff5a836cf72ed0998a53aacb3718e7ff7e4f9992910759c1', 'output/refine-run-20261128-f18/f18-seg3-registry-actions-partial-v2.json': '9a481c693c45b49ec2a2931e3170b470055c8def4b4c0de58f90d6776c8f4831', 'output/refine-run-20261128-f18/f18-seg3-registry-plan-v1.json': '41dfa40fde6d4c86025d19831aad92b4562b020b84c76259e62224d77d30b511', 'output/refine-run-20261128-f18/f18-seg3-semantic-firststage-final-v3.json': '74e3538c27a43d8bf68e44ca673c27eb8d761d5fb7565a952b7936a80992e150', 'output/refine-run-20261128-f18/f18-seg3-semantic-primitives-v3.json': '855e565b662d0dfd5c59754c43467d3d5069f5afe79dc1c646a8cf5959aeb859', 'output/refine-run-20261128-f18/f18-seg3-semantic-review-final-v2.json': '90f28ef3a25a5721f95522a5a7a923792a6c885652c4410f572a26e47ecdf5e6', 'output/refine-run-20261128-f18/f18-seg3-source-plan-core-partial-v2.json': '19560f00facf245be02b5121ad26567724327c87a29e7e14f412200eeda9553b', 'output/refine-run-20261128-f18/f18-seg3-source-plan-layout-partial-v1.json': 'a83f4379e0b33060750ec8ba665a7545bdf1f257699db112e52151aa870b4a36', 'output/refine-run-20261128-f18/f18-seg3-source-plan-partial-final-v2.json': '7b8bcb5abfd7f3e25904417b5d1e34c4c786dacd163b9a948051687e13d1b94d', 'output/refine-run-20261128-f18/f18-seg3-source-plan-selfcheck-v2.json': '6d4a0a563782516031a392d0b2946ef5b7ab9c8ede2d341ff8650a95b6ca4692', 'output/refine-run-20261128-f18/f18-seg3-source-plan-subset-review-v1.json': '6ab0f54b9c9857c8cc6834d4b0bc41b124f6a93e136bbe7506b831382a207bd6', 'output/refine-run-20261128-f18/f18-seg3-source-scope-plan-v2.json': '65cb74c08b81a406519594e66450f824df6b238f1bd8cadb8e98decf6f1e3239', 'output/refine-run-20261128-f18/f18-seg3-word-actions-partial-v1.json': 'ac4cb8e4dce2f92995e186ecf77aee15aaab812f2d93e96187d3edb4f7c689b6', 'output/refine-run-20261128-f18/root-f18-seg2-global-dynamic-ids-after-v1.json': 'f64cbe7b8374aef55997dc046ae7651d63c23b8f114f2438ac2d4fcc57db0a13', 'output/refine-run-20261128-f18/root-f18-seg2-global-static-ids-after-v1.json': 'c740b63fcd76ceb6f37b41ab362365cb98584f1b8851d91b836c2645f8c96319', 'output/refine-run-20261128-f18/root-f18-seg3-preexisting-newlines-and-inventories-v1.json': 'fe0225c1d844499c9e06ee2526628eea07d11ab477ec71effe5bdb4c0f221c26', 'output/refine-run-20261128-f18/root-preflight.json': '5abb9e5dca9e7eb19d9ab13b72e2bf7f076dbeb3190bf9ab25365aea10abea75', 'output/refine-run-20261128-f18/root-seg1-protected-f17-module-before-authority-v1.json': '65a6fb7eca3f12475bb9debdaae7509bb912ff804be41bfc15867a30a6148e00', 'output/refine-run-20261128-f18/root-seg1-protected-f17-module-before-v1.json': '2c432448cd1ce9938e07ee5c547846944030270ee93beee497f629481d568134', 'output/refine-run-20261128-f18/root-seg3-custody-baseline-gate-v1.json': '502329fdc27a18569a668f9ae282ace3dc15a313a1af4cea62a7d6c3c031370a', 'output/refine-run-20261128-f18/root-seg3-full-before-final-v3.json': '30dc7d30e0b95b178f54693c0995686de8fcc0a96b9f60fb0e24d5c516746efd', 'output/refine-run-20261128-f18/root-seg3-full-closure-before-v2.json': 'c234959991d71df6129fdfbe5a70cc19015282e88421d4776b36884dd9a2dfff', 'output/refine-run-20261128-f18/root-seg3-full-native-before-v2.json': '28ee7a63818da9f09a98dff60243de58525b8f8b35646d1b709da8591e5503fe', 'output/refine-run-20261128-f18/root-seg3-full-properties-before-v1.json': '250327133a831c64c007906a3b901a628201b21d6f6afd628866d6dab05c2319', 'output/refine-run-20261128-f18/root-seg3-model-independent-review-v1.json': '315be041f506de00e89696dcf6546335a7bc955a29b7531ec55628651be79129', 'output/refine-run-20261128-f18/root-seg3-scope-closure-seeds-input-v2.json': '42cb3b80fc99bc9f21e3cf7237423f2c75e770a073a4fdfd5dee192ea8637ab0', 'output/refine-run-20261128-f18/root-seg3-scope-equates-input-v1.json': '82e83128e7fb53754b81c41c5890fe6bc84dc398ec44d2e9f013d617b6090136', 'output/refine-run-20261128-f18/root-seg3-scope-functions-input-v1.json': '3d15152798e01f2ae5606253fe0926d2b77b411f0fe2951cf7208e75e8f68b58', 'output/refine-run-20261128-f18/root-seg3-scope-nullable-property-heads-input-v1.json': '6761a474cee9f862950fd1058d8b4211e188fc923510061a1c90487283db50cb', 'output/refine-run-20261128-f18/root-seg3-scope-property-slots-input-v1.json': 'b01c15ea7e99a8cd0ed3d633276c1a9df47e279439e5c6c7ed91ed5c065184d3', 'output/refine-run-20261128-f18/root-seg3-scope-role-arrays-final-v2.json': '19b418ac3da719da34c50cefae147e10b69764c608ec52e1f5363ef385b3f5f2', 'output/refine-run-20261128-f18/root-seg3-scope-slots-input-v2.json': '42cb3b80fc99bc9f21e3cf7237423f2c75e770a073a4fdfd5dee192ea8637ab0', 'output/refine-run-20261128-f18/root-seg3-scope-words-input-v1.json': 'ea014b8a985ac23fb7a04427330732bdcfc1da7d5ca7634a25ff1efb24eb6397', 'output/refine-run-20261128-f18/root-seg3-two-rename-namespace-preservation-v1.json': '21df10702f24ecab9ec88925cf9ed312b14bb53ae919df65b4b05fb6350440e5', 'output/refine-run-20261128-f18/root-source-baseline-f18seg3.json': '214718038f46c5a79b862842a76dcba19f83db46d91cca669560f643aface5b9', 'output/refine-run-20261128-f18/root_f18_seg2_projection_v1.py': '7973ef8f9d3487ef7b8feb94e7e51bcbbd7f34c894d2572dfa247106f8c77d48', 'output/refine-run-20261128-f18/root_f18_seg3_candidate_fragments_v1.py': '320dd2761e5bef0863444eb043a2912d55131dcba2de226877b9382be785edf2', 'output/refine-run-20261128-f18/root_f18_seg3_custody_v1.py': '89d75ede7f1f6f0034f17ad0280d97a7693dea833dcc009511354a24030c8504', 'output/refine-run-20261128-f18/root_f18_seg3_model_adapter_v2.py.template.txt': 'ea53395627534b3ed23603ed0bec89e4ce5acb4eaa582ba06e1c6a3538e5969f', 'output/refine-run-20261128-f18/root_f18_seg3_native_collector_v1.py': 'e1be1592fa70d999caa6a51a8ba2bf279604eb0db54026b9413df730f873103a', 'output/refine-run-20261128-f18/root_f18_seg3_projection_v1.py.template.txt': '85a1068c2badad13ed4c1054a97b796b2380aef3b24c9276c04cb362bc164bba', 'roms/2343.gba': 'f405c620da05a817a5d63f45a4707b914260fb5802fe519b1e31bf050ba8f524'}
EXPECTED_COUNTS = {'EQ_ADD': 30, 'REF_ADD': 12, 'REF_PRESERVE': 45, 'SOURCE_LABEL': 87, 'SOURCE_EOL': 87, 'TARGET_LABEL': 3, 'TARGET_SHARED_SOURCE': 0, 'TARGET_USER_PRESERVE': 15, 'DATA_REF_ADD': 13, 'FUNCTION_RENAME': 2, 'PLATE': 21, 'INSTRUCTION_EOL': 8, 'EXTERNAL_REF_ADD': 1, 'EXTERNAL_EOL': 1, 'R7_DWORD': 1, 'R7_POINTER_PRESERVE': 9, 'DERIVED_NAME_CHECK': 1}
COLLECTOR_INPUT_NAMES = ['root-seg3-scope-functions-input-v1.json', 'root-seg3-scope-words-input-v1.json', 'root-seg3-scope-slots-input-v2.json', 'root-seg3-scope-equates-input-v1.json', 'root-seg3-scope-property-slots-input-v1.json', 'root-seg3-scope-nullable-property-heads-input-v1.json', 'root-seg3-scope-closure-seeds-input-v2.json']
AUTH_CONTRACT_SHA256 = '059c9d1b6ce4c4fabd307b0d12bbc0b5fa6194a8e4abf1cd35eeb77af6503ebc'
ANALYSIS_FREEZE_SHA256 = '74e3538c27a43d8bf68e44ca673c27eb8d761d5fb7565a952b7936a80992e150'
ANALYSIS_REVIEW_SHA256 = '1d3828b67fc36dff021cd33fa6eb0afd8055c38c45eb84d5be926b6b88dbdd26'
LITERAL_LABEL_POLICY = 'CREATE_GLOBAL_USER_PRIMARY'

# -*- coding: ascii -*-
# Generic F18 getter fragment. No entry point, scope, heap, or Program transaction.
import copy
import hashlib
import re
try:
    (long, unicode, basestring)
except NameError:
    long, unicode, basestring = (int, str, str)

_F18_CONTRACT = None
_F18_SCOPE_READY = False
_F18_PROGRAM_BOUND = False
_SCOPE_KEYS = ('functions', 'words', 'slots', 'equates', 'property_slots',
               'nullable_property_heads', 'closure_seeds')
_ALIASES = ('check_equip_target_slot_eligible_by_field6_eq17_1',
    'check_uria_tribute_slot_eligible_1',
    'check_equip_target_slot_eligible_by_field9_eq4_field6_eq16_1',
    'check_hamon_tribute_slot_eligible_1',
    'check_equip_target_slot_eligible_by_whitelist_or_special_1',
    'check_anteatereatingant_tribute_slot_eligible_1', 'exit_equip_phase_oob_epilogue')
_PENALTIES = ('ZONE_EFFECT_ATK_PENALTY_500', 'ZONE_EFFECT_ATK_PENALTY_400')


def _integer(value, minimum=0):
    return type(value) in (int, long) and minimum <= value < 2 ** 63


def _address(value):
    if not isinstance(value, basestring) or re.match('^0x[0-9a-f]{8}$', value) is None:
        raise RuntimeError('Strict 0x address string required')
    return int(value, 16)


def _scope_rows(value, count, label, minimum, maximum):
    if type(value) is not list or len(value) != count or count > 262144:
        raise RuntimeError(label + ': exact bound input list/count')
    addresses = [_address(row['address']) if type(row) is dict and set(row) == set(('address',))
                 else -1 for row in value]
    if addresses != sorted(set(addresses)) or any(not minimum <= item < maximum for item in addresses):
        raise RuntimeError(label + ': strict ordered unique address DTO/range')
    return set(addresses)


def configure_contract(contract):
    # The caller must hash-bind this future segment contract; no real scope is supplied here.
    global _F18_CONTRACT
    if _F18_CONTRACT is not None:
        raise RuntimeError('Collector contract already configured')
    keys = set(('schema', 'module_range', 'scope_counts', 'equate_names', 'global_counts',
                'maximum_static_id', 'properties_query_kind', 'tiny_query_kind',
                'nullable_defined_states'))
    if type(contract) is not dict or set(contract) != keys:
        raise RuntimeError('Exact generic collector contract schema')
    if contract['schema'] != 'F18_READONLY_COLLECTOR_CONTRACT_V1' or contract['module_range'] != ['0x080d5e84', '0x080df368']:
        raise RuntimeError('Exact F18 module bounds/protocol required')
    counts = contract['scope_counts']
    if type(counts) is not dict or set(counts) != set(_SCOPE_KEYS) or any(not _integer(x) or x > 262144 for x in counts.values()):
        raise RuntimeError('Exact future scope-count interface')
    if not 1 <= counts['functions'] <= 5414 or not 1 <= counts['property_slots'] <= 100000:
        raise RuntimeError('Mature Java function/property input capacity')
    if counts['slots'] < 1 or counts['closure_seeds'] != counts['slots'] or counts['words'] < 1:
        raise RuntimeError('Main and Tiny nonempty identical seed counts')
    names = contract['equate_names']
    if type(names) is not list or len(names) != counts['equates'] or any(not isinstance(x, basestring) for x in names) or names != sorted(set(names)):
        raise RuntimeError('Exact ordered equate-name interface')
    counts = contract['global_counts']
    if type(counts) is not dict or set(counts) != set(('iterated', 'static', 'dynamic', 'function_symbols')) or any(not _integer(x, 1) for x in counts.values()) or counts['iterated'] != counts['static'] + counts['dynamic']:
        raise RuntimeError('Fresh complete native identity counts required')
    if not _integer(contract['maximum_static_id'], 1):
        raise RuntimeError('Exact old static maximum interface')
    wire = contract['properties_query_kind']
    if not isinstance(wire, basestring) or not (wire == 'ROOT_F16_SEG6_NATIVE_FUNCTION_UNION_INSTRUCTION_PROPERTIES_PRESTATE_V1' or re.match('^ROOT_F18_[A-Z0-9_]+_NATIVE_FUNCTION_UNION_INSTRUCTION_PROPERTIES_PRESTATE_V1$', wire)):
        raise RuntimeError('Explicit Properties wire version required')
    if contract['tiny_query_kind'] != 'ROOT_F16_SEG6_COMPLETE_CODE_AND_TYPED_LABEL_CLOSURE_GETTER_ONLY_V1':
        raise RuntimeError('Mature Tiny wire must remain exact')
    states = contract['nullable_defined_states']
    if type(states) is not list or not states or [] not in states:
        raise RuntimeError('Explicit nullable phase states including BEFORE empty set')
    seen = set()
    for state in states:
        if type(state) is not list or state != sorted(set(state)):
            raise RuntimeError('Exact nullable defined phase address lists')
        for item in state:
            _address(item)
        if tuple(state) in seen:
            raise RuntimeError('Duplicate nullable phase state')
        seen.add(tuple(state))
    _F18_CONTRACT = copy.deepcopy(contract)


def require_historical_scope_coverage(current, historical):
    # Pure address/name coverage only; whole DTO preservation remains a separate model gate.
    if type(current) is not dict or type(historical) is not dict or set(current) != set(_SCOPE_KEYS) or set(historical) != set(_SCOPE_KEYS):
        raise RuntimeError('Seven explicit current and historical scope arrays required')
    result = {}
    for key in _SCOPE_KEYS:
        new = current[key]
        old = historical[key]
        if key == 'equates':
            if type(new) is not list or type(old) is not list or any(not isinstance(x, basestring) for x in new + old):
                raise RuntimeError('Historical equate-name arrays')
            new_values, old_values = set(new), set(old)
        else:
            new_values = _scope_rows(new, len(new), 'current ' + key, 0x02000000, 0x0a000000)
            old_values = _scope_rows(old, len(old), 'historical ' + key, 0x02000000, 0x0a000000)
        if not old_values <= new_values:
            raise RuntimeError('Historical scope dropped: ' + key)
        result[key] = len(old_values)
    return result


def _configure_scope_checked(function_requests, word_requests, slot_requests, segment_equates, property_requests, nullable_property_heads, closure_seeds, static_id_authority, all_id_authority):
    global MODULE_START, MODULE_END, WORD_REQUESTS, SLOT_REQUESTS
    global OBSERVER_FUNCTIONS, PROPERTY_REQUEST_ADDRESSES, NULLABLE_PROPERTY_HEADS
    global CLOSURE_SEEDS, EXTERNAL_ALIAS_NAMES, PENALTY_EQUATE_NAMES
    global SEGMENT_EQUATE_NAMES, ALL_BEFORE_IDS, _F18_SCOPE_READY, NULLABLE_DEFINED_STATES
    if _F18_CONTRACT is None or _F18_SCOPE_READY:
        raise RuntimeError('Configure fresh immutable contract once before scope')
    c = _F18_CONTRACT['scope_counts']
    _scope_rows(function_requests, c['functions'], 'Functions', 0x08000000, 0x0a000000)
    words = _scope_rows(word_requests, c['words'], 'words', 0x08000000, 0x0a000000)
    slots = _scope_rows(slot_requests, c['slots'], 'slots', 0x02000000, 0x0a000000)
    properties = _scope_rows(property_requests, c['property_slots'], 'properties', 0x08000000, 0x0a000000)
    nullable = _scope_rows(nullable_property_heads, c['nullable_property_heads'], 'nullable', 0x08000000, 0x0a000000)
    seeds = _scope_rows(closure_seeds, c['closure_seeds'], 'Tiny', 0x02000000, 0x0a000000)
    if not words <= slots or not properties <= slots or not nullable <= properties or seeds != slots:
        raise RuntimeError('Main/Tiny/full explicit-PC/nullable coverage required')
    if type(segment_equates) is not list or segment_equates != _F18_CONTRACT['equate_names']:
        raise RuntimeError('Exact ordered bound segment equates')
    phases = [set(_address(item) for item in state) for state in _F18_CONTRACT['nullable_defined_states']]
    if any(not state <= nullable for state in phases):
        raise RuntimeError('Defined nullable phase outside whitelist')
    for authority, wire in ((static_id_authority, 'ROOT_F16_SEG6_ALL_STATIC_SYMBOL_IDS_GETTER_ONLY_V1'),
                            (all_id_authority, 'ROOT_F16_SEG6_ALL_DYNAMIC_SYMBOL_IDS_GETTER_ONLY_V1')):
        if type(authority) is not dict or authority.get('query_kind') != wire or authority.get('iteration_finished') is not True:
            raise RuntimeError('Complete getter identity authority/protocol required')
        counts = authority.get('counts')
        expected = _F18_CONTRACT['global_counts']
        if type(counts) is not dict or set(counts) != set(expected) or any(not _integer(counts[k], 1) or counts[k] != expected[k] for k in expected):
            raise RuntimeError('Strict bound fresh complete identity counts')
    statics = static_id_authority['rows']
    if type(statics) is not list or len(statics) != expected['static']:
        raise RuntimeError('Complete static identity rows')
    identities = set()
    static_ids = []
    previous = 0
    for row in statics:
        if type(row) is not dict or set(row) != set(('id', 'address', 'name', 'qualified_name', 'type', 'source', 'dynamic', 'namespace_id')) or row['dynamic'] is not False or not _integer(row['id'], 1) or row['id'] <= previous or not _integer(row['namespace_id']) or any(not isinstance(row[k], basestring) for k in ('address', 'name', 'qualified_name', 'type', 'source')):
            raise RuntimeError('Static identity DTO/type/order')
        static_ids.append(row['id'])
        identities.add(row['id'])
        previous = row['id']
    if static_id_authority.get('maximum_static_id') != _F18_CONTRACT['maximum_static_id'] or not _integer(static_id_authority.get('maximum_static_id'), 1) or static_ids[-1] != _F18_CONTRACT['maximum_static_id']:
        raise RuntimeError('Exact before-only maximum static identity')
    observed = all_id_authority['static_ids']
    if type(observed) is not list or any(not _integer(x, 1) for x in observed) or observed != static_ids or all_id_authority.get('dynamic_ID_public_getter_verified') is not True:
        raise RuntimeError('Independent static list/dynamic public getter disagree')
    dynamics = all_id_authority['dynamic_rows']
    if type(dynamics) is not list or len(dynamics) != expected['dynamic']:
        raise RuntimeError('Complete dynamic identity rows')
    previous = 0
    for row in dynamics:
        if type(row) is not dict or set(row) != set(('id', 'address', 'type', 'source', 'dynamic', 'namespace_id')) or row['dynamic'] is not True or row['source'] != 'DEFAULT' or not _integer(row['id'], 1) or row['id'] <= previous or row['id'] in identities or not _integer(row['namespace_id']) or any(not isinstance(row[k], basestring) for k in ('address', 'type', 'source')):
            raise RuntimeError('Dynamic six-field identity DTO/type/order/disjointness')
        identities.add(row['id'])
        previous = row['id']
    if len(identities) != expected['iterated']:
        raise RuntimeError('Complete bound BEFORE identity set')
    MODULE_START, MODULE_END = (0x080d5e84, 0x080df368)
    WORD_REQUESTS, SLOT_REQUESTS = copy.deepcopy(word_requests), copy.deepcopy(slot_requests)
    OBSERVER_FUNCTIONS = [int(row['address'], 16) for row in function_requests]
    PROPERTY_REQUEST_ADDRESSES = [int(row['address'], 16) for row in property_requests]
    NULLABLE_PROPERTY_HEADS, NULLABLE_DEFINED_STATES = nullable, phases
    CLOSURE_SEEDS = copy.deepcopy(closure_seeds)
    EXTERNAL_ALIAS_NAMES, PENALTY_EQUATE_NAMES = _ALIASES, _PENALTIES
    SEGMENT_EQUATE_NAMES, ALL_BEFORE_IDS = list(segment_equates), identities
    _F18_SCOPE_READY = True

def bind_program(program, address_converter):
    # Read getters only. Root's future readOnly probe owns invocation.
    global currentProgram, toAddr, listing, symbols, references, equates
    global memory, functions, global_ns, tmode_register, CodeUnit
    global _F18_PROGRAM_BOUND
    if not _F18_SCOPE_READY or _F18_PROGRAM_BOUND:
        raise RuntimeError('Configure fresh scope before binding Program once')
    from ghidra.program.model.listing import CodeUnit
    currentProgram, toAddr = program, address_converter
    listing = program.getListing()
    symbols = program.getSymbolTable()
    references = program.getReferenceManager()
    equates = program.getEquateTable()
    memory = program.getMemory()
    functions = program.getFunctionManager()
    global_ns = program.getGlobalNamespace()
    tmode_register = program.getRegister('TMode')
    _F18_PROGRAM_BOUND = True


def safe_value(callable_value, default=None):
    try:
        return callable_value()
    except Exception:
        return default

def bytes_hex(value, length):
    addr = toAddr(value)
    block = memory.getBlock(addr)
    if block is None or not block.isInitialized():
        return None
    return ''.join('%02x' % (memory.getByte(addr.add(index)) & 255)
                   for index in range(length))

def raw_hash(lo, hi):
    raw = ''.join(chr(memory.getByte(toAddr(value)) & 255)
                  for value in range(lo, hi))
    return hashlib.sha256(raw).hexdigest()

def symbol_row(symbol):
    parent = symbol.getParentNamespace()
    return {
        'id': long(symbol.getID()),
        'name': unicode(symbol.getName()),
        'qualified_name': unicode(symbol.getName(True)),
        'type': str(symbol.getSymbolType()),
        'source': str(symbol.getSource()),
        'primary': bool(symbol.isPrimary()),
        'namespace_name': None if parent is None else unicode(parent.getName()),
        'namespace_qualified': None if parent is None else unicode(parent.getName(True)),
        'namespace_id': None if parent is None else safe_value(lambda: long(parent.getID())),
        'global': parent == global_ns,
    }

def ref_row(ref):
    primary = symbols.getPrimarySymbol(ref.getToAddress())
    return {
        'from': str(ref.getFromAddress()),
        'to': str(ref.getToAddress()),
        'operand': int(ref.getOperandIndex()),
        'type': str(ref.getReferenceType()),
        'source': str(ref.getSource()),
        'primary': bool(ref.isPrimary()),
        'target_primary_id': None if primary is None else long(primary.getID()),
        'target_primary_name': None if primary is None else unicode(primary.getName(True)),
        'target_primary_type': None if primary is None else str(primary.getSymbolType()),
        'target_primary_source': None if primary is None else str(primary.getSource()),
    }

def ref_core(row):
    return dict((key, row[key]) for key in
                ('from', 'to', 'operand', 'type', 'source', 'primary'))

def data_row(data):
    if data is None:
        return None
    return {
        'address': str(data.getAddress()),
        'min': str(data.getMinAddress()),
        'max': str(data.getMaxAddress()),
        'length': int(data.getLength()),
        'type': unicode(data.getDataType().getPathName()),
    }

def instruction_row(inst):
    if inst is None:
        return None
    return {
        'address': str(inst.getAddress()),
        'length': int(inst.getLength()),
        'text': unicode(inst.toString()),
        'flow_targets': [str(item) for item in inst.getFlows()],
        'fallthrough': None if inst.getFallThrough() is None else str(inst.getFallThrough()),
        'flow_type': str(inst.getFlowType()),
        'flow_override': str(inst.getFlowOverride()),
    }

def tmode_at(addr):
    register = currentProgram.getRegister('TMode')
    if register is None:
        return None
    value = currentProgram.getProgramContext().getValue(register, addr, False)
    if value is None:
        return None
    return int(safe_value(lambda: value.longValue(), value))

def address_state(value):
    addr = toAddr(value)
    primary = symbols.getPrimarySymbol(addr)
    symbol_list = [symbol_row(item) for item in symbols.getSymbols(addr)]
    raw = bytes_hex(value, 4)
    fn_at = functions.getFunctionAt(addr)
    fn_containing = functions.getFunctionContaining(addr)
    equate_references = []
    for eq in equates.getEquates(addr):
        for ref in eq.getReferences():
            if ref.getAddress() == addr:
                equate_references.append({
                    'name': unicode(eq.getName()),
                    'value': long(eq.getValue()) & 0xffffffff,
                    'operand': int(ref.getOpIndex()),
                })
    equate_references = sorted(equate_references,
                               key=lambda row: (row['name'], row['value'], row['operand']))
    return {
        'address': '0x%08x' % value,
        'bytes': raw,
        'rom_word': None if raw is None else long(memory.getInt(addr) & 0xffffffff),
        'symbols': symbol_list,
        'symbol_count': len(symbol_list),
        'primary_symbol': None if primary is None else symbol_row(primary),
        'data_at': data_row(listing.getDefinedDataAt(addr)),
        'data_containing': data_row(listing.getDefinedDataContaining(addr)),
        'instruction_at': instruction_row(listing.getInstructionAt(addr)),
        'function_at': None if fn_at is None else {
            'entry': str(fn_at.getEntryPoint()), 'name': unicode(fn_at.getName()),
            'id': long(fn_at.getSymbol().getID()),
        },
        'function_containing': None if fn_containing is None else {
            'entry': str(fn_containing.getEntryPoint()), 'name': unicode(fn_containing.getName()),
            'id': long(fn_containing.getSymbol().getID()),
        },
        'references_from': [ref_row(ref) for ref in references.getReferencesFrom(addr)],
        'references_to': [ref_row(ref) for ref in references.getReferencesTo(addr)],
        'equates': sorted([{'name': unicode(eq.getName()),
                            'value': long(eq.getValue()) & 0xffffffff}
                           for eq in equates.getEquates(addr)],
                          key=lambda row: (row['name'], row['value'])),
        'equate_references': equate_references,
        'eol': listing.getComment(CodeUnit.EOL_COMMENT, addr),
        'pre': listing.getComment(CodeUnit.PRE_COMMENT, addr),
        'post': listing.getComment(CodeUnit.POST_COMMENT, addr),
        'repeatable': listing.getComment(CodeUnit.REPEATABLE_COMMENT, addr),
        'plate': listing.getComment(CodeUnit.PLATE_COMMENT, addr),
        'tmode': tmode_at(addr),
    }

def body_ranges(fn):
    result = []
    iterator = fn.getBody().getAddressRanges()
    while iterator.hasNext():
        item = iterator.next()
        result.append(['0x%08x' % long(item.getMinAddress().getOffset()),
                       '0x%08x' % (long(item.getMaxAddress().getOffset()) + 1)])
    return result

def variable_row(variable):
    if variable is None:
        return None
    return {
        'name': unicode(variable.getName()),
        'data_type': unicode(variable.getDataType().getPathName()),
        'storage': unicode(variable.getVariableStorage().toString()),
        'source': str(variable.getSource()),
        'is_auto_parameter': bool(safe_value(lambda: variable.isAutoParameter(), False)),
        'is_register_variable': bool(safe_value(lambda: variable.isRegisterVariable(), False)),
        'is_stack_variable': bool(safe_value(lambda: variable.isStackVariable(), False)),
        'is_memory_variable': bool(safe_value(lambda: variable.isMemoryVariable(), False)),
    }

def function_row(value):
    addr = toAddr(value)
    fn = functions.getFunctionAt(addr)
    if fn is None:
        return None
    symbol = fn.getSymbol()
    params = []
    for param in fn.getParameters():
        row = variable_row(param)
        row['ordinal'] = int(param.getOrdinal())
        row['first_use_offset'] = int(safe_value(lambda: param.getFirstUseOffset(), 0))
        params.append(row)
    body_refs = []
    eols = []
    raw = []
    iterator = fn.getBody().getAddresses(True)
    while iterator.hasNext():
        item = iterator.next()
        raw.append(chr(memory.getByte(item) & 255))
        for ref in references.getReferencesFrom(item):
            body_refs.append(ref_row(ref))
        eol = listing.getComment(CodeUnit.EOL_COMMENT, item)
        if eol is not None:
            eols.append({'address': '0x%08x' % long(item.getOffset()), 'text': unicode(eol)})
    thunk = safe_value(lambda: fn.getThunkedFunction(False))
    namespace = symbol.getParentNamespace()
    return {
        'entry': '0x%08x' % value,
        'name': unicode(fn.getName()),
        'symbol': symbol_row(symbol),
        'symbols': [symbol_row(item) for item in symbols.getSymbols(addr)],
        'symbol_count': len(list(symbols.getSymbols(addr))),
        'namespace': {
            'name': None if namespace is None else unicode(namespace.getName()),
            'qualified_name': None if namespace is None else unicode(namespace.getName(True)),
            'id': None if namespace is None else safe_value(lambda: long(namespace.getID())),
            'global': namespace == global_ns,
        },
        'body': unicode(fn.getBody().toString()),
        'body_ranges': body_ranges(fn),
        'body_size': int(fn.getBody().getNumAddresses()),
        'body_sha256': hashlib.sha256(''.join(raw)).hexdigest(),
        'body_references': body_refs,
        'eol_comments': eols,
        'calling_convention': unicode(fn.getCallingConventionName()),
        'signature_source': str(safe_value(lambda: fn.getSignatureSource())),
        'prototype': unicode(safe_value(lambda: fn.getPrototypeString(False, False), '')),
        'custom_variable_storage': bool(safe_value(lambda: fn.hasCustomVariableStorage(), False)),
        'varargs': bool(safe_value(lambda: fn.hasVarArgs(), False)),
        'inline': bool(safe_value(lambda: fn.isInline(), False)),
        'no_return': bool(safe_value(lambda: fn.hasNoReturn(), False)),
        'external': bool(safe_value(lambda: fn.isExternal(), False)),
        'thunk': bool(safe_value(lambda: fn.isThunk(), False)),
        'thunk_target': None if thunk is None else {
            'entry': str(thunk.getEntryPoint()), 'name': unicode(thunk.getName()),
            'id': long(thunk.getSymbol().getID()),
        },
        'stack_purge_size': safe_value(lambda: int(fn.getStackPurgeSize())),
        'return': variable_row(fn.getReturn()),
        'parameters': params,
        'plate': listing.getComment(CodeUnit.PLATE_COMMENT, addr),
        'incoming': [ref_row(ref) for ref in references.getReferencesTo(addr)],
    }

def equate_global_row(name):
    eq = equates.getEquate(name)
    if eq is None:
        return None
    refs = []
    for ref in eq.getReferences():
        refs.append({'address': str(ref.getAddress()), 'operand': int(ref.getOpIndex())})
    return {'name': unicode(eq.getName()), 'value': long(eq.getValue()) & 0xffffffff,
            'references': sorted(refs, key=lambda row: (row['address'], row['operand']))}

def instruction_property_row(value):
    address = toAddr(value)
    instruction = instruction_row(listing.getInstructionAt(address))
    if instruction is not None:
        instruction['address'] = '0x' + instruction['address']
        instruction['flow_targets'] = ['0x' + target for target in instruction['flow_targets']]
        if instruction['fallthrough'] is not None:
            instruction['fallthrough'] = '0x' + instruction['fallthrough']
    owners = {}
    for key, fn in (('function_at', functions.getFunctionAt(address)),
                    ('function_containing', functions.getFunctionContaining(address))):
        owners[key] = None if fn is None else {
            'entry': '0x' + str(fn.getEntryPoint()), 'name': unicode(fn.getName()),
            'id': long(fn.getSymbol().getID()),
        }
    return {
        'address': '0x%08x' % value, 'bytes': bytes_hex(value, 4),
        'instruction': instruction, 'function_at': owners['function_at'],
        'function_containing': owners['function_containing'],
    }

# -*- coding: ascii -*-
# Same-Program getter adapter, preserving the complete native Java query schema.
def native_state(value):
    row = address_state(value)
    inst = row.pop('instruction_at')
    row['instruction'] = None if inst is None else inst['text']
    for field in ('function_at', 'function_containing'):
        owner = row[field]
        row[field] = None if owner is None else owner['name']
    return row


def native_units(lo, hi):
    result = []
    for value in range(lo, hi):
        at = toAddr(value)
        unit = listing.getCodeUnitContaining(at)
        inst = listing.getInstructionAt(at)
        data = listing.getDefinedDataAt(at)
        owner = functions.getFunctionContaining(at)
        result.append({
            'address': '%08x' % value, 'byte': int(memory.getByte(at) & 255),
            'unit': None if unit is None else [str(unit.getMinAddress()), int(unit.getLength()), str(unit.getClass().getSimpleName())],
            'instruction_at': None if inst is None else unicode(inst.toString()),
            'flow_targets': [] if inst is None else [str(item) for item in inst.getFlows()],
            'fall_through': None if inst is None or inst.getFallThrough() is None else str(inst.getFallThrough()),
            'function': None if owner is None else str(owner.getEntryPoint()),
            'defined_data': None if data is None else '%s %d %s' % (str(data.getAddress()), int(data.getLength()), unicode(data.getDataType().getPathName())),
            'tmode': tmode_at(at),
        })
    return result


def native_comments():
    result = []
    types = [(CodeUnit.PLATE_COMMENT, 'PLATE'), (CodeUnit.EOL_COMMENT, 'EOL'),
             (CodeUnit.PRE_COMMENT, 'PRE'), (CodeUnit.POST_COMMENT, 'POST'),
             (CodeUnit.REPEATABLE_COMMENT, 'REPEATABLE')]
    for value in range(MODULE_START, MODULE_END):
        at = toAddr(value)
        for kind, name in types:
            text = listing.getComment(kind, at)
            if text is None:
                continue
            text = unicode(text)
            fn = functions.getFunctionContaining(at)
            result.append({'address': '0x%08x' % value, 'type': name, 'text': text,
                           'characters': len(text), 'sha256': hashlib.sha256(text.encode('utf8')).hexdigest(),
                           'ascii': all(ord(char) < 128 for char in text),
                           'owner': None if fn is None else '0x' + str(fn.getEntryPoint())})
    return result


def native_module_symbols():
    result = []
    iterator = symbols.getAllSymbols(True)
    while iterator.hasNext():
        item = iterator.next()
        at = item.getAddress()
        if at.isMemoryAddress() and MODULE_START <= long(at.getOffset()) < MODULE_END:
            row = symbol_row(item)
            row['address'] = '0x' + str(at)
            result.append(row)
    return result


def capture_native():
    word_rows = []
    target_sources = {}
    for source in WORD_REQUESTS:
        value = int(source['address'], 16)
        state = native_state(value)
        word_rows.append({'source': source, 'state': state})
        target = state['rom_word']
        if target is not None and 0x02000000 <= target < 0x0a000000:
            target_sources.setdefault(target, []).append('0x%08x' % value)
    targets = [{'value': '0x%08x' % value, 'sources': target_sources[value],
                'exact': native_state(value),
                'even_function': None if value & 1 == 0 else function_row(value - 1)}
               for value in sorted(target_sources)]
    globals_now = {}
    iterator = equates.getEquates()
    while iterator.hasNext():
        item = iterator.next()
        name = unicode(item.getName())
        if name in globals_now:
            raise RuntimeError('Duplicate global Equate ' + name)
        globals_now[name] = equate_global_row(name)
    return {
        'external_equate_aliases': dict((name, equate_global_row(name)) for name in EXTERNAL_ALIAS_NAMES),
        'penalty_equates': dict((name, equate_global_row(name)) for name in PENALTY_EQUATE_NAMES),
        'segment_equates': dict((name, equate_global_row(name)) for name in SEGMENT_EQUATE_NAMES),
        'global_equates': globals_now, 'module_symbols': native_module_symbols(),
        'module_comments': native_comments(), 'status': 'F18_MODULE_READONLY_PRESTATE_OK',
        'program_name': unicode(currentProgram.getName()), 'function_count': int(functions.getFunctionCount()),
        'segment': {'start': '0x%08x' % MODULE_START, 'end': '0x%08x' % MODULE_END,
                    'size': MODULE_END - MODULE_START, 'sha256': raw_hash(MODULE_START, MODULE_END)},
        'functions': [function_row(value) for value in OBSERVER_FUNCTIONS],
        'words': word_rows,
        'slots': [{'source': source, 'state': native_state(int(source['address'], 16))} for source in SLOT_REQUESTS],
        'targets': targets, 'extra_units': native_units(MODULE_START, MODULE_END),
        'protected_previous_modules': {'17_duelfield_pack_frame': previous_module_view()},
        'protected_external_units': {'range': ['0x09e5ab58', '0x09e5ab88'], 'units': native_units(0x09e5ab58, 0x09e5ab88)},
        'counts': {'functions': len(OBSERVER_FUNCTIONS), 'words': len(word_rows), 'slots': len(SLOT_REQUESTS),
                   'targets': len(targets), 'extra_units': MODULE_END - MODULE_START},
    }


def capture_properties():
    addresses = set(PROPERTY_REQUEST_ADDRESSES)
    for value in OBSERVER_FUNCTIONS:
        fn = functions.getFunctionAt(toAddr(value))
        if fn is None:
            raise RuntimeError('Missing observed Function %08x' % value)
        iterator = listing.getInstructions(fn.getBody(), True)
        while iterator.hasNext():
            addresses.add(long(iterator.next().getAddress().getOffset()))
    rows = []
    defined_nullable = set()
    for value in sorted(addresses):
        if listing.getInstructionAt(toAddr(value)) is None:
            if value in NULLABLE_PROPERTY_HEADS:
                continue
            raise RuntimeError('Missing existing property instruction %08x' % value)
        if value in NULLABLE_PROPERTY_HEADS:
            defined_nullable.add(value)
        rows.append(instruction_property_row(value))
    if defined_nullable not in NULLABLE_DEFINED_STATES:
        raise RuntimeError('Defined nullable heads do not match an explicitly bound phase state')
    return {'status': 'F18_MODULE_READONLY_PRESTATE_OK',
            'query_kind': _F18_CONTRACT['properties_query_kind'],
            'program_name': unicode(currentProgram.getName()), 'function_count': int(functions.getFunctionCount()),
            'rows': rows, 'input_function_entries': ['0x%08x' % value for value in OBSERVER_FUNCTIONS],
            'input_instruction_slots': len(PROPERTY_REQUEST_ADDRESSES),
            'counts': {'instructions': len(rows)}}



def tiny_symbol(item):
    if item is None:
        return None
    result = symbol_row(item)
    result['address'] = str(item.getAddress())
    result['dynamic'] = bool(item.isDynamic())
    result['dynamic_api_available'] = True
    return result


def tiny_object(items):
    # The native Tiny Gson does not serialize null fields.
    result = {}
    for key, value in items.items():
        if value is None:
            continue
        if type(value) is dict:
            value = tiny_object(value)
        elif type(value) is list:
            value = [tiny_object(item) if type(item) is dict else item for item in value]
        result[key] = value
    return result


def capture_label_closure():
    from collections import deque
    from ghidra.program.model.data import Pointer
    from ghidra.program.model.address import Address
    discovered = set()
    pending = deque()
    def include(value):
        if not 0x02000000 <= value < 0x0a000000:
            raise RuntimeError('Tiny address range')
        if value not in discovered:
            if len(discovered) >= 262144:
                raise RuntimeError('Tiny bounded scope')
            discovered.add(value)
            pending.append(value)
    def span(data):
        if data.getLength() > 256:
            raise RuntimeError('Tiny typed unit exceeds 256 bytes')
        for value in range(long(data.getMinAddress().getOffset()), long(data.getMaxAddress().getOffset()) + 2):
            include(value)
    for request in CLOSURE_SEEDS:
        value = int(request['address'], 16)
        include(value)
        data = listing.getDefinedDataContaining(toAddr(value))
        if data is not None:
            span(data)
    edges = []
    edge_keys = set()
    while pending:
        value = pending.popleft()
        at = toAddr(value)
        for reference in references.getReferencesTo(at):
            data = listing.getDefinedDataContaining(reference.getFromAddress())
            if data is None or not isinstance(data.getDataType(), Pointer) or not isinstance(data.getValue(), Address):
                continue
            pointed = data.getValue()
            if pointed != at:
                continue
            key = str(data.getAddress()) + ':' + str(at)
            if key not in edge_keys:
                edge_keys.add(key)
                edges.append(tiny_object({'source_data': data_row(data), 'source_primary': tiny_symbol(symbols.getPrimarySymbol(data.getAddress())),
                                          'pointed_to': str(pointed), 'reference': ref_row(reference)}))
            span(data)
    rows = []
    count = 0
    for value in sorted(discovered):
        at = toAddr(value)
        incoming = []
        for reference in references.getReferencesTo(at):
            fn = functions.getFunctionContaining(reference.getFromAddress())
            owner = None if fn is None else {'entry': str(fn.getEntryPoint()), 'name': unicode(fn.getName()), 'id': long(fn.getSymbol().getID())}
            incoming.append(tiny_object({'reference': ref_row(reference), 'source_function': owner}))
        count += len(incoming)
        syms = [tiny_symbol(item) for item in symbols.getSymbols(at)]
        rows.append(tiny_object({'request': {'address': '0x%08x' % value}, 'address': '0x%08x' % value,
                                 'data_at': data_row(listing.getDefinedDataAt(at)), 'data_containing': data_row(listing.getDefinedDataContaining(at)),
                                 'primary_symbol': tiny_symbol(symbols.getPrimarySymbol(at)), 'symbols': syms, 'symbol_count': len(syms), 'incoming': incoming}))
    return {'status': 'F18_MODULE_READONLY_PRESTATE_OK', 'query_kind': _F18_CONTRACT['tiny_query_kind'],
            'program_name': unicode(currentProgram.getName()), 'function_count': int(functions.getFunctionCount()),
            'seed_requests': CLOSURE_SEEDS, 'pointer_edges': edges, 'rows': rows,
            'counts': {'slots': len(rows), 'incoming': count, 'seeds': len(CLOSURE_SEEDS), 'typed_pointer_edges': len(edges)}}


def capture_before_inventory():
    identities = set()
    iterator = symbols.getAllSymbols(True)
    while iterator.hasNext():
        item = iterator.next()
        identity = long(item.getID())
        if not 0 < identity < 2**63 or identity in identities:
            raise RuntimeError('Invalid or repeated native BEFORE identity')
        if item.isDynamic() and identity != long(symbols.getDynamicSymbolID(item.getAddress())):
            raise RuntimeError('Native dynamic public ID disagrees')
        identities.add(identity)
    if identities != ALL_BEFORE_IDS:
        raise RuntimeError('Native complete bound BEFORE identities changed')
    return len(identities)


def capture():
    return {'status': 'F18_GENERIC_READONLY_NATIVE_BUNDLE_V1', 'program_name': unicode(currentProgram.getName()),
            'function_count': int(functions.getFunctionCount()), 'native': capture_native(),
            'instruction_properties': capture_properties(), 'label_closure': capture_label_closure()}


def previous_range_comments(previous_start, previous_end):
    result = []
    types = [(CodeUnit.PLATE_COMMENT, 'PLATE'), (CodeUnit.EOL_COMMENT, 'EOL'),
             (CodeUnit.PRE_COMMENT, 'PRE'), (CodeUnit.POST_COMMENT, 'POST'),
             (CodeUnit.REPEATABLE_COMMENT, 'REPEATABLE')]
    for value in range(previous_start, previous_end):
        at = toAddr(value)
        for kind, name in types:
            text = listing.getComment(kind, at)
            if text is None:
                continue
            text = unicode(text)
            fn = functions.getFunctionContaining(at)
            result.append({'address': '0x%08x' % value, 'type': name, 'text': text,
                           'characters': len(text), 'sha256': hashlib.sha256(text.encode('utf8')).hexdigest(),
                           'ascii': all(ord(char) < 128 for char in text),
                           'owner': None if fn is None else '0x' + str(fn.getEntryPoint())})
    return result

def previous_range_symbols(previous_start, previous_end):
    result = []
    iterator = symbols.getAllSymbols(True)
    while iterator.hasNext():
        item = iterator.next()
        at = item.getAddress()
        if at.isMemoryAddress() and previous_start <= long(at.getOffset()) < previous_end:
            row = symbol_row(item)
            row['address'] = '0x' + str(at)
            result.append(row)
    return result

def previous_module_view():
    previous_start, previous_end = 0x080cbf0c, 0x080d5e84
    return {'segment': {'start': '0x%08x' % previous_start, 'end': '0x%08x' % previous_end,
                        'size': previous_end - previous_start, 'sha256': raw_hash(previous_start, previous_end)},
            'extra_units': native_units(previous_start, previous_end),
            'module_symbols': previous_range_symbols(previous_start, previous_end),
            'module_comments': previous_range_comments(previous_start, previous_end)}


def configure_scope(function_requests, word_requests, slot_requests, segment_equates, property_requests, nullable_property_heads, closure_seeds, static_id_authority, all_id_authority):
    configure_contract({'schema': 'F18_READONLY_COLLECTOR_CONTRACT_V1', 'module_range': ['0x080d5e84', '0x080df368'], 'scope_counts': {'functions': 526, 'words': 2656, 'slots': 25110, 'equates': 157, 'property_slots': 20436, 'nullable_property_heads': 3052, 'closure_seeds': 25110}, 'equate_names': ['AOB_CARD_TILE_VRAM', 'BANLIST_PASS_BG1CNT_VAL', 'BG_CONTROL_PRIORITY_CLEAR_U16_MASK', 'BLEND_ALPHA_BOTH_FULL', 'CARD_DESCRIPTION_WIN0H_BOUNDS', 'CARD_DESCRIPTION_WININ_FLAGS', 'CARD_DESC_RENDER_PARAM', 'CARD_FRAME_PAL_SRC_ICON_A', 'CARD_FRAME_TILE_SRC_SPELL_B', 'DEMO_CLEAR_BITS_16_9', 'DISPCNT_BG1_CLEAR_U16_MASK', 'DISPCNT_WIN0_CLEAR_MASK', 'DISPCNT_WIN0_WIN1_CLEAR_MASK', 'DISPCNT_WIN1_CLEAR_U16_MASK', 'DISPLAY_CTX_SLOT_DATA_MASK', 'DUEL_CTX_LIST_ACTION_PHASE_OFF', 'DUEL_CTX_LIST_AUX_ICON_SELECTIONS_OFF', 'DUEL_CTX_LIST_AUX_RECORDS_PREBASE_OFF', 'DUEL_CTX_LIST_CONTROL_2F53_OFF', 'DUEL_CTX_LIST_CONTROL_2F54_OFF', 'DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK', 'DUEL_CTX_LIST_DESCRIPTION_PHASE_OFF', 'DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF', 'DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF', 'DUEL_CTX_LIST_STEP_OFF', 'DUEL_CTX_LIST_STYLE_SELECTOR_PACKED_OFF', 'DUEL_CTX_LIST_TARGET_CODE_CLEAR_MASK', 'DUEL_CTX_LIST_TARGET_CONTROL_OFF', 'DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF', 'DUEL_CTX_LIST_WINDOW_SELECTION_TEST_MASK', 'DUEL_CTX_ZONE_STATE_OFF', 'DUEL_FIELD_DETAIL_CACHE_INVALID', 'DUEL_FIELD_MAIN_WIN_H_BOUNDS', 'DUEL_FIELD_PRNG_ANIM_FLAG_OFF', 'DUEL_FIELD_UI_EFFECT_FLAGS_OFF', 'EFFECT_OPTION_INDEX_U16_MASK', 'EWRAM_BASE', 'FIELD_BACKGROUND_WININ_FLAGS', 'FIELD_BACKGROUND_WIN_V_BOUNDS', 'FONT_STATE_CHOICE_ORDINAL_OFF', 'FONT_STATE_DIALOG_TEXT_ROWS_OFF', 'FONT_STATE_DISPLAY_FRAME_STEP_HI_OFF', 'FONT_STATE_DISPLAY_FRAME_STEP_LO_OFF', 'FONT_STATE_DISPLAY_MASTER_PACKED_OFF', 'FONT_STATE_DISPLAY_MODE_OFF', 'FONT_STATE_DISPLAY_PHASES_PACKED_OFF', 'FONT_STATE_DISPLAY_ROW_COUNT_OFF', 'FONT_STATE_NUMBER_CHOICE_MINIMUM_OFF', 'FONT_STATE_OPTION_TEXT_BUFFERS_OFF', 'FONT_STATE_OPTION_Y_ARRAY_OFF', 'FONT_STATE_SELECTED_OPTION_ROWS_OFF', 'FONT_STATE_SELECTION_INDEX_CLEAR_MASK', 'FONT_STATE_SELECTION_INDEX_OFF', 'FONT_STATE_ZONE_REFERENCE_CLEAR_MASK', 'FONT_STATE_ZONE_REFERENCE_PACKED_HI_OFF', 'FONT_STATE_ZONE_REFERENCE_PACKED_OFF', 'FONT_TEXT_MASTER_PACKED_HI_OFF', 'FONT_TEXT_MASTER_PACKED_LO_OFF', 'FONT_TEXT_OPTION_Y_ARRAY_OFF', 'FONT_TEXT_ROW_COUNT_OFF', 'GAME_STR_NO_CARDS_ID', 'GAME_STR_OPENED_ALL_PACKS_ID', 'GAME_STR_SAVING_WARNING_ID', 'GSETTINGS_OFFSET', 'MONSTER_RACE_NAME_FIRST_STRING_ID', 'NO_CHOICE_ES_TEXT_DELTA', 'NUMBER_BUFFER_FORMAT_ID_OFF', 'NUMBER_BUFFER_MINIMUM_OFF', 'NUMBER_BUFFER_SELECTION_PACKED_OFF', 'OAM_ATTR2_CHARNAME_MASK', 'OBJ_PALRAM_SLOT_3', 'OBJ_PALRAM_SLOT_4', 'OBJ_TILE_VRAM_BASE', 'PACK_ACTION_LABEL_TILE_DIMENSIONS', 'PACK_ACTION_LEFT_LABEL_PACKED_XY', 'PACK_ACTION_LEFT_LABEL_TILE_PALETTE', 'PACK_ACTION_RIGHT_LABEL_FIRST_TILE', 'PACK_ACTION_RIGHT_LABEL_PACKED_XY', 'PACK_ACTION_RIGHT_LABEL_TILE_PALETTE', 'PACK_ALL_LAYER_BLEND_CONTROL', 'PACK_AOB_CYCLE_TIMER_FROM_SCROLL_OFF', 'PACK_BG1CNT_INITIAL', 'PACK_CARD_AOB_CONTEXT_OFF', 'PACK_CARD_ENTRY_LIST_PTR_OFF', 'PACK_CARD_NAME_WIN0_VERTICAL_BOUNDS', 'PACK_CARD_NAME_WIN1_VERTICAL_BOUNDS', 'PACK_CARD_OUTLINE_FRAME_TOTAL_OFF', 'PACK_CARD_OUTLINE_START_X_OFF', 'PACK_CARD_OUTLINE_TARGET_X_OFF', 'PACK_CARD_OUTLINE_X_OFF', 'PACK_CARD_OUTLINE_Y_OFF', 'PACK_CARD_SAMPLE_DUPLICATE_RETRY_LIMIT', 'PACK_CARD_SAMPLE_ID_U16_MASK', 'PACK_CURRENT_RECORD_INDEX_OFF', 'PACK_DESCRIPTOR_TABLE_PTR_OFF', 'PACK_INFO_BG2_CONTROL', 'PACK_INFO_EXCHANGE_LABEL_PACKED_XY', 'PACK_INFO_OK_MARKER_TILE_PALETTE', 'PACK_INFO_RETURN_LABEL_PACKED_XY', 'PACK_INFO_TOTAL_DP_BG_MAP_OFF', 'PACK_OPENED_ALL_DIALOG_DIMENSIONS', 'PACK_OPENING_BLEND_CONTROL', 'PACK_OUTLINE_OBJ_32X64_PACKED_ATTR', 'PACK_OVERLAY_BRIGHTEN_BLEND_CONTROL', 'PACK_PULSE_OBJ_TILE_PALETTE', 'PACK_RARITY_STREAM_END_FROM_SCENE_OFF', 'PACK_REVEAL_BLEND_CONTROL', 'PACK_REVEAL_COUNTER_FROM_SCENE_OFF', 'PACK_SAVING_TEXT_DIMENSIONS', 'PACK_SCENE_FLAGS_OFF', 'PACK_SCENE_RECORD_INDEX_REL_OFF', 'PACK_SCENE_TEXT_FLAGS_FROM_SCROLL_OFF', 'PACK_SCENE_TEXT_FLAGS_OFF', 'PACK_SCROLL_BLEND_CONTROL', 'PACK_SCROLL_WIN0_VERTICAL_BOUNDS', 'PACK_SCROLL_WIN1_VERTICAL_BOUNDS', 'PACK_SCROLL_WINDOW_IN_FLAGS', 'PLAYER_BLOCK_STRIDE', 'PRNG_RAND15_RESULT_MASK', 'VIJA_INTRO_TILE_VRAM', 'YES_CHOICE_ES_TEXT_DELTA', 'ZONE_CARD_DETAIL_DESCRIPTOR_BASE_BITS', 'ZONE_CARD_LIST_EFFECT_BADGE_TILE_BASE', 'ZONE_CARD_LIST_ENTRY_ICON_TILE_BASE', 'ZONE_CARD_LIST_FIXED_MARKER_XY', 'ZONE_CARD_LIST_FOOTER_MAP_SIZE', 'ZONE_CARD_LIST_FRAME_MAP_SIZE', 'ZONE_CARD_LIST_NAME_FOREGROUND_GLYPH_PARAM', 'ZONE_CARD_LIST_NAME_OUTLINE_GLYPH_PARAM', 'ZONE_CARD_LIST_OVERFLOW_FILL_ATTR', 'ZONE_CARD_LIST_OVERFLOW_FIRST_TILE', 'ZONE_CARD_LIST_RECORD_MARKER_ATTR_HIGH_BITS', 'ZONE_CARD_LIST_SECONDARY_ARROW_TILE', 'ZONE_CARD_LIST_STYLE2_ICON_ATTR2', 'ZONE_CARD_LIST_STYLE3_ICON_ATTR2', 'ZONE_CARD_LIST_STYLE4_ICON_ATTR2', 'ZONE_CARD_LIST_STYLE5_ICON_ATTR2', 'ZONE_CARD_LIST_ZONE_BADGE_TILE_BASE', 'bg_character_block2_base', 'bg_character_block2_tile1_8bpp', 'choice_cursor_obj_tile', 'coin_choice_cursor_arrow_tile', 'duel_field_shared_obj_palette', 'font_jp_base_table', 'gEquipEffectZoneBase', 'gFontDialogOptionTextBuffers', 'gFontDisplayTextBuffer', 'gFontJpCtx', 'gFontState', 'gP1LifePoints', 'gPrng', 'game_str_ja', 'game_str_pointer_table', 'pack_card_info_step_callbacks', 'pack_dp_balance_bg_map', 'pack_total_dp_bg_buffer1_base', 'shared_obj_text_tiles_12800'], 'global_counts': {'iterated': 84462, 'function_symbols': 5414, 'static': 38928, 'dynamic': 45534}, 'maximum_static_id': 41866, 'properties_query_kind': 'ROOT_F18_SEG3_NATIVE_FUNCTION_UNION_INSTRUCTION_PROPERTIES_PRESTATE_V1', 'tiny_query_kind': 'ROOT_F16_SEG6_COMPLETE_CODE_AND_TYPED_LABEL_CLOSURE_GETTER_ONLY_V1', 'nullable_defined_states': [[]]})
    return _configure_scope_checked(function_requests, word_requests, slot_requests, segment_equates, property_requests, nullable_property_heads, closure_seeds, static_id_authority, all_id_authority)


def read_json_path(path):
    with open(path, 'rb') as stream:
        return json.load(stream)

def read_json(name):
    return read_json_path(os.path.join(RUN, name))

def write_json(name, value):
    atomic_write_claim(name, value)

def file_hash(path):
    with open(path, 'rb') as stream:
        return hashlib.sha256(stream.read()).hexdigest()

def strict_bool(value, expected):
    return isinstance(value, bool) and value is expected

def strict_integer(value, expected=None, nonnegative=False):
    if not isinstance(value, (int, long)) or isinstance(value, bool):
        return False
    if expected is not None and value != expected:
        return False
    if nonnegative and value < 0:
        return False
    return True

def strict_integer_list(value, expected=None):
    if not isinstance(value, list) or any(not strict_integer(item) for item in value):
        return False
    return expected is None or value == expected

def strict_sized_hash_row(value):
    return (isinstance(value, dict) and
            set(value) == set(('size', 'sha256', 'snapshot_sha256')) and
            strict_integer(value.get('size'), nonnegative=True) and
            is_lower_hex64(value.get('sha256')) and
            is_lower_hex64(value.get('snapshot_sha256')) and
            value.get('sha256') == value.get('snapshot_sha256'))

def strict_evidence_version(value):
    return strict_integer(value, int(EVIDENCE_VERSION[1:]))

def require_file(name, message):
    path = os.path.join(RUN, name)
    if not os.path.isfile(path):
        raise RuntimeError(message + ': ' + name)
    return path

def atomic_write_claim(name, value):
    path = os.path.join(RUN, name)
    payload = json.dumps(value, ensure_ascii=True, sort_keys=True, indent=2) + '\n'
    flags = os.O_WRONLY | os.O_CREAT | os.O_EXCL
    descriptor = os.open(path, flags)
    stream = None
    try:
        stream = os.fdopen(descriptor, 'w')
        descriptor = None
        stream.write(payload)
        stream.flush()
        os.fsync(stream.fileno())
    finally:
        if stream is not None:
            stream.close()
        elif descriptor is not None:
            os.close(descriptor)
    return file_hash(path)

def expected_save_bindings():
    return {
        'script_sha256': file_hash(getSourceFile().getAbsolutePath()),
        'runtime_plan_sha256': file_hash(require_file(PLAN_NAME, 'Missing runtime plan')),
        'fresh_sha256': file_hash(require_file(PRESTATE_NAME, 'Missing fresh prestate')),
        'fresh_proof_sha256': file_hash(require_file(FRESH_PROOF_NAME, 'Missing fresh proof')),
        'source_snapshot_sha256': file_hash(require_file(SNAPSHOT_NAME, 'Missing source snapshot')),
        'analysis_freeze_sha256': INPUT_HASHES[
            'output/refine-run-20261128-f18/f18-seg3-semantic-firststage-final-v3.json'],
        'analysis_review_sha256': INPUT_HASHES['doc/dev/refine/F18-Seg-3.review.md'],
        'canonical_sha256': file_hash(require_file(
            'root-seg3-full-native-before-v2.json',
            'Missing canonical prestate')),
        'phase1a_manifest_sha256': file_hash(require_file(
            PHASE1A_MANIFEST_NAME, 'Missing Phase1a manifest')),
        'phase1_manifest_sha256': file_hash(require_file(
            PHASE1_MANIFEST_NAME, 'Missing final Phase1 manifest')),
        'phase1_audit_sha256': file_hash(require_file(
            PHASE1_AUDIT_NAME, 'Missing final Phase1 audit')),
        'root_contract_sha256': file_hash(require_file(
            AUTH_CONTRACT_NAME, 'Missing authorization contract')),
    }

def validate_grant_document(grant_sha_arg):
    if not is_lower_hex64(grant_sha_arg):
        raise RuntimeError('Grant SHA must be 64 lowercase hex characters')
    contract_path = require_file(AUTH_CONTRACT_NAME, 'Missing authorization contract')
    if file_hash(contract_path) != AUTH_CONTRACT_SHA256:
        raise RuntimeError('Authorization contract hash mismatch')
    grant_path = require_file(GRANT_NAME, 'Missing Root save grant')
    actual_grant_sha = file_hash(grant_path)
    if actual_grant_sha != grant_sha_arg:
        raise RuntimeError('Root save grant CLI hash mismatch')
    grant = read_json_path(grant_path)
    string_constants = {
        'schema': 'F18_SEG3_ROOT_ONCE_SAVE_GATE_V1',
        'status': 'ROOT_F18_SEG3_IMPLEMENTATION_GATE_PASS',
        'segment': 'F18-Seg-3',
        'authorized_mode': 'apply',
    }
    for key, expected in string_constants.items():
        if grant.get(key) != expected:
            raise RuntimeError('Root save grant constant mismatch: ' + key)
    if not strict_bool(grant.get('apply_authorized'), True):
        raise RuntimeError('Root save grant constant mismatch: apply_authorized')
    if not strict_integer(grant.get('max_saved_apply'), 1):
        raise RuntimeError('Root save grant constant mismatch: max_saved_apply')
    if not strict_integer(grant.get('already_saved_apply'), 0):
        raise RuntimeError('Root save grant constant mismatch: already_saved_apply')
    if not strict_evidence_version(grant.get('evidence_version')):
        raise RuntimeError('Root save grant evidence version mismatch')
    nonce = grant.get('gate_nonce')
    if not is_lower_hex64(nonce):
        raise RuntimeError('Root save grant nonce invalid')
    expected = expected_save_bindings()
    for key, value in expected.items():
        actual = grant.get(key)
        if not is_lower_hex64(actual) or actual != value:
            raise RuntimeError('Root save grant binding mismatch: ' + key)
    phase1_manifest = read_json(PHASE1_MANIFEST_NAME)
    if (phase1_manifest.get('status') !=
            'F18_SEG3_PHASE1_%s_COMPLETE' % EVIDENCE_VERSION.upper() or
            not strict_bool(phase1_manifest.get('persistent_apply_authorized'), False) or
            not strict_integer(phase1_manifest.get('saved_apply_count'), 0)):
        raise RuntimeError('Final Phase1 manifest is not a no-save complete proof')
    phase1_audit = read_json(PHASE1_AUDIT_NAME)
    if (phase1_audit.get('status') != 'PASS' or
            not strict_bool(phase1_audit.get('final_phase1_pass'), True) or
            not strict_bool(phase1_audit.get('persistent_apply_authorized'), False)):
        raise RuntimeError('Final Phase1 audit is not an independent no-save PASS')
    if phase1_manifest.get('script', {}).get('sha256') != expected['script_sha256'] or phase1_manifest.get('snapshot', {}).get('sha256') != expected['source_snapshot_sha256']:
        raise RuntimeError('Rehearsed Script/Snapshot identity mismatch')
    if phase1_manifest.get('phase1a', {}).get('sha256') != expected['phase1a_manifest_sha256']:
        raise RuntimeError('Rehearsed Phase1a identity mismatch')
    rehearsed = dict((row['path'], row) for row in phase1_manifest.get('runtime_records', []))
    for name, key in [(PLAN_NAME, 'runtime_plan_sha256'), (PRESTATE_NAME, 'fresh_sha256'), (FRESH_PROOF_NAME, 'fresh_proof_sha256')]:
        row = rehearsed.get('output/refine-run-20261128-f18/'+name)
        if row is None or row.get('sha256') != expected[key]:
            raise RuntimeError('Rehearsed exact runtime binding mismatch '+key)
    return {
        'grant': grant,
        'grant_sha256': actual_grant_sha,
        'gate_nonce': nonce,
        'bindings': expected,
    }

def validate_root_attempt(auth):
    attempt_path = require_file(ROOT_ATTEMPT_NAME, 'Missing Root apply attempt')
    attempt = read_json_path(attempt_path)
    expected = {
        'status': 'ROOT_APPLY_ATTEMPT_STARTED',
        'segment': 'F18-Seg-3',
        'evidence_version': int(EVIDENCE_VERSION[1:]),
        'grant_sha256': auth['grant_sha256'],
        'gate_nonce': auth['gate_nonce'],
        'script_sha256': auth['bindings']['script_sha256'],
        'runtime_plan_sha256': auth['bindings']['runtime_plan_sha256'],
    }
    if set(attempt) != set(expected):
        raise RuntimeError('Root apply attempt keyset mismatch')
    for key, value in expected.items():
        actual = attempt.get(key)
        if key == 'evidence_version':
            valid = strict_integer(actual, value)
        else:
            valid = actual == value
        if not valid:
            raise RuntimeError('Root apply attempt mismatch: ' + key)
    return attempt

def claim_payload(auth):
    return {
        'status': 'CLAIMED_BEFORE_MUTATION',
        'segment': 'F18-Seg-3',
        'evidence_version': int(EVIDENCE_VERSION[1:]),
        'grant_sha256': auth['grant_sha256'],
        'gate_nonce': auth['gate_nonce'],
        'script_sha256': auth['bindings']['script_sha256'],
        'runtime_plan_sha256': auth['bindings']['runtime_plan_sha256'],
    }

def validate_claim_document(claim, auth):
    expected = claim_payload(auth)
    if set(claim) != set(expected):
        raise RuntimeError('Persistent apply claim keyset mismatch')
    for key, value in expected.items():
        actual = claim.get(key)
        if key == 'evidence_version':
            valid = strict_integer(actual, value)
        else:
            valid = actual == value
        if not valid:
            raise RuntimeError('Persistent apply claim binding mismatch: ' + key)
    return claim

def validate_transaction_marker(value, field, owned_transaction_id=None):
    expected_keys = set(('present', 'class_name'))
    if owned_transaction_id is not None:
        expected_keys.add('owned_transaction_id')
    if (not isinstance(value, dict) or set(value) != expected_keys or
            not strict_bool(value.get('present'), True) or
            not isinstance(value.get('class_name'), basestring) or
            not value.get('class_name') or
            (owned_transaction_id is not None and
             not strict_integer(value.get('owned_transaction_id'),
                                owned_transaction_id))):
        raise RuntimeError('Persistent apply receipt transaction marker mismatch: ' + field)
    return value

def validate_successful_apply_receipt(receipt, auth, claim_sha):
    progress_keys = set((
        'semantic_actions_applied', 'post_verified', 'post_pass',
        'rollback_after_capture_pass', 'rollback_forced', 'transaction_committed',
        'txn_before_managed_end', 'txn_after_managed_end', 'txn_before_own_start',
        'txn_after_own_start', 'txn_before_own', 'txn_before_own_end',
        'txn_after_own', 'txn_after_own_end', 'owned_transaction_id',
        'end_transaction_return', 'grant_sha256', 'gate_nonce', 'claim_sha256'))
    binding_keys = set(receipt_bindings(auth))
    required_keys = set(('status', 'mode', 'FAIL', 'counts', 'prestate_sha256'))
    required_keys.update(progress_keys)
    required_keys.update(binding_keys)
    if set(receipt) != required_keys:
        raise RuntimeError('Persistent apply receipt keyset mismatch')
    if receipt.get('status') != 'PASS' or receipt.get('mode') != 'apply':
        raise RuntimeError('Persistent apply receipt status/mode mismatch')
    if not strict_integer(receipt.get('FAIL'), 0):
        raise RuntimeError('Persistent apply receipt FAIL mismatch')
    for field in ('semantic_actions_applied', 'post_verified', 'post_pass',
                  'end_transaction_return', 'transaction_committed'):
        if not strict_bool(receipt.get(field), True):
            raise RuntimeError('Persistent apply receipt true control mismatch: ' + field)
    for field in ('rollback_forced', 'rollback_after_capture_pass'):
        if not strict_bool(receipt.get(field), False):
            raise RuntimeError('Persistent apply receipt false control mismatch: ' + field)
    counts = receipt.get('counts')
    if not isinstance(counts, dict) or set(counts) != set(EXPECTED_COUNTS):
        raise RuntimeError('Persistent apply receipt counts keyset mismatch')
    for key, expected in EXPECTED_COUNTS.items():
        if not strict_integer(counts.get(key), expected):
            raise RuntimeError('Persistent apply receipt count mismatch: ' + key)
    if not strict_integer(receipt.get('owned_transaction_id'), nonnegative=True):
        raise RuntimeError('Persistent apply receipt owned transaction id mismatch')
    before_managed = validate_transaction_marker(
        receipt.get('txn_before_managed_end'), 'txn_before_managed_end')
    owned_transaction_id = receipt.get('owned_transaction_id')
    after_start = validate_transaction_marker(
        receipt.get('txn_after_own_start'), 'txn_after_own_start',
        owned_transaction_id)
    before_own = validate_transaction_marker(
        receipt.get('txn_before_own'), 'txn_before_own',
        owned_transaction_id)
    before_own_end = validate_transaction_marker(
        receipt.get('txn_before_own_end'), 'txn_before_own_end',
        owned_transaction_id)
    if receipt.get('txn_after_managed_end') is not None:
        raise RuntimeError('Persistent apply receipt managed transaction remained active')
    if receipt.get('txn_before_own_start') is not None:
        raise RuntimeError('Persistent apply receipt owned precondition mismatch')
    if before_own != after_start:
        raise RuntimeError('Persistent apply receipt owned start duplicate mismatch')
    if before_own_end != after_start:
        raise RuntimeError('Persistent apply receipt owned end duplicate mismatch')
    if receipt.get('txn_after_own') is not None or receipt.get('txn_after_own_end') is not None:
        raise RuntimeError('Persistent apply receipt owned transaction remained active')
    if not before_managed:
        raise RuntimeError('Persistent apply receipt managed boundary missing')
    expected_bindings = receipt_bindings(auth)
    for key, value in expected_bindings.items():
        if receipt.get(key) != value:
            raise RuntimeError('Persistent apply receipt binding mismatch: ' + key)
    if (receipt.get('grant_sha256') != auth['grant_sha256'] or
            receipt.get('gate_nonce') != auth['gate_nonce'] or
            receipt.get('claim_sha256') != claim_sha):
        raise RuntimeError('Persistent apply receipt authorization mismatch')
    if receipt.get('prestate_sha256') != receipt.get('fresh_sha256'):
        raise RuntimeError('Persistent apply receipt prestate/fresh mismatch')
    if receipt.get('plan_sha256') != receipt.get('runtime_plan_sha256'):
        raise RuntimeError('Persistent apply receipt plan/runtime-plan mismatch')
    if receipt.get('freeze_sha256') != receipt.get('analysis_freeze_sha256'):
        raise RuntimeError('Persistent apply receipt freeze provenance mismatch')
    if receipt.get('review_sha256') != receipt.get('analysis_review_sha256'):
        raise RuntimeError('Persistent apply receipt review provenance mismatch')
    return receipt

def consume_apply_authorization(grant_sha_arg):
    auth = validate_grant_document(grant_sha_arg)
    validate_root_attempt(auth)
    if os.path.exists(os.path.join(RUN, SCRIPT_CLAIM_NAME)):
        raise RuntimeError('Persistent apply claim already exists')
    if os.path.exists(os.path.join(RUN, APPLY_RECEIPT_NAME)):
        raise RuntimeError('Persistent apply receipt already exists')
    payload = claim_payload(auth)
    try:
        claim_sha = atomic_write_claim(SCRIPT_CLAIM_NAME, payload)
    except OSError as error:
        raise RuntimeError('Atomic persistent apply claim failed: %s' % error)
    auth['claim'] = payload
    auth['claim_sha256'] = claim_sha
    return auth

def validate_check_authorization(grant_sha_arg):
    auth = validate_grant_document(grant_sha_arg)
    validate_root_attempt(auth)
    claim_path = require_file(SCRIPT_CLAIM_NAME, 'Missing persistent apply claim')
    receipt_path = require_file(APPLY_RECEIPT_NAME, 'Missing persistent apply receipt')
    claim = validate_claim_document(read_json_path(claim_path), auth)
    claim_sha = file_hash(claim_path)
    auth['claim'] = claim
    auth['claim_sha256'] = claim_sha
    receipt = read_json_path(receipt_path)
    validate_successful_apply_receipt(receipt, auth, claim_sha)
    auth['apply_receipt'] = receipt
    return auth

def fail(message, actual=None, expected=None):
    FAILS.append(message)
    print('FAIL: ' + message)
    if actual is not None or expected is not None:
        print('DETAIL ' + json.dumps({'actual': actual, 'expected': expected},
                                    ensure_ascii=True, sort_keys=True))

def require(condition, message, actual=None, expected=None):
    if not condition:
        fail(message, actual, expected)

def exact(message, actual, expected):
    left = json.dumps(actual, ensure_ascii=True, sort_keys=True, separators=(',', ':'))
    right = json.dumps(expected, ensure_ascii=True, sort_keys=True, separators=(',', ':'))
    if left != right:
        fail(message, actual, expected)

def sorted_rows(rows):
    return sorted(rows, key=lambda item: json.dumps(item, ensure_ascii=True,
                                                   sort_keys=True, separators=(',', ':')))

def same_set(message, actual, expected):
    if not isinstance(actual, list) or not isinstance(expected, list):
        fail(message + '_LIST_SHAPE', actual, expected)
        return
    exact(message, sorted_rows(actual), sorted_rows(expected))

def reject(phase):
    if FAILS:
        write_json('f18-seg3-%s-failures-%s.json' % (MODE, EVIDENCE_VERSION), {
            'status': 'FAIL', 'phase': phase, 'FAIL': len(FAILS),
            'failures': FAILS,
        })
        raise RuntimeError('%s FAIL=%d' % (phase, len(FAILS)))

def typed_atom(value):
    if type(value) is dict:
        return ('dict', tuple((key, typed_atom(child)) for key, child in sorted(value.items())))
    if type(value) is list:
        return ('list', tuple(typed_atom(child) for child in value))
    if isinstance(value, bool):
        return ('bool', value)
    if isinstance(value, (int, long)):
        return ('integer', value)
    if isinstance(value, basestring):
        return ('string', value)
    return (type(value).__name__, value)

def metadata_assert(label, actual, expected, field=None):
    bags = set(('references_from', 'references_to', 'body_references', 'references', 'incoming',
                'eol_comments', 'module_symbols', 'module_comments'))
    if type(expected) is dict:
        if type(actual) is not dict or set(actual) != set(expected):
            raise RuntimeError(label + ': exact dict schema')
        for key in expected:
            metadata_assert(label + '.' + key, actual[key], expected[key], key)
    elif type(expected) is list:
        if type(actual) is not list:
            raise RuntimeError(label + ': strict list')
        if field in bags:
            if Counter(typed_atom(row) for row in actual) != Counter(typed_atom(row) for row in expected):
                raise RuntimeError(label + ': typed complete multiset')
        else:
            if len(actual) != len(expected):
                raise RuntimeError(label + ': list length')
            for index in range(len(expected)):
                metadata_assert(label + '[%d]' % index, actual[index], expected[index])
    elif typed_atom(actual) != typed_atom(expected):
        raise RuntimeError(label + ': exact typed scalar ' + repr(actual) + ' != ' + repr(expected))

def bind_dynamic(value, bindings):
    if isinstance(value, basestring) and value.startswith('DYNAMIC_USER_ID:'):
        if value not in bindings:
            raise RuntimeError('Unbound approved USER identity ' + value)
        return bindings[value]
    if type(value) is dict:
        return dict((key, bind_dynamic(child, bindings)) for key, child in value.items())
    if type(value) is list:
        return [bind_dynamic(child, bindings) for child in value]
    return value

def exact_ref_cores(value):
    return [ref_core(ref_row(ref)) for ref in references.getReferencesFrom(toAddr(value))]

def ensure_equate(name, value, address, operand):
    eq = equates.getEquate(name)
    if eq is None:
        eq = equates.createEquate(name, value)
    elif (long(eq.getValue()) & 0xffffffff) != value:
        raise RuntimeError('Equate conflict ' + name)
    matches = [ref for ref in eq.getReferences()
               if ref.getAddress() == toAddr(address) and ref.getOpIndex() == operand]
    if not matches:
        eq.addReference(toAddr(address), operand)
        return True
    elif len(matches) != 1:
        raise RuntimeError('Equate multiplicity at %08x' % address)
    return False

def add_data_ref(source, item):
    expected = ref_core(item)
    existing = exact_ref_cores(source)
    if expected in existing:
        if existing.count(expected) != 1:
            raise RuntimeError('DATA multiplicity at %08x' % source)
        return False
    if existing:
        raise RuntimeError('DATA source occupied at %08x' % source)
    ref = references.addMemoryReference(toAddr(source), toAddr(int(item['to'], 16)),
                                         RefType.DATA, SourceType.USER_DEFINED,
                                         int(item['operand']))
    references.setPrimary(ref, bool(item['primary']))
    return True

def transaction_info_row(owned_transaction_id=None):
    info = currentProgram.getCurrentTransactionInfo()
    if info is None:
        return None
    result = {
        'present': True,
        'class_name': unicode(info.getClass().getName()),
    }
    if owned_transaction_id is not None:
        result['owned_transaction_id'] = long(owned_transaction_id)
    return result

def failure_payload(phase, error, progress=None):
    payload = {
        'status': 'FAIL', 'phase': phase, 'mode': MODE,
        'FAIL': len(FAILS), 'failures': FAILS,
        'error': unicode(error), 'traceback': traceback.format_exc(),
        'semantic_actions_applied': False,
        'post_verified': False,
    }
    if progress is not None:
        payload.update(progress)
    return payload



def read_bound(relative):
    if relative not in INPUT_HASHES or file_hash(os.path.join(ROOT,relative))!=INPUT_HASHES[relative]:
        raise RuntimeError('Frozen input '+relative)
    return read_json_path(os.path.join(ROOT,relative))


def bound_record_artifact(row):
    if type(row) is not dict or set(row)!=set(('path','size','sha256')):
        raise RuntimeError('Exact Root-relative artifact record required')
    relative=row['path']
    if not isinstance(relative,basestring) or relative.startswith(('/','\\')) or '..' in relative.split('/') or '\\' in relative:
        raise RuntimeError('Root-relative immutable artifact path')
    if relative not in INPUT_HASHES or INPUT_HASHES[relative]!=row['sha256'] or not strict_integer(row['size']):
        raise RuntimeError('Record must be directly bound by INPUT_HASHES')
    path=os.path.join(ROOT,relative)
    if not os.path.isfile(path) or os.path.getsize(path)!=row['size']:
        raise RuntimeError('Bound artifact exact size')
    return read_bound(relative)


def apply_external_data_linkages():
    for row in PRIMITIVES['external_word_linkages']:
        value=int(row['address'],16);at=toAddr(value)
        if row['address']!='080d8d78' or value in SOURCE_LABEL_ADDRESSES or (memory.getInt(at)&0xffffffff)!=row['value']:raise RuntimeError('Exact external R7 source')
        metadata_assert('external original symbols',[symbol_row(x) for x in symbols.getSymbols(at)],row['before']['symbols'])
        metadata_assert('external existing dtype',data_row(listing.getDefinedDataAt(at)),row['before']['data_at'])
        ref=dict({'from':row['address'],'to':row['target']},operand=0,type='DATA',source='USER_DEFINED',primary=True)
        if not add_data_ref(value,ref):raise RuntimeError('New external DATA existed')
        COUNTS['EXTERNAL_REF_ADD']+=1;COUNTS['DATA_REF_ADD']+=1
        listing.setComment(at,CodeUnit.EOL_COMMENT,row['eol_after']);COUNTS['EXTERNAL_EOL']+=1
        metadata_assert('external DEFAULT DAT all symbols retained',[symbol_row(x) for x in symbols.getSymbols(at)],row['before']['symbols'])


def apply_r7_data():
    r7=PRIMITIVES['R7']
    for index,row in enumerate(r7['cells']):
        value=int(row['address'],16);at=toAddr(value)
        if (memory.getInt(at)&0xffffffff)!=row['value']:raise RuntimeError('R7 original bytes')
        if index<9:
            metadata_assert('R7 existing pointer dtype',data_row(listing.getDefinedDataAt(at)),row['before']['data_at'])
            metadata_assert('R7 existing pointer ref cores',sorted_rows(exact_ref_cores(value)),sorted_rows([ref_core(x) for x in row['before']['references_from']]))
            COUNTS['R7_POINTER_PRESERVE']+=1
        else:
            if row['address']!='09e494a4' or row['value']!=0 or row['dtype_policy']!='CREATE_DWORD4_ONLY':raise RuntimeError('Exact R7 NULL scalar scope')
            for delta in range(4):
                here=at.add(delta)
                if listing.getDefinedDataContaining(here) is not None or listing.getInstructionContaining(here) is not None or functions.getFunctionContaining(here) is not None or tmode_at(here)!=0 or (memory.getByte(here)&255)!=0:raise RuntimeError('R7 NULL four undefined bytes')
            if list(symbols.getSymbols(at)) or exact_ref_cores(value):raise RuntimeError('R7 NULL original empty symbols/refs')
            data=listing.createData(at,DWordDataType.dataType,4)
            if data is None or data.getLength()!=4 or unicode(data.getDataType().getPathName())!='/dword':raise RuntimeError('R7 NULL DWORD')
            if list(symbols.getSymbols(at)) or exact_ref_cores(value):raise RuntimeError('R7 NULL no labels or refs')
            COUNTS['R7_DWORD']+=1


def verify_live_namespaces_and_name_collisions():
    wanted=set(NEW_USER_LABELS.values())|set(row['name_after'] for row in PRIMITIVES['FUNC_RENAME'])
    if len(wanted)!=92:raise RuntimeError('92 distinct proposed names required')
    namespace_ids=set(long(BEFORE_FUNCTIONS[int(row['address'],16)]['symbol']['id']) for row in PRIMITIVES['FUNC_RENAME'])
    if len(namespace_ids)!=2:raise RuntimeError('Two distinct existing Function identities')
    identities=set();iterator=symbols.getAllSymbols(True)
    while iterator.hasNext():
        item=iterator.next();identity=long(item.getID())
        if not 0<identity<2**63 or identity in identities:raise RuntimeError('Complete live identity enumeration')
        identities.add(identity)
        if unicode(item.getName()) in wanted or unicode(item.getName(True)) in wanted:raise RuntimeError('Actual API new-name collision')
        parent=item.getParentNamespace();seen=set()
        while parent is not None and parent!=global_ns:
            namespace_id=long(parent.getID())
            if namespace_id in seen:raise RuntimeError('Namespace parent cycle')
            if namespace_id in namespace_ids:raise RuntimeError('Renamed Function namespace has descendants')
            seen.add(namespace_id);parent=parent.getParentNamespace()
    if identities!=ALL_BEFORE_IDS:raise RuntimeError('All84462 live BEFORE identities exact')
    return dict(all_old_IDs=len(identities),new_name_checks=len(wanted),namespace_descendants=0)


def artifact(name):
    return read_bound('output/refine-run-20261128-f18/'+name)

ROOT_FULL_PRESTATE = artifact('root-seg3-full-native-before-v2.json')
PROPERTIES_BEFORE=artifact('root-seg3-full-properties-before-v1.json')
LABEL_CLOSURE_BEFORE=artifact('root-seg3-full-closure-before-v2.json')
PRIMITIVES = artifact('f18-seg3-semantic-primitives-v3.json')
NATIVE_AFTER = artifact('f18-seg3-expected-native-model-v1.json')
PROPERTY_AFTER = artifact('f18-seg3-expected-properties-model-v1.json')
LABEL_CLOSURE_AFTER = artifact('f18-seg3-expected-closure-model-v1.json')
BINDING=artifact('f18-seg3-mode-b-inputs-v1.json')
STATIC_ID_BEFORE = bound_record_artifact(BINDING['all_static_ids'])
ALL_ID_BEFORE = bound_record_artifact(BINDING['all_dynamic_ids'])
FROZEN_ODD_IDS=set()
COLLECTOR_INPUTS=[artifact(name) for name in COLLECTOR_INPUT_NAMES]
configure_scope(*(COLLECTOR_INPUTS+[STATIC_ID_BEFORE,ALL_ID_BEFORE]))
bind_program(currentProgram,toAddr)


def all_states(tree):
    result={}
    for table,key in [('slots','state'),('words','state'),('targets','exact')]:
        for row in tree[table]:
            a=int(row[key]['address'],16)
            if a in result:metadata_assert('duplicate complete state',result[a],row[key])
            result[a]=row[key]
    return result

BEFORE_STATES=all_states(ROOT_FULL_PRESTATE)
AFTER_STATES=all_states(NATIVE_AFTER)
BEFORE_FUNCTIONS=dict((int(x['entry'],16),x) for x in ROOT_FULL_PRESTATE['functions'])
NEW_USER_LABELS=dict((x['address'],x['name_after']) for x in PRIMITIVES['primary_changes'] if x['role']!='Function_rename')
SOURCE_LABEL_ADDRESSES=set(int(x['address'],16) for x in PRIMITIVES['primary_changes'] if x['role']=='source_USER_primary')
TARGET_MATERIALIZATIONS=set(int(x['address'],16) for x in PRIMITIVES['target_plans'] if x['native_action']=='CREATE_USER_PRIMARY_REPLACE_DEFAULT_PRESERVE_NONDEFAULT_ALIASES')
COUNTS=dict((key,0) for key in EXPECTED_COUNTS)


def verify_inputs():
    for relative,digest in INPUT_HASHES.items():
        if file_hash(os.path.join(ROOT,relative))!=digest:raise RuntimeError('Frozen input '+relative)
    for name in ('f18-seg3-semantic-review-final-v2.json','root-seg3-model-independent-review-v1.json','f18-seg3-source-plan-subset-review-v1.json'):
        approved=artifact(name)
        if approved['status']!='PASS' or not strict_integer(approved['finding_count'],0):raise RuntimeError('Independent semantic/model/subset PASS required')
    if (len(PRIMITIVES['words']),len(PRIMITIVES['plates']),len(PRIMITIVES['instruction_eol']),len(NEW_USER_LABELS),len(TARGET_MATERIALIZATIONS),len(SOURCE_LABEL_ADDRESSES),len(FROZEN_ODD_IDS))!=(87,21,8,90,3,87,0):
        raise RuntimeError('Exact approved Seg2 scopes')
    literal_roles=dict((x['address'],x['name_after']) for x in PRIMITIVES['primary_changes'] if x['role']=='source_USER_primary')
    target_roles=dict((x['address'],x['name_after']) for x in PRIMITIVES['primary_changes'] if x['role']=='target_USER_primary')
    literal_policies=dict((x['address'],x['slot_label']) for x in PRIMITIVES['words'] if x['slot_label_policy']==LITERAL_LABEL_POLICY)
    target_policies=dict((x['address'],x['name']) for x in PRIMITIVES['target_plans'] if x['native_action']=='CREATE_USER_PRIMARY_REPLACE_DEFAULT_PRESERVE_NONDEFAULT_ALIASES')
    shared=dict((a,literal_roles[a]) for a in set(literal_roles)&set(target_policies))
    metadata_assert('no shared source/target',shared,{})
    metadata_assert('exact87 literal policies and roles',literal_policies,literal_roles)
    metadata_assert('exact3 independent target roles',target_policies,target_roles)
    join_roles=dict((x['address'],x['name_after']) for x in PRIMITIVES['primary_changes'] if x['role']=='R4_join_USER_primary')
    metadata_assert('no join USER roles',join_roles,dict((x['address'],x['name']) for x in PRIMITIVES['join_plans']))
    if shared or join_roles or len(set(literal_roles)|set(target_roles))!=90:raise RuntimeError('90 unique USER labels')
    if SOURCE_LABEL_ADDRESSES!=set(int(a,16) for a in literal_roles) or TARGET_MATERIALIZATIONS!=set(int(a,16) for a in target_policies):raise RuntimeError('Exact USER role sets')
    if any(x['slot_label_policy']!=LITERAL_LABEL_POLICY for x in PRIMITIVES['words']):raise RuntimeError('Exact source label policy')
    if PRIMITIVES['R4'] or PRIMITIVES['section5_1']:
        raise RuntimeError('No new code or section5_1 actions')
    if PRIMITIVES['signature_policy']!='DOC_ONLY_NO_NATIVE_SIGNATURE_RETURN_PARAMETER_CALLING_CONVENTION_STACK_BODY_OR_FLOW_SETTERS':raise RuntimeError('No ABI/body writes')
    if set(row['address'] for row in PRIMITIVES['derived_symbol_name_updates'])!=set(('080d8805',)):raise RuntimeError('Exact single existing odd symbol')
    for row in PRIMITIVES['derived_symbol_name_updates']:
        metadata_assert('automatic odd full BEFORE state',BEFORE_STATES[int(row['address'],16)],row['before'])
    for address in range(0x09e49484,0x09e494a8,4):
        if BEFORE_STATES[address]['primary_symbol'] is not None or BEFORE_STATES[address]['symbols']:raise RuntimeError('Callback sources have no primary/ID')
    metadata_assert('complete Main scope',ROOT_FULL_PRESTATE['counts'],dict(functions=526,words=2656,slots=25110,targets=411,extra_units=38116))
    metadata_assert('complete Tiny scope',LABEL_CLOSURE_BEFORE['counts'],dict(slots=41679,incoming=21376,seeds=25110,typed_pointer_edges=2251))
    if len(BEFORE_STATES)!=25169 or len(ROOT_FULL_PRESTATE['segment_equates'])!=157 or len(PROPERTIES_BEFORE['rows'])!=55285 or PROPERTIES_BEFORE['input_instruction_slots']!=20436:raise RuntimeError('Complete union observations')
    if len(NULLABLE_PROPERTY_HEADS)!=3052:raise RuntimeError('Exact3052 NULL whitelist')
    if PROPERTIES_BEFORE['query_kind']!='ROOT_F18_SEG3_NATIVE_FUNCTION_UNION_INSTRUCTION_PROPERTIES_PRESTATE_V1' or LABEL_CLOSURE_BEFORE['query_kind']!='ROOT_F16_SEG6_COMPLETE_CODE_AND_TYPED_LABEL_CLOSURE_GETTER_ONLY_V1':raise RuntimeError('Explicit native query wires')
    if set(ROOT_FULL_PRESTATE['protected_previous_modules'])!=set(('17_duelfield_pack_frame',)):raise RuntimeError('Complete old17 view required')
    metadata_assert('old17 four fields complete BEFORE',ROOT_FULL_PRESTATE['protected_previous_modules']['17_duelfield_pack_frame'],bound_record_artifact(BINDING['previous_module_before']))
    metadata_assert('old17 four fields unchanged AFTER',NATIVE_AFTER['protected_previous_modules'],ROOT_FULL_PRESTATE['protected_previous_modules'])
    for row in PRIMITIVES['words']:metadata_assert('word full BEFORE',BEFORE_STATES[int(row['address'],16)],row['before'])
    for row in PRIMITIVES['target_plans']:metadata_assert('target full BEFORE',BEFORE_STATES[int(row['address'],16)],row['before'])
    for row in PRIMITIVES['plates']:metadata_assert('plate full BEFORE',BEFORE_FUNCTIONS[int(row['entry'],16)],row['before_full_function'])
    renamed=dict((row['address'],row['name_after']) for row in PRIMITIVES['FUNC_RENAME'])
    for row in PRIMITIVES['FUNC_RENAME']:
        metadata_assert('rename address BEFORE',BEFORE_STATES[int(row['address'],16)],row['before'])
        metadata_assert('rename complete Function BEFORE',BEFORE_FUNCTIONS[int(row['address'],16)],row['before_full_function'])
    for row in PRIMITIVES['instruction_eol']:
        address=int(row['address'],16);state=BEFORE_STATES[address];owner=BEFORE_FUNCTIONS[int(row['source_owner_entry'],16)]
        metadata_assert('Instruction EOL whole BEFORE state',state,row['before'])
        if state['instruction'] is None or state['function_containing']!=owner['name']:raise RuntimeError('Instruction EOL exact BEFORE owner name')
        if not any(int(lo,16)<=address<int(hi,16) for lo,hi in owner['body_ranges']):raise RuntimeError('Instruction EOL owner body membership')
        if row['source_owner_name']!=owner['name']:raise RuntimeError('Seg3 Instruction EOL records exact BEFORE owner name')
    texts=[row['eol_after'] for row in PRIMITIVES['words']]+[row['eol_after'] for row in PRIMITIVES['external_word_linkages']]+[row['after'] for row in PRIMITIVES['instruction_eol']]+[row['plate_after'] for row in PRIMITIVES['plates']]
    if len(texts)!=117 or any(not isinstance(text,basestring) or len(text)>500 or any(ord(char)>127 for char in text) for text in texts):raise RuntimeError('Exact117 ASCII comments')
    r7=PRIMITIVES['R7']
    if type(r7) is not dict or r7['start']!='09e49480' or r7['end_exclusive']!='09e494a8' or r7['size']!=40 or len(r7['cells'])!=10 or r7['preserved_pointer_cells']!=9 or r7['new_default_references']!=0 or r7['NULL_new_DWORD_address']!='09e494a4':raise RuntimeError('Exact R7 pointer9 plus NULL table')
    if [int(row['address'],16) for row in r7['all_byte_and_boundary_before']]!=list(range(0x09e4947c,0x09e494ac)):raise RuntimeError('All48 R7 bytes and both adjacent words')
    for row in r7['all_byte_and_boundary_before']:metadata_assert('R7 whole byte BEFORE',BEFORE_STATES[int(row['address'],16)],row)
    for row in r7['cells']:metadata_assert('R7 whole cell BEFORE',BEFORE_STATES[int(row['address'],16)],row['before'])
    if len(PRIMITIVES['external_word_linkages'])!=1 or len(PRIMITIVES['external_data_eol'])!=1:raise RuntimeError('Exact one external DATA/EOL')
    row=PRIMITIVES['external_word_linkages'][0]
    if row['address']!='080d8d78' or row['primary_policy']!='PRESERVE_DEFAULT_NAME_ID_NAMESPACE_SOURCE_AND_SYMBOL_BAG':raise RuntimeError('Exact external DAT-preserving action')
    metadata_assert('external whole address BEFORE',BEFORE_STATES[int(row['address'],16)],row['before'])
    if BEFORE_STATES[0x09e49480]['primary_symbol']['id']!=4611686018593363072:raise RuntimeError('R7 base exact DEFAULT identity')
    if any(state['primary_symbol'] is None or state['primary_symbol']['source']!='DEFAULT' or state['symbols']!=[state['primary_symbol']] for value,state in BEFORE_STATES.items() if value in set(int(a,16) for a in NEW_USER_LABELS)):raise RuntimeError('All90 observed singleton DEFAULT replacements; no EMPTY or nonDEFAULT aliases')
    snapshot=read_json(SNAPSHOT_NAME);baseline=artifact('root-source-baseline-f18seg3.json')
    additions=set(['tools/ghidra-labeling/RefineF18Seg3.py']+['doc/dev/refine/F18-Seg-3.'+suffix for suffix in ('proposal.md','review.md','slots.md','plates.md')])
    if not strict_integer(snapshot['file_count'],310) or set(snapshot['files'])!=set(baseline['files'])|additions:raise RuntimeError('source310 exact membership')
    for relative,row in snapshot['files'].items():
        if not strict_sized_hash_row(row):raise RuntimeError('Strict sized snapshot row')
        if relative in baseline['files']:metadata_assert('source305 baseline row',row,baseline['files'][relative])
        for base,digest in ((ROOT,row['sha256']),(os.path.join(ROOT,snapshot['snapshot_directory']),row['snapshot_sha256'])):
            path=os.path.join(base,relative)
            if os.path.getsize(path)!=row['size'] or file_hash(path)!=digest:raise RuntimeError('source310 live/copy drift '+relative)


def ensure_user_label(value,name):
    before=BEFORE_STATES[value]['symbols']
    metadata_assert('whole original symbols before new USER',[symbol_row(x) for x in symbols.getSymbols(toAddr(value))],before)
    state=BEFORE_STATES[value]
    singleton=(len(before)==1 and before[0]['source']=='DEFAULT' and state['symbol_count']==1 and state['primary_symbol']==before[0])
    empty=(value in set(int(a,16) for a in NEW_USER_LABELS) and before==[] and state['symbol_count']==0 and state['primary_symbol'] is None)
    if not (singleton or empty):raise RuntimeError('Exact single DEFAULT or approved EMPTY USER before new USER')
    symbol=symbols.createLabel(toAddr(value),name,global_ns,SourceType.USER_DEFINED);symbol.setPrimary()
    primary=symbols.getPrimarySymbol(toAddr(value))
    if primary is None or primary.getID()!=symbol.getID() or unicode(primary.getName(True))!=name or not primary.isPrimary() or primary.getParentNamespace()!=global_ns or len(list(symbols.getSymbols(toAddr(value))))!=1:raise RuntimeError('New Global USER primary failed')








def apply_plates():
    for row in PRIMITIVES['plates']:
        at=toAddr(int(row['entry'],16));fn=functions.getFunctionAt(at)
        if fn is None or unicode(fn.getName())!=row['name_after']:raise RuntimeError('PLATE Function precondition')
        listing.setComment(at,CodeUnit.PLATE_COMMENT,row['plate_after']);COUNTS['PLATE']+=1


def apply_instruction_eols():
    for row in PRIMITIVES['instruction_eol']:
        at=toAddr(int(row['address'],16));owner=functions.getFunctionContaining(at)
        if listing.getInstructionAt(at) is None or owner is None:raise RuntimeError('Instruction EOL requires real owner/InstructionAt')
        rename_after=dict((entry['address'],entry['name_after']) for entry in PRIMITIVES['FUNC_RENAME'])
        expected_owner=rename_after.get(row['source_owner_entry'],row['source_owner_name'])
        if long(owner.getEntryPoint().getOffset())!=int(row['source_owner_entry'],16) or unicode(owner.getName())!=expected_owner:
            raise RuntimeError('Instruction EOL AFTER rename owner')
        if listing.getComment(CodeUnit.EOL_COMMENT,at)!=row['before']['eol']:raise RuntimeError('Instruction EOL exact old comment')
        listing.setComment(at,CodeUnit.EOL_COMMENT,row['after']);COUNTS['INSTRUCTION_EOL']+=1


# Candidate-only source fragment. Root alone invokes the actual Program entry.
def apply_all_user_labels():
    for row in PRIMITIVES['primary_changes']:
        role=row['role']
        if role=='Function_rename':continue
        ensure_user_label(int(row['address'],16),row['name_after'])
        if role=='source_USER_primary':COUNTS['SOURCE_LABEL']+=1
        elif role=='target_USER_primary':COUNTS['TARGET_LABEL']+=1
        else:raise RuntimeError('Unapproved USER role')
    for row in PRIMITIVES['target_plans']:
        if row['native_action']=='CREATE_USER_PRIMARY_REPLACE_DEFAULT_PRESERVE_NONDEFAULT_ALIASES':
            if int(row['address'],16) in SOURCE_LABEL_ADDRESSES:raise RuntimeError('F18Seg3 has no shared source/target')
        elif row['native_action']=='PRESERVE_EXISTING_USER_NAME_ID_METADATA':
            metadata_assert('preserved existing USER target',symbol_row(symbols.getPrimarySymbol(toAddr(int(row['address'],16)))),row['before']['primary_symbol'])
            COUNTS['TARGET_USER_PRESERVE']+=1
        else:raise RuntimeError('Unapproved target action')
    identities={}
    for address,name in NEW_USER_LABELS.items():
        value=int(address,16);symbol=symbol_row(symbols.getPrimarySymbol(toAddr(value)))
        if symbol['name']!=name or symbol['source']!='USER_DEFINED' or symbol['namespace_id']!=0:raise RuntimeError('USER phase identity')
        identities[value]=symbol
    if len(identities)!=90 or len(set(s['id'] for s in identities.values()))!=90:raise RuntimeError('90 distinct USER identities')
    return identities

def verify_created_user_labels(identities):
    if len(identities)!=90:raise RuntimeError('90 retained USER labels')
    for value,symbol in identities.items():
        metadata_assert('retained whole USER primary',symbol_row(symbols.getPrimarySymbol(toAddr(value))),symbol)
        metadata_assert('retained singleton USER',[symbol_row(x) for x in symbols.getSymbols(toAddr(value))],[symbol])

def apply_function_names():
    for row in PRIMITIVES['FUNC_RENAME']:
        value=int(row['address'],16);fn=functions.getFunctionAt(toAddr(value))
        if fn is None or unicode(fn.getName())!=row['name_before'] or long(fn.getSymbol().getID())!=BEFORE_FUNCTIONS[value]['symbol']['id']:raise RuntimeError('Function rename precondition')
        fn.setName(row['name_after'],SourceType.USER_DEFINED);COUNTS['FUNCTION_RENAME']+=1
    for row in PRIMITIVES['derived_symbol_name_updates']:
        want=dict(row['before']['primary_symbol']);want.update(name=row['name_after'],qualified_name=row['qualified_name_after'])
        metadata_assert('automatic existing DEFAULT name projection',symbol_row(symbols.getPrimarySymbol(toAddr(int(row['address'],16)))),want)
        COUNTS['DERIVED_NAME_CHECK']+=1


def apply_slots():
    for row in PRIMITIVES['words']:
        value=int(row['address'],16);at=toAddr(value)
        if (memory.getInt(at)&0xffffffff)!=row['value']:raise RuntimeError('ROM word mismatch')
        metadata_assert('exact existing word dtype',data_row(listing.getDefinedDataAt(at)),row['before']['data_at'])
        action=row['kind']
        if action=='EQ':
            if not ensure_equate(row['constant'],long(row['value'])&0xffffffff,value,0):raise RuntimeError('New equate binding already existed')
            COUNTS['EQ_ADD']+=1
        elif action=='REF_ADD':
            ref=dict({'from':row['address'],'to':row['target']},operand=0,type='DATA',source='USER_DEFINED',primary=True)
            if not add_data_ref(value,ref):raise RuntimeError('New DATA reference already existed')
            COUNTS['REF_ADD']+=1;COUNTS['DATA_REF_ADD']+=1
        elif action=='REF_PRESERVE':
            metadata_assert('preserved existing reference cores',sorted_rows(exact_ref_cores(value)),sorted_rows([ref_core(x) for x in row['before']['references_from']]))
            COUNTS['REF_PRESERVE']+=1
        else:raise RuntimeError('Unknown word action')
        if row['slot_label_policy']!=LITERAL_LABEL_POLICY or value not in SOURCE_LABEL_ADDRESSES:raise RuntimeError('Exact current literal policy')
        symbol=symbols.getPrimarySymbol(at)
        if symbol is None or unicode(symbol.getName(True))!=row['slot_label'] or symbol.getSource()!=SourceType.USER_DEFINED:raise RuntimeError('Already-created source USER required')
        listing.setComment(at,CodeUnit.EOL_COMMENT,row['eol_after']);COUNTS['SOURCE_EOL']+=1


def apply_all():
    # R7 base DEFAULT name depends on Function+1: create all primaries first.
    identities=apply_all_user_labels()
    apply_function_names()
    apply_r7_data()
    apply_slots()
    apply_external_data_linkages()
    apply_plates()
    verify_created_user_labels(identities)

def runtime_capture():return capture()


def expected_before_bundle():
    return dict(status='F18_GENERIC_READONLY_NATIVE_BUNDLE_V1',program_name=ROOT_FULL_PRESTATE['program_name'],function_count=ROOT_FULL_PRESTATE['function_count'],native=ROOT_FULL_PRESTATE,instruction_properties=PROPERTIES_BEFORE,label_closure=LABEL_CLOSURE_BEFORE)


def verify_prestate(pre,recapture):
    metadata_assert('complete BEFORE',pre,expected_before_bundle())
    verify_live_namespaces_and_name_collisions()
    if recapture:
        capture_before_inventory();metadata_assert('same Program complete BEFORE',runtime_capture(),pre)


def expected_post_bundle(current):
    observed=all_states(current['native']);bindings={}
    for address,name in NEW_USER_LABELS.items():
        value=int(address,16);symbol=observed[value]['primary_symbol'];identity=symbol['id']
        if not strict_integer(identity) or not 0<identity<2**63 or identity in ALL_BEFORE_IDS:raise RuntimeError('New USER identity '+address)
        token='DYNAMIC_USER_ID:'+name;bindings[token]=identity
        metadata_assert('whole new USER '+address,symbol,bind_dynamic(AFTER_STATES[value]['primary_symbol'],{token:identity}))
    if len(bindings)!=90 or len(set(bindings.values()))!=90:raise RuntimeError('Distinct90 new USER identities')
    result=expected_before_bundle();result.update(native=NATIVE_AFTER,instruction_properties=PROPERTY_AFTER,label_closure=LABEL_CLOSURE_AFTER)
    return bind_dynamic(result,bindings)


def verify_post(pre):
    current=runtime_capture()
    observation_name='f18-seg3-'+MODE+'-complete-post-'+EVIDENCE_VERSION+'.json'
    # Retain complete actual observation even if a later model/count check
    # rejects it. O_EXCL never replaces a previous observation.
    atomic_write_claim(observation_name,current)
    metadata_assert('complete POST',current,expected_post_bundle(current))
    if MODE in ('apply','fullrollback'):metadata_assert('exact action counts',COUNTS,EXPECTED_COUNTS)
    return current


def verify_plan(plan,prestate_hash):
    if plan.get('status')!='F18_SEG3_PLAN_FROZEN':raise RuntimeError('Frozen runtime plan required')
    required=dict(static_generation=1,runtime_evidence_version=EVIDENCE_VERSION,script_sha256=file_hash(getSourceFile().getAbsolutePath()),prestate_sha256=prestate_hash,source_snapshot_manifest=SNAPSHOT_NAME,source_snapshot_sha256=file_hash(os.path.join(RUN,SNAPSHOT_NAME)),fresh_proof_sha256=file_hash(os.path.join(RUN,FRESH_PROOF_NAME)),counts=EXPECTED_COUNTS,analysis_freeze_sha256=ANALYSIS_FREEZE_SHA256,analysis_review_sha256=ANALYSIS_REVIEW_SHA256)
    metadata_assert('exact runtime plan',plan,dict(required,status='F18_SEG3_PLAN_FROZEN'))
    proof=read_json(FRESH_PROOF_NAME)
    if proof.get('status')!='PASS' or proof.get('fresh_sha256')!=prestate_hash or proof.get('script_sha256')!=required['script_sha256']:raise RuntimeError('Fresh proof binding')

def receipt_bindings(save_authorization=None):
    result = {
        'script_sha256': file_hash(getSourceFile().getAbsolutePath()),
        'plan_sha256': file_hash(os.path.join(RUN, PLAN_NAME)),
        'fresh_sha256': file_hash(os.path.join(RUN, PRESTATE_NAME)),
        'fresh_proof_sha256': file_hash(os.path.join(RUN, FRESH_PROOF_NAME)),
        'source_snapshot_sha256': file_hash(os.path.join(RUN, SNAPSHOT_NAME)),
        'freeze_sha256': INPUT_HASHES['output/refine-run-20261128-f18/f18-seg3-semantic-firststage-final-v3.json'],
        'review_sha256': INPUT_HASHES['doc/dev/refine/F18-Seg-3.review.md'],
    }
    if save_authorization is not None:
        result.update(save_authorization['bindings'])
        result.update({
            'grant_sha256': save_authorization['grant_sha256'],
            'gate_nonce': save_authorization['gate_nonce'],
            'claim_sha256': save_authorization['claim_sha256'],
        })
    return result

verify_inputs()
if MODE == 'prestate':
    capture_before_inventory()
    result = runtime_capture()
    verify_prestate(result, False)
    write_json(PRESTATE_NAME, result)
    print('STATUS: OK PRESTATE native526 slots25110 allstates25169 props55285 Tiny41679')
elif MODE == 'dry':
    pre = read_json(PRESTATE_NAME)
    verify_prestate(pre, True)
    verify_plan(read_json(PLAN_NAME), file_hash(os.path.join(RUN, PRESTATE_NAME)))
    payload = {
        'status': 'PASS', 'mode': MODE, 'FAIL': 0,
        'semantic_actions_applied': False, 'post_verified': False,
        'post_pass': False, 'rollback_forced': False,
        'rollback_after_capture_pass': False,
        'transaction_committed': False,
        'counts': EXPECTED_COUNTS, 'prestate_sha256': file_hash(os.path.join(RUN, PRESTATE_NAME)),
    }
    payload.update(receipt_bindings())
    write_json('f18-seg3-dry-%s.json' % EVIDENCE_VERSION, payload)
    print('STATUS: OK DRY FAIL=0')
elif MODE in ('fullrollback', 'apply'):
    pre = read_json(PRESTATE_NAME)
    verify_prestate(pre, True)
    verify_plan(read_json(PLAN_NAME), file_hash(os.path.join(RUN, PRESTATE_NAME)))
    tx = None
    owned_open = False
    committed = False
    save_authorization = None
    stage = 'SAVE_AUTHORIZATION' if MODE == 'apply' else 'MANAGED_OUTER_PRECONDITION'
    progress = {
        'semantic_actions_applied': False,
        'post_verified': False,
        'post_pass': False,
        'rollback_after_capture_pass': False,
        'rollback_forced': MODE == 'fullrollback',
        'transaction_committed': False,
        'txn_before_managed_end': None,
        'txn_after_managed_end': None,
        'txn_before_own_start': None,
        'txn_after_own_start': None,
        'txn_before_own': None,
        'txn_before_own_end': None,
        'txn_after_own': None,
        'txn_after_own_end': None,
        'owned_transaction_id': None,
        'end_transaction_return': None,
        'grant_sha256': None,
        'gate_nonce': None,
        'claim_sha256': None,
    }
    try:
        if MODE == 'apply':
            save_authorization = consume_apply_authorization(SAVE_GRANT_SHA_ARG)
            progress['grant_sha256'] = save_authorization['grant_sha256']
            progress['gate_nonce'] = save_authorization['gate_nonce']
            progress['claim_sha256'] = save_authorization['claim_sha256']
        stage = 'MANAGED_OUTER_PRECONDITION'
        progress['txn_before_managed_end'] = transaction_info_row()
        require(progress['txn_before_managed_end'] is not None,
                'MANAGED_OUTER_PRESENT')
        reject('MANAGED_OUTER_PRECONDITION')
        stage = 'MANAGED_OUTER_END'
        this.end(False)
        progress['txn_after_managed_end'] = transaction_info_row()
        exact('MANAGED_OUTER_ENDED', progress['txn_after_managed_end'], None)
        reject('MANAGED_OUTER_END')
        stage = 'MANAGED_OUTER_RESTORE'
        verify_prestate(pre, True)
        reject('MANAGED_OUTER_RESTORE')
        progress['txn_before_own_start'] = transaction_info_row()
        exact('OWNED_TRANSACTION_PRE_NONE', progress['txn_before_own_start'], None)
        reject('OWNED_TRANSACTION_PRE')
        stage = 'OWNED_TRANSACTION_START'
        tx = currentProgram.startTransaction('F18-Seg-3 approved materialization')
        owned_open = True
        progress['owned_transaction_id'] = long(tx)
        progress['txn_after_own_start'] = transaction_info_row(tx)
        progress['txn_before_own'] = progress['txn_after_own_start']
        require(progress['txn_after_own_start'] is not None and
                progress['txn_after_own_start'].get('present') is True and
                long(progress['owned_transaction_id']) == long(tx),
                'OWNED_TRANSACTION_ACTIVE')
        reject('OWNED_TRANSACTION_START')
        stage = 'MUTATION'
        progress['semantic_actions_applied'] = True
        apply_all()
        apply_instruction_eols()
        stage = 'POST'
        verify_post(pre)
        progress['post_verified'] = True
        progress['post_pass'] = True
        progress['txn_before_own_end'] = transaction_info_row(tx)
        exact('OWNED_TRANSACTION_BEFORE_END',
              progress['txn_before_own_end'], progress['txn_after_own_start'])
        reject('OWNED_TRANSACTION_BEFORE_END')
        stage = 'OWNED_TRANSACTION_END'
        progress['end_transaction_return'] = bool(
            currentProgram.endTransaction(tx, MODE == 'apply'))
        owned_open = False
        if MODE == 'apply':
            require(progress['end_transaction_return'] is True,
                    'OWNED_TRANSACTION_APPLY_COMMITTED')
        committed = MODE == 'apply' and progress['end_transaction_return'] is True
        progress['transaction_committed'] = committed
        progress['txn_after_own'] = transaction_info_row()
        progress['txn_after_own_end'] = progress['txn_after_own']
        exact('OWNED_TRANSACTION_ENDED', progress['txn_after_own'], None)
        reject('OWNED_TRANSACTION_END')
        if MODE == 'fullrollback':
            stage = 'ROLLBACK_RESTORE'
            verify_prestate(pre, True)
            reject('ROLLBACK_RESTORE')
            progress['rollback_after_capture_pass'] = True
        payload = {
            'status': 'PASS', 'mode': MODE, 'FAIL': 0,
            'counts': COUNTS,
            'prestate_sha256': file_hash(os.path.join(RUN, PRESTATE_NAME)),
        }
        payload.update(progress)
        payload.update(receipt_bindings(save_authorization))
        write_json('f18-seg3-%s-%s.json' % (MODE, EVIDENCE_VERSION), payload)
        print('STATUS: OK %s FAIL=0 committed=%s' % (MODE.upper(), committed))
    except Exception as error:
        if owned_open:
            try:
                currentProgram.endTransaction(tx, False)
                owned_open = False
                progress['txn_after_own'] = transaction_info_row()
                progress['txn_after_own_end'] = progress['txn_after_own']
                verify_prestate(pre, True)
                progress['rollback_after_capture_pass'] = True
            except Exception:
                progress['rollback_after_capture_pass'] = False
                progress['rollback_restore_error'] = traceback.format_exc()
        write_json('f18-seg3-%s-failure-%s.json' % (MODE, EVIDENCE_VERSION),
                   failure_payload(stage, error, progress))
        print(traceback.format_exc())
        raise
elif MODE == 'check':
    pre = read_json(PRESTATE_NAME)
    plan = read_json(PLAN_NAME)
    verify_plan(plan, file_hash(os.path.join(RUN, PRESTATE_NAME)))
    save_authorization = validate_check_authorization(SAVE_GRANT_SHA_ARG)
    apply_receipt = save_authorization['apply_receipt']
    require(apply_receipt.get('status') == 'PASS' and
            apply_receipt.get('transaction_committed') is True and
            apply_receipt.get('post_verified') is True,
            'CHECK_APPLY_RECEIPT')
    exact('CHECK_APPLY_BINDINGS',
          dict((key, apply_receipt.get(key))
               for key in receipt_bindings(save_authorization)),
          receipt_bindings(save_authorization))
    reject('CHECK_BINDINGS')
    verify_post(pre)
    payload = {
        'status': 'PASS', 'mode': MODE, 'FAIL': 0,
        'semantic_actions_applied': False, 'post_verified': True,
    }
    payload.update(receipt_bindings(save_authorization))
    write_json('f18-seg3-persisted-check-%s.json' % EVIDENCE_VERSION, payload)
    print('STATUS: OK CHECK FAIL=0')




