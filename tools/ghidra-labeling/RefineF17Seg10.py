# -*- coding: ascii -*-
#@runtime Jython
#@category Ygo-ex2006.Refine
# F17-Seg10 approved labels/equates/comments/renames and R7 pointer21 plus NULL DWORD; preserve ANALYSIS namespaces and native ABI/body. Root controls every native invocation.
import csv,json,os,traceback,hashlib,re
from collections import Counter
from ghidra.program.model.listing import CodeUnit
from ghidra.program.model.symbol import RefType,SourceType
from ghidra.program.model.data import DWordDataType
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
PLAN_NAME='f17-seg10-plan-v1.json'
PRESTATE_NAME='f17-seg10-fresh-full-prestate-v1.json'
SNAPSHOT_NAME='f17-seg10-source-snapshot-preapply-v1.json'
FRESH_PROOF_NAME='f17-seg10-fresh-canonical-proof-v1.json'
AUTH_CONTRACT_NAME='f17-seg10-once-save-contract-v1.json'
GRANT_NAME='root-f17-seg10-implementation-gate-v1.json'
ROOT_ATTEMPT_NAME='f17-seg10-apply-once-v1.json'
SCRIPT_CLAIM_NAME='f17-seg10-script-apply-claim-v1.json'
APPLY_RECEIPT_NAME='f17-seg10-apply-v1.json'
PHASE1A_MANIFEST_NAME='f17-seg10-phase1a-manifest-v1.json'
PHASE1_MANIFEST_NAME='f17-seg10-phase1-manifest-v1.json'
PHASE1_AUDIT_NAME='f17-seg10-phase1-static-review-v1.json'
FAILS=[]
is_lower_hex64=lambda value:isinstance(value,basestring) and len(value)==64 and re.match(r'^[0-9a-f]{64}$',value) is not None


