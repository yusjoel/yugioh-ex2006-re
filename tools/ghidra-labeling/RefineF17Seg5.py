# -*- coding: ascii -*-
#@runtime Jython
#@category Ygo-ex2006.Refine
# F17-Seg5 approved labels/equates/comments/renames only; no R4/R7/type/body/ABI/override. Root controls every native invocation.
import csv,json,os,traceback,hashlib,re
from collections import Counter
from ghidra.program.model.listing import CodeUnit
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
RUN=os.path.join(ROOT,'output','refine-run-20261120-f17')
EVIDENCE_VERSION='v1'
PLAN_NAME='f17-seg5-plan-v1.json'
PRESTATE_NAME='f17-seg5-fresh-full-prestate-v1.json'
SNAPSHOT_NAME='f17-seg5-source-snapshot-preapply-v2.json'
FRESH_PROOF_NAME='f17-seg5-fresh-canonical-proof-v1.json'
AUTH_CONTRACT_NAME='f17-seg5-once-save-contract-v1.json'
GRANT_NAME='root-f17-seg5-implementation-gate.json'
ROOT_ATTEMPT_NAME='f17-seg5-apply-once-v1.json'
SCRIPT_CLAIM_NAME='f17-seg5-script-apply-claim-v1.json'
APPLY_RECEIPT_NAME='f17-seg5-apply-v1.json'
PHASE1A_MANIFEST_NAME='f17-seg5-phase1a-manifest-v1.json'
PHASE1_MANIFEST_NAME='f17-seg5-phase1-manifest-v1.json'
PHASE1_AUDIT_NAME='f17-seg5-phase1-static-review-v1.json'
FAILS=[]
is_lower_hex64=lambda value:isinstance(value,basestring) and len(value)==64 and re.match(r'^[0-9a-f]{64}$',value) is not None


