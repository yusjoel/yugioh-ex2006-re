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

@ F23-Seg-5
.equ SOUND_CHANNEL_LOOP_COUNTERS_OFFSET, 0x242  @ 次级声道 0 的 +0x1e 循环计数，后续记录步长 0x28。
.equ SOUND_CHANNEL_FLAGS_OFFSET, 0x243  @ 次级声道 0 的 +0x1f 标志，后续记录步长 0x28。
.equ SOUND_ENGINE_DURATION_SCALE_Q8_OFFSET, 0x376  @ 把主声道延时命令转换为 tick 的 Q8 乘数。
.equ SOUND_ENGINE_FADE_TARGET_LEVEL_OFFSET, 0x381  @ 乘有符号序列增益前的淡变目标电平。
.equ SOUND_ENGINE_CHANNEL_ACTIVITY_OFFSET, 0x382  @ 活动次级声道掩码半字，每声道间隔两位。
.equ SOUND_ENGINE_PREV_FADE_LEVEL_OFFSET, 0x385  @ 主 tick 入口保存的淡变电平高字节。
.equ SOUND_ENGINE_SEQUENCE_GAIN_OFFSET, 0x389  @ 次级序列的增益值，汇合点从 +0x384 复制。
.equ SOUND_ENGINE_SLOT2_NOTE_OFFSET, 0x37a  @ 引擎中的 slot 2 音符参数，次级声道起步时按有符号半字读取。
.equ SOUND_STEREO_GAINS_FULL, 0x3f3f  @ 左右输出增益字节均为 0x3f。
.equ SOUND_SEQUENCE_PITCH_DELTA_BIAS, 0xfffffc00  @ 从编码的相对音高减去 0x400。
.equ SOUND_SEQUENCE_PITCH_BIT14_CLEAR, 0xffffbfff  @ 从已保存音高半字清位 14。
.equ SOUND_SEQUENCE_PITCH_BIT15_MARKER, 0xffff8000  @ 将输入字节写成带位 15 标记的输出半字。
.equ SOUND_ENGINE_FADE_LEVEL_BYTE_OFFSET, 0x37f  @ 当前 Q8 淡变电平半字的整数高字节。
.equ SOUND_ENGINE_TICK_FLAGS_CLEAR_MASK, 0xf7f7  @ 主 tick 开始时清控制半字位 3、11。
.equ SOUND_ENGINE_FADE_LEVEL_Q8_OFFSET, 0x37e  @ 当前 Q8 淡变电平半字。
.equ SOUND_ENGINE_FADE_ZERO_FLAGS_CLEAR_MASK, 0xf3f7  @ 淡变差值和低电平半字节为零时清控制位 3、10、11。
.equ SOUND_MIXER_ACTIVE_MASK_LOW24, 0xffffff  @ 混音控制字只接收剔除另一槽掩码后的低 24 位。
.equ SOUND_ENGINE_STOP_FLAGS_CLEAR_MASK, 0xffffbf7e  @ 停止序列的输出路径清控制半字位 0、7、14。
.equ SOUND_ENGINE_PREV_PRIMARY_GAIN_OFFSET, 0x39f  @ 上一次主声道增益，重置为 0x80。
.equ SOUND_ENGINE_PRIMARY_GAIN_OFFSET, 0x39e  @ 主声道增益，0xfb 命令写入。
.equ SOUND_ENGINE_DURATION_FRACTION_OFFSET, 0x39d  @ Q8 延时累加器的小数余量字节。
.equ SOUND_SEQUENCE_SAMPLE_ENTRY_MASK, 0x83ff  @ 样本表半字保留位 0..9 和位 15。
.equ SOUND_SEQUENCE_SAMPLE_FLAGS_CLEAR_MASK, 0xffffafff  @ 样本表半字清位 12、14。
.equ SOUND_SEQUENCE_SAMPLE_BIT12_CLEAR, 0xffffefff  @ 选中的样本半字先置位 15，再清位 12。
.equ SOUND_SEQUENCE_PITCH_OFFSET_LIMIT, 0xfff  @ 主序列的音高偏移上限，超过则清零基值。
.equ SOUND_ENGINE_ACTIVE_SEQUENCE_ID_OFFSET, 0x36a  @ 当前序列组编号，有符号半字，索引 0x24 B 记录。
.equ SOUND_ENVELOPE_ATTACK_NUMERATOR_BASE, 0x10f  @ 起音包络乘法分子为此值减剩余计数。

