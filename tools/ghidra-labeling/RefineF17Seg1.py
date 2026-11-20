# -*- coding: ascii -*-
#@runtime Jython
#@category Ygo-ex2006.Refine
# F17-Seg1 approved symbols/comments and exact20-byte R7; no R4/body/ABI/override. Root controls every native invocation.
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
EVIDENCE_VERSION='v2'
PLAN_NAME='f17-seg1-plan-v2.json'
PRESTATE_NAME='f17-seg1-fresh-full-prestate-v2.json'
SNAPSHOT_NAME='f17-seg1-source-snapshot-preapply-v3.json'
FRESH_PROOF_NAME='f17-seg1-fresh-canonical-proof-v2.json'
AUTH_CONTRACT_NAME='f17-seg1-once-save-contract-v1.json'
GRANT_NAME='root-f17-seg1-implementation-gate.json'
ROOT_ATTEMPT_NAME='f17-seg1-apply-once-v2.json'
SCRIPT_CLAIM_NAME='f17-seg1-script-apply-claim-v2.json'
APPLY_RECEIPT_NAME='f17-seg1-apply-v2.json'
PHASE1A_MANIFEST_NAME='f17-seg1-phase1a-manifest-v2.json'
PHASE1_MANIFEST_NAME='f17-seg1-phase1-manifest-v2.json'
PHASE1_AUDIT_NAME='f17-seg1-phase1-static-review-v2.json'
FAILS=[]
is_lower_hex64=lambda value:isinstance(value,basestring) and len(value)==64 and re.match(r'^[0-9a-f]{64}$',value) is not None


