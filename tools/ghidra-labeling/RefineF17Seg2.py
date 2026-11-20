# -*- coding: ascii -*-
#@runtime Jython
#@category Ygo-ex2006.Refine
# F17-Seg2 approved labels/equates/comments/renames only; no R4/R7/type/body/ABI/override. Root controls every native invocation.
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
EVIDENCE_VERSION='v2'
PLAN_NAME='f17-seg2-plan-v2.json'
PRESTATE_NAME='f17-seg2-fresh-full-prestate-v2.json'
SNAPSHOT_NAME='f17-seg2-source-snapshot-preapply-v2.json'
FRESH_PROOF_NAME='f17-seg2-fresh-canonical-proof-v2.json'
AUTH_CONTRACT_NAME='f17-seg2-once-save-contract-v1.json'
GRANT_NAME='root-f17-seg2-implementation-gate.json'
ROOT_ATTEMPT_NAME='f17-seg2-apply-once-v2.json'
SCRIPT_CLAIM_NAME='f17-seg2-script-apply-claim-v2.json'
APPLY_RECEIPT_NAME='f17-seg2-apply-v2.json'
PHASE1A_MANIFEST_NAME='f17-seg2-phase1a-manifest-v2.json'
PHASE1_MANIFEST_NAME='f17-seg2-phase1-manifest-v2.json'
PHASE1_AUDIT_NAME='f17-seg2-phase1-static-review-v2.json'
FAILS=[]
is_lower_hex64=lambda value:isinstance(value,basestring) and len(value)==64 and re.match(r'^[0-9a-f]{64}$',value) is not None