INPUT_HASHES = {'doc/dev/refine/F17-Seg-5.plates.md': '33f4d4c1b5ddb743fdb2c8a6b24b196a1e467611ecddf3b7583642c05baf8adb', 'doc/dev/refine/F17-Seg-5.proposal.md': '420931a229e19a18533a081d83c8d15be07a5bcda8307a8644d9484edd1aaac2', 'doc/dev/refine/F17-Seg-5.review.md': '9c9d0b951f0bd39a55ca33ea4be650758034229145b555e7d9bb0ef3cc16c48b', 'doc/dev/refine/F17-Seg-5.slots.md': 'a95b879f9c2076fc8595ea362c03b7802c156fd00127141aecf7a0a128b55e64', 'output/refine-run-20261120-f17/empty-input-v1.json': '37517e5f3dc66819f61f5a7bb8ace1921282415f10551d2defa5c3eb0985b570', 'output/refine-run-20261120-f17/f17-seg4-source-landing-pins-v1.json': '00e484f42b3fa35fb91ac19cef72b767e04a7cf69ca535d9312b666d5a6b439a', 'output/refine-run-20261120-f17/f17-seg5-R5-full-comment-scan-final-v1.json': '3ddad9764c0200b50980cd60092afa5c25eb3e505a28c3c07af786e8ffe5b4b9', 'output/refine-run-20261120-f17/f17-seg5-ROM-target-refscan-final-v1.json': '2a73686252de93a4d0abc0f09b79b072d511d3c15878a8084c2328da6f397539', 'output/refine-run-20261120-f17/f17-seg5-collector-static-partial-final-v1.json': '2fe8b95665807cfbc1e1811daaefb5e40425fd82473ef87a390745435a027666', 'output/refine-run-20261120-f17/f17-seg5-existing-constant-evaluation-partial-v1.json': '1272f5e2ae7a6021c42c95904d5e65b9da3df1e555e9d3402104db07c209d9c5', 'output/refine-run-20261120-f17/f17-seg5-expected-closure-model-v1.json': '7d81fa2768555fecdccde24ec0a2ec9a7a2f0da881033deefc0604f54a1444c8', 'output/refine-run-20261120-f17/f17-seg5-expected-native-model-v1.json': 'bdd06850d89890187a504897ee1acfdb75372614d0e4576b4cc9326b144b9c8b', 'output/refine-run-20261120-f17/f17-seg5-expected-properties-model-v1.json': 'd6652c5141b79fc630e1fa996598d9d741853221a918b3978305653b64b25f47', 'output/refine-run-20261120-f17/f17-seg5-full-scope-partial-manifest-v2.json': 'be6429ddff5cf0901e21a533073265d97fdb977a754937f1e178f83ae9860037', 'output/refine-run-20261120-f17/f17-seg5-function-pointer-refscan-final-v1.json': '25fe4a84f1b8fbb728321b9751bd3e0ce05579399144a95d6d814a4f8c8f14a0', 'output/refine-run-20261120-f17/f17-seg5-gas-projections-v1.json': '8b2464311c385956d451352286e11d420bbbc0985b765b7f430372cae268e3af', 'output/refine-run-20261120-f17/f17-seg5-mode-b-inputs-v1.json': 'b69429cf8bc516c226d09917152fe93f0380889d52110a67cbefb70a6f7b5208', 'output/refine-run-20261120-f17/f17-seg5-model-inputs-v1.json': '2bb8175c03eb5ee0c52be33c8b69e55945b1b3ec106d4b8fecc8ae46d00ea17e', 'output/refine-run-20261120-f17/f17-seg5-model-partial-final-v1.json': 'ca0cd73c5f48d4f889030a66010f01ce090bb90db7340b4e0175701c2022e18c', 'output/refine-run-20261120-f17/f17-seg5-once-save-contract-v1.json': '5ca39887d8dc5d458f653ace72a7b3b356f70e25f0617e87e6634b4e1819fe48', 'output/refine-run-20261120-f17/f17-seg5-post-model-v1.py': 'a1942e64a7f48782b8cf788006759fe48753efbda3bad5e658d4e39ad1646d06', 'output/refine-run-20261120-f17/f17-seg5-r8-evidence-final-v2.json': '3746d9ae91abe762d0da3e80db5198de0e798c10f32af9ea03d68b370e6f9805', 'output/refine-run-20261120-f17/f17-seg5-registry-plan-v1.json': '86894c6d867c5f487d7fb766156d33149ffbdc92b072f005017dc8208dd32043', 'output/refine-run-20261120-f17/f17-seg5-semantic-firststage-final-v1.json': 'b3f8cba7523137db2af325e548ab5016a10b7c56d5b2606b89d14097b836b5d8', 'output/refine-run-20261120-f17/f17-seg5-semantic-primitives-v2.json': 'aaec215c800aa24e083e7daa8e1bffdafa71b506d1fb5f2e4e2e83b926c5ee34', 'output/refine-run-20261120-f17/f17-seg5-semantic-review-final-v1.json': 'c6fa05dd9e44092e8f4b21d9d6c6435613568d12c30bb4eda715e33ce30b1878', 'output/refine-run-20261120-f17/f17-seg5-source-plan-core-partial-v1.json': '80f7cb6eb30195e21aefb5bdce52be84d3885468ff99cc0647b52999d564860b', 'output/refine-run-20261120-f17/f17-seg5-source-plan-input-archive-v1/dto-adapter-source.immutable.txt': '5472177d1856c01db0f2b1fd6cce08bd9e0fb69d289bdb725ad053b3b42da768', 'output/refine-run-20261120-f17/f17-seg5-source-plan-input-archive-v1/inherited-pins312.immutable.json': '699e44e0902c73608e8ecada680fd7b6bf67ae84c1c03cbff74e59b64f33cbbf', 'output/refine-run-20261120-f17/f17-seg5-source-plan-input-archive-v1/manifest.json': 'ea04f3cab7a173fc22459e518d92799b5a80370c4bac0f443aaeb0152b218e79', 'output/refine-run-20261120-f17/f17-seg5-source-plan-layout-partial-v1.json': 'b5b64bc662b411adfa37df66f415ee729d0747a8426c72ed81cf38deb7c2c4c8', 'output/refine-run-20261120-f17/f17-seg5-source-plan-partial-final-v1.json': '8469ca781bb15c3ad83afd81a71b48728e11f464be88723493432c0792a6091d', 'output/refine-run-20261120-f17/f17-seg5-source-plan-selfcheck-v1.json': '0d5d58fbcc603bac99f97b67d10abd5d8d7b56974be46614e92e890b72377af9', 'output/refine-run-20261120-f17/f17-seg5-source-plan-subset-review-v2.json': '1bfd8454f573d09e4486e16abf1be671df5f33a2c5983747da1f0e4f4a934759', 'output/refine-run-20261120-f17/f17-seg5-source-scope-plan-v1.json': '8e1c1cf8f85055d65fcc9d5466ef57a8a88ac922252ab1ba8fc72f4cc170a601', 'output/refine-run-20261120-f17/f17-seg5-static-partial-manifest-v1.json': 'ae4707d9720b95c771904d810525e29062c2c8e8b72a20733ca9ce5463c6fa9a', 'output/refine-run-20261120-f17/f17-seg5-structured-source-copies-final-v1.json': '9d1e8734b1009b3d30ac634c9b8878c493475245ce7d37ffde99853888b9bd4f', 'output/refine-run-20261120-f17/root-f17-seg5-preexisting-newlines-and-inventories-v1.json': '30c9ac07c620148022e6e5850af3a6593127fd8ab8e65bba44cbc249cf2b9c0d', 'output/refine-run-20261120-f17/root-seg5-baseline-final-v1.json': '87899f42ddb82ec8076f5fde229e83602497883ad7dacac542bc3bc8df9f94b4', 'output/refine-run-20261120-f17/root-seg5-custody-final-v1.json': '9603baa00de64fc263297e1d1faacaad7fdaf652a615915343052f9c7b34da1a', 'output/refine-run-20261120-f17/root-seg5-db-backup-v1.json': 'eb4fdba169e449a6517dcb5e4ddc1b1aaed2ba4799ae95de8ccfef66f79bd2df', 'output/refine-run-20261120-f17/root-seg5-extra-source-owners-final-v1.json': '73eff086a7340b4f8ed5f63f3e04577d72cc9890162aa7c991938b10b63e0ee5', 'output/refine-run-20261120-f17/root-seg5-full-before-final-v1.json': '7f0edee35c37f5f9962dc1df3c88dcac24046b26d659c088d812a1755637347d', 'output/refine-run-20261120-f17/root-seg5-full-before-query-plan-v2.json': 'fc9f12e758ff783cd00a3b8e6971359cdaac91cdfa381e4ab165ca39802bb9c7', 'output/refine-run-20261120-f17/root-seg5-full-closure-before-v2.json': '41bf61b3e467007b50b0fffadec6c18b94e03871ea90fa2602980e762085d926', 'output/refine-run-20261120-f17/root-seg5-full-closure-before-v2.json.db-gate.json': '92d871d3399f759c136dac87a3c7d9ab9be331cd8a45b81a3ffc00555de2d767', 'output/refine-run-20261120-f17/root-seg5-full-native-before-v2.json': '4cf2fedbdb53987c8d1705fe8b0a87b7c3ccb677c04eec9c1d7dae82bf277ec4', 'output/refine-run-20261120-f17/root-seg5-full-native-before-v2.json.db-gate.json': '92d871d3399f759c136dac87a3c7d9ab9be331cd8a45b81a3ffc00555de2d767', 'output/refine-run-20261120-f17/root-seg5-full-properties-before-v2.json': '0ddbed7ab739b90f855a5b8bcbd166ac691730d87b1293efe17b5f9987f7bc45', 'output/refine-run-20261120-f17/root-seg5-full-properties-before-v2.json.db-gate.json': '92d871d3399f759c136dac87a3c7d9ab9be331cd8a45b81a3ffc00555de2d767', 'output/refine-run-20261120-f17/root-seg5-global-dynamic-ids-v1.json': '521ad355031faebe42502e7bfa7703355882d71edd5ecd468dcec3c983ccf9c4', 'output/refine-run-20261120-f17/root-seg5-global-ids-final-v1.json': '3e106845c0e5752b93c405b73cd657efa7c417a9f0005dcde29ff4fb0115d311', 'output/refine-run-20261120-f17/root-seg5-global-static-ids-v1.json': '356738e3df7bdf82e51b470caf9f29b0213f48fd7e5e25350bd08f485fa72206', 'output/refine-run-20261120-f17/root-seg5-initial-ids-query-plan-v1.json': '65314cd103f5dee01aa5d293215ab93e6fd445a0dc6de4a2f98082c25ae58b98', 'output/refine-run-20261120-f17/root-seg5-initial-ids-query-plan-v1.json.db-gate.json': 'ddc741338eeabe0c2eb2e91560f9b071fc2df26905446c6209592d17d3de16f5', 'output/refine-run-20261120-f17/root-seg5-initial-native-final-v1.json': '6c3715a8d6d453707d2bd10a0857d95f8d940508f9a0911764259a33eaba5086', 'output/refine-run-20261120-f17/root-seg5-model-independent-review-v1.json': 'ee6a52d19f59f80bff6b0b2940a36b8da8bcd46fd15ddfec4b1d21b8711d5e74', 'output/refine-run-20261120-f17/root-seg5-scope-closure-seeds-input-v2.json': '187f9b6a6fe5dad30955a3dbb81ed5c879c32e0bce3aa2fabbbfd50a9129ae1e', 'output/refine-run-20261120-f17/root-seg5-scope-equates-input-v2.json': '4a243ab2f18a1744efa505c899510633a220b43baa3460328192060201b099db', 'output/refine-run-20261120-f17/root-seg5-scope-functions-input-v2.json': '9bf84496fd236c84fd2a7295098469c3a4378058f9ea3336ef634dadc926316e', 'output/refine-run-20261120-f17/root-seg5-scope-property-slots-input-v2.json': 'e2327e080bcbbec3e2d6200bcbacef3ee4341b7df7819bd2cdfbe102dbc4a329', 'output/refine-run-20261120-f17/root-seg5-scope-slots-input-v2.json': '187f9b6a6fe5dad30955a3dbb81ed5c879c32e0bce3aa2fabbbfd50a9129ae1e', 'output/refine-run-20261120-f17/root-seg5-scope-words-input-v2.json': 'ddb5d5445ff6fdf56fac015a4db688be7eb8a09b246e59e82737812b43dde646', 'output/refine-run-20261120-f17/root-seg5-source-owners-final-v1.json': '2bc857e4992107aea490bd95de5f1c670237d083d181d2ea0642d82de7ad4273', 'output/refine-run-20261120-f17/root-source-baseline-f17seg5.json': 'd9d4ec5f28db6b24462c1080e93cc7165166c94e435b5d6f7d94dde1457252e8', 'output/refine-run-20261120-f17/root_f17_seg5_custody_v2.py': '6d1df93887d1b691754786ae2bd16eb3821564f949026dcd4ec3930520d70847', 'output/refine-run-20261120-f17/root_f17_seg5_native_collector_v1.py': '45c14e57f5b0be5c1556805db4e5acd37cad059fcbfcaa883b7d0a6689ea116b', 'output/refine-run-20261120-f17/root_verify_seg5_before_v2.py': 'a00c135ce3378b22f73d8036361cdbe60443def8b157381acb4903b83a95cf72', 'output/refine-run-20261120-f17/seg5-source264/asm/17_duelfield_pack_frame.s': '1d9944b932b103b17bb8d230188e773be30e78666c801a22ce7be89db949fd36', 'output/refine-run-20261120-f17/seg5-source264/doc/dev/naming-proposals.csv': '671a869b988abbd23dcbf09b3fc04bfc06436df2e9c7bc55146e5960bd862ce8', 'roms/2343.gba': 'f405c620da05a817a5d63f45a4707b914260fb5802fe519b1e31bf050ba8f524'}
EXPECTED_COUNTS = {'EQ_ADD': 88, 'REF_ADD': 79, 'REF_PRESERVE': 11, 'SOURCE_LABEL': 178, 'SOURCE_EOL': 178, 'TARGET_LABEL': 33, 'TARGET_USER_PRESERVE': 21, 'DATA_REF_ADD': 79, 'FUNCTION_RENAME': 11, 'PLATE': 20, 'INSTRUCTION_EOL': 1}
COLLECTOR_INPUT_NAMES = ['root-seg5-scope-functions-input-v2.json', 'root-seg5-scope-words-input-v2.json', 'root-seg5-scope-slots-input-v2.json', 'root-seg5-scope-equates-input-v2.json', 'root-seg5-scope-property-slots-input-v2.json', 'empty-input-v1.json', 'root-seg5-scope-closure-seeds-input-v2.json']
AUTH_CONTRACT_SHA256 = '5ca39887d8dc5d458f653ace72a7b3b356f70e25f0617e87e6634b4e1819fe48'
ANALYSIS_FREEZE_SHA256 = 'b3f8cba7523137db2af325e548ab5016a10b7c56d5b2606b89d14097b836b5d8'
ANALYSIS_REVIEW_SHA256 = '9c9d0b951f0bd39a55ca33ea4be650758034229145b555e7d9bb0ef3cc16c48b'
LITERAL_LABEL_POLICY = 'CREATE_GLOBAL_USER_PRIMARY; NO_EXPLICIT_SYMBOL_DELETE; PRESERVE_ALL_STATIC_SYMBOL_METADATA'

