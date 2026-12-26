@ =============================================================================
@ IWRAM 变量符号常量
@ 数据来源: refs/datacrystal-um2006/ram-map.md
@ =============================================================================

.equ gIntrTable,      0x03000000  @ 中断函数指针表 (IntrMain 据中断优先级取槽; 13 槽)
.equ gPrng,           0x03000040  @ 4 B  伪随机数发生器状态
.equ gFrameCounter,   0x03000240  @ 4 B  帧计数器
.equ gDemoSceneInitPhase, 0x03000244  @ 4 B  demo 场景 init 阶段打包字 (bits[21:14]=phase idx)
                                  @ step_demo_scene_phase 经 gPrng+0x204 访问 (无直接字面量槽; 参考用)
.equ INTR_VECTOR,     0x03007ffc  @ BIOS IRQ handler 向量槽 (crt0 写入 IntrMain 地址)
.equ pack_ui_state,   0x03005850  @ pack scene state struct; offset 0x10 = u16 state field
.equ gOamAttrBuildBuf,0x030007f8  @ OAM 属性构建暂存缓冲 (128 项 × 8 B = 0x400 B, 紧邻 gIg2dUsedCellAnm)
                                  @ setup_isd_cell_anim_oam_entry/setup_decimal_digit_oam_batch 构建

@ -----------------------------------------------------------------------------
@ NNS G2D (IG2D) 资源加载管理器 (源 GL/IG2D_Main.c)
@ used-count 计数器 + 缓冲池基址; reset_ig2d_load_counters 清 3 个计数器
@ -----------------------------------------------------------------------------
.equ gIg2dUsedCellAnm, 0x03000bf8  @ s32 已用 CellAnm 槽数 (max NELEMS(CellAnmBank)=0x40)
.equ gIg2dUsedNceBuff, 0x03000bfc  @ s32 已用 NceBuff 槽数 (max IG2D_LOAD_ANM_MAX=2)
.equ gIg2dUsedNanBuff, 0x03000c00  @ s32 已用 NanBuff/char-data 槽数 (max IG2D_LOAD_ANM_MAX=2)
.equ gIg2dNceBuffBase, 0x03000c08  @ NceBuff 缓冲池基址 (slot = base + count*0x1000)
.equ gIg2dCharPoolBase,0x03002c08  @ char-data 缓冲池基址 (slot = base + count*0x1000)

@ Seg-8 addition: IWRAM OBJ attribute scratch buffer
.equ IWRAM_OBJ_SCRATCH_BUF,       0x03000288  @ IWRAM OBJ attribute scratch buffer (0x118 bytes); 4 ROM refs
@ Seg-9 addition: campaign OAM attribute buffer mid-point (gPrng+0x20c absolute)
.equ tick_campaign_card_selector_oam_attr_buf, 0x0300024c  @ gPrng+0x20c; OAM attr buf accessed as table base; 1 ROM ref
.equ gKeyInputHeld, 0x03000186
.equ gOamWriteBufferPtr, 0x030001fc

@ F20-Seg-5 串行链路小块工作区
.equ gSioLinkWork, 0x030003a0

@ F20-Seg-6 禁限卡与链路工作区
.equ gSioLinkRxRegs, 0x030007a4
.equ gOamAffineSlotCounter, 0x03004c08

@ F20-Seg-7 串行链路工作区
.equ gSioLinkTxRecord, 0x030003a8
.equ gSioLinkTxRecordPayload, 0x030003aa
.equ gSioLinkRxAssembly, 0x0300044c
.equ gSioLinkCompletedRxPtr, 0x030006f8
.equ gSioLinkChunkCounts, 0x030007b0
.equ gSioLinkChunkCursors, 0x030007b4
.equ gSioLinkPlayerLoop, 0x030007bc
.equ gSioLinkFrameChecksum, 0x030007d2
.equ gSioLinkPollPackets, 0x030007d6

@ F21-Seg-1 初始化、输入历史和显存写入
.equ gSoundEngineStatePtr, 0x03000020
.equ gIwramIntrMain, 0x03000044
.equ gSceneFrameFlags, 0x03000184
.equ gInputHistoryControl, 0x03000193
.equ GPRNG_INPUT_RING_CONTROL_OFFSET, 0x00000153
.equ FRAME_ACTIVE_COUNTER_VALUE_MASK, 0x7fffffff
.equ SCENE_FRAME_REENTRY_CLEAR_MASK, 0x0000fffd
.equ SCENE_FRAME_FLAGS_TO_GPRNG_BIAS, 0xfffffebc
.equ SCENE_FRAME_READY_CLEAR_MASK, 0x0000fffe
.equ IWRAM_IRQ_BASE_BIOS_PARITY_OFFSET, 0x00000236

@ F21-Seg-2 字面量
.equ gCallbackSearchLastIndex, 0x030001b6

@ F23-Seg-4
.equ SOUND_ENGINE_DMA_ROUTE_FLAG_CLEAR, 0xffef  @ 清声音引擎 +0x364 半字 bit 4 的路由标记。
.equ SOUND_ENGINE_TIMER_RATE_OFFSET, 0x38a  @ gSoundEngineState 的 Timer 0 速率索引字节偏移。
.equ gSoundDmaSourceSlots, 0x300546c  @ 12 个 DMA 源记录，步长 0x1c。
.equ gSoundFifoDmaBuffer, 0x30055c0  @ FIFO DMA 两段连续源缓冲，每段 0x20 字节。
.equ gSoundDmaResetData, 0x3005648  @ DMA3 复制 8 个半字的声音重置数据目标。
.equ gSoundMixerArmImage, 0x3004c0c  @ DMA3 装载的 ARM 混音镜像入口。
.equ gSoundEngineState, 0x30050cc  @ IWRAM 声音引擎状态，+0x364 控制半字。
.equ gSoundFreqSlots, 0x3005608  @ 三个频率槽，步长 0x14。
.equ gSoundDmaPrimeSink, 0x30055bc  @ 声音 DMA1/2 启动前的固定写入目标。
.equ gSoundMixerControl, 0x3005644  @ 声音混音控制字，初始化频率槽前清零。
