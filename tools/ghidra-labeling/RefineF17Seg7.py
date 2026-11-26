# -*- coding: ascii -*-
#@runtime Jython
#@category Ygo-ex2006.Refine
# F17-Seg7 approved labels/equates/comments/renames and exact R4 code/DWORD/body union; preserve ABI/overrides. Root controls every native invocation.
import csv,json,os,traceback,hashlib,re
from collections import Counter
from ghidra.program.model.listing import CodeUnit
from ghidra.program.model.symbol import RefType,SourceType
from ghidra.app.cmd.disassemble import DisassembleCommand
from ghidra.program.model.address import AddressSet
from ghidra.program.model.data import DWordDataType
from java.math import BigInteger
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
PLAN_NAME='f17-seg7-plan-v1.json'
PRESTATE_NAME='f17-seg7-fresh-full-prestate-v1.json'
SNAPSHOT_NAME='f17-seg7-source-snapshot-preapply-v1.json'
FRESH_PROOF_NAME='f17-seg7-fresh-canonical-proof-v1.json'
AUTH_CONTRACT_NAME='f17-seg7-once-save-contract-v1.json'
GRANT_NAME='root-f17-seg7-implementation-gate-v1.json'
ROOT_ATTEMPT_NAME='f17-seg7-apply-once-v1.json'
SCRIPT_CLAIM_NAME='f17-seg7-script-apply-claim-v1.json'
APPLY_RECEIPT_NAME='f17-seg7-apply-v1.json'
PHASE1A_MANIFEST_NAME='f17-seg7-phase1a-manifest-v1.json'
PHASE1_MANIFEST_NAME='f17-seg7-phase1-manifest-v1.json'
PHASE1_AUDIT_NAME='f17-seg7-phase1-static-review-v1.json'
FAILS=[]
is_lower_hex64=lambda value:isinstance(value,basestring) and len(value)==64 and re.match(r'^[0-9a-f]{64}$',value) is not None