INPUT_HASHES = {'doc/dev/refine/F17-Seg-1.plates.tsv': '7617d72888f8032dbef81bc9db64c3278ea5f90f59a4837d87a8f8a5e4b87bf5', 'doc/dev/refine/F17-Seg-1.proposal.md': '6a571e0a84e98a8301e95e30ad49143fbe2f1c147e2b67d32baa1f87962f440e', 'doc/dev/refine/F17-Seg-1.review.md': 'edcea38e8d57dfcbaa25196f66c6c5bcf6514717fde05bcc47cb798511a6bb3d', 'doc/dev/refine/F17-Seg-1.slots.tsv': 'a92aab7d07c006873d79d2fcf9307f29f012ee334f5cb565616f66f9237e79eb', 'output/refine-run-20261120-f17/bootstrap-source242/asm/17_duelfield_pack_frame.s': '31df869242d9a2e6eae621211b9eb8fca36ebee6bd422d7943ae0aee7cc2d780', 'output/refine-run-20261120-f17/empty-input-v1.json': '37517e5f3dc66819f61f5a7bb8ace1921282415f10551d2defa5c3eb0985b570', 'output/refine-run-20261120-f17/f17-bootstrap-review-v1.json': 'afd869eb97901cffa4bdf731955f80d3d32c985bb0f841f5071181e9f7089dc6', 'output/refine-run-20261120-f17/f17-module-functions-input-partial-v1.json': 'bea6a4a6cb142e550fa76d714cd79d15638c515105dc26bf20727144bb7af859', 'output/refine-run-20261120-f17/f17-module-raw-halfwords-input-partial-v1.json': '51e08087a7ab31c635e382db9c5d87bebdf045e8597b1013b0cf12c7c6e661f8', 'output/refine-run-20261120-f17/f17-module-raw-starts-input-partial-v1.json': '9b1b55ce8b860d2017c45ce7354b827c9d0abf6f26ee1acc33ffe87a5c29a944', 'output/refine-run-20261120-f17/f17-module-static-map-v1.json': 'c98426e03bb04757ca2035fc4d1cf8378b62ab30b2b0b4fba8eb86fcd29f459a', 'output/refine-run-20261120-f17/f17-module-static-map-v1.manifest.json': 'bd91e086df5b46b9508d65f39e8ea95e065bea1378a08f3159269746117b8440', 'output/refine-run-20261120-f17/f17-module-words-input-partial-v1.json': '2b5f023d28231ac7e8b332096690ca5251f058e8ffaff85725a2bc5f6e86e206', 'output/refine-run-20261120-f17/f17-seg1-equates-input-partial-v1.json': 'a3553d7d62ba04caf70e2dfe310091092226f1d76c951873dc61acc9582f1ff2', 'output/refine-run-20261120-f17/f17-seg1-expected-closure-model-v1.json': '50e0d16e20fc7a19b0db8289f8848e92efd43ff8e3fd5318b25be0aec85d0a48', 'output/refine-run-20261120-f17/f17-seg1-expected-native-model-v1.json': 'd2bff7d140cf83b4a8371d96650e4e55f23ab743864d063a6ee9f837b968fc38', 'output/refine-run-20261120-f17/f17-seg1-expected-properties-model-v1.json': 'cab096c38a4f74a22d96a27ba93fb4411363371ce99f4cd795df7ff6edc7d1cb', 'output/refine-run-20261120-f17/f17-seg1-external-step-table-query-partial-v1.json': '86f56b213898df7f184cb71fe0f31d58a96b289ed0c8533bc646d26da55e3a4d', 'output/refine-run-20261120-f17/f17-seg1-functions-input-partial-v1.json': 'e9acfb2acb219bb295ae6db00703596ab4f62f4d199583d24a09006caee87ad6', 'output/refine-run-20261120-f17/f17-seg1-gas-projections-v1.json': '36d6b8c069003a393007e66dbe2926793772a0aaa66893522454b9c671125d9c', 'output/refine-run-20261120-f17/f17-seg1-model-inputs-v1.json': 'e0142bda674a6fb4b7cf93399ca79aa4c11f6ce0a21c81a63ea9616a0026bfcd', 'output/refine-run-20261120-f17/f17-seg1-model-partial-final-v1.json': '44c0ccde1f55938348d61eeb1d77e270d171c3b0a68dcb6a1b451b8ae0e2ff72', 'output/refine-run-20261120-f17/f17-seg1-native-query-delta-partial-v1.json': '715238ee7d6ddabbace212178018ec8d07089eecce39832c964b4d663b759501', 'output/refine-run-20261120-f17/f17-seg1-native-requests-partial-v1.json': '0c42fc48092802029977dc96c2b876c3ee44c5cd2647312126e4f378715a83b3', 'output/refine-run-20261120-f17/f17-seg1-observer-closure-input-partial-v2.json': '2e8924eb2b99807b18ebdbc1bf260a41149c5a723efda5bd95555c2841e61b3e', 'output/refine-run-20261120-f17/f17-seg1-observer-slots-input-partial-v2.json': 'b6439005123b8eccc5d78feb0277d9801163d26923aa2be9cb396dbb95f70061', 'output/refine-run-20261120-f17/f17-seg1-observer-source-owners-input-partial-v2.json': 'db95039652ae8930d950bc7c3bb53f9fa0b2cb9d49732872d81e1cdc51b7f7a0', 'output/refine-run-20261120-f17/f17-seg1-post-model-v1.py': '30da7576482a9248445cae6607b70ccbe1b9c43e763caf7e6c9781ef1fc1c249', 'output/refine-run-20261120-f17/f17-seg1-r8-contact-sheet-partial-v1.png': '96e0a8823b0ad9221cc07c5044541a093a235ace81941275b7662220f8704fc5', 'output/refine-run-20261120-f17/f17-seg1-registry-plan-v1.json': '34da84e7c8c6d9e42f3985ca5bae50ce900f48172092fa49cc7d7569334c4771', 'output/refine-run-20261120-f17/f17-seg1-semantic-firststage-final-v1.json': '0dd601e5889d6240a6cb3808364c3eec41c03d149b9ae1baada901d3ef7b0aa2', 'output/refine-run-20261120-f17/f17-seg1-semantic-primitives-v1.json': '47f5b08053d94067301f0d506306b1a0f3a07b95dda9e99d470939e0200b26bb', 'output/refine-run-20261120-f17/f17-seg1-semantic-review-final-v1.json': '2c4eaa745acb220cc298c93009a58d443763e3014ba9bc8cf7f915b289824118', 'output/refine-run-20261120-f17/f17-seg1-slots-input-partial-v1.json': '9d309dcbc599edba702784975d9d15e3132b32f3822d1339e2ebfe9894ec09fc', 'output/refine-run-20261120-f17/f17-seg1-source-plan-partial-final-v1.json': '44da66b29aa1fbaee20d2f3d6a136209e49a0478e34116895f2080cf2a92bcd2', 'output/refine-run-20261120-f17/f17-seg1-source-plan-selfcheck-v1.json': 'a1634903d3f83c8b3c4f1f9288c9125733d6388d7077696ca52c2e2a444f6f59', 'output/refine-run-20261120-f17/f17-seg1-source-registry-evidence-partial-v1.json': '0b55b526682b604156eeb92f006f53cbe6cecfc78302d5fc97890cb41ca3ff79', 'output/refine-run-20261120-f17/f17-seg1-source-scope-plan-v1.json': '4ad213fecbc262a68d032a25ad59953576cf13a45025c817a3e9fb35931d36a2', 'output/refine-run-20261120-f17/f17-seg1-source_owner_PCs-input-partial-v1.json': '59f42b630d4ee6902f4ee85ab6acfe5ca9e2218ed391bc2eed0906fb9881130d', 'output/refine-run-20261120-f17/f17-seg1-words-input-partial-v1.json': '2d9d948d0b54ca72d669ab36ac3b9cc9763c4093929b5cbf340ebef7e074abf4', 'output/refine-run-20261120-f17/readonly-scripts/F17CompleteTypedLabelClosureQueryV3.java': '5cf5601fdce36737593f8f30358f9031e3c0851b07f01c842e8a1632bfdfe3b7', 'output/refine-run-20261120-f17/readonly-scripts/F17GlobalDynamicSymbolIdsQuery.java': 'e1c89d77396863f9202e9ba91fc9c103d6996a57b6051cc720f555b85b9acd3d', 'output/refine-run-20261120-f17/readonly-scripts/F17GlobalStaticSymbolIdsQuery.java': '1230aaece759d40a9feb4ce848f5713f6068eae353cb2a87ed3552177f41ce48', 'output/refine-run-20261120-f17/readonly-scripts/F17InstructionPropertiesQuery.java': '50ad14c64b4312aaadb763871713b73a126d01cbacbcf2384e85dc4589a3faa0', 'output/refine-run-20261120-f17/readonly-scripts/F17ModuleIndependentQuery.java': '2d7ddbd73bc6c5eb044e0354993d810d81500e11b21e19c257524ff3d7cfdcba', 'output/refine-run-20261120-f17/readonly-scripts/F17Seg1ProspectiveOddSymbolsQueryV1.java': '117ed37aa7f015b3eb987dba49002431b1b2abea21ba93d20154a5ff45ac7a43', 'output/refine-run-20261120-f17/readonly-scripts/F17SourceOwnerQuery.java': '83a1c288efcbabcd94088cac331869b5537586ff6643a93b6560080d5690fb4f', 'output/refine-run-20261120-f17/root-bootstrap-db-backup-v1.json': '236fc2bcb5f58581b118d87fb2fd74fb9d54376630cbbe6c9eb6560d6b25b596', 'output/refine-run-20261120-f17/root-bootstrap-final-v1.json': '0c89c0be882a4cba289869766a76afbaf24ef4a09c16abecd2efab479eb02624', 'output/refine-run-20261120-f17/root-bootstrap-native-batch-v1-recovery-gate.json': '04ce923d0606f8aa2d30cb0ed0ec4cc0993e6c4101533d0c107a6d8e17118480', 'output/refine-run-20261120-f17/root-bootstrap-native-query-batch-v1.json': '6a5f68bd658c134bf9a477e06fe13d6619f857f5be17f9ea3c6a3d0c737204f5', 'output/refine-run-20261120-f17/root-bootstrap-native-query-batch-v1.json.log': 'fc8cf5e7e802a259d5d5b15adfc56cd9125f5403f8faf57d46ac233b522bb534', 'output/refine-run-20261120-f17/root-bootstrap-native-query-preparation-v1.json': '845c2637af2843f34e2faeb7c8f2fef354ee0eef4f99cfe80e619d146caf698e', 'output/refine-run-20261120-f17/root-bootstrap-query-preparation-v1.json': '3d3e73e9e00723b5b9da856841d03eb3090c41d6cbe39351003e1dee8ffe5944', 'output/refine-run-20261120-f17/root-bootstrap-source-baseline-v1.json': 'a42400df2d2ce43b5714211256d908b226754c45b5756168ff0dc60d7648af0e', 'output/refine-run-20261120-f17/root-global-ID-query-preparation-v1.json': 'b5f5738cb4c67ad5fbf1c79898d9a2fc64296dc32b9ce8ba694b245eeb1975be', 'output/refine-run-20261120-f17/root-global-dynamic-IDs-bootstrap-v1.json': '73f1f5e90304a40d05f3081f31d670ef58173015670e885c8c04ca6d7c4ff4d4', 'output/refine-run-20261120-f17/root-global-dynamic-IDs-bootstrap-v1.json.db-gate.json': '1fb0b5f12e5c9118bce49136ae544c352f30544ae90bfb5feb9235ae78d6196c', 'output/refine-run-20261120-f17/root-global-dynamic-IDs-bootstrap-v1.json.log': '9dc788f55826f093288c15f938101bf8a71a05892ab20c934ef839ea82ad384c', 'output/refine-run-20261120-f17/root-global-static-IDs-bootstrap-v1.json': 'f3a0dd5e2d805e0fe2b05b95c629abaa8a8b1985a28e6508b6e14cb12a172445', 'output/refine-run-20261120-f17/root-global-static-IDs-bootstrap-v1.json.db-gate.json': '1fb0b5f12e5c9118bce49136ae544c352f30544ae90bfb5feb9235ae78d6196c', 'output/refine-run-20261120-f17/root-global-static-IDs-bootstrap-v1.json.log': '6fdea6a89bcfe09355e1347e11ffd32ebd18f8b7e7faed75a0ede37496958e1e', 'output/refine-run-20261120-f17/root-module-map-native-v1.json': '5c314aea90d97951feea26e0c141ae8b332d7735c9609a72980e97fa14ed4be2', 'output/refine-run-20261120-f17/root-module-map-native-v1.json.db-gate.json': '04ce923d0606f8aa2d30cb0ed0ec4cc0993e6c4101533d0c107a6d8e17118480', 'output/refine-run-20261120-f17/root-module-map-slots-input-v1.json': 'de96ae18a5511fb6203d907f1b71100df029e259e4e90cb36ed178c1343abcac', 'output/refine-run-20261120-f17/root-preexisting-preservation-v1.json': 'ffca3d71fded387d274a4f1d53a4fc72bd8b6bd1282cdf4ac1c4c96fc495ca8e', 'output/refine-run-20261120-f17/root-seg1-custody-preparation-v1.json': '42707e7123819c33a3f811c70c029b7806a9ba86491b8dc33c60369a6c6cfd53', 'output/refine-run-20261120-f17/root-seg1-default-name-dependency-gate-v1.json': '2b17d57d5e82c3e7e3f150601fb44f20009546009c171c8079fd1ddb4442313c', 'output/refine-run-20261120-f17/root-seg1-full-before-final-v1.json': '1a02b2d9edd4f223a79b9a2cca7fe9bf7dfa4c27d12fac57235c57cc955c7f16', 'output/refine-run-20261120-f17/root-seg1-full-before-query-batch-v1.json': '965b229e10668d8bf767c20d6bb908296ae6a011252c2596b111063a5609256b', 'output/refine-run-20261120-f17/root-seg1-full-before-query-batch-v1.json.log': '2c6ccabf7987d6598bb003afc4cc575a55966ee6b6629c621890459a8d13449c', 'output/refine-run-20261120-f17/root-seg1-full-before-query-preparation-v1.json': '7b445ac44a8374a7bde85c32422d8a5ce02ecd7b798622e9332a1b495aee6534', 'output/refine-run-20261120-f17/root-seg1-full-closure-before-v1.json': '77df5787acf049378e589edce98990f86e2d80576ade2759975e1793458be36f', 'output/refine-run-20261120-f17/root-seg1-full-closure-before-v1.json.db-gate.json': '1e95f6cb06c998765e061f068ca7dcd9a4e383310063433a45d650e6d8ae6bcc', 'output/refine-run-20261120-f17/root-seg1-full-native-before-v1.json': '41cd32eb012bfce2538882711da6541b9fab4d88e116212c5e3128c934fc16d8', 'output/refine-run-20261120-f17/root-seg1-full-native-before-v1.json.db-gate.json': '1e95f6cb06c998765e061f068ca7dcd9a4e383310063433a45d650e6d8ae6bcc', 'output/refine-run-20261120-f17/root-seg1-full-properties-before-v1.json': '08e1529984cb849a946158f6966593f88a55e58be786b4d09bf9359e70ab41ab', 'output/refine-run-20261120-f17/root-seg1-full-properties-before-v1.json.db-gate.json': '1e95f6cb06c998765e061f068ca7dcd9a4e383310063433a45d650e6d8ae6bcc', 'output/refine-run-20261120-f17/root-seg1-initial-equates-input-v2.json': '46a53e48a374589db8041f0f7a2a749023d0b1ecd013770f6e15ccb63606a8da', 'output/refine-run-20261120-f17/root-seg1-initial-native-final-v2.json': '98ed63016d2659170313301a467b97e1c8e494d146fa475db472c20301df02ff', 'output/refine-run-20261120-f17/root-seg1-initial-native-v2.json': 'f6806001abdf70244770d03f70e7820f213d536ac7760e40349a1d4e3f033179', 'output/refine-run-20261120-f17/root-seg1-initial-native-v2.json.db-gate.json': 'afcf81ffcc0fdcbd76d74878232d1ee78e60b6e93fe18291a889d2c20748c6f5', 'output/refine-run-20261120-f17/root-seg1-initial-query-batch-v2.json': 'e35ba1f60b7b51fcf699279b8b2a1f033131de4bb221b1aa267815dc32cd012f', 'output/refine-run-20261120-f17/root-seg1-initial-query-batch-v2.json.log': '5ccaed23e7e8a4ea58f23050de801d0e9867646baec0e80005a8a14eb0c1ec90', 'output/refine-run-20261120-f17/root-seg1-initial-query-preparation-v2.json': '7dd7e021d7309fbea978966096238e0991f71336baa4cc77590321804f14f947', 'output/refine-run-20261120-f17/root-seg1-initial-slots-input-v2.json': 'f812cab93256a56e9fb23887fb915c994b9ed359040670f550a2bfa2c4367df9', 'output/refine-run-20261120-f17/root-seg1-initial-source-owners-v1.json': 'a3387937d8d231473ac03b27edeb2fcf71e8d0c66c219966def534e2de87d1c6', 'output/refine-run-20261120-f17/root-seg1-initial-source-owners-v1.json.db-gate.json': '04ce923d0606f8aa2d30cb0ed0ec4cc0993e6c4101533d0c107a6d8e17118480', 'output/refine-run-20261120-f17/root-seg1-model-independent-review-v1.json': 'de2ec20b7ad25a3853c552ceadb8aaaa5bd1f0659fc3f0c5f2376259a3419023', 'output/refine-run-20261120-f17/root-seg1-observer-owner-native-final-v2.json': 'f826f3f2607a42172ae71d5620cab819af130a49d8aa6b989f67590bd07ed226', 'output/refine-run-20261120-f17/root-seg1-observer-owner-query-batch-v2.json': '2cf57006e96f067b66d243b10796930caa450f60703171ff24f863ae5443d5e2', 'output/refine-run-20261120-f17/root-seg1-observer-owner-query-batch-v2.json.log': '1738fd2ff209490d76958b9f173c9c5df547eccb889a4ace0734075db1e62ed9', 'output/refine-run-20261120-f17/root-seg1-observer-owner-query-preparation-v2.json': 'd2be56b163bd0713519ae4662b4aea1a7a7385640a45715d3239ac2ce7428a92', 'output/refine-run-20261120-f17/root-seg1-observer-owners-native-v2.json': '7af694b311fa0ccbca86133dd6b8987cb7c2afc5c5c402750d0f3a3478211743', 'output/refine-run-20261120-f17/root-seg1-observer-owners-native-v2.json.db-gate.json': 'e436d1b8ea980313955e9135e2fcc2e22dbec75c1d175272b35b06a4fda7272f', 'output/refine-run-20261120-f17/root-seg1-scope-closure-seeds-input-v1.json': '3c9e28274cad9ba3f251624f46f1958207b5e238e007d0635724472637d87b16', 'output/refine-run-20261120-f17/root-seg1-scope-functions-input-v1.json': '797e5e5a3e2737da80e1ba8dc98c2c98dd1f4ba34e62f62e53d95074b0b9d15f', 'output/refine-run-20261120-f17/root-seg1-scope-property-slots-input-v1.json': '30daa8199544d58bc8e2e3abb9861e8d552335f11bbeddd021d52271d1be8222', 'output/refine-run-20261120-f17/root-seg1-scope-slots-input-v1.json': '3c9e28274cad9ba3f251624f46f1958207b5e238e007d0635724472637d87b16', 'output/refine-run-20261120-f17/root-seg1-scope-words-input-v1.json': 'ddb5d5445ff6fdf56fac015a4db688be7eb8a09b246e59e82737812b43dde646', 'output/refine-run-20261120-f17/root-seg1-step-table-functions-input-v1.json': '2d606f1cebae083cba91f20cb1b60bc761700c16a4564ed77c6d79a5c7fcf339', 'output/refine-run-20261120-f17/root-seg1-step-table-native-final-v1.json': 'b1306aee0672296cfe9b1af25ea55614ccda5d6180ccf8f58500249236a362ea', 'output/refine-run-20261120-f17/root-seg1-step-table-native-v1.json': '93a4aa60230d8ab49711094dcddc9697af160df2dd0e0c192b0aef1264d5e390', 'output/refine-run-20261120-f17/root-seg1-step-table-native-v1.json.db-gate.json': '99c637eb7244aa4b8a3e86ce1758e0a856c27c0ed0bb588bf8f4910e7b8e7288', 'output/refine-run-20261120-f17/root-seg1-step-table-odd-input-v1.json': 'c1e95090158e62ef1d67d111c7a3c52b5ec546e6527441cab6ef88ff8a925d4e', 'output/refine-run-20261120-f17/root-seg1-step-table-prospective-odd-v1.json': '63a0445e249d79696b9226df68bc36e4924dd5b2e0f89b16b23953042f8838bd', 'output/refine-run-20261120-f17/root-seg1-step-table-prospective-odd-v1.json.db-gate.json': '99c637eb7244aa4b8a3e86ce1758e0a856c27c0ed0bb588bf8f4910e7b8e7288', 'output/refine-run-20261120-f17/root-seg1-step-table-query-batch-v1.json': '0f611b09b68b9184ae3b7b032d59e6d6d5a442fecb7a87456c8993860faa4279', 'output/refine-run-20261120-f17/root-seg1-step-table-query-batch-v1.json.log': '6b665f108b537f991505c72dccb10e5703c11a538717eb8928c68a269d34834c', 'output/refine-run-20261120-f17/root-seg1-step-table-query-preparation-v1.json': '406a67eaf9768f496f7f270ccade03aadb349f0edf95f79df8b41bef3d5db76f', 'output/refine-run-20261120-f17/root-seg1-step-table-slots-input-v1.json': '79252bc2814ad4270957ff96623bbffecc56a80bfb85fb2b69c2e338ada2008f', 'output/refine-run-20261120-f17/root-seg1-step-table-words-input-v1.json': 'c86b73e7a9741efcaa1754cfed5131f277c0d9c85418562e60d20b6b42870d2e', 'output/refine-run-20261120-f17/root-source-baseline-f17seg1.json': '28fb2700a05fd13c22b20bf56b72ab8a7511a6834a38f2d413403668e67c770f', 'output/refine-run-20261120-f17/root_f17_seg1_custody_v1.py': 'beef73ce205c5d974fa5d0df8545a44c763ec9e5e89e447f5052d5cc3a6f749a', 'output/refine-run-20261120-f17/root_query_batch_f17_8g_v1.ps1': '87f01f29397fa81fc9619c0d1a0c8912ac39ed8554ec7789b9472164a5454b72', 'output/refine-run-20261120-f17/root_query_batch_f17_8g_v2.ps1': 'b913181f1c41a094a111d2dc5dd932741b23164fcaa501539687998aaf919b8b', 'output/refine-run-20261120-f17/root_query_f17_8g_v1.ps1': 'f1ba44c5f9118631f20e4ce9f8c61ddeaacf395b53ff633c09c689a1a1220471', 'output/refine-run-20261120-f17/root_review_seg1_model_v1.py': 'df31d74b73aee2ef5a85174c542f069d8a123da27cb1a0070eb4246f14a5a450', 'output/refine-run-20261120-f17/root_verify_bootstrap_v1.py': '8bb136fd64cf243c3280adf489a916331368e32b6a396ed847430f1abadcd6da', 'output/refine-run-20261120-f17/seg1-source244/asm/17_duelfield_pack_frame.s': '31df869242d9a2e6eae621211b9eb8fca36ebee6bd422d7943ae0aee7cc2d780', 'output/refine-run-20261120-f17/seg1-source244/asm/rom.s': '9ccd4029a050da2345f748b89fdaeccb902ebb4520eabca832fa06dc3faebab2', 'output/refine-run-20261120-f17/seg1-source244/doc/dev/refine/17_duelfield_pack_frame.md': 'c076e2cef1bb208185268b6e8678af00f086202c853b02f2b6d6ac3398188057', 'output/refine-run-20261120-f17/seg1-source244/tools/ghidra-labeling/AnnotateDuelFieldZoneInfo.py': '49b3080cb85a82d732a11c9874276251e56a75022ad34da9abd182c083329dcf', 'output/refine-run-20261120-f17/f17-seg1-mode-b-inputs-v1.json': '8f6f1aa545a27132ac72b39a5a263f383f8f9fbaeccfbd806ec5e2630a0edde7', 'output/refine-run-20261120-f17/f17-seg1-once-save-contract-v1.json': '5b01e3730e8b00c24534a5a9866d320042c2be131439b3db1c07b40c3a960787', 'output/refine-run-20261120-f17/root_f17_seg1_native_collector_v1.py': 'f161f51992bc852e02045bdad1314f1bf5cf0c88363fcfbb4b11b1d38d470acb', 'output/refine-run-20261120-f17/f17-seg1-collector-static-final-v1.json': 'c6c20cfa090c3a8dbf9595c639e8633b595b8ab281255f1a8bdf9a51c84ec0ed', 'roms/2343.gba': 'f405c620da05a817a5d63f45a4707b914260fb5802fe519b1e31bf050ba8f524'}
EXPECTED_COUNTS = {'EQ_ADD': 61, 'REF_ADD': 77, 'REF_PRESERVE': 26, 'SOURCE_LABEL': 159, 'SOURCE_EOL': 164, 'TARGET_LABEL': 20, 'DATA_REF_ADD': 81, 'FUNCTION_RENAME': 3, 'PLATE': 18, 'INSTRUCTION_EOL': 16, 'R7_DWORD': 4, 'R7_DATA_REF': 4, 'R7_EOL': 5, 'ANALYSIS_SYMBOL_PRESERVE': 6, 'INTERNAL_EVEN_JUMPWORD_PRESERVE': 5}
COLLECTOR_INPUT_NAMES = ['root-seg1-scope-functions-input-v1.json', 'root-seg1-scope-words-input-v1.json', 'root-seg1-scope-slots-input-v1.json', 'root-seg1-initial-equates-input-v2.json', 'root-seg1-scope-property-slots-input-v1.json', 'empty-input-v1.json', 'root-seg1-scope-closure-seeds-input-v1.json']
AUTH_CONTRACT_SHA256 = '5b01e3730e8b00c24534a5a9866d320042c2be131439b3db1c07b40c3a960787'
ANALYSIS_FREEZE_SHA256 = '0dd601e5889d6240a6cb3808364c3eec41c03d149b9ae1baada901d3ef7b0aa2'
ANALYSIS_REVIEW_SHA256 = 'edcea38e8d57dfcbaa25196f66c6c5bcf6514717fde05bcc47cb798511a6bb3d'