INPUT_HASHES = {'doc/dev/refine/F17-Seg-10.plates.md': '7bdd821f47230c9727124df9b1ef94ff81743589137f5fc1f6e9757b181957a1', 'doc/dev/refine/F17-Seg-10.proposal.md': '980d9bd14f7bdd9cc018339cb7f86d727d723a88560fbe3f46e527c27a47a7b3', 'doc/dev/refine/F17-Seg-10.review.md': '60807f82650525e9b6894eb156d66305b329f663adb02975bdf4c2caaf335e1b', 'doc/dev/refine/F17-Seg-10.slots.md': '85bc1114a5067b860a3f21294b76ea222f393cff8df2e05fb9740ea37cc626bd', 'output/refine-run-20261120-f17/f17-seg10-collector-before-static-partial-final-v1.json': '2fdfc99b86365cb31a2c15afc61782320e71296ab14f5651a4a51223452df224', 'output/refine-run-20261120-f17/f17-seg10-collector-static-partial-final-v1.json': '0283450d4ed3b2d9f89be7f55526a035028d7123254e654e3b4bc174e77ad498', 'output/refine-run-20261120-f17/f17-seg10-expected-closure-model-v1.json': '90c01030adfcd5c50f2535d7da3cbe782318d7242fbdac0bdd44b7f8fe7e7110', 'output/refine-run-20261120-f17/f17-seg10-expected-native-model-v1.json': '81f0eb3447a9ee2098a546adadc900d1ef02a594037f7f0281494f55d8b51d0a', 'output/refine-run-20261120-f17/f17-seg10-expected-properties-model-v1.json': 'f3d0a7e17534282d5d72df31f77f4ed18168ccb0cd84c8703ca38dfb0c7580b0', 'output/refine-run-20261120-f17/f17-seg10-extra-protected-source-copies-final-v1.json': '19b21a426d8fdac5149f21ea3df4b5de2a41737ba6fe6cd345ba0bfb70b8c867', 'output/refine-run-20261120-f17/f17-seg10-full-exporter-renderer-AST-partial-v1.json': 'dce3b7f4d8c8872f83a45fc6906828c65281962fa03858131751433fe0250df6', 'output/refine-run-20261120-f17/f17-seg10-full-scope-final-v2.json': '4f3dad3a9ab28c473182a044d8e61c6503bdfe5d16954908adcfaf0a1cc56fc2', 'output/refine-run-20261120-f17/f17-seg10-gas-projections-v1.json': '20d580cfd89f707000fd3c23cdd92ad29c33ff6954df14247847ccb6a18a55ca', 'output/refine-run-20261120-f17/f17-seg10-mode-b-inputs-v1.json': '71391dc916d0bbe344a557920174475fd734b2d83dd02c0c8ada2fade1dbb34d', 'output/refine-run-20261120-f17/f17-seg10-model-inputs-v1.json': '5ada7fc8aba481ad3da170c229a13f29955027d63487513514b9da1104211913', 'output/refine-run-20261120-f17/f17-seg10-model-partial-final-v1.json': '7e95a69ca924d3506d44bbe366b5778d9b7e2bfc469175e1988066e673d96f80', 'output/refine-run-20261120-f17/f17-seg10-model-static-checks-v1.json': 'b2e8aaab7dbc41c1d8968a9479f167e498054154dcaaa83096a4d0a3ea932f9c', 'output/refine-run-20261120-f17/f17-seg10-once-save-contract-v1.json': 'e71cd50d95d862570c9925cc412f578b25e939e8c8a9a26d412da3ea3c024b38', 'output/refine-run-20261120-f17/f17-seg10-pins-complete-renderer-static-replay-final-v1.json': '30d7ce71bef0583bbf6949a80ee97241c285361fa9c191c004048207a3b3cb4a', 'output/refine-run-20261120-f17/f17-seg10-post-model-v1.py': '2c0cf9656a1ef0c2aaffecccad3bde767cd749f76a99328a1d97f3862e36bfc5', 'output/refine-run-20261120-f17/f17-seg10-registry-plan-v1.json': '20e363253ff8ccfd6a9cbe071a0c4ed017852bd3b41d21fdcb1809cd0e1f492a', 'output/refine-run-20261120-f17/f17-seg10-semantic-firststage-final-v1.json': 'a7e9f5aee422b00683828e0289cd207558bf6fb2d5431409d7de04b69a69df12', 'output/refine-run-20261120-f17/f17-seg10-semantic-primitives-v1.json': 'a35cd71ebfc404834c811908e1e06927dbd93c5c53506be558a3aaf562900f2b', 'output/refine-run-20261120-f17/f17-seg10-semantic-review-final-v1.json': 'f00c1bd3e682338e9c31280755c0d8b775ae6ab1635786df3e6da9c79515c25e', 'output/refine-run-20261120-f17/f17-seg10-source-plan-core-partial-v1.json': '2539c1bbdce5f656e0b08a1cfa5df85a84e5c64a7e8840004d61e3d0950cf089', 'output/refine-run-20261120-f17/f17-seg10-source-plan-layout-partial-v1.json': '9c04d35f2001873368b912924082a77812e75dab76756ab5cfc2386f5606180c', 'output/refine-run-20261120-f17/f17-seg10-source-plan-partial-final-v2.json': '5180220cd5d5d73d7e163ba1bd4e7aba901ce454af2298a3cc14de4749dff845', 'output/refine-run-20261120-f17/f17-seg10-source-plan-selfcheck-v2.json': 'acc363454c01a785b01c90708b552d93be5e15fd285e9075695cc6bfab5f24d6', 'output/refine-run-20261120-f17/f17-seg10-source-plan-subset-review-v1.json': 'e7155a56f574ebf59716a19831c5bb1633e012e9f02345049ee6e85269b6941e', 'output/refine-run-20261120-f17/f17-seg10-source-scope-plan-v2.json': '3077fd00bf4432dfad5184b1cb2b0938048857c35bf8964a84a78b5f854b27f7', 'output/refine-run-20261120-f17/root-f17-seg10-preexisting-newlines-and-inventories-v1.json': '81dcc183b35d9ed759a31ceb0c9379b2299309c847541fc8d28fdfc518d9886a', 'output/refine-run-20261120-f17/root-f17-seg9-global-dynamic-ids-after-v1.json': '8bb9515a18e8e0fa405132c68135a2312663bc1a7d6d8320536083d51d0d0ff0', 'output/refine-run-20261120-f17/root-f17-seg9-global-static-ids-after-v1.json': '9dc61b302c6fb563c74c9cad03ad2fa112535a9bce68de8d22ffeeea5134b60a', 'output/refine-run-20261120-f17/root-preflight.json': '8006a3a55e75411d5d32c497368efab5bc2f9c5c712825e69dcdb3bcd056ecf2', 'output/refine-run-20261120-f17/root-seg10-custody-final-v1.json': '4b4c28351b53a463dc5266e9eea88b5e757e3645311d2966263ab1f4bb861f6e', 'output/refine-run-20261120-f17/root-seg10-full-before-final-v1.json': '8a85ee8a658377a188f585538d05861ed6df4375b65ff73fd1e940809be81dc0', 'output/refine-run-20261120-f17/root-seg10-full-closure-before-v2.json': 'dd9d597b34bd105c0300de373d9224d07f886ea7afdeb6435f6d642c7ba24139', 'output/refine-run-20261120-f17/root-seg10-full-native-before-v2.json': 'ef3386ad31e0055b90c41a87390cfade6684527b318535ff189690a7c1f88e04', 'output/refine-run-20261120-f17/root-seg10-full-properties-before-v2.json': '9294f7b251ba73748c31fa30f835b68d524c5174ba5352fb06cf61fc3bf1bfe1', 'output/refine-run-20261120-f17/root-seg10-global-ids-before-final-v1.json': 'd94828bc027b9049609ae9aa71f30ba93af3779ba36bdd5f641f859a0c664560', 'output/refine-run-20261120-f17/root-seg10-model-independent-review-v1.json': '8b7e186f4a0c0badff800886034bae3be7bce7cd9da128055a8fe01a5cfc689a', 'output/refine-run-20261120-f17/root-seg10-scope-closure-seeds-input-v2.json': '9ff9dfe8b2643f490ed34af0495efc14d8fc584a86a8a8f54be3263539415951', 'output/refine-run-20261120-f17/root-seg10-scope-equates-input-v2.json': 'd736879a0710f80770180442d9ec9d1e536eaf60840dde64448dba548e24f976', 'output/refine-run-20261120-f17/root-seg10-scope-functions-input-v2.json': '5f7621dc71427e5dcc08044d1a9b5c1ff36c597d9abaf4d1de3130022937733d', 'output/refine-run-20261120-f17/root-seg10-scope-nullable-property-heads-input-v2.json': '6ca5b9c803318c74488df0644a37a8a51881c137125ce8a245944325e383e5e1', 'output/refine-run-20261120-f17/root-seg10-scope-property-slots-input-v2.json': 'a981e098e014436815781e00e4fe43c622374fc3b27cdbcd5e8fbd91f3bb4e31', 'output/refine-run-20261120-f17/root-seg10-scope-slots-input-v2.json': '9ff9dfe8b2643f490ed34af0495efc14d8fc584a86a8a8f54be3263539415951', 'output/refine-run-20261120-f17/root-seg10-scope-words-input-v2.json': 'ff93fd416ae422cef299a5d9a859603412c6afd3b44798bd3ff7fa1325dbd9e9', 'output/refine-run-20261120-f17/root-source-baseline-f17seg10.json': '3201facfbdddb8c53124424c67c68b75fe12ca07a02258d321a7d33f65798e0a', 'output/refine-run-20261120-f17/root_f17_seg10_custody_v1.py': 'a7050c45a45f28631687802daa362a3a67d9f22583cfce2a624f1402f56f6c87', 'output/refine-run-20261120-f17/root_f17_seg10_native_collector_v2.py': '5f418b90cee95083c8d25fbb844ed70612f5210594862346ee264e7fb3cf2c2c', 'output/refine-run-20261120-f17/root_f17_seg10_verify_inputs_fragment_v1.py': '43ea2a121f4d950edd1fc863e249cf383dd1e48ea73582697f2099f75e26c253', 'output/refine-run-20261120-f17/root_f17_seg10_writer_fragment_v1.py': 'e89ccb825a71ec80cb47fe103fb804ed0e97ce8984986348daf0600dfa0437bc', 'roms/2343.gba': 'f405c620da05a817a5d63f45a4707b914260fb5802fe519b1e31bf050ba8f524'}
EXPECTED_COUNTS = {'EQ_ADD': 47, 'REF_ADD': 15, 'REF_PRESERVE': 47, 'SOURCE_LABEL': 108, 'SOURCE_EOL': 109, 'SOURCE_ANALYSIS_PRESERVE': 1, 'TARGET_LABEL': 4, 'TARGET_SHARED_SOURCE': 0, 'TARGET_USER_PRESERVE': 20, 'TARGET_ANALYSIS_PRESERVE': 6, 'DATA_REF_ADD': 16, 'FUNCTION_RENAME': 6, 'PLATE': 29, 'INSTRUCTION_EOL': 1, 'EXTERNAL_REF_ADD': 1, 'EXTERNAL_EOL': 1, 'R7_DWORD': 1, 'R7_POINTER_PRESERVE': 21, 'DERIVED_NAME_CHECK': 2}
COLLECTOR_INPUT_NAMES = ['root-seg10-scope-functions-input-v2.json', 'root-seg10-scope-words-input-v2.json', 'root-seg10-scope-slots-input-v2.json', 'root-seg10-scope-equates-input-v2.json', 'root-seg10-scope-property-slots-input-v2.json', 'root-seg10-scope-nullable-property-heads-input-v2.json', 'root-seg10-scope-closure-seeds-input-v2.json']
AUTH_CONTRACT_SHA256 = 'e71cd50d95d862570c9925cc412f578b25e939e8c8a9a26d412da3ea3c024b38'
ANALYSIS_FREEZE_SHA256 = 'a7e9f5aee422b00683828e0289cd207558bf6fb2d5431409d7de04b69a69df12'
ANALYSIS_REVIEW_SHA256 = '60807f82650525e9b6894eb156d66305b329f663adb02975bdf4c2caaf335e1b'
LITERAL_LABEL_POLICY = 'CREATE_GLOBAL_USER_PRIMARY'