INPUT_HASHES = {'doc/dev/refine/F17-Seg-7.plates.md': '4a7cde6d73f291a864ce64d89724d7f0b3e5402227838a4a1613553942c3acaa', 'doc/dev/refine/F17-Seg-7.proposal.md': '724c9db61cf134fc4f8ed9ccf121418dd342e982ddd3a3e8f24f5d9c7adf41a8', 'doc/dev/refine/F17-Seg-7.review.md': '918d96968d6fe6d2e06ab1c8ad7c308602fc3efe3935d83e9ab7c17523903254', 'doc/dev/refine/F17-Seg-7.slots.md': '80be37dc9d8bcd3a1249cf6948a09f878c58a19d64e0e89a64bb75da992af75b', 'output/refine-run-20261120-f17/empty-input-v1.json': '37517e5f3dc66819f61f5a7bb8ace1921282415f10551d2defa5c3eb0985b570', 'output/refine-run-20261120-f17/f17-seg6-source-landing-pins-v3.json': '1936af8ac7a646a281eae833dce32616597ff15952f8455ec74c60a19a696694', 'output/refine-run-20261120-f17/f17-seg7-R4-native-bound-body-plan-partial-v1.json': 'ee2665d7e3f7e0d2c159aa8fac05c159949eb991f54e559ef2ad42d879167f8e', 'output/refine-run-20261120-f17/f17-seg7-R4-reachable-static-partial-v2.json': '58a59d48eceb8bd7a6378f220c24bb56d4c67ef7a695d5fae1c5d9f5766fe35a', 'output/refine-run-20261120-f17/f17-seg7-R4-source-layout-partial-v2.json': '0e0bb643dfd0f711a1a7ca70c78d56db30556f6276217166ed0d2c5f286309dc', 'output/refine-run-20261120-f17/f17-seg7-R5-scope-supplement-final-v1.json': 'ae58c17025b8a9019b304e38b6b2164b7dd4aa12c4e869d29b5308c7714ec319', 'output/refine-run-20261120-f17/f17-seg7-collector-static-partial-final-v1.json': '16f4f5f43ceac1763bb01a34aac06a8a3ca8e11134211719b1366f067554ad93', 'output/refine-run-20261120-f17/f17-seg7-detached-ASM-roundtrip-static-v1.json': '586df792c2b52b23ee157a3649a1fb98fbecb7ec72fd4048b5f72e3a50ca7d11', 'output/refine-run-20261120-f17/f17-seg7-existing-constant-evaluation-partial-v1.json': 'd86c48424a98064f283e267e51a87956ef34766d8e21b9c5d088315c01906ee1', 'output/refine-run-20261120-f17/f17-seg7-expected-closure-model-v1.json': '388b921e71c14859a78cdc788b380e49ea03800f5bbdb73e0110296137400349', 'output/refine-run-20261120-f17/f17-seg7-expected-native-model-v1.json': '88185a0725df5df607b83f6d0857cb9780dafd72e7874eb880489171734673aa', 'output/refine-run-20261120-f17/f17-seg7-expected-properties-model-v1.json': '9dba40d989d84ae6fecba16397c50d4466e508cb13715894a0d6041412755664', 'output/refine-run-20261120-f17/f17-seg7-full-scope-partial-manifest-v1.json': 'db8e5af95af9170ce54dd238085c03fe6995c883ec0369614db71e5b5b3bd1c0', 'output/refine-run-20261120-f17/f17-seg7-future-property-heads-input-v1.json': '2cde879da010fea06d5bc546c8ffc81ebe234c0bc27875984344c8d9a47571d4', 'output/refine-run-20261120-f17/f17-seg7-gas-projections-v1.json': '76cc7dbe090325474cf6aeb37897692117d12592ff470661f95a2f87ddcd5132', 'output/refine-run-20261120-f17/f17-seg7-mode-b-inputs-v1.json': '6ce1736ed492392c4fb80bf852de127bbbe044241e094d806868d09ac7ec2b1a', 'output/refine-run-20261120-f17/f17-seg7-model-inputs-v1.json': '4519ea00947592dff631d59e2f02825156104eb219d54a73b1bfc6aa263d850f', 'output/refine-run-20261120-f17/f17-seg7-model-partial-final-v1.json': '4a30138123dd0ff3b7d7a5c8b067d893a8b6096a432fd2ffa79c8db65e3a616b', 'output/refine-run-20261120-f17/f17-seg7-model-static-checks-v1.json': 'db51a6f0fe5fae8b5712e16d8088e31d36991144517e95ce3f6ecceb684ae09c', 'output/refine-run-20261120-f17/f17-seg7-once-save-contract-v1.json': '037bebae7b2104a4ea1165f17dec79a12718b41e29de146103d57aaa88b6b207', 'output/refine-run-20261120-f17/f17-seg7-post-model-v1.py': '4bf5339be1c0c61ff6d779ae8bc1a2a7fe8f6be20138ff2596e9451e9fa9b1d1', 'output/refine-run-20261120-f17/f17-seg7-r8-evidence-final-v1.json': 'd8891727c1d8d2862e4240c6a01f599e07f51380a1bc4db989e92ac00709aedf', 'output/refine-run-20261120-f17/f17-seg7-r8-frame-maps-partial-v1.png': '698a3090992292ac3070b0a5d7669d95ccb5db7ad712790073f07b2024e843ca', 'output/refine-run-20261120-f17/f17-seg7-raw-all-halfword-refscan-partial-v1.json': '9b501d98601abd46922a2009e61f5ce2d1d8411151ecd8f9e6d6c1f553329327', 'output/refine-run-20261120-f17/f17-seg7-registry-plan-v1.json': 'aeaedff009c4137a8165646a98cea9715f028ef062231806e8a9dcd575d1d8f1', 'output/refine-run-20261120-f17/f17-seg7-reviewer-p0-independent-partial-v1.json': 'bc1a0ea13d752a683d4eeffbf7142c7f19cdc1fb79294234e63f57cbb3480f91', 'output/refine-run-20261120-f17/f17-seg7-semantic-firststage-final-v1.json': '464585cecebc0945ffe64c6c202f3eb5eced3bde1672361e209e47a99a943cee', 'output/refine-run-20261120-f17/f17-seg7-semantic-primitives-v1.json': '6ccbde21039c9af4a7fee07c4dd846d1049b34ea1385338efba82d4a60e6b45d', 'output/refine-run-20261120-f17/f17-seg7-semantic-review-final-v1.json': '7e4bd8e4ad99950400df2ae7498b75210688ac8b2c6659ad54a87d661faac581', 'output/refine-run-20261120-f17/f17-seg7-source-before-newlines-and-inventories-v1.json': 'da139b2e864fc4ffd232dad837ff4450dba7ee789f339eb606a3771a73985516', 'output/refine-run-20261120-f17/f17-seg7-source-definition-labels-partial-v1.json': '4c5103fc40335301c492453cac294285ba217dda172c919af3b0867b8717963f', 'output/refine-run-20261120-f17/f17-seg7-source-plan-core-partial-v1.json': '0d39013c9251519ef9125d373106286cc17bee7d7ddb3a67d73323dd365801b7', 'output/refine-run-20261120-f17/f17-seg7-source-plan-input-archive-v1/dto-adapter-source.immutable.txt': '5472177d1856c01db0f2b1fd6cce08bd9e0fb69d289bdb725ad053b3b42da768', 'output/refine-run-20261120-f17/f17-seg7-source-plan-input-archive-v1/inherited-pins332.immutable.json': 'ddeb528c8da6c4119447153be4b078ac5f565f98e427ee8d653faa22a9840395', 'output/refine-run-20261120-f17/f17-seg7-source-plan-input-archive-v1/manifest.json': 'd960b3e29a21fa3c5850c86a0d85836d4ffff00e23e83e3578656fef4eaabb55', 'output/refine-run-20261120-f17/f17-seg7-source-plan-layout-partial-v1.json': 'fa87cdb2866167d499ff6fe9b2e5567a78be144e4ede393ab8fd550acdae01c2', 'output/refine-run-20261120-f17/f17-seg7-source-plan-partial-final-v2.json': 'a9f1745bd255d322b718c06ae3d97f95c8d23100f88197753976aaf41feb5a60', 'output/refine-run-20261120-f17/f17-seg7-source-plan-selfcheck-v2.json': '311133a6864bfbe8d5c3fdf85f5e908f6fd37fa9dabba69f4c71f122e2a13f6e', 'output/refine-run-20261120-f17/f17-seg7-source-plan-subset-review-v1.json': 'fe64caee7ef1397630965eeab52f60eb5d66a157c8f21e0a0148f1176dc6711a', 'output/refine-run-20261120-f17/f17-seg7-source-scope-plan-v2.json': '5dc53dc39543048b7b50ffef20d01b337ec8e6515c7671414691e6c9d3bda6e7', 'output/refine-run-20261120-f17/f17-seg7-structured-data-label-evidence-final-v1.json': '85bd47c09aa9b376ae03d19387e4dc94f55d916eed3514b0a425146de767752a', 'output/refine-run-20261120-f17/root-f17-seg7-preexisting-newlines-and-inventories-v1.json': 'fac61d3aed5d53995ea0c476ed10d8a0e81742850f99898dc76d09afb68a9a4b', 'output/refine-run-20261120-f17/root-preflight.json': '8006a3a55e75411d5d32c497368efab5bc2f9c5c712825e69dcdb3bcd056ecf2', 'output/refine-run-20261120-f17/root-seg7-baseline-final-v1.json': 'bae38c476d302b12b6be11aba35eb64dc4430d6a37baa25cd887f63152c3a7ed', 'output/refine-run-20261120-f17/root-seg7-custody-final-v1.json': 'b31c03717736b10bcfbe218b1b78d65c16f8fbb66f6c378550f98c0a22584c1d', 'output/refine-run-20261120-f17/root-seg7-custody-final-v2.json': '7273649d77c5d542e415962227f997602bb75a87ff12937c14d397c219d2b69c', 'output/refine-run-20261120-f17/root-seg7-db-backup-v1.json': 'd10febe211923a1a0eec0b9d26d121960f0c48ab789642591f37dadc755187f2', 'output/refine-run-20261120-f17/root-seg7-extra-source-owners-final-v1.json': '640d23a9f3f2a02cd08abfbfade5885afaa2762b638199d53c6f2e52829a9069', 'output/refine-run-20261120-f17/root-seg7-full-before-final-v1.json': '1f99e72a9a6d32575ed86cdb942f6ef42e2dfd9fb9a3dedf558e03599384fcf4', 'output/refine-run-20261120-f17/root-seg7-full-before-query-plan-v1.json': 'c5208a7a4f6aa63721e4c46cc743cbb0895ae8ad0c4a5cd4bfba84ebf880c55b', 'output/refine-run-20261120-f17/root-seg7-full-before-query-plan-v1.json.db-gate.json': 'ff009e6f6fa846aae5d3703f159e3ed4fee8679928a4db99c4cf33f516f654d1', 'output/refine-run-20261120-f17/root-seg7-full-before-query-preparation-v1.json': '63e71ce7a895a2069941e392471d83e9ff95ac0a3b60fabe024e9aab0a9715a2', 'output/refine-run-20261120-f17/root-seg7-full-closure-before-v1.json': 'a06f2489d74692524fb9ed14faac5d41457de0e216f19e3c9c2a9598b62ee6c1', 'output/refine-run-20261120-f17/root-seg7-full-native-before-v1.json': '86eac036015b9c4f481b6a35e8d31abb3f2088516297b892555ec02b798c41d4', 'output/refine-run-20261120-f17/root-seg7-full-properties-before-v1.json': '606c5086d352539351410abaad7bbaddc398e74f778cba4d47ae5c357b2bcaab', 'output/refine-run-20261120-f17/root-seg7-global-dynamic-ids-v1.json': 'e3adc00a48d57da404bfceac44fdcde88040da3da04333dadee95631731bad49', 'output/refine-run-20261120-f17/root-seg7-global-ids-final-v1.json': '3321cc1b13073fef112cd997a157d15cbfeaddc1e97b59813297eee848a1cce0', 'output/refine-run-20261120-f17/root-seg7-global-static-ids-v1.json': '7d9c7192891a076aadee5ef03e9adbeb0b4ee7b88a514a2e9fb6591aff651289', 'output/refine-run-20261120-f17/root-seg7-initial-native-final-v1.json': 'b8ca7d2b8facb21147e99414d18c4427fdc187063f23b67f239e48335773898e', 'output/refine-run-20261120-f17/root-seg7-model-independent-review-v1.json': '90ee9b1bd334deef249c63e3b6037195da15096b6709099346b190105112aea3', 'output/refine-run-20261120-f17/root-seg7-pseudo-decode-v1.json': 'e3deed6aa058c4cceeb7746301f70b4d9004dd57543a02ac920f3b332402db09', 'output/refine-run-20261120-f17/root-seg7-pseudo-decode-v1.json.db-gate.json': '28a5a50f576c198777f8ab64a95e0999263b9880650fe0d857bd373247b90fb5', 'output/refine-run-20261120-f17/root-seg7-pseudo-final-v1.json': 'd85cb51e60925055ad5b2f72a58577b4249b8494304d97bc1dc21ca2a32efee3', 'output/refine-run-20261120-f17/root-seg7-pseudo-query-preparation-final-v1.json': '94f0a91b34b04c4a6a24915ced994fbf865c197846f7d45209cb941a5845beec', 'output/refine-run-20261120-f17/root-seg7-readonly-pseudo-query-plan-v1.json': 'b074788f743e576766cde272e5ebba47a9aa7c08ca1421ec6af9c8ed5c7c01ca', 'output/refine-run-20261120-f17/root-seg7-readonly-pseudo-query-plan-v1.json.db-gate.json': '28a5a50f576c198777f8ab64a95e0999263b9880650fe0d857bd373247b90fb5', 'output/refine-run-20261120-f17/root-seg7-scope-closure-seeds-input-v1.json': '372caa659f2a1a92865f36a07c44cbda16de44f437d9950c9c379a49cc6b6a36', 'output/refine-run-20261120-f17/root-seg7-scope-equates-input-v1.json': '39d61b97a4f6983e02503551722be3af5dda0262f3e2de04f0adf3f00cd214e3', 'output/refine-run-20261120-f17/root-seg7-scope-functions-input-v1.json': 'c5ebef4519c252bd78e1b06fda3f578a63c1ddef1fe3a7ce5e1f9c31e26294a4', 'output/refine-run-20261120-f17/root-seg7-scope-nullable-property-heads-input-v1.json': 'd61c99b0fb9a6d9628e2fe59c16da644dbfe1b9a3319fa857a392d6903af5408', 'output/refine-run-20261120-f17/root-seg7-scope-property-slots-input-v1.json': 'a4d85cd568594e30a40de988ca056c00a25977a5231c9a3bc4224189fc7e2d97', 'output/refine-run-20261120-f17/root-seg7-scope-slots-input-v1.json': '372caa659f2a1a92865f36a07c44cbda16de44f437d9950c9c379a49cc6b6a36', 'output/refine-run-20261120-f17/root-seg7-scope-words-input-v1.json': '34b760895332dcb0f7c6fe79b40a75873831aafbdd4f1191db7915afbc17715d', 'output/refine-run-20261120-f17/root-source-baseline-f17seg7.json': '22946510ca3dd91d4e428f7c0f641dd65a860e8f23dc6ed9365718c137282f5a', 'output/refine-run-20261120-f17/root_f17_seg7_custody_v1.py': '0585874e52d36a20af0eb71157ee460949439c11d20247f97020e6ae660b9cf1', 'output/refine-run-20261120-f17/root_f17_seg7_custody_v2.py': '84f088c46ced231f309d2ea3e0a8bb943864440634df89176093c38e57ce29e4', 'output/refine-run-20261120-f17/root_f17_seg7_native_collector_v1.py': 'b470a4aca19e1ddf0d1c286a5d14821e7f240698ab3a458774ace937874da864', 'output/refine-run-20261120-f17/root_f17_seg7_r4_writer_fragment_v1.py': 'e7b5af49fa6f5b0b91ce82f95508bebae1937d38fcd126d53fdf865dca937bef', 'output/refine-run-20261120-f17/root_verify_seg7_full_before_v3.py': '4decb8e73267c6d2c64f9e02f5b314b186ebd3df82b61b35b7b5530f65ccef9b', 'output/refine-run-20261120-f17/root_verify_seg7_pseudo_v2.py': '24a92f0c8c727bed37c3b1a6b36a57e6868c6ff861f89eda51bbf446f40f596d', 'output/refine-run-20261120-f17/seg7-source274/asm/17_duelfield_pack_frame.s': 'fcf40016acb33640004e51dbeb153d12ff6104561fbc4a73b3c3704fcdd9cc58', 'output/refine-run-20261120-f17/seg7-source274/doc/dev/naming-proposals.csv': 'e1f8fc0cf76d8fca19c0da072684489477d980a007c29f37812a17ba07846e0c', 'roms/2343.gba': 'f405c620da05a817a5d63f45a4707b914260fb5802fe519b1e31bf050ba8f524'}
EXPECTED_COUNTS = {'EQ_ADD': 127, 'REF_ADD': 82, 'REF_PRESERVE': 26, 'SOURCE_LABEL': 235, 'SOURCE_EOL': 235, 'TARGET_LABEL': 28, 'TARGET_SHARED_SOURCE': 3, 'TARGET_USER_PRESERVE': 15, 'DATA_REF_ADD': 82, 'FUNCTION_RENAME': 6, 'PLATE': 10, 'INSTRUCTION_EOL': 0, 'R4_JOIN_LABEL': 47, 'R4_CLEAR_SPAN': 26, 'R4_TMODE_BYTES': 2174, 'R4_CODE': 1057, 'R4_DEFAULT_REF': 229, 'R4_BODY': 3, 'R4_DWORD': 115}
COLLECTOR_INPUT_NAMES = ['root-seg7-scope-functions-input-v1.json', 'root-seg7-scope-words-input-v1.json', 'root-seg7-scope-slots-input-v1.json', 'root-seg7-scope-equates-input-v1.json', 'root-seg7-scope-property-slots-input-v1.json', 'root-seg7-scope-nullable-property-heads-input-v1.json', 'root-seg7-scope-closure-seeds-input-v1.json']
AUTH_CONTRACT_SHA256 = '037bebae7b2104a4ea1165f17dec79a12718b41e29de146103d57aaa88b6b207'
ANALYSIS_FREEZE_SHA256 = '464585cecebc0945ffe64c6c202f3eb5eced3bde1672361e209e47a99a943cee'
ANALYSIS_REVIEW_SHA256 = '918d96968d6fe6d2e06ab1c8ad7c308602fc3efe3935d83e9ab7c17523903254'
LITERAL_LABEL_POLICY = 'CREATE_GLOBAL_USER_PRIMARY; NO_EXPLICIT_SYMBOL_DELETE; PRESERVE_ALL_STATIC_SYMBOL_METADATA'

