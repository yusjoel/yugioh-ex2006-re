# -*- coding: ascii -*-
#@runtime Jython
#@category Ygo-ex2006.Refine
# F18-Seg9 B0 -> admitted R4 -> ordinary approved actions. Root controls every native invocation.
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
EVIDENCE_VERSION = 'v4'
PLAN_NAME = 'f18-seg9-plan-v4.json'
PRESTATE_NAME = 'f18-seg9-fresh-full-prestate-v4.json'
SNAPSHOT_NAME = 'f18-seg9-source-snapshot-preapply-v4.json'
FRESH_PROOF_NAME = 'f18-seg9-fresh-canonical-proof-v4.json'
AUTH_CONTRACT_NAME = 'f18-seg9-once-save-contract-v4.json'
GRANT_NAME = 'root-f18-seg9-implementation-gate-v4.json'
ROOT_ATTEMPT_NAME = 'f18-seg9-apply-once-v4.json'
SCRIPT_CLAIM_NAME = 'f18-seg9-script-apply-claim-v4.json'
APPLY_RECEIPT_NAME = 'f18-seg9-apply-v4.json'
PHASE1A_MANIFEST_NAME = 'f18-seg9-phase1a-manifest-v4.json'
PHASE1_MANIFEST_NAME = 'f18-seg9-phase1-manifest-v4.json'
PHASE1_AUDIT_NAME = 'f18-seg9-phase1-static-review-v4.json'
FAILS=[]
is_lower_hex64=lambda value:isinstance(value,basestring) and len(value)==64 and re.match(r'^[0-9a-f]{64}$',value) is not None