# -*- coding: ascii -*-
# F17-Seg1 callable getter-only scope. No entry point, transaction or writer.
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
    rows(function_requests, 218, 'Function requests')
    rows(word_requests, 1403, 'word requests')
    slots = rows(slot_requests, 3733, 'slot requests')
    rows(property_requests, 328, 'property requests')
    nullable = rows(nullable_property_heads, 0, 'nullable property heads')
    rows(closure_seeds, 3733, 'Tiny seeds')
    if type(segment_equates) is not list or segment_equates != ['BG0CNT', 'CARD_DESC_OBJ_TILE_BASE', 'CARD_OVERLAY_TILE_SRC', 'COMPARE_ZONE_OAM_ENTRY_BY_PRIORITY_THUMB_PTR', 'DUEL_CTX_LIST_CALLBACK_INDEX_OFF', 'DUEL_CTX_LIST_CONTROL_2F53_OFF', 'DUEL_CTX_LIST_CONTROL_2F54_OFF', 'DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK', 'DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF', 'DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF', 'DUEL_CTX_LIST_SELECTION_CONTROL_OFF', 'DUEL_CTX_LIST_STEP_OFF', 'DUEL_CTX_LIST_TARGET_CODE_CLEAR_MASK', 'DUEL_CTX_LIST_TARGET_CONTROL_OFF', 'DUEL_CTX_LIST_TARGET_FIELD_CLEAR_MASK', 'DUEL_CTX_LIST_WORK_BYTES', 'DUEL_CTX_ZONE_STATE_OFF', 'DUEL_FIELD_BG0_CONTROL_INIT', 'DUEL_FIELD_BG3_CONTROL_INIT', 'DUEL_FIELD_CURSOR_STATE_OFF', 'DUEL_FIELD_FADEIN_FLAG_OFF', 'DUEL_FIELD_PRNG_ANIM_FLAG_OFF', 'DUEL_FIELD_UI_EFFECT_FLAGS_OFF', 'GAME_STR_CONFIRM_ID', 'GAME_STR_OPPONENT_FUSION_DECK_ID', 'GAME_STR_SELECT_CARD_ID', 'GAME_STR_SELECT_UP_TO_N_CARDS_ID', 'GAME_STR_YOUR_FUSION_DECK_ID', 'GPRNG_BANNER_FLAG_OFF', 'GPRNG_CHALLENGE_SCORE_OFF', 'LP_EQUIP_STATE_B_OFF', 'OAM_SORT_STACK_FRAME_NEG', 'OBJ_PALRAM_SLOT_3', 'P1LP_BLOCK2_OFF', 'PLAYER_BLOCK_STRIDE', 'card_count_panel_label_tiles', 'card_display_frame_bg_map_left', 'card_selection_panel_label_obj_tiles', 'card_selection_panel_overlay_obj_tile', 'card_stats_table', 'duel_field_aux_obj_tile_data_2x1', 'duel_field_aux_obj_tile_data_3x1', 'duel_field_aux_obj_tiles_2x1', 'duel_field_aux_obj_tiles_3x1', 'duel_field_input_state_jump_table', 'duel_field_panel_obj_palette', 'duel_field_panel_obj_palette_ram', 'duel_field_shared_obj_palette', 'gBannerState', 'gCardCtxSlotData', 'gCardIdCache', 'gDuelCardCtxBase', 'gDuelCtx', 'gDuelDispCtx', 'gDuelFieldState', 'gDuelSceneBase', 'gEquipEffectZoneBase', 'gEquipLpZoneEntryBase', 'gFontState', 'gOamWriteBufferPtr', 'gP1LifePoints', 'gPrng', 'gUIEffectState', 'gVijaState', 'gZoneCardListCountPackedHi', 'gZoneCardListOrder', 'gZoneCardListPromptBuffer', 'hud_gap_tiles', 'tick_duel_field_input_state_card_info', 'tick_duel_field_input_state_card_name', 'tick_duel_field_input_state_description', 'tick_duel_field_input_state_idle', 'tick_duel_field_input_state_menu', 'zone_card_list_display_step_table', 'zone_card_list_frame_map_large', 'zone_card_list_frame_map_small', 'zone_card_list_lower_bg_map']:
        raise RuntimeError('Exact ordered77 segment-equate names required')
    if static_id_authority.get('iteration_finished') is not True or all_id_authority.get('iteration_finished') is not True or all_id_authority.get('dynamic_ID_public_getter_verified') is not True:
        raise RuntimeError('Complete native BEFORE identity enumeration required')
    statics = static_id_authority['rows']
    if type(statics) is not list or len(statics) != 37006:
        raise RuntimeError('Complete37006 static authority rows')
    static_ids = []
    previous = 0
    for row in statics:
        if type(row) is not dict or set(row) != set(('id','address','name','qualified_name','type','source','dynamic','namespace_id')) or row['dynamic'] is not False or not integer(row['id']) or row['id'] <= previous:
            raise RuntimeError('Static identity DTO/type/order')
        static_ids.append(row['id'])
        previous = row['id']
    if static_id_authority['maximum_static_id'] != 39944 or static_ids[-1] != 39944:
        raise RuntimeError('Exact maximum old static identity39944')
    observed_static = all_id_authority['static_ids']
    if type(observed_static) is not list or len(observed_static) != 37006 or any(not integer(value) for value in observed_static) or observed_static != static_ids:
        raise RuntimeError('Independent native static identity lists disagree')
    expected_counts = {'iterated':84213,'static':37006,'dynamic':47207,'function_symbols':5414}
    native_static_counts = static_id_authority['counts']
    if type(native_static_counts) is not dict or set(native_static_counts) != set(expected_counts) or any(type(native_static_counts[key]) not in (int, long) or native_static_counts[key] != expected_counts[key] for key in expected_counts):
        raise RuntimeError('Strict complete static identity counts')
    counts = all_id_authority['counts']
    if type(counts) is not dict or set(counts) != set(expected_counts) or any(type(counts[key]) not in (int, long) or counts[key] != expected_counts[key] for key in expected_counts):
        raise RuntimeError('Strict complete84213 native identity counts')
    dynamics = all_id_authority['dynamic_rows']
    if type(dynamics) is not list or len(dynamics) != 47207:
        raise RuntimeError('Complete47207 dynamic authority rows')
    identities = set(static_ids)
    previous = 0
    for row in dynamics:
        if type(row) is not dict or set(row) != set(('id','address','type','source','dynamic','namespace_id')) or row['source'] != 'DEFAULT' or row['dynamic'] is not True or not integer(row['id']) or row['id'] <= previous or row['id'] in identities:
            raise RuntimeError('Dynamic identity DTO/type/order/disjointness')
        if type(row['namespace_id']) not in (int, long) or not 0 <= row['namespace_id'] < 2**63 or any(not isinstance(row[key], basestring) for key in ('address','type','source')):
            raise RuntimeError('Dynamic identity complete field types')
        identities.add(row['id'])
        previous = row['id']
    if len(identities) != 84213:
        raise RuntimeError('Complete84213 BEFORE identities')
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
        raise RuntimeError('Native complete84213 BEFORE identities changed')
    return len(identities)


