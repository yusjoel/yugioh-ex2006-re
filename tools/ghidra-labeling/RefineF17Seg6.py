# -*- coding: ascii -*-
#@runtime Jython
#@category Ygo-ex2006.Refine
# F17-Seg6 approved labels/equates/comments/renames and exact R4 code/DWORD/body union; preserve ABI/overrides. Root controls every native invocation.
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
EVIDENCE_VERSION='v3'
PLAN_NAME='f17-seg6-plan-v3.json'
PRESTATE_NAME='f17-seg6-fresh-full-prestate-v3.json'
SNAPSHOT_NAME='f17-seg6-source-snapshot-preapply-v3.json'
FRESH_PROOF_NAME='f17-seg6-fresh-canonical-proof-v3.json'
AUTH_CONTRACT_NAME='f17-seg6-once-save-contract-v3.json'
GRANT_NAME='root-f17-seg6-implementation-gate-v3.json'
ROOT_ATTEMPT_NAME='f17-seg6-apply-once-v3.json'
SCRIPT_CLAIM_NAME='f17-seg6-script-apply-claim-v3.json'
APPLY_RECEIPT_NAME='f17-seg6-apply-v3.json'
PHASE1A_MANIFEST_NAME='f17-seg6-phase1a-manifest-v3.json'
PHASE1_MANIFEST_NAME='f17-seg6-phase1-manifest-v3.json'
PHASE1_AUDIT_NAME='f17-seg6-phase1-static-review-v3.json'
FAILS=[]
is_lower_hex64=lambda value:isinstance(value,basestring) and len(value)==64 and re.match(r'^[0-9a-f]{64}$',value) is not None


