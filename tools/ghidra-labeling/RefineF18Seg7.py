# -*- coding: ascii -*-
#@runtime Jython
#@category Ygo-ex2006.Refine
# F18-Seg7 approved USER/EQ/DATA/comments/Function names. Native types/derived/default creation0; prior17 exact fourPLATE projection. Root controls every native invocation.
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
RUN=os.path.join(ROOT,'output','refine-run-20261128-f18')
EVIDENCE_VERSION = 'v1'
PLAN_NAME = 'f18-seg7-plan-v1.json'
PRESTATE_NAME = 'f18-seg7-fresh-full-prestate-v1.json'
SNAPSHOT_NAME = 'f18-seg7-source-snapshot-preapply-v1.json'
FRESH_PROOF_NAME = 'f18-seg7-fresh-canonical-proof-v1.json'
AUTH_CONTRACT_NAME = 'f18-seg7-once-save-contract-v1.json'
GRANT_NAME = 'root-f18-seg7-implementation-gate-v1.json'
ROOT_ATTEMPT_NAME = 'f18-seg7-apply-once-v1.json'
SCRIPT_CLAIM_NAME = 'f18-seg7-script-apply-claim-v1.json'
APPLY_RECEIPT_NAME = 'f18-seg7-apply-v1.json'
PHASE1A_MANIFEST_NAME = 'f18-seg7-phase1a-manifest-v1.json'
PHASE1_MANIFEST_NAME = 'f18-seg7-phase1-manifest-v1.json'
PHASE1_AUDIT_NAME = 'f18-seg7-phase1-static-review-v1.json'
FAILS=[]
is_lower_hex64=lambda value:isinstance(value,basestring) and len(value)==64 and re.match(r'^[0-9a-f]{64}$',value) is not None