@ F23-Seg-6
.equ SOUND_ENGINE_SECONDARY_ACTIVE_CLEAR_MASK, 0xffbf  @ 清引擎控制字位 6，次级活动声道为空时用。
.equ SOUND_SAMPLE_ID_MASK, 0xfff  @ 样本半字低 12 位 ID。
.equ SOUND_REQUEST_ID_MASK, 0xfff  @ 待分配音效请求低 12 位 ID，与样本 ID 域分开。
.equ SOUND_ENGINE_LAST_CHANNEL_FLAGS_OFFSET, 0x35b  @ 次级声道末槽 +0x1f 标志的引擎内偏移。
.equ SOUND_REQUEST_GAIN_OFFSET, 0x387  @ 待分配次级声道的 Q4 增益乘数。
.equ SOUND_REQUEST_BASE_PITCH_OFFSET, 0x36e  @ 待分配音效基准音高，提交到次级槽 +0x1a。
.equ SOUND_REQUEST_PITCH_STEP_OFFSET, 0x372  @ 待分配音效每步音高变化，提交到次级槽 +0x16。
.equ SOUND_ENGINE_ALLOCATION_FLAGS_CLEAR_MASK, 0xeffb  @ 音效分配结束清引擎控制位 2、12。
.equ SOUND_ENGINE_PENDING_SEQUENCE_ID_OFFSET, 0x366  @ 待开始的主音序 ID 半字，成功开始时清为 -1。
.equ SOUND_SEQUENCE_INITIAL_FADE_STEP_OFFSET, 0x386  @ 主音序待开始的淡变步长，非零时复制到 +0x380。
.equ SOUND_SEQUENCE_SOURCE_CHANNEL_PLUS_ONE_OFFSET, 0x38b  @ 主音序可选源声道编号加一，零禁用。
.equ SOUND_ENGINE_SEQUENCE_START_FLAGS_CLEAR_MASK, 0xafff  @ 主音序切换置活动位之后清控制位 12、14。
.equ SOUND_ENGINE_CONTROL_BIT8_CLEAR_MASK, 0xfeff  @ 引擎请求清除控制位 8。
.equ gSoundSecondaryChannelSlots, 0x30052f0  @ 次级声音声道数组基址，8 槽，各 0x28 字节。
.equ SOUND_REQUEST_STEREO_GAIN_SECOND_OFFSET, 0x37d  @ 待分配音效的第二侧增益字节。

@ F23-Seg-7
.equ SOUND_SAMPLE_LENGTH_MASK, 0xffffff  @ 压缩采样头的长度低 24 位。
.equ SOUND_ENGINE_BLOCKING_FLAG_CLEAR, 0xdfff  @ 同步处理结束时清声音引擎控制位 13。
.equ SOUND_DELAY_LARGE_BUFFER_LAST_BYTE, 0x3fff  @ 两个 0x2000 字节环形延迟缓冲的合计清零上界。
.equ SOUND_DELAY_SMALL_BUFFER_LAST_BYTE, 0x1fff  @ 单个 0x2000 字节延迟缓冲的最后字节下标。
.equ SOUND_ADPCM_SAMPLE_MAX, 0x7fff  @ IMA ADPCM 解码器有符号半字上饱和值。

@ F23-Seg-8
.equ gIwramSramReadRoutine, 0x30056f8  @ 从 ROM 复制的 SRAM 读取 Thumb 存放地址，入口标记另加一。
.equ gIwramSramVerifyRoutine, 0x3005658  @ 从 ROM 复制的 SRAM 验证 Thumb 存放地址，入口标记另加一。

@ F24-Seg-5
.equ gSemihostStdinHandle, 0x300577c  @ 监视器终端标准输入的宿主句柄。
.equ gSemihostStdoutHandle, 0x3005780  @ 监视器终端标准输出的宿主句柄。
.equ gSemihostStderrHandle, 0x3005784  @ 监视器终端标准错误的宿主句柄。
.equ gSemihostHandleSlots, 0x3005788  @ 20 项宿主句柄追踪表，每项 8 B 依次为句柄和位置。

@ F24-Seg-6
.equ gNewlibHeapBreak, 0x3005778  @ _sbrk 管理的 IWRAM 当前 break 字槽。
.equ gNewlibHeapStart, 0x3005f78  @ 当前 break 为零时写入的 IWRAM 初始 break 地址。

@ F24-Seg-7
.equ gLibgccInvalidDoubleParts, 0x3005828  @ libgcc binary64 无效运算路径交给 __pack_d 的共享 parts 记录。

@ F24-Seg-9
.equ gLibgccInvalidFloatParts, 0x3005840  @ libgcc binary32 无效运算路径交给 __pack_f 的共享 parts 记录。