INPUT_HASHES = {'doc/dev/refine/F17-Seg-6.plates.md': '1077a9038acad466896282b5712582eb3f0db5bb58aed587128d5af9285776cc', 'doc/dev/refine/F17-Seg-6.proposal.md': 'defda2125f56fb23868b95b0d3291f0df76c3cebf277735fc1b6c2480849316e', 'doc/dev/refine/F17-Seg-6.review.md': 'a28fdbf80b6cbf3ad059931c319305e12e2ebd60f6d551c145f67c7767272944', 'doc/dev/refine/F17-Seg-6.slots.md': '2dc8ab9d3e0d4ff154a1bec9bdd1dc903c14911982dcf3648456a7a1a22b0928', 'output/refine-run-20261120-f17/empty-input-v1.json': '37517e5f3dc66819f61f5a7bb8ace1921282415f10551d2defa5c3eb0985b570', 'output/refine-run-20261120-f17/f17-seg5-source-landing-pins-v1.json': '7372ce02e3233c281895b6bc1fa4080a8941689e4cbbb89ed99172fb8b31b9d8', 'output/refine-run-20261120-f17/f17-seg6-R4-source-layout-partial-v1.json': 'e26061139046f4258d41fb90da0151fe4f8063f211349be9c21e9f4ee25d713d', 'output/refine-run-20261120-f17/f17-seg6-R4-static-plan-partial-v1.json': '81990c1b83a3cffab5630eac9819645a6e0a62168168acc39d9191fa944c6f35', 'output/refine-run-20261120-f17/f17-seg6-collector-static-partial-final-v1.json': '5ca8a2061c7f93502c4553545f08766250d2ae64732ee380be8dccc6f64ab505', 'output/refine-run-20261120-f17/f17-seg6-collector-static-partial-final-v2.json': '7245ddb99f4513485df57758c460af04f2ee74524261b9d4554b0dc97fcec065', 'output/refine-run-20261120-f17/f17-seg6-epoch3-production-plan-v1.json': '84fdb77c4be9ec673370b95a9f71a27b0c1d258b2a5e04e427e8141a8851ea8b', 'output/refine-run-20261120-f17/f17-seg6-existing-constant-evaluation-partial-v1.json': '514aaf16e20fe2fd9ecd8fa645324a0ad841033c31c26bdd053e728b0fcc028c', 'output/refine-run-20261120-f17/f17-seg6-expected-closure-model-v1.json': 'b7e31059a413e19121f00b3ad418d6292220c95b93c94a15de6caa0247b009db', 'output/refine-run-20261120-f17/f17-seg6-expected-closure-model-v2.json': 'bc654adb2f5b5225c815c5c7a4543c8badbb1c6d79ad338f9a658c9586c83eb3', 'output/refine-run-20261120-f17/f17-seg6-expected-native-model-v1.json': '694d660c926247b20716a20b13566fd6589ff5db17e0833b32341c261fc52645', 'output/refine-run-20261120-f17/f17-seg6-expected-native-model-v2.json': '694d660c926247b20716a20b13566fd6589ff5db17e0833b32341c261fc52645', 'output/refine-run-20261120-f17/f17-seg6-expected-properties-model-v1.json': 'c858d26b3ff285e01e42b3a7db938727293c72e4fe17f11c8f9d47198c86a82d', 'output/refine-run-20261120-f17/f17-seg6-expected-properties-model-v2.json': 'c858d26b3ff285e01e42b3a7db938727293c72e4fe17f11c8f9d47198c86a82d', 'output/refine-run-20261120-f17/f17-seg6-full-scope-partial-manifest-v1.json': '5073900914a854d8a10c5474f19e172fe4ed91fd9b3041e68d5e3c0b7aef4c1a', 'output/refine-run-20261120-f17/f17-seg6-gas-projections-v2.json': 'fd1826385e83ed21d7c4bd1cb665ad5366ec7f22cec2a08b171a7074ad0fcf02', 'output/refine-run-20261120-f17/f17-seg6-inactive-firststage1-docs-v1/F17-Seg-6.plates.md': 'c96d921b1443e8f21f5609a4b3afc9801219fd6ee84f3ba3e5687c92a565cf29', 'output/refine-run-20261120-f17/f17-seg6-inactive-firststage1-docs-v1/F17-Seg-6.proposal.md': '6d4ecf35844701b19197cdbd067cffeee4b9ea22a60e13d3da004a68b5926bef', 'output/refine-run-20261120-f17/f17-seg6-inactive-firststage1-docs-v1/F17-Seg-6.slots.md': '78c58ca879291512383128d69864b5b6a4ea32119f249420bcfe7e98b5337b30', 'output/refine-run-20261120-f17/f17-seg6-mode-b-inputs-v3.json': '27040eb84841e227ea7d3fa3e6302f186f5c29ce479cce5401c5b87308db95fe', 'output/refine-run-20261120-f17/f17-seg6-model-inputs-v2.json': '88ccac436c6be93cc77d2322ed590f8d04b7f873fb53fbd990332ca599a5d46f', 'output/refine-run-20261120-f17/f17-seg6-model-partial-final-v2.json': 'af5284a45e3d3f190007655b9db1bb776ab9ce3a3a8405c06a36ed135e89c378', 'output/refine-run-20261120-f17/f17-seg6-model-static-checks-v2.json': 'f86bc12668c7a2c0b5b041ec76c1e7703ea5411c0ace791905435bacc64ece0f', 'output/refine-run-20261120-f17/f17-seg6-model2-actual-diagnostic-review-v1.json': '1d10a04487b0df7d8cfd12291b2192ecd620bf99fd85271cb381f234069cc584', 'output/refine-run-20261120-f17/f17-seg6-model2-actual-diagnostic-validation-final-v1.json': '80520304bcc7c2ce9588f0e3437b36a475a94b96246343184b08fdcedc933d17', 'output/refine-run-20261120-f17/f17-seg6-once-save-contract-v3.json': 'b6317fd95587a85a52057acdb75fe45249517381c8eabe08df4e0b1913a9dde1', 'output/refine-run-20261120-f17/f17-seg6-post-model-v1.py': 'f96ce0dae2bd6df5cac23d8cf7dfdcf798934f2558b0dd517e3fdf424b533022', 'output/refine-run-20261120-f17/f17-seg6-post-model-v2.py': '555e1d297f0b2879d2ed1f3bd8e352e1516cb4406b651cd92a2bf2b6d243697f', 'output/refine-run-20261120-f17/f17-seg6-r8-evidence-final-v1.json': 'd071e89b78cfa4e2f4011db877f52809b71b474edd9014483d942578fb1f1108', 'output/refine-run-20261120-f17/f17-seg6-readonly-pseudo-and-nullable-query-plan-final-v1.json': '06b0cdb5c9d03f28020abb443e27eeab71962b64774161dae523540d62ad1fa0', 'output/refine-run-20261120-f17/f17-seg6-readonly-query-preparation-final-v1.json': '7087438ee2aad8afff0e25dc8e827ff59d9a4664583b304d3fa6a13f5063ba0e', 'output/refine-run-20261120-f17/f17-seg6-registry-count-correction-v1.json': '8678289565506cb0fc50855c759299d509e9add07f5d894010d593809e50b584', 'output/refine-run-20261120-f17/f17-seg6-registry-plan-v2.json': '3ea1f1900690b5cb4d768345e20c951e61196fc7e052b8576dd4b462420e7565', 'output/refine-run-20261120-f17/f17-seg6-reviewer-constant-aliases-v1.json': 'e5044b1253d70bf851e2b5365004bb9195186f48855065019a6b99791cd26ba8', 'output/refine-run-20261120-f17/f17-seg6-reviewer-independent-preparation-v1.json': '238dcfe3735dd6f2f73a19f5deea7c9bc875fe9b1323a8f2fa0d838eb2816004', 'output/refine-run-20261120-f17/f17-seg6-reviewer-parent-body-union-v1.json': '7413260af7a8945703ed01ebb5ad2bf7377db7bfe5bd01085adde10c9507e369', 'output/refine-run-20261120-f17/f17-seg6-reviewer-r4-cfg-v1.json': 'd024eae7fb947670d0638325816bc4fc95eb8de37c92449dcde8e13c1027d27a', 'output/refine-run-20261120-f17/f17-seg6-reviewer-r8-independent-v1.json': '361e3acc421f1189c2f2676e97f9d72387978e26f183ace4ee33a18dadd2865e', 'output/refine-run-20261120-f17/f17-seg6-semantic-firststage-final-v1.json': 'e8b199e1a41d674192725d67bbe5f9e998caa72abfe3d423499eed5970a924c7', 'output/refine-run-20261120-f17/f17-seg6-semantic-firststage-final-v2.json': 'ea557b9d902b3661484683e24c81eb4e0490de2054c44c4e406e838864769b8b', 'output/refine-run-20261120-f17/f17-seg6-semantic-primitives-v3.json': '0829dbf028abe1667fec43a0b0312ad71a80ac37838de819bd81ef2df5266473', 'output/refine-run-20261120-f17/f17-seg6-semantic-review-final-v1.json': '0bfdc0d7b9d595a058362014921721d1b5b216160ca11c19fc78f0da57643bb1', 'output/refine-run-20261120-f17/f17-seg6-source-before-newlines-and-inventories-v1.json': 'bd0a89fa06edcf54c1f980c3f638de7ec2e25e2878a53bb58403ceb7eb025154', 'output/refine-run-20261120-f17/f17-seg6-source-plan-core-partial-v1.json': 'd641d4fc36a31371278d9c090dcfbf3111c1f8b62e17495f4a89a37b9f0886b6', 'output/refine-run-20261120-f17/f17-seg6-source-plan-input-archive-v1/dto-adapter-source.immutable.txt': '5472177d1856c01db0f2b1fd6cce08bd9e0fb69d289bdb725ad053b3b42da768', 'output/refine-run-20261120-f17/f17-seg6-source-plan-input-archive-v1/inherited-pins332.immutable.json': 'ddeb528c8da6c4119447153be4b078ac5f565f98e427ee8d653faa22a9840395', 'output/refine-run-20261120-f17/f17-seg6-source-plan-input-archive-v1/manifest.json': '1689fcb9a35b03c2a312dff7b46f654a0c3c62860b5bb1cbcbd7270e97eeb52d', 'output/refine-run-20261120-f17/f17-seg6-source-plan-layout-partial-v2.json': 'ef37157fa3f919a07a8af4ac7934bbc956bc11aba423cfcd3e841093c77fcec8', 'output/refine-run-20261120-f17/f17-seg6-source-plan-partial-final-v2.json': '601e4cd4909acad42e18b1dd1daa8cf34aa013d4131a794aada5d0a1247bee72', 'output/refine-run-20261120-f17/f17-seg6-source-plan-selfcheck-v2.json': '3a02d2524d70c0bd69392fd2d1802078151da701a22a6a0ea7cc3c58ab3e45cf', 'output/refine-run-20261120-f17/f17-seg6-source-plan-subset-review-v1.json': '296f78129795c29fa1dc5642b70143a0c8f2477898e603667ce6fd2f46082be0', 'output/refine-run-20261120-f17/f17-seg6-source-scope-plan-v2.json': '002ae3c7d622805a0413a213118c1eb23870728f4906d766d200f93b9e5e5f82', 'output/refine-run-20261120-f17/f17-seg6-tiny-dword-diagnostic-review-v1.json': '3c545f4effb5916feeb0534132c80b194467ee53b6d9231b807f6aeec3cb2829', 'output/refine-run-20261120-f17/root-f17-seg6-preexisting-newlines-and-inventories-v1.json': '54c06821ca8ed964be6b5e51926e687cfd1a47b9518853cd6e99c5e0e3afb25f', 'output/refine-run-20261120-f17/root-preflight.json': '8006a3a55e75411d5d32c497368efab5bc2f9c5c712825e69dcdb3bcd056ecf2', 'output/refine-run-20261120-f17/root-seg6-baseline-final-v1.json': 'ec471d34ba8c0d866d1d4c267f9a5f0d6c13a9ee966f089a82dd9de29ff3f6fe', 'output/refine-run-20261120-f17/root-seg6-custody-final-v1.json': '3e8c4b0416d246f0e2e6a6ddad39e65c5dc63ed9ce386a1ab45f9d4f74413c0f', 'output/refine-run-20261120-f17/root-seg6-db-backup-v1.json': 'c476f6978247906d2202f9b662b79baa7801c1d7c14dca760a27af91dc076c55', 'output/refine-run-20261120-f17/root-seg6-full-before-final-v1.json': '31d33fbe907d44a6be4c1e046742fccbf844cb48cd18cb5f0106528da71e45c1', 'output/refine-run-20261120-f17/root-seg6-full-before-main-closure-query-plan-v1.json': '525d6dd514704465461a00fdf9b191f324fbef0c835582285e4cdab93826298a', 'output/refine-run-20261120-f17/root-seg6-full-closure-before-v1.json': 'd151900eb6a44bb31df2ec71f6acf90d35ae8ccf2492af233fbf9b927f6ca7b5', 'output/refine-run-20261120-f17/root-seg6-full-closure-before-v1.json.db-gate.json': '87a4710c7c359348e38cd2e0a6b1593a3ab6df15e2cca94b52f873fcc1ddb8f7', 'output/refine-run-20261120-f17/root-seg6-full-native-before-v1.json': '89e979ba75ed0a007aba1a81d296ab27d497ace07256a4b4f18aa7e6edab934d', 'output/refine-run-20261120-f17/root-seg6-full-native-before-v1.json.db-gate.json': '87a4710c7c359348e38cd2e0a6b1593a3ab6df15e2cca94b52f873fcc1ddb8f7', 'output/refine-run-20261120-f17/root-seg6-full-properties-before-v1.json': '51276f33f18c493209d74fe83ccf5f1e62880665bc10a9471ca034c3a8fce062', 'output/refine-run-20261120-f17/root-seg6-full-properties-before-v1.json.db-gate.json': '519602710def94e87b6839bfa14cdf575c9c8c5759c248c417634db2948f2f57', 'output/refine-run-20261120-f17/root-seg6-global-dynamic-ids-v1.json': '7cfc296f338d0630edc5f26e82478cfd69b44a1e5ba57302c5b3cda5e6b846b7', 'output/refine-run-20261120-f17/root-seg6-global-ids-final-v1.json': 'dfb0099febb343f85ca18ccf661f0caa1f87279c0b911601ea36323a3ad81997', 'output/refine-run-20261120-f17/root-seg6-global-static-ids-v1.json': '08c6f0ce37a7f9d2ef989644737f9f621592a008153aaf6abb1d660892c8b017', 'output/refine-run-20261120-f17/root-seg6-initial-native-final-v1.json': 'fdacf11a5101c39364a5322916e813052a43f955b3fbeca8347c4e54cc7279c3', 'output/refine-run-20261120-f17/root-seg6-model-independent-review-v2.json': '444ffb73161bdad168a79c86f22ffd0b6bf83f0b0dbe4d9f3351a60af12fc088', 'output/refine-run-20261120-f17/root-seg6-pseudo-decode-v1.json': '700248dc25546fafbe48faa11d6a025c945348658b9ce3edbe4dbe2fa1c9bce4', 'output/refine-run-20261120-f17/root-seg6-pseudo-decode-v1.json.db-gate.json': '519602710def94e87b6839bfa14cdf575c9c8c5759c248c417634db2948f2f57', 'output/refine-run-20261120-f17/root-seg6-r4-instruction-heads-input-v1.json': '681fcb071d9a8e719222a2ef2f949ba1aa289aa04f8d17334042bc0ba6ddb56f', 'output/refine-run-20261120-f17/root-seg6-scope-closure-seeds-input-v1.json': '6669f9126de911b23c051b76a984a5a0b1cc7a6de0de0155cca119bbce922c7f', 'output/refine-run-20261120-f17/root-seg6-scope-equates-input-v1.json': '1d8be64554ac2b637efdd74feb0822caeddb5a4050043ea0e663f8fae6d46a8b', 'output/refine-run-20261120-f17/root-seg6-scope-functions-input-v1.json': '6d01f9df65c31648080c842d1eb443f592345979572a9a43cc0ad6851671b6a2', 'output/refine-run-20261120-f17/root-seg6-scope-nullable-property-heads-input-v1.json': '3e5648ace7a2d52ffc783d925829a620511bd96835816d4f757c47a4fccbf81b', 'output/refine-run-20261120-f17/root-seg6-scope-property-slots-input-v1.json': '31c593243206107bd91a5b3460c383fa5b6bb80b8add8e284bef62292f946dd7', 'output/refine-run-20261120-f17/root-seg6-scope-slots-input-v1.json': '6669f9126de911b23c051b76a984a5a0b1cc7a6de0de0155cca119bbce922c7f', 'output/refine-run-20261120-f17/root-seg6-scope-words-input-v1.json': '2136654b258907d3aa7b2cce79c299780a172deb43e2d66be6657976d4f32393', 'output/refine-run-20261120-f17/root-source-baseline-f17seg6.json': '6c78671a2ad6d990032c1012884675f115bed8c148933478f003ab4835514351', 'output/refine-run-20261120-f17/root_f17_seg6_custody_v1.py': 'e475a4430d29a2fecdbec25e1a9b7bee98139a2f3c07fa053d1619331796532b', 'output/refine-run-20261120-f17/root_f17_seg6_native_collector_v1.py': '13b0622632fbb0da244633bf0ce6c3f3c470d9076c60f12a2b2da3e8752ef706', 'output/refine-run-20261120-f17/root_f17_seg6_native_collector_v2.py': '30cce4d2a1f9284382aa5a580d769164314e287e4d3d8e42ca7eb3e3dff8530e', 'output/refine-run-20261120-f17/root_query_batch_f17_seg6_r4_v1.ps1': '9f90a48cd2fc3ec30de96456c6049e1bd28397557d7df07c16cd7691106cf39d', 'output/refine-run-20261120-f17/root_verify_seg6_before_v1.py': '523bdc939e3e004b85b49bc2c2ff8fe70f321d2be5bac276bf9727f329e9a388', 'output/refine-run-20261120-f17/seg6-source269/asm/17_duelfield_pack_frame.s': 'd34080a68a11ff09636596be8716f0876ee99b4c9efb8e3c19ff70d64adf74be', 'output/refine-run-20261120-f17/seg6-source269/doc/dev/naming-proposals.csv': '7675011f4645b6db99e870f74e5333aeb16830942dea22c1cc8359743aec3ef4', 'roms/2343.gba': 'f405c620da05a817a5d63f45a4707b914260fb5802fe519b1e31bf050ba8f524'}
EXPECTED_COUNTS = {'EQ_ADD': 51, 'REF_ADD': 11, 'REF_PRESERVE': 20, 'SOURCE_LABEL': 82, 'SOURCE_EOL': 82, 'TARGET_LABEL': 14, 'TARGET_SHARED_SOURCE': 2, 'TARGET_USER_PRESERVE': 2, 'DATA_REF_ADD': 11, 'FUNCTION_RENAME': 3, 'PLATE': 6, 'INSTRUCTION_EOL': 0, 'R4_JOIN_LABEL': 4, 'R4_CLEAR_SPAN': 6, 'R4_TMODE_BYTES': 304, 'R4_CODE': 142, 'R4_DEFAULT_REF': 25, 'R4_BODY': 1, 'R4_DWORD': 4}
COLLECTOR_INPUT_NAMES = ['root-seg6-scope-functions-input-v1.json', 'root-seg6-scope-words-input-v1.json', 'root-seg6-scope-slots-input-v1.json', 'root-seg6-scope-equates-input-v1.json', 'root-seg6-scope-property-slots-input-v1.json', 'root-seg6-scope-nullable-property-heads-input-v1.json', 'root-seg6-scope-closure-seeds-input-v1.json']
AUTH_CONTRACT_SHA256 = 'b6317fd95587a85a52057acdb75fe45249517381c8eabe08df4e0b1913a9dde1'
ANALYSIS_FREEZE_SHA256 = 'ea557b9d902b3661484683e24c81eb4e0490de2054c44c4e406e838864769b8b'
ANALYSIS_REVIEW_SHA256 = 'a28fdbf80b6cbf3ad059931c319305e12e2ebd60f6d551c145f67c7767272944'
LITERAL_LABEL_POLICY = 'CREATE_GLOBAL_USER_PRIMARY; NO_EXPLICIT_SYMBOL_DELETE; PRESERVE_ALL_STATIC_SYMBOL_METADATA'

