# -*- coding: ascii -*-
#@runtime Jython
#@category Ygo-ex2006.Refine
# F17-Seg3 approved labels/equates/comments/renames only; no R4/R7/type/body/ABI/override. Root controls every native invocation.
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
PLAN_NAME='f17-seg3-plan-v1.json'
PRESTATE_NAME='f17-seg3-fresh-full-prestate-v1.json'
SNAPSHOT_NAME='f17-seg3-source-snapshot-preapply-v1.json'
FRESH_PROOF_NAME='f17-seg3-fresh-canonical-proof-v1.json'
AUTH_CONTRACT_NAME='f17-seg3-once-save-contract-v1.json'
GRANT_NAME='root-f17-seg3-implementation-gate.json'
ROOT_ATTEMPT_NAME='f17-seg3-apply-once-v1.json'
SCRIPT_CLAIM_NAME='f17-seg3-script-apply-claim-v1.json'
APPLY_RECEIPT_NAME='f17-seg3-apply-v1.json'
PHASE1A_MANIFEST_NAME='f17-seg3-phase1a-manifest-v1.json'
PHASE1_MANIFEST_NAME='f17-seg3-phase1-manifest-v1.json'
PHASE1_AUDIT_NAME='f17-seg3-phase1-static-review-v1.json'
FAILS=[]
is_lower_hex64=lambda value:isinstance(value,basestring) and len(value)==64 and re.match(r'^[0-9a-f]{64}$',value) is not None