INPUT_HASHES = {'doc/dev/refine/F18-Seg-7.plates.md': '096d825b15f2f484555f699df8dfb4ffdafc2af08c369cf79febd777e98721c4', 'doc/dev/refine/F18-Seg-7.proposal.md': '6f821c3a9479fe14ac9b78d2951cc7c675d89ac4391d58f72451382fb912ae36', 'doc/dev/refine/F18-Seg-7.review.md': '61991fc014c25757fd074d464fd66d77668c1536e57ee6505b0df341d6da407d', 'doc/dev/refine/F18-Seg-7.slots.md': '418ca83f3ec29d4bcca030523bb03b349e29329edb909194c3562ab6a93d42d4', 'output/refine-run-20261128-f18/f18-seg7-GAS-plan-v1.json': '6c6dac44fe4e7bb3b29d1ac2a1439927368636b3702abba1c8ff8657e9d78ce9', 'output/refine-run-20261128-f18/f18-seg7-GNU-plan-v1.json': '6b7bba535c805b1eaa410efce477d6b1d246448cfdb0cb838328e4bde945df3e', 'output/refine-run-20261128-f18/f18-seg7-all25-source-rename-token-survey-partial-v2.json': '6d3c960a80aa949b230418086c63a47d3b618462161f1adf4d30b8fa8446c8a3', 'output/refine-run-20261128-f18/f18-seg7-canonical-doc-template-manifest-v3.json': 'b9043752a2e1a4a0d2da73b68fea0438ecd864220298aea7992a83b95a94e207', 'output/refine-run-20261128-f18/f18-seg7-collector-before-static-final-v1.json': '33fb0eaf3221e7c5875900a330c63676ee84307cf6ecfe120f9dd0c15fe69dea', 'output/refine-run-20261128-f18/f18-seg7-collector-post-static-final-v1.json': '67400f6f39c5be00554bb725bbad15574a256c76b93704c4083debf3c4f0bc48', 'output/refine-run-20261128-f18/f18-seg7-constant-domain-candidates-partial-v2.json': '5cce7a943c447e4d31de318dd8bbadcd2589515cc1221831f6be2f55dbf26de4', 'output/refine-run-20261128-f18/f18-seg7-expected-closure-model-v1.json': '886a87bc76a0f78386edc605cdbeea5ca4bf0f2b3a3ea7522990fcaf65245cd1', 'output/refine-run-20261128-f18/f18-seg7-expected-native-model-v1.json': '7f606f86cd5eed942710ac5ccf9b9ae8c1bc928356373210111f8cb46ee3c5df', 'output/refine-run-20261128-f18/f18-seg7-expected-properties-model-v1.json': '3bd928e97efc9e0ffedcb2533c4bf72249619d9bfabf2b33ac1b57b6a4af5e26', 'output/refine-run-20261128-f18/f18-seg7-extra-readonly-scope-final-v2.json': '61cf46bba84d1c50fc0fc37d5090945e2a16a82f72187e607e44c24849d5c550', 'output/refine-run-20261128-f18/f18-seg7-full-before-final-v1.json': '12bb99aea348abb97e4bcdbf9cf4fe722698fb5c726baba77d70312e4b2e9705', 'output/refine-run-20261128-f18/f18-seg7-full-exporter-renderer-AST-partial-v1.json': '03ede5e199580da9a7bc0e3759b0be4b9714bbbdd0e9025477d29ddcd2afb497', 'output/refine-run-20261128-f18/f18-seg7-full-model-review-v1.json': '0b9750d2197771913f7a54bd24965cb24df1764bd97cf72dce7041ebd9f7a86a', 'output/refine-run-20261128-f18/f18-seg7-full-scope-final-v1.json': 'a8a4eb1e688396a282fea2697a05e89afacc2679a31534ff42587ebc9a39f9a3', 'output/refine-run-20261128-f18/f18-seg7-function-and-plate-candidates-partial-v2.json': '9bdb15fddf2c2854d48109beb68f06f2ba36af37ce2307fd1d7a6029e2a4da3f', 'output/refine-run-20261128-f18/f18-seg7-inventory-partial-v1.json': '7d6b438b7da95cad242622b8483813d9d70b345d58d3bcfc78afaa3f92f72741', 'output/refine-run-20261128-f18/f18-seg7-inventory-precision-and-raw-refscan-partial-v2.json': '27dd2d933e7ddde6fa08a1fe0599f92e6276064aa30df1cab92b2be09cfe317f', 'output/refine-run-20261128-f18/f18-seg7-mode-b-inputs-v1.json': 'f1df06a2bd23f32e61ea1051aa58d8bba59ae00c5e8623ac3cd43fb3c69d26c4', 'output/refine-run-20261128-f18/f18-seg7-modea-four-findings-delta-v1.json': 'c89c50ec5822d0af5f98e31b88b22f0d26b98520dc3f2e2a7a20dd71ee4229b8', 'output/refine-run-20261128-f18/f18-seg7-model-admission-review-v1.json': '4a971183d73eb26c8c26e3011d757cef9c101f9fa0bedf707a43618050bc680f', 'output/refine-run-20261128-f18/f18-seg7-model-inputs-v1.json': 'fd7beb4dcb1b0f16aeaa6cb77879039d99d453f7434c7f00205fac5cd805a3d1', 'output/refine-run-20261128-f18/f18-seg7-model-partial-final-v1.json': '4d689fe115db964109e25ec56a0854dbb65253b93ae1dd491a7f9eb3558a93c7', 'output/refine-run-20261128-f18/f18-seg7-model-static-checks-v1.json': 'b2418c61f6b96a4a2eeea54db285ce5275d8db7c4acb09a13b8eff3ea5b1a6f7', 'output/refine-run-20261128-f18/f18-seg7-once-save-contract-v1.json': 'bfbf14ea4cd303db72dc6223af5515260a4922c8d4a6fc825fa14e028f325655', 'output/refine-run-20261128-f18/f18-seg7-pack-cards-per-planning-correction-v1.json': '31ca21f8d7292dd5c9b259ed9e5f42b16fd6c9a7e6a76d683a92082f750fe5cc', 'output/refine-run-20261128-f18/f18-seg7-post-model-v1.py': '95ea59864c9d81b4a5e86cd23d59b7c4738bd227fdbb7a6e019fb21378bfdeb9', 'output/refine-run-20261128-f18/f18-seg7-properties-getter-configuration-review-v1.json': '995775ab6372a72c3d6a6fbba00ac30b61e4f7dea4e47499fbb3bfdf25819b20', 'output/refine-run-20261128-f18/f18-seg7-properties-getter-generation-final-v1.json': '7d057a5f8266956f120b81981e53aec1ba987ce471948cea4b606f84e52e5b63', 'output/refine-run-20261128-f18/f18-seg7-r6-r8-and-rename-comment-scan-partial-v2.json': '47fb9697a2390ceccebf3084ba420d47a6c3d58c1d974b6269ea7b03eb90be0d', 'output/refine-run-20261128-f18/f18-seg7-r8-bg3-mask-partial-v1.json': '8fd84d49da3a8b3aeffe350915518278595987ffff36577f56dfe8ae7c08f742', 'output/refine-run-20261128-f18/f18-seg7-r8-bg3-mask-static-v1.png': 'd509429b2025296486a9880059bb2e4a2c52b5e7ed358270b1a982cefcd284e4', 'output/refine-run-20261128-f18/f18-seg7-raw16-refscan-review-partial-v1.json': '128c947b26d98ec5153fa552b630e56b00bd95324737b3472c4c080a19990f28', 'output/refine-run-20261128-f18/f18-seg7-readonly-collector-contract-v1.json': '763c9af9a5d55c2ff59fe7fa1b79577cc594b50eb39b40bc3b3460fc8b634af5', 'output/refine-run-20261128-f18/f18-seg7-readonly-collector-preparation-v1.json': '925b53f5074e6e3394c96eb34d9724b0f1de57d526202dd086ddb4655d802f82', 'output/refine-run-20261128-f18/f18-seg7-readonly-scope-review-v1.json': '12d543bb6f1b8042f4519f04db0387ba8eee889e47d181678bd3f230e2ed77fd', 'output/refine-run-20261128-f18/f18-seg7-registry-and-observer-support-partial-v2.json': '144e65d16afc2231af0b95b6b84518e95da1c3ceafca474ad21c1185f525bfaa', 'output/refine-run-20261128-f18/f18-seg7-registry-plan-v1.json': '4ba37a770327b6c4a2643f8e719b1c0ea93fa961c1381014faba7c93dd3cb2c4', 'output/refine-run-20261128-f18/f18-seg7-semantic-firststage-final-v2.json': '49637a68542f9f031cdc1bf4b68cf176d81e527d7dbf58d99474b887df04d708', 'output/refine-run-20261128-f18/f18-seg7-semantic-primitives-v3.json': '362c76760a07ec9506a88dd3c4c4a5fe360fa6862d88bba1eb7848367965c0b0', 'output/refine-run-20261128-f18/f18-seg7-semantic-review-final-v2.json': '42163fd81799aa9f4aa6207caf235f504139128262857df6662dd63fd5e9c7c9', 'output/refine-run-20261128-f18/f18-seg7-source-core-review-v1.json': '2a8ebba77a66f710e5ed73c160770edbff1cca6a9e9facae0c2bc001d1971f99', 'output/refine-run-20261128-f18/f18-seg7-source-layout-partial-v1.json': 'b4a355825e7e7dccf43ca290fa778afad09c33fba12035e34a36ce304f1bcc65', 'output/refine-run-20261128-f18/f18-seg7-source-plan-core-partial-v1.json': '65352a5b49fa48947d37f42cccd9aafd6612a652e0b836e038e147930db4d805', 'output/refine-run-20261128-f18/f18-seg7-source-plan-final-v1.json': '5e0735236e50dd72842ca7a54a3cfee5f5481418832f6db07e8dce441ac137df', 'output/refine-run-20261128-f18/f18-seg7-source-plan-review-v1.json': 'd2702b84f31a9ad412827a66ff8a57d6ac2d7ab446ab79e7f890856d827b78e8', 'output/refine-run-20261128-f18/f18-seg7-source-plan-selfcheck-v1.json': '039e815bd839b4fa737612506c1250998a01a6cd9b3bd8f6d4a7a94ebe0330ab', 'output/refine-run-20261128-f18/f18-seg7-source-scope-plan-v1.json': '1510c2f763f5dfb70b2f0a9c05a7e4ee3df4f5ffaa937bd0a8ad08bb6c9abb73', 'output/refine-run-20261128-f18/f18-seg7-word-actions-partial-v3.json': '5d4652fe570ff4da778ae6156c322990da3281d959505ebbb05b6714c89201e2', 'output/refine-run-20261128-f18/root-f18-seg6-global-dynamic-ids-after-v1.json': 'ed4eaa167d216d98af193d5c4059b48f99a6de46dab8156fa1aea40b99b91932', 'output/refine-run-20261128-f18/root-f18-seg6-global-static-ids-after-v1.json': 'e2b52798c05d778c4ab15d8adc7d875d7142499199a3e35f7ce7c394ddf00358', 'output/refine-run-20261128-f18/root-f18-seg7-full-instruction-properties-before-v1.json': 'dbdf0ea94b53d308b53f554ab6fbb66e556e188581dd71f0f08743fb76b5e38d', 'output/refine-run-20261128-f18/root-f18-seg7-full-native-before-v1.json': '0ae4be2dff1f53be114afa9234ee896b2a40890e77347eb25ad96db8a54a4e5e', 'output/refine-run-20261128-f18/root-f18-seg7-full-typed-label-closure-before-v1.json': '59a2d8663d7abcc42bbec5b461685fc53067e1f738f3d2aaa3cdf6a680db36e9', 'output/refine-run-20261128-f18/root-f18-seg7-main-tiny-before-query-plan-v1.json': 'bdc5519e6f6c8b34ab81532b302d9a20d5ecafeebe198e9ad117c82a2f789a9f', 'output/refine-run-20261128-f18/root-f18-seg7-main-tiny-before-query-plan-v1.json.db-gate.json': '63d87c6674cc46fe7e4759bd55890e5399ba971f52794cfd7b218e1ca63477d6', 'output/refine-run-20261128-f18/root-f18-seg7-properties-before-query-plan-v1.json': '5b6d40634af5f0a3b55fc0de42a2b5e1a530417c3c49deea0043adae58cd62f8', 'output/refine-run-20261128-f18/root-f18-seg7-properties-before-query-plan-v1.json.db-gate.json': 'f7f001f615512122b613d63be43d297401460d16c25a3b40e74d853c564623c8', 'output/refine-run-20261128-f18/root-preflight.json': '5abb9e5dca9e7eb19d9ab13b72e2bf7f076dbeb3190bf9ab25365aea10abea75', 'output/refine-run-20261128-f18/root-seg1-protected-f17-module-before-v1.json': '2c432448cd1ce9938e07ee5c547846944030270ee93beee497f629481d568134', 'output/refine-run-20261128-f18/root-seg4-scope-equates-input-v1.json': '0964f4f95a3745e16069f3541dc5a9e1d094732d0629dbe9c398c0df8b90b3ef', 'output/refine-run-20261128-f18/root-seg7-baseline-final-v1.json': '7ff8e2f72d985424e3663f3e41e35dc3a58ffe805895d573d1022983f79e5b15', 'output/refine-run-20261128-f18/root-seg7-db-backup-v1.json': 'fcd05285bcc1eb833da4018232fe2a85b6d147be0f3f1dd056345c0b3f07b221', 'output/refine-run-20261128-f18/root-seg7-initial-adoption-review-v1.json': '5e140f4429f7afb2949402b6dd9fdaa895045495d3d722d700e74b36ff8e8779', 'output/refine-run-20261128-f18/root-seg7-main-tiny-before-validation-partial-v1.json': '6e5bbf54e294631560320c2421ff4fa1c28ee143d92d4c4204a8a82e8166f3db', 'output/refine-run-20261128-f18/root-seg7-main-tiny-query-preparation-v1.json': '2bd2171e4572be5b27265353cdb91e6c850350aeb6372765a11f38491d697554', 'output/refine-run-20261128-f18/root-seg7-model-producer3-delta-v1.json': '356c5510ef824ec4fbc69f0deb005a61401703ce6036c9a46cf3ee0ca67a406b', 'output/refine-run-20261128-f18/root-seg7-properties-before-validation-partial-v1.json': '42f44d0462dafb36748b304d2f3a42d774fc01e83dcd21a048f064d6d329dc26', 'output/refine-run-20261128-f18/root-seg7-scope-closure-seeds-input-v1.json': 'd54a18c419b0d7d9556503dd3e9a26f5c7eea3486956743d09fe36d661b03d98', 'output/refine-run-20261128-f18/root-seg7-scope-functions-input-v1.json': '74ddb011b0978f4fdb1e781faa119134a12f9dfb3c43e077be87f85d2a558e3d', 'output/refine-run-20261128-f18/root-seg7-scope-nullable-property-heads-input-v1.json': '87441d125d81e54699f5cea27a996fcdc6b87b3e53098a6e729a06acadc71c4f', 'output/refine-run-20261128-f18/root-seg7-scope-property-slots-input-v1.json': 'f5c1d9477bbc9ab66231e051ee5e624ab042a12c042112940cb18c0151ecbe3f', 'output/refine-run-20261128-f18/root-seg7-scope-role-arrays-final-v1.json': '575cd51764babb40bc6a992335df52b664a138ddac382436e56be90ba14aacb4', 'output/refine-run-20261128-f18/root-seg7-scope-slots-input-v1.json': '74754e2cf89c6927872098a593005c9b513711210b2de0dfe7f9312af7dac6f7', 'output/refine-run-20261128-f18/root-seg7-scope-words-input-v1.json': '9ea38068ede4659fe681e704aa8f3b479d31609d4bdcd4079e70c425dd9943af', 'output/refine-run-20261128-f18/root-source-baseline-f18seg7.json': '8f95f9086cc29614726c925390b497e79bb8f7cd1992c7bbfa66793eb96fd490', 'output/refine-run-20261128-f18/root_check_f18_seg7_modea_delta_v1.py.template.txt': '688aa6ae4197b3cbc13d4fccd81750b20e0c1788af0d2a1754d7085829df5fb1', 'output/refine-run-20261128-f18/root_f18_seg7_candidate_binding_fixtures_v1.py': '27dbe5c8193217e9f8d477e6c1266005ff33b49288f8f4ea4481f7a12ab2801d', 'output/refine-run-20261128-f18/root_f18_seg7_candidate_fragments_v1.py': 'b0be80c5ac91173a0ce060e16602a5f4a3d00786e42af4de94ab2da8f67c0d61', 'output/refine-run-20261128-f18/root_f18_seg7_collector_post_fixtures_v1.py': '38dd537b99f6d36c17b11f5bae207d864f6da60e5b9c27cd3ee0bb14d2a8c556', 'output/refine-run-20261128-f18/root_f18_seg7_collector_replay_support_v3.py': '45423de41defefe6f81678d99781193a3ce9e54dde584edcfe08635a8995fe1d', 'output/refine-run-20261128-f18/root_f18_seg7_custody_v1.py': 'f95f05143bbead3699ce2aed6158c18a46c5422ec9baba3d14bfcc9c29bb671a', 'output/refine-run-20261128-f18/root_f18_seg7_model_adapter_v2.py': 'd6a88b2f0c78c9840520e9e54b727af975b79feb3b6518a894c9bf0d8cd682cd', 'output/refine-run-20261128-f18/root_f18_seg7_model_adapter_v2.py.template.txt': 'd6a88b2f0c78c9840520e9e54b727af975b79feb3b6518a894c9bf0d8cd682cd', 'output/refine-run-20261128-f18/root_f18_seg7_native_collector_v1.py': '770188002635bd55bec2517401448b3bad08c35fdebcd3b4266d085175a617c6', 'output/refine-run-20261128-f18/root_f18_seg7_prepare_model_v3.py': 'd6209929321bd3b0f4bbf3bf1d7928a5b0fa6542748b8c5039e89cda01d1ef5d', 'output/refine-run-20261128-f18/root_f18_seg7_projection_v1.py': 'dc0d8cef21be5af4f62a33c116e2835e391a3211a4b9053ece114e8aaadbedfa', 'output/refine-run-20261128-f18/root_f18_seg7_projection_v1.py.template.txt': 'dc0d8cef21be5af4f62a33c116e2835e391a3211a4b9053ece114e8aaadbedfa', 'output/refine-run-20261128-f18/root_materialize_f18_seg7_firststage_v3.py': '0802bd3e8c5dce8484bde97958256cb8315f6477149bc3668d38d261dec70a78', 'roms/2343.gba': 'f405c620da05a817a5d63f45a4707b914260fb5802fe519b1e31bf050ba8f524'}
EXPECTED_COUNTS = {'EQ_ADD': 35, 'REF_ADD': 52, 'REF_PRESERVE': 32, 'SOURCE_LABEL': 119, 'SOURCE_EOL': 119, 'TARGET_LABEL': 5, 'TARGET_SHARED_SOURCE': 0, 'TARGET_USER_PRESERVE': 21, 'TARGET_AUTOMATIC_ODD_PRESERVE': 0, 'DATA_REF_ADD': 52, 'FUNCTION_RENAME': 26, 'PLATE': 51, 'INSTRUCTION_EOL': 0, 'EXTERNAL_REF_ADD': 0, 'EXTERNAL_EOL': 0, 'R7_DWORD': 0, 'R7_POINTER_PRESERVE': 0, 'DERIVED_NAME_CHECK': 0}
COLLECTOR_INPUT_NAMES = ['root-seg7-scope-functions-input-v1.json', 'root-seg7-scope-words-input-v1.json', 'root-seg7-scope-slots-input-v1.json', 'root-seg4-scope-equates-input-v1.json', 'root-seg7-scope-property-slots-input-v1.json', 'root-seg7-scope-nullable-property-heads-input-v1.json', 'root-seg7-scope-closure-seeds-input-v1.json']
AUTH_CONTRACT_SHA256 = 'bfbf14ea4cd303db72dc6223af5515260a4922c8d4a6fc825fa14e028f325655'
ANALYSIS_FREEZE_SHA256 = '49637a68542f9f031cdc1bf4b68cf176d81e527d7dbf58d99474b887df04d708'
ANALYSIS_REVIEW_SHA256 = '61991fc014c25757fd074d464fd66d77668c1536e57ee6505b0df341d6da407d'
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
    if counts['slots'] < 1 or counts['closure_seeds'] != counts['slots'] + 1 or counts['words'] < 1:
        raise RuntimeError('Exact Main slots plus one approved Tiny-only seed count')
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
    if not words <= slots or not properties <= slots or not nullable <= properties or seeds != (slots | set((0x080d8d4d,))) or 0x080d8d4d in slots:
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
    configure_contract({'schema': 'F18_READONLY_COLLECTOR_CONTRACT_V1', 'module_range': ['0x080d5e84', '0x080df368'], 'scope_counts': {'functions': 544, 'words': 2787, 'slots': 26968, 'equates': 178, 'property_slots': 22249, 'nullable_property_heads': 3694, 'closure_seeds': 26969}, 'equate_names': ['AOB_CARD_TILE_VRAM', 'BANLIST_PASS_BG1CNT_VAL', 'BG_CONTROL_PRIORITY_CLEAR_U16_MASK', 'BLEND_ALPHA_BOTH_FULL', 'CARD_DESCRIPTION_WIN0H_BOUNDS', 'CARD_DESCRIPTION_WININ_FLAGS', 'CARD_DESC_RENDER_PARAM', 'CARD_FRAME_PAL_SRC_ICON_A', 'CARD_FRAME_TILE_SRC_SPELL_B', 'DEMO_CLEAR_BITS_16_9', 'DISPCNT_BG1_CLEAR_U16_MASK', 'DISPCNT_OBJ_CLEAR_U32_MASK', 'DISPCNT_WIN0_CLEAR_MASK', 'DISPCNT_WIN0_WIN1_CLEAR_MASK', 'DISPCNT_WIN1_CLEAR_U16_MASK', 'DISPLAY_CTX_SLOT_DATA_MASK', 'DUEL_CTX_LIST_ACTION_PHASE_OFF', 'DUEL_CTX_LIST_AUX_ICON_SELECTIONS_OFF', 'DUEL_CTX_LIST_AUX_RECORDS_PREBASE_OFF', 'DUEL_CTX_LIST_CONTROL_2F53_OFF', 'DUEL_CTX_LIST_CONTROL_2F54_OFF', 'DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK', 'DUEL_CTX_LIST_DESCRIPTION_PHASE_OFF', 'DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF', 'DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF', 'DUEL_CTX_LIST_STEP_OFF', 'DUEL_CTX_LIST_STYLE_SELECTOR_PACKED_OFF', 'DUEL_CTX_LIST_TARGET_CODE_CLEAR_MASK', 'DUEL_CTX_LIST_TARGET_CONTROL_OFF', 'DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF', 'DUEL_CTX_LIST_WINDOW_SELECTION_TEST_MASK', 'DUEL_CTX_ZONE_STATE_OFF', 'DUEL_FIELD_DETAIL_CACHE_INVALID', 'DUEL_FIELD_MAIN_WIN_H_BOUNDS', 'DUEL_FIELD_PRNG_ANIM_FLAG_OFF', 'DUEL_FIELD_UI_EFFECT_FLAGS_OFF', 'EFFECT_OPTION_INDEX_U16_MASK', 'EWRAM_BASE', 'FIELD_BACKGROUND_WININ_FLAGS', 'FIELD_BACKGROUND_WIN_V_BOUNDS', 'FONT_STATE_CHOICE_ORDINAL_OFF', 'FONT_STATE_DIALOG_TEXT_ROWS_OFF', 'FONT_STATE_DISPLAY_FRAME_STEP_HI_OFF', 'FONT_STATE_DISPLAY_FRAME_STEP_LO_OFF', 'FONT_STATE_DISPLAY_MASTER_PACKED_OFF', 'FONT_STATE_DISPLAY_MODE_OFF', 'FONT_STATE_DISPLAY_PHASES_PACKED_OFF', 'FONT_STATE_DISPLAY_ROW_COUNT_OFF', 'FONT_STATE_NUMBER_CHOICE_MINIMUM_OFF', 'FONT_STATE_OPTION_TEXT_BUFFERS_OFF', 'FONT_STATE_OPTION_Y_ARRAY_OFF', 'FONT_STATE_SELECTED_OPTION_ROWS_OFF', 'FONT_STATE_SELECTION_INDEX_CLEAR_MASK', 'FONT_STATE_SELECTION_INDEX_OFF', 'FONT_STATE_ZONE_REFERENCE_CLEAR_MASK', 'FONT_STATE_ZONE_REFERENCE_PACKED_HI_OFF', 'FONT_STATE_ZONE_REFERENCE_PACKED_OFF', 'FONT_TEXT_MASTER_PACKED_HI_OFF', 'FONT_TEXT_MASTER_PACKED_LO_OFF', 'FONT_TEXT_OPTION_Y_ARRAY_OFF', 'FONT_TEXT_ROW_COUNT_OFF', 'GAME_STR_DETAIL_ID', 'GAME_STR_NO_CARDS_ID', 'GAME_STR_OPENED_ALL_PACKS_ID', 'GAME_STR_PACK_DETAILS_ID', 'GAME_STR_SAVING_WARNING_ID', 'GSETTINGS_OFFSET', 'MONSTER_RACE_NAME_FIRST_STRING_ID', 'NO_CHOICE_ES_TEXT_DELTA', 'NUMBER_BUFFER_FORMAT_ID_OFF', 'NUMBER_BUFFER_MINIMUM_OFF', 'NUMBER_BUFFER_SELECTION_PACKED_OFF', 'OAM_ATTR2_CHARNAME_MASK', 'OBJ_PALRAM_SLOT_3', 'OBJ_PALRAM_SLOT_4', 'OBJ_TILE_VRAM_BASE', 'PACK_ACTION_LABEL_TILE_DIMENSIONS', 'PACK_ACTION_LEFT_LABEL_PACKED_XY', 'PACK_ACTION_LEFT_LABEL_TILE_PALETTE', 'PACK_ACTION_RIGHT_LABEL_FIRST_TILE', 'PACK_ACTION_RIGHT_LABEL_PACKED_XY', 'PACK_ACTION_RIGHT_LABEL_TILE_PALETTE', 'PACK_ALL_LAYER_BLEND_CONTROL', 'PACK_AOB_CYCLE_TIMER_FROM_SCROLL_OFF', 'PACK_BG1CNT_INITIAL', 'PACK_CARD_AOB_CONTEXT_OFF', 'PACK_CARD_ENTRY_LIST_PTR_OFF', 'PACK_CARD_NAME_WIN0_VERTICAL_BOUNDS', 'PACK_CARD_NAME_WIN1_VERTICAL_BOUNDS', 'PACK_CARD_OUTLINE_FRAME_TOTAL_OFF', 'PACK_CARD_OUTLINE_START_X_OFF', 'PACK_CARD_OUTLINE_TARGET_X_OFF', 'PACK_CARD_OUTLINE_X_OFF', 'PACK_CARD_OUTLINE_Y_OFF', 'PACK_CARD_SAMPLE_DUPLICATE_RETRY_LIMIT', 'PACK_CARD_SAMPLE_ID_U16_MASK', 'PACK_CURRENT_RECORD_INDEX_OFF', 'PACK_DEAL_SHUFFLE_LAST_ITERATION', 'PACK_DESCRIPTOR_TABLE_PTR_OFF', 'PACK_INFO_BG2_CONTROL', 'PACK_INFO_EXCHANGE_LABEL_PACKED_XY', 'PACK_INFO_OK_MARKER_TILE_PALETTE', 'PACK_INFO_RETURN_LABEL_PACKED_XY', 'PACK_INFO_TOTAL_DP_BG_MAP_OFF', 'PACK_LIST_BG2_CONTROL', 'PACK_LIST_DETAIL_LABEL_LEFT_PACKED_XY', 'PACK_LIST_DETAIL_LABEL_LEFT_TILE_PALETTE', 'PACK_LIST_DETAIL_LABEL_MIDDLE_PACKED_XY', 'PACK_LIST_DETAIL_LABEL_MIDDLE_TILE_PALETTE', 'PACK_LIST_DETAIL_LABEL_RIGHT_PACKED_XY', 'PACK_LIST_DETAIL_LABEL_RIGHT_TILE_PALETTE', 'PACK_LIST_NEW_BADGE_TILE_PALETTE', 'PACK_LIST_OVERLAY_FROM_SCENE_OFF', 'PACK_LIST_PAGING_ARROW_TILE_PALETTE', 'PACK_LIST_R_BUTTON_PACKED_XY', 'PACK_LIST_SELECTED_COUNT_FIRST_OBJ_TILE', 'PACK_LIST_TEXT_CACHE_ENTRY_STRIDE', 'PACK_LIST_TEXT_CACHE_OWNED_PERCENT_OFF', 'PACK_LIST_TEXT_CACHE_PRICE_OFF', 'PACK_LIST_TEXT_CLEAR_SENTINEL', 'PACK_OPENED_ALL_DIALOG_DIMENSIONS', 'PACK_OPENING_BLEND_CONTROL', 'PACK_OUTLINE_OBJ_32X64_PACKED_ATTR', 'PACK_OVERLAY_BRIGHTEN_BLEND_CONTROL', 'PACK_PULSE_OBJ_TILE_PALETTE', 'PACK_RARITY_STREAM_END_FROM_SCENE_OFF', 'PACK_REVEAL_BLEND_CONTROL', 'PACK_REVEAL_COUNTER_FROM_SCENE_OFF', 'PACK_SAVING_TEXT_DIMENSIONS', 'PACK_SCENE_FLAGS_OFF', 'PACK_SCENE_RECORD_INDEX_REL_OFF', 'PACK_SCENE_TEXT_FLAGS_FROM_SCROLL_OFF', 'PACK_SCENE_TEXT_FLAGS_OFF', 'PACK_SCROLL_BLEND_CONTROL', 'PACK_SCROLL_WIN0_VERTICAL_BOUNDS', 'PACK_SCROLL_WIN1_VERTICAL_BOUNDS', 'PACK_SCROLL_WINDOW_IN_FLAGS', 'PLAYER_BLOCK_STRIDE', 'PRNG_RAND15_RESULT_MASK', 'TEXT_RENDER_FLAG_LAYER2', 'VIJA_INTRO_TILE_VRAM', 'YES_CHOICE_ES_TEXT_DELTA', 'ZONE_CARD_DETAIL_DESCRIPTOR_BASE_BITS', 'ZONE_CARD_LIST_EFFECT_BADGE_TILE_BASE', 'ZONE_CARD_LIST_ENTRY_ICON_TILE_BASE', 'ZONE_CARD_LIST_FIXED_MARKER_XY', 'ZONE_CARD_LIST_FOOTER_MAP_SIZE', 'ZONE_CARD_LIST_FRAME_MAP_SIZE', 'ZONE_CARD_LIST_NAME_FOREGROUND_GLYPH_PARAM', 'ZONE_CARD_LIST_NAME_OUTLINE_GLYPH_PARAM', 'ZONE_CARD_LIST_OVERFLOW_FILL_ATTR', 'ZONE_CARD_LIST_OVERFLOW_FIRST_TILE', 'ZONE_CARD_LIST_RECORD_MARKER_ATTR_HIGH_BITS', 'ZONE_CARD_LIST_SECONDARY_ARROW_TILE', 'ZONE_CARD_LIST_STYLE2_ICON_ATTR2', 'ZONE_CARD_LIST_STYLE3_ICON_ATTR2', 'ZONE_CARD_LIST_STYLE4_ICON_ATTR2', 'ZONE_CARD_LIST_STYLE5_ICON_ATTR2', 'ZONE_CARD_LIST_ZONE_BADGE_TILE_BASE', 'bg_character_block2_base', 'bg_character_block2_tile1_8bpp', 'choice_cursor_obj_tile', 'coin_choice_cursor_arrow_tile', 'duel_field_shared_obj_palette', 'font_jp_base_table', 'gEquipEffectZoneBase', 'gFontDialogOptionTextBuffers', 'gFontDisplayTextBuffer', 'gFontJpCtx', 'gFontState', 'gP1LifePoints', 'gPrng', 'game_str_ja', 'game_str_pointer_table', 'pack_card_info_step_callbacks', 'pack_dp_balance_bg_map', 'pack_total_dp_bg_buffer1_base', 'shared_obj_text_tiles_12800'], 'global_counts': {'function_symbols': 5414, 'iterated': 84464, 'dynamic': 45133, 'static': 39331}, 'maximum_static_id': 42269, 'properties_query_kind': 'ROOT_F18_SEG7_NATIVE_FUNCTION_UNION_INSTRUCTION_PROPERTIES_PRESTATE_V1', 'tiny_query_kind': 'ROOT_F16_SEG6_COMPLETE_CODE_AND_TYPED_LABEL_CLOSURE_GETTER_ONLY_V1', 'nullable_defined_states': [[]]})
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
    canonical=BINDING['canonical'];bound_record_artifact(canonical)
    return dict(script_sha256=file_hash(getSourceFile().getAbsolutePath()),runtime_plan_sha256=file_hash(require_file(PLAN_NAME,'Missing plan')),
        fresh_sha256=file_hash(require_file(PRESTATE_NAME,'Missing prestate')),fresh_proof_sha256=file_hash(require_file(FRESH_PROOF_NAME,'Missing proof')),
        source_snapshot_sha256=file_hash(require_file(SNAPSHOT_NAME,'Missing snapshot')),
        analysis_freeze_sha256=BINDING['firststage']['sha256'],
        analysis_review_sha256=BINDING['review_md']['sha256'],canonical_sha256=file_hash(os.path.join(ROOT,canonical['path'])),
        phase1a_manifest_sha256=file_hash(require_file(PHASE1A_MANIFEST_NAME,'Missing Phase1a')),
        phase1_manifest_sha256=file_hash(require_file(PHASE1_MANIFEST_NAME,'Missing Phase1')),
        phase1_audit_sha256=file_hash(require_file(PHASE1_AUDIT_NAME,'Missing actual review')),
        root_contract_sha256=file_hash(require_file(AUTH_CONTRACT_NAME,'Missing contract')))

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
        'schema': 'F18_SEG7_ROOT_ONCE_SAVE_GATE_V1',
        'status': 'ROOT_F18_SEG7_IMPLEMENTATION_GATE_PASS',
        'segment': 'F18-Seg-7',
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
            'F18_SEG7_PHASE1_%s_COMPLETE' % EVIDENCE_VERSION.upper() or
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
        'segment': 'F18-Seg-7',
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
        'segment': 'F18-Seg-7',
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
        write_json('f18-seg7-%s-failures-%s.json' % (MODE, EVIDENCE_VERSION), {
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
    if type(row) is not dict or set(row)!=set(('path','size','sha256')):raise RuntimeError('Exact Root-relative artifact record required')
    relative=row['path']
    if not isinstance(relative,basestring) or relative.startswith(('/','\\')) or '..' in relative.split('/') or '\\' in relative:raise RuntimeError('Root-relative immutable artifact path')
    if relative not in INPUT_HASHES or INPUT_HASHES[relative]!=row['sha256'] or not strict_integer(row['size']):raise RuntimeError('Record must be directly bound by INPUT_HASHES')
    path=os.path.join(ROOT,relative)
    if not os.path.isfile(path) or os.path.getsize(path)!=row['size']:raise RuntimeError('Bound artifact exact size')
    return read_bound(relative)


def apply_external_data_linkages():
    if PRIMITIVES['external_word_linkages'] or PRIMITIVES['external_data_eol']:raise RuntimeError('No external DATA/EOL actions')


def apply_r7_data():
    r7=PRIMITIVES['R7']
    if r7['Native_type_actions']!=[] or r7['NULL_new_DWORD_address'] is not None:raise RuntimeError('No Native R7 type setter')
    for row in r7['cells']:
        value=int(row['address'],16);at=toAddr(value)
        if row['Native_dtype_action']!='KEEP' or (memory.getShort(at)&0xffff)!=row['value']:raise RuntimeError('Mask halfword bytes/type policy')
        metadata_assert('Mask existing dtype KEEP',data_row(listing.getDefinedDataAt(at)),row['before']['data_at'])
        metadata_assert('Mask READ reference cores KEEP',sorted_rows(exact_ref_cores(value)),sorted_rows([ref_core(x) for x in row['before']['references_from']]))
        if value!=0x09e49538:metadata_assert('Mask nonbase identities KEEP',[symbol_row(x) for x in symbols.getSymbols(at)],row['before']['symbols'])


def verify_live_namespaces_and_name_collisions():
    wanted=set(NEW_USER_LABELS.values())|set(x['after_name'] for x in PRIMITIVES['FUNC_RENAME'])
    if len(wanted)!=150:raise RuntimeError('150 distinct proposed names')
    namespace_ids=set(long(BEFORE_FUNCTIONS[int(x['address'],16)]['symbol']['id']) for x in PRIMITIVES['FUNC_RENAME'])
    if len(namespace_ids)!=26:raise RuntimeError('26 distinct existing Function identities')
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
            if namespace_id in namespace_ids:raise RuntimeError('Renamed Function namespace descendants')
            seen.add(namespace_id);parent=parent.getParentNamespace()
    if identities!=ALL_BEFORE_IDS:raise RuntimeError('All84464 live BEFORE identities exact')
    return dict(all_old_IDs=len(identities),new_name_checks=len(wanted),namespace_descendants=0)


def artifact(name):
    return read_bound('output/refine-run-20261128-f18/'+name)

ROOT_FULL_PRESTATE = artifact('root-f18-seg7-full-native-before-v1.json')
PROPERTIES_BEFORE = artifact('root-f18-seg7-full-instruction-properties-before-v1.json')
LABEL_CLOSURE_BEFORE = artifact('root-f18-seg7-full-typed-label-closure-before-v1.json')
PRIMITIVES = artifact('f18-seg7-semantic-primitives-v3.json')
NATIVE_AFTER = artifact('f18-seg7-expected-native-model-v1.json')
PROPERTY_AFTER = artifact('f18-seg7-expected-properties-model-v1.json')
LABEL_CLOSURE_AFTER = artifact('f18-seg7-expected-closure-model-v1.json')
BINDING = artifact('f18-seg7-mode-b-inputs-v1.json')
STATIC_ID_BEFORE = bound_record_artifact(BINDING['all_static_ids'])
ALL_ID_BEFORE = bound_record_artifact(BINDING['all_dynamic_ids'])
FROZEN_ODD_IDS = set()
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
TARGET_MATERIALIZATIONS = set((0x0600c000,0x0600c020,0x0600f800,0x09ce826c,0x09e49538))
COUNTS=dict((key,0) for key in EXPECTED_COUNTS)


def verify_inputs():
    for relative,digest in INPUT_HASHES.items():
        if file_hash(os.path.join(ROOT,relative))!=digest:raise RuntimeError('Frozen input '+relative)
    for row in BINDING['approved_independent_reviews'].values():
        approved=bound_record_artifact(row)
        if approved['status']!='PASS' or not strict_integer(approved['finding_count'],0):raise RuntimeError('Independent PASS required')
    semantic=bound_record_artifact(BINDING['semantic_review']);stage=bound_record_artifact(BINDING['firststage'])
    if semantic['semantic_pass'] is not True or semantic['current_primitive']!=BINDING['primitives'] or semantic['current_firststage']!=BINDING['firststage']:raise RuntimeError('Current approved semantic gate')
    if stage['unique_primitive']!=BINDING['primitives'] or semantic['review']!=BINDING['review_md']:raise RuntimeError('Current canonical semantic records')
    if PRIMITIVES['schema']!='F18_SEG7_COMPLETE_SEMANTIC_PRIMITIVES_V3':raise RuntimeError('Exact approved P3 schema')
    if (len(PRIMITIVES['words']),len(PRIMITIVES['plates']),len(PRIMITIVES['instruction_eol']),len(NEW_USER_LABELS),len(TARGET_MATERIALIZATIONS),len(SOURCE_LABEL_ADDRESSES),len(FROZEN_ODD_IDS))!=(119,51,0,124,5,119,0):raise RuntimeError('Exact Seg7 scopes')
    roles=dict((x['address'],x['name_after']) for x in PRIMITIVES['primary_changes'] if x['role']=='source_USER_primary')
    if len(roles)!=119 or SOURCE_LABEL_ADDRESSES!=set(int(a,16) for a in roles):raise RuntimeError('119 source USER labels')
    if TARGET_MATERIALIZATIONS!=set((0x0600c000,0x0600c020,0x0600f800,0x09ce826c,0x09e49538)):raise RuntimeError('Five exact target USER labels')
    if set(x['role'] for x in PRIMITIVES['primary_changes'])!=set(('source_USER_primary','target_USER_primary')):raise RuntimeError('Exact USER primary roles')
    if PRIMITIVES['R4'] or PRIMITIVES['join_plans'] or PRIMITIVES['instruction_eol'] or PRIMITIVES['external_word_linkages'] or PRIMITIVES['external_data_eol'] or PRIMITIVES['derived_symbol_name_updates'] or PRIMITIVES['automatic_default_symbol_creations_after']:raise RuntimeError('Zero code/external/derived/default actions')
    if PRIMITIVES['signature_policy']!='DOC_ONLY_PRESERVE_NATIVE_ABI_BODY_HASHES_TYPES_CONTEXT_AND_UNAPPROVED_REFS':raise RuntimeError('Native ABI/body policy')
    metadata_assert('complete Main scope',ROOT_FULL_PRESTATE['counts'],dict(functions=544,words=2787,slots=26968,targets=477,extra_units=38116))
    metadata_assert('complete Tiny scope',LABEL_CLOSURE_BEFORE['counts'],dict(slots=44026,incoming=22289,seeds=26969,typed_pointer_edges=2320))
    if len(BEFORE_STATES)!=26997 or len(PROPERTIES_BEFORE['rows'])!=56456 or PROPERTIES_BEFORE['input_instruction_slots']!=22249 or len(NULLABLE_PROPERTY_HEADS)!=3694:raise RuntimeError('Complete actual observation counts')
    slots=set(int(x['address'],16) for x in SLOT_REQUESTS);seeds=set(int(x['address'],16) for x in CLOSURE_SEEDS)
    if 0x080d8d4d in slots or seeds!=slots|set((0x080d8d4d,)):raise RuntimeError('Exact old extra Tiny-only seed')
    tiny_addresses=set(int(x['address'],16) for x in LABEL_CLOSURE_BEFORE['rows'])
    if PROPERTIES_BEFORE['query_kind']!='ROOT_F18_SEG7_NATIVE_FUNCTION_UNION_INSTRUCTION_PROPERTIES_PRESTATE_V1' or LABEL_CLOSURE_BEFORE['query_kind']!='ROOT_F16_SEG6_COMPLETE_CODE_AND_TYPED_LABEL_CLOSURE_GETTER_ONLY_V1':raise RuntimeError('Actual getter wires')
    effective=bound_record_artifact(BINDING['effective_before'])
    for key in ('canonical','instruction_properties_before','label_closure','roles'):
        if effective[key]!=BINDING[key]:raise RuntimeError('Current BEFORE role '+key)
    if effective['scope']!=BINDING['full_scope'] or PRIMITIVES['bound_before']!=BINDING['effective_before'] or PRIMITIVES['full_scope']!=BINDING['full_scope'] or PRIMITIVES['roles']!=BINDING['roles']:raise RuntimeError('Current actual Before/Scope/Role lineage')
    before17=ROOT_FULL_PRESTATE['protected_previous_modules']['17_duelfield_pack_frame']
    metadata_assert('old17 independent BEFORE',before17,bound_record_artifact(BINDING['previous_module_before']))
    expected17=json.loads(json.dumps(before17));approved17=set(('080d4d5c','080d4e48','080d508c','080d50e4'));hits=set()
    plate_text=dict((x['entry'],x['plate_after']) for x in PRIMITIVES['plates'])
    if len(before17['module_comments'])!=1666 or len(before17['module_symbols'])!=2683 or len(before17['extra_units'])!=40824:raise RuntimeError('Prior17 complete view')
    for row in expected17['module_comments']:
        address=row['address'].lower().replace('0x','')
        if row['type']=='PLATE' and address in approved17:
            hits.add(address);text=plate_text[address];row.update(text=text,characters=len(text),sha256=hashlib.sha256(text.encode('ascii')).hexdigest())
    if hits!=approved17:raise RuntimeError('Exactly four prior17 PLATE projections')
    metadata_assert('old17 exact projected AFTER',NATIVE_AFTER['protected_previous_modules'],dict({'17_duelfield_pack_frame':expected17}))
    for row in PRIMITIVES['primary_changes']:metadata_assert('primary full BEFORE',BEFORE_STATES[int(row['address'],16)],row['before'])
    empty=[];defaults=0
    for address in NEW_USER_LABELS:
        state=BEFORE_STATES[int(address,16)];symbol=state['primary_symbol']
        if symbol is None:
            if state['symbols']!=[] or state['symbol_count']!=0:raise RuntimeError('Actual EMPTY source bag')
            empty.append(int(address,16))
        elif symbol['source']=='DEFAULT' and state['symbols']==[symbol] and state['symbol_count']==1:defaults+=1
        else:raise RuntimeError('Only singleton DEFAULT or exact approved EMPTY')
    if defaults!=123 or empty!=[0x09ce826c]:raise RuntimeError('123 DEFAULT and one EMPTY')
    actions=Counter()
    for row in PRIMITIVES['words']:
        value=int(row['address'],16);metadata_assert('word full BEFORE',BEFORE_STATES[value],row['before']);actions[row['kind']]+=1
        if not strict_integer(row['value']) or (memory.getInt(toAddr(value))&0xffffffff)!=row['value']:raise RuntimeError('Actual ROM word')
        if roles[row['address']]!=row['slot_label']:raise RuntimeError('Source label name')
        for consumer in row['consumers']:
            pc=int(consumer['pc'],16)
            if consumer['slot']!=row['address'] or pc not in BEFORE_STATES or BEFORE_STATES[pc]['instruction'] is None or not BEFORE_STATES[pc]['bytes'].startswith(consumer['bytes']):raise RuntimeError('Decoded literal consumer')
        if row['kind']=='REF_ADD' and int(row['target'],16) not in tiny_addresses:raise RuntimeError('Actual Tiny target coverage')
    metadata_assert('exact word actions',dict(actions),dict(EQ=35,REF_ADD=52,REF_PRESERVE=32))
    if len(PRIMITIVES['target_plans'])!=26:raise RuntimeError('26 complete target plans')
    for row in PRIMITIVES['target_plans']:
        matches=[x for x in ROOT_FULL_PRESTATE['targets'] if int(x['value'],16)==int(row['value'],16)]
        if len(matches)!=1:raise RuntimeError('One exact target wrapper')
        metadata_assert('target full BEFORE',matches[0],row['before'])
        if row['action'] not in ('PRESERVE_COMPLETE_EXISTING_TARGET','CREATE_USER_BY_REPLACING_DEFAULT_PRIMARY','CREATE_USER_FROM_EMPTY'):raise RuntimeError('Exact target action enum')
    if len(PRIMITIVES['FUNC_RENAME'])!=26:raise RuntimeError('26 Function renames')
    for row in PRIMITIVES['FUNC_RENAME']:metadata_assert('rename full BEFORE',BEFORE_FUNCTIONS[int(row['address'],16)],row['before_full_function'])
    for row in PRIMITIVES['plates']:metadata_assert('plate full BEFORE',BEFORE_FUNCTIONS[int(row['entry'],16)],row['before_full_function'])
    r7=PRIMITIVES['R7']
    if r7['start']!='09e49538' or r7['size']!=32 or len(r7['cells'])!=16 or len(r7['all_byte_and_boundary_before'])!=40 or r7['NULL_new_DWORD_address'] is not None or r7['Native_type_actions']!=[]:raise RuntimeError('Source-only32B mask, Native types KEEP')
    for state in r7['all_byte_and_boundary_before']:metadata_assert('R7 complete observation',BEFORE_STATES[int(state['address'],16)],state)
    raw,=PRIMITIVES['section5_1']
    if raw['address']!='080dba54' or raw['size']!=16 or len(raw['all_byte_before'])!=16 or raw['Native_actions']!=[]:raise RuntimeError('One anonymous zero-ref raw16, no Native actions')
    for state in raw['all_byte_before']:metadata_assert('raw16 complete BEFORE',BEFORE_STATES[int(state['address'],16)],state)
    observer=PRIMITIVES['observer_closure']
    for address,key in [(0x09e4953a,'independent_953A_Main_KEEP'),(0x09ce8288,'independent_8288_Main_KEEP')]:
        metadata_assert('independent Main whole KEEP',BEFORE_STATES[address],observer[key]);metadata_assert('independent Main projected KEEP',AFTER_STATES[address],BEFORE_STATES[address])
    tinyafter=dict((int(x['address'],16),x) for x in LABEL_CLOSURE_AFTER['rows'])
    metadata_assert('953A owner-name-only projected row',tinyafter[0x09e4953a],observer['independent_953A_Tiny_after_policy']['expected_after'])
    metadata_assert('8288 independent Tiny whole KEEP',tinyafter[0x09ce8288],observer['independent_8288_Tiny_KEEP'])
    oldentry=[x for x in LABEL_CLOSURE_BEFORE['rows'] if int(x['address'],16)==0x080000c0]
    if len(oldentry)!=1 or 0x080000c0 in BEFORE_STATES:raise RuntimeError('Actual EntryPoint only in Tiny')
    metadata_assert('EntryPoint complete Tiny KEEP',tinyafter[0x080000c0],oldentry[0])
    texts=[x['eol_after'] for x in PRIMITIVES['words']]+[x['plate_after'] for x in PRIMITIVES['plates']]
    if len(texts)!=170 or any(not isinstance(text,basestring) or len(text)>500 or any(ord(ch)>127 for ch in text) for text in texts):raise RuntimeError('170 ASCII comments')
    registry=dict((int(x['entry'],16),x) for x in PRIMITIVES['source_registry_plan']['rows'])
    if len(registry)!=51:raise RuntimeError('51 registry rows')
    for row in PRIMITIVES['plates']:
        if registry[int(row['entry'],16)]['after'][2]!=row['plate_after']:raise RuntimeError('Registry PLATE tuple')
    names=set(x['constant'] for x in PRIMITIVES['words'] if x['kind']=='EQ');reuse=PRIMITIVES['numeric_equates_native_before'];absent=PRIMITIVES['numeric_equate_absence_before']
    if len(names)!=17 or len(reuse)!=5 or len(absent)!=12 or set(x['name'] for x in absent)!=names-set(reuse):raise RuntimeError('17=5reuse+12absence names')
    for name,before in reuse.items():metadata_assert('reused complete global Equate',ROOT_FULL_PRESTATE['global_equates'][name],before)
    for row in absent:
        if row['contains_key'] is not False or row['name'] in ROOT_FULL_PRESTATE['global_equates'] or row['name'] in ROOT_FULL_PRESTATE['segment_equates']:raise RuntimeError('Actual complete dictionary absence')
    if set(ROOT_FULL_PRESTATE['segment_equates'])!=set(NATIVE_AFTER['segment_equates']) or len(NATIVE_AFTER['global_equates'])!=2736:raise RuntimeError('Equates without invented selected keys')
    snapshot=read_json(SNAPSHOT_NAME);baseline=artifact('root-source-baseline-f18seg7.json')
    additions=set(['tools/ghidra-labeling/RefineF18Seg7.py']+['doc/dev/refine/F18-Seg-7.'+suffix for suffix in ('proposal.md','review.md','slots.md','plates.md')])
    if not strict_integer(snapshot['file_count'],330) or set(snapshot['files'])!=set(baseline['files'])|additions:raise RuntimeError('source330 exact membership')
    for relative,row in snapshot['files'].items():
        if not strict_sized_hash_row(row):raise RuntimeError('Strict snapshot row')
        if relative in baseline['files']:metadata_assert('source325 baseline row',row,baseline['files'][relative])
        for base,digest in ((ROOT,row['sha256']),(os.path.join(ROOT,snapshot['snapshot_directory']),row['snapshot_sha256'])):
            path=os.path.join(base,relative)
            if os.path.getsize(path)!=row['size'] or file_hash(path)!=digest:raise RuntimeError('source330 live/copy drift '+relative)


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
    if PRIMITIVES['instruction_eol']:raise RuntimeError('No approved instruction EOL actions')


# Candidate-only source fragment. Root alone invokes the actual Program entry.
def apply_all_user_labels():
    for row in PRIMITIVES['primary_changes']:
        role=row['role']
        if role=='Function_rename':continue
        if role not in ('source_USER_primary','target_USER_primary'):raise RuntimeError('Approved USER role')
        ensure_user_label(int(row['address'],16),row['name_after']);COUNTS['SOURCE_LABEL' if role=='source_USER_primary' else 'TARGET_LABEL']+=1
    for row in PRIMITIVES['target_plans']:
        if row['action']!='PRESERVE_COMPLETE_EXISTING_TARGET':continue
        metadata_assert('preserved target whole primary',symbol_row(symbols.getPrimarySymbol(toAddr(int(row['value'],16)))),row['before']['exact']['primary_symbol'])
        source=row['before']['exact']['primary_symbol']['source']
        if source=='USER_DEFINED':COUNTS['TARGET_USER_PRESERVE']+=1
        elif source=='DEFAULT':COUNTS['TARGET_AUTOMATIC_ODD_PRESERVE']+=1
        elif source!='ANALYSIS':raise RuntimeError('Known preserved target source')
    identities={}
    for address,name in NEW_USER_LABELS.items():
        value=int(address,16);symbol=symbol_row(symbols.getPrimarySymbol(toAddr(value)))
        if symbol['name']!=name or symbol['source']!='USER_DEFINED' or symbol['namespace_id']!=0 or not strict_integer(symbol['id']) or symbol['id']<=0 or symbol['id'] in ALL_BEFORE_IDS or symbol['id'] in FROZEN_ODD_IDS:raise RuntimeError('Fresh Global USER identity')
        identities[value]=symbol
    if len(identities)!=124 or len(set(s['id'] for s in identities.values()))!=124:raise RuntimeError('124 distinct disjoint USER identities')
    return identities

def verify_created_user_labels(identities):
    if len(identities)!=124:raise RuntimeError('124 retained USER labels')
    for value,symbol in identities.items():
        metadata_assert('retained whole USER primary',symbol_row(symbols.getPrimarySymbol(toAddr(value))),symbol)
        metadata_assert('retained singleton USER',[symbol_row(x) for x in symbols.getSymbols(toAddr(value))],[symbol])

def apply_function_names():
    for row in PRIMITIVES['FUNC_RENAME']:
        value=int(row['address'],16);fn=functions.getFunctionAt(toAddr(value))
        if fn is None or unicode(fn.getName())!=row['before_name'] or long(fn.getSymbol().getID())!=BEFORE_FUNCTIONS[value]['symbol']['id']:raise RuntimeError('Function rename precondition')
        fn.setName(row['after_name'],SourceType.USER_DEFINED);COUNTS['FUNCTION_RENAME']+=1


def apply_slots():
    for row in PRIMITIVES['words']:
        value=int(row['address'],16);at=toAddr(value)
        if (memory.getInt(at)&0xffffffff)!=row['value']:raise RuntimeError('ROM word mismatch')
        metadata_assert('word dtype retained',data_row(listing.getDefinedDataAt(at)),row['before']['data_at'])
        action=row['kind']
        if action=='EQ':
            if not ensure_equate(row['constant'],long(row['value'])&0xffffffff,value,0):raise RuntimeError('Equate binding already existed')
            COUNTS['EQ_ADD']+=1
        elif action=='REF_ADD':
            ref=dict({'from':row['address'],'to':row['target']},operand=0,type='DATA',source='USER_DEFINED',primary=True)
            if not add_data_ref(value,ref):raise RuntimeError('DATA reference already existed')
            COUNTS['REF_ADD']+=1;COUNTS['DATA_REF_ADD']+=1
        elif action=='REF_PRESERVE':
            metadata_assert('existing ref cores',sorted_rows(exact_ref_cores(value)),sorted_rows([ref_core(x) for x in row['before']['references_from']]));COUNTS['REF_PRESERVE']+=1
        else:raise RuntimeError('Unknown word action')
        if value in SOURCE_LABEL_ADDRESSES:
            symbol=symbols.getPrimarySymbol(at)
            if symbol is None or unicode(symbol.getName(True))!=row['slot_label'] or symbol.getSource()!=SourceType.USER_DEFINED:raise RuntimeError('Created source USER label')
        else:raise RuntimeError('All119 current sources require USER labels')
        listing.setComment(at,CodeUnit.EOL_COMMENT,row['eol_after']);COUNTS['SOURCE_EOL']+=1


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
    return dict(status='F18_GENERIC_READONLY_NATIVE_BUNDLE_V1',program_name=ROOT_FULL_PRESTATE['program_name'],function_count=ROOT_FULL_PRESTATE['function_count'],native=ROOT_FULL_PRESTATE,instruction_properties=PROPERTIES_BEFORE,label_closure=LABEL_CLOSURE_BEFORE)


def verify_prestate(pre,recapture):
    metadata_assert('complete BEFORE',pre,expected_before_bundle());verify_live_namespaces_and_name_collisions()
    if recapture:capture_before_inventory();metadata_assert('same Program complete BEFORE',runtime_capture(),pre)


def expected_post_bundle(current):
    observed=all_states(current['native']);bindings={};reserved=ALL_BEFORE_IDS|set(FROZEN_ODD_IDS)
    for address,name in NEW_USER_LABELS.items():
        value=int(address,16);symbol=observed[value]['primary_symbol'];identity=symbol['id']
        if not strict_integer(identity) or not 0<identity<2**63 or identity in reserved:raise RuntimeError('New USER identity '+address)
        token='DYNAMIC_USER_ID:'+name;bindings[token]=identity
        metadata_assert('whole new USER '+address,symbol,bind_dynamic(AFTER_STATES[value]['primary_symbol'],{token:identity}))
    if len(bindings)!=124 or len(set(bindings.values()))!=124:raise RuntimeError('Distinct124 new USER identities')
    result=expected_before_bundle();result.update(native=NATIVE_AFTER,instruction_properties=PROPERTY_AFTER,label_closure=LABEL_CLOSURE_AFTER)
    return bind_dynamic(result,bindings)


def verify_post(pre):
    current=runtime_capture()
    observation_name='f18-seg7-'+MODE+'-complete-post-'+EVIDENCE_VERSION+'.json'
    # Retain complete actual observation even if a later model/count check
    # rejects it. O_EXCL never replaces a previous observation.
    atomic_write_claim(observation_name,current)
    metadata_assert('complete POST',current,expected_post_bundle(current))
    if MODE in ('apply','fullrollback'):metadata_assert('exact action counts',COUNTS,EXPECTED_COUNTS)
    return current


def verify_plan(plan,prestate_hash):
    if plan.get('status')!='F18_SEG7_PLAN_FROZEN':raise RuntimeError('Frozen runtime plan required')
    required=dict(static_generation=1,runtime_evidence_version=EVIDENCE_VERSION,script_sha256=file_hash(getSourceFile().getAbsolutePath()),prestate_sha256=prestate_hash,source_snapshot_manifest=SNAPSHOT_NAME,source_snapshot_sha256=file_hash(os.path.join(RUN,SNAPSHOT_NAME)),fresh_proof_sha256=file_hash(os.path.join(RUN,FRESH_PROOF_NAME)),counts=EXPECTED_COUNTS,analysis_freeze_sha256=ANALYSIS_FREEZE_SHA256,analysis_review_sha256=ANALYSIS_REVIEW_SHA256)
    metadata_assert('exact runtime plan',plan,dict(required,status='F18_SEG7_PLAN_FROZEN'))
    proof=read_json(FRESH_PROOF_NAME)
    if proof.get('status')!='PASS' or proof.get('fresh_sha256')!=prestate_hash or proof.get('script_sha256')!=required['script_sha256']:raise RuntimeError('Fresh proof binding')

def receipt_bindings(save_authorization=None):
    result=dict(script_sha256=file_hash(getSourceFile().getAbsolutePath()),plan_sha256=file_hash(os.path.join(RUN,PLAN_NAME)),
        fresh_sha256=file_hash(os.path.join(RUN,PRESTATE_NAME)),fresh_proof_sha256=file_hash(os.path.join(RUN,FRESH_PROOF_NAME)),
        source_snapshot_sha256=file_hash(os.path.join(RUN,SNAPSHOT_NAME)),
        freeze_sha256=BINDING['firststage']['sha256'],
        review_sha256=BINDING['review_md']['sha256'])
    if save_authorization is not None:
        result.update(save_authorization['bindings']);result.update(grant_sha256=save_authorization['grant_sha256'],gate_nonce=save_authorization['gate_nonce'],claim_sha256=save_authorization['claim_sha256'])
    return result

verify_inputs()
if MODE == 'prestate':
    capture_before_inventory()
    result = runtime_capture()
    verify_prestate(result, False)
    write_json(PRESTATE_NAME, result)
    print('STATUS: OK PRESTATE native544 slots26968 allstates26997 props56456 Tiny44026 seeds26969 CURRENT_F18_SEG7_BEFORE_V1')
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
    write_json('f18-seg7-dry-%s.json' % EVIDENCE_VERSION, payload)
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
        tx = currentProgram.startTransaction('F18-Seg-7 approved materialization')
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
        write_json('f18-seg7-%s-%s.json' % (MODE, EVIDENCE_VERSION), payload)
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
        write_json('f18-seg7-%s-failure-%s.json' % (MODE, EVIDENCE_VERSION),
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
    write_json('f18-seg7-persisted-check-%s.json' % EVIDENCE_VERSION, payload)
    print('STATUS: OK CHECK FAIL=0')