INPUT_HASHES = {'doc/dev/refine/F18-Seg-9.plates.md': '32a07603b91565e72fe04b60335b5c2e133c3ffbf04de9c84e06ef0b322377c3', 'doc/dev/refine/F18-Seg-9.proposal.md': '950513e1e495b387d88ebaed1204b64f4cea5d1192144d521ece527e3230558d', 'doc/dev/refine/F18-Seg-9.review.md': 'd241c477fa64bdd74645abbc38ab6cff0b611ce3b6c40da6cc3480bdb8e3f4fd', 'doc/dev/refine/F18-Seg-9.slots.md': '048d177e88735555e7cc818e3d9fa47ff34d81c9d2acad52f69628133cb0f9d0', 'output/refine-run-20261128-f18/RefineF18Seg8.candidate-v1.py': '17c99c38062c8ce947a4ad62b73a24eb58bd12be7b7c49b91f6273b01bf7adf1', 'output/refine-run-20261128-f18/RefineF18Seg9.candidate-v3.py': '2732b01767631a80f7088ec6855f33e8ec90b28d7c8f860ee4f878c83143ff8f', 'output/refine-run-20261128-f18/f18-seg9-NI-NF2-guard-custody3-text-review-partial-v1.json': 'bd620b4c4cf26a30b2549eeccfa0bf7c7f3d953998d79297e63a0f7cfd035cd2', 'output/refine-run-20261128-f18/f18-seg9-NI-NF3-apply-slots-integration-review-partial-v1.json': '75749a60c5d385beeea497136c4ce202e77b9ec9fe3dca5e1904a6924dbbbe85', 'output/refine-run-20261128-f18/f18-seg9-all25-source-token-survey-v2.json': '747eebb24a1a08f1261f816b01ac5f61eb37d47eba9ee975c0a6c99d3f0f5e27', 'output/refine-run-20261128-f18/f18-seg9-apply-slots-none-integration-fixtures-v1.json': '1bc5a5d73da66c8a1c088da9d8f380c1413b33d2a5057b75e0b7df99a2aeaf8b', 'output/refine-run-20261128-f18/f18-seg9-canonical-doc-template-manifest-v1.json': 'b8b737c1cd08ccc0218825c6a1a096205516a591a95e7c87aa9ca8621e0dcbf0', 'output/refine-run-20261128-f18/f18-seg9-collector-before-static-final-v1.json': '96e5b49e33cfb21d9d7f7d4a1ec2350cc5520735d8dd68babb2089ab695ee6e4', 'output/refine-run-20261128-f18/f18-seg9-collector-post-static-final-v1.json': 'd4f350bd6c8b1b8c65a907b9f7df20885a10dd33ee5aa0e6332d32fde03e6e1e', 'output/refine-run-20261128-f18/f18-seg9-complete-semantic-producer-output-v1.json': 'a16be25b4c5b45badfc2b50e9e6ba81d726754ab6eda15a5fb8cb61a461a6bf6', 'output/refine-run-20261128-f18/f18-seg9-constants-numeric-partial-v1.json': '28760722ebff2fb3bccf2c2c937d3d21e2a42e512debd645e5c2e786d20edd40', 'output/refine-run-20261128-f18/f18-seg9-expected-closure-model-v2.json': '3c58a91fdb7142fd5413fc610ae8f3e69696989e8b5b6559e038749e55f863d9', 'output/refine-run-20261128-f18/f18-seg9-expected-native-model-v2.json': '73d7f152edb794691a7f5859c2ff135e53d4a87a1c6c5c596ca8a6d1f528b49e', 'output/refine-run-20261128-f18/f18-seg9-expected-properties-model-v2.json': '86587cef38911806d27d679ad2aacc2bda648156ca40753971120d0cbc58c467', 'output/refine-run-20261128-f18/f18-seg9-external-r5-plates-partial-v2.json': 'd8a436f151311de1a8352aae0c27d9face3de08cf75c28e0702c41cf63e6f2f6', 'output/refine-run-20261128-f18/f18-seg9-full-before-final-v1.json': '15bfdc2f4e24d4cf0e2e66ffec7af9f6fa6b039e477f02fa1b292f1e6d201b6e', 'output/refine-run-20261128-f18/f18-seg9-full-model-review-v1.json': '28228cb49b9228f95461e7b12014decffb3eb97fa01868fc3d956f93a9bffc46', 'output/refine-run-20261128-f18/f18-seg9-full-scope-final-v1.json': 'de4f27d3d02fd6abf764002a2f371634e8b2caeeb3a7911c35daa26c803c4cae', 'output/refine-run-20261128-f18/f18-seg9-fullrollback-KEEP-primary-finding-review-v1.json': 'a900e0e70f4e667690126283c42d1744085017ca92bdb1989ac9800438672075', 'output/refine-run-20261128-f18/f18-seg9-fullrollback-nullable-phase-finding-review-v1.json': 'ea24bb857e2c8bd30dce59bdb3e395e4224a1a2ec90166e64aa1996f44637ec3', 'output/refine-run-20261128-f18/f18-seg9-fullrollback-observer-finding-review-v1.json': '1c36eeee5bf0726ecaea96abacabb5a6b6e80f5c91488508a3ead219e81df3bb', 'output/refine-run-20261128-f18/f18-seg9-gas-expression-plan-v1.json': 'e99ac66a501c646d19f5b874c2b5b53a53c885439b9240173c49d0a63a3557fb', 'output/refine-run-20261128-f18/f18-seg9-generation2-raw-observer-custody-text-review-partial-v1.json': 'e3b47bbf42f079b74ea26be3afd62ffb282b386a862fe7ad98353184f3d38c75', 'output/refine-run-20261128-f18/f18-seg9-mode-b-inputs-v1.json': '6024d467f0b02877573b464775c5cddda89c500c14d5744144f4f9b95af52be8', 'output/refine-run-20261128-f18/f18-seg9-mode-b-inputs-v2.json': '0fcd8f0ab5208314767ae5f20bd61fc8e174e280c141a315480cc152fd05dbd7', 'output/refine-run-20261128-f18/f18-seg9-mode-b-inputs-v3.json': '73901829e38f675981975751d2a7dbbbc4720ee92a1378b3df58e0e8bc4613d2', 'output/refine-run-20261128-f18/f18-seg9-mode-b-inputs-v4.json': '4aba8ac690b9a2c422bc951e1e97087f797e232e091ad5ec296a62cd758be527', 'output/refine-run-20261128-f18/f18-seg9-model-admission-review-v1.json': 'f15ec1d3099b71d53fa5fa9ae9ae7f17228d1fcb9466580c8287284546e2ffeb', 'output/refine-run-20261128-f18/f18-seg9-model-inputs-v2.json': 'a5f296db68278f15966882c169b9e02fc9b6a78ec670f3328bfd0598ba0883fd', 'output/refine-run-20261128-f18/f18-seg9-model-partial-final-v3.json': '7394dba1394c35213d7a88f21fc8efbd7c9d023fa5b0383a581c5c993f9b7611', 'output/refine-run-20261128-f18/f18-seg9-model-static-checks-v3.json': '699e948f37c370910024a5fb585733dd5f93ac178fd7ef808d7bd45c277aa285', 'output/refine-run-20261128-f18/f18-seg9-native-collector-after-contract-v1.json': '88f71b1e1499fe6722745b6c4f02d3a0a94ae31d830acc79dd6bd31d7b93da2b', 'output/refine-run-20261128-f18/f18-seg9-native-collector-before-contract-v1.json': '9054eb74bd4d2bbbd3ebbac35adfa8c04561ab0f45ba818621a43a0cda709e96', 'output/refine-run-20261128-f18/f18-seg9-native-collectors-preparation-v1.json': '494ea58ec9e6570ad277c2f3bc1e4265ff38bf046b6e9bf6bf917ea2685ddc33', 'output/refine-run-20261128-f18/f18-seg9-once-save-contract-v3.json': '5ddd8474f930994d6c0d5cfae94457b6ff5090606695c8849886eea97fc8e1f0', 'output/refine-run-20261128-f18/f18-seg9-once-save-contract-v4.json': 'd8be578055fb150d3242a189863317237812df3c8c4e9cd8b71c25a0c184e3fa', 'output/refine-run-20261128-f18/f18-seg9-owned-plates-partial-v2.json': '2a10d73405e9ab73804f4c2863e9cb2e83c063dbcf4c3eabb790f5bf2ad08c2d', 'output/refine-run-20261128-f18/f18-seg9-pack-scene-bg-static-v1.png': '7786cc30d3a1b309ccff08aa8fea23183e2210c9bc4b40de5afb33ab29ebf595', 'output/refine-run-20261128-f18/f18-seg9-pack-scene-tiles-static-v1.png': 'f40b92409f5d3362bf4084799b1a8b11b1852ca4fedf5a155cc1ec395a127c49', 'output/refine-run-20261128-f18/f18-seg9-post-model-v2.py': 'e714b9466529443c7cfbf79bf3526a891898f1af664469c7968d03037cb5bfa5', 'output/refine-run-20261128-f18/f18-seg9-r4-actual-observation-review-v1.json': '693baaaf28e332ec9dff093be8a4b792f424499fddf3ba3298f7856cf2703276', 'output/refine-run-20261128-f18/f18-seg9-r4-integration-boundary-fixtures-v3.json': '3b12f47ee927e3a6814ac8ebf0c2470d760b962946f369c3ca657121f724a907', 'output/refine-run-20261128-f18/f18-seg9-r4-observation-supplement-v1.json': '9ceb689f3597eadf7ef11a1d32e72b0b42af41fc89856172565f9cb5b094ce93', 'output/refine-run-20261128-f18/f18-seg9-r4-operation-evidence-partial-v1.json': '6b0e2be1a5565d440e09417aafb80884d94f0051aa588092f3aa190d16992160', 'output/refine-run-20261128-f18/f18-seg9-r4-trial-actual-post-bundle-v4.json': 'cde00b1c938f72d86947db80d95c353e7ea8a282440ec2916e9019062d187857', 'output/refine-run-20261128-f18/f18-seg9-r4-trial-actual-post-global-identities-v4.json': '65a5e022b51f0613ca70651955664626dac28500e3e61640ce27ae1508619658', 'output/refine-run-20261128-f18/f18-seg9-r4-trial-actual-post-sidecar-v4.json': '0b5026ad1e1e7878dc4e0e14584117f0dcdd40e9743c15d8d0ccb73e4db55af7', 'output/refine-run-20261128-f18/f18-seg9-r4-trial-native-failure-v4.json': 'd6666937e58f82455fe851658f01ceeb86e07186d10ab195f0fcf397d404f6b2', 'output/refine-run-20261128-f18/f18-seg9-r4-trial-restored-bundle-v4.json': '596212fdd196bb55d163cf8bf38b36337968032cc86332145bea281b989b3ae4', 'output/refine-run-20261128-f18/f18-seg9-r4-trial-restored-global-identities-v4.json': 'ed4f46bc8b5f99eca641c275826f5cc5dceede9eb4edac7c003a11c04416ec12', 'output/refine-run-20261128-f18/f18-seg9-r7-source-carve-partial-v1.json': 'f0e9abb9ca0db3ba301f6276b29e6bf3e0e0b89756940b87c537ae092ee7b1eb', 'output/refine-run-20261128-f18/f18-seg9-r8-static-resources-partial-v1.json': '97ae9277377c2dc460c9f4996d0da35ac6c125acdea3eab448be1621c62d3582', 'output/refine-run-20261128-f18/f18-seg9-readonly-scope-review-v1.json': 'eaed95cf4599f40bf434dca97070da8008b07ea6716750ff5ba2d1d33edcc7fb', 'output/refine-run-20261128-f18/f18-seg9-real-r4-epoch4-source-effects-partial-v1.json': 'e8fb343ea3c7cfc7b9c45be6806432d1ff019ccc90df3ac10171126ee3b73c44', 'output/refine-run-20261128-f18/f18-seg9-registry-actions-partial-v2.json': '7f572701a6b12280aef8d5b5e8a8cbcca8af33e65fb0712acb9ef166216510e7', 'output/refine-run-20261128-f18/f18-seg9-registry-plan-v1.json': 'a1cd2fb8b508c651907336d8c13bce596f4956cb967fd0d51fec79df17af4b24', 'output/refine-run-20261128-f18/f18-seg9-run-native-v3.ps1': '39f6953463a2c5ea3a327413b1c34ec45d196674427fa1ca9689b25d88ca2fc4', 'output/refine-run-20261128-f18/f18-seg9-run-native-v4.ps1': '0932befa372b1732b567331540c3c2b211bab9f693fc61e04ed14c0824f6d805', 'output/refine-run-20261128-f18/f18-seg9-semantic-blueprint-before-r4-v2.json': 'e276287dfdfc8dc6f96d5e515c0b117f89a287b3051c618d946e4fb7ab723afa', 'output/refine-run-20261128-f18/f18-seg9-semantic-firststage-final-v1.json': '31c89f9336999e76bf9e8134dd0a4138aae1dbd65adecfd33f612d49926efea1', 'output/refine-run-20261128-f18/f18-seg9-semantic-primitives-v1.json': '4384cf4230c4626bab0d4eac89ba748c83e22cb0ed3c3453673d1641e12313c0', 'output/refine-run-20261128-f18/f18-seg9-semantic-review-final-v2.json': '9caaba49a53aea55a602cf0ab32be6eb029021c2ea014e1dc3f64ff443f86c82', 'output/refine-run-20261128-f18/f18-seg9-source-layout-partial-v1.json': '207b491f086fe63a737e56f226ad71de21753c029764707396bda1bcc31a4828', 'output/refine-run-20261128-f18/f18-seg9-source-plan-core-partial-v1.json': 'b17adeba71cbd4fd4cff5a2ebd16f14fe9bdb5ed2d68acf64d4d61598971ab11', 'output/refine-run-20261128-f18/f18-seg9-source-plan-final-v1.json': '119d9934cdca91f1f31a4d0285f1ba95bf9cc6c3181d0d751b4c1ece79d2fcd1', 'output/refine-run-20261128-f18/f18-seg9-source-plan-review-v1.json': '44bc0f5101c87747cfe512ab527802938fd743d62ec342bde5e5a04652dec68f', 'output/refine-run-20261128-f18/f18-seg9-source-plan-selfcheck-v1.json': 'deb12cdfbcce04f7f9a818af33a2036a8d666db7fdac64878b57190117df8db3', 'output/refine-run-20261128-f18/f18-seg9-source-r4-instruction-review-partial-v1.json': '70e18bcf5f7f703c8b53c76a07ff632f0cbff27d887301cbc616f120a04e989e', 'output/refine-run-20261128-f18/f18-seg9-source-scope-plan-v1.json': '297fc17c2a6332f736216e65c971ec3966e98d1243555cd31f63572430682c7f', 'output/refine-run-20261128-f18/f18-seg9-word-actions-partial-v1.json': '13f9e1f6d7b09d4e2096d7382d7e0f438baff8d375c653ffc17de91a85e6da5f', 'output/refine-run-20261128-f18/readonly-scripts/F18Seg9InstructionPropertiesNullableAfterQueryV1.java': '5aa07609f86a7c7343a924cf98106ca6f286068d1d305079bd2a00829ef9d9d8', 'output/refine-run-20261128-f18/readonly-scripts/F18Seg9InstructionPropertiesNullableQueryV1.java': '1b10ebc0b134bde8dbb9d0385d8170087055b3241a3a10549fdbcbd527fe044b', 'output/refine-run-20261128-f18/root-f18-seg8-global-dynamic-ids-after-v1.json': '320bb620380f60c0e17b9cfc1fd1b92c029a9ed1a2c941af8dbd2b6c3a998c4d', 'output/refine-run-20261128-f18/root-f18-seg8-global-static-ids-after-v1.json': 'f50c90743a11755eab17fcd538d33b9ddf392f8d82112aa52457c7d0e1e19b5b', 'output/refine-run-20261128-f18/root-f18-seg9-full-instruction-properties-before-v1.json': '186c998e73102b3f607860b083e9c8bcf171db791865f2eaafda3720c20b5c87', 'output/refine-run-20261128-f18/root-f18-seg9-full-native-before-v1.json': 'e4280b8e50c6ebc37f36478b4e36e81d651b56940b316b905145d23de2967af8', 'output/refine-run-20261128-f18/root-f18-seg9-full-typed-label-closure-before-v1.json': 'd3eabf2f2ad84f18a0aa01519b498028530536c7809f81da0ec44f3bb795f9c9', 'output/refine-run-20261128-f18/root-preflight.json': '5abb9e5dca9e7eb19d9ab13b72e2bf7f076dbeb3190bf9ab25365aea10abea75', 'output/refine-run-20261128-f18/root-seg4-scope-equates-input-v1.json': '0964f4f95a3745e16069f3541dc5a9e1d094732d0629dbe9c398c0df8b90b3ef', 'output/refine-run-20261128-f18/root-seg9-baseline-final-v1.json': 'f71a6850c381ed3ca1e5fb6d0a2075a0c7ec58cb4919fc44c6ab0a238a72d48e', 'output/refine-run-20261128-f18/root-seg9-custody2-materialization-v1.json': '72e4d140c5ef432e294f8287343278202169f4c32a10e91e2f5625fc395b8947', 'output/refine-run-20261128-f18/root-seg9-custody3-materialization-v1.json': 'f4404e5ab2538a6bfcf1639efba5e5237ed59f484fde3f8a093a01389dd80f20', 'output/refine-run-20261128-f18/root-seg9-db-backup-v1.json': '3853b9e8a8015ce85e9789b63be63543021504ae90ae038f7155d7116b9e8460', 'output/refine-run-20261128-f18/root-seg9-independent-Java-after-getter-javac-v1.json': '4bfce862d0b00198b293842b16e5982f6ba5940d9b26da674e84d0b07f251949', 'output/refine-run-20261128-f18/root-seg9-independent-Java-after-getter-preparation-v1.json': '6bd502248aea6f28d635b88c52acaca3c40ae3ddce0c8814118ddff6fbb4dc9d', 'output/refine-run-20261128-f18/root-seg9-native-after-functions-input-v1.json': '118b1dfed91500b15d4d5d8ba3c2bbd844d389fb992185ebed4a69bdffb11da2', 'output/refine-run-20261128-f18/root-seg9-native-identity-jython-fixtures-v1.json': 'adbd644b40f435eb1ec0946b6b0161508c2d30aeb3daa35729074a965f69de5e', 'output/refine-run-20261128-f18/root-seg9-query-wrapper-after-allowlist-preparation-v1.json': '31fa0b7239e7a6b2cbc71a4d869b68ca76dfa65df08b45431ee8fe29167a92da', 'output/refine-run-20261128-f18/root-seg9-r4-trial-actual-delta-v1.json': 'a558c6e16f740aa4e6d254b6fda3f45b16482ec9ebcdea4da3b5e38d15984301', 'output/refine-run-20261128-f18/root-seg9-r4-trial-inputs-v4.json': 'a01ee855787635bc0864584dffa47b140eb77a964be19cf2884cb2ec5531b5da', 'output/refine-run-20261128-f18/root-seg9-r4-trial-physical-custody-final-v4.json': '43deda667d4529037a2a3eb8a5a26ec6d5ba3d5413d2f6c7669728c4d121c4e7', 'output/refine-run-20261128-f18/root-seg9-scope-closure-seeds-input-v1.json': '0330e29dd676092e31764a4e6abb4d5776d6a9be91625364529207f0ca14a2a2', 'output/refine-run-20261128-f18/root-seg9-scope-functions-input-v1.json': 'b4175751da683785d0c904f630912a4864269d3cf9f8b798f27e3dfbd899bedc', 'output/refine-run-20261128-f18/root-seg9-scope-nullable-property-heads-input-v1.json': '23e17866e2f6eef2404345e659260176b43464ff6729695c4ded20c7f04bd17e', 'output/refine-run-20261128-f18/root-seg9-scope-property-slots-input-v1.json': 'fb1d65fca480251dcd2a3c5ff55d7b511be36b1f902799d9de8db37373f50d99', 'output/refine-run-20261128-f18/root-seg9-scope-role-arrays-final-v1.json': 'c09692baad67cbb26e0139db3cd54a1b4a38b5908a5634f8a12b59854e390165', 'output/refine-run-20261128-f18/root-seg9-scope-slots-input-v1.json': '6b8c3972dd205a8c715aeb55427aaf28882f3cabd27d699dc6088f6fc947dd96', 'output/refine-run-20261128-f18/root-seg9-scope-words-input-v1.json': '54a5618ef4e73b067a9bec9b555128377f4deb95746446b6fad6899ec93ee4e7', 'output/refine-run-20261128-f18/root-source-baseline-f18seg9.json': 'a9c3fec8d9772362ee3a85ff1f2d56c47fb0364c87d13bccb2cd01c0415c136f', 'output/refine-run-20261128-f18/root_f18_seg8_native_collector_v1.py': '8a8c703e3b7f27af3cbdf73bea61401470f4a23aaf620c300929c3dc6803d93a', 'output/refine-run-20261128-f18/root_f18_seg9_custody_v3.py': '23c4d0471df68a01dfff0c898a227517aa5ef178284c172cd0f0e288aadf59cc', 'output/refine-run-20261128-f18/root_f18_seg9_custody_v4.py': 'ca43093652a0dd65019fae552a6567ca253c29f7016836e617a2716e910355fb', 'output/refine-run-20261128-f18/root_f18_seg9_model_runtime_v2.py.template.txt': '2e6291b3b697d62b57e69d7a33492b6588eb038b383f669ae7c3a6627dc28b0d', 'output/refine-run-20261128-f18/root_f18_seg9_native_collector_after_v1.py': '833fd40e0aced234b9c71323e8759f21a616db712b8f9e9fcce33f92441043f2', 'output/refine-run-20261128-f18/root_f18_seg9_native_collector_before_v1.py': 'aa9484772249f485a6d5152b364a36c5f4150b00380f4203d97bf26510dc9793', 'output/refine-run-20261128-f18/root_f18_seg9_native_identity_bridge_v1.py': '4e6869d95eb681fe0e4d10ada2ad4b968983a65f825af199fab99d1d874af0a2', 'output/refine-run-20261128-f18/root_f18_seg9_native_ordinary_fragments_v1.py.template.txt': 'af34cb4eb7273f8554f7abbbc73e1a1ba7cfb3f610d3ce3a6953dc347a2c75ab', 'output/refine-run-20261128-f18/root_f18_seg9_native_plates_fragment_v1.py.template.txt': '4ec8c3f75ec7ebc7dcc889866cbb4a9e5f233d96b3521862dc0bc38e37e16bb0', 'output/refine-run-20261128-f18/root_f18_seg9_native_staging_fragments_v3.py.template.txt': '3b23f3c1aafbddc77e55b44b905862ed893fd77acebcada58bf5165849b7a14d', 'output/refine-run-20261128-f18/root_f18_seg9_observed_r4_adapter_v1.py': '5a021e241a43e71f44be255d517f94cbe8a7c5293ca270defeefec50e1821d03', 'output/refine-run-20261128-f18/root_f18_seg9_projection_v2.py': '66d043a6c13de2529c181ae595f0be57e7735a1dd9ea03396217d3fbe5c0a30b', 'output/refine-run-20261128-f18/root_f18_seg9_projection_v2.py.template.txt': '66d043a6c13de2529c181ae595f0be57e7735a1dd9ea03396217d3fbe5c0a30b', 'output/refine-run-20261128-f18/root_f18_seg9_r4_trial_kernel_v5.py': '19e9456b0ac3683a7825ce6111358693d0be2c5a4853d62f5350ed286a9631b0', 'output/refine-run-20261128-f18/root_f18_seg9_raw_identity_bindings_v2.py.template.txt': 'a010b28a41f46eb4fecbbdf13e511277b0beecf8ec48bcf678e583230f0d5a8f', 'output/refine-run-20261128-f18/root_f18_seg9_require_after_capture_phase_v2.py.template.txt': 'b160ef28685b8bf324655770b5880faeb7d6b51ae1b885c07ab6feacab8c0a90', 'output/refine-run-20261128-f18/root_f18_seg9_runtime_v3.py': 'd4bf746b14df63cae7c9d448d7e4fc9e70e22917b43a3c2b7e8285beb1691e0c', 'output/refine-run-20261128-f18/root_f18_seg9_runtime_v4.py': '7c8f4a80a1c3db41036f01416d65133af6f29f1df9ef685cddcbfedd423e4d9a', 'output/refine-run-20261128-f18/root_f18_seg9_staged_model_adapter_v2.py': '1e2304ec6c3c27f9bbe75eb1b8ff7b312f8a77695d2e411ccd4ee01aba12efa4', 'output/refine-run-20261128-f18/root_f18_seg9_staged_model_adapter_v2.py.template.txt': '1e2304ec6c3c27f9bbe75eb1b8ff7b312f8a77695d2e411ccd4ee01aba12efa4', 'output/refine-run-20261128-f18/root_f18_seg9_symbol_row_none_safe_v1.py.template.txt': '2c10f5718f80e198aaa531bb308ff83a7f34f53a239f71e65f620acbccedbb97', 'output/refine-run-20261128-f18/root_materialize_f18_seg9_firststage_v2.py': '8c972c3291ae876688152e85dff7e4a75b8fabc5dd6cd10d51e922fca77a2579', 'output/refine-run-20261128-f18/root_prepare_f18_seg9_candidate_v1.py': '9add95c58d9bff46939300f19f72ef558db3536d8d865bf1c6563ffaf37447ab', 'output/refine-run-20261128-f18/root_prepare_f18_seg9_candidate_v3.py': 'bf430304212b5d428c7d74af36de3489395fdf489e2a7eb459b7baf4c52e6a0b', 'output/refine-run-20261128-f18/root_prepare_f18_seg9_candidate_v4.py': 'd9cdb244c1c745cbda25f395a66f19cb1687ae7ae3b03df35df05db8a064b502', 'output/refine-run-20261128-f18/root_prepare_f18_seg9_complete_semantics_v3.py': 'f0bac6d87a36e4ad125af499f343237f0ba6a9abf1722817b214f6110cadaa06', 'output/refine-run-20261128-f18/root_prepare_f18_seg9_native_generation4_v2.py': '602c43dc6383a3fb1aa6feb429c93202bc78039d8f7dc615db7cebcd63a174ed', 'output/refine-run-20261128-f18/root_prepare_f18_seg9_observed_r4_supplement_v1.py': 'eda85ad5fd734922e7ea4f0a8b8445605ea1defb683f7d9616c72bbbfc1146d6', 'output/refine-run-20261128-f18/root_prepare_f18_seg9_saved_java5_plan_v3.py': '46d3ff0d88aba7437d8bf10319718d61bed03032ecffadbba897b0918eee0e72', 'output/refine-run-20261128-f18/root_prepare_f18_seg9_saved_java5_plan_v4.py': '84f45ebf167645ddcd94b3115d5966387e912171404f5da900b74301d96f576f', 'output/refine-run-20261128-f18/root_prepare_f18_seg9_saved_java5_plan_v5.py': 'd6742275ff1ac4c174733b4caffead1364cae625a858f7957c3595c841ebe937', 'output/refine-run-20261128-f18/root_prepare_f18_seg9_staged_model_v2.py': 'c4d5bda2e291ce6da43f3779adcca5fbfd55490204f78ce266280f1eda8c8914', 'output/refine-run-20261128-f18/root_query_batch_f18_v9.ps1': '5696cbe0bf3601f893e3f82257ede5c37d2b03bced3fab42d72fb8e7b59b38af', 'output/refine-run-20261128-f18/root_verify_f18_seg9_saved_global_ids_v3.py': '5691499d3e360f0e4ba729afcede9a54ee697483fd1c863cd453d427eb1024de', 'output/refine-run-20261128-f18/root_verify_f18_seg9_saved_global_ids_v5.py': 'd646f43ae09b7c81be1cd6d20f5883c2b1b7767a297c6ec1e2f9a215d647dc9d', 'output/refine-run-20261128-f18/root_verify_f18_seg9_saved_v3.py': 'fc82eeb47037337ae2f873ceda6428d171b4dfa814759875a8a3189dd353d2b2', 'output/refine-run-20261128-f18/root_verify_f18_seg9_saved_v5.py': '5c61b4c9315859603f5e169547722a5f7fdbcf190186607aa03e10d935a5da83', 'roms/2343.gba': 'f405c620da05a817a5d63f45a4707b914260fb5802fe519b1e31bf050ba8f524'}
EXPECTED_COUNTS = {'EQ_ADD': 14, 'REF_ADD': 27, 'REF_PRESERVE': 37, 'SOURCE_LABEL': 67, 'SOURCE_EOL': 78, 'TARGET_LABEL': 15, 'TARGET_SHARED_SOURCE': 0, 'TARGET_USER_PRESERVE': 0, 'TARGET_DEFAULT_PRESERVE': 0, 'DATA_REF_ADD': 29, 'FUNCTION_RENAME': 14, 'PLATE': 51, 'INSTRUCTION_EOL': 0, 'EXTERNAL_REF_ADD': 2, 'EXTERNAL_EOL': 2, 'R7_DWORD': 0, 'R7_POINTER_PRESERVE': 0, 'DERIVED_NAME_CHECK': 0}
COLLECTOR_INPUT_NAMES = ['root-seg9-scope-functions-input-v1.json', 'root-seg9-scope-words-input-v1.json', 'root-seg9-scope-slots-input-v1.json', 'root-seg4-scope-equates-input-v1.json', 'root-seg9-scope-property-slots-input-v1.json', 'root-seg9-scope-nullable-property-heads-input-v1.json', 'root-seg9-scope-closure-seeds-input-v1.json']
AUTH_CONTRACT_SHA256 = 'd8be578055fb150d3242a189863317237812df3c8c4e9cd8b71c25a0c184e3fa'
ANALYSIS_FREEZE_SHA256 = '31c89f9336999e76bf9e8134dd0a4138aae1dbd65adecfd33f612d49926efea1'
ANALYSIS_REVIEW_SHA256 = 'd241c477fa64bdd74645abbc38ab6cff0b611ce3b6c40da6cc3480bdb8e3f4fd'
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
    if symbol is None:
        return None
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
            'references': refs}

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
    configure_contract({'schema': 'F18_READONLY_COLLECTOR_CONTRACT_V1',
 'module_range': ['0x080d5e84', '0x080df368'],
 'scope_counts': {'functions': 562,
                  'words': 2901,
                  'slots': 29957,
                  'equates': 178,
                  'property_slots': 25231,
                  'nullable_property_heads': 5407,
                  'closure_seeds': 29958},
 'equate_names': ['AOB_CARD_TILE_VRAM',
                  'BANLIST_PASS_BG1CNT_VAL',
                  'BG_CONTROL_PRIORITY_CLEAR_U16_MASK',
                  'BLEND_ALPHA_BOTH_FULL',
                  'CARD_DESCRIPTION_WIN0H_BOUNDS',
                  'CARD_DESCRIPTION_WININ_FLAGS',
                  'CARD_DESC_RENDER_PARAM',
                  'CARD_FRAME_PAL_SRC_ICON_A',
                  'CARD_FRAME_TILE_SRC_SPELL_B',
                  'DEMO_CLEAR_BITS_16_9',
                  'DISPCNT_BG1_CLEAR_U16_MASK',
                  'DISPCNT_OBJ_CLEAR_U32_MASK',
                  'DISPCNT_WIN0_CLEAR_MASK',
                  'DISPCNT_WIN0_WIN1_CLEAR_MASK',
                  'DISPCNT_WIN1_CLEAR_U16_MASK',
                  'DISPLAY_CTX_SLOT_DATA_MASK',
                  'DUEL_CTX_LIST_ACTION_PHASE_OFF',
                  'DUEL_CTX_LIST_AUX_ICON_SELECTIONS_OFF',
                  'DUEL_CTX_LIST_AUX_RECORDS_PREBASE_OFF',
                  'DUEL_CTX_LIST_CONTROL_2F53_OFF',
                  'DUEL_CTX_LIST_CONTROL_2F54_OFF',
                  'DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK',
                  'DUEL_CTX_LIST_DESCRIPTION_PHASE_OFF',
                  'DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF',
                  'DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF',
                  'DUEL_CTX_LIST_STEP_OFF',
                  'DUEL_CTX_LIST_STYLE_SELECTOR_PACKED_OFF',
                  'DUEL_CTX_LIST_TARGET_CODE_CLEAR_MASK',
                  'DUEL_CTX_LIST_TARGET_CONTROL_OFF',
                  'DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF',
                  'DUEL_CTX_LIST_WINDOW_SELECTION_TEST_MASK',
                  'DUEL_CTX_ZONE_STATE_OFF',
                  'DUEL_FIELD_DETAIL_CACHE_INVALID',
                  'DUEL_FIELD_MAIN_WIN_H_BOUNDS',
                  'DUEL_FIELD_PRNG_ANIM_FLAG_OFF',
                  'DUEL_FIELD_UI_EFFECT_FLAGS_OFF',
                  'EFFECT_OPTION_INDEX_U16_MASK',
                  'EWRAM_BASE',
                  'FIELD_BACKGROUND_WININ_FLAGS',
                  'FIELD_BACKGROUND_WIN_V_BOUNDS',
                  'FONT_STATE_CHOICE_ORDINAL_OFF',
                  'FONT_STATE_DIALOG_TEXT_ROWS_OFF',
                  'FONT_STATE_DISPLAY_FRAME_STEP_HI_OFF',
                  'FONT_STATE_DISPLAY_FRAME_STEP_LO_OFF',
                  'FONT_STATE_DISPLAY_MASTER_PACKED_OFF',
                  'FONT_STATE_DISPLAY_MODE_OFF',
                  'FONT_STATE_DISPLAY_PHASES_PACKED_OFF',
                  'FONT_STATE_DISPLAY_ROW_COUNT_OFF',
                  'FONT_STATE_NUMBER_CHOICE_MINIMUM_OFF',
                  'FONT_STATE_OPTION_TEXT_BUFFERS_OFF',
                  'FONT_STATE_OPTION_Y_ARRAY_OFF',
                  'FONT_STATE_SELECTED_OPTION_ROWS_OFF',
                  'FONT_STATE_SELECTION_INDEX_CLEAR_MASK',
                  'FONT_STATE_SELECTION_INDEX_OFF',
                  'FONT_STATE_ZONE_REFERENCE_CLEAR_MASK',
                  'FONT_STATE_ZONE_REFERENCE_PACKED_HI_OFF',
                  'FONT_STATE_ZONE_REFERENCE_PACKED_OFF',
                  'FONT_TEXT_MASTER_PACKED_HI_OFF',
                  'FONT_TEXT_MASTER_PACKED_LO_OFF',
                  'FONT_TEXT_OPTION_Y_ARRAY_OFF',
                  'FONT_TEXT_ROW_COUNT_OFF',
                  'GAME_STR_DETAIL_ID',
                  'GAME_STR_NO_CARDS_ID',
                  'GAME_STR_OPENED_ALL_PACKS_ID',
                  'GAME_STR_PACK_DETAILS_ID',
                  'GAME_STR_SAVING_WARNING_ID',
                  'GSETTINGS_OFFSET',
                  'MONSTER_RACE_NAME_FIRST_STRING_ID',
                  'NO_CHOICE_ES_TEXT_DELTA',
                  'NUMBER_BUFFER_FORMAT_ID_OFF',
                  'NUMBER_BUFFER_MINIMUM_OFF',
                  'NUMBER_BUFFER_SELECTION_PACKED_OFF',
                  'OAM_ATTR2_CHARNAME_MASK',
                  'OBJ_PALRAM_SLOT_3',
                  'OBJ_PALRAM_SLOT_4',
                  'OBJ_TILE_VRAM_BASE',
                  'PACK_ACTION_LABEL_TILE_DIMENSIONS',
                  'PACK_ACTION_LEFT_LABEL_PACKED_XY',
                  'PACK_ACTION_LEFT_LABEL_TILE_PALETTE',
                  'PACK_ACTION_RIGHT_LABEL_FIRST_TILE',
                  'PACK_ACTION_RIGHT_LABEL_PACKED_XY',
                  'PACK_ACTION_RIGHT_LABEL_TILE_PALETTE',
                  'PACK_ALL_LAYER_BLEND_CONTROL',
                  'PACK_AOB_CYCLE_TIMER_FROM_SCROLL_OFF',
                  'PACK_BG1CNT_INITIAL',
                  'PACK_CARD_AOB_CONTEXT_OFF',
                  'PACK_CARD_ENTRY_LIST_PTR_OFF',
                  'PACK_CARD_NAME_WIN0_VERTICAL_BOUNDS',
                  'PACK_CARD_NAME_WIN1_VERTICAL_BOUNDS',
                  'PACK_CARD_OUTLINE_FRAME_TOTAL_OFF',
                  'PACK_CARD_OUTLINE_START_X_OFF',
                  'PACK_CARD_OUTLINE_TARGET_X_OFF',
                  'PACK_CARD_OUTLINE_X_OFF',
                  'PACK_CARD_OUTLINE_Y_OFF',
                  'PACK_CARD_SAMPLE_DUPLICATE_RETRY_LIMIT',
                  'PACK_CARD_SAMPLE_ID_U16_MASK',
                  'PACK_CURRENT_RECORD_INDEX_OFF',
                  'PACK_DEAL_SHUFFLE_LAST_ITERATION',
                  'PACK_DESCRIPTOR_TABLE_PTR_OFF',
                  'PACK_INFO_BG2_CONTROL',
                  'PACK_INFO_EXCHANGE_LABEL_PACKED_XY',
                  'PACK_INFO_OK_MARKER_TILE_PALETTE',
                  'PACK_INFO_RETURN_LABEL_PACKED_XY',
                  'PACK_INFO_TOTAL_DP_BG_MAP_OFF',
                  'PACK_LIST_BG2_CONTROL',
                  'PACK_LIST_DETAIL_LABEL_LEFT_PACKED_XY',
                  'PACK_LIST_DETAIL_LABEL_LEFT_TILE_PALETTE',
                  'PACK_LIST_DETAIL_LABEL_MIDDLE_PACKED_XY',
                  'PACK_LIST_DETAIL_LABEL_MIDDLE_TILE_PALETTE',
                  'PACK_LIST_DETAIL_LABEL_RIGHT_PACKED_XY',
                  'PACK_LIST_DETAIL_LABEL_RIGHT_TILE_PALETTE',
                  'PACK_LIST_NEW_BADGE_TILE_PALETTE',
                  'PACK_LIST_OVERLAY_FROM_SCENE_OFF',
                  'PACK_LIST_PAGING_ARROW_TILE_PALETTE',
                  'PACK_LIST_R_BUTTON_PACKED_XY',
                  'PACK_LIST_SELECTED_COUNT_FIRST_OBJ_TILE',
                  'PACK_LIST_TEXT_CACHE_ENTRY_STRIDE',
                  'PACK_LIST_TEXT_CACHE_OWNED_PERCENT_OFF',
                  'PACK_LIST_TEXT_CACHE_PRICE_OFF',
                  'PACK_LIST_TEXT_CLEAR_SENTINEL',
                  'PACK_OPENED_ALL_DIALOG_DIMENSIONS',
                  'PACK_OPENING_BLEND_CONTROL',
                  'PACK_OUTLINE_OBJ_32X64_PACKED_ATTR',
                  'PACK_OVERLAY_BRIGHTEN_BLEND_CONTROL',
                  'PACK_PULSE_OBJ_TILE_PALETTE',
                  'PACK_RARITY_STREAM_END_FROM_SCENE_OFF',
                  'PACK_REVEAL_BLEND_CONTROL',
                  'PACK_REVEAL_COUNTER_FROM_SCENE_OFF',
                  'PACK_SAVING_TEXT_DIMENSIONS',
                  'PACK_SCENE_FLAGS_OFF',
                  'PACK_SCENE_RECORD_INDEX_REL_OFF',
                  'PACK_SCENE_TEXT_FLAGS_FROM_SCROLL_OFF',
                  'PACK_SCENE_TEXT_FLAGS_OFF',
                  'PACK_SCROLL_BLEND_CONTROL',
                  'PACK_SCROLL_WIN0_VERTICAL_BOUNDS',
                  'PACK_SCROLL_WIN1_VERTICAL_BOUNDS',
                  'PACK_SCROLL_WINDOW_IN_FLAGS',
                  'PLAYER_BLOCK_STRIDE',
                  'PRNG_RAND15_RESULT_MASK',
                  'TEXT_RENDER_FLAG_LAYER2',
                  'VIJA_INTRO_TILE_VRAM',
                  'YES_CHOICE_ES_TEXT_DELTA',
                  'ZONE_CARD_DETAIL_DESCRIPTOR_BASE_BITS',
                  'ZONE_CARD_LIST_EFFECT_BADGE_TILE_BASE',
                  'ZONE_CARD_LIST_ENTRY_ICON_TILE_BASE',
                  'ZONE_CARD_LIST_FIXED_MARKER_XY',
                  'ZONE_CARD_LIST_FOOTER_MAP_SIZE',
                  'ZONE_CARD_LIST_FRAME_MAP_SIZE',
                  'ZONE_CARD_LIST_NAME_FOREGROUND_GLYPH_PARAM',
                  'ZONE_CARD_LIST_NAME_OUTLINE_GLYPH_PARAM',
                  'ZONE_CARD_LIST_OVERFLOW_FILL_ATTR',
                  'ZONE_CARD_LIST_OVERFLOW_FIRST_TILE',
                  'ZONE_CARD_LIST_RECORD_MARKER_ATTR_HIGH_BITS',
                  'ZONE_CARD_LIST_SECONDARY_ARROW_TILE',
                  'ZONE_CARD_LIST_STYLE2_ICON_ATTR2',
                  'ZONE_CARD_LIST_STYLE3_ICON_ATTR2',
                  'ZONE_CARD_LIST_STYLE4_ICON_ATTR2',
                  'ZONE_CARD_LIST_STYLE5_ICON_ATTR2',
                  'ZONE_CARD_LIST_ZONE_BADGE_TILE_BASE',
                  'bg_character_block2_base',
                  'bg_character_block2_tile1_8bpp',
                  'choice_cursor_obj_tile',
                  'coin_choice_cursor_arrow_tile',
                  'duel_field_shared_obj_palette',
                  'font_jp_base_table',
                  'gEquipEffectZoneBase',
                  'gFontDialogOptionTextBuffers',
                  'gFontDisplayTextBuffer',
                  'gFontJpCtx',
                  'gFontState',
                  'gP1LifePoints',
                  'gPrng',
                  'game_str_ja',
                  'game_str_pointer_table',
                  'pack_card_info_step_callbacks',
                  'pack_dp_balance_bg_map',
                  'pack_total_dp_bg_buffer1_base',
                  'shared_obj_text_tiles_12800'],
 'global_counts': {'static': 39570,
                   'function_symbols': 5414,
                   'iterated': 84465,
                   'dynamic': 44895},
 'maximum_static_id': 42508,
 'properties_query_kind': 'ROOT_F18_SEG9_NATIVE_FUNCTION_UNION_INSTRUCTION_PROPERTIES_PRESTATE_V1',
 'tiny_query_kind': 'ROOT_F16_SEG6_COMPLETE_CODE_AND_TYPED_LABEL_CLOSURE_GETTER_ONLY_V1',
 'nullable_defined_states': [[]]})
    return _configure_scope_checked(function_requests, word_requests, slot_requests, segment_equates, property_requests, nullable_property_heads, closure_seeds, static_id_authority, all_id_authority)