INPUT_HASHES = {'doc/dev/refine/F17-Seg-3.plates.md': 'a80e9970725160181765ecc8d97983ff95377112b028b07621cc2904c707a5df', 'doc/dev/refine/F17-Seg-3.proposal.md': '9177751c2fdaab8a4bd1aa54f492f98ae47b89c79f188631b9346e452631c51b', 'doc/dev/refine/F17-Seg-3.review.md': 'bc2ac374dff2852d46aa37976052b9c1a78b9cb0d4d5353cdf6cc380bf9e1eb2', 'doc/dev/refine/F17-Seg-3.slots.md': 'a97a0dc871aaf7e8fd198cab9ee27e6d51449ac0a1a12a63e2a898a8e8fd1f76', 'output/refine-run-20261120-f17/empty-input-v1.json': '37517e5f3dc66819f61f5a7bb8ace1921282415f10551d2defa5c3eb0985b570', 'output/refine-run-20261120-f17/f17-seg3-R5-full-comment-scan-final-v2.json': 'a74aee8d22e9dfcbc680573f2de80eaae357761f08a2d58222a3c6fdb7c559bf', 'output/refine-run-20261120-f17/f17-seg3-ROM-target-refscan-final-v1.json': '1667211e0a0ef14fa1d470de1b2c6d3fdd30bef924e94cbebb82033fdf54cab4', 'output/refine-run-20261120-f17/f17-seg3-candidates-partial-manifest-v1.json': 'ed956465fd11f84da8c8aaf66474ebd276dfb2e62158cd38fbcc1c4fd4c805ae', 'output/refine-run-20261120-f17/f17-seg3-collector-static-partial-final-v2.json': '37c2f83fbc4d7264e4da8a0060b435c8a70a55a84180eb84fb6d73994c584312', 'output/refine-run-20261120-f17/f17-seg3-existing-constant-evaluation-partial-v1.json': '84f2627c793db74072b6c0479fd0e9b9287c7fdfa24f257871a64ba7aebb0905', 'output/refine-run-20261120-f17/f17-seg3-expected-closure-model-v1.json': 'ccb2791952983ae028d8b39554760db06b27b2266fbfe7f726852709b16ce870', 'output/refine-run-20261120-f17/f17-seg3-expected-native-model-v1.json': 'fbed6566f53cf2151dc1a49c9e369ec116c520cf400036d62bc1c64d04d53d9d', 'output/refine-run-20261120-f17/f17-seg3-expected-properties-model-v1.json': 'dc411e24d667742aac9fd40d13cfae817bee16643a79908f5db1993a1e2357e5', 'output/refine-run-20261120-f17/f17-seg3-firststage-v1-archive-final-v1.json': '7a8234b3187d6339ceed7c9142a4ea046ea636a6839c4f74d7c3ea6f0cf146ba', 'output/refine-run-20261120-f17/f17-seg3-full-main-input-partial-v2.json': '8b7ed0ad513c954d2d5fab93306624a90c8cc2d58f66d05d0b7a6368587ddc0c', 'output/refine-run-20261120-f17/f17-seg3-full-scope-delta-manifest-v2.json': '1111c981ccf33e4680b83f8ecd15855b98780a3d1ff5f9ae44baa0b30fded6c4', 'output/refine-run-20261120-f17/f17-seg3-full-scope-partial-manifest-v1.json': '8fcc06975f07ac88e57d3f0c76fb0bd960a1e613fb2d744dbb31eabeb65f1a0e', 'output/refine-run-20261120-f17/f17-seg3-gas-projections-v1.json': 'bbce0c24de8fc1c82b615ccffd6e25db144329791a7ba8b029ece4cf62534d75', 'output/refine-run-20261120-f17/f17-seg3-mode-b-inputs-v1.json': '2aa82c92b7b5acd1ffea4d528f10ab9737da3d79d6fe192b77f158914fd245fe', 'output/refine-run-20261120-f17/f17-seg3-model-inputs-v1.json': '29a2a6d4c963e6227d9d28f146e5355c1220369ca3f8dd314a905031afbebb57', 'output/refine-run-20261120-f17/f17-seg3-model-partial-final-v1.json': '3a9d325ee30c5fd8235a9aa9d285a2f73900a40f658c3605b5c8df18aaaba5d4', 'output/refine-run-20261120-f17/f17-seg3-once-save-contract-v1.json': '924e0ad8bf0e1ed81553ae60eaf9c495b467e68706277114779427c564e8ddf8', 'output/refine-run-20261120-f17/f17-seg3-post-model-v4.py': 'a7562c7cab2349abe7672a66ea88aa1f00062f90152a2f4ccf7908a294829174', 'output/refine-run-20261120-f17/f17-seg3-proposal-v2-before-reuse-table-fix.immutable.md': '66a1622f58976062756c312b3ac6d7504a4013151c9816d3073c77c4ac9b918d', 'output/refine-run-20261120-f17/f17-seg3-r8-contact-sheet-partial-v1.png': '4fa32c654c5f35942fffe399f19e701f797bba9fa1728163f681ea8c3af2904e', 'output/refine-run-20261120-f17/f17-seg3-r8-evidence-partial-v2.json': 'de44f0ae7f89cfbfa7cb7924c853f8c19ce51153ef2c0e0cd14bfdf164a5a21c', 'output/refine-run-20261120-f17/f17-seg3-registry-plan-v1.json': '0195236e7d9c988a6fab3535d2efead1cc39cf0fa8b7c14cd168340fbd09409e', 'output/refine-run-20261120-f17/f17-seg3-semantic-firststage-final-v3.json': 'c88b809d384b1b5932c6997a553a19e773855633aac2b94fd9b8b7058638e908', 'output/refine-run-20261120-f17/f17-seg3-semantic-primitives-v2.json': 'acab8cea07269c95bdacbbe41b329510b5a9088993964d3f9c2878398a47f719', 'output/refine-run-20261120-f17/f17-seg3-semantic-review-final-v1.json': '5be54f1c9b0368936003f7d53e41d6409ab28a689492e5648e4c7f004ac271e3', 'output/refine-run-20261120-f17/f17-seg3-source-plan-core-partial-v3.json': 'a8fcb5b76bcab7aac72d1da2012910e7b5ca3a047a0aadd001f0f861d6201479', 'output/refine-run-20261120-f17/f17-seg3-source-plan-input-archive-v1/dto-adapter-source.immutable.txt': '5472177d1856c01db0f2b1fd6cce08bd9e0fb69d289bdb725ad053b3b42da768', 'output/refine-run-20261120-f17/f17-seg3-source-plan-input-archive-v1/inherited-pins282.immutable.json': 'a4c0aefd98e235f785e3eb02401fa611e7c7e87dd7d85eec3437ad910c61654c', 'output/refine-run-20261120-f17/f17-seg3-source-plan-input-archive-v1/manifest.json': '3adbd1a6d5d914a5ea4b864fb9d058268190cc21bcd5ba7e201ccfecf14018e6', 'output/refine-run-20261120-f17/f17-seg3-source-plan-partial-final-v1.json': 'ddfef89af96346266612be35502440823861eb8920951cf14a4530c6148a4079', 'output/refine-run-20261120-f17/f17-seg3-source-plan-selfcheck-v1.json': 'e77768f90ef5ad4dcd5329c7a9175b3c038ef91760155e0a5d47b7b2f2aedd27', 'output/refine-run-20261120-f17/f17-seg3-source-plan-subset-review-v1.json': 'fd4f71928fe8a66675b85049d7a618f6230d04e101435463b5aecafaa0ec1311', 'output/refine-run-20261120-f17/f17-seg3-source-scope-plan-v1.json': 'bbb580453be337ad0c4dd061ae700dd658fd7608d0bae7e94027977293100204', 'output/refine-run-20261120-f17/f17-seg3-static-inventory-partial-v1.json': 'c3545442b92fa28c035ca94a4d5fb78000c6811c51b05d12a7bcbfe146cf476f', 'output/refine-run-20261120-f17/f17-seg3-structured-source-copies-final-v1.json': 'faa161ec1eacfa7be622f5dedf12441f25b56f305ba362f300127ad8dbb5de98', 'output/refine-run-20261120-f17/root-f17-seg3-preexisting-newlines-and-inventories-v1.json': '054f13b91945e60969549ac2cc394bfc7e4d27953b9d9ce1e378553c5a116759', 'output/refine-run-20261120-f17/root-seg3-baseline-final-v1.json': '2c96b0acfdaec57d94fbf15b7a47fd16244a1249982d0d86e5974f12a1cfbf6d', 'output/refine-run-20261120-f17/root-seg3-custody-final-v1.json': '352ef51540534a86569f4b9e17dff012e43b9cbaa7d0ba50ddb71f1d5e550ae9', 'output/refine-run-20261120-f17/root-seg3-db-backup-v1.json': '2bbbe8c098b466e1c4526d6173015bbdc189f17a2313f4a199171ef7499e94a4', 'output/refine-run-20261120-f17/root-seg3-full-before-final-v1.json': '4ea93e66c987be03e278b1a0efe5c13ac6c1fd63fd372f68f641f6e763768d4a', 'output/refine-run-20261120-f17/root-seg3-full-before-final-v2.json': '52d62b4fd4a4178303fcc6ea1bcf29c255979ae6152ad174229c1baf9a129411', 'output/refine-run-20261120-f17/root-seg3-full-before-query-batch-v1.json': '506b3d873a233647a1fa79baa1beb360d2443a3543c3b8bda1941c5c26018712', 'output/refine-run-20261120-f17/root-seg3-full-closure-before-v1.json': '606c07c626b5574f0df4b2ce7cb710289e7319b07ad44e96715bead96824447f', 'output/refine-run-20261120-f17/root-seg3-full-closure-before-v1.json.db-gate.json': 'e45c2e8b70520017ac2192485c3eeb436c25991772d46018b9e3244bd9a67f36', 'output/refine-run-20261120-f17/root-seg3-full-native-before-v2.json': '7d56f87032ec76c6d2061296a810d380377efab02c4f185136a820278b305e95', 'output/refine-run-20261120-f17/root-seg3-full-native-before-v2.json.db-gate.json': '9769cd62d8add099a1cb538ecfd7865babfc78ac8028aff584e7d9e4913cf590', 'output/refine-run-20261120-f17/root-seg3-full-properties-before-v1.json': 'cec7c31d2abdcdb7be722d7934ff02a159f4c657d32b7496539cd901f783bc11', 'output/refine-run-20261120-f17/root-seg3-full-properties-before-v1.json.db-gate.json': 'e45c2e8b70520017ac2192485c3eeb436c25991772d46018b9e3244bd9a67f36', 'output/refine-run-20261120-f17/root-seg3-global-dynamic-ids-v1.json': '8394b40d38d04c2b7e415491d712401a6b4ded2ea15b8f8463dfdc6a9b3e1765', 'output/refine-run-20261120-f17/root-seg3-global-ids-final-v1.json': 'd44bc7e8972527d59274779f76878fd5f6cfd1a18ce1985cde09c208c33827be', 'output/refine-run-20261120-f17/root-seg3-global-ids-query-plan-v1.json': 'aae94a9b6575373db7e08fbdae4502879bb588aa0fbaa430921cd4b4ae1cb546', 'output/refine-run-20261120-f17/root-seg3-global-ids-query-plan-v1.json.db-gate.json': '72e832b21cfca66604e502ac5648bb3c8c5ec2a57950db728eaf81710f403e0a', 'output/refine-run-20261120-f17/root-seg3-global-static-ids-v1.json': '956ad4cd9bee681aae1030eea5e9f9825e1ca56c70f9a04e0e99905045e8d021', 'output/refine-run-20261120-f17/root-seg3-initial-native-final-v1.json': 'bc4c971d634f989087c46cda7147d46426a72743fcdfa9c5839462393ea53a70', 'output/refine-run-20261120-f17/root-seg3-main-before-query-batch-v2.json': 'd9a538238aeb22b6e9f21356b8141fc9f2a6fc4b23e1d3cd187a05176b193809', 'output/refine-run-20261120-f17/root-seg3-model-independent-review-v1.json': 'b1c2ecddd066cd027b7291c0a93c8e5fab20153f222d9a9b2db07c1330818cbd', 'output/refine-run-20261120-f17/root-seg3-scope-closure-seeds-input-v1.json': 'cec05b032980b90584effc6c585c61da1a352fd2682ed86c6d387c379707191b', 'output/refine-run-20261120-f17/root-seg3-scope-equates-input-v2.json': '402cdb5ebd925e5f8b258b1276567c7660dca4a5ef923429fc5f449198b800bc', 'output/refine-run-20261120-f17/root-seg3-scope-functions-input-v1.json': '96998d2b822660d79546046061b66e0762be32a3fd447762f7f62508fd2462fd', 'output/refine-run-20261120-f17/root-seg3-scope-property-slots-input-v1.json': 'a64ef3968386f2745c6c626a465ca117c8971088b5967e9b330950113141c742', 'output/refine-run-20261120-f17/root-seg3-scope-slots-input-v1.json': 'cec05b032980b90584effc6c585c61da1a352fd2682ed86c6d387c379707191b', 'output/refine-run-20261120-f17/root-seg3-scope-words-input-v1.json': 'ddb5d5445ff6fdf56fac015a4db688be7eb8a09b246e59e82737812b43dde646', 'output/refine-run-20261120-f17/root-seg3-source-owners-final-v1.json': '83daff75a300df977be41a1631b3f4f148e1cf1c52cf0b2df660091165aca008', 'output/refine-run-20261120-f17/root-source-baseline-f17seg3.json': 'e4784fcfe017606d96342302b366e691b33b31cfc71244873e1418ea88c1a6db', 'output/refine-run-20261120-f17/root_f17_seg3_custody_v1.py': 'a2290e6ccd932caaa35fc9c0e2003a0931cafc4e60833c281eac594e0a1c91c2', 'output/refine-run-20261120-f17/root_f17_seg3_native_collector_v2.py': 'bad7888e334cfaf415da791bf057dd8a547d702afe3a45ef452ab370ec9a8ec8', 'output/refine-run-20261120-f17/root_verify_seg3_before_v2.py': '84d22f23321d8ad680c859cf7b4f791cf2eb5f20354a042c945acd18d909a5c4', 'output/refine-run-20261120-f17/seg3-source254/asm/17_duelfield_pack_frame.s': '99a8a068712d41700472a4bd6699d022b2cda753ffb004444fa1a5d4345c888f', 'output/refine-run-20261120-f17/seg3-source254/doc/dev/naming-proposals.csv': '770ddf99a1fbc51eeef91035f4c9bc2551ea949c662caccb8c06108e163dd65f', 'roms/2343.gba': 'f405c620da05a817a5d63f45a4707b914260fb5802fe519b1e31bf050ba8f524'}
EXPECTED_COUNTS = {'EQ_ADD': 77, 'REF_ADD': 60, 'REF_PRESERVE': 12, 'SOURCE_LABEL': 149, 'SOURCE_EOL': 149, 'TARGET_LABEL': 3, 'TARGET_USER_PRESERVE': 21, 'DATA_REF_ADD': 60, 'FUNCTION_RENAME': 9, 'PLATE': 10, 'INSTRUCTION_EOL': 2}
COLLECTOR_INPUT_NAMES = ['root-seg3-scope-functions-input-v1.json', 'root-seg3-scope-words-input-v1.json', 'root-seg3-scope-slots-input-v1.json', 'root-seg3-scope-equates-input-v2.json', 'root-seg3-scope-property-slots-input-v1.json', 'empty-input-v1.json', 'root-seg3-scope-closure-seeds-input-v1.json']
AUTH_CONTRACT_SHA256 = '924e0ad8bf0e1ed81553ae60eaf9c495b467e68706277114779427c564e8ddf8'
ANALYSIS_FREEZE_SHA256 = 'c88b809d384b1b5932c6997a553a19e773855633aac2b94fd9b8b7058638e908'
ANALYSIS_REVIEW_SHA256 = 'bc2ac374dff2852d46aa37976052b9c1a78b9cb0d4d5353cdf6cc380bf9e1eb2'
LITERAL_LABEL_POLICY = 'CREATE_GLOBAL_USER_PRIMARY; NO_EXPLICIT_SYMBOL_DELETE; PRESERVE_ALL_STATIC_SYMBOL_METADATA'