# -*- coding: ascii -*-
# F17-Seg6 callable getter-only scope. No entry point, transaction or writer.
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
    rows(function_requests, 247, 'Function requests')
    rows(word_requests, 1407, 'word requests')
    slots = rows(slot_requests, 5214, 'slot requests')
    properties = rows(property_requests, 755, 'property requests')
    nullable = rows(nullable_property_heads, 178, 'nullable property heads')
    future = rows(future_property_heads, 142, 'future property heads')
    if not future <= nullable <= properties:
        raise RuntimeError('Future142 subset nullable178 subset property755')
    rows(closure_seeds, 5214, 'Tiny seeds')
    if type(segment_equates) is not list or segment_equates != ['AOB_CARD_TILE_VRAM', 'CARD_DESC_RENDER_PARAM', 'CARD_FRAME_PAL_SRC_ICON_A', 'CARD_FRAME_TILE_SRC_SPELL_B', 'DEMO_CLEAR_BITS_16_9', 'DISPLAY_CTX_SLOT_DATA_MASK', 'DUEL_CTX_LIST_AUX_ICON_SELECTIONS_OFF', 'DUEL_CTX_LIST_CONTROL_2F53_OFF', 'DUEL_CTX_LIST_CONTROL_2F54_OFF', 'DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF', 'DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF', 'DUEL_CTX_LIST_STYLE_SELECTOR_PACKED_OFF', 'DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF', 'DUEL_CTX_ZONE_STATE_OFF', 'EFFECT_OPTION_INDEX_U16_MASK', 'EWRAM_BASE', 'FONT_STATE_CHOICE_ORDINAL_OFF', 'FONT_STATE_DIALOG_TEXT_ROWS_OFF', 'FONT_STATE_DISPLAY_FRAME_STEP_HI_OFF', 'FONT_STATE_DISPLAY_FRAME_STEP_LO_OFF', 'FONT_STATE_DISPLAY_MASTER_PACKED_OFF', 'FONT_STATE_DISPLAY_MODE_OFF', 'FONT_STATE_DISPLAY_PHASES_PACKED_OFF', 'FONT_STATE_DISPLAY_ROW_COUNT_OFF', 'FONT_STATE_NUMBER_CHOICE_MINIMUM_OFF', 'FONT_STATE_OPTION_TEXT_BUFFERS_OFF', 'FONT_STATE_OPTION_Y_ARRAY_OFF', 'FONT_STATE_SELECTED_OPTION_ROWS_OFF', 'FONT_STATE_SELECTION_INDEX_CLEAR_MASK', 'FONT_STATE_SELECTION_INDEX_OFF', 'FONT_STATE_ZONE_REFERENCE_CLEAR_MASK', 'FONT_STATE_ZONE_REFERENCE_PACKED_HI_OFF', 'FONT_STATE_ZONE_REFERENCE_PACKED_OFF', 'FONT_TEXT_MASTER_PACKED_HI_OFF', 'FONT_TEXT_MASTER_PACKED_LO_OFF', 'FONT_TEXT_OPTION_Y_ARRAY_OFF', 'FONT_TEXT_ROW_COUNT_OFF', 'GAME_STR_NO_CARDS_ID', 'GSETTINGS_OFFSET', 'MONSTER_RACE_NAME_FIRST_STRING_ID', 'NO_CHOICE_ES_TEXT_DELTA', 'NUMBER_BUFFER_FORMAT_ID_OFF', 'NUMBER_BUFFER_MINIMUM_OFF', 'NUMBER_BUFFER_SELECTION_PACKED_OFF', 'OBJ_PALRAM_SLOT_3', 'OBJ_PALRAM_SLOT_4', 'OBJ_TILE_VRAM_BASE', 'VIJA_INTRO_TILE_VRAM', 'YES_CHOICE_ES_TEXT_DELTA', 'ZONE_CARD_DETAIL_DESCRIPTOR_BASE_BITS', 'ZONE_CARD_LIST_EFFECT_BADGE_TILE_BASE', 'ZONE_CARD_LIST_FIXED_MARKER_XY', 'ZONE_CARD_LIST_OVERFLOW_FILL_ATTR', 'ZONE_CARD_LIST_OVERFLOW_FIRST_TILE', 'ZONE_CARD_LIST_RECORD_MARKER_ATTR_HIGH_BITS', 'ZONE_CARD_LIST_SECONDARY_ARROW_TILE', 'ZONE_CARD_LIST_STYLE2_ICON_ATTR2', 'ZONE_CARD_LIST_STYLE3_ICON_ATTR2', 'ZONE_CARD_LIST_STYLE4_ICON_ATTR2', 'ZONE_CARD_LIST_STYLE5_ICON_ATTR2', 'ZONE_CARD_LIST_ZONE_BADGE_TILE_BASE', 'choice_cursor_obj_tile', 'coin_choice_cursor_arrow_tile', 'duel_field_shared_obj_palette', 'font_jp_base_table', 'gEquipEffectZoneBase', 'gFontDialogOptionTextBuffers', 'gFontDisplayTextBuffer', 'gFontJpCtx', 'gFontState', 'gP1LifePoints', 'gPrng', 'game_str_ja', 'game_str_pointer_table', 'shared_obj_text_tiles_12800']:
        raise RuntimeError('Exact ordered75 segment-equate names required')
    if static_id_authority.get('iteration_finished') is not True or all_id_authority.get('iteration_finished') is not True or all_id_authority.get('dynamic_ID_public_getter_verified') is not True:
        raise RuntimeError('Complete native BEFORE identity enumeration required')
    statics = static_id_authority['rows']
    if type(statics) is not list or len(statics) != 37929:
        raise RuntimeError('Complete37929 static authority rows')
    static_ids = []
    previous = 0
    for row in statics:
        if type(row) is not dict or set(row) != set(('id','address','name','qualified_name','type','source','dynamic','namespace_id')) or row['dynamic'] is not False or not integer(row['id']) or row['id'] <= previous:
            raise RuntimeError('Static identity DTO/type/order')
        static_ids.append(row['id'])
        previous = row['id']
    if static_id_authority['maximum_static_id'] != 40867 or static_ids[-1] != 40867:
        raise RuntimeError('Exact maximum old static identity40867')
    observed_static = all_id_authority['static_ids']
    if type(observed_static) is not list or len(observed_static) != 37929 or any(not integer(value) for value in observed_static) or observed_static != static_ids:
        raise RuntimeError('Independent native static identity lists disagree')
    expected_counts = {'iterated':84247,'static':37929,'dynamic':46318,'function_symbols':5414}
    native_static_counts = static_id_authority['counts']
    if type(native_static_counts) is not dict or set(native_static_counts) != set(expected_counts) or any(type(native_static_counts[key]) not in (int, long) or native_static_counts[key] != expected_counts[key] for key in expected_counts):
        raise RuntimeError('Strict complete static identity counts')
    counts = all_id_authority['counts']
    if type(counts) is not dict or set(counts) != set(expected_counts) or any(type(counts[key]) not in (int, long) or counts[key] != expected_counts[key] for key in expected_counts):
        raise RuntimeError('Strict complete84247 native identity counts')
    dynamics = all_id_authority['dynamic_rows']
    if type(dynamics) is not list or len(dynamics) != 46318:
        raise RuntimeError('Complete46318 dynamic authority rows')
    identities = set(static_ids)
    previous = 0
    for row in dynamics:
        if type(row) is not dict or set(row) != set(('id','address','type','source','dynamic','namespace_id')) or row['source'] != 'DEFAULT' or row['dynamic'] is not True or not integer(row['id']) or row['id'] <= previous or row['id'] in identities:
            raise RuntimeError('Dynamic identity DTO/type/order/disjointness')
        if type(row['namespace_id']) not in (int, long) or not 0 <= row['namespace_id'] < 2**63 or any(not isinstance(row[key], basestring) for key in ('address','type','source')):
            raise RuntimeError('Dynamic identity complete field types')
        identities.add(row['id'])
        previous = row['id']
    if len(identities) != 84247:
        raise RuntimeError('Complete84247 BEFORE identities')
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
        raise RuntimeError('Nullable actual Instructions must be BEFORE0 or exact POST142')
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
        raise RuntimeError('Native complete84247 BEFORE identities changed')
    return len(identities)