# -*- coding: ascii -*-
# Jython-compatible helper fragment, no Script entry point or Program API.
import copy
try:
    (long, unicode, basestring)
except NameError:
    long, unicode, basestring = (int, str, str)


def strict_identity(value):
    return type(value) in (int, long) and 0 < value < 2 ** 63


def typed_identity_atom(value):
    if value is None:
        return ('null',)
    if type(value) is bool:
        return ('bool', value)
    if type(value) in (int, long):
        return ('integer', long(value))
    if isinstance(value, basestring):
        return ('string', unicode(value))
    if type(value) is list:
        return ('list', tuple(typed_identity_atom(x) for x in value))
    if type(value) is dict:
        return ('dict', tuple(sorted((unicode(k), typed_identity_atom(v)) for k, v in value.items())))
    raise RuntimeError('Unapproved typed identity-guard value')


def identity_path(root, path):
    value = root
    for key in path:
        if type(value) is list:
            if type(key) not in (int, long) or not 0 <= key < len(value):
                raise RuntimeError('Strict identity path list index')
        elif type(value) is dict:
            if not isinstance(key, basestring) or key not in value:
                raise RuntimeError('Strict identity path object key')
        else:
            raise RuntimeError('Identity path traversed a scalar')
        value = value[key]
    return value