INPUT_HASHES = {'doc/dev/refine/F17-Seg-2.plates.md': '2a684dc030a843d1b4271cb7e5cd42fcacf5d012cb20f5085bb3e81010038363', 'doc/dev/refine/F17-Seg-2.proposal.md': '5ad69cfdc13c9da02d5a211985f23b2fbf1403f504e069563cba22d0a60992c2', 'doc/dev/refine/F17-Seg-2.review.md': '0e4753f97dfe0c274f538207fdc26ec60744a32166738c5795e8ba786fa7d6ef', 'doc/dev/refine/F17-Seg-2.slots.md': '163d1667b39ede19b4c0fbc597aecf2e0ec8677d01cd6d0241366293ee9daa23', 'output/refine-run-20261120-f17/empty-input-v1.json': '37517e5f3dc66819f61f5a7bb8ace1921282415f10551d2defa5c3eb0985b570', 'output/refine-run-20261120-f17/f17-seg1-source-landing-pins-v2.json': 'a9826acfce17df25827b01ab99a976a5b0409bd53c42bd0a42f438d8c7434b9b', 'output/refine-run-20261120-f17/f17-seg2-R5-full-comment-scan-final-v1.json': '37754e19d73075bc4f8720b70cf8297cd36dd0f21d25fd320c8302511b4527a6', 'output/refine-run-20261120-f17/f17-seg2-ROM-target-refscan-final-v1.json': '1a157e9529238b0edf40644cb2d880ee86ff958b35d3275dc5b3515032a00bfb', 'output/refine-run-20261120-f17/f17-seg2-candidates-delta-manifest-v2.json': '9e987c9bb080e6f56864f67903d6a1f854569aff041b4ab19d453a477c11de8c', 'output/refine-run-20261120-f17/f17-seg2-candidates-partial-manifest-v1.json': 'c065982444786e7abdb13167d112a6616e4cef2073c1c8e97662dc9ca7786766', 'output/refine-run-20261120-f17/f17-seg2-collector-static-partial-final-v1.json': '352bb6c65379ad06004f06bb02825f355e50e34e2616199a19252397843d5e88', 'output/refine-run-20261120-f17/f17-seg2-equates-input-partial-v1.json': '7b309c468f1a0dd243da1878e8785e810398fc1494fc1b0d15ef968903726c52', 'output/refine-run-20261120-f17/f17-seg2-existing-constant-evaluation-partial-v1.json': 'ef687be222cbcf6cd89d61eae3d08fd27bc7737bb7351285927dd539a7f95c66', 'output/refine-run-20261120-f17/f17-seg2-expanded-equates-input-partial-v1.json': '6ef481e3476bbba0f8190b34fc548cd5c891c827cb6964e7614496ad6a0712b7', 'output/refine-run-20261120-f17/f17-seg2-expanded-equates-input-partial-v2.json': '83a2112158596c3ac93426f327b945a12fc86a534dfd050b0d0333e96c09a537', 'output/refine-run-20261120-f17/f17-seg2-expanded-functions-input-partial-v1.json': 'bb5ed0596c3edf375d22175cb5e1db572752a9a39eed95d47cb5419d49aebcd1', 'output/refine-run-20261120-f17/f17-seg2-expanded-native-input-partial-v1.json': 'bd0a695368d472d34d3eb5f0301a9a2902f805b787ffbc02a0040662576a0705', 'output/refine-run-20261120-f17/f17-seg2-expanded-slots-input-partial-v1.json': '60130651d59dd5cf63f17e8625bc9206a5c43780387ad46865e177ab77884531', 'output/refine-run-20261120-f17/f17-seg2-expanded-source_owner_PCs-input-partial-v1.json': '24270812641c8bfb7a425364188c9720de01133a3cd5f4afd184f739354c771b', 'output/refine-run-20261120-f17/f17-seg2-expanded-words-input-partial-v1.json': '06bb1ef1eda856bbc8a172e1b8c12c4e7780f6a934c92e29f3d51a000391b2b4', 'output/refine-run-20261120-f17/f17-seg2-expected-closure-model-v1.json': '5bd7e791973e2d15b62fd71ac65a5941b63e8fe05557242c111c276cb8f6be11', 'output/refine-run-20261120-f17/f17-seg2-expected-native-model-v1.json': 'fe6d3310e9310c5dca2f02fb905f99401821e1a2309138c7a3cd4a928d2815d7', 'output/refine-run-20261120-f17/f17-seg2-expected-properties-model-v1.json': '4a8e1ad7712b95b53e6d85df98b84ca932479b36c4aee522ba69c2bffc5b68c1', 'output/refine-run-20261120-f17/f17-seg2-full-main-input-partial-v1.json': '2808552928eb80e41fbdce11b29492fc0a16b9a33dd368d5ce5afb84c223ca11', 'output/refine-run-20261120-f17/f17-seg2-full-main-input-partial-v2.json': '990b3fab775ad279d1f43382624df007be262c391df34e38d7367efb243c26e5', 'output/refine-run-20261120-f17/f17-seg2-full-properties-input-partial-v1.json': '314c43b32032903bc70e95058bb826c1e6e201f2e9f15d5fc7bba3025a16d1c4', 'output/refine-run-20261120-f17/f17-seg2-full-scope-partial-manifest-v1.json': 'a523eaaa0fe6dfe4bf2c93923dbecd3c4d4f25eba13d46095bb1ac85e33ceba5', 'output/refine-run-20261120-f17/f17-seg2-full-typed-closure-input-partial-v1.json': '6d70c97ce6953b6707e87f1887e4f4d1088284032e2b91de7e69d3e57028c8b8', 'output/refine-run-20261120-f17/f17-seg2-functions-input-partial-v1.json': '745afd544a15372da654a5fd26d22c9fc09bdee1b7eb637e10ac52c7fc1b9d40', 'output/refine-run-20261120-f17/f17-seg2-gas-projections-v1.json': 'b5ac3cdd0003555640a6d5fe57d9cb6b9be37503798fd0148da33e466551fb02', 'output/refine-run-20261120-f17/f17-seg2-initial-native-query-partial-v1.json': '229f92718eba3b50ed825d7faf2c2df10f96759ac7fef0ae49d8ee869fe729a2', 'output/refine-run-20261120-f17/f17-seg2-mode-b-inputs-v2.json': '9af60f85db33de1a13ac8b9667cadf9d0288f8266f6874347ce9a36ce4f93dbb', 'output/refine-run-20261120-f17/f17-seg2-model-inputs-v1.json': 'd2e27e13e3880e3d5397c9629ba2b0b2b9fb6e3c0852619368d91ff6d4d3c778', 'output/refine-run-20261120-f17/f17-seg2-model-partial-final-v1.json': '199bf77f22a31f459cbbe1aacc359eb4b37e52e4fefbb0fdcc63262f575c48cc', 'output/refine-run-20261120-f17/f17-seg2-once-save-contract-v1.json': 'baf91ad2b3dd46177f4ea04866a69f44ebe636b544871e8487675bfa6f80716b', 'output/refine-run-20261120-f17/f17-seg2-plates-static-final-v2.json': 'a13500fe751f1ee66d62c45e4ee5f4834a9654ffce22c7ecd4ba08ca042e09b5', 'output/refine-run-20261120-f17/f17-seg2-post-model-v1.py': '2bce83d8492642e9e28ca81461a115c6f867e073d253966f72ff38ea1984f490', 'output/refine-run-20261120-f17/f17-seg2-r8-contact-sheet-partial-v1.png': '4d87147b31699efa4b01eaf5ed45cc70faba27e98800af7ff0a16d220d1ce8b9', 'output/refine-run-20261120-f17/f17-seg2-r8-evidence-partial-v1.json': '45b12f33efec951240479a3ce658f335b6b55026d9a62b9af8e77ce6dfc71dac', 'output/refine-run-20261120-f17/f17-seg2-registry-plan-v1.json': 'e32b770c15acf351c34888425dc080ac4537a9a8485978c54ac874c0c2c09f50', 'output/refine-run-20261120-f17/f17-seg2-semantic-candidates-partial-v1.json': '65bb60e33076b02774004a64b7bc6ba887285a8717b5bc5a7c02a45a952a654c', 'output/refine-run-20261120-f17/f17-seg2-semantic-candidates-partial-v2.json': 'e56f34be953111aab363c4958fd349f5fd10714671438858296a3b96785cb184', 'output/refine-run-20261120-f17/f17-seg2-semantic-firststage-final-v2.json': '747a2cb716a2fdc78c85ad68d4ca814ed5004c1ac227fe6b35ca51319b2e8329', 'output/refine-run-20261120-f17/f17-seg2-semantic-primitives-v2.json': 'da70eb5e33b9bdc1b47320afa65794bce3b7cc06ae3008de98bb8769e4dc6dee', 'output/refine-run-20261120-f17/f17-seg2-semantic-review-final-v1.json': '9bbf2bf46e0c03d8f2881709847d3c0b0bca2dd2b2924ef45f7b0f82270b1dcf', 'output/refine-run-20261120-f17/f17-seg2-slots-input-partial-v1.json': 'cfbc4014d62d1aee82078009be86c27f653ffa05fe21334dbe54ca13d63ee2fe', 'output/refine-run-20261120-f17/f17-seg2-source-landing-run-v1.ps1': '4cbf452454ab783a36743e94435f1a084ccfbd6d22b4de1a553ab3c50c0d8a1d', 'output/refine-run-20261120-f17/f17-seg2-source-landing-tools-v1.py': '9f26278e15997f0c0daddd2174c0aab01f72fd8ce9cfedda3fe278e6bc467791', 'output/refine-run-20261120-f17/f17-seg2-source-owner-PCs-input-partial-v1.json': '1806cd7a3833b7d4bb139c58d3c14b73182235ef5ec2ad92a5778c68541b4b58', 'output/refine-run-20261120-f17/f17-seg2-source-plan-core-partial-v2.json': '1aad7dede101bfc2f3b78b70ed2bb31474615d7beabbb8f0687fb0a8f2a82079', 'output/refine-run-20261120-f17/f17-seg2-source-plan-input-archive-v1/dto-adapter-source.immutable.txt': '5472177d1856c01db0f2b1fd6cce08bd9e0fb69d289bdb725ad053b3b42da768', 'output/refine-run-20261120-f17/f17-seg2-source-plan-input-archive-v1/inherited-pins267.immutable.json': 'a9826acfce17df25827b01ab99a976a5b0409bd53c42bd0a42f438d8c7434b9b', 'output/refine-run-20261120-f17/f17-seg2-source-plan-input-archive-v1/manifest.json': 'b55843c02613d5beec5e279a75d71463523a8aa532dc283834dbb88f5737146b', 'output/refine-run-20261120-f17/f17-seg2-source-plan-partial-final-v1.json': 'aa6bdca80fccdc5dff78bcdba39c468d2ecb82641d59330c4849ab8b8274672f', 'output/refine-run-20261120-f17/f17-seg2-source-plan-selfcheck-v1.json': '9a27ef15d63147b1892d8618b1b3c303f68bf9675eb63b7cbbdf3c118ce60397', 'output/refine-run-20261120-f17/f17-seg2-source-plan-subset-review-v1.json': 'd116ecbcb948f6a92c1216a1fb2ae0eb43ce7c0f2e7445b6b134938dad551036', 'output/refine-run-20261120-f17/f17-seg2-source-scope-plan-v1.json': '6513af18846116268cc0bfa544b8066491f708100b1891dac47563807f42dfe3', 'output/refine-run-20261120-f17/f17-seg2-static-inventory-partial-v1.json': '9b4a1b161245c3ff7781975c0c67e60feb6e2697a1a651d19159c0f937040ab7', 'output/refine-run-20261120-f17/f17-seg2-structured-source-copies-final-v1.json': '7fba5e1ca71b6da3593bcff6d4cff0f9ec5b8af28dde94a30d39b021aad0e464', 'output/refine-run-20261120-f17/f17-seg2-word-targets-static-final-v2.json': 'c010b33d540ed83bb5e1a88993e8458f88391157ef2c2e07857d2556d3451540', 'output/refine-run-20261120-f17/f17-seg2-words-input-partial-v1.json': '06bb1ef1eda856bbc8a172e1b8c12c4e7780f6a934c92e29f3d51a000391b2b4', 'output/refine-run-20261120-f17/root-f17-seg1-native-after-v1.json': '7df6affb77b9eaefa5fc1b7c4a7ec92640172ba66d87fd90bc0b4f861ee51d93', 'output/refine-run-20261120-f17/root-f17-seg1-typed-label-closure-after-v1.json': '3c096664a54019667f7f2f73e644347434fbd71d3037d2ad58d85e05cf788d57', 'output/refine-run-20261120-f17/root-f17-seg2-preexisting-newlines-and-inventories-v1.json': '1d96385dab8f8495caced13ac0a7d9fd7cef0b9ddd70de07066182d8801da019', 'output/refine-run-20261120-f17/root-seg2-baseline-final-v1.json': '1c1b389ab567008867469cd03791fb5d9c1d32f6da05ccfb9cf5368af4805640', 'output/refine-run-20261120-f17/root-seg2-custody-final-v2.json': '954a9fbcab2f0c81e0c126642b6925a819716a637a371dcca519a9cd382f1051', 'output/refine-run-20261120-f17/root-seg2-db-backup-v1.json': '10a0ea0cd2ea3c175129329e8e72230d3d4c947e32caad23f8084abbca003106', 'output/refine-run-20261120-f17/root-seg2-expanded-native-final-v1.json': 'cec2cc24efee38ff6560328116d85a52cefcbc30bdc780954aab2472ad788313', 'output/refine-run-20261120-f17/root-seg2-expanded-native-v1.json': '7843c9d898a91eeb6101c139af6f2562b405af3da193593146035763df712e8f', 'output/refine-run-20261120-f17/root-seg2-expanded-native-v1.json.db-gate.json': 'aa60665a21c5b3cdfa0d748ddf01c3ac194a0dcf712d6392b09b38497680bccf', 'output/refine-run-20261120-f17/root-seg2-expanded-query-batch-v1.json': 'f3ccbfca9467de2274370c0a24a450c202f724f20cb5d149b22b251157e1361f', 'output/refine-run-20261120-f17/root-seg2-expanded-source-owners-v1.json': '0882af666839e933c8639ced0395b86569a63624b6393a710599a4c95ff1c71a', 'output/refine-run-20261120-f17/root-seg2-expanded-source-owners-v1.json.db-gate.json': 'aa60665a21c5b3cdfa0d748ddf01c3ac194a0dcf712d6392b09b38497680bccf', 'output/refine-run-20261120-f17/root-seg2-full-before-final-v1.json': 'cc0ef91f1f0ba58022adf1b7c5bc8e2472f8e0b628eac397bec076cd693d7271', 'output/refine-run-20261120-f17/root-seg2-full-before-final-v2.json': '3a3e824f4f48ab591272f1b50038e08bbc246f15fad71c318437ee1e36e2b6f8', 'output/refine-run-20261120-f17/root-seg2-full-before-query-batch-v1.json': 'a8f0d31aefdd305e84c5c7ec7f19e3018089418b58df245c04471ed84e7fa23f', 'output/refine-run-20261120-f17/root-seg2-full-before-query-preparation-v1.json': '4ae5b80e58e997a99506c0933b6aabb9251772eca4b7fa2061aa5f65ea5019c2', 'output/refine-run-20261120-f17/root-seg2-full-closure-before-v1.json': '293b16ea6c269aa6a7ba8c34e68d38728f1e26f8a11e37bfddfdbbd7d23fa8ab', 'output/refine-run-20261120-f17/root-seg2-full-closure-before-v1.json.db-gate.json': 'c6fbc33e84fb00f9a41aee50ac3a12a86947698959dbb3771b6aef4a8c13264a', 'output/refine-run-20261120-f17/root-seg2-full-main-refresh-query-batch-v2.json': '4f282ea8095e73caa87056b168cea856ab35e88b8bb34c476c08a54f0930feba', 'output/refine-run-20261120-f17/root-seg2-full-native-before-v1.json': 'f6003ec33627621a1fd2601d7e0163602751feb71f7b594688ca3683eb8bdaf3', 'output/refine-run-20261120-f17/root-seg2-full-native-before-v1.json.db-gate.json': 'c6fbc33e84fb00f9a41aee50ac3a12a86947698959dbb3771b6aef4a8c13264a', 'output/refine-run-20261120-f17/root-seg2-full-native-before-v2.json': 'ec6a463456a3da293719bb579445c53f97004bac3acc5d4f07f002d71747dbe6', 'output/refine-run-20261120-f17/root-seg2-full-native-before-v2.json.db-gate.json': 'ae2467221c0eb685bc83240205e4cb9a82c19d916999491f60bc30c530fa670e', 'output/refine-run-20261120-f17/root-seg2-full-properties-before-v1.json': 'f4fe0a9fd19150e3939ac813258febb2c0adea01dbd39859755d27f654f2436c', 'output/refine-run-20261120-f17/root-seg2-full-properties-before-v1.json.db-gate.json': 'c6fbc33e84fb00f9a41aee50ac3a12a86947698959dbb3771b6aef4a8c13264a', 'output/refine-run-20261120-f17/root-seg2-global-dynamic-IDs-before-v1.json': 'c519924b511245806cee764a334c8cc91568b1d99bd8778dbdc44836768426d8', 'output/refine-run-20261120-f17/root-seg2-global-dynamic-IDs-before-v1.json.db-gate.json': 'db083c9129c8d554626936f27e4d20a7abafab1c4b6e60339d876d63993f931a', 'output/refine-run-20261120-f17/root-seg2-global-static-IDs-before-v1.json': '41030745ca2031af43880f965ebf5d76ca5c1d5e39c2b41db327c70e3c60e071', 'output/refine-run-20261120-f17/root-seg2-global-static-IDs-before-v1.json.db-gate.json': 'db083c9129c8d554626936f27e4d20a7abafab1c4b6e60339d876d63993f931a', 'output/refine-run-20261120-f17/root-seg2-initial-native-final-v1.json': 'e5fac018c2ec84518d2937cd465e7b4a79b5000f6c933863aca5f6c0762f0864', 'output/refine-run-20261120-f17/root-seg2-initial-native-v1.json': 'b2bbabfe34019e1978fa3f196152e23e4c2158414e1c28190715270e2c0009ef', 'output/refine-run-20261120-f17/root-seg2-initial-native-v1.json.db-gate.json': 'b82452e8c37700ae82d23a848557409808dbadb808ae4d7bdd24a67c440d6fec', 'output/refine-run-20261120-f17/root-seg2-initial-query-batch-v1.json': '5b9d05ebd35e945ea5881e358a2aaa41976cc9656bd604c6faba81bd7b3289d6', 'output/refine-run-20261120-f17/root-seg2-inventory-fixtures-gate-v1.json': '71278b01e4c1839ae30c11b2c592abc2f981a21f91eb45a7d02b34fb9d2b2be7', 'output/refine-run-20261120-f17/root-seg2-model-independent-review-v1.json': '8997583c588ac4639080524281ada328e5f2e402902f298484cdeb0af94d8d48', 'output/refine-run-20261120-f17/root-seg2-owner-and-ids-native-final-v1.json': 'ac663529a25ccaab38354b4f2090d1793297f0a26a5f42b67173f11a4be05895', 'output/refine-run-20261120-f17/root-seg2-owner-and-ids-query-batch-v1.json': '7995bfec9dbe1ff6452d06ed48e2f72f0585e0fb4262d5efa70ba80d949c0ccf', 'output/refine-run-20261120-f17/root-seg2-scope-closure-seeds-input-v1.json': '1695d566f49ee140e75e7c968ab05820b3e01fe2889e010f3973f9be77a2586c', 'output/refine-run-20261120-f17/root-seg2-scope-equates-input-v1.json': '6ef481e3476bbba0f8190b34fc548cd5c891c827cb6964e7614496ad6a0712b7', 'output/refine-run-20261120-f17/root-seg2-scope-equates-input-v2.json': '83a2112158596c3ac93426f327b945a12fc86a534dfd050b0d0333e96c09a537', 'output/refine-run-20261120-f17/root-seg2-scope-functions-input-v1.json': '6d22182ebe8fb7babcaaf70c9095787d26161708ee6ca8b77fae87e869dc77a3', 'output/refine-run-20261120-f17/root-seg2-scope-property-slots-input-v1.json': '24270812641c8bfb7a425364188c9720de01133a3cd5f4afd184f739354c771b', 'output/refine-run-20261120-f17/root-seg2-scope-slots-input-v1.json': '1695d566f49ee140e75e7c968ab05820b3e01fe2889e010f3973f9be77a2586c', 'output/refine-run-20261120-f17/root-seg2-scope-words-input-v1.json': 'ddb5d5445ff6fdf56fac015a4db688be7eb8a09b246e59e82737812b43dde646', 'output/refine-run-20261120-f17/root-seg2-source-fixtures-gate-v1.json': 'b7fd4242aac18a4c022ba77fa5bded54d113e8cfcdb24ba56b04b5d812c0741b', 'output/refine-run-20261120-f17/root-seg2-source-owners-before-v1.json': '57245fb73f754dcfd8519101ebfa06439b2d623011fbc92d31bb70c956130829', 'output/refine-run-20261120-f17/root-seg2-source-owners-before-v1.json.db-gate.json': 'db083c9129c8d554626936f27e4d20a7abafab1c4b6e60339d876d63993f931a', 'output/refine-run-20261120-f17/root-seg2-source-runner-parser-v1.json': '748160d04647f93fe1bfa9025c80cea1559b21967101f4cf7ebaa13951674cc0', 'output/refine-run-20261120-f17/root-seg2-source-support-partial-v1.json': 'ba9ce5386b5338557b8f9e96d4ad1a72732e77544b9394cfcef20df1df43fa49', 'output/refine-run-20261120-f17/root-source-baseline-f17seg2.json': 'ffa23bf70942f684f185168f9fe109aa5bb97b758bfd8e8942fa22e2db9b0bba', 'output/refine-run-20261120-f17/root_f17_seg2_custody_v1.py': 'ede5a733683d506bfb7e956cd16d279fbe5573f031a71f2ebaae036e9b1793d4', 'output/refine-run-20261120-f17/root_f17_seg2_custody_v2.py': '431a49654a029f16d85dc96afc47bb5700f714d6fc243c2a7ebb42f48a86c195', 'output/refine-run-20261120-f17/root_f17_seg2_native_collector_v1.py': 'ce1ce5f8b633bc67c69256a7ed25c5461148aabcfc3cba3b5e6c4d1d25727894', 'output/refine-run-20261120-f17/root_verify_f17_seg2_saved_v1.py': '21d27eaef4844e8bab0438ce2364d1d295246064568b8dc3038d27a41c3869ed', 'output/refine-run-20261120-f17/seg2-source249/asm/16_duelfield_zone.s': 'e3c19803fadc2b1068298d6f790ce131380a2cb8c74f7518330ec5dfcbca59ff', 'output/refine-run-20261120-f17/seg2-source249/asm/17_duelfield_pack_frame.s': '4c765e93f7095ce3e627f949861738c568e71588bdef962101b9eb358e7a4b08', 'output/refine-run-20261120-f17/seg2-source249/asm/21_font_title_scene.s': 'b9d45c06729f0a85e30d96b2a9ba732a9ee92cb6ed8755caa373b4808dda2f97', 'output/refine-run-20261120-f17/seg2-source249/doc/dev/naming-proposals.csv': 'a9c8c12bb42edbb009e91156fda57d2ab567b8e7e458bdbf3de92c8783b88432', 'output/refine-run-20261120-f17/seg2-source249/tools/ghidra-labeling/AnnotateDuelFieldZoneInfo.py': 'd474eaa47a509548d8cdd76e9088ca4062ec1caff14bfe17e52823f709612e3e', 'output/refine-run-20261120-f17/source-plan-input-archive-v1/dto-adapter-source.immutable.txt': '5472177d1856c01db0f2b1fd6cce08bd9e0fb69d289bdb725ad053b3b42da768', 'roms/2343.gba': 'f405c620da05a817a5d63f45a4707b914260fb5802fe519b1e31bf050ba8f524'}
EXPECTED_COUNTS = {'EQ_ADD': 97, 'REF_ADD': 62, 'REF_PRESERVE': 14, 'SOURCE_LABEL': 173, 'SOURCE_EOL': 173, 'TARGET_LABEL': 27, 'TARGET_USER_PRESERVE': 8, 'DATA_REF_ADD': 62, 'FUNCTION_RENAME': 14, 'PLATE': 15, 'INSTRUCTION_EOL': 4}
COLLECTOR_INPUT_NAMES = ['root-seg2-scope-functions-input-v1.json', 'root-seg2-scope-words-input-v1.json', 'root-seg2-scope-slots-input-v1.json', 'root-seg2-scope-equates-input-v2.json', 'root-seg2-scope-property-slots-input-v1.json', 'empty-input-v1.json', 'root-seg2-scope-closure-seeds-input-v1.json']
AUTH_CONTRACT_SHA256 = 'baf91ad2b3dd46177f4ea04866a69f44ebe636b544871e8487675bfa6f80716b'
ANALYSIS_FREEZE_SHA256 = '747a2cb716a2fdc78c85ad68d4ca814ed5004c1ac227fe6b35ca51319b2e8329'
ANALYSIS_REVIEW_SHA256 = '0e4753f97dfe0c274f538207fdc26ec60744a32166738c5795e8ba786fa7d6ef'
LITERAL_LABEL_POLICY = 'CREATE_GLOBAL_USER_PRIMARY; NO_EXPLICIT_SYMBOL_DELETE; PRESERVE_ALL_STATIC_SYMBOL_METADATA'