def capture():
    return {'status': 'F17_SEG1_READONLY_NATIVE_BUNDLE_DRAFT', 'program_name': unicode(currentProgram.getName()),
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
            'output/refine-run-20261120-f17/f17-seg1-semantic-firststage-final-v1.json'],
        'analysis_review_sha256': INPUT_HASHES['doc/dev/refine/F17-Seg-1.review.md'],
        'canonical_sha256': file_hash(require_file(
            'root-seg1-full-native-before-v1.json',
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
        'schema': 'F17_SEG1_ROOT_ONCE_SAVE_GATE_V2',
        'status': 'ROOT_F17_SEG1_IMPLEMENTATION_GATE_PASS',
        'segment': 'F17-Seg-1',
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
            'F17_SEG1_PHASE1_%s_COMPLETE' % EVIDENCE_VERSION.upper() or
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
        'segment': 'F17-Seg-1',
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
        'segment': 'F17-Seg-1',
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
        write_json('f17-seg1-%s-failures-%s.json' % (MODE, EVIDENCE_VERSION), {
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
    if relative not in INPUT_HASHES or file_hash(os.path.join(ROOT, relative)) != INPUT_HASHES[relative]:
        raise RuntimeError('Frozen input '+relative)
    return read_json_path(os.path.join(ROOT, relative))


def artifact(name):
    return read_bound('output/refine-run-20261120-f17/'+name)

ROOT_FULL_PRESTATE = artifact('root-seg1-full-native-before-v1.json')
PROPERTIES_BEFORE = artifact('root-seg1-full-properties-before-v1.json')
LABEL_CLOSURE_BEFORE = artifact('root-seg1-full-closure-before-v1.json')
PRIMITIVES = artifact('f17-seg1-semantic-primitives-v1.json')
NATIVE_AFTER = artifact('f17-seg1-expected-native-model-v1.json')
PROPERTY_AFTER = artifact('f17-seg1-expected-properties-model-v1.json')
LABEL_CLOSURE_AFTER = artifact('f17-seg1-expected-closure-model-v1.json')
BINDING = artifact('f17-seg1-mode-b-inputs-v1.json')
STATIC_ID_BEFORE = artifact('root-global-static-IDs-bootstrap-v1.json')
ALL_ID_BEFORE = artifact('root-global-dynamic-IDs-bootstrap-v1.json')
ODD_BEFORE = artifact('root-seg1-step-table-prospective-odd-v1.json')
FROZEN_ODD_IDS = set(long(x['prospective_dynamic_id']) for x in ODD_BEFORE['rows'])
COLLECTOR_INPUTS = [artifact(name) for name in COLLECTOR_INPUT_NAMES]
configure_scope(*(COLLECTOR_INPUTS+[STATIC_ID_BEFORE, ALL_ID_BEFORE]))
bind_program(currentProgram, toAddr)


def all_states(tree):
    result = {}
    for table, key in [('slots', 'state'), ('words', 'state'), ('targets', 'exact')]:
        for row in tree[table]:
            a = int(row[key]['address'], 16)
            if a in result:
                metadata_assert('duplicate complete state', result[a], row[key])
            result[a] = row[key]
    return result

BEFORE_STATES = all_states(ROOT_FULL_PRESTATE)
AFTER_STATES = all_states(NATIVE_AFTER)
NEW_USER_LABELS = dict((x['address'], x['after_name']) for x in PRIMITIVES['primary_changes'] if x['role'] != 'Function_rename')
RETAINED_ANALYSIS = dict((a, [x for x in row['symbols'] if x['source'] == 'ANALYSIS']) for a, row in BEFORE_STATES.items() if any(x['source'] == 'ANALYSIS' for x in row['symbols']) and '%08x'%a in NEW_USER_LABELS)
SOURCE_LABEL_ADDRESSES = set(int(x['address'], 16) for x in PRIMITIVES['words'] if x['slot_label_policy'] == 'CREATE_GLOBAL_USER_PRIMARY')
TARGET_MATERIALIZATIONS = set(int(x['address'], 16) for x in PRIMITIVES['target_plans'] if x['action'] == 'CREATE_GLOBAL_USER_PRIMARY')
COUNTS = dict((key, 0) for key in EXPECTED_COUNTS)


def verify_inputs():
    for relative, digest in INPUT_HASHES.items():
        if file_hash(os.path.join(ROOT, relative)) != digest:
            raise RuntimeError('Frozen input '+relative)
    review = artifact('f17-seg1-semantic-review-final-v1.json')
    if review['status'] != 'PASS' or not strict_integer(review['finding_count'], 0):
        raise RuntimeError('Independent semantic PASS required')
    model_review = artifact('root-seg1-model-independent-review-v1.json')
    if model_review['status'] != 'PASS' or not strict_integer(model_review['finding_count'], 0):
        raise RuntimeError('Independent complete-model PASS required')
    if (len(PRIMITIVES['words']),len(PRIMITIVES['plates']),len(PRIMITIVES['instruction_eol']),len(NEW_USER_LABELS),len(TARGET_MATERIALIZATIONS),len(SOURCE_LABEL_ADDRESSES),len(FROZEN_ODD_IDS),len(RETAINED_ANALYSIS)) != (164,18,16,179,20,159,4,6):
        raise RuntimeError('Exact approved action scopes')
    literal_roles = dict((x['address'],x['after_name']) for x in PRIMITIVES['primary_changes'] if x['role']=='literal_slot_USER_primary')
    target_roles = dict((x['address'],x['after_name']) for x in PRIMITIVES['primary_changes'] if x['role']=='target_USER_primary')
    literal_policies = dict((x['address'],x['slot_label']) for x in PRIMITIVES['words'] if x['slot_label_policy']=='CREATE_GLOBAL_USER_PRIMARY')
    target_policies = dict((x['address'],x['name']) for x in PRIMITIVES['target_plans'] if x['action']=='CREATE_GLOBAL_USER_PRIMARY')
    metadata_assert('exact159 literal policy and role names',literal_policies,literal_roles)
    metadata_assert('exact20 target policy and role names',target_policies,target_roles)
    if SOURCE_LABEL_ADDRESSES!=set(int(a,16) for a in literal_roles) or TARGET_MATERIALIZATIONS!=set(int(a,16) for a in target_roles):
        raise RuntimeError('Approved literal/target role scope mismatch')
    shared = [x for x in PRIMITIVES['words'] if x['slot_label_policy']=='TARGET_USER_PRIMARY_SHARED']
    if len(shared)!=1 or shared[0]['address']!='080ccabc' or int(shared[0]['address'],16) in SOURCE_LABEL_ADDRESSES or target_roles.get(shared[0]['address'])!=shared[0]['slot_label']:
        raise RuntimeError('Exact shared table target policy')
    if PRIMITIVES['R4'] or PRIMITIVES['section5_1'] or PRIMITIVES['signature_policy'] != 'DOC_ONLY; PRESERVE_COMPLETE_NATIVE_ABI_AND_BODY':
        raise RuntimeError('No R4/body/ABI/override actions')
    dependency = artifact('root-seg1-default-name-dependency-gate-v1.json')
    if dependency['existing_DEFAULT_typed_primary_dependencies'] or dependency['DEFAULT_control_labels_global_preserve'] != 62:
        raise RuntimeError('No existing DEFAULT name derivations')
    for row in PRIMITIVES['words']:
        metadata_assert('word complete BEFORE', BEFORE_STATES[int(row['address'],16)], row['before'])
    for row in PRIMITIVES['plates']:
        metadata_assert('plate complete BEFORE', next(x for x in ROOT_FULL_PRESTATE['functions'] if x['entry'] == '0x'+row['entry']), row['before_full_function'])
    for row in PRIMITIVES['instruction_eol']:
        metadata_assert('instruction complete BEFORE', BEFORE_STATES[int(row['PC'],16)], row['before'])
    texts = [x['eol_after'] for x in PRIMITIVES['words']+PRIMITIVES['instruction_eol']+PRIMITIVES['R7'][0]['words']]+[x['plate_after'] for x in PRIMITIVES['plates']]
    if len(texts) != 203 or any(not isinstance(x,basestring) or len(x)>500 or any(ord(c)>127 for c in x) for x in texts):
        raise RuntimeError('Exact203 ASCII comments, each at most500 characters')
    snapshot = read_json(SNAPSHOT_NAME)
    baseline = artifact('root-source-baseline-f17seg1.json')
    additions = set(['tools/ghidra-labeling/RefineF17Seg1.py']+['doc/dev/refine/F17-Seg-1.'+suffix for suffix in ('proposal.md','review.md','slots.tsv','plates.tsv')])
    if not strict_integer(snapshot['file_count'],249) or set(snapshot['files']) != set(baseline['files'])|additions:
        raise RuntimeError('source249 exact membership')
    for relative,row in snapshot['files'].items():
        if not strict_sized_hash_row(row):
            raise RuntimeError('Strict sized snapshot row')
        if relative in baseline['files']:
            metadata_assert('source244 baseline row',row,baseline['files'][relative])
        for base,digest in [(ROOT,row['sha256']),(os.path.join(ROOT,snapshot['snapshot_directory']),row['snapshot_sha256'])]:
            path = os.path.join(base,relative)
            if os.path.getsize(path)!=row['size'] or file_hash(path)!=digest:
                raise RuntimeError('source249 live/copy drift '+relative)


def ensure_user_label(value, name):
    expected = BEFORE_STATES[value]['symbols']
    metadata_assert('whole original symbols before new USER', [symbol_row(x) for x in symbols.getSymbols(toAddr(value))], expected)
    if any(x['source'] not in ('DEFAULT','ANALYSIS') for x in expected):
        raise RuntimeError('Only approved DEFAULT replacement or scoped ANALYSIS retention')
    symbol = symbols.createLabel(toAddr(value),name,global_ns,SourceType.USER_DEFINED)
    symbol.setPrimary()
    primary = symbols.getPrimarySymbol(toAddr(value))
    if primary is None or primary.getID()!=symbol.getID() or unicode(primary.getName(True))!=name or not primary.isPrimary() or primary.getParentNamespace()!=global_ns:
        raise RuntimeError('New Global USER primary failed')
    post = [symbol_row(x) for x in symbols.getSymbols(toAddr(value))]
    keep = RETAINED_ANALYSIS.get(value,[])
    if len(post)!=1+len(keep):
        raise RuntimeError('Exact retained symbol count')
    for old in keep:
        retained = dict(old,primary=False)
        metadata_assert('retained old scoped ANALYSIS',next(x for x in post if x['id']==old['id']),retained)
        COUNTS['ANALYSIS_SYMBOL_PRESERVE']+=1


def apply_function_names():
    for row in PRIMITIVES['FUNC_RENAME']:
        value = int(row['entry'],16)
        fn = functions.getFunctionAt(toAddr(value))
        if fn is None or unicode(fn.getName())!=row['old']:
            raise RuntimeError('Function rename precondition')
        fn.setName(row['new'],SourceType.USER_DEFINED)
        COUNTS['FUNCTION_RENAME']+=1


def apply_target_labels():
    for row in PRIMITIVES['target_plans']:
        if row['action'] != 'CREATE_GLOBAL_USER_PRIMARY':
            continue
        value = int(row['address'],16)
        ensure_user_label(value,row['name'])
        COUNTS['TARGET_LABEL']+=1


def apply_slots():
    for row in PRIMITIVES['words']:
        value = int(row['address'],16)
        at = toAddr(value)
        if (memory.getInt(at)&0xffffffff)!=row['value']:
            raise RuntimeError('ROM value mismatch')
        data = listing.getDefinedDataAt(at)
        before = row['before']['data_at']
        if data is None or data.getLength()!=4 or unicode(data.getDataType().getPathName())!=before['type']:
            raise RuntimeError('Preserved word datatype')
        action = row['kind']
        if action=='EQ':
            if not ensure_equate(row['constant'],long(row['value'])&0xffffffff,value,0):
                raise RuntimeError('New equate binding existed')
            COUNTS['EQ_ADD']+=1
        elif action=='REF_ADD':
            item = dict({'from':'%08x'%value,'to':row['target']},operand=0,type='DATA',source='USER_DEFINED',primary=True)
            if not add_data_ref(value,item):
                raise RuntimeError('New DATA reference existed')
            COUNTS['REF_ADD']+=1
            COUNTS['DATA_REF_ADD']+=1
        elif action=='REF_PRESERVE':
            metadata_assert('unchanged exact reference cores', sorted_rows(exact_ref_cores(value)),sorted_rows([ref_core(x) for x in row['before']['references_from']]))
            COUNTS['REF_PRESERVE']+=1
        else:
            raise RuntimeError('Unknown word action')
        policy = row['slot_label_policy']
        if policy == 'CREATE_GLOBAL_USER_PRIMARY':
            if value not in SOURCE_LABEL_ADDRESSES:
                raise RuntimeError('Literal USER scope mismatch')
            ensure_user_label(value,row['slot_label'])
            COUNTS['SOURCE_LABEL']+=1
        elif policy == 'TARGET_USER_PRIMARY_SHARED':
            if value not in TARGET_MATERIALIZATIONS:
                raise RuntimeError('Shared target USER scope mismatch')
            primary = symbols.getPrimarySymbol(at)
            if primary is None:
                raise RuntimeError('Shared target Global USER primary missing')
            expected = AFTER_STATES[value]['primary_symbol']
            token = 'DYNAMIC_USER_ID:'+row['slot_label']
            if expected['id'] != token:
                raise RuntimeError('Shared target USER name mismatch')
            binding = {token: long(primary.getID())}
            metadata_assert('shared target Global USER primary',symbol_row(primary),bind_dynamic(expected,binding))
            metadata_assert('shared target retained scoped symbols',[symbol_row(x) for x in symbols.getSymbols(at)],bind_dynamic(AFTER_STATES[value]['symbols'],binding))
        elif policy != 'PRESERVE_ANONYMOUS' or row['slot_label'] is not None:
            raise RuntimeError('Unknown or non-anonymous word label policy')
        if 0x080ccabc<=value<0x080ccad0:
            if row['value']&1 or action!='REF_PRESERVE':
                raise RuntimeError('Internal even jumpword must retain raw even address')
            COUNTS['INTERNAL_EVEN_JUMPWORD_PRESERVE']+=1
        listing.setComment(at,CodeUnit.EOL_COMMENT,row['eol_after'])
        COUNTS['SOURCE_EOL']+=1


def apply_r7():
    carve = PRIMITIVES['R7'][0]
    if carve['range']!=['09e5abc8','09e5abdc'] or len(carve['words'])!=5:
        raise RuntimeError('Exact external20-byte carve')
    for row in carve['words']:
        value = int(row['address'],16)
        at = toAddr(value)
        if (memory.getInt(at)&0xffffffff)!=row['value'] or list(references.getReferencesFrom(at)):
            raise RuntimeError('R7 raw value or empty source refs changed')
        if row['type_action']=='CREATE_DWORD4_ONLY':
            for off in range(4):
                if listing.getDefinedDataContaining(at.add(off)) is not None:
                    raise RuntimeError('R7 new dword requires four undefined bytes')
            data = listing.createData(at,DWordDataType.dataType,4)
            if data is None or data.getLength()!=4 or unicode(data.getDataType().getPathName())!='/dword':
                raise RuntimeError('R7 dword creation failed')
            COUNTS['R7_DWORD']+=1
        elif row['type_action']!='PRESERVE_DWORD4' or unicode(listing.getDefinedDataAt(at).getDataType().getPathName())!='/dword':
            raise RuntimeError('R7 first dword preservation')
        if row['value']:
            if not (row['value']&1) or row['target']!='%08x'%row['value']:
                raise RuntimeError('R7 exact raw odd pointer')
            item = dict({'from':'%08x'%value,'to':row['target']},operand=0,type='DATA',source='USER_DEFINED',primary=True)
            if not add_data_ref(value,item):
                raise RuntimeError('R7 new raw odd DATA existed')
            COUNTS['R7_DATA_REF']+=1
            COUNTS['DATA_REF_ADD']+=1
        listing.setComment(at,CodeUnit.EOL_COMMENT,row['eol_after'])
        COUNTS['R7_EOL']+=1


def apply_plates():
    for row in PRIMITIVES['plates']:
        at = toAddr(int(row['entry'],16))
        fn = functions.getFunctionAt(at)
        if fn is None or unicode(fn.getName())!=row['name_after']:
            raise RuntimeError('PLATE Function precondition')
        listing.setComment(at,CodeUnit.PLATE_COMMENT,row['plate_after'])
        COUNTS['PLATE']+=1


def apply_instruction_eols():
    for row in PRIMITIVES['instruction_eol']:
        at = toAddr(int(row['PC'],16))
        if listing.getInstructionAt(at) is None:
            raise RuntimeError('Instruction EOL requires actual InstructionAt')
        listing.setComment(at,CodeUnit.EOL_COMMENT,row['eol_after'])
        COUNTS['INSTRUCTION_EOL']+=1


def apply_all():
    apply_function_names()
    apply_target_labels()
    apply_slots()
    apply_r7()
    apply_plates()


def runtime_capture():
    return capture()


def expected_before_bundle():
    return dict(status='F17_SEG1_READONLY_NATIVE_BUNDLE_DRAFT',program_name=ROOT_FULL_PRESTATE['program_name'],function_count=ROOT_FULL_PRESTATE['function_count'],native=ROOT_FULL_PRESTATE,instruction_properties=PROPERTIES_BEFORE,label_closure=LABEL_CLOSURE_BEFORE)


def verify_prestate(pre,recapture):
    metadata_assert('complete BEFORE',pre,expected_before_bundle())
    if recapture:
        capture_before_inventory()
        metadata_assert('same Program complete BEFORE',runtime_capture(),pre)


def expected_post_bundle(current):
    observed = all_states(current['native'])
    bindings = {}
    for address,name in NEW_USER_LABELS.items():
        value = int(address,16)
        symbol = observed[value]['primary_symbol']
        identity = symbol['id']
        if not strict_integer(identity) or not 0<identity<2**63 or identity in ALL_BEFORE_IDS or identity in FROZEN_ODD_IDS:
            raise RuntimeError('New USER identity '+address)
        token = 'DYNAMIC_USER_ID:'+name
        bindings[token] = identity
        metadata_assert('whole new USER '+address,symbol,bind_dynamic(AFTER_STATES[value]['primary_symbol'],{token:identity}))
    if len(bindings)!=179 or len(set(bindings.values()))!=179:
        raise RuntimeError('Distinct179 new USER identities')
    result = expected_before_bundle()
    result.update(native=NATIVE_AFTER,instruction_properties=PROPERTY_AFTER,label_closure=LABEL_CLOSURE_AFTER)
    return bind_dynamic(result,bindings)


def verify_post(pre):
    current = runtime_capture()
    metadata_assert('complete POST',current,expected_post_bundle(current))
    if MODE in ('apply','fullrollback'):
        metadata_assert('exact action counts',COUNTS,EXPECTED_COUNTS)
    write_json('f17-seg1-'+MODE+'-complete-post-v2.json',current)
    return current


def verify_plan(plan,prestate_hash):
    if plan.get('status')!='F17_SEG1_PLAN_FROZEN':raise RuntimeError('Frozen runtime plan required')
    required=dict(static_generation=3,runtime_evidence_version=EVIDENCE_VERSION,script_sha256=file_hash(getSourceFile().getAbsolutePath()),prestate_sha256=prestate_hash,source_snapshot_manifest=SNAPSHOT_NAME,source_snapshot_sha256=file_hash(os.path.join(RUN,SNAPSHOT_NAME)),fresh_proof_sha256=file_hash(os.path.join(RUN,FRESH_PROOF_NAME)),counts=EXPECTED_COUNTS,analysis_freeze_sha256=ANALYSIS_FREEZE_SHA256,analysis_review_sha256=ANALYSIS_REVIEW_SHA256)
    metadata_assert('exact runtime plan',plan,dict(required,status='F17_SEG1_PLAN_FROZEN'))
    proof=read_json(FRESH_PROOF_NAME)
    if proof.get('status')!='PASS' or proof.get('fresh_sha256')!=prestate_hash or proof.get('script_sha256')!=required['script_sha256']:raise RuntimeError('Fresh proof binding')

def receipt_bindings(save_authorization=None):
    result = {
        'script_sha256': file_hash(getSourceFile().getAbsolutePath()),
        'plan_sha256': file_hash(os.path.join(RUN, PLAN_NAME)),
        'fresh_sha256': file_hash(os.path.join(RUN, PRESTATE_NAME)),
        'fresh_proof_sha256': file_hash(os.path.join(RUN, FRESH_PROOF_NAME)),
        'source_snapshot_sha256': file_hash(os.path.join(RUN, SNAPSHOT_NAME)),
        'freeze_sha256': INPUT_HASHES['output/refine-run-20261120-f17/f17-seg1-semantic-firststage-final-v1.json'],
        'review_sha256': INPUT_HASHES['doc/dev/refine/F17-Seg-1.review.md'],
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
    print('STATUS: OK PRESTATE native218 states3733 props27040 Tiny17900')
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
    write_json('f17-seg1-dry-%s.json' % EVIDENCE_VERSION, payload)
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
        tx = currentProgram.startTransaction('F17-Seg-1 approved materialization')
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
        write_json('f17-seg1-%s-%s.json' % (MODE, EVIDENCE_VERSION), payload)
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
        write_json('f17-seg1-%s-failure-%s.json' % (MODE, EVIDENCE_VERSION),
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
    write_json('f17-seg1-persisted-check-%s.json' % EVIDENCE_VERSION, payload)
    print('STATUS: OK CHECK FAIL=0')