def checked_identity_group(Function_id, Label_binding, expected_Label_keys,
                           original_ids, automatic_DEFAULT_ids):
    if type(Label_binding) is not dict or set(Label_binding) != set(expected_Label_keys) or len(Label_binding) != 82:
        raise RuntimeError('Exactly82 approved Label identity bindings')
    values = list(Label_binding.values())
    if not strict_identity(Function_id) or any(not strict_identity(x) for x in values):
        raise RuntimeError('Strict int/long identities required; bool is forbidden')
    if len(set(values)) != 82 or Function_id in set(values):
        raise RuntimeError('Function and Label identity categories overlap')
    protected = set(original_ids) | set(automatic_DEFAULT_ids)
    if Function_id in protected or set(values) & protected:
        raise RuntimeError('New identities overlap original or observed automatic DEFAULT IDs')


def bind_Function_token_only(expected_B1, Function_id, original_ids, automatic_DEFAULT_ids):
    # R4-intermediate comparison happens BEFORE the82 Label setters allocate IDs.
    if not strict_identity(Function_id) or Function_id in set(original_ids) | set(automatic_DEFAULT_ids):
        raise RuntimeError('Actual R4 Function identity must be strict and disjoint')
    def bind(value):
        if type(value) is dict:
            if set(value) == set(('$NEW_FUNCTION',)):
                if value['$NEW_FUNCTION'] != '080dddb0':
                    raise RuntimeError('Unknown new Function identity token')
                return long(Function_id)
            return dict((key, bind(item)) for key, item in value.items())
        if type(value) is list:
            return [bind(item) for item in value]
        if isinstance(value, basestring) and value.startswith('DYNAMIC_USER_ID:'):
            raise RuntimeError('A final Label-token tree cannot be used as pre-Label B1')
        return copy.deepcopy(value)
    return bind(expected_B1)


def bind_complete_identity_tokens(expected, Function_id, Label_binding,
                                  expected_Label_keys, original_ids, automatic_DEFAULT_ids):
    checked_identity_group(Function_id, Label_binding, expected_Label_keys,
                           original_ids, automatic_DEFAULT_ids)
    def bind(value):
        if type(value) is dict:
            if set(value) == set(('$NEW_FUNCTION',)):
                if value['$NEW_FUNCTION'] != '080dddb0':
                    raise RuntimeError('Unknown new Function identity token')
                return long(Function_id)
            return dict((key, bind(item)) for key, item in value.items())
        if type(value) is list:
            return [bind(item) for item in value]
        if isinstance(value, basestring) and value.startswith('DYNAMIC_USER_ID:'):
            if value not in Label_binding:
                raise RuntimeError('Unbound approved Label identity token')
            return long(Label_binding[value])
        return copy.deepcopy(value)
    return bind(expected)


def bind_effective_primitive_guard(raw_primitive, guard_path, guard_catalog,
                                   observed_Function_id, actual_Function_id,
                                   Label_binding, expected_Label_keys,
                                   original_ids, automatic_DEFAULT_ids):
    if Label_binding is None:
        if not strict_identity(actual_Function_id) or actual_Function_id in set(original_ids) | set(automatic_DEFAULT_ids):
            raise RuntimeError('Actual pre-Label Function identity must be strict/disjoint')
    else:
        checked_identity_group(actual_Function_id, Label_binding, expected_Label_keys,
                               original_ids, automatic_DEFAULT_ids)
    if not strict_identity(observed_Function_id):
        raise RuntimeError('The recorded Function observation identity must be strict')
    guard = copy.deepcopy(identity_path(raw_primitive, guard_path))
    if type(guard) is not dict:
        raise RuntimeError('Complete effective guard DTO required')
    for row in guard_catalog['embedded_guard_identity_paths']:
        full = row['path']
        if full[:len(guard_path)] != guard_path:
            continue
        relative = full[len(guard_path):]
        if not relative or relative[-1] not in ('id', 'target_primary_id'):
            raise RuntimeError('Proven identity-bearing primitive guard path required')
        parent = identity_path(guard, relative[:-1])
        if not strict_identity(parent[relative[-1]]) or parent[relative[-1]] != observed_Function_id:
            raise RuntimeError('Frozen primitive observation guard changed')
        witness = row['witness']
        actual_witness = dict((key, parent[key]) for key in witness)
        if typed_identity_atom(actual_witness) != typed_identity_atom(witness):
            raise RuntimeError('Function entry/type/name/source witness changed')
        parent[relative[-1]] = long(actual_Function_id)
    # recorded actual_id remains a fact in raw_primitive.  This function only
    # rebinds proven id paths inside the extracted guard; never compare allocator
    # output to that observation scalar and never replace all equal integers.
    return guard