# -*- coding: ascii -*-
# F17-Seg5 callable getter-only scope. No entry point, transaction or writer.
import hashlib
import re
try:
    long, unicode, basestring
except NameError:
    long, unicode, basestring = int, str, str


def configure_scope(function_requests, word_requests, slot_requests,
                    segment_equates, property_requests, nullable_property_heads,
                    closure_seeds, static_id_authority, all_id_authority):
    # Pure input binding. No Program getter, mutation or file access occurs here.
    global MODULE_START, MODULE_END, WORD_REQUESTS, SLOT_REQUESTS
    global OBSERVER_FUNCTIONS, PROPERTY_REQUEST_ADDRESSES, NULLABLE_PROPERTY_HEADS
    global CLOSURE_SEEDS, EXTERNAL_ALIAS_NAMES, PENALTY_EQUATE_NAMES
    global SEGMENT_EQUATE_NAMES, ALL_BEFORE_IDS
    def integer(value):
        return type(value) in (int, long) and 0 < value < 2**63
    def rows(value, count, label):
        if type(value) is not list or len(value) != count:
            raise RuntimeError(label + ': strict input list/count')
        seen = set()
        previous = -1
        for row in value:
            if type(row) is not dict or not isinstance(row.get('address'), basestring) or re.match(r'^0x[0-9a-f]{8}$', row['address']) is None:
                raise RuntimeError(label + ': address DTO')
            address = int(row['address'], 16)
            if address in seen or address <= previous:
                raise RuntimeError(label + ': unique ordered addresses')
            seen.add(address)
            previous = address
        return seen
    rows(function_requests, 244, 'Function requests')
    rows(word_requests, 1403, 'word requests')
    slots = rows(slot_requests, 5082, 'slot requests')
    rows(property_requests, 489, 'property requests')
    nullable = rows(nullable_property_heads, 0, 'nullable property heads')
    rows(closure_seeds, 5082, 'Tiny seeds')
    if type(segment_equates) is not list or segment_equates != ['AOB_CARD_TILE_VRAM', 'CARD_DESC_RENDER_PARAM', 'CARD_FRAME_PAL_SRC_ICON_A', 'CARD_FRAME_TILE_SRC_SPELL_B', 'DEMO_CLEAR_BITS_16_9', 'DISPLAY_CTX_SLOT_DATA_MASK', 'DUEL_CTX_LIST_CONTROL_2F53_OFF', 'DUEL_CTX_LIST_CONTROL_2F54_OFF', 'DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF', 'DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF', 'EFFECT_OPTION_INDEX_U16_MASK', 'EWRAM_BASE', 'FONT_STATE_CHOICE_ORDINAL_OFF', 'FONT_STATE_DIALOG_TEXT_ROWS_OFF', 'FONT_STATE_DISPLAY_FRAME_STEP_HI_OFF', 'FONT_STATE_DISPLAY_FRAME_STEP_LO_OFF', 'FONT_STATE_DISPLAY_MASTER_PACKED_OFF', 'FONT_STATE_DISPLAY_MODE_OFF', 'FONT_STATE_DISPLAY_PHASES_PACKED_OFF', 'FONT_STATE_DISPLAY_ROW_COUNT_OFF', 'FONT_STATE_NUMBER_CHOICE_MINIMUM_OFF', 'FONT_STATE_OPTION_TEXT_BUFFERS_OFF', 'FONT_STATE_OPTION_Y_ARRAY_OFF', 'FONT_STATE_SELECTED_OPTION_ROWS_OFF', 'FONT_STATE_SELECTION_INDEX_CLEAR_MASK', 'FONT_STATE_SELECTION_INDEX_OFF', 'FONT_STATE_ZONE_REFERENCE_CLEAR_MASK', 'FONT_STATE_ZONE_REFERENCE_PACKED_HI_OFF', 'FONT_STATE_ZONE_REFERENCE_PACKED_OFF', 'FONT_TEXT_MASTER_PACKED_HI_OFF', 'FONT_TEXT_MASTER_PACKED_LO_OFF', 'FONT_TEXT_OPTION_Y_ARRAY_OFF', 'FONT_TEXT_ROW_COUNT_OFF', 'GAME_STR_NO_CARDS_ID', 'GSETTINGS_OFFSET', 'MONSTER_RACE_NAME_FIRST_STRING_ID', 'NO_CHOICE_ES_TEXT_DELTA', 'NUMBER_BUFFER_FORMAT_ID_OFF', 'NUMBER_BUFFER_MINIMUM_OFF', 'NUMBER_BUFFER_SELECTION_PACKED_OFF', 'OBJ_PALRAM_SLOT_3', 'OBJ_PALRAM_SLOT_4', 'OBJ_TILE_VRAM_BASE', 'VIJA_INTRO_TILE_VRAM', 'YES_CHOICE_ES_TEXT_DELTA', 'ZONE_CARD_DETAIL_DESCRIPTOR_BASE_BITS', 'ZONE_CARD_LIST_OVERFLOW_FILL_ATTR', 'ZONE_CARD_LIST_OVERFLOW_FIRST_TILE', 'choice_cursor_obj_tile', 'coin_choice_cursor_arrow_tile', 'duel_field_shared_obj_palette', 'font_jp_base_table', 'gEquipEffectZoneBase', 'gFontDialogOptionTextBuffers', 'gFontDisplayTextBuffer', 'gFontJpCtx', 'gFontState', 'gP1LifePoints', 'gPrng', 'game_str_ja', 'game_str_pointer_table', 'shared_obj_text_tiles_12800']:
        raise RuntimeError('Exact ordered62 segment-equate names required')
    if static_id_authority.get('iteration_finished') is not True or all_id_authority.get('iteration_finished') is not True or all_id_authority.get('dynamic_ID_public_getter_verified') is not True:
        raise RuntimeError('Complete native BEFORE identity enumeration required')
    statics = static_id_authority['rows']
    if type(statics) is not list or len(statics) != 37718:
        raise RuntimeError('Complete37718 static authority rows')
    static_ids = []
    previous = 0
    for row in statics:
        if type(row) is not dict or set(row) != set(('id','address','name','qualified_name','type','source','dynamic','namespace_id')) or row['dynamic'] is not False or not integer(row['id']) or row['id'] <= previous:
            raise RuntimeError('Static identity DTO/type/order')
        static_ids.append(row['id'])
        previous = row['id']
    if static_id_authority['maximum_static_id'] != 40656 or static_ids[-1] != 40656:
        raise RuntimeError('Exact maximum old static identity40656')
    observed_static = all_id_authority['static_ids']
    if type(observed_static) is not list or len(observed_static) != 37718 or any(not integer(value) for value in observed_static) or observed_static != static_ids:
        raise RuntimeError('Independent native static identity lists disagree')
    expected_counts = {'iterated':84226,'static':37718,'dynamic':46508,'function_symbols':5414}
    native_static_counts = static_id_authority['counts']
    if type(native_static_counts) is not dict or set(native_static_counts) != set(expected_counts) or any(type(native_static_counts[key]) not in (int, long) or native_static_counts[key] != expected_counts[key] for key in expected_counts):
        raise RuntimeError('Strict complete static identity counts')
    counts = all_id_authority['counts']
    if type(counts) is not dict or set(counts) != set(expected_counts) or any(type(counts[key]) not in (int, long) or counts[key] != expected_counts[key] for key in expected_counts):
        raise RuntimeError('Strict complete84226 native identity counts')
    dynamics = all_id_authority['dynamic_rows']
    if type(dynamics) is not list or len(dynamics) != 46508:
        raise RuntimeError('Complete46508 dynamic authority rows')
    identities = set(static_ids)
    previous = 0
    for row in dynamics:
        if type(row) is not dict or set(row) != set(('id','address','type','source','dynamic','namespace_id')) or row['source'] != 'DEFAULT' or row['dynamic'] is not True or not integer(row['id']) or row['id'] <= previous or row['id'] in identities:
            raise RuntimeError('Dynamic identity DTO/type/order/disjointness')
        if type(row['namespace_id']) not in (int, long) or not 0 <= row['namespace_id'] < 2**63 or any(not isinstance(row[key], basestring) for key in ('address','type','source')):
            raise RuntimeError('Dynamic identity complete field types')
        identities.add(row['id'])
        previous = row['id']
    if len(identities) != 84226:
        raise RuntimeError('Complete84226 BEFORE identities')
    MODULE_START, MODULE_END = 0x080cbf0c, 0x080d5e84
    # Preserve full request rows and all legacy query_kind wire constants.
    WORD_REQUESTS, SLOT_REQUESTS = word_requests, slot_requests
    OBSERVER_FUNCTIONS = [int(row['address'], 16) for row in function_requests]
    PROPERTY_REQUEST_ADDRESSES = [int(row['address'], 16) for row in property_requests]
    NULLABLE_PROPERTY_HEADS = nullable
    CLOSURE_SEEDS = closure_seeds
    EXTERNAL_ALIAS_NAMES = ('check_equip_target_slot_eligible_by_field6_eq17_1','check_uria_tribute_slot_eligible_1','check_equip_target_slot_eligible_by_field9_eq4_field6_eq16_1','check_hamon_tribute_slot_eligible_1','check_equip_target_slot_eligible_by_whitelist_or_special_1','check_anteatereatingant_tribute_slot_eligible_1','exit_equip_phase_oob_epilogue')
    PENALTY_EQUATE_NAMES = ('ZONE_EFFECT_ATK_PENALTY_500','ZONE_EFFECT_ATK_PENALTY_400')
    SEGMENT_EQUATE_NAMES = segment_equates
    ALL_BEFORE_IDS = identities