# -*- coding: ascii -*-
# F17-Seg7 callable getter-only scope. No entry point, transaction or writer.
import hashlib
import re
try:
    long, unicode, basestring
except NameError:
    long, unicode, basestring = int, str, str


def configure_scope(function_requests, word_requests, slot_requests,
                    segment_equates, property_requests, nullable_property_heads,
                    closure_seeds, static_id_authority, all_id_authority, future_property_heads):
    # Pure input binding. No Program getter, mutation or file access occurs here.
    global MODULE_START, MODULE_END, WORD_REQUESTS, SLOT_REQUESTS
    global OBSERVER_FUNCTIONS, PROPERTY_REQUEST_ADDRESSES, NULLABLE_PROPERTY_HEADS
    global CLOSURE_SEEDS, EXTERNAL_ALIAS_NAMES, PENALTY_EQUATE_NAMES
    global SEGMENT_EQUATE_NAMES, ALL_BEFORE_IDS, FUTURE_PROPERTY_HEADS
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
    rows(function_requests, 264, 'Function requests')
    rows(word_requests, 1522, 'word requests')
    slots = rows(slot_requests, 5650, 'slot requests')
    properties = rows(property_requests, 2239, 'property requests')
    nullable = rows(nullable_property_heads, 1391, 'nullable property heads')
    future = rows(future_property_heads, 1057, 'future property heads')
    if not future <= nullable <= properties:
        raise RuntimeError('Future1057 subset nullable1391 subset property2239')
    rows(closure_seeds, 5650, 'Tiny seeds')
    if type(segment_equates) is not list or segment_equates != ['AOB_CARD_TILE_VRAM', 'CARD_DESCRIPTION_WIN0H_BOUNDS', 'CARD_DESCRIPTION_WININ_FLAGS', 'CARD_DESC_RENDER_PARAM', 'CARD_FRAME_PAL_SRC_ICON_A', 'CARD_FRAME_TILE_SRC_SPELL_B', 'DEMO_CLEAR_BITS_16_9', 'DISPCNT_WIN0_CLEAR_MASK', 'DISPCNT_WIN0_WIN1_CLEAR_MASK', 'DISPLAY_CTX_SLOT_DATA_MASK', 'DUEL_CTX_LIST_ACTION_PHASE_OFF', 'DUEL_CTX_LIST_AUX_ICON_SELECTIONS_OFF', 'DUEL_CTX_LIST_AUX_RECORDS_PREBASE_OFF', 'DUEL_CTX_LIST_CONTROL_2F53_OFF', 'DUEL_CTX_LIST_CONTROL_2F54_OFF', 'DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK', 'DUEL_CTX_LIST_DESCRIPTION_PHASE_OFF', 'DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF', 'DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF', 'DUEL_CTX_LIST_STEP_OFF', 'DUEL_CTX_LIST_STYLE_SELECTOR_PACKED_OFF', 'DUEL_CTX_LIST_TARGET_CODE_CLEAR_MASK', 'DUEL_CTX_LIST_TARGET_CONTROL_OFF', 'DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF', 'DUEL_CTX_ZONE_STATE_OFF', 'DUEL_FIELD_DETAIL_CACHE_INVALID', 'DUEL_FIELD_MAIN_WIN_H_BOUNDS', 'DUEL_FIELD_PRNG_ANIM_FLAG_OFF', 'DUEL_FIELD_UI_EFFECT_FLAGS_OFF', 'EFFECT_OPTION_INDEX_U16_MASK', 'EWRAM_BASE', 'FIELD_BACKGROUND_WIN_V_BOUNDS', 'FONT_STATE_CHOICE_ORDINAL_OFF', 'FONT_STATE_DIALOG_TEXT_ROWS_OFF', 'FONT_STATE_DISPLAY_FRAME_STEP_HI_OFF', 'FONT_STATE_DISPLAY_FRAME_STEP_LO_OFF', 'FONT_STATE_DISPLAY_MASTER_PACKED_OFF', 'FONT_STATE_DISPLAY_MODE_OFF', 'FONT_STATE_DISPLAY_PHASES_PACKED_OFF', 'FONT_STATE_DISPLAY_ROW_COUNT_OFF', 'FONT_STATE_NUMBER_CHOICE_MINIMUM_OFF', 'FONT_STATE_OPTION_TEXT_BUFFERS_OFF', 'FONT_STATE_OPTION_Y_ARRAY_OFF', 'FONT_STATE_SELECTED_OPTION_ROWS_OFF', 'FONT_STATE_SELECTION_INDEX_CLEAR_MASK', 'FONT_STATE_SELECTION_INDEX_OFF', 'FONT_STATE_ZONE_REFERENCE_CLEAR_MASK', 'FONT_STATE_ZONE_REFERENCE_PACKED_HI_OFF', 'FONT_STATE_ZONE_REFERENCE_PACKED_OFF', 'FONT_TEXT_MASTER_PACKED_HI_OFF', 'FONT_TEXT_MASTER_PACKED_LO_OFF', 'FONT_TEXT_OPTION_Y_ARRAY_OFF', 'FONT_TEXT_ROW_COUNT_OFF', 'GAME_STR_NO_CARDS_ID', 'GSETTINGS_OFFSET', 'MONSTER_RACE_NAME_FIRST_STRING_ID', 'NO_CHOICE_ES_TEXT_DELTA', 'NUMBER_BUFFER_FORMAT_ID_OFF', 'NUMBER_BUFFER_MINIMUM_OFF', 'NUMBER_BUFFER_SELECTION_PACKED_OFF', 'OBJ_PALRAM_SLOT_3', 'OBJ_PALRAM_SLOT_4', 'OBJ_TILE_VRAM_BASE', 'PLAYER_BLOCK_STRIDE', 'VIJA_INTRO_TILE_VRAM', 'YES_CHOICE_ES_TEXT_DELTA', 'ZONE_CARD_DETAIL_DESCRIPTOR_BASE_BITS', 'ZONE_CARD_LIST_EFFECT_BADGE_TILE_BASE', 'ZONE_CARD_LIST_FIXED_MARKER_XY', 'ZONE_CARD_LIST_FOOTER_MAP_SIZE', 'ZONE_CARD_LIST_FRAME_MAP_SIZE', 'ZONE_CARD_LIST_OVERFLOW_FILL_ATTR', 'ZONE_CARD_LIST_OVERFLOW_FIRST_TILE', 'ZONE_CARD_LIST_RECORD_MARKER_ATTR_HIGH_BITS', 'ZONE_CARD_LIST_SECONDARY_ARROW_TILE', 'ZONE_CARD_LIST_STYLE2_ICON_ATTR2', 'ZONE_CARD_LIST_STYLE3_ICON_ATTR2', 'ZONE_CARD_LIST_STYLE4_ICON_ATTR2', 'ZONE_CARD_LIST_STYLE5_ICON_ATTR2', 'ZONE_CARD_LIST_ZONE_BADGE_TILE_BASE', 'choice_cursor_obj_tile', 'coin_choice_cursor_arrow_tile', 'duel_field_shared_obj_palette', 'font_jp_base_table', 'gEquipEffectZoneBase', 'gFontDialogOptionTextBuffers', 'gFontDisplayTextBuffer', 'gFontJpCtx', 'gFontState', 'gP1LifePoints', 'gPrng', 'game_str_ja', 'game_str_pointer_table', 'shared_obj_text_tiles_12800']:
        raise RuntimeError('Exact ordered94 segment-equate names required')
    if static_id_authority.get('iteration_finished') is not True or all_id_authority.get('iteration_finished') is not True or all_id_authority.get('dynamic_ID_public_getter_verified') is not True:
        raise RuntimeError('Complete native BEFORE identity enumeration required')
    statics = static_id_authority['rows']
    if type(statics) is not list or len(statics) != 38029:
        raise RuntimeError('Complete38029 static authority rows')
    static_ids = []
    previous = 0
    for row in statics:
        if type(row) is not dict or set(row) != set(('id','address','name','qualified_name','type','source','dynamic','namespace_id')) or row['dynamic'] is not False or not integer(row['id']) or row['id'] <= previous:
            raise RuntimeError('Static identity DTO/type/order')
        static_ids.append(row['id'])
        previous = row['id']
    if static_id_authority['maximum_static_id'] != 40967 or static_ids[-1] != 40967:
        raise RuntimeError('Exact maximum old static identity40967')
    observed_static = all_id_authority['static_ids']
    if type(observed_static) is not list or len(observed_static) != 38029 or any(not integer(value) for value in observed_static) or observed_static != static_ids:
        raise RuntimeError('Independent native static identity lists disagree')
    expected_counts = {'iterated':84268,'static':38029,'dynamic':46239,'function_symbols':5414}
    native_static_counts = static_id_authority['counts']
    if type(native_static_counts) is not dict or set(native_static_counts) != set(expected_counts) or any(type(native_static_counts[key]) not in (int, long) or native_static_counts[key] != expected_counts[key] for key in expected_counts):
        raise RuntimeError('Strict complete static identity counts')
    counts = all_id_authority['counts']
    if type(counts) is not dict or set(counts) != set(expected_counts) or any(type(counts[key]) not in (int, long) or counts[key] != expected_counts[key] for key in expected_counts):
        raise RuntimeError('Strict complete84268 native identity counts')
    dynamics = all_id_authority['dynamic_rows']
    if type(dynamics) is not list or len(dynamics) != 46239:
        raise RuntimeError('Complete46239 dynamic authority rows')
    identities = set(static_ids)
    previous = 0
    for row in dynamics:
        if type(row) is not dict or set(row) != set(('id','address','type','source','dynamic','namespace_id')) or row['source'] != 'DEFAULT' or row['dynamic'] is not True or not integer(row['id']) or row['id'] <= previous or row['id'] in identities:
            raise RuntimeError('Dynamic identity DTO/type/order/disjointness')
        if type(row['namespace_id']) not in (int, long) or not 0 <= row['namespace_id'] < 2**63 or any(not isinstance(row[key], basestring) for key in ('address','type','source')):
            raise RuntimeError('Dynamic identity complete field types')
        identities.add(row['id'])
        previous = row['id']
    if len(identities) != 84268:
        raise RuntimeError('Complete84268 BEFORE identities')
    MODULE_START, MODULE_END = 0x080cbf0c, 0x080d5e84
    # Preserve full request rows and all legacy query_kind wire constants.
    WORD_REQUESTS, SLOT_REQUESTS = word_requests, slot_requests
    OBSERVER_FUNCTIONS = [int(row['address'], 16) for row in function_requests]
    PROPERTY_REQUEST_ADDRESSES = [int(row['address'], 16) for row in property_requests]
    NULLABLE_PROPERTY_HEADS = nullable
    FUTURE_PROPERTY_HEADS = future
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
    defined_nullable = set()
    for value in sorted(addresses):
        if listing.getInstructionAt(toAddr(value)) is None:
            if value in NULLABLE_PROPERTY_HEADS:
                continue
            raise RuntimeError('Missing existing property instruction %08x' % value)
        if value in NULLABLE_PROPERTY_HEADS:
            defined_nullable.add(value)
        rows.append(instruction_property_row(value))
    if defined_nullable and defined_nullable != FUTURE_PROPERTY_HEADS:
        raise RuntimeError('Nullable actual Instructions must be BEFORE0 or exact POST1057')
    return {'status': 'F17_MODULE_READONLY_PRESTATE_OK',
            'query_kind': 'ROOT_F17_SEG7_NATIVE_FUNCTION_UNION_INSTRUCTION_PROPERTIES_PRESTATE_V1',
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
        raise RuntimeError('Native complete84268 BEFORE identities changed')
    return len(identities)


def capture():
    return {'status': 'F17_SEG7_READONLY_NATIVE_BUNDLE_DRAFT', 'program_name': unicode(currentProgram.getName()),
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
            'output/refine-run-20261120-f17/f17-seg7-semantic-firststage-final-v1.json'],
        'analysis_review_sha256': INPUT_HASHES['doc/dev/refine/F17-Seg-7.review.md'],
        'canonical_sha256': file_hash(require_file(
            'root-seg7-full-native-before-v1.json',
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
        'schema': 'F17_SEG7_ROOT_ONCE_SAVE_GATE_V1',
        'status': 'ROOT_F17_SEG7_IMPLEMENTATION_GATE_PASS',
        'segment': 'F17-Seg-7',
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
            'F17_SEG7_PHASE1_%s_COMPLETE' % EVIDENCE_VERSION.upper() or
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
        'segment': 'F17-Seg-7',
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
        'segment': 'F17-Seg-7',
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
        write_json('f17-seg7-%s-failures-%s.json' % (MODE, EVIDENCE_VERSION), {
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

ROOT_FULL_PRESTATE=artifact('root-seg7-full-native-before-v1.json')
PROPERTIES_BEFORE=artifact('root-seg7-full-properties-before-v1.json')
LABEL_CLOSURE_BEFORE=artifact('root-seg7-full-closure-before-v1.json')
PRIMITIVES=artifact('f17-seg7-semantic-primitives-v1.json')
NATIVE_AFTER=artifact('f17-seg7-expected-native-model-v1.json')
PROPERTY_AFTER=artifact('f17-seg7-expected-properties-model-v1.json')
LABEL_CLOSURE_AFTER=artifact('f17-seg7-expected-closure-model-v1.json')
BINDING=artifact('f17-seg7-mode-b-inputs-v1.json')
STATIC_ID_BEFORE=artifact('root-seg7-global-static-ids-v1.json')
ALL_ID_BEFORE=artifact('root-seg7-global-dynamic-ids-v1.json')
PSEUDO_BEFORE=artifact('root-seg7-pseudo-decode-v1.json')
FROZEN_ODD_IDS=set()
COLLECTOR_INPUTS=[artifact(name) for name in COLLECTOR_INPUT_NAMES]
FUTURE_PROPERTY_INPUT=artifact('f17-seg7-future-property-heads-input-v1.json')
configure_scope(*(COLLECTOR_INPUTS+[STATIC_ID_BEFORE,ALL_ID_BEFORE,FUTURE_PROPERTY_INPUT]))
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
    review=artifact('f17-seg7-semantic-review-final-v1.json')
    if review['status']!='PASS' or not strict_integer(review['finding_count'],0):raise RuntimeError('Independent semantic PASS required')
    for name in ('root-seg7-model-independent-review-v1.json','f17-seg7-source-plan-subset-review-v1.json'):
        approved=artifact(name)
        if approved['status']!='PASS' or not strict_integer(approved['finding_count'],0):raise RuntimeError('Independent frozen model/source subset PASS required')
    if (len(PRIMITIVES['words']),len(PRIMITIVES['plates']),len(PRIMITIVES['instruction_eol']),len(NEW_USER_LABELS),len(TARGET_MATERIALIZATIONS),len(SOURCE_LABEL_ADDRESSES),len(FROZEN_ODD_IDS))!=(235,10,0,310,31,235,0):raise RuntimeError('Exact approved scopes')
    literal_roles=dict((x['address'],x['name_after']) for x in PRIMITIVES['primary_changes'] if x['role']=='literal_slot_USER_primary')
    target_roles=dict((x['address'],x['name_after']) for x in PRIMITIVES['primary_changes'] if x['role']=='target_USER_primary')
    literal_policies=dict((x['address'],x['slot_label']) for x in PRIMITIVES['words'] if x['slot_label_policy']==LITERAL_LABEL_POLICY)
    target_policies=dict((x['address'],x['name']) for x in PRIMITIVES['target_plans'] if x['native_action']=='CREATE_GLOBAL_USER_PRIMARY')
    shared=dict((a,literal_roles[a]) for a in set(literal_roles)&set(target_policies))
    metadata_assert('shared source/target same names',shared,PRIMITIVES['R4']['shared_table_base_and_first_word_labels'])
    metadata_assert('exact235 literal policy and roles',literal_policies,literal_roles)
    metadata_assert('exact28 independent target roles',dict((a,n) for a,n in target_policies.items() if a not in shared),target_roles)
    join_roles=dict((x['address'],x['name_after']) for x in PRIMITIVES['primary_changes'] if x['role']=='R4_join_USER_primary')
    metadata_assert('exact47 join roles',join_roles,dict((x['address'],x['name']) for x in PRIMITIVES['join_plans']))
    if len(shared)!=3 or len(set(literal_roles)|set(target_roles)|set(join_roles))!=310:raise RuntimeError('310 unique USER labels including shared3')
    if SOURCE_LABEL_ADDRESSES!=set(int(a,16) for a in literal_roles) or TARGET_MATERIALIZATIONS!=set(int(a,16) for a in target_policies):raise RuntimeError('Exact USER role scope sets')
    if any(x['slot_label_policy']!=LITERAL_LABEL_POLICY for x in PRIMITIVES['words']):raise RuntimeError('Exact literal policies')
    if PRIMITIVES['R7'] or PRIMITIVES['section5_1'] or PRIMITIVES['signature_policy']!='DOC_ONLY_SIGNATURES; PRESERVE_COMPLETE_NATIVE_ABI; BODY_UNION_ONLY_THREE_R4_PARENTS':raise RuntimeError('Exact R4-only structural authority')
    closure=PRIMITIVES['observer_closure']
    if not strict_integer(closure['DEFAULT_unit_seeds'],67) or not strict_integer(closure['typed_edges_to_changed_primary'],24) or not strict_integer(closure['typed_source_primary_updates'],24):raise RuntimeError('67 unchanged ordinary LABs;24typed source and target projections')
    if len(PRIMITIVES['R4']['instructions'])!=1057 or len(PRIMITIVES['R4']['literal_words'])!=115 or len(PRIMITIVES['R4']['zero_padding'])!=14:raise RuntimeError('1057 code115pool14pad')
    if PSEUDO_BEFORE['program_listing_and_tmode_unchanged'] is not True or PSEUDO_BEFORE['no_program_setters_used'] is not True or len(PSEUDO_BEFORE['rows'])!=1057 or len(PSEUDO_BEFORE['default_reference_projections'])!=229:raise RuntimeError('Actual current readonly Pseudo authority')
    metadata_assert('Main full scope',ROOT_FULL_PRESTATE['counts'],dict(words=1522,extra_units=40824,functions=264,slots=5650,targets=224))
    metadata_assert('Tiny full scope',LABEL_CLOSURE_BEFORE['counts'],dict(seeds=5650,slots=19909,incoming=17741,typed_pointer_edges=2114))
    if len(ROOT_FULL_PRESTATE['segment_equates'])!=94 or len(PROPERTIES_BEFORE['rows'])!=35492 or PROPERTIES_BEFORE['input_instruction_slots']!=2239:raise RuntimeError('Exact94 EQ views and complete Properties')
    for row in PRIMITIVES['words']:metadata_assert('word full BEFORE',BEFORE_STATES[int(row['address'],16)],row['before'])
    for row in PRIMITIVES['target_plans']:metadata_assert('target full BEFORE',BEFORE_STATES[int(row['address'],16)],row['before'])
    for row in PRIMITIVES['plates']:metadata_assert('plate complete Function BEFORE',BEFORE_FUNCTIONS[int(row['entry'],16)],row['before_full_function'])
    for row in PRIMITIVES['instruction_eol']:
        state=BEFORE_STATES[int(row['PC'],16)];metadata_assert('instruction complete BEFORE',state,row['before'])
        if state['instruction'] is None or state['eol']!=row['before_native_EOL']:raise RuntimeError('Actual instruction EOL authority')
    texts=[x['eol_after'] for x in PRIMITIVES['words']+PRIMITIVES['instruction_eol']]+[x['plate_after'] for x in PRIMITIVES['plates']]
    if len(texts)!=245 or any(not isinstance(x,basestring) or len(x)>500 or any(ord(c)>127 for c in x) for x in texts):raise RuntimeError('Exact245 ASCII comments at most500 chars')
    snapshot=read_json(SNAPSHOT_NAME);baseline=artifact('root-source-baseline-f17seg7.json')
    additions=set(['tools/ghidra-labeling/RefineF17Seg7.py']+['doc/dev/refine/F17-Seg-7.'+suffix for suffix in ('proposal.md','review.md','slots.md','plates.md')])
    if not strict_integer(snapshot['file_count'],279) or set(snapshot['files'])!=set(baseline['files'])|additions:raise RuntimeError('source279 exact membership')
    for relative,row in snapshot['files'].items():
        if not strict_sized_hash_row(row):raise RuntimeError('Strict sized snapshot row')
        if relative in baseline['files']:metadata_assert('source274 baseline row',row,baseline['files'][relative])
        for base,digest in [(ROOT,row['sha256']),(os.path.join(ROOT,snapshot['snapshot_directory']),row['snapshot_sha256'])]:
            path=os.path.join(base,relative)
            if os.path.getsize(path)!=row['size'] or file_hash(path)!=digest:raise RuntimeError('source279 live/copy drift '+relative)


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
        expected_type=row['before']['data_at']['type'] if row['before']['data_at'] is not None else '/dword'
        if data is None or data.getLength()!=4 or unicode(data.getDataType().getPathName())!=expected_type:raise RuntimeError('Approved word datatype')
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
        primary=symbols.getPrimarySymbol(at)
        if primary is None or unicode(primary.getName(True))!=row['slot_label'] or primary.getSource()!=SourceType.USER_DEFINED:raise RuntimeError('Already-created source USER required')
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


# Pure candidate source fragment. Root is the sole actual Program executor.
def make_address_set(ranges):
    result=AddressSet()
    for lo,hi in ranges:result.add(toAddr(int(lo,16)),toAddr(int(hi,16)-1))
    return result

def address_set_values(value):
    result=set();iterator=value.getAddresses(True)
    while iterator.hasNext():result.add(long(iterator.next().getOffset()))
    return result

def apply_all_user_labels():
    for row in PRIMITIVES['primary_changes']:
        role=row['role']
        if role=='Function_rename':continue
        value=int(row['address'],16)
        ensure_user_label(value,row['name_after'])
        if role=='literal_slot_USER_primary':COUNTS['SOURCE_LABEL']+=1
        elif role=='target_USER_primary':COUNTS['TARGET_LABEL']+=1
        elif role=='R4_join_USER_primary':COUNTS['R4_JOIN_LABEL']+=1
        else:raise RuntimeError('Unapproved USER role')
    for row in PRIMITIVES['target_plans']:
        value=int(row['address'],16)
        if row['native_action']=='CREATE_GLOBAL_USER_PRIMARY':
            if value in SOURCE_LABEL_ADDRESSES:COUNTS['TARGET_SHARED_SOURCE']+=1
        elif row['native_action']=='PRESERVE_EXISTING_USER_PRIMARY':
            metadata_assert('preserved existing USER primary',symbol_row(symbols.getPrimarySymbol(toAddr(value))),row['before']['primary_symbol']);COUNTS['TARGET_USER_PRESERVE']+=1
        else:raise RuntimeError('Unapproved target action')
    identities={}
    for a,name in NEW_USER_LABELS.items():
        value=int(a,16);z=symbol_row(symbols.getPrimarySymbol(toAddr(value)))
        if z['name']!=name or z['source']!='USER_DEFINED' or z['namespace_id']!=0:raise RuntimeError('USER phase identity')
        identities[value]=z
    if len(identities)!=310 or len(set(z['id'] for z in identities.values()))!=310:raise RuntimeError('310 USER phase identities')
    return identities

def verify_created_user_labels(identities):
    if len(identities)!=310:raise RuntimeError('310 retained USER labels')
    for value,want in identities.items():
        metadata_assert('USER phase retained full symbol',symbol_row(symbols.getPrimarySymbol(toAddr(value))),want)
        metadata_assert('USER phase retained singleton',[symbol_row(x) for x in symbols.getSymbols(toAddr(value))],[want])

def apply_r4(identities):
    r4=PRIMITIVES['R4'];spans=r4['code_spans_exclusive'];code=set()
    for lo,hi in spans:code.update(range(int(lo,16),int(hi,16)))
    pseudo_heads=dict((int(x['address'],16),x['instruction']) for x in PSEUDO_BEFORE['rows'])
    if len(spans)!=26 or len(code)!=2174 or len(pseudo_heads)!=1057:raise RuntimeError('Exact26 R4 code masks')
    units=dict((int(x['address'],16),x) for x in ROOT_FULL_PRESTATE['extra_units'])
    for value in sorted(code):
        at=toAddr(value)
        if listing.getInstructionContaining(at) is not None or listing.getDefinedDataContaining(at) is not None or functions.getFunctionContaining(at) is not None or tmode_at(at)!=0 or (memory.getByte(at)&255)!=units[value]['byte']:raise RuntimeError('R4 original raw byte')
    # Listing.clearCodeUnits preserves USER symbols/comments/functions and,
    # with clearContext=False, does not clear any processor context.
    for lo,hi in spans:
        listing.clearCodeUnits(toAddr(int(lo,16)),toAddr(int(hi,16)-1),False)
        COUNTS['R4_CLEAR_SPAN']+=1
    verify_created_user_labels(identities)
    for lo,hi in spans:
        currentProgram.getProgramContext().setValue(tmode_register,toAddr(int(lo,16)),toAddr(int(hi,16)-1),BigInteger.ONE)
        COUNTS['R4_TMODE_BYTES']+=int(hi,16)-int(lo,16)
    head_set=AddressSet()
    for value in sorted(pseudo_heads):head_set.add(toAddr(value))
    command=DisassembleCommand(head_set,make_address_set(spans),False)
    command.enableCodeAnalysis(False)
    if not command.applyTo(currentProgram,monitor):raise RuntimeError('R4 decoder '+str(command.getStatusMsg()))
    if address_set_values(command.getDisassembledAddressSet())!=code:raise RuntimeError('R4 exact2174 decoded bytes')
    for value,want in sorted(pseudo_heads.items()):
        actual=instruction_property_row(value)['instruction'];metadata_assert('R4 current Pseudo exact instruction',actual,want);COUNTS['R4_CODE']+=1
    expected_refs=PSEUDO_BEFORE['default_reference_projections']
    projected=[]
    for value in sorted(pseudo_heads):projected.extend(exact_ref_cores(value))
    wanted=[]
    for ref in expected_refs:
        row=dict(ref);row['from']='%08x'%int(row['from'],16);row['to']='%08x'%int(row['to'],16);wanted.append(row)
    metadata_assert('R4 exact229 DEFAULT reference cores',sorted_rows(projected),sorted_rows(wanted))
    COUNTS['R4_DEFAULT_REF']+=len(projected)
    for body in r4['body_extensions']:
        entry=int(body['owner_entry'],16);fn=functions.getFunctionAt(toAddr(entry))
        if fn is None:raise RuntimeError('R4 existing parent required')
        metadata_assert('R4 original parent body',body_ranges(fn),body['before_ranges_exclusive'])
        union=AddressSet(fn.getBody())
        for lo,hi in body['new_code_spans_exclusive']:union.add(toAddr(int(lo,16)),toAddr(int(hi,16)-1))
        approved=make_address_set(body['after_ranges_exclusive'])
        if union.getNumAddresses()!=body['after_size'] or address_set_values(union)!=address_set_values(approved):raise RuntimeError('Exact additive parent body '+body['owner_entry'])
        fn.setBody(union)
        metadata_assert('R4 resulting parent ranges',body_ranges(fn),[['0x%08x'%int(lo,16),'0x%08x'%int(hi,16)] for lo,hi in body['after_ranges_exclusive']])
        COUNTS['R4_BODY']+=1
    for row in r4['literal_words']:
        value=int(row['address'],16);at=toAddr(value)
        for delta in range(4):
            here=at.add(delta)
            if listing.getInstructionContaining(here) is not None or listing.getDefinedDataContaining(here) is not None or tmode_at(here)!=0 or functions.getFunctionContaining(here) is not None:raise RuntimeError('R4 pool requires unchanged raw bytes')
        data=listing.createData(at,DWordDataType.dataType,4)
        if data is None or data.getLength()!=4 or unicode(data.getDataType().getPathName())!='/dword':raise RuntimeError('R4 approved four-byte DWORD')
        COUNTS['R4_DWORD']+=1
    for row in r4['zero_padding']:
        for delta in range(2):
            at=toAddr(int(row['address'],16)+delta)
            if listing.getInstructionContaining(at) is not None or listing.getDefinedDataContaining(at) is not None or tmode_at(at)!=0 or functions.getFunctionContaining(at) is not None:raise RuntimeError('R4 padding must remain undefined TMode0 outside body')
    verify_created_user_labels(identities)

def apply_all():
    identities=apply_all_user_labels()
    apply_function_names()
    apply_r4(identities)
    apply_slots()
    apply_plates()
    verify_created_user_labels(identities)

def runtime_capture():return capture()


def expected_before_bundle():
    return dict(status='F17_SEG7_READONLY_NATIVE_BUNDLE_DRAFT',program_name=ROOT_FULL_PRESTATE['program_name'],function_count=ROOT_FULL_PRESTATE['function_count'],native=ROOT_FULL_PRESTATE,instruction_properties=PROPERTIES_BEFORE,label_closure=LABEL_CLOSURE_BEFORE)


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
    if len(bindings)!=310 or len(set(bindings.values()))!=310:raise RuntimeError('Distinct310 new USER identities')
    result=expected_before_bundle();result.update(native=NATIVE_AFTER,instruction_properties=PROPERTY_AFTER,label_closure=LABEL_CLOSURE_AFTER)
    return bind_dynamic(result,bindings)


def verify_post(pre):
    current=runtime_capture()
    observation_name='f17-seg7-'+MODE+'-complete-post-'+EVIDENCE_VERSION+'.json'
    # Retain complete actual observation even if a later model/count check
    # rejects it. O_EXCL never replaces a previous observation.
    atomic_write_claim(observation_name,current)
    metadata_assert('complete POST',current,expected_post_bundle(current))
    if MODE in ('apply','fullrollback'):metadata_assert('exact action counts',COUNTS,EXPECTED_COUNTS)
    return current


def verify_plan(plan,prestate_hash):
    if plan.get('status')!='F17_SEG7_PLAN_FROZEN':raise RuntimeError('Frozen runtime plan required')
    required=dict(static_generation=1,runtime_evidence_version=EVIDENCE_VERSION,script_sha256=file_hash(getSourceFile().getAbsolutePath()),prestate_sha256=prestate_hash,source_snapshot_manifest=SNAPSHOT_NAME,source_snapshot_sha256=file_hash(os.path.join(RUN,SNAPSHOT_NAME)),fresh_proof_sha256=file_hash(os.path.join(RUN,FRESH_PROOF_NAME)),counts=EXPECTED_COUNTS,analysis_freeze_sha256=ANALYSIS_FREEZE_SHA256,analysis_review_sha256=ANALYSIS_REVIEW_SHA256)
    metadata_assert('exact runtime plan',plan,dict(required,status='F17_SEG7_PLAN_FROZEN'))
    proof=read_json(FRESH_PROOF_NAME)
    if proof.get('status')!='PASS' or proof.get('fresh_sha256')!=prestate_hash or proof.get('script_sha256')!=required['script_sha256']:raise RuntimeError('Fresh proof binding')

def receipt_bindings(save_authorization=None):
    result = {
        'script_sha256': file_hash(getSourceFile().getAbsolutePath()),
        'plan_sha256': file_hash(os.path.join(RUN, PLAN_NAME)),
        'fresh_sha256': file_hash(os.path.join(RUN, PRESTATE_NAME)),
        'fresh_proof_sha256': file_hash(os.path.join(RUN, FRESH_PROOF_NAME)),
        'source_snapshot_sha256': file_hash(os.path.join(RUN, SNAPSHOT_NAME)),
        'freeze_sha256': INPUT_HASHES['output/refine-run-20261120-f17/f17-seg7-semantic-firststage-final-v1.json'],
        'review_sha256': INPUT_HASHES['doc/dev/refine/F17-Seg-7.review.md'],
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
    print('STATUS: OK PRESTATE native264 states5650 props35492 Tiny19909')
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
    write_json('f17-seg7-dry-%s.json' % EVIDENCE_VERSION, payload)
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
        tx = currentProgram.startTransaction('F17-Seg-7 approved materialization')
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
        write_json('f17-seg7-%s-%s.json' % (MODE, EVIDENCE_VERSION), payload)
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
        write_json('f17-seg7-%s-failure-%s.json' % (MODE, EVIDENCE_VERSION),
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
    write_json('f17-seg7-persisted-check-%s.json' % EVIDENCE_VERSION, payload)
    print('STATUS: OK CHECK FAIL=0')