def require_after_capture_phase(bundle, diagnostics, expected_heads, original_nullable):
    # Call ONLY after O_EXCL/fsync of raw POST/global IDs/raw identity observations.
    if not isinstance(original_nullable, (list, set)):
        raise RuntimeError('Original nullable must be the observed integer list/set')
    values = list(original_nullable)
    if len(values) != 5407 or any(not isinstance(value, (int, long)) or isinstance(value, bool)
            or value < 0x08000000 or value >= 0x0a000000 for value in values):
        raise RuntimeError('Exactly5407 strict int/long ROM nullable addresses')
    if len(set(values)) != 5407:
        raise RuntimeError('Duplicate original nullable address')
    original = set('0x%08x' % value for value in values)
    if type(expected_heads) is not list or any(not isinstance(head, basestring) for head in expected_heads):
        raise RuntimeError('Expected decoded heads require canonical address strings')
    for head in expected_heads:
        try:
            value = int(head, 16)
        except (ValueError, TypeError):
            raise RuntimeError('Invalid decoded-head address')
        if value < 0x08000000 or value >= 0x0a000000 or head != '0x%08x' % value:
            raise RuntimeError('Decoded-head address outside canonical ROM domain')
    heads = sorted(expected_heads)
    if len(heads) != 45 or len(set(heads)) != 45 or not set(heads) <= original or len(original) != 5407:
        raise RuntimeError('Exact admitted45/5407 nullable phase contract')
    if diagnostics['missing_Function_entries'] != []:
        raise RuntimeError('Missing after Function request')
    if diagnostics['actual_defined_nullable_heads'] != heads:
        raise RuntimeError('Only the45 admitted nullable heads may become defined')
    if diagnostics['actual_absent_property_requests'] != sorted(original - set(heads)):
        raise RuntimeError('All5362 other original nullable requests remain absent')
    if bundle['function_count'] != 5415 or len(bundle['native']['functions']) != 563:
        raise RuntimeError('Exact after global/observer Function counts')


def raw_post_observation(ns):
    # Trial-only raw adapter. The production collector and Java getter stay frozen.
    # Move ONLY nullable-phase acceptance after durable raw POST. No None row is made.
    addresses = set(ns['PROPERTY_REQUEST_ADDRESSES'])
    missing = []
    for value in ns['OBSERVER_FUNCTIONS']:
        fn = ns['functions'].getFunctionAt(ns['toAddr'](value))
        if fn is None:
            missing.append('0x%08x' % value)
            continue
        iterator = ns['listing'].getInstructions(fn.getBody(), True)
        while iterator.hasNext():
            addresses.add(long(iterator.next().getAddress().getOffset()))
    rows, absent, defined_nullable = [], [], []
    for value in sorted(addresses):
        instruction = ns['listing'].getInstructionAt(ns['toAddr'](value))
        if instruction is None:
            absent.append('0x%08x' % value)
            continue
        if value in ns['NULLABLE_PROPERTY_HEADS']:
            defined_nullable.append('0x%08x' % value)
        rows.append(ns['instruction_property_row'](value))
    properties = {
        'status': 'F18_MODULE_READONLY_PRESTATE_OK',
        'query_kind': ns['_F18_CONTRACT']['properties_query_kind'],
        'program_name': unicode(ns['currentProgram'].getName()),
        'function_count': int(ns['functions'].getFunctionCount()), 'rows': rows,
        'input_function_entries': ['0x%08x' % value for value in ns['OBSERVER_FUNCTIONS']],
        'input_instruction_slots': len(ns['PROPERTY_REQUEST_ADDRESSES']),
        'counts': {'instructions': len(rows)}}
    bundle = {'status': 'F18_GENERIC_READONLY_NATIVE_BUNDLE_V1',
              'program_name': unicode(ns['currentProgram'].getName()),
              'function_count': int(ns['functions'].getFunctionCount()),
              'native': ns['capture_native'](), 'instruction_properties': properties,
              'label_closure': ns['capture_label_closure']()}
    diagnostics = {'missing_Function_entries': missing,
                   'actual_absent_property_requests': absent,
                   'actual_defined_nullable_heads': defined_nullable,
                   'nullable_acceptance_deferred_until_POST_fsync': True,
                   'None_property_rows_synthesized': False}
    return bundle, diagnostics

def operation_catalog(operation):
    ranges = operation['restricted_Thumb_disassembly_ranges']
    exact('three restricted code ranges',
          [[int(r['start'], 16), int(r['end_exclusive'], 16)] for r in ranges],
          [list(item) for item in CODE_RANGES])
    heads = {}
    for item in ranges:
        for row in item['instruction_opcode_evidence']:
            value = int(row['address'], 16)
            if value in heads:
                raise RuntimeError('Duplicate approved instruction head')
            heads[value] = int(row['size'])
    code = set(value for lo, hi in CODE_RANGES for value in range(lo, hi))
    occupied = []
    for value, size in heads.items():
        if size not in (2, 4) or value & 1:
            raise RuntimeError('Strict approved Thumb instruction shape')
        occupied.extend(range(value, value + size))
    if len(heads) != 45 or len(occupied) != 98 or set(occupied) != code:
        raise RuntimeError('Exact 45 heads / 98 code bytes only')
    exact('new Function candidate',
          [int(operation['new_Function_candidate']['entry'], 16),
           int(operation['new_Function_candidate']['end_exclusive'], 16),
           operation['new_Function_candidate']['name']], list(NEW_FUNCTION))
    exact('literal pool', [int(operation['literal_pool']['address'], 16),
                          int(operation['literal_pool']['size'])], [POOL_RANGE[0], 4])
    return heads, code

def mutate_exact_r4(ns, operation, monitor):
    from java.math import BigInteger
    from ghidra.app.cmd.disassemble import DisassembleCommand
    from ghidra.program.model.address import AddressSet
    from ghidra.program.model.data import DWordDataType
    from ghidra.program.model.symbol import SourceType
    heads, code = operation_catalog(operation)
    program, to_addr = ns['currentProgram'], ns['toAddr']
    listing, functions = ns['listing'], ns['functions']
    # No clearListing/clearCodeUnits, analyzer, body inference, or ref/label setter.
    for value in sorted(code | set(range(*POOL_RANGE))):
        address = to_addr(value)
        if listing.getInstructionAt(address) is not None or listing.getDefinedDataContaining(address) is not None:
            raise RuntimeError('R4 new instruction/pool overlaps a pre-existing defined unit')
    context = program.getProgramContext()
    tmode = program.getRegister('TMode')
    if tmode is None:
        raise RuntimeError('Missing exact ARM TMode register')
    for lo, hi in CODE_RANGES:
        for value in range(lo, hi):
            current = context.getValue(tmode, to_addr(value), False)
            expected = 0 if NEW_FUNCTION[0] <= value < NEW_FUNCTION[1] else 1
            if current is None or long(current) != expected:
                raise RuntimeError('R4 exact actual BEFORE TMode')
    context.setValue(tmode, to_addr(NEW_FUNCTION[0]), to_addr(NEW_FUNCTION[1] - 1), BigInteger.ONE)
    starts, restricted = AddressSet(), AddressSet()
    for value in sorted(heads):
        starts.add(to_addr(value))
    for lo, hi in CODE_RANGES:
        restricted.add(to_addr(lo), to_addr(hi - 1))
    command = DisassembleCommand(starts, restricted, False)
    command.enableCodeAnalysis(False)
    applied = bool(command.applyTo(program, monitor))
    result = {'disassemble_return': applied, 'disassembled_ranges': []}
    iterator = command.getDisassembledAddressSet().getAddressRanges()
    while iterator.hasNext():
        item = iterator.next()
        result['disassembled_ranges'].append([long(item.getMinAddress().getOffset()),
                                             long(item.getMaxAddress().getOffset()) + 1])
    if not applied:
        raise RuntimeError('Disassembly command rejected: ' + str(command.getStatusMsg()))
    listing.createData(to_addr(POOL_RANGE[0]), DWordDataType.dataType, 4)
    body = AddressSet(to_addr(NEW_FUNCTION[0]), to_addr(NEW_FUNCTION[1] - 1))
    fn = functions.createFunction(NEW_FUNCTION[2], to_addr(NEW_FUNCTION[0]), body, SourceType.USER_DEFINED)
    if fn is None:
        raise RuntimeError('Exact four-byte Function creation returned null')
    result['new_Function_id'] = long(fn.getSymbol().getID())
    return result