def bind_program(program, address_converter):
    # Read getters only. Root's future readOnly probe owns invocation.
    global currentProgram, toAddr, listing, symbols, references, equates
    global memory, functions, global_ns, tmode_register, CodeUnit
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
        'module_comments': native_comments(), 'status': 'F17_MODULE_READONLY_PRESTATE_OK',
        'program_name': unicode(currentProgram.getName()), 'function_count': int(functions.getFunctionCount()),
        'segment': {'start': '0x%08x' % MODULE_START, 'end': '0x%08x' % MODULE_END,
                    'size': MODULE_END - MODULE_START, 'sha256': raw_hash(MODULE_START, MODULE_END)},
        'functions': [function_row(value) for value in OBSERVER_FUNCTIONS],
        'words': word_rows,
        'slots': [{'source': source, 'state': native_state(int(source['address'], 16))} for source in SLOT_REQUESTS],
        'targets': targets, 'extra_units': native_units(MODULE_START, MODULE_END),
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
    for value in sorted(addresses):
        if listing.getInstructionAt(toAddr(value)) is None and value not in NULLABLE_PROPERTY_HEADS:
            raise RuntimeError('Missing existing property instruction %08x' % value)
        rows.append(instruction_property_row(value))
    return {'status': 'F17_MODULE_READONLY_PRESTATE_OK',
            'query_kind': 'ROOT_F16_SEG6_NATIVE_FUNCTION_UNION_INSTRUCTION_PROPERTIES_PRESTATE_V1',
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
    return {'status': 'F17_MODULE_READONLY_PRESTATE_OK', 'query_kind': 'ROOT_F16_SEG6_COMPLETE_CODE_AND_TYPED_LABEL_CLOSURE_GETTER_ONLY_V1',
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
        raise RuntimeError('Native complete84226 BEFORE identities changed')
    return len(identities)


def capture():
    return {'status': 'F17_SEG5_READONLY_NATIVE_BUNDLE_DRAFT', 'program_name': unicode(currentProgram.getName()),
            'function_count': int(functions.getFunctionCount()), 'native': capture_native(),
            'instruction_properties': capture_properties(), 'label_closure': capture_label_closure()}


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
            'output/refine-run-20261120-f17/f17-seg5-semantic-firststage-final-v1.json'],
        'analysis_review_sha256': INPUT_HASHES['doc/dev/refine/F17-Seg-5.review.md'],
        'canonical_sha256': file_hash(require_file(
            'root-seg5-full-native-before-v2.json',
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
        'schema': 'F17_SEG5_ROOT_ONCE_SAVE_GATE_V1',
        'status': 'ROOT_F17_SEG5_IMPLEMENTATION_GATE_PASS',
        'segment': 'F17-Seg-5',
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
            'F17_SEG5_PHASE1_%s_COMPLETE' % EVIDENCE_VERSION.upper() or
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
        row = rehearsed.get('output/refine-run-20261120-f17/'+name)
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
        'segment': 'F17-Seg-5',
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
        'segment': 'F17-Seg-5',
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
        write_json('f17-seg5-%s-failures-%s.json' % (MODE, EVIDENCE_VERSION), {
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


def artifact(name):
    return read_bound('output/refine-run-20261120-f17/'+name)

ROOT_FULL_PRESTATE=artifact('root-seg5-full-native-before-v2.json')
PROPERTIES_BEFORE=artifact('root-seg5-full-properties-before-v2.json')
LABEL_CLOSURE_BEFORE=artifact('root-seg5-full-closure-before-v2.json')
PRIMITIVES=artifact('f17-seg5-semantic-primitives-v2.json')
NATIVE_AFTER=artifact('f17-seg5-expected-native-model-v1.json')
PROPERTY_AFTER=artifact('f17-seg5-expected-properties-model-v1.json')
LABEL_CLOSURE_AFTER=artifact('f17-seg5-expected-closure-model-v1.json')
BINDING=artifact('f17-seg5-mode-b-inputs-v1.json')
STATIC_ID_BEFORE=artifact('root-seg5-global-static-ids-v1.json')
ALL_ID_BEFORE=artifact('root-seg5-global-dynamic-ids-v1.json')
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
SOURCE_LABEL_ADDRESSES=set(int(x['address'],16) for x in PRIMITIVES['primary_changes'] if x['role']=='literal_slot_USER_primary')
TARGET_MATERIALIZATIONS=set(int(x['address'],16) for x in PRIMITIVES['target_plans'] if x['native_action']=='CREATE_GLOBAL_USER_PRIMARY')
COUNTS=dict((key,0) for key in EXPECTED_COUNTS)


def verify_inputs():
    for relative,digest in INPUT_HASHES.items():
        if file_hash(os.path.join(ROOT,relative))!=digest:raise RuntimeError('Frozen input '+relative)
    review=artifact('f17-seg5-semantic-review-final-v1.json')
    if review['status']!='PASS' or not strict_integer(review['finding_count'],0):raise RuntimeError('Independent semantic PASS required')
    for name in ('root-seg5-model-independent-review-v1.json','f17-seg5-source-plan-subset-review-v2.json'):
        approved=artifact(name)
        if approved['status']!='PASS' or not strict_integer(approved['finding_count'],0):raise RuntimeError('Independent frozen model/source subset PASS required')
    if (len(PRIMITIVES['words']),len(PRIMITIVES['plates']),len(PRIMITIVES['instruction_eol']),len(NEW_USER_LABELS),len(TARGET_MATERIALIZATIONS),len(SOURCE_LABEL_ADDRESSES),len(FROZEN_ODD_IDS))!=(178,20,1,211,33,178,0):raise RuntimeError('Exact approved scopes')
    literal_roles=dict((x['address'],x['name_after']) for x in PRIMITIVES['primary_changes'] if x['role']=='literal_slot_USER_primary')
    target_roles=dict((x['address'],x['name_after']) for x in PRIMITIVES['primary_changes'] if x['role']=='target_USER_primary')
    literal_policies=dict((x['address'],x['slot_label']) for x in PRIMITIVES['words'] if x['slot_label_policy']==LITERAL_LABEL_POLICY)
    target_policies=dict((x['address'],x['name']) for x in PRIMITIVES['target_plans'] if x['native_action']=='CREATE_GLOBAL_USER_PRIMARY')
    metadata_assert('exact178 literal policy and role names',literal_policies,literal_roles)
    metadata_assert('exact33 target policy and role names',target_policies,target_roles)
    if SOURCE_LABEL_ADDRESSES!=set(int(a,16) for a in literal_roles) or TARGET_MATERIALIZATIONS!=set(int(a,16) for a in target_roles):raise RuntimeError('Exact role scope sets')
    if set(literal_roles)&set(target_roles) or len(set(literal_roles)|set(target_roles))!=211:raise RuntimeError('Disjoint211 USER scope')
    if any(x['slot_label_policy']!=LITERAL_LABEL_POLICY for x in PRIMITIVES['words']):raise RuntimeError('No shared or anonymous source-label actions')
    if PRIMITIVES['R4'] or PRIMITIVES['R7'] or PRIMITIVES['section5_1'] or PRIMITIVES['signature_policy']!='DOC_ONLY; PRESERVE_COMPLETE_NATIVE_ABI_AND_BODY':raise RuntimeError('No R4/R7/type/body/ABI/override actions')
    closure=PRIMITIVES['observer_closure']
    if closure['existing_DEFAULT_unit_seeds']!=82 or closure['typed_edges_to_changed_primary']!=0 or closure['global_DEFAULT_typed_primary_derivation_count_in_complete_closure']!=0 or not strict_integer(closure['prospective_DEFAULTs'],0) or not strict_integer(closure['source_owner_requests'],270):raise RuntimeError('All82 LABs preserved; no DEFAULT derivation or prospective odd actions')
    metadata_assert('Main full scope',ROOT_FULL_PRESTATE['counts'],dict(words=1403,extra_units=40824,functions=244,slots=5082,targets=223))
    metadata_assert('Tiny full scope',LABEL_CLOSURE_BEFORE['counts'],dict(seeds=5082,slots=19373,incoming=17346,typed_pointer_edges=2114))
    if len(ROOT_FULL_PRESTATE['segment_equates'])!=62 or len(PROPERTIES_BEFORE['rows'])!=32714 or PROPERTIES_BEFORE['input_instruction_slots']!=489:raise RuntimeError('Exact62 EQ views and complete Properties')
    for row in PRIMITIVES['words']:metadata_assert('word full BEFORE',BEFORE_STATES[int(row['address'],16)],row['before'])
    for row in PRIMITIVES['target_plans']:metadata_assert('target full BEFORE',BEFORE_STATES[int(row['address'],16)],row['before'])
    for row in PRIMITIVES['plates']:metadata_assert('plate complete Function BEFORE',BEFORE_FUNCTIONS[int(row['entry'],16)],row['before_full_function'])
    for row in PRIMITIVES['instruction_eol']:
        state=BEFORE_STATES[int(row['PC'],16)];metadata_assert('instruction complete BEFORE',state,row['before'])
        if state['instruction'] is None or state['eol']!=row['before_native_EOL']:raise RuntimeError('Actual instruction EOL authority')
    texts=[x['eol_after'] for x in PRIMITIVES['words']+PRIMITIVES['instruction_eol']]+[x['plate_after'] for x in PRIMITIVES['plates']]
    if len(texts)!=199 or any(not isinstance(x,basestring) or len(x)>500 or any(ord(c)>127 for c in x) for x in texts):raise RuntimeError('Exact199 ASCII comments at most500 chars')
    snapshot=read_json(SNAPSHOT_NAME);baseline=artifact('root-source-baseline-f17seg5.json')
    additions=set(['tools/ghidra-labeling/RefineF17Seg5.py']+['doc/dev/refine/F17-Seg-5.'+suffix for suffix in ('proposal.md','review.md','slots.md','plates.md')])
    if not strict_integer(snapshot['file_count'],269) or set(snapshot['files'])!=set(baseline['files'])|additions:raise RuntimeError('source269 exact membership')
    for relative,row in snapshot['files'].items():
        if not strict_sized_hash_row(row):raise RuntimeError('Strict sized snapshot row')
        if relative in baseline['files']:metadata_assert('source264 baseline row',row,baseline['files'][relative])
        for base,digest in [(ROOT,row['sha256']),(os.path.join(ROOT,snapshot['snapshot_directory']),row['snapshot_sha256'])]:
            path=os.path.join(base,relative)
            if os.path.getsize(path)!=row['size'] or file_hash(path)!=digest:raise RuntimeError('source269 live/copy drift '+relative)


def ensure_user_label(value,name):
    before=BEFORE_STATES[value]['symbols']
    metadata_assert('whole original symbols before new USER',[symbol_row(x) for x in symbols.getSymbols(toAddr(value))],before)
    state=BEFORE_STATES[value]
    singleton=(len(before)==1 and before[0]['source']=='DEFAULT' and state['symbol_count']==1 and state['primary_symbol']==before[0])
    empty=(value in TARGET_MATERIALIZATIONS and before==[] and state['symbol_count']==0 and state['primary_symbol'] is None)
    if not (singleton or empty):raise RuntimeError('Exact single DEFAULT or approved EMPTY target before new USER')
    symbol=symbols.createLabel(toAddr(value),name,global_ns,SourceType.USER_DEFINED);symbol.setPrimary()
    primary=symbols.getPrimarySymbol(toAddr(value))
    if primary is None or primary.getID()!=symbol.getID() or unicode(primary.getName(True))!=name or not primary.isPrimary() or primary.getParentNamespace()!=global_ns or len(list(symbols.getSymbols(toAddr(value))))!=1:raise RuntimeError('New Global USER primary failed')


def apply_function_names():
    for row in PRIMITIVES['FUNC_RENAME']:
        value=int(row['entry'],16);fn=functions.getFunctionAt(toAddr(value))
        if fn is None or unicode(fn.getName())!=row['old'] or long(fn.getSymbol().getID())!=BEFORE_FUNCTIONS[value]['symbol']['id']:raise RuntimeError('Function rename precondition')
        fn.setName(row['new'],SourceType.USER_DEFINED);COUNTS['FUNCTION_RENAME']+=1


def apply_target_labels():
    for row in PRIMITIVES['target_plans']:
        value=int(row['address'],16)
        if row['native_action']=='CREATE_GLOBAL_USER_PRIMARY':
            ensure_user_label(value,row['name']);COUNTS['TARGET_LABEL']+=1
        elif row['native_action']=='PRESERVE_EXISTING_USER_PRIMARY':
            metadata_assert('preserved existing USER primary',symbol_row(symbols.getPrimarySymbol(toAddr(value))),row['before']['primary_symbol']);COUNTS['TARGET_USER_PRESERVE']+=1
        else:raise RuntimeError('Unknown target action')


def apply_slots():
    for row in PRIMITIVES['words']:
        value=int(row['address'],16);at=toAddr(value)
        if (memory.getInt(at)&0xffffffff)!=row['value']:raise RuntimeError('ROM value mismatch')
        data=listing.getDefinedDataAt(at)
        if data is None or data.getLength()!=4 or unicode(data.getDataType().getPathName())!=row['before']['data_at']['type']:raise RuntimeError('Preserved word datatype')
        action=row['kind']
        if action=='EQ':
            if not ensure_equate(row['constant'],long(row['value'])&0xffffffff,value,0):raise RuntimeError('New equate binding existed')
            COUNTS['EQ_ADD']+=1
        elif action=='REF_ADD':
            item=dict({'from':'%08x'%value,'to':row['target']},operand=0,type='DATA',source='USER_DEFINED',primary=True)
            if not add_data_ref(value,item):raise RuntimeError('New DATA reference existed')
            COUNTS['REF_ADD']+=1;COUNTS['DATA_REF_ADD']+=1
        elif action=='REF_PRESERVE':
            metadata_assert('preserved six-field reference cores',sorted_rows(exact_ref_cores(value)),sorted_rows([ref_core(x) for x in row['before']['references_from']]))
            COUNTS['REF_PRESERVE']+=1
        else:raise RuntimeError('Unknown word action')
        if row['slot_label_policy']!=LITERAL_LABEL_POLICY or value not in SOURCE_LABEL_ADDRESSES:raise RuntimeError('Exact literal setter policy')
        ensure_user_label(value,row['slot_label']);COUNTS['SOURCE_LABEL']+=1
        listing.setComment(at,CodeUnit.EOL_COMMENT,row['eol_after']);COUNTS['SOURCE_EOL']+=1


def apply_plates():
    for row in PRIMITIVES['plates']:
        at=toAddr(int(row['entry'],16));fn=functions.getFunctionAt(at)
        if fn is None or unicode(fn.getName())!=row['name_after']:raise RuntimeError('PLATE Function precondition')
        listing.setComment(at,CodeUnit.PLATE_COMMENT,row['plate_after']);COUNTS['PLATE']+=1


def apply_instruction_eols():
    for row in PRIMITIVES['instruction_eol']:
        at=toAddr(int(row['PC'],16))
        if listing.getInstructionAt(at) is None:raise RuntimeError('Instruction EOL requires actual InstructionAt')
        listing.setComment(at,CodeUnit.EOL_COMMENT,row['eol_after']);COUNTS['INSTRUCTION_EOL']+=1


def apply_all():
    apply_function_names();apply_target_labels();apply_slots();apply_plates()


def runtime_capture():return capture()


def expected_before_bundle():
    return dict(status='F17_SEG5_READONLY_NATIVE_BUNDLE_DRAFT',program_name=ROOT_FULL_PRESTATE['program_name'],function_count=ROOT_FULL_PRESTATE['function_count'],native=ROOT_FULL_PRESTATE,instruction_properties=PROPERTIES_BEFORE,label_closure=LABEL_CLOSURE_BEFORE)


def verify_prestate(pre,recapture):
    metadata_assert('complete BEFORE',pre,expected_before_bundle())
    if recapture:
        capture_before_inventory();metadata_assert('same Program complete BEFORE',runtime_capture(),pre)


def expected_post_bundle(current):
    observed=all_states(current['native']);bindings={}
    for address,name in NEW_USER_LABELS.items():
        value=int(address,16);symbol=observed[value]['primary_symbol'];identity=symbol['id']
        if not strict_integer(identity) or not 0<identity<2**63 or identity in ALL_BEFORE_IDS:raise RuntimeError('New USER identity '+address)
        token='DYNAMIC_USER_ID:'+name;bindings[token]=identity
        metadata_assert('whole new USER '+address,symbol,bind_dynamic(AFTER_STATES[value]['primary_symbol'],{token:identity}))
    if len(bindings)!=211 or len(set(bindings.values()))!=211:raise RuntimeError('Distinct211 new USER identities')
    result=expected_before_bundle();result.update(native=NATIVE_AFTER,instruction_properties=PROPERTY_AFTER,label_closure=LABEL_CLOSURE_AFTER)
    return bind_dynamic(result,bindings)


def verify_post(pre):
    current=runtime_capture();metadata_assert('complete POST',current,expected_post_bundle(current))
    if MODE in ('apply','fullrollback'):metadata_assert('exact action counts',COUNTS,EXPECTED_COUNTS)
    write_json('f17-seg5-'+MODE+'-complete-post-'+EVIDENCE_VERSION+'.json',current)
    return current


def verify_plan(plan,prestate_hash):
    if plan.get('status')!='F17_SEG5_PLAN_FROZEN':raise RuntimeError('Frozen runtime plan required')
    required=dict(static_generation=1,runtime_evidence_version=EVIDENCE_VERSION,script_sha256=file_hash(getSourceFile().getAbsolutePath()),prestate_sha256=prestate_hash,source_snapshot_manifest=SNAPSHOT_NAME,source_snapshot_sha256=file_hash(os.path.join(RUN,SNAPSHOT_NAME)),fresh_proof_sha256=file_hash(os.path.join(RUN,FRESH_PROOF_NAME)),counts=EXPECTED_COUNTS,analysis_freeze_sha256=ANALYSIS_FREEZE_SHA256,analysis_review_sha256=ANALYSIS_REVIEW_SHA256)
    metadata_assert('exact runtime plan',plan,dict(required,status='F17_SEG5_PLAN_FROZEN'))
    proof=read_json(FRESH_PROOF_NAME)
    if proof.get('status')!='PASS' or proof.get('fresh_sha256')!=prestate_hash or proof.get('script_sha256')!=required['script_sha256']:raise RuntimeError('Fresh proof binding')

def receipt_bindings(save_authorization=None):
    result = {
        'script_sha256': file_hash(getSourceFile().getAbsolutePath()),
        'plan_sha256': file_hash(os.path.join(RUN, PLAN_NAME)),
        'fresh_sha256': file_hash(os.path.join(RUN, PRESTATE_NAME)),
        'fresh_proof_sha256': file_hash(os.path.join(RUN, FRESH_PROOF_NAME)),
        'source_snapshot_sha256': file_hash(os.path.join(RUN, SNAPSHOT_NAME)),
        'freeze_sha256': INPUT_HASHES['output/refine-run-20261120-f17/f17-seg5-semantic-firststage-final-v1.json'],
        'review_sha256': INPUT_HASHES['doc/dev/refine/F17-Seg-5.review.md'],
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
    print('STATUS: OK PRESTATE native244 states5082 props32714 Tiny19373')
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
    write_json('f17-seg5-dry-%s.json' % EVIDENCE_VERSION, payload)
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
        tx = currentProgram.startTransaction('F17-Seg-5 approved materialization')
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
        write_json('f17-seg5-%s-%s.json' % (MODE, EVIDENCE_VERSION), payload)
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
        write_json('f17-seg5-%s-failure-%s.json' % (MODE, EVIDENCE_VERSION),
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
    write_json('f17-seg5-persisted-check-%s.json' % EVIDENCE_VERSION, payload)
    print('STATUS: OK CHECK FAIL=0')