# -*- coding: ascii -*-
# F17-Seg3 callable getter-only scope. No entry point, transaction or writer.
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
    rows(function_requests, 232, 'Function requests')
    rows(word_requests, 1403, 'word requests')
    slots = rows(slot_requests, 4445, 'slot requests')
    rows(property_requests, 271, 'property requests')
    nullable = rows(nullable_property_heads, 0, 'nullable property heads')
    rows(closure_seeds, 4445, 'Tiny seeds')
    if type(segment_equates) is not list or segment_equates != ['AOB_CARD_TILE_VRAM', 'ATTRIBUTE_NAME_FIRST_STRING_ID', 'DEMO_CLEAR_BITS_16_9', 'EWRAM_BASE', 'FONT_STATE_CHOICE_ORDINAL_OFF', 'FONT_STATE_DIALOG_TEXT_ROWS_OFF', 'FONT_STATE_DISPLAY_FRAME_STEP_HI_OFF', 'FONT_STATE_DISPLAY_FRAME_STEP_LO_OFF', 'FONT_STATE_DISPLAY_MASTER_PACKED_OFF', 'FONT_STATE_DISPLAY_MODE_OFF', 'FONT_STATE_DISPLAY_PHASES_PACKED_OFF', 'FONT_STATE_DISPLAY_ROW_COUNT_OFF', 'FONT_STATE_OPTION_TEXT_BUFFERS_OFF', 'FONT_STATE_OPTION_Y_ARRAY_OFF', 'FONT_STATE_REQUIRED_ATTRIBUTE_CHOICES_OFF', 'FONT_STATE_SELECTED_ATTRIBUTES_OFF', 'FONT_STATE_SELECTED_OPTION_ROWS_OFF', 'FONT_STATE_SELECTION_INDEX_CLEAR_MASK', 'FONT_STATE_SELECTION_INDEX_OFF', 'FONT_TEXT_MASTER_PACKED_HI_OFF', 'FONT_TEXT_MASTER_PACKED_LO_OFF', 'FONT_TEXT_OPTION_Y_ARRAY_OFF', 'FONT_TEXT_ROW_COUNT_OFF', 'GSETTINGS_OFFSET', 'OBJ_PALRAM_SLOT_3', 'OBJ_PALRAM_SLOT_4', 'VIJA_INTRO_TILE_VRAM', 'card_attribute_icon_palettes', 'card_attribute_icon_tiles', 'choice_cursor_obj_tile', 'coin_choice_cursor_arrow_tile', 'duel_field_shared_obj_palette', 'effect_option_scroll_up_tile', 'font_jp_base_table', 'gEquipEffectZoneBase', 'gFontDialogOptionTextBuffers', 'gFontDisplayChoiceOrdinal', 'gFontDisplayChoiceSelectionPacked', 'gFontDisplayTextBuffer', 'gFontJpCtx', 'gFontState', 'gP1LifePoints', 'gPrng', 'game_str_ja', 'game_str_pointer_table', 'phase_choice_obj_tiles']:
        raise RuntimeError('Exact ordered46 segment-equate names required')
    if static_id_authority.get('iteration_finished') is not True or all_id_authority.get('iteration_finished') is not True or all_id_authority.get('dynamic_ID_public_getter_verified') is not True:
        raise RuntimeError('Complete native BEFORE identity enumeration required')
    statics = static_id_authority['rows']
    if type(statics) is not list or len(statics) != 37385:
        raise RuntimeError('Complete37385 static authority rows')
    static_ids = []
    previous = 0
    for row in statics:
        if type(row) is not dict or set(row) != set(('id','address','name','qualified_name','type','source','dynamic','namespace_id')) or row['dynamic'] is not False or not integer(row['id']) or row['id'] <= previous:
            raise RuntimeError('Static identity DTO/type/order')
        static_ids.append(row['id'])
        previous = row['id']
    if static_id_authority['maximum_static_id'] != 40323 or static_ids[-1] != 40323:
        raise RuntimeError('Exact maximum old static identity40323')
    observed_static = all_id_authority['static_ids']
    if type(observed_static) is not list or len(observed_static) != 37385 or any(not integer(value) for value in observed_static) or observed_static != static_ids:
        raise RuntimeError('Independent native static identity lists disagree')
    expected_counts = {'iterated':84226,'static':37385,'dynamic':46841,'function_symbols':5414}
    native_static_counts = static_id_authority['counts']
    if type(native_static_counts) is not dict or set(native_static_counts) != set(expected_counts) or any(type(native_static_counts[key]) not in (int, long) or native_static_counts[key] != expected_counts[key] for key in expected_counts):
        raise RuntimeError('Strict complete static identity counts')
    counts = all_id_authority['counts']
    if type(counts) is not dict or set(counts) != set(expected_counts) or any(type(counts[key]) not in (int, long) or counts[key] != expected_counts[key] for key in expected_counts):
        raise RuntimeError('Strict complete84226 native identity counts')
    dynamics = all_id_authority['dynamic_rows']
    if type(dynamics) is not list or len(dynamics) != 46841:
        raise RuntimeError('Complete46841 dynamic authority rows')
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
    return {'status': 'F17_SEG3_READONLY_NATIVE_BUNDLE_DRAFT', 'program_name': unicode(currentProgram.getName()),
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
            'output/refine-run-20261120-f17/f17-seg3-semantic-firststage-final-v3.json'],
        'analysis_review_sha256': INPUT_HASHES['doc/dev/refine/F17-Seg-3.review.md'],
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
        'schema': 'F17_SEG3_ROOT_ONCE_SAVE_GATE_V1',
        'status': 'ROOT_F17_SEG3_IMPLEMENTATION_GATE_PASS',
        'segment': 'F17-Seg-3',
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
            'F17_SEG3_PHASE1_%s_COMPLETE' % EVIDENCE_VERSION.upper() or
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
        'segment': 'F17-Seg-3',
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
        'segment': 'F17-Seg-3',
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
        write_json('f17-seg3-%s-failures-%s.json' % (MODE, EVIDENCE_VERSION), {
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

ROOT_FULL_PRESTATE=artifact('root-seg3-full-native-before-v2.json')
PROPERTIES_BEFORE=artifact('root-seg3-full-properties-before-v1.json')
LABEL_CLOSURE_BEFORE=artifact('root-seg3-full-closure-before-v1.json')
PRIMITIVES=artifact('f17-seg3-semantic-primitives-v2.json')
NATIVE_AFTER=artifact('f17-seg3-expected-native-model-v1.json')
PROPERTY_AFTER=artifact('f17-seg3-expected-properties-model-v1.json')
LABEL_CLOSURE_AFTER=artifact('f17-seg3-expected-closure-model-v1.json')
BINDING=artifact('f17-seg3-mode-b-inputs-v1.json')
STATIC_ID_BEFORE=artifact('root-seg3-global-static-ids-v1.json')
ALL_ID_BEFORE=artifact('root-seg3-global-dynamic-ids-v1.json')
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
    review=artifact('f17-seg3-semantic-review-final-v1.json')
    if review['status']!='PASS' or not strict_integer(review['finding_count'],0):raise RuntimeError('Independent semantic PASS required')
    for name in ('root-seg3-model-independent-review-v1.json','f17-seg3-source-plan-subset-review-v1.json'):
        approved=artifact(name)
        if approved['status']!='PASS' or not strict_integer(approved['finding_count'],0):raise RuntimeError('Independent frozen model/source subset PASS required')
    if (len(PRIMITIVES['words']),len(PRIMITIVES['plates']),len(PRIMITIVES['instruction_eol']),len(NEW_USER_LABELS),len(TARGET_MATERIALIZATIONS),len(SOURCE_LABEL_ADDRESSES),len(FROZEN_ODD_IDS))!=(149,10,2,152,3,149,0):raise RuntimeError('Exact approved scopes')
    literal_roles=dict((x['address'],x['name_after']) for x in PRIMITIVES['primary_changes'] if x['role']=='literal_slot_USER_primary')
    target_roles=dict((x['address'],x['name_after']) for x in PRIMITIVES['primary_changes'] if x['role']=='target_USER_primary')
    literal_policies=dict((x['address'],x['slot_label']) for x in PRIMITIVES['words'] if x['slot_label_policy']==LITERAL_LABEL_POLICY)
    target_policies=dict((x['address'],x['name']) for x in PRIMITIVES['target_plans'] if x['native_action']=='CREATE_GLOBAL_USER_PRIMARY')
    metadata_assert('exact149 literal policy and role names',literal_policies,literal_roles)
    metadata_assert('exact3 target policy and role names',target_policies,target_roles)
    if SOURCE_LABEL_ADDRESSES!=set(int(a,16) for a in literal_roles) or TARGET_MATERIALIZATIONS!=set(int(a,16) for a in target_roles):raise RuntimeError('Exact role scope sets')
    if set(literal_roles)&set(target_roles) or len(set(literal_roles)|set(target_roles))!=152:raise RuntimeError('Disjoint152 USER scope')
    if any(x['slot_label_policy']!=LITERAL_LABEL_POLICY for x in PRIMITIVES['words']):raise RuntimeError('No shared or anonymous source-label actions')
    if PRIMITIVES['R4'] or PRIMITIVES['R7'] or PRIMITIVES['section5_1'] or PRIMITIVES['signature_policy']!='DOC_ONLY; PRESERVE_COMPLETE_NATIVE_ABI_AND_BODY':raise RuntimeError('No R4/R7/type/body/ABI/override actions')
    closure=PRIMITIVES['observer_closure']
    if closure['existing_DEFAULT_unit_seeds']!=76 or closure['typed_edges_to_changed_primary']!=0 or closure['global_DEFAULT_typed_primary_derivation_count_in_complete_closure']!=0 or closure['prospective_DEFAULTs']:raise RuntimeError('All76 LABs preserved; no DEFAULT derivation or prospective odd actions')
    metadata_assert('Main full scope',ROOT_FULL_PRESTATE['counts'],dict(words=1403,extra_units=40824,functions=232,slots=4445,targets=223))
    metadata_assert('Tiny full scope',LABEL_CLOSURE_BEFORE['counts'],dict(seeds=4445,slots=18719,incoming=16795,typed_pointer_edges=2092))
    if len(ROOT_FULL_PRESTATE['segment_equates'])!=46 or len(PROPERTIES_BEFORE['rows'])!=29215 or PROPERTIES_BEFORE['input_instruction_slots']!=271:raise RuntimeError('Exact46 EQ views and complete Properties')
    for row in PRIMITIVES['words']:metadata_assert('word full BEFORE',BEFORE_STATES[int(row['address'],16)],row['before'])
    for row in PRIMITIVES['target_plans']:metadata_assert('target full BEFORE',BEFORE_STATES[int(row['address'],16)],row['before'])
    for row in PRIMITIVES['plates']:metadata_assert('plate complete Function BEFORE',BEFORE_FUNCTIONS[int(row['entry'],16)],row['before_full_function'])
    for row in PRIMITIVES['instruction_eol']:
        state=BEFORE_STATES[int(row['PC'],16)];metadata_assert('instruction complete BEFORE',state,row['before'])
        if state['instruction'] is None or state['eol']!=row['before_native_EOL']:raise RuntimeError('Actual instruction EOL authority')
    texts=[x['eol_after'] for x in PRIMITIVES['words']+PRIMITIVES['instruction_eol']]+[x['plate_after'] for x in PRIMITIVES['plates']]
    if len(texts)!=161 or any(not isinstance(x,basestring) or len(x)>500 or any(ord(c)>127 for c in x) for x in texts):raise RuntimeError('Exact161 ASCII comments at most500 chars')
    snapshot=read_json(SNAPSHOT_NAME);baseline=artifact('root-source-baseline-f17seg3.json')
    additions=set(['tools/ghidra-labeling/RefineF17Seg3.py']+['doc/dev/refine/F17-Seg-3.'+suffix for suffix in ('proposal.md','review.md','slots.md','plates.md')])
    if not strict_integer(snapshot['file_count'],259) or set(snapshot['files'])!=set(baseline['files'])|additions:raise RuntimeError('source259 exact membership')
    for relative,row in snapshot['files'].items():
        if not strict_sized_hash_row(row):raise RuntimeError('Strict sized snapshot row')
        if relative in baseline['files']:metadata_assert('source254 baseline row',row,baseline['files'][relative])
        for base,digest in [(ROOT,row['sha256']),(os.path.join(ROOT,snapshot['snapshot_directory']),row['snapshot_sha256'])]:
            path=os.path.join(base,relative)
            if os.path.getsize(path)!=row['size'] or file_hash(path)!=digest:raise RuntimeError('source259 live/copy drift '+relative)


def ensure_user_label(value,name):
    before=BEFORE_STATES[value]['symbols']
    metadata_assert('whole original symbols before new USER',[symbol_row(x) for x in symbols.getSymbols(toAddr(value))],before)
    if len(before)!=1 or before[0]['source']!='DEFAULT':raise RuntimeError('Exact single DEFAULT before new USER')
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
    return dict(status='F17_SEG3_READONLY_NATIVE_BUNDLE_DRAFT',program_name=ROOT_FULL_PRESTATE['program_name'],function_count=ROOT_FULL_PRESTATE['function_count'],native=ROOT_FULL_PRESTATE,instruction_properties=PROPERTIES_BEFORE,label_closure=LABEL_CLOSURE_BEFORE)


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
    if len(bindings)!=152 or len(set(bindings.values()))!=152:raise RuntimeError('Distinct152 new USER identities')
    result=expected_before_bundle();result.update(native=NATIVE_AFTER,instruction_properties=PROPERTY_AFTER,label_closure=LABEL_CLOSURE_AFTER)
    return bind_dynamic(result,bindings)


def verify_post(pre):
    current=runtime_capture();metadata_assert('complete POST',current,expected_post_bundle(current))
    if MODE in ('apply','fullrollback'):metadata_assert('exact action counts',COUNTS,EXPECTED_COUNTS)
    write_json('f17-seg3-'+MODE+'-complete-post-'+EVIDENCE_VERSION+'.json',current)
    return current


def verify_plan(plan,prestate_hash):
    if plan.get('status')!='F17_SEG3_PLAN_FROZEN':raise RuntimeError('Frozen runtime plan required')
    required=dict(static_generation=1,runtime_evidence_version=EVIDENCE_VERSION,script_sha256=file_hash(getSourceFile().getAbsolutePath()),prestate_sha256=prestate_hash,source_snapshot_manifest=SNAPSHOT_NAME,source_snapshot_sha256=file_hash(os.path.join(RUN,SNAPSHOT_NAME)),fresh_proof_sha256=file_hash(os.path.join(RUN,FRESH_PROOF_NAME)),counts=EXPECTED_COUNTS,analysis_freeze_sha256=ANALYSIS_FREEZE_SHA256,analysis_review_sha256=ANALYSIS_REVIEW_SHA256)
    metadata_assert('exact runtime plan',plan,dict(required,status='F17_SEG3_PLAN_FROZEN'))
    proof=read_json(FRESH_PROOF_NAME)
    if proof.get('status')!='PASS' or proof.get('fresh_sha256')!=prestate_hash or proof.get('script_sha256')!=required['script_sha256']:raise RuntimeError('Fresh proof binding')

def receipt_bindings(save_authorization=None):
    result = {
        'script_sha256': file_hash(getSourceFile().getAbsolutePath()),
        'plan_sha256': file_hash(os.path.join(RUN, PLAN_NAME)),
        'fresh_sha256': file_hash(os.path.join(RUN, PRESTATE_NAME)),
        'fresh_proof_sha256': file_hash(os.path.join(RUN, FRESH_PROOF_NAME)),
        'source_snapshot_sha256': file_hash(os.path.join(RUN, SNAPSHOT_NAME)),
        'freeze_sha256': INPUT_HASHES['output/refine-run-20261120-f17/f17-seg3-semantic-firststage-final-v3.json'],
        'review_sha256': INPUT_HASHES['doc/dev/refine/F17-Seg-3.review.md'],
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
    print('STATUS: OK PRESTATE native232 states4445 props29215 Tiny18719')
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
    write_json('f17-seg3-dry-%s.json' % EVIDENCE_VERSION, payload)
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
        tx = currentProgram.startTransaction('F17-Seg-3 approved materialization')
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
        write_json('f17-seg3-%s-%s.json' % (MODE, EVIDENCE_VERSION), payload)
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
        write_json('f17-seg3-%s-failure-%s.json' % (MODE, EVIDENCE_VERSION),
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
    write_json('f17-seg3-persisted-check-%s.json' % EVIDENCE_VERSION, payload)
    print('STATUS: OK CHECK FAIL=0')