import hashlib
import re
try:
    (long, unicode, basestring)
except NameError:
    long, unicode, basestring = (int, str, str)

def configure_scope(function_requests, word_requests, slot_requests, segment_equates, property_requests, nullable_property_heads, closure_seeds, static_id_authority, all_id_authority):
    global MODULE_START, MODULE_END, WORD_REQUESTS, SLOT_REQUESTS
    global OBSERVER_FUNCTIONS, PROPERTY_REQUEST_ADDRESSES, NULLABLE_PROPERTY_HEADS
    global CLOSURE_SEEDS, EXTERNAL_ALIAS_NAMES, PENALTY_EQUATE_NAMES
    global SEGMENT_EQUATE_NAMES, ALL_BEFORE_IDS

    def integer(value):
        return type(value) in (int, long) and 0 < value < 2 ** 63

    def rows(value, count, label):
        if type(value) is not list or len(value) != count:
            raise RuntimeError(label + ': strict input list/count')
        seen = set()
        previous = -1
        for row in value:
            if type(row) is not dict or not isinstance(row.get('address'), basestring) or re.match('^0x[0-9a-f]{8}$', row['address']) is None:
                raise RuntimeError(label + ': address DTO')
            address = int(row['address'], 16)
            if address in seen or address <= previous:
                raise RuntimeError(label + ': unique ordered addresses')
            seen.add(address)
            previous = address
        return seen
    rows(function_requests, 393, 'Function requests')
    rows(word_requests, 1618, 'word requests')
    slots = rows(slot_requests, 6857, 'slot requests')
    properties = rows(property_requests, 3193, 'property requests')
    nullable = rows(nullable_property_heads, 390, 'nullable property heads')
    if not nullable <= properties:
        raise RuntimeError('No-R4 nullable subset property requests')
    rows(closure_seeds, 6857, 'Tiny seeds')
    if type(segment_equates) is not list or segment_equates != ['AOB_CARD_TILE_VRAM', 'BG_CONTROL_PRIORITY_CLEAR_U16_MASK', 'BLEND_ALPHA_BOTH_FULL', 'CARD_DESCRIPTION_WIN0H_BOUNDS', 'CARD_DESCRIPTION_WININ_FLAGS', 'CARD_DESC_RENDER_PARAM', 'CARD_FRAME_PAL_SRC_ICON_A', 'CARD_FRAME_TILE_SRC_SPELL_B', 'DEMO_CLEAR_BITS_16_9', 'DISPCNT_WIN0_CLEAR_MASK', 'DISPCNT_WIN0_WIN1_CLEAR_MASK', 'DISPLAY_CTX_SLOT_DATA_MASK', 'DUEL_CTX_LIST_ACTION_PHASE_OFF', 'DUEL_CTX_LIST_AUX_ICON_SELECTIONS_OFF', 'DUEL_CTX_LIST_AUX_RECORDS_PREBASE_OFF', 'DUEL_CTX_LIST_CONTROL_2F53_OFF', 'DUEL_CTX_LIST_CONTROL_2F54_OFF', 'DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK', 'DUEL_CTX_LIST_DESCRIPTION_PHASE_OFF', 'DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF', 'DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF', 'DUEL_CTX_LIST_STEP_OFF', 'DUEL_CTX_LIST_STYLE_SELECTOR_PACKED_OFF', 'DUEL_CTX_LIST_TARGET_CODE_CLEAR_MASK', 'DUEL_CTX_LIST_TARGET_CONTROL_OFF', 'DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF', 'DUEL_CTX_LIST_WINDOW_SELECTION_TEST_MASK', 'DUEL_CTX_ZONE_STATE_OFF', 'DUEL_FIELD_DETAIL_CACHE_INVALID', 'DUEL_FIELD_MAIN_WIN_H_BOUNDS', 'DUEL_FIELD_PRNG_ANIM_FLAG_OFF', 'DUEL_FIELD_UI_EFFECT_FLAGS_OFF', 'EFFECT_OPTION_INDEX_U16_MASK', 'EWRAM_BASE', 'FIELD_BACKGROUND_WININ_FLAGS', 'FIELD_BACKGROUND_WIN_V_BOUNDS', 'FONT_STATE_CHOICE_ORDINAL_OFF', 'FONT_STATE_DIALOG_TEXT_ROWS_OFF', 'FONT_STATE_DISPLAY_FRAME_STEP_HI_OFF', 'FONT_STATE_DISPLAY_FRAME_STEP_LO_OFF', 'FONT_STATE_DISPLAY_MASTER_PACKED_OFF', 'FONT_STATE_DISPLAY_MODE_OFF', 'FONT_STATE_DISPLAY_PHASES_PACKED_OFF', 'FONT_STATE_DISPLAY_ROW_COUNT_OFF', 'FONT_STATE_NUMBER_CHOICE_MINIMUM_OFF', 'FONT_STATE_OPTION_TEXT_BUFFERS_OFF', 'FONT_STATE_OPTION_Y_ARRAY_OFF', 'FONT_STATE_SELECTED_OPTION_ROWS_OFF', 'FONT_STATE_SELECTION_INDEX_CLEAR_MASK', 'FONT_STATE_SELECTION_INDEX_OFF', 'FONT_STATE_ZONE_REFERENCE_CLEAR_MASK', 'FONT_STATE_ZONE_REFERENCE_PACKED_HI_OFF', 'FONT_STATE_ZONE_REFERENCE_PACKED_OFF', 'FONT_TEXT_MASTER_PACKED_HI_OFF', 'FONT_TEXT_MASTER_PACKED_LO_OFF', 'FONT_TEXT_OPTION_Y_ARRAY_OFF', 'FONT_TEXT_ROW_COUNT_OFF', 'GAME_STR_NO_CARDS_ID', 'GSETTINGS_OFFSET', 'MONSTER_RACE_NAME_FIRST_STRING_ID', 'NO_CHOICE_ES_TEXT_DELTA', 'NUMBER_BUFFER_FORMAT_ID_OFF', 'NUMBER_BUFFER_MINIMUM_OFF', 'NUMBER_BUFFER_SELECTION_PACKED_OFF', 'OAM_ATTR2_CHARNAME_MASK', 'OBJ_PALRAM_SLOT_3', 'OBJ_PALRAM_SLOT_4', 'OBJ_TILE_VRAM_BASE', 'PACK_ACTION_LABEL_TILE_DIMENSIONS', 'PACK_ACTION_LEFT_LABEL_PACKED_XY', 'PACK_ACTION_LEFT_LABEL_TILE_PALETTE', 'PACK_ACTION_RIGHT_LABEL_FIRST_TILE', 'PACK_ACTION_RIGHT_LABEL_PACKED_XY', 'PACK_ACTION_RIGHT_LABEL_TILE_PALETTE', 'PACK_ALL_LAYER_BLEND_CONTROL', 'PACK_AOB_CYCLE_TIMER_FROM_SCROLL_OFF', 'PACK_BG1CNT_INITIAL', 'PACK_CARD_AOB_CONTEXT_OFF', 'PACK_CARD_ENTRY_LIST_PTR_OFF', 'PACK_CARD_OUTLINE_FRAME_TOTAL_OFF', 'PACK_CARD_OUTLINE_START_X_OFF', 'PACK_CARD_OUTLINE_TARGET_X_OFF', 'PACK_CARD_OUTLINE_X_OFF', 'PACK_CARD_OUTLINE_Y_OFF', 'PACK_CURRENT_RECORD_INDEX_OFF', 'PACK_DESCRIPTOR_TABLE_PTR_OFF', 'PACK_OPENING_BLEND_CONTROL', 'PACK_OUTLINE_OBJ_32X64_PACKED_ATTR', 'PACK_PULSE_OBJ_TILE_PALETTE', 'PACK_SCENE_FLAGS_OFF', 'PACK_SCENE_RECORD_INDEX_REL_OFF', 'PACK_SCENE_TEXT_FLAGS_FROM_SCROLL_OFF', 'PACK_SCENE_TEXT_FLAGS_OFF', 'PACK_SCROLL_BLEND_CONTROL', 'PACK_SCROLL_WIN0_VERTICAL_BOUNDS', 'PACK_SCROLL_WIN1_VERTICAL_BOUNDS', 'PACK_SCROLL_WINDOW_IN_FLAGS', 'PLAYER_BLOCK_STRIDE', 'VIJA_INTRO_TILE_VRAM', 'YES_CHOICE_ES_TEXT_DELTA', 'ZONE_CARD_DETAIL_DESCRIPTOR_BASE_BITS', 'ZONE_CARD_LIST_EFFECT_BADGE_TILE_BASE', 'ZONE_CARD_LIST_ENTRY_ICON_TILE_BASE', 'ZONE_CARD_LIST_FIXED_MARKER_XY', 'ZONE_CARD_LIST_FOOTER_MAP_SIZE', 'ZONE_CARD_LIST_FRAME_MAP_SIZE', 'ZONE_CARD_LIST_NAME_FOREGROUND_GLYPH_PARAM', 'ZONE_CARD_LIST_NAME_OUTLINE_GLYPH_PARAM', 'ZONE_CARD_LIST_OVERFLOW_FILL_ATTR', 'ZONE_CARD_LIST_OVERFLOW_FIRST_TILE', 'ZONE_CARD_LIST_RECORD_MARKER_ATTR_HIGH_BITS', 'ZONE_CARD_LIST_SECONDARY_ARROW_TILE', 'ZONE_CARD_LIST_STYLE2_ICON_ATTR2', 'ZONE_CARD_LIST_STYLE3_ICON_ATTR2', 'ZONE_CARD_LIST_STYLE4_ICON_ATTR2', 'ZONE_CARD_LIST_STYLE5_ICON_ATTR2', 'ZONE_CARD_LIST_ZONE_BADGE_TILE_BASE', 'choice_cursor_obj_tile', 'coin_choice_cursor_arrow_tile', 'duel_field_shared_obj_palette', 'font_jp_base_table', 'gEquipEffectZoneBase', 'gFontDialogOptionTextBuffers', 'gFontDisplayTextBuffer', 'gFontJpCtx', 'gFontState', 'gP1LifePoints', 'gPrng', 'game_str_ja', 'game_str_pointer_table', 'shared_obj_text_tiles_12800']:
        raise RuntimeError('Exact ordered131 segment-equate names required')
    if static_id_authority.get('iteration_finished') is not True or all_id_authority.get('iteration_finished') is not True or all_id_authority.get('dynamic_ID_public_getter_verified') is not True:
        raise RuntimeError('Complete native BEFORE identity enumeration required')
    statics = static_id_authority['rows']
    if type(statics) is not list or len(statics) != 38605:
        raise RuntimeError('Complete38605 static authority rows')
    static_ids = []
    previous = 0
    for row in statics:
        if type(row) is not dict or set(row) != set(('id', 'address', 'name', 'qualified_name', 'type', 'source', 'dynamic', 'namespace_id')) or row['dynamic'] is not False or (not integer(row['id'])) or (row['id'] <= previous):
            raise RuntimeError('Static identity DTO/type/order')
        static_ids.append(row['id'])
        previous = row['id']
    if static_id_authority['maximum_static_id'] != 41543 or static_ids[-1] != 41543:
        raise RuntimeError('Exact maximum old static identity41543')
    observed_static = all_id_authority['static_ids']
    if type(observed_static) is not list or len(observed_static) != 38605 or any((not integer(value) for value in observed_static)) or (observed_static != static_ids):
        raise RuntimeError('Independent native static identity lists disagree')
    expected_counts = {'iterated': 84457, 'static': 38605, 'dynamic': 45852, 'function_symbols': 5414}
    native_static_counts = static_id_authority['counts']
    if type(native_static_counts) is not dict or set(native_static_counts) != set(expected_counts) or any((type(native_static_counts[key]) not in (int, long) or native_static_counts[key] != expected_counts[key] for key in expected_counts)):
        raise RuntimeError('Strict complete static identity counts')
    counts = all_id_authority['counts']
    if type(counts) is not dict or set(counts) != set(expected_counts) or any((type(counts[key]) not in (int, long) or counts[key] != expected_counts[key] for key in expected_counts)):
        raise RuntimeError('Strict complete84457 native identity counts')
    dynamics = all_id_authority['dynamic_rows']
    if type(dynamics) is not list or len(dynamics) != 45852:
        raise RuntimeError('Complete45852 dynamic authority rows')
    identities = set(static_ids)
    previous = 0
    for row in dynamics:
        if type(row) is not dict or set(row) != set(('id', 'address', 'type', 'source', 'dynamic', 'namespace_id')) or row['source'] != 'DEFAULT' or (row['dynamic'] is not True) or (not integer(row['id'])) or (row['id'] <= previous) or (row['id'] in identities):
            raise RuntimeError('Dynamic identity DTO/type/order/disjointness')
        if type(row['namespace_id']) not in (int, long) or not 0 <= row['namespace_id'] < 2 ** 63 or any((not isinstance(row[key], basestring) for key in ('address', 'type', 'source'))):
            raise RuntimeError('Dynamic identity complete field types')
        identities.add(row['id'])
        previous = row['id']
    if len(identities) != 84457:
        raise RuntimeError('Complete84457 BEFORE identities')
    MODULE_START, MODULE_END = (135053068, 135093892)
    WORD_REQUESTS, SLOT_REQUESTS = (word_requests, slot_requests)
    OBSERVER_FUNCTIONS = [int(row['address'], 16) for row in function_requests]
    PROPERTY_REQUEST_ADDRESSES = [int(row['address'], 16) for row in property_requests]
    NULLABLE_PROPERTY_HEADS = nullable
    CLOSURE_SEEDS = closure_seeds
    EXTERNAL_ALIAS_NAMES = ('check_equip_target_slot_eligible_by_field6_eq17_1', 'check_uria_tribute_slot_eligible_1', 'check_equip_target_slot_eligible_by_field9_eq4_field6_eq16_1', 'check_hamon_tribute_slot_eligible_1', 'check_equip_target_slot_eligible_by_whitelist_or_special_1', 'check_anteatereatingant_tribute_slot_eligible_1', 'exit_equip_phase_oob_epilogue')
    PENALTY_EQUATE_NAMES = ('ZONE_EFFECT_ATK_PENALTY_500', 'ZONE_EFFECT_ATK_PENALTY_400')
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
    defined_nullable = set()
    for value in sorted(addresses):
        if listing.getInstructionAt(toAddr(value)) is None:
            if value in NULLABLE_PROPERTY_HEADS:
                continue
            raise RuntimeError('Missing existing property instruction %08x' % value)
        if value in NULLABLE_PROPERTY_HEADS:
            defined_nullable.add(value)
        rows.append(instruction_property_row(value))
    if defined_nullable:
        raise RuntimeError('No-R4 nullable heads must remain non-Instructions')
    return {'status': 'F17_MODULE_READONLY_PRESTATE_OK',
            'query_kind': 'ROOT_F17_SEG10_NATIVE_FUNCTION_UNION_INSTRUCTION_PROPERTIES_PRESTATE_V1',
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
        raise RuntimeError('Native complete84457 BEFORE identities changed')
    return len(identities)


def capture():
    return {'status': 'F17_SEG10_READONLY_NATIVE_BUNDLE_DRAFT', 'program_name': unicode(currentProgram.getName()),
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
            'output/refine-run-20261120-f17/f17-seg10-semantic-firststage-final-v1.json'],
        'analysis_review_sha256': INPUT_HASHES['doc/dev/refine/F17-Seg-10.review.md'],
        'canonical_sha256': file_hash(require_file(
            'root-seg10-full-native-before-v2.json',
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
        'schema': 'F17_SEG10_ROOT_ONCE_SAVE_GATE_V1',
        'status': 'ROOT_F17_SEG10_IMPLEMENTATION_GATE_PASS',
        'segment': 'F17-Seg-10',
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
            'F17_SEG10_PHASE1_%s_COMPLETE' % EVIDENCE_VERSION.upper() or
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
        'segment': 'F17-Seg-10',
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
        'segment': 'F17-Seg-10',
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
        write_json('f17-seg10-%s-failures-%s.json' % (MODE, EVIDENCE_VERSION), {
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

ROOT_FULL_PRESTATE = artifact('root-seg10-full-native-before-v2.json')
PROPERTIES_BEFORE=artifact('root-seg10-full-properties-before-v2.json')
LABEL_CLOSURE_BEFORE=artifact('root-seg10-full-closure-before-v2.json')
PRIMITIVES = artifact('f17-seg10-semantic-primitives-v1.json')
NATIVE_AFTER = artifact('f17-seg10-expected-native-model-v1.json')
PROPERTY_AFTER = artifact('f17-seg10-expected-properties-model-v1.json')
LABEL_CLOSURE_AFTER = artifact('f17-seg10-expected-closure-model-v1.json')
BINDING=artifact('f17-seg10-mode-b-inputs-v1.json')
STATIC_ID_BEFORE = artifact('root-f17-seg9-global-static-ids-after-v1.json')
ALL_ID_BEFORE = artifact('root-f17-seg9-global-dynamic-ids-after-v1.json')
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
TARGET_MATERIALIZATIONS=set(int(x['address'],16) for x in PRIMITIVES['target_plans'] if x['native_action']=='CREATE_GLOBAL_USER_PRIMARY')
COUNTS=dict((key,0) for key in EXPECTED_COUNTS)


def verify_inputs():
    for relative,digest in INPUT_HASHES.items():
        if file_hash(os.path.join(ROOT,relative))!=digest:raise RuntimeError('Frozen input '+relative)
    review=artifact('f17-seg10-semantic-review-final-v1.json')
    if review['status']!='PASS' or not strict_integer(review['finding_count'],0):raise RuntimeError('Unique semantic PASS1 required')
    for name in ('root-seg10-model-independent-review-v1.json','f17-seg10-source-plan-subset-review-v1.json'):
        approved=artifact(name)
        if approved['status']!='PASS' or not strict_integer(approved['finding_count'],0):raise RuntimeError('Independent model/source subset PASS required')
    if (len(PRIMITIVES['words']),len(PRIMITIVES['plates']),len(PRIMITIVES['instruction_eol']),len(NEW_USER_LABELS),len(TARGET_MATERIALIZATIONS),len(SOURCE_LABEL_ADDRESSES),len(FROZEN_ODD_IDS))!=(109,29,1,112,4,108,0):raise RuntimeError('Exact Seg10 approved scopes')
    literal_roles=dict((x['address'],x['name_after']) for x in PRIMITIVES['primary_changes'] if x['role']=='source_USER_primary')
    target_roles=dict((x['address'],x['name_after']) for x in PRIMITIVES['primary_changes'] if x['role']=='target_USER_primary')
    literal_policies=dict((x['address'],x['slot_label']) for x in PRIMITIVES['words'] if x['slot_label_policy']==LITERAL_LABEL_POLICY)
    target_policies=dict((x['address'],x['name']) for x in PRIMITIVES['target_plans'] if x['native_action']=='CREATE_GLOBAL_USER_PRIMARY')
    shared=dict((a,literal_roles[a]) for a in set(literal_roles)&set(target_policies))
    metadata_assert('no shared roles',shared,{})
    metadata_assert('108 source roles/policies',literal_roles,literal_policies)
    metadata_assert('4 target roles/policies',target_roles,target_policies)
    join_roles=dict((x['address'],x['name_after']) for x in PRIMITIVES['primary_changes'] if x['role']=='R4_join_USER_primary')
    metadata_assert('no join roles',join_roles,dict((x['address'],x['name']) for x in PRIMITIVES['join_plans']))
    if shared or join_roles or len(set(literal_roles)|set(target_roles))!=112:raise RuntimeError('112 unique created USER labels')
    if SOURCE_LABEL_ADDRESSES!=set(int(a,16) for a in literal_roles) or TARGET_MATERIALIZATIONS!=set(int(a,16) for a in target_policies):raise RuntimeError('Exact created USER address sets')
    preserved=[x for x in PRIMITIVES['words'] if x['slot_label_policy']!=LITERAL_LABEL_POLICY]
    if len(preserved)!=1 or preserved[0]['address']!='080d513c' or preserved[0]['slot_label_policy']!='PRESERVE_EXISTING_ANALYSIS_SYMBOL_NAMESPACE_ID':raise RuntimeError('Exact protected ANALYSIS source')
    primary=preserved[0]['before']['primary_symbol']
    if primary['id']!=6931 or primary['namespace_id']!=6923 or primary['source']!='ANALYSIS' or primary['global'] is not False:raise RuntimeError('ANALYSIS namespace identity')
    if PRIMITIVES['R4'] or PRIMITIVES['section5_1'] or PRIMITIVES['signature_policy']!='DOC_ONLY; preserve all393 complete Function ABI/body/storage/callconv/overrides; no native signature setter.':raise RuntimeError('No native R4/body/ABI writes')
    r7=PRIMITIVES['R7']
    if type(r7) is not dict or r7['start']!='09e493e0' or r7['end_exclusive']!='09e49438' or r7['size']!=88 or len(r7['cells'])!=22 or r7['NULL_new_DWORD_address']!='09e49434' or r7['new_default_references']!=0:raise RuntimeError('Exact R7 pointer21 plus NULL table')
    if len(r7['all_byte_and_boundary_before'])!=89:raise RuntimeError('R7 all89 byte and boundary observations')
    for row in r7['all_byte_and_boundary_before']:metadata_assert('R7 complete byte BEFORE',BEFORE_STATES[int(row['address'],16)],row['before'])
    for row in r7['cells']:metadata_assert('R7 complete cell BEFORE',BEFORE_STATES[int(row['address'],16)],row['before'])
    if len(PRIMITIVES['external_word_linkages'])!=1 or PRIMITIVES['external_word_linkages'][0]['address']!='080d7054':raise RuntimeError('Exact external source7054')
    for row in PRIMITIVES['external_word_linkages']:
        metadata_assert('external complete BEFORE',BEFORE_STATES[int(row['address'],16)],row['before'])
        if row['primary_policy']!='PRESERVE_EXISTING_DEFAULT_NAME_ID_AND_ALL_SYMBOLS' or int(row['address'],16) in SOURCE_LABEL_ADDRESSES or row['before']['data_at']['type']!='/undefined4' or row['before']['primary_symbol']['name']!='DAT_080d7054':raise RuntimeError('Preserved external DAT source')
    if set(x['address'] for x in PRIMITIVES['derived_symbol_name_updates'])!=set(('080d5a09','080d5cf1')):raise RuntimeError('Only two actual DEFAULT odd names')
    for row in PRIMITIVES['derived_symbol_name_updates']:metadata_assert('existing odd primary BEFORE',BEFORE_STATES[int(row['address'],16)]['primary_symbol'],row['before'])
    for address in (0x09e493ec,0x09e493f0):
        if BEFORE_STATES[address]['primary_symbol'] is not None or BEFORE_STATES[address]['symbols']:raise RuntimeError('No phantom PTR identity at EC/F0')
    metadata_assert('Main full scope',ROOT_FULL_PRESTATE['counts'],dict(words=1618,extra_units=40824,functions=393,slots=6857,targets=253))
    metadata_assert('Tiny full scope',LABEL_CLOSURE_BEFORE['counts'],dict(seeds=6857,slots=21318,incoming=18880,typed_pointer_edges=2142))
    if len(ROOT_FULL_PRESTATE['segment_equates'])!=131 or len(PROPERTIES_BEFORE['rows'])!=47825 or PROPERTIES_BEFORE['input_instruction_slots']!=3193:raise RuntimeError('Exact131 EQ views/complete Properties')
    for row in PRIMITIVES['words']:metadata_assert('word complete BEFORE',BEFORE_STATES[int(row['address'],16)],row['before'])
    for row in PRIMITIVES['target_plans']:metadata_assert('target complete BEFORE',BEFORE_STATES[int(row['address'],16)],row['before'])
    for row in PRIMITIVES['plates']:metadata_assert('plate complete BEFORE',BEFORE_FUNCTIONS[int(row['entry'],16)],row['before_full_function'])
    for row in PRIMITIVES['instruction_eol']:
        state=BEFORE_STATES[int(row['address'],16)]
        if state['eol']!=row['before'] or state['instruction'] is None or state['function_containing']!=row['source_owner_name']:raise RuntimeError('Exact instruction EOL before/owner')
    texts=[x['eol_after'] for x in PRIMITIVES['words']+PRIMITIVES['external_word_linkages']]+[x['after'] for x in PRIMITIVES['instruction_eol']]+[x['plate_after'] for x in PRIMITIVES['plates']]
    if len(texts)!=140 or any(not isinstance(x,basestring) or len(x)>500 or any(ord(c)>127 for c in x) for x in texts):raise RuntimeError('Exact140 ASCII comments at most500')
    snapshot=read_json(SNAPSHOT_NAME);baseline=artifact('root-source-baseline-f17seg10.json')
    additions=set(['tools/ghidra-labeling/RefineF17Seg10.py']+['doc/dev/refine/F17-Seg-10.'+s for s in ('proposal.md','review.md','slots.md','plates.md')])
    if not strict_integer(snapshot['file_count'],294) or set(snapshot['files'])!=set(baseline['files'])|additions:raise RuntimeError('source294 exact membership')
    for relative,row in snapshot['files'].items():
        if not strict_sized_hash_row(row):raise RuntimeError('Strict sized snapshot row')
        if relative in baseline['files']:metadata_assert('source289 baseline row',row,baseline['files'][relative])
        for base,digest in [(ROOT,row['sha256']),(os.path.join(ROOT,snapshot['snapshot_directory']),row['snapshot_sha256'])]:
            path=os.path.join(base,relative)
            if os.path.getsize(path)!=row['size'] or file_hash(path)!=digest:raise RuntimeError('source294 live/copy drift '+relative)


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
        at=toAddr(int(row['address'],16))
        if listing.getInstructionAt(at) is None:raise RuntimeError('Instruction EOL requires actual InstructionAt')
        if listing.getComment(CodeUnit.EOL_COMMENT,at)!=row['before']:raise RuntimeError('Instruction EOL exact before')
        listing.setComment(at,CodeUnit.EOL_COMMENT,row['after']);COUNTS['INSTRUCTION_EOL']+=1


# Candidate fragment only; Root owns every actual Program invocation.
def apply_all_user_labels():
    for row in PRIMITIVES['primary_changes']:
        role=row['role']
        if role=='Function_rename':continue
        ensure_user_label(int(row['address'],16),row['name_after'])
        if role=='source_USER_primary':COUNTS['SOURCE_LABEL']+=1
        elif role=='target_USER_primary':COUNTS['TARGET_LABEL']+=1
        else:raise RuntimeError('Unapproved USER role')
    for row in PRIMITIVES['target_plans']:
        action=row['native_action'];value=int(row['address'],16)
        if action=='CREATE_GLOBAL_USER_PRIMARY':
            if value in SOURCE_LABEL_ADDRESSES:raise RuntimeError('No shared source/target roles')
        elif action in ('PRESERVE_EXISTING_USER_PRIMARY','PRESERVE_EXISTING_ANALYSIS_PRIMARY_NAMESPACE_ID'):
            metadata_assert('preserved whole target primary',symbol_row(symbols.getPrimarySymbol(toAddr(value))),row['before']['primary_symbol'])
            metadata_assert('preserved target complete symbol list',[symbol_row(s) for s in symbols.getSymbols(toAddr(value))],row['before']['symbols'])
            COUNTS['TARGET_USER_PRESERVE' if action=='PRESERVE_EXISTING_USER_PRIMARY' else 'TARGET_ANALYSIS_PRESERVE']+=1
        else:raise RuntimeError('Unapproved target action')
    identities={}
    for address,name in NEW_USER_LABELS.items():
        value=int(address,16);symbol=symbol_row(symbols.getPrimarySymbol(toAddr(value)))
        if symbol['name']!=name or symbol['source']!='USER_DEFINED' or symbol['namespace_id']!=0 or symbol['global'] is not True:raise RuntimeError('USER phase identity')
        identities[value]=symbol
    if len(identities)!=112 or len(set(s['id'] for s in identities.values()))!=112:raise RuntimeError('112 distinct USER identities')
    return identities

def verify_created_user_labels(identities):
    if len(identities)!=112:raise RuntimeError('112 retained USER labels')
    for value,symbol in identities.items():
        metadata_assert('retained whole USER primary',symbol_row(symbols.getPrimarySymbol(toAddr(value))),symbol)
        metadata_assert('retained singleton USER',[symbol_row(x) for x in symbols.getSymbols(toAddr(value))],[symbol])
    for row in PRIMITIVES['target_plans']:
        if row['native_action']=='PRESERVE_EXISTING_ANALYSIS_PRIMARY_NAMESPACE_ID':
            value=int(row['address'],16)
            metadata_assert('retained complete ANALYSIS namespace',[symbol_row(x) for x in symbols.getSymbols(toAddr(value))],row['before']['symbols'])

def apply_function_names():
    for row in PRIMITIVES['FUNC_RENAME']:
        value=int(row['address'],16);fn=functions.getFunctionAt(toAddr(value))
        if fn is None or unicode(fn.getName())!=row['name_before'] or long(fn.getSymbol().getID())!=BEFORE_FUNCTIONS[value]['symbol']['id']:raise RuntimeError('Function rename precondition')
        fn.setName(row['name_after'],SourceType.USER_DEFINED);COUNTS['FUNCTION_RENAME']+=1
    for row in PRIMITIVES['derived_symbol_name_updates']:
        want=dict(row['before']);want.update(name=row['name_after'],qualified_name=row['qualified_name_after'])
        metadata_assert('automatic existing DEFAULT odd symbol',symbol_row(symbols.getPrimarySymbol(toAddr(int(row['address'],16)))),want)
        COUNTS['DERIVED_NAME_CHECK']+=1

def apply_r7_data():
    r7=PRIMITIVES['R7']
    for index,row in enumerate(r7['cells']):
        value=int(row['address'],16);at=toAddr(value)
        if (memory.getInt(at)&0xffffffff)!=row['value']:raise RuntimeError('R7 original bytes')
        if index<21:
            metadata_assert('R7 existing pointer dtype',data_row(listing.getDefinedDataAt(at)),row['before']['data_at'])
            metadata_assert('R7 existing pointer ref cores',sorted_rows(exact_ref_cores(value)),sorted_rows([ref_core(x) for x in row['before']['references_from']]))
            COUNTS['R7_POINTER_PRESERVE']+=1
        else:
            if row['address']!='09e49434' or row['value']!=0 or row['dtype_policy']!='CREATE_DWORD_WHEN_ALL_FOUR_BYTES_UNDEFINED_AND_NO_SYMBOL':raise RuntimeError('Exact R7 NULL scalar scope')
            for delta in range(4):
                here=at.add(delta)
                if listing.getDefinedDataContaining(here) is not None or listing.getInstructionContaining(here) is not None or functions.getFunctionContaining(here) is not None or tmode_at(here)!=0 or (memory.getByte(here)&255)!=0:raise RuntimeError('R7 NULL four undefined bytes')
            if list(symbols.getSymbols(at)) or exact_ref_cores(value):raise RuntimeError('R7 NULL original empty symbols/refs')
            data=listing.createData(at,DWordDataType.dataType,4)
            if data is None or data.getLength()!=4 or unicode(data.getDataType().getPathName())!='/dword':raise RuntimeError('R7 NULL DWORD')
            if list(symbols.getSymbols(at)) or exact_ref_cores(value):raise RuntimeError('R7 NULL no labels or refs')
            COUNTS['R7_DWORD']+=1

def apply_slots():
    for row in PRIMITIVES['words']:
        value=int(row['address'],16);at=toAddr(value)
        if (memory.getInt(at)&0xffffffff)!=row['value']:raise RuntimeError('ROM word mismatch')
        metadata_assert('exact existing word dtype',data_row(listing.getDefinedDataAt(at)),row['before']['data_at'])
        action=row['kind']
        if action=='EQ':
            if not ensure_equate(row['constant'],long(row['value'])&0xffffffff,value,0):raise RuntimeError('New equate binding existed')
            COUNTS['EQ_ADD']+=1
        elif action=='REF_ADD':
            ref=dict({'from':row['address'],'to':row['target']},operand=0,type='DATA',source='USER_DEFINED',primary=True)
            if not add_data_ref(value,ref):raise RuntimeError('New DATA reference existed')
            COUNTS['REF_ADD']+=1;COUNTS['DATA_REF_ADD']+=1
        elif action=='REF_PRESERVE':
            metadata_assert('preserved complete ref cores',sorted_rows(exact_ref_cores(value)),sorted_rows([ref_core(x) for x in row['before']['references_from']]))
            COUNTS['REF_PRESERVE']+=1
        else:raise RuntimeError('Unknown word action')
        policy=row['slot_label_policy']
        if policy==LITERAL_LABEL_POLICY:
            if value not in SOURCE_LABEL_ADDRESSES:raise RuntimeError('Exact created source role')
            symbol=symbols.getPrimarySymbol(at)
            if symbol is None or unicode(symbol.getName(True))!=row['slot_label'] or symbol.getSource()!=SourceType.USER_DEFINED:raise RuntimeError('Already-created source USER')
        elif policy=='PRESERVE_EXISTING_ANALYSIS_SYMBOL_NAMESPACE_ID':
            if row['address']!='080d513c' or value in SOURCE_LABEL_ADDRESSES:raise RuntimeError('Exact ANALYSIS source scope')
            metadata_assert('source ANALYSIS complete namespace/ID',[symbol_row(x) for x in symbols.getSymbols(at)],row['before']['symbols'])
            COUNTS['SOURCE_ANALYSIS_PRESERVE']+=1
        else:raise RuntimeError('Unapproved source symbol policy')
        listing.setComment(at,CodeUnit.EOL_COMMENT,row['eol_after']);COUNTS['SOURCE_EOL']+=1

def apply_external_data_linkages():
    for row in PRIMITIVES['external_word_linkages']:
        value=int(row['address'],16);at=toAddr(value)
        if row['address']!='080d7054' or value in SOURCE_LABEL_ADDRESSES or (memory.getInt(at)&0xffffffff)!=row['value']:raise RuntimeError('Exact external R7 source')
        metadata_assert('external original symbols',[symbol_row(x) for x in symbols.getSymbols(at)],row['before']['symbols'])
        metadata_assert('external existing dtype',data_row(listing.getDefinedDataAt(at)),row['before']['data_at'])
        ref=dict({'from':row['address'],'to':row['target']},operand=0,type='DATA',source='USER_DEFINED',primary=True)
        if not add_data_ref(value,ref):raise RuntimeError('New external DATA existed')
        COUNTS['EXTERNAL_REF_ADD']+=1;COUNTS['DATA_REF_ADD']+=1
        listing.setComment(at,CodeUnit.EOL_COMMENT,row['eol_after']);COUNTS['EXTERNAL_EOL']+=1
        metadata_assert('external DEFAULT DAT all symbols retained',[symbol_row(x) for x in symbols.getSymbols(at)],row['before']['symbols'])

def apply_all():
    identities=apply_all_user_labels()
    apply_function_names()
    apply_r7_data()
    apply_slots()
    apply_external_data_linkages()
    apply_plates()
    verify_created_user_labels(identities)

def runtime_capture():return capture()


def expected_before_bundle():
    return dict(status='F17_SEG10_READONLY_NATIVE_BUNDLE_DRAFT',program_name=ROOT_FULL_PRESTATE['program_name'],function_count=ROOT_FULL_PRESTATE['function_count'],native=ROOT_FULL_PRESTATE,instruction_properties=PROPERTIES_BEFORE,label_closure=LABEL_CLOSURE_BEFORE)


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
    if len(bindings)!=112 or len(set(bindings.values()))!=112:raise RuntimeError('Distinct112 new USER identities')
    result=expected_before_bundle();result.update(native=NATIVE_AFTER,instruction_properties=PROPERTY_AFTER,label_closure=LABEL_CLOSURE_AFTER)
    return bind_dynamic(result,bindings)


def verify_post(pre):
    current=runtime_capture()
    observation_name='f17-seg10-'+MODE+'-complete-post-'+EVIDENCE_VERSION+'.json'
    # Retain complete actual observation even if a later model/count check
    # rejects it. O_EXCL never replaces a previous observation.
    atomic_write_claim(observation_name,current)
    metadata_assert('complete POST',current,expected_post_bundle(current))
    if MODE in ('apply','fullrollback'):metadata_assert('exact action counts',COUNTS,EXPECTED_COUNTS)
    return current


def verify_plan(plan,prestate_hash):
    if plan.get('status')!='F17_SEG10_PLAN_FROZEN':raise RuntimeError('Frozen runtime plan required')
    required=dict(static_generation=1,runtime_evidence_version=EVIDENCE_VERSION,script_sha256=file_hash(getSourceFile().getAbsolutePath()),prestate_sha256=prestate_hash,source_snapshot_manifest=SNAPSHOT_NAME,source_snapshot_sha256=file_hash(os.path.join(RUN,SNAPSHOT_NAME)),fresh_proof_sha256=file_hash(os.path.join(RUN,FRESH_PROOF_NAME)),counts=EXPECTED_COUNTS,analysis_freeze_sha256=ANALYSIS_FREEZE_SHA256,analysis_review_sha256=ANALYSIS_REVIEW_SHA256)
    metadata_assert('exact runtime plan',plan,dict(required,status='F17_SEG10_PLAN_FROZEN'))
    proof=read_json(FRESH_PROOF_NAME)
    if proof.get('status')!='PASS' or proof.get('fresh_sha256')!=prestate_hash or proof.get('script_sha256')!=required['script_sha256']:raise RuntimeError('Fresh proof binding')

def receipt_bindings(save_authorization=None):
    result = {
        'script_sha256': file_hash(getSourceFile().getAbsolutePath()),
        'plan_sha256': file_hash(os.path.join(RUN, PLAN_NAME)),
        'fresh_sha256': file_hash(os.path.join(RUN, PRESTATE_NAME)),
        'fresh_proof_sha256': file_hash(os.path.join(RUN, FRESH_PROOF_NAME)),
        'source_snapshot_sha256': file_hash(os.path.join(RUN, SNAPSHOT_NAME)),
        'freeze_sha256': INPUT_HASHES['output/refine-run-20261120-f17/f17-seg10-semantic-firststage-final-v1.json'],
        'review_sha256': INPUT_HASHES['doc/dev/refine/F17-Seg-10.review.md'],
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
    print('STATUS: OK PRESTATE native393 states6857 props47825 Tiny21318')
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
    write_json('f17-seg10-dry-%s.json' % EVIDENCE_VERSION, payload)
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
        tx = currentProgram.startTransaction('F17-Seg-10 approved materialization')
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
        write_json('f17-seg10-%s-%s.json' % (MODE, EVIDENCE_VERSION), payload)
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
        write_json('f17-seg10-%s-failure-%s.json' % (MODE, EVIDENCE_VERSION),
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
    write_json('f17-seg10-persisted-check-%s.json' % EVIDENCE_VERSION, payload)
    print('STATUS: OK CHECK FAIL=0')