# -*- coding: ascii -*-
# F17-Seg2 callable getter-only scope. No entry point, transaction or writer.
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
    rows(function_requests, 229, 'Function requests')
    rows(word_requests, 1403, 'word requests')
    slots = rows(slot_requests, 4127, 'slot requests')
    rows(property_requests, 383, 'property requests')
    nullable = rows(nullable_property_heads, 0, 'nullable property heads')
    rows(closure_seeds, 4127, 'Tiny seeds')
    if type(segment_equates) is not list or segment_equates != ['AOB_CARD_TILE_VRAM', 'COIN_CHOICE_HEADS_ES_DELTA', 'COIN_CHOICE_TAILS_ES_DELTA', 'DEMO_CLEAR_BITS_16_9', 'DICE_CHOICE_FIRST_FACE_TILE', 'DICE_CHOICE_FIRST_RESULT_MARKER_TILE', 'DUEL_FIELD_CURSOR_STATE_OFF', 'EWRAM_BASE', 'FONT_STATE_CHOICE_ENABLE_BITS_OFF', 'FONT_STATE_CHOICE_ORDINAL_OFF', 'FONT_STATE_COIN_HEADS_TEXT_OFF', 'FONT_STATE_COMPLETED_DICE_CHOICES_OFF', 'FONT_STATE_DISPLAY_FRAME_STEP_HI_OFF', 'FONT_STATE_DISPLAY_FRAME_STEP_LO_OFF', 'FONT_STATE_DISPLAY_MASTER_PACKED_OFF', 'FONT_STATE_DISPLAY_MODE_OFF', 'FONT_STATE_DISPLAY_PHASES_PACKED_OFF', 'FONT_STATE_DISPLAY_ROW_COUNT_OFF', 'FONT_STATE_FIRST_DICE_CHOICE_OFF', 'FONT_STATE_OPTION_Y_ARRAY_OFF', 'FONT_STATE_REQUIRED_DICE_CHOICES_OFF', 'FONT_STATE_SELECTION_INDEX_CLEAR_MASK', 'FONT_STATE_SELECTION_INDEX_OFF', 'FONT_TEXT_CHOICE_ENABLE_BITS_OFF', 'FONT_TEXT_CHOICE_SELECTION_PACKED_OFF', 'FONT_TEXT_MASTER_PACKED_HI_OFF', 'FONT_TEXT_MASTER_PACKED_LO_OFF', 'FONT_TEXT_OPTION_Y_ARRAY_OFF', 'FONT_TEXT_ROW_COUNT_OFF', 'GSETTINGS_OFFSET', 'OBJ_PALRAM_SLOT_3', 'choice_cursor_obj_tile', 'coin_choice_cursor_arrow_tile', 'dice_choice_cursor_corner_tile', 'dice_choice_face_obj_tiles', 'dice_choice_face_palette', 'dice_choice_face_tile_data', 'dice_choice_first_result_marker_tiles', 'dice_choice_marker_obj_tiles', 'font_jp_base_table', 'gCoinChoiceTailsTextBuffer', 'gFontDisplayChoiceEnableBits', 'gFontDisplayChoiceSelectionPacked', 'gFontDisplayTextBuffer', 'gFontJpCtx', 'gFontState', 'gP1LifePoints', 'gPrng', 'game_str_de_0322', 'game_str_de_0323', 'game_str_en_0322', 'game_str_en_0323', 'game_str_fr_0322', 'game_str_fr_0323', 'game_str_it_0322', 'game_str_it_0323', 'game_str_ja_0322', 'game_str_ja_0323', 'phase_choice_cursor_corner_tile', 'phase_choice_icon_palette', 'phase_choice_icon_tile_data', 'phase_choice_obj_palette_ram', 'phase_choice_obj_tiles']:
        raise RuntimeError('Exact ordered63 segment-equate names required')
    if static_id_authority.get('iteration_finished') is not True or all_id_authority.get('iteration_finished') is not True or all_id_authority.get('dynamic_ID_public_getter_verified') is not True:
        raise RuntimeError('Complete native BEFORE identity enumeration required')
    statics = static_id_authority['rows']
    if type(statics) is not list or len(statics) != 37185:
        raise RuntimeError('Complete37185 static authority rows')
    static_ids = []
    previous = 0
    for row in statics:
        if type(row) is not dict or set(row) != set(('id','address','name','qualified_name','type','source','dynamic','namespace_id')) or row['dynamic'] is not False or not integer(row['id']) or row['id'] <= previous:
            raise RuntimeError('Static identity DTO/type/order')
        static_ids.append(row['id'])
        previous = row['id']
    if static_id_authority['maximum_static_id'] != 40123 or static_ids[-1] != 40123:
        raise RuntimeError('Exact maximum old static identity40123')
    observed_static = all_id_authority['static_ids']
    if type(observed_static) is not list or len(observed_static) != 37185 or any(not integer(value) for value in observed_static) or observed_static != static_ids:
        raise RuntimeError('Independent native static identity lists disagree')
    expected_counts = {'iterated':84226,'static':37185,'dynamic':47041,'function_symbols':5414}
    native_static_counts = static_id_authority['counts']
    if type(native_static_counts) is not dict or set(native_static_counts) != set(expected_counts) or any(type(native_static_counts[key]) not in (int, long) or native_static_counts[key] != expected_counts[key] for key in expected_counts):
        raise RuntimeError('Strict complete static identity counts')
    counts = all_id_authority['counts']
    if type(counts) is not dict or set(counts) != set(expected_counts) or any(type(counts[key]) not in (int, long) or counts[key] != expected_counts[key] for key in expected_counts):
        raise RuntimeError('Strict complete84226 native identity counts')
    dynamics = all_id_authority['dynamic_rows']
    if type(dynamics) is not list or len(dynamics) != 47041:
        raise RuntimeError('Complete47041 dynamic authority rows')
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
    return {'status': 'F17_SEG2_READONLY_NATIVE_BUNDLE_DRAFT', 'program_name': unicode(currentProgram.getName()),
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
            'output/refine-run-20261120-f17/f17-seg2-semantic-firststage-final-v2.json'],
        'analysis_review_sha256': INPUT_HASHES['doc/dev/refine/F17-Seg-2.review.md'],
        'canonical_sha256': file_hash(require_file(
            'root-seg2-full-native-before-v2.json',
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
        'schema': 'F17_SEG2_ROOT_ONCE_SAVE_GATE_V2',
        'status': 'ROOT_F17_SEG2_IMPLEMENTATION_GATE_PASS',
        'segment': 'F17-Seg-2',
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
            'F17_SEG2_PHASE1_%s_COMPLETE' % EVIDENCE_VERSION.upper() or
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
        'segment': 'F17-Seg-2',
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
        'segment': 'F17-Seg-2',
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
        write_json('f17-seg2-%s-failures-%s.json' % (MODE, EVIDENCE_VERSION), {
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

ROOT_FULL_PRESTATE=artifact('root-seg2-full-native-before-v2.json')
PROPERTIES_BEFORE=artifact('root-seg2-full-properties-before-v1.json')
LABEL_CLOSURE_BEFORE=artifact('root-seg2-full-closure-before-v1.json')
PRIMITIVES=artifact('f17-seg2-semantic-primitives-v2.json')
NATIVE_AFTER=artifact('f17-seg2-expected-native-model-v1.json')
PROPERTY_AFTER=artifact('f17-seg2-expected-properties-model-v1.json')
LABEL_CLOSURE_AFTER=artifact('f17-seg2-expected-closure-model-v1.json')
BINDING=artifact('f17-seg2-mode-b-inputs-v2.json')
STATIC_ID_BEFORE=artifact('root-seg2-global-static-IDs-before-v1.json')
ALL_ID_BEFORE=artifact('root-seg2-global-dynamic-IDs-before-v1.json')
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
    review=artifact('f17-seg2-semantic-review-final-v1.json')
    if review['status']!='PASS' or not strict_integer(review['finding_count'],0):raise RuntimeError('Independent semantic PASS required')
    for name in ('root-seg2-model-independent-review-v1.json','f17-seg2-source-plan-subset-review-v1.json'):
        approved=artifact(name)
        if approved['status']!='PASS' or not strict_integer(approved['finding_count'],0):raise RuntimeError('Independent frozen model/source subset PASS required')
    if (len(PRIMITIVES['words']),len(PRIMITIVES['plates']),len(PRIMITIVES['instruction_eol']),len(NEW_USER_LABELS),len(TARGET_MATERIALIZATIONS),len(SOURCE_LABEL_ADDRESSES),len(FROZEN_ODD_IDS))!=(173,15,4,200,27,173,0):raise RuntimeError('Exact approved scopes')
    literal_roles=dict((x['address'],x['name_after']) for x in PRIMITIVES['primary_changes'] if x['role']=='literal_slot_USER_primary')
    target_roles=dict((x['address'],x['name_after']) for x in PRIMITIVES['primary_changes'] if x['role']=='target_USER_primary')
    literal_policies=dict((x['address'],x['slot_label']) for x in PRIMITIVES['words'] if x['slot_label_policy']==LITERAL_LABEL_POLICY)
    target_policies=dict((x['address'],x['name']) for x in PRIMITIVES['target_plans'] if x['native_action']=='CREATE_GLOBAL_USER_PRIMARY')
    metadata_assert('exact173 literal policy and role names',literal_policies,literal_roles)
    metadata_assert('exact27 target policy and role names',target_policies,target_roles)
    if SOURCE_LABEL_ADDRESSES!=set(int(a,16) for a in literal_roles) or TARGET_MATERIALIZATIONS!=set(int(a,16) for a in target_roles):raise RuntimeError('Exact role scope sets')
    if set(literal_roles)&set(target_roles) or len(set(literal_roles)|set(target_roles))!=200:raise RuntimeError('Disjoint200 USER scope')
    if any(x['slot_label_policy']!=LITERAL_LABEL_POLICY for x in PRIMITIVES['words']):raise RuntimeError('No shared or anonymous source-label actions')
    if PRIMITIVES['R4'] or PRIMITIVES['R7'] or PRIMITIVES['section5_1'] or PRIMITIVES['signature_policy']!='DOC_ONLY; PRESERVE_COMPLETE_NATIVE_ABI_AND_BODY':raise RuntimeError('No R4/R7/type/body/ABI/override actions')
    closure=PRIMITIVES['observer_closure']
    if closure['existing_DEFAULT_unit_seeds']!=84 or closure['typed_edges_to_changed_primary']!=0 or closure['global_DEFAULT_typed_primary_derivation_count_in_complete_closure']!=0 or closure['prospective_DEFAULTs']:raise RuntimeError('All84 LABs preserved; no DEFAULT derivation or prospective odd actions')
    metadata_assert('Main full scope',ROOT_FULL_PRESTATE['counts'],dict(words=1403,extra_units=40824,functions=229,slots=4127,targets=223))
    metadata_assert('Tiny full scope',LABEL_CLOSURE_BEFORE['counts'],dict(seeds=4127,slots=18373,incoming=16206,typed_pointer_edges=2083))
    if len(ROOT_FULL_PRESTATE['segment_equates'])!=63 or len(PROPERTIES_BEFORE['rows'])!=29055 or PROPERTIES_BEFORE['input_instruction_slots']!=383:raise RuntimeError('Exact63 EQ views and complete Properties')
    for row in PRIMITIVES['words']:metadata_assert('word full BEFORE',BEFORE_STATES[int(row['address'],16)],row['before'])
    for row in PRIMITIVES['target_plans']:metadata_assert('target full BEFORE',BEFORE_STATES[int(row['address'],16)],row['before'])
    for row in PRIMITIVES['plates']:metadata_assert('plate complete Function BEFORE',BEFORE_FUNCTIONS[int(row['entry'],16)],row['before_full_function'])
    for row in PRIMITIVES['instruction_eol']:
        state=BEFORE_STATES[int(row['PC'],16)];metadata_assert('instruction complete BEFORE',state,row['before'])
        if state['instruction'] is None or state['eol']!=row['before_native_EOL']:raise RuntimeError('Actual instruction EOL authority')
    texts=[x['eol_after'] for x in PRIMITIVES['words']+PRIMITIVES['instruction_eol']]+[x['plate_after'] for x in PRIMITIVES['plates']]
    if len(texts)!=192 or any(not isinstance(x,basestring) or len(x)>500 or any(ord(c)>127 for c in x) for x in texts):raise RuntimeError('Exact192 ASCII comments at most500 chars')
    snapshot=read_json(SNAPSHOT_NAME);baseline=artifact('root-source-baseline-f17seg2.json')
    additions=set(['tools/ghidra-labeling/RefineF17Seg2.py']+['doc/dev/refine/F17-Seg-2.'+suffix for suffix in ('proposal.md','review.md','slots.md','plates.md')])
    if not strict_integer(snapshot['file_count'],254) or set(snapshot['files'])!=set(baseline['files'])|additions:raise RuntimeError('source254 exact membership')
    for relative,row in snapshot['files'].items():
        if not strict_sized_hash_row(row):raise RuntimeError('Strict sized snapshot row')
        if relative in baseline['files']:metadata_assert('source249 baseline row',row,baseline['files'][relative])
        for base,digest in [(ROOT,row['sha256']),(os.path.join(ROOT,snapshot['snapshot_directory']),row['snapshot_sha256'])]:
            path=os.path.join(base,relative)
            if os.path.getsize(path)!=row['size'] or file_hash(path)!=digest:raise RuntimeError('source254 live/copy drift '+relative)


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
    return dict(status='F17_SEG2_READONLY_NATIVE_BUNDLE_DRAFT',program_name=ROOT_FULL_PRESTATE['program_name'],function_count=ROOT_FULL_PRESTATE['function_count'],native=ROOT_FULL_PRESTATE,instruction_properties=PROPERTIES_BEFORE,label_closure=LABEL_CLOSURE_BEFORE)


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
    if len(bindings)!=200 or len(set(bindings.values()))!=200:raise RuntimeError('Distinct200 new USER identities')
    result=expected_before_bundle();result.update(native=NATIVE_AFTER,instruction_properties=PROPERTY_AFTER,label_closure=LABEL_CLOSURE_AFTER)
    return bind_dynamic(result,bindings)


def verify_post(pre):
    current=runtime_capture();metadata_assert('complete POST',current,expected_post_bundle(current))
    if MODE in ('apply','fullrollback'):metadata_assert('exact action counts',COUNTS,EXPECTED_COUNTS)
    write_json('f17-seg2-'+MODE+'-complete-post-'+EVIDENCE_VERSION+'.json',current)
    return current


def verify_plan(plan,prestate_hash):
    if plan.get('status')!='F17_SEG2_PLAN_FROZEN':raise RuntimeError('Frozen runtime plan required')
    required=dict(static_generation=2,runtime_evidence_version=EVIDENCE_VERSION,script_sha256=file_hash(getSourceFile().getAbsolutePath()),prestate_sha256=prestate_hash,source_snapshot_manifest=SNAPSHOT_NAME,source_snapshot_sha256=file_hash(os.path.join(RUN,SNAPSHOT_NAME)),fresh_proof_sha256=file_hash(os.path.join(RUN,FRESH_PROOF_NAME)),counts=EXPECTED_COUNTS,analysis_freeze_sha256=ANALYSIS_FREEZE_SHA256,analysis_review_sha256=ANALYSIS_REVIEW_SHA256)
    metadata_assert('exact runtime plan',plan,dict(required,status='F17_SEG2_PLAN_FROZEN'))
    proof=read_json(FRESH_PROOF_NAME)
    if proof.get('status')!='PASS' or proof.get('fresh_sha256')!=prestate_hash or proof.get('script_sha256')!=required['script_sha256']:raise RuntimeError('Fresh proof binding')

def receipt_bindings(save_authorization=None):
    result = {
        'script_sha256': file_hash(getSourceFile().getAbsolutePath()),
        'plan_sha256': file_hash(os.path.join(RUN, PLAN_NAME)),
        'fresh_sha256': file_hash(os.path.join(RUN, PRESTATE_NAME)),
        'fresh_proof_sha256': file_hash(os.path.join(RUN, FRESH_PROOF_NAME)),
        'source_snapshot_sha256': file_hash(os.path.join(RUN, SNAPSHOT_NAME)),
        'freeze_sha256': INPUT_HASHES['output/refine-run-20261120-f17/f17-seg2-semantic-firststage-final-v2.json'],
        'review_sha256': INPUT_HASHES['doc/dev/refine/F17-Seg-2.review.md'],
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
    print('STATUS: OK PRESTATE native229 states4127 props29055 Tiny18373')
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
    write_json('f17-seg2-dry-%s.json' % EVIDENCE_VERSION, payload)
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
        tx = currentProgram.startTransaction('F17-Seg-2 approved materialization')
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
        write_json('f17-seg2-%s-%s.json' % (MODE, EVIDENCE_VERSION), payload)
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
        write_json('f17-seg2-%s-failure-%s.json' % (MODE, EVIDENCE_VERSION),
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
    write_json('f17-seg2-persisted-check-%s.json' % EVIDENCE_VERSION, payload)
    print('STATUS: OK CHECK FAIL=0')