def full_id_observation(ns):
    # Uses live public getters. No before/after ID maximum or allocation prediction.
    symbols = ns['symbols']
    iterator = symbols.getAllSymbols(True)
    static_rows, dynamic_rows, named_rows, ids = [], [], [], set()
    while iterator.hasNext():
        symbol = iterator.next()
        identity = long(symbol.getID())
        if type(identity) not in (int, long) or not 0 < identity < 2 ** 63 or identity in ids:
            raise RuntimeError('R4 trial invalid or repeated live symbol ID')
        ids.add(identity)
        address = symbol.getAddress()
        namespace = symbol.getParentNamespace()
        dynamic = bool(symbol.isDynamic())
        row = {'id': identity, 'address': str(address),
               'type': str(symbol.getSymbolType()), 'source': str(symbol.getSource()),
               'dynamic': dynamic, 'namespace_id': long(namespace.getID())}
        if dynamic:
            if identity != long(symbols.getDynamicSymbolID(address)):
                raise RuntimeError('R4 trial dynamic public ID disagreement')
            dynamic_rows.append(row)
        else:
            row.update(name=unicode(symbol.getName()),
                       qualified_name=unicode(symbol.getName(True)))
            static_rows.append(row)
        named = ns['symbol_row'](symbol)
        named.update(address=str(address), dynamic=dynamic)
        named_rows.append(named)
    static_rows.sort(key=lambda row: row['id'])
    dynamic_rows.sort(key=lambda row: row['id'])
    named_rows.sort(key=lambda row: row['id'])
    count = {'iterated': len(ids), 'static': len(static_rows), 'dynamic': len(dynamic_rows),
             'function_symbols': int(ns['functions'].getFunctionCount())}
    return {'schema': 'F18_SEG9_R4_LIVE_ALL_SYMBOL_IDENTITIES_AND_NAMES_V1',
            'counts': count, 'rows': static_rows, 'dynamic_rows': dynamic_rows,
            'named_symbols': named_rows, 'iteration_finished': True,
            'dynamic_ID_public_getter_verified': True}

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
        'schema': 'F18_SEG9_ROOT_ONCE_SAVE_GATE_V4',
        'status': 'ROOT_F18_SEG9_IMPLEMENTATION_GATE_PASS',
        'segment': 'F18-Seg-9',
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
            'F18_SEG9_PHASE1_%s_COMPLETE' % EVIDENCE_VERSION.upper() or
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
        'segment': 'F18-Seg-9',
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
        'segment': 'F18-Seg-9',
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
        write_json('f18-seg9-%s-failures-%s.json' % (MODE, EVIDENCE_VERSION), {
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
    if set(row['source'] for row in PRIMITIVES['external_word_linkages']) != set(('09e5e618', '09e5e61c')):
        raise RuntimeError('Only two exact external DATA/EOL actions')
    for row in PRIMITIVES['external_word_linkages']:
        value = int(row['source'], 16)
        at = toAddr(value)
        if row['source_primary_policy'] != 'VIA_APPROVED_TARGET_PLAN_AT_SAME_ADDRESS_NO_SECOND_SETTER' or row['no_extra_source_USER_setter'] is not True or row['source'] not in NEW_USER_LABELS:
            raise RuntimeError('External source USER comes from target plan exactly once')
        if (memory.getInt(at) & 0xffffffff) != int(row['target'], 16):
            raise RuntimeError('External actual ROM word')
        metadata_assert('external dtype from B1 KEEP', data_row(listing.getDefinedDataAt(at)), EFFECTIVE_BEFORE_STATES[value]['data_at'])
        primary = symbol_row(symbols.getPrimarySymbol(at))
        if primary['source'] != 'USER_DEFINED' or primary['name'] != NEW_USER_LABELS[row['source']]:
            raise RuntimeError('Already created approved target USER identity')
        ref = dict({'from': row['source'], 'to': row['target']}, operand=0, type='DATA', source='USER_DEFINED', primary=True)
        if not add_data_ref(value, ref):
            raise RuntimeError('External DATA already present')
        COUNTS['EXTERNAL_REF_ADD'] += 1
        COUNTS['DATA_REF_ADD'] += 1
        listing.setComment(at, CodeUnit.EOL_COMMENT, row['eol_after'])
        COUNTS['EXTERNAL_EOL'] += 1
        metadata_assert('external same USER primary retained', symbol_row(symbols.getPrimarySymbol(at)), primary)


def apply_r7_data():
    # R7 is source-only. DDE18 creation belongs exclusively to admitted R4.
    for row in PRIMITIVES['R7']['all_byte_and_boundary_before']:
        value = int(row['address'], 16)
        metadata_assert('R7 physical defined dtype KEEP', data_row(listing.getDefinedDataAt(toAddr(value))), EFFECTIVE_BEFORE_STATES[value]['data_at'])
        metadata_assert('R7 original outgoing ref cores KEEP', sorted_rows(exact_ref_cores(value)), sorted_rows([ref_core(ref) for ref in EFFECTIVE_BEFORE_STATES[value]['references_from']]))


def verify_live_namespaces_and_name_collisions():
    wanted = set(NEW_USER_LABELS.values()) | set(row['after_name'] for row in PRIMITIVES['FUNC_RENAME']) | set((NEW_FUNCTION[2],))
    if len(wanted) != 97:
        raise RuntimeError('82 USER +14 rename +1 new Function distinct names')
    namespace_ids = set(long(BEFORE_FUNCTIONS[int(row['address'], 16)]['symbol']['id']) for row in PRIMITIVES['FUNC_RENAME'])
    identities = set()
    iterator = symbols.getAllSymbols(True)
    while iterator.hasNext():
        item = iterator.next()
        identity = long(item.getID())
        if not strict_identity(identity) or identity in identities:
            raise RuntimeError('Complete actual BEFORE symbol ID enumeration')
        identities.add(identity)
        if unicode(item.getName()) in wanted or unicode(item.getName(True)) in wanted:
            raise RuntimeError('Actual API new-name collision')
        parent = item.getParentNamespace()
        seen = set()
        while parent is not None and parent != global_ns:
            namespace_id = long(parent.getID())
            if namespace_id in seen or namespace_id in namespace_ids:
                raise RuntimeError('Renamed Function namespace descendant or cycle')
            seen.add(namespace_id)
            parent = parent.getParentNamespace()
    if identities != ALL_BEFORE_IDS:
        raise RuntimeError('All84465 original live identities exact')
    return dict(all_old_IDs=len(identities), new_name_checks=len(wanted), namespace_descendants=0)


def actual_Function_identity(bundle):
    rows = [row for row in bundle['native']['functions']
            if row is not None and int(row['entry'], 16) == 0x080dddb0]
    if len(rows) != 1:
        raise RuntimeError('Exactly one actual observed new Function')
    fn = rows[0]
    identity = fn['symbol']['id']
    if not strict_identity(identity) or identity in ALL_BEFORE_IDS | AUTOMATIC_DEFAULT_IDS:
        raise RuntimeError('Actual Function ID must be int/long and disjoint, with no predicted allocation')
    if fn['symbol']['type'] != 'Function' or fn['symbol']['source'] != 'USER_DEFINED' or fn['name'] != NEW_FUNCTION[2]:
        raise RuntimeError('Actual new Function entry/type/source/name witness')
    return identity

def after_namespace():
    global NATIVE_AFTER_NAMESPACE
    if NATIVE_AFTER_NAMESPACE is None:
        row = BINDING['native_collectors']['after_collector']
        code = bound_native_source(row)
        ns = {'__name__': 'root_seg9_actual_after_getter_namespace'}
        exec(compile(code, row['path'], 'exec'), ns)
        after_inputs = list(COLLECTOR_INPUTS)
        after_inputs[0] = bound_record_artifact(BINDING['native_collectors']['after_functions'])
        ns['configure_scope'](*(after_inputs + [STATIC_ID_BEFORE, ALL_ID_BEFORE]))
        ns['bind_program'](currentProgram, toAddr)
        if ns['currentProgram'] is not currentProgram:
            raise RuntimeError('Before and after getters require the same Program object')
        if len(ns['OBSERVER_FUNCTIONS']) != 563 or len(OBSERVER_FUNCTIONS) != 562:
            raise RuntimeError('Exact separate562/563 getter namespaces')
        for key in ('WORD_REQUESTS', 'SLOT_REQUESTS', 'PROPERTY_REQUEST_ADDRESSES',
                    'NULLABLE_PROPERTY_HEADS', 'CLOSURE_SEEDS', 'SEGMENT_EQUATE_NAMES'):
            metadata_assert('unchanged six getter roles ' + key, ns[key], globals()[key])
        metadata_assert('after only exact leaf Function request', ns['OBSERVER_FUNCTIONS'],
                        sorted(OBSERVER_FUNCTIONS + [0x080dddb0]))
        NATIVE_AFTER_NAMESPACE = ns
    return NATIVE_AFTER_NAMESPACE

def apply_admitted_r4():
    global ACTUAL_NEW_FUNCTION_ID, EFFECTIVE_BEFORE_STATES, EFFECTIVE_BEFORE_FUNCTIONS
    ns = after_namespace()
    mutate_exact_r4(ns, R4_OPERATION, monitor)
    current, diagnostics, ids = durable_actual_stage('r4-intermediate')
    ACTUAL_NEW_FUNCTION_ID = actual_Function_identity(current)
    heads, unused_code = operation_catalog(R4_OPERATION)
    require_after_capture_phase(current, diagnostics,
        ['0x%08x' % value for value in sorted(heads)], NULLABLE_PROPERTY_HEADS)
    metadata_assert('complete actual admitted R4 intermediate', current,
                    expected_intermediate_bundle(ACTUAL_NEW_FUNCTION_ID))
    expected_ids = bound_record_artifact(OBSERVED_R4_SUPPLEMENT['actual_observations']['post_global'])
    id_paths = OBSERVED_R4_SUPPLEMENT['new_Function']['token_paths_in_globals']
    if len(id_paths) != 2:
        raise RuntimeError('Exactly two global Function identity paths')
    for row in id_paths:
        parent = identity_path(expected_ids, row['path'][:-1])
        witness = row['parent_witness']
        metadata_assert('observed global Function witness', dict((key, parent[key]) for key in witness), witness)
        if parent[row['path'][-1]] != OBSERVED_R4_SUPPLEMENT['new_Function']['actual_id']:
            raise RuntimeError('Recorded global Function identity observation changed')
        parent[row['path'][-1]] = ACTUAL_NEW_FUNCTION_ID
    for key in ('rows', 'named_symbols'):
        expected_ids[key].sort(key=lambda row: row['id'])
    metadata_assert('complete intermediate global identities and names', ids, expected_ids)
    EFFECTIVE_BEFORE_STATES = all_states(current['native'])
    EFFECTIVE_BEFORE_FUNCTIONS = dict((int(row['entry'], 16), row) for row in current['native']['functions'])
    # No runtime guard compares an allocation to the recorded observation42509.
    for i, row in enumerate(PRIMITIVES['plates']):
        expected = primitive_effective_guard(['plates', i, 'effective_before_full_function'], ACTUAL_NEW_FUNCTION_ID)
        metadata_assert('PLATE effective whole Function', EFFECTIVE_BEFORE_FUNCTIONS[int(row['entry'], 16)], expected)

def bound_native_source(row):
    if type(row) is not dict or set(row) != set(('path', 'size', 'sha256')):
        raise RuntimeError('Exact source record required')
    relative = row['path']
    if not isinstance(relative, basestring) or relative.startswith(('/', '\\')) or '\\' in relative or '..' in relative.split('/'):
        raise RuntimeError('Root-relative source path required')
    if INPUT_HASHES.get(relative) != row['sha256'] or not strict_integer(row['size']):
        raise RuntimeError('Native source record not directly hash-bound')
    path = os.path.join(ROOT, relative)
    if os.path.getsize(path) != row['size'] or file_hash(path) != row['sha256']:
        raise RuntimeError('Native source bytes changed')
    return open(path, 'rb').read()

def durable_actual_stage(suffix):
    if suffix not in ('r4-intermediate', 'complete-post', 'mutation-failure'):
        raise RuntimeError('Finite actual observation suffix required')
    ns = after_namespace()
    bundle, diagnostics = raw_post_observation(ns)
    # Full native/Properties/Tiny, all static/dynamic IDs, then partial/full83
    # identity observations are durable before nullable/model/count validation.
    prefix = 'f18-seg9-' + MODE + '-'
    atomic_write_claim(prefix + suffix + '-' + EVIDENCE_VERSION + '.json', bundle)
    identity_observation = full_id_observation(ns)
    atomic_write_claim(prefix + suffix + '-global-identities-' + EVIDENCE_VERSION + '.json', identity_observation)
    atomic_write_claim(prefix + suffix + '-identity-bindings-' + EVIDENCE_VERSION + '.json', raw_identity_bindings(bundle))
    atomic_write_claim(prefix + suffix + '-diagnostics-' + EVIDENCE_VERSION + '.json', diagnostics)
    return bundle, diagnostics, identity_observation

def expected_final_global_identities(current):
    Function_id = actual_Function_identity(current)
    states = all_states(current['native'])
    bindings = dict(('DYNAMIC_USER_ID:' + name, states[int(address, 16)]['primary_symbol']['id'])
                    for address, name in NEW_USER_LABELS.items())
    checked_identity_group(Function_id, bindings, EXPECTED_LABEL_KEYS, ALL_BEFORE_IDS, AUTOMATIC_DEFAULT_IDS)
    result = bound_record_artifact(OBSERVED_R4_SUPPLEMENT['actual_observations']['post_global'])
    for row in OBSERVED_R4_SUPPLEMENT['new_Function']['token_paths_in_globals']:
        parent = identity_path(result, row['path'][:-1])
        metadata_assert('intermediate global witness before final projection',
                        dict((key, parent[key]) for key in row['parent_witness']), row['parent_witness'])
        if parent[row['path'][-1]] != OBSERVED_R4_SUPPLEMENT['new_Function']['actual_id']:
            raise RuntimeError('Frozen observed Function ID path')
        parent[row['path'][-1]] = Function_id
    removed = set(row['effective_before']['primary_symbol']['id'] for row in PRIMITIVES['primary_changes']
                  if row['effective_before']['primary_symbol'] is not None)
    if len(removed) != 79:
        raise RuntimeError('Exactly79 admitted DEFAULT identities replaced')
    renamed = dict((BEFORE_FUNCTIONS[int(row['address'], 16)]['symbol']['id'], row['after_name'])
                   for row in PRIMITIVES['FUNC_RENAME'])
    for key in ('rows', 'dynamic_rows', 'named_symbols'):
        result[key] = [row for row in result[key] if row['id'] not in removed]
        if key != 'dynamic_rows':
            for row in result[key]:
                if row['id'] in renamed:
                    row['name'] = renamed[row['id']]
                    row['qualified_name'] = renamed[row['id']]
    for address in NEW_USER_LABELS:
        value = int(address, 16)
        primary = bind_complete_identity_tokens(AFTER_STATES[value]['primary_symbol'], Function_id,
                    bindings, EXPECTED_LABEL_KEYS, ALL_BEFORE_IDS, AUTOMATIC_DEFAULT_IDS)
        named = dict(primary, address='%08x' % value, dynamic=False)
        row = dict((key, named[key]) for key in ('id', 'address', 'type', 'source', 'dynamic', 'namespace_id', 'name', 'qualified_name'))
        result['rows'].append(row)
        result['named_symbols'].append(named)
    for key in ('rows', 'dynamic_rows', 'named_symbols'):
        result[key].sort(key=lambda row: row['id'])
    result['counts'] = dict(iterated=84473, static=39653, dynamic=44820, function_symbols=5415)
    if [len(result[key]) for key in ('rows', 'dynamic_rows', 'named_symbols')] != [39653, 44820, 84473]:
        raise RuntimeError('Exact final global row projection, no ID maximum or continuity condition')
    return result

def expected_intermediate_bundle(Function_id):
    observed = bound_record_artifact(OBSERVED_R4_SUPPLEMENT['actual_observations']['post_bundle'])
    paths = OBSERVED_R4_SUPPLEMENT['new_Function']['token_paths_in_bundle']
    if len(paths) != 12:
        raise RuntimeError('Exact twelve observed intermediate Function identity paths')
    for row in paths:
        path = row['path']
        parent = identity_path(observed, path[:-1])
        witness = row['parent_witness']
        metadata_assert('observed intermediate identity witness',
                        dict((key, parent[key]) for key in witness), witness)
        if path[-1] not in ('id', 'target_primary_id') or parent[path[-1]] != OBSERVED_R4_SUPPLEMENT['new_Function']['actual_id']:
            raise RuntimeError('Approved intermediate identity path changed')
        parent[path[-1]] = {'$NEW_FUNCTION': '080dddb0'}
    return bind_Function_token_only(observed, Function_id, ALL_BEFORE_IDS, AUTOMATIC_DEFAULT_IDS)

def primitive_effective_guard(path, Function_id):
    return bind_effective_primitive_guard(PRIMITIVES, path, BINDING['primitive_Function_guard_catalog'],
        OBSERVED_R4_SUPPLEMENT['new_Function']['actual_id'], Function_id, None,
        EXPECTED_LABEL_KEYS, ALL_BEFORE_IDS, AUTOMATIC_DEFAULT_IDS)

def raw_identity_bindings(bundle):
    # Observation only, including missing/partial identities. Validate AFTER dump.
    labels = {}
    for address in NEW_USER_LABELS:
        primary = symbols.getPrimarySymbol(toAddr(int(address, 16)))
        labels[address] = None if primary is None else symbol_row(primary)
    fn_rows = [row for row in bundle['native']['functions']
               if row is not None and int(row['entry'], 16) == 0x080dddb0]
    return dict(Function=None if len(fn_rows) != 1 else fn_rows[0]['symbol'],
                Label_primary_observations=labels, requested_Label_addresses=82,
                validation_deferred_until_durable_dump=True)


def artifact(name):
    return read_bound('output/refine-run-20261128-f18/'+name)

ROOT_FULL_PRESTATE = artifact('root-f18-seg9-full-native-before-v1.json')
PROPERTIES_BEFORE = artifact('root-f18-seg9-full-instruction-properties-before-v1.json')
LABEL_CLOSURE_BEFORE = artifact('root-f18-seg9-full-typed-label-closure-before-v1.json')
PRIMITIVES = artifact('f18-seg9-semantic-primitives-v1.json')
NATIVE_AFTER = artifact('f18-seg9-expected-native-model-v2.json')
PROPERTY_AFTER = artifact('f18-seg9-expected-properties-model-v2.json')
LABEL_CLOSURE_AFTER = artifact('f18-seg9-expected-closure-model-v2.json')
BINDING = artifact('f18-seg9-mode-b-inputs-v4.json')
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
TARGET_MATERIALIZATIONS = set([83886594, 100679712, 100727016, 164542768, 164542772, 164542776, 164544304, 165975416, 165975432, 165975448, 165975488, 165975500, 165975512, 166061592, 166061596])
COUNTS=dict((key,0) for key in EXPECTED_COUNTS)


def verify_inputs():
    for relative, digest in INPUT_HASHES.items():
        if file_hash(os.path.join(ROOT, relative)) != digest:
            raise RuntimeError('Frozen current input changed: ' + relative)
    for row in BINDING['approved_independent_reviews'].values():
        review = bound_record_artifact(row)
        if review['status'] != 'PASS' or not strict_integer(review['finding_count'], 0):
            raise RuntimeError('Actual independent PASS0 required')
    semantic = bound_record_artifact(BINDING['semantic_review'])
    stage = bound_record_artifact(BINDING['firststage'])
    if semantic['semantic_pass'] is not True or semantic['current_primitive'] != BINDING['primitives'] or stage['unique_primitive'] != BINDING['primitives']:
        raise RuntimeError('Current approved semantic/firststage/primitive lineage')
    if semantic['review'] != BINDING['review_md'] or semantic['current_firststage'] != BINDING['firststage']:
        raise RuntimeError('Current canonical review and firststage')
    if PRIMITIVES['schema'] != 'F18_SEG9_COMPLETE_SEMANTIC_PRIMITIVES_V1':
        raise RuntimeError('Exact approved complete staged primitive schema')
    if (len(PRIMITIVES['words']), len(PRIMITIVES['plates']), len(PRIMITIVES['primary_changes']), len(PRIMITIVES['FUNC_RENAME'])) != (78, 51, 82, 14):
        raise RuntimeError('Exact78word/51PLATE/82USER/14rename scopes')
    if PRIMITIVES['derived_symbol_name_updates'] or PRIMITIVES['automatic_default_symbol_creations_after'] or PRIMITIVES['instruction_eol'] or PRIMITIVES['join_plans']:
        raise RuntimeError('No ordinary derived/default/instructionEOL/join setters')
    if PRIMITIVES['signature_policy'] != 'DOC_ONLY_PRESERVE_NATIVE_ABI_BODY_HASHES_TYPES_CONTEXT_AND_UNAPPROVED_REFS':
        raise RuntimeError('Exact native ABI policy')
    metadata_assert('current original BEFORE Main counts', ROOT_FULL_PRESTATE['counts'],
                    BINDING['original_native_counts'])
    metadata_assert('current original BEFORE Tiny counts', LABEL_CLOSURE_BEFORE['counts'],
                    BINDING['original_closure_counts'])
    if len(BEFORE_FUNCTIONS) != 562 or len(BEFORE_STATES) != 29968 or len(PROPERTIES_BEFORE['rows']) != 57725:
        raise RuntimeError('Complete562Function/29968states/57725Properties BEFORE')
    if PROPERTIES_BEFORE['input_instruction_slots'] != 25231 or len(NULLABLE_PROPERTY_HEADS) != 5407:
        raise RuntimeError('Actual explicit25231/nullable5407 roles')
    slots = set(int(row['address'], 16) for row in SLOT_REQUESTS)
    seeds = set(int(row['address'], 16) for row in CLOSURE_SEEDS)
    if len(slots) != 29957 or 0x080d8d4d in slots or seeds != slots | set((0x080d8d4d,)):
        raise RuntimeError('Exact inherited extra Tiny seed, never a fabricated Main slot')
    effective = bound_record_artifact(BINDING['effective_before'])
    for key in ('canonical', 'instruction_properties_before', 'label_closure', 'roles'):
        if effective[key] != BINDING[key]:
            raise RuntimeError('Current original B0 role ' + key)
    if PRIMITIVES['bound_before'] != BINDING['effective_before'] or PRIMITIVES['full_scope'] != BINDING['full_scope'] or PRIMITIVES['roles'] != BINDING['roles']:
        raise RuntimeError('Frozen B0/Scope/Role lineage')
    if PRIMITIVES['R4']['observed_supplement'] != BINDING['observed_R4_supplement']:
        raise RuntimeError('Exact admitted R4 supplement')
    metadata_assert('whole prior17 final KEEP', NATIVE_AFTER['protected_previous_modules'], ROOT_FULL_PRESTATE['protected_previous_modules'])
    for row in PRIMITIVES['primary_changes']:
        metadata_assert('complete original primary B0', BEFORE_STATES[int(row['address'], 16)], row['before'])
    roles = Counter(row['role'] for row in PRIMITIVES['primary_changes'])
    metadata_assert('exact primary role counts', dict(roles), dict(source_USER_primary=67, target_USER_primary=15))
    original = Counter('NONE' if row['before']['primary_symbol'] is None else row['before']['primary_symbol']['source'] for row in PRIMITIVES['primary_changes'])
    intermediate = Counter('NONE' if row['effective_before']['primary_symbol'] is None else row['effective_before']['primary_symbol']['source'] for row in PRIMITIVES['primary_changes'])
    metadata_assert('B0 primary transitions', dict(original), dict(DEFAULT=75, NONE=7))
    metadata_assert('B1 primary transitions', dict(intermediate), dict(DEFAULT=79, NONE=3))
    actions = Counter()
    for row in PRIMITIVES['words']:
        value = int(row['address'], 16)
        metadata_assert('word complete original B0', BEFORE_STATES[value], row['before'])
        if (memory.getInt(toAddr(value)) & 0xffffffff) != row['value']:
            raise RuntimeError('Actual little-endian ROM word')
        actions[row['kind']] += 1
        if row['address'] == '080dde18':
            if len(row['consumer_evidence']) != 1 or row['consumer_evidence'][0]['PC'] != '080dddf2':
                raise RuntimeError('Exact newly decoded DDE18 consumer evidence')
        else:
            for consumer in row['consumer_evidence']:
                pc = int(consumer['pc'], 16)
                if consumer['slot'] != row['address'] or not BEFORE_STATES[pc]['bytes'].startswith(consumer['bytes']):
                    raise RuntimeError('Actual observed literal consumer bytes')
        if row['kind'] == 'EQ' and (row['before']['equates'] != [] or row['before']['equate_references'] != []):
            raise RuntimeError('All14 approved slot bindings are new')
    metadata_assert('exact ordinary word actions', dict(actions), dict(EQ=14, REF_ADD=27, REF_PRESERVE=37))
    if len(PRIMITIVES['target_plans']) != 15:
        raise RuntimeError('Exactly15 approved target USER creations')
    for row in PRIMITIVES['target_plans']:
        matches = [item for item in ROOT_FULL_PRESTATE['targets'] if int(item['value'], 16) == int(row['value'], 16)]
        if len(matches) != 1 or row['action'] != 'CREATE_GLOBAL_USER_PRIMARY':
            raise RuntimeError('Actual complete target wrapper and action')
        metadata_assert('target whole original wrapper', matches[0], row['before'])
    for row in PRIMITIVES['FUNC_RENAME']:
        metadata_assert('rename full original Function', BEFORE_FUNCTIONS[int(row['address'], 16)], row['before_full_function'])
    for row in PRIMITIVES['plates']:
        entry = int(row['entry'], 16)
        if row.get('original_function_absent') is True:
            if entry != 0x080dddb0 or row['before_full_function'] is not None or entry in BEFORE_FUNCTIONS:
                raise RuntimeError('Only the actual new leaf Function was originally absent')
        else:
            metadata_assert('PLATE full original Function', BEFORE_FUNCTIONS[entry], row['before_full_function'])
    for row in PRIMITIVES['R7']['all_byte_and_boundary_before']:
        metadata_assert('R7 original complete Main observation', BEFORE_STATES[int(row['address'], 16)], row['Main_before'])
    for raw in PRIMITIVES['section5_1']:
        if raw['Native_actions'] != []:
            raise RuntimeError('All16 KEEP bytes forbid native setters')
        for state in raw['all_byte_before']:
            metadata_assert('KEEP16 original full state', BEFORE_STATES[int(state['Main_before']['address'], 16)], state['Main_before'])
    texts = [row['eol_after'] for row in PRIMITIVES['words']] + [row['eol_after'] for row in PRIMITIVES['external_word_linkages']] + [row['plate_after'] for row in PRIMITIVES['plates']]
    if len(texts) != 131 or any(not isinstance(text, basestring) or len(text) > 500 or any(ord(ch) > 127 for ch in text) for text in texts):
        raise RuntimeError('Exactly131 approved ASCII comments')
    for row in PRIMITIVES['numeric_equates_native_before']:
        metadata_assert('existing complete global Equate', ROOT_FULL_PRESTATE['global_equates'][row['name']], row)
    for row in PRIMITIVES['numeric_equate_absence_before']:
        if row['contains_key'] is not False or row['name'] in ROOT_FULL_PRESTATE['global_equates']:
            raise RuntimeError('Actual full-global Equate absence')
    metadata_assert('selected Equate key set', sorted(ROOT_FULL_PRESTATE['segment_equates']), sorted(NATIVE_AFTER['segment_equates']))
    snapshot = read_json(SNAPSHOT_NAME)
    baseline = artifact('root-source-baseline-f18seg9.json')
    additions = set(['tools/ghidra-labeling/RefineF18Seg9.py'] + ['doc/dev/refine/F18-Seg-9.' + suffix for suffix in ('proposal.md', 'review.md', 'slots.md', 'plates.md')])
    if not strict_integer(snapshot['file_count'], 340) or set(snapshot['files']) != set(baseline['files']) | additions:
        raise RuntimeError('Exact source340 membership')
    for relative, row in snapshot['files'].items():
        if not strict_sized_hash_row(row):
            raise RuntimeError('Strict snapshot member')
        if relative in baseline['files']:
            metadata_assert('source335 original member', row, baseline['files'][relative])
        for base, digest in ((ROOT, row['sha256']), (os.path.join(ROOT, snapshot['snapshot_directory']), row['snapshot_sha256'])):
            path = os.path.join(base, relative)
            if os.path.getsize(path) != row['size'] or file_hash(path) != digest:
                raise RuntimeError('All340 live and immutable copies exact: ' + relative)


def ensure_user_label(value, name):
    state = EFFECTIVE_BEFORE_STATES[value]
    metadata_assert('whole effective B1 symbols before USER setter', [symbol_row(x) for x in symbols.getSymbols(toAddr(value))], state['symbols'])
    before = state['symbols']
    singleton = len(before) == 1 and before[0]['source'] == 'DEFAULT' and state['symbol_count'] == 1 and state['primary_symbol'] == before[0]
    empty = not before and state['symbol_count'] == 0 and state['primary_symbol'] is None
    if not (singleton or empty) or value not in set(int(address, 16) for address in NEW_USER_LABELS):
        raise RuntimeError('Exactly79 effective DEFAULT replacements and3 EMPTY USER creations')
    symbol = symbols.createLabel(toAddr(value), name, global_ns, SourceType.USER_DEFINED)
    symbol.setPrimary()
    primary = symbols.getPrimarySymbol(toAddr(value))
    if primary is None or primary.getID() != symbol.getID() or unicode(primary.getName(True)) != name or not primary.isPrimary() or primary.getParentNamespace() != global_ns or len(list(symbols.getSymbols(toAddr(value)))) != 1:
        raise RuntimeError('New singleton Global USER primary failed')








def apply_plates():
    for row in PRIMITIVES['plates']:
        value = int(row['entry'], 16)
        at = toAddr(value)
        fn = functions.getFunctionAt(at)
        before = EFFECTIVE_BEFORE_FUNCTIONS[value]
        if fn is None or unicode(fn.getName()) != row['name_after']:
            raise RuntimeError('Approved after-name PLATE Function')
        identity = long(fn.getSymbol().getID())
        if identity != before['symbol']['id']:
            raise RuntimeError('PLATE keeps actual effective Function identity')
        if value == 0x080dddb0:
            if identity != ACTUAL_NEW_FUNCTION_ID or row.get('original_function_absent') is not True:
                raise RuntimeError('New leaf PLATE uses actual independent Function binding')
        elif value not in BEFORE_FUNCTIONS or identity != BEFORE_FUNCTIONS[value]['symbol']['id']:
            raise RuntimeError('Existing PLATE Function identity remains original')
        metadata_assert('actual PLATE before comment including None',
                        listing.getComment(CodeUnit.PLATE_COMMENT, at), before['plate'])
        listing.setComment(at, CodeUnit.PLATE_COMMENT, row['plate_after'])
        COUNTS['PLATE'] += 1


def apply_instruction_eols():
    if PRIMITIVES['instruction_eol']:raise RuntimeError('No approved instruction EOL actions')


# Candidate-only source fragment. Root alone invokes the actual Program entry.
def apply_all_user_labels():
    for i, row in enumerate(PRIMITIVES['primary_changes']):
        metadata_assert('complete B1 primary guard', EFFECTIVE_BEFORE_STATES[int(row['address'], 16)], primitive_effective_guard(['primary_changes', i, 'effective_before'], ACTUAL_NEW_FUNCTION_ID))
        if row['role'] not in ('source_USER_primary', 'target_USER_primary'):
            raise RuntimeError('Only approved source/target primary roles')
        ensure_user_label(int(row['address'], 16), row['name_after'])
        COUNTS['SOURCE_LABEL' if row['role'] == 'source_USER_primary' else 'TARGET_LABEL'] += 1
    identities = {}
    for address, name in NEW_USER_LABELS.items():
        primary = symbol_row(symbols.getPrimarySymbol(toAddr(int(address, 16))))
        if primary['name'] != name or primary['source'] != 'USER_DEFINED' or primary['type'] != 'Label' or primary['namespace_id'] != 0:
            raise RuntimeError('Actual newly allocated USER name/type/source/namespace')
        identities[int(address, 16)] = primary
    checked_identity_group(ACTUAL_NEW_FUNCTION_ID, dict(('DYNAMIC_USER_ID:' + NEW_USER_LABELS['%08x' % value], row['id']) for value, row in identities.items()), EXPECTED_LABEL_KEYS, ALL_BEFORE_IDS, AUTOMATIC_DEFAULT_IDS)
    return identities

def verify_created_user_labels(identities):
    if len(identities) != 82:
        raise RuntimeError('All82 retained USER identities')
    for value, primary in identities.items():
        metadata_assert('whole retained USER primary', symbol_row(symbols.getPrimarySymbol(toAddr(value))), primary)
        metadata_assert('whole retained singleton USER bag', [symbol_row(item) for item in symbols.getSymbols(toAddr(value))], [primary])

def apply_function_names():
    for i, row in enumerate(PRIMITIVES['FUNC_RENAME']):
        value = int(row['address'], 16)
        before = primitive_effective_guard(['FUNC_RENAME', i, 'effective_before_full_function'], ACTUAL_NEW_FUNCTION_ID)
        fn = functions.getFunctionAt(toAddr(value))
        if fn is None or unicode(fn.getName()) != row['before_name'] or long(fn.getSymbol().getID()) != before['symbol']['id']:
            raise RuntimeError('Existing Function same-ID rename guard')
        fn.setName(row['after_name'], SourceType.USER_DEFINED)
        COUNTS['FUNCTION_RENAME'] += 1


def apply_slots():
    for row in PRIMITIVES['words']:
        value = int(row['address'], 16)
        at = toAddr(value)
        before = EFFECTIVE_BEFORE_STATES[value]
        if (memory.getInt(at) & 0xffffffff) != row['value']:
            raise RuntimeError('Exact word ROM bytes')
        metadata_assert('word dtype retained from B1', data_row(listing.getDefinedDataAt(at)), before['data_at'])
        if row['kind'] == 'EQ':
            if not ensure_equate(row['constant'], long(row['value']) & 0xffffffff, value, 0):
                raise RuntimeError('Approved new slot binding already present')
            COUNTS['EQ_ADD'] += 1
        elif row['kind'] == 'REF_ADD':
            ref = dict({'from': row['address'], 'to': row['target']}, operand=0, type='DATA', source='USER_DEFINED', primary=True)
            if not add_data_ref(value, ref):
                raise RuntimeError('Approved ordinary DATA already present')
            COUNTS['REF_ADD'] += 1
            COUNTS['DATA_REF_ADD'] += 1
        elif row['kind'] == 'REF_PRESERVE':
            metadata_assert('ordinary ref cores retained', sorted_rows(exact_ref_cores(value)), sorted_rows([ref_core(ref) for ref in before['references_from']]))
            COUNTS['REF_PRESERVE'] += 1
        else:
            raise RuntimeError('Approved word kind required')
        primary = symbol_row(symbols.getPrimarySymbol(at))
        if value in SOURCE_LABEL_ADDRESSES:
            if primary['name'] != row['slot_label'] or primary['source'] != 'USER_DEFINED':
                raise RuntimeError('67 approved source USER labels')
        else:
            metadata_assert('2ANALYSIS and9 anonymous sources retain primary', primary, before['primary_symbol'])
        listing.setComment(at, CodeUnit.EOL_COMMENT, row['eol_after'])
        COUNTS['SOURCE_EOL'] += 1


def apply_all():
    try:
        apply_admitted_r4()
        identities = apply_all_user_labels()
        apply_function_names()
        apply_r7_data()
        apply_slots()
        apply_external_data_linkages()
        apply_plates()
        verify_created_user_labels(identities)
    except Exception:
        # Retain actual partial effects even if a setter or B1 check rejects.
        # The mature outer owned transaction always restores B0 with end(False).
        durable_actual_stage('mutation-failure')
        raise

def runtime_capture():return capture()


def expected_before_bundle():
    return dict(status='F18_GENERIC_READONLY_NATIVE_BUNDLE_V1',program_name=ROOT_FULL_PRESTATE['program_name'],function_count=ROOT_FULL_PRESTATE['function_count'],native=ROOT_FULL_PRESTATE,instruction_properties=PROPERTIES_BEFORE,label_closure=LABEL_CLOSURE_BEFORE)


def verify_prestate(pre, recapture):
    metadata_assert('complete original B0', pre, expected_before_bundle())
    verify_live_namespaces_and_name_collisions()
    metadata_assert('all84465 original static/dynamic identities and names',
                    full_id_observation(globals()),
                    bound_record_artifact(OBSERVED_R4_SUPPLEMENT['actual_observations']['restored_global']))
    if recapture:
        capture_before_inventory()
        metadata_assert('same Program complete original B0', runtime_capture(), pre)


def expected_post_bundle(current):
    Function_id = actual_Function_identity(current)
    observed = all_states(current['native'])
    bindings = {}
    for address, name in NEW_USER_LABELS.items():
        primary = observed[int(address, 16)]['primary_symbol']
        if primary is None:
            raise RuntimeError('Missing actual new USER identity')
        bindings['DYNAMIC_USER_ID:' + name] = primary['id']
    checked_identity_group(Function_id, bindings, EXPECTED_LABEL_KEYS, ALL_BEFORE_IDS, AUTOMATIC_DEFAULT_IDS)
    result = dict(status='F18_GENERIC_READONLY_NATIVE_BUNDLE_V1',
                  program_name=NATIVE_AFTER['program_name'], function_count=5415,
                  native=NATIVE_AFTER, instruction_properties=PROPERTY_AFTER,
                  label_closure=LABEL_CLOSURE_AFTER)
    return bind_complete_identity_tokens(result, Function_id, bindings, EXPECTED_LABEL_KEYS,
                                         ALL_BEFORE_IDS, AUTOMATIC_DEFAULT_IDS)


def verify_post(pre):
    current, diagnostics, ids = durable_actual_stage('complete-post')
    heads, unused_code = operation_catalog(R4_OPERATION)
    require_after_capture_phase(current, diagnostics,
        ['0x%08x' % value for value in sorted(heads)], NULLABLE_PROPERTY_HEADS)
    metadata_assert('complete final POST with82 USER and independent Function binding',
                    current, expected_post_bundle(current))
    metadata_assert('complete final static/dynamic identities and names', ids,
                    expected_final_global_identities(current))
    if MODE in ('apply', 'fullrollback'):
        metadata_assert('exact ordinary action counts', COUNTS, EXPECTED_COUNTS)
    return current


def verify_plan(plan,prestate_hash):
    if plan.get('status')!='F18_SEG9_PLAN_FROZEN':raise RuntimeError('Frozen runtime plan required')
    required=dict(static_generation=4,runtime_evidence_version=EVIDENCE_VERSION,script_sha256=file_hash(getSourceFile().getAbsolutePath()),prestate_sha256=prestate_hash,source_snapshot_manifest=SNAPSHOT_NAME,source_snapshot_sha256=file_hash(os.path.join(RUN,SNAPSHOT_NAME)),fresh_proof_sha256=file_hash(os.path.join(RUN,FRESH_PROOF_NAME)),counts=EXPECTED_COUNTS,analysis_freeze_sha256=ANALYSIS_FREEZE_SHA256,analysis_review_sha256=ANALYSIS_REVIEW_SHA256)
    metadata_assert('exact runtime plan',plan,dict(required,status='F18_SEG9_PLAN_FROZEN'))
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

NATIVE_AFTER_NAMESPACE=None
ACTUAL_NEW_FUNCTION_ID=None
EFFECTIVE_BEFORE_STATES=None
EFFECTIVE_BEFORE_FUNCTIONS=None
OBSERVED_R4_SUPPLEMENT=bound_record_artifact(BINDING['observed_R4_supplement'])
R4_OPERATION=bound_record_artifact(BINDING['R4_operation'])
AUTOMATIC_DEFAULT_IDS=set(row['id'] for row in OBSERVED_R4_SUPPLEMENT['actual_automatic_DEFAULT_creations'])
EXPECTED_LABEL_KEYS=sorted('DYNAMIC_USER_ID:'+name for name in NEW_USER_LABELS.values())
CODE_RANGES=((0x080dddb0,0x080dddb4),(0x080dddf0,0x080dde16),(0x080dde1c,0x080dde54))
NEW_FUNCTION=(0x080dddb0,0x080dddb4,'return_pack_page_step_complete')
POOL_RANGE=(0x080dde18,0x080dde1c)

verify_inputs()
if MODE == 'prestate':
    capture_before_inventory()
    result = runtime_capture()
    verify_prestate(result, False)
    write_json(PRESTATE_NAME, result)
    print('STATUS: OK PRESTATE native562 slots29957 allstates29968 props57725 Tiny47106 seeds29958 ACTUAL_SEG9_ORIGINAL_B0')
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
    write_json('f18-seg9-dry-%s.json' % EVIDENCE_VERSION, payload)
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
        tx = currentProgram.startTransaction('F18-Seg-9 approved materialization')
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
        write_json('f18-seg9-%s-%s.json' % (MODE, EVIDENCE_VERSION), payload)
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
        write_json('f18-seg9-%s-failure-%s.json' % (MODE, EVIDENCE_VERSION),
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
    write_json('f18-seg9-persisted-check-%s.json' % EVIDENCE_VERSION, payload)
    print('STATUS: OK CHECK FAIL=0')