def capture():
    return {'status': 'F17_SEG6_READONLY_NATIVE_BUNDLE_DRAFT', 'program_name': unicode(currentProgram.getName()),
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
            'output/refine-run-20261120-f17/f17-seg6-semantic-firststage-final-v2.json'],
        'analysis_review_sha256': INPUT_HASHES['doc/dev/refine/F17-Seg-6.review.md'],
        'canonical_sha256': file_hash(require_file(
            'root-seg6-full-native-before-v1.json',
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
        'schema': 'F17_SEG6_ROOT_ONCE_SAVE_GATE_V3',
        'status': 'ROOT_F17_SEG6_IMPLEMENTATION_GATE_PASS',
        'segment': 'F17-Seg-6',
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
            'F17_SEG6_PHASE1_%s_COMPLETE' % EVIDENCE_VERSION.upper() or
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
        'segment': 'F17-Seg-6',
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
        'segment': 'F17-Seg-6',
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
        write_json('f17-seg6-%s-failures-%s.json' % (MODE, EVIDENCE_VERSION), {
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

ROOT_FULL_PRESTATE=artifact('root-seg6-full-native-before-v1.json')
PROPERTIES_BEFORE=artifact('root-seg6-full-properties-before-v1.json')
LABEL_CLOSURE_BEFORE=artifact('root-seg6-full-closure-before-v1.json')
PRIMITIVES=artifact('f17-seg6-semantic-primitives-v3.json')
NATIVE_AFTER=artifact('f17-seg6-expected-native-model-v2.json')
PROPERTY_AFTER=artifact('f17-seg6-expected-properties-model-v2.json')
LABEL_CLOSURE_AFTER=artifact('f17-seg6-expected-closure-model-v2.json')
BINDING=artifact('f17-seg6-mode-b-inputs-v3.json')
STATIC_ID_BEFORE=artifact('root-seg6-global-static-ids-v1.json')
ALL_ID_BEFORE=artifact('root-seg6-global-dynamic-ids-v1.json')
PSEUDO_BEFORE=artifact('root-seg6-pseudo-decode-v1.json')
FROZEN_ODD_IDS=set()
COLLECTOR_INPUTS=[artifact(name) for name in COLLECTOR_INPUT_NAMES]
FUTURE_PROPERTY_INPUT=artifact('root-seg6-r4-instruction-heads-input-v1.json')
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
    review=artifact('f17-seg6-semantic-review-final-v1.json')
    if review['status']!='PASS' or not strict_integer(review['finding_count'],0):raise RuntimeError('Independent semantic PASS required')
    for name in ('root-seg6-model-independent-review-v2.json','f17-seg6-source-plan-subset-review-v1.json'):
        approved=artifact(name)
        if approved['status']!='PASS' or not strict_integer(approved['finding_count'],0):raise RuntimeError('Independent frozen model/source subset PASS required')
    if (len(PRIMITIVES['words']),len(PRIMITIVES['plates']),len(PRIMITIVES['instruction_eol']),len(NEW_USER_LABELS),len(TARGET_MATERIALIZATIONS),len(SOURCE_LABEL_ADDRESSES),len(FROZEN_ODD_IDS))!=(82,6,0,100,16,82,0):raise RuntimeError('Exact approved scopes')
    literal_roles=dict((x['address'],x['name_after']) for x in PRIMITIVES['primary_changes'] if x['role']=='literal_slot_USER_primary')
    target_roles=dict((x['address'],x['name_after']) for x in PRIMITIVES['primary_changes'] if x['role']=='target_USER_primary')
    literal_policies=dict((x['address'],x['slot_label']) for x in PRIMITIVES['words'] if x['slot_label_policy']==LITERAL_LABEL_POLICY)
    target_policies=dict((x['address'],x['name']) for x in PRIMITIVES['target_plans'] if x['native_action']=='CREATE_GLOBAL_USER_PRIMARY')
    shared=dict((a,literal_roles[a]) for a in set(literal_roles)&set(target_policies))
    metadata_assert('shared source/target same names',shared,PRIMITIVES['R4']['shared_table_base_and_first_word_labels'])
    metadata_assert('exact82 literal policy and roles',literal_policies,literal_roles)
    metadata_assert('exact14 independent target roles',dict((a,n) for a,n in target_policies.items() if a not in shared),target_roles)
    join_roles=dict((x['address'],x['name_after']) for x in PRIMITIVES['primary_changes'] if x['role']=='R4_join_USER_primary')
    metadata_assert('exact4 join roles',join_roles,dict((x['address'],x['name']) for x in PRIMITIVES['join_plans']))
    if len(shared)!=2 or len(set(literal_roles)|set(target_roles)|set(join_roles))!=100:raise RuntimeError('100 unique USER labels including shared2')
    if SOURCE_LABEL_ADDRESSES!=set(int(a,16) for a in literal_roles) or TARGET_MATERIALIZATIONS!=set(int(a,16) for a in target_policies):raise RuntimeError('Exact USER role scope sets')
    if any(x['slot_label_policy']!=LITERAL_LABEL_POLICY for x in PRIMITIVES['words']):raise RuntimeError('Exact literal policies')
    if PRIMITIVES['R7'] or PRIMITIVES['section5_1'] or PRIMITIVES['signature_policy']!='DOC_ONLY_SIGNATURES; PRESERVE_COMPLETE_NATIVE_ABI; BODY_EXACTLY_PRESERVED_EXCEPT_R4_PARENT_UNION304_CODE_BYTES':raise RuntimeError('Exact R4-only structural authority')
    closure=PRIMITIVES['observer_closure']
    if not strict_integer(closure['DEFAULT_unit_seeds'],59) or not strict_integer(closure['typed_edges_to_changed_primary'],15) or not strict_integer(closure['typed_source_primary_updates'],15):raise RuntimeError('59 unchanged ordinary LABs;15typed source and target projections')
    if len(PRIMITIVES['R4']['instructions'])!=142 or len(PRIMITIVES['R4']['literal_words'])!=4 or len(PRIMITIVES['R4']['zero_padding'])!=3:raise RuntimeError('142 code4pool3pad')
    if PSEUDO_BEFORE['program_listing_and_tmode_unchanged'] is not True or PSEUDO_BEFORE['no_program_setters_used'] is not True or len(PSEUDO_BEFORE['rows'])!=142 or len(PSEUDO_BEFORE['default_reference_projections'])!=25:raise RuntimeError('Actual current readonly Pseudo authority')
    metadata_assert('Main full scope',ROOT_FULL_PRESTATE['counts'],dict(words=1407,extra_units=40824,functions=247,slots=5214,targets=223))
    metadata_assert('Tiny full scope',LABEL_CLOSURE_BEFORE['counts'],dict(seeds=5214,slots=19489,incoming=17561,typed_pointer_edges=2114))
    if len(ROOT_FULL_PRESTATE['segment_equates'])!=75 or len(PROPERTIES_BEFORE['rows'])!=33027 or PROPERTIES_BEFORE['input_instruction_slots']!=755:raise RuntimeError('Exact75 EQ views and complete Properties')
    for row in PRIMITIVES['words']:metadata_assert('word full BEFORE',BEFORE_STATES[int(row['address'],16)],row['before'])
    for row in PRIMITIVES['target_plans']:metadata_assert('target full BEFORE',BEFORE_STATES[int(row['address'],16)],row['before'])
    for row in PRIMITIVES['plates']:metadata_assert('plate complete Function BEFORE',BEFORE_FUNCTIONS[int(row['entry'],16)],row['before_full_function'])
    for row in PRIMITIVES['instruction_eol']:
        state=BEFORE_STATES[int(row['PC'],16)];metadata_assert('instruction complete BEFORE',state,row['before'])
        if state['instruction'] is None or state['eol']!=row['before_native_EOL']:raise RuntimeError('Actual instruction EOL authority')
    texts=[x['eol_after'] for x in PRIMITIVES['words']+PRIMITIVES['instruction_eol']]+[x['plate_after'] for x in PRIMITIVES['plates']]
    if len(texts)!=88 or any(not isinstance(x,basestring) or len(x)>500 or any(ord(c)>127 for c in x) for x in texts):raise RuntimeError('Exact88 ASCII comments at most500 chars')
    snapshot=read_json(SNAPSHOT_NAME);baseline=artifact('root-source-baseline-f17seg6.json')
    additions=set(['tools/ghidra-labeling/RefineF17Seg6.py']+['doc/dev/refine/F17-Seg-6.'+suffix for suffix in ('proposal.md','review.md','slots.md','plates.md')])
    if not strict_integer(snapshot['file_count'],274) or set(snapshot['files'])!=set(baseline['files'])|additions:raise RuntimeError('source274 exact membership')
    for relative,row in snapshot['files'].items():
        if not strict_sized_hash_row(row):raise RuntimeError('Strict sized snapshot row')
        if relative in baseline['files']:metadata_assert('source269 baseline row',row,baseline['files'][relative])
        for base,digest in [(ROOT,row['sha256']),(os.path.join(ROOT,snapshot['snapshot_directory']),row['snapshot_sha256'])]:
            path=os.path.join(base,relative)
            if os.path.getsize(path)!=row['size'] or file_hash(path)!=digest:raise RuntimeError('source274 live/copy drift '+relative)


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
    if len(identities)!=100 or len(set(z['id'] for z in identities.values()))!=100:raise RuntimeError('100 USER phase identities')
    return identities

def verify_created_user_labels(identities):
    if len(identities)!=100:raise RuntimeError('100 retained USER labels')
    for value,want in identities.items():
        metadata_assert('USER phase retained full symbol',symbol_row(symbols.getPrimarySymbol(toAddr(value))),want)
        metadata_assert('USER phase retained singleton',[symbol_row(x) for x in symbols.getSymbols(toAddr(value))],[want])

def apply_r4(identities):
    r4=PRIMITIVES['R4'];spans=r4['code_spans_exclusive'];code=set()
    for lo,hi in spans:code.update(range(int(lo,16),int(hi,16)))
    pseudo_heads=dict((int(x['address'],16),x['instruction']) for x in PSEUDO_BEFORE['rows'])
    if len(spans)!=6 or len(code)!=304 or len(pseudo_heads)!=142:raise RuntimeError('Exact six R4 code masks')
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
    if address_set_values(command.getDisassembledAddressSet())!=code:raise RuntimeError('R4 exact304 decoded bytes')
    for value,want in sorted(pseudo_heads.items()):
        actual=instruction_property_row(value)['instruction'];metadata_assert('R4 current Pseudo exact instruction',actual,want);COUNTS['R4_CODE']+=1
    expected_refs=PSEUDO_BEFORE['default_reference_projections']
    projected=[]
    for value in sorted(pseudo_heads):projected.extend(exact_ref_cores(value))
    wanted=[]
    for ref in expected_refs:
        row=dict(ref);row['from']='%08x'%int(row['from'],16);row['to']='%08x'%int(row['to'],16);wanted.append(row)
    metadata_assert('R4 exact25 DEFAULT reference cores',sorted_rows(projected),sorted_rows(wanted))
    COUNTS['R4_DEFAULT_REF']+=len(projected)
    body=r4['body_extension'];entry=int(body['owner_entry'],16);fn=functions.getFunctionAt(toAddr(entry))
    if fn is None:raise RuntimeError('R4 existing parent required')
    metadata_assert('R4 original parent body',body_ranges(fn),body['before_ranges_exclusive'])
    union=AddressSet(fn.getBody())
    for lo,hi in spans:union.add(toAddr(int(lo,16)),toAddr(int(hi,16)-1))
    approved=make_address_set(body['after_ranges_exclusive'])
    if union.getNumAddresses()!=1770 or address_set_values(union)!=address_set_values(approved):raise RuntimeError('Exact1770 additive parent body')
    fn.setBody(union)
    metadata_assert('R4 resulting parent ranges',body_ranges(fn),[['0x%08x'%int(lo,16),'0x%08x'%int(hi,16)] for lo,hi in body['after_ranges_exclusive']])
    COUNTS['R4_BODY']+=1
    for row in r4['literal_words']:
        value=int(row['address'],16);at=toAddr(value)
        for delta in range(4):
            here=at.add(delta)
            if listing.getInstructionContaining(here) is not None or listing.getDefinedDataContaining(here) is not None or tmode_at(here)!=0 or functions.getFunctionContaining(here) is not None:raise RuntimeError('R4 pool requires unchanged raw bytes')
        data=listing.createData(at,DWordDataType.dataType,4)
        if data is None or data.getLength()!=4 or unicode(data.getDataType().getPathName())!='/dword':raise RuntimeError('R4 four-byte DWORD')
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
    return dict(status='F17_SEG6_READONLY_NATIVE_BUNDLE_DRAFT',program_name=ROOT_FULL_PRESTATE['program_name'],function_count=ROOT_FULL_PRESTATE['function_count'],native=ROOT_FULL_PRESTATE,instruction_properties=PROPERTIES_BEFORE,label_closure=LABEL_CLOSURE_BEFORE)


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
    if len(bindings)!=100 or len(set(bindings.values()))!=100:raise RuntimeError('Distinct100 new USER identities')
    result=expected_before_bundle();result.update(native=NATIVE_AFTER,instruction_properties=PROPERTY_AFTER,label_closure=LABEL_CLOSURE_AFTER)
    return bind_dynamic(result,bindings)


def verify_post(pre):
    current=runtime_capture()
    observation_name='f17-seg6-'+MODE+'-complete-post-'+EVIDENCE_VERSION+'.json'
    # Retain complete actual observation even if a later model/count check
    # rejects it. O_EXCL never replaces a previous observation.
    atomic_write_claim(observation_name,current)
    metadata_assert('complete POST',current,expected_post_bundle(current))
    if MODE in ('apply','fullrollback'):metadata_assert('exact action counts',COUNTS,EXPECTED_COUNTS)
    return current


def verify_plan(plan,prestate_hash):
    if plan.get('status')!='F17_SEG6_PLAN_FROZEN':raise RuntimeError('Frozen runtime plan required')
    required=dict(static_generation=3,runtime_evidence_version=EVIDENCE_VERSION,script_sha256=file_hash(getSourceFile().getAbsolutePath()),prestate_sha256=prestate_hash,source_snapshot_manifest=SNAPSHOT_NAME,source_snapshot_sha256=file_hash(os.path.join(RUN,SNAPSHOT_NAME)),fresh_proof_sha256=file_hash(os.path.join(RUN,FRESH_PROOF_NAME)),counts=EXPECTED_COUNTS,analysis_freeze_sha256=ANALYSIS_FREEZE_SHA256,analysis_review_sha256=ANALYSIS_REVIEW_SHA256)
    metadata_assert('exact runtime plan',plan,dict(required,status='F17_SEG6_PLAN_FROZEN'))
    proof=read_json(FRESH_PROOF_NAME)
    if proof.get('status')!='PASS' or proof.get('fresh_sha256')!=prestate_hash or proof.get('script_sha256')!=required['script_sha256']:raise RuntimeError('Fresh proof binding')

def receipt_bindings(save_authorization=None):
    result = {
        'script_sha256': file_hash(getSourceFile().getAbsolutePath()),
        'plan_sha256': file_hash(os.path.join(RUN, PLAN_NAME)),
        'fresh_sha256': file_hash(os.path.join(RUN, PRESTATE_NAME)),
        'fresh_proof_sha256': file_hash(os.path.join(RUN, FRESH_PROOF_NAME)),
        'source_snapshot_sha256': file_hash(os.path.join(RUN, SNAPSHOT_NAME)),
        'freeze_sha256': INPUT_HASHES['output/refine-run-20261120-f17/f17-seg6-semantic-firststage-final-v2.json'],
        'review_sha256': INPUT_HASHES['doc/dev/refine/F17-Seg-6.review.md'],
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
    print('STATUS: OK PRESTATE native247 states5214 props33027 Tiny19489')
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
    write_json('f17-seg6-dry-%s.json' % EVIDENCE_VERSION, payload)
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
        tx = currentProgram.startTransaction('F17-Seg-6 approved materialization')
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
        write_json('f17-seg6-%s-%s.json' % (MODE, EVIDENCE_VERSION), payload)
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
        write_json('f17-seg6-%s-failure-%s.json' % (MODE, EVIDENCE_VERSION),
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
    write_json('f17-seg6-persisted-check-%s.json' % EVIDENCE_VERSION, payload)
    print('STATUS: OK CHECK FAIL=0')




