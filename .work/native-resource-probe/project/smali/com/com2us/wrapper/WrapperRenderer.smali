.class public Lcom/com2us/wrapper/WrapperRenderer;
.super Ljava/lang/Object;
.source "WrapperRenderer.java"

# interfaces
.implements Landroid/opengl/GLSurfaceView$Renderer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/wrapper/WrapperRenderer$CUnlockReceiver;
    }
.end annotation


# static fields
.field public static final STATE_DESTROY:I = 0x6

.field public static final STATE_PAUSED:I = 0x2

.field public static final STATE_PAUSE_NATIVE:I = 0x1

.field public static final STATE_PAUSE_START:I = 0x0

.field public static final STATE_RESUME:I = 0x5

.field public static final STATE_RESUME_END:I = 0x4

.field public static final STATE_RESUME_START:I = 0x3

.field protected static isResumeCletAddQueue:Z

.field protected static mIsConfirmQueueEvent:Z


# instance fields
.field private AppUpTime:[I

.field private GMTOffsetTime:I

.field private final MAX_NUM_OF_TIMER:I

.field private SystemCurrentTime:[J

.field protected activity:Lcom/com2us/wrapper/WrapperActivity;

.field private firetimeList:[J

.field private initialTime:J

.field private intervaltimeList:[J

.field protected isFinish:Z

.field protected isNative:Z

.field protected isPaused:Z

.field protected isRendererInit:Z

.field private losstimeList:[J

.field protected mModuleManager:Lcom/com2us/module/ModuleManager;

.field private maxIndex:I

.field private pauseBGMID:I

.field protected rendererState:I

.field protected soundManager:Lcom/com2us/wrapper/SoundManager;

.field private timerList:[I

.field protected unlockReceiver:Lcom/com2us/wrapper/WrapperRenderer$CUnlockReceiver;

.field protected wrapperData:Lcom/com2us/wrapper/WrapperData;

.field protected wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

.field protected wrapperJinterface:Lcom/com2us/wrapper/WrapperJinterface;

.field protected wrapperView:Landroid/opengl/GLSurfaceView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 66
    const/4 v0, 0x0

    sput-boolean v0, Lcom/com2us/wrapper/WrapperRenderer;->isResumeCletAddQueue:Z

    .line 68
    const/4 v0, 0x1

    sput-boolean v0, Lcom/com2us/wrapper/WrapperRenderer;->mIsConfirmQueueEvent:Z

    .line 20
    return-void
.end method

.method public constructor <init>(Landroid/opengl/GLSurfaceView;Lcom/com2us/wrapper/WrapperActivity;)V
    .locals 6
    .param p1, "_wrapperView"    # Landroid/opengl/GLSurfaceView;
    .param p2, "_activity"    # Lcom/com2us/wrapper/WrapperActivity;

    .prologue
    const/4 v5, 0x5

    const/4 v4, 0x1

    const/4 v3, -0x1

    const/4 v2, 0x0

    const/16 v1, 0x20

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->MAX_NUM_OF_TIMER:I

    .line 45
    new-array v0, v4, [J

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer;->SystemCurrentTime:[J

    .line 46
    new-array v0, v4, [I

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer;->AppUpTime:[I

    .line 47
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer;->timerList:[I

    .line 48
    new-array v0, v1, [J

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer;->intervaltimeList:[J

    .line 49
    new-array v0, v1, [J

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer;->firetimeList:[J

    .line 50
    new-array v0, v1, [J

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer;->losstimeList:[J

    .line 51
    iput v3, p0, Lcom/com2us/wrapper/WrapperRenderer;->maxIndex:I

    .line 53
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/com2us/wrapper/WrapperRenderer;->initialTime:J

    .line 54
    iput v3, p0, Lcom/com2us/wrapper/WrapperRenderer;->GMTOffsetTime:I

    .line 56
    iput v3, p0, Lcom/com2us/wrapper/WrapperRenderer;->pauseBGMID:I

    .line 59
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer;->unlockReceiver:Lcom/com2us/wrapper/WrapperRenderer$CUnlockReceiver;

    .line 61
    iput-boolean v2, p0, Lcom/com2us/wrapper/WrapperRenderer;->isRendererInit:Z

    .line 62
    iput-boolean v2, p0, Lcom/com2us/wrapper/WrapperRenderer;->isPaused:Z

    .line 63
    iput v5, p0, Lcom/com2us/wrapper/WrapperRenderer;->rendererState:I

    .line 64
    iput-boolean v2, p0, Lcom/com2us/wrapper/WrapperRenderer;->isNative:Z

    .line 65
    iput-boolean v2, p0, Lcom/com2us/wrapper/WrapperRenderer;->isFinish:Z

    .line 75
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->getInstance()Lcom/com2us/wrapper/WrapperJinterface;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer;->wrapperJinterface:Lcom/com2us/wrapper/WrapperJinterface;

    .line 76
    invoke-static {}, Lcom/com2us/wrapper/WrapperEventHandler;->getInstance()Lcom/com2us/wrapper/WrapperEventHandler;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    .line 77
    invoke-static {}, Lcom/com2us/wrapper/SoundManager;->getInstance()Lcom/com2us/wrapper/SoundManager;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer;->soundManager:Lcom/com2us/wrapper/SoundManager;

    .line 78
    invoke-static {}, Lcom/com2us/wrapper/WrapperData;->getInstance()Lcom/com2us/wrapper/WrapperData;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer;->wrapperData:Lcom/com2us/wrapper/WrapperData;

    .line 79
    invoke-static {}, Lcom/com2us/module/ModuleManager;->getInstance()Lcom/com2us/module/ModuleManager;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer;->mModuleManager:Lcom/com2us/module/ModuleManager;

    .line 87
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperRenderer;->wrapperView:Landroid/opengl/GLSurfaceView;

    .line 88
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer;->wrapperView:Landroid/opengl/GLSurfaceView;

    invoke-virtual {v0, p0}, Landroid/opengl/GLSurfaceView;->setRenderer(Landroid/opengl/GLSurfaceView$Renderer;)V

    .line 89
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer;->wrapperView:Landroid/opengl/GLSurfaceView;

    invoke-virtual {v0, v4}, Landroid/opengl/GLSurfaceView;->setFocusableInTouchMode(Z)V

    .line 90
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer;->wrapperView:Landroid/opengl/GLSurfaceView;

    new-instance v1, Lcom/com2us/wrapper/WrapperRenderer$1;

    invoke-direct {v1, p0}, Lcom/com2us/wrapper/WrapperRenderer$1;-><init>(Lcom/com2us/wrapper/WrapperRenderer;)V

    invoke-virtual {v0, v1}, Landroid/opengl/GLSurfaceView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 96
    iput-object p2, p0, Lcom/com2us/wrapper/WrapperRenderer;->activity:Lcom/com2us/wrapper/WrapperActivity;

    .line 97
    iput v5, p0, Lcom/com2us/wrapper/WrapperRenderer;->rendererState:I

    .line 98
    return-void
.end method

.method static synthetic access$0()V
    .locals 0

    .prologue
    .line 27
    invoke-static {}, Lcom/com2us/wrapper/WrapperRenderer;->nativeDone()V

    return-void
.end method

.method private getAvailableIndex()I
    .locals 2

    .prologue
    .line 494
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->timerList:[I

    array-length v1, v1

    if-lt v0, v1, :cond_1

    .line 500
    const/4 v0, -0x1

    .end local v0    # "i":I
    :cond_0
    :goto_1
    return v0

    .line 495
    .restart local v0    # "i":I
    :cond_1
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->timerList:[I

    aget v1, v1, v0

    if-nez v1, :cond_2

    .line 496
    iget v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->maxIndex:I

    if-ge v1, v0, :cond_0

    .line 497
    iput v0, p0, Lcom/com2us/wrapper/WrapperRenderer;->maxIndex:I

    goto :goto_1

    .line 494
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private static native nativeCheckQueueEvent()V
.end method

.method private static native nativeDone()V
.end method

.method private static native nativeEvent(IIII)V
.end method

.method private static native nativeInit([J[I[I[FLjava/lang/Object;)V
.end method

.method private static native nativePause()V
.end method

.method private static native nativePreInit([III)V
.end method

.method private static native nativeReDraw()V
.end method

.method private static native nativeRender(I)V
.end method

.method private static native nativeResume()V
.end method

.method private static native nativeResumeClet()V
.end method


# virtual methods
.method protected CheckQueueEvent()V
    .locals 0

    .prologue
    .line 281
    invoke-static {}, Lcom/com2us/wrapper/WrapperRenderer;->nativeCheckQueueEvent()V

    .line 282
    return-void
.end method

.method public Flush()V
    .locals 0

    .prologue
    .line 542
    return-void
.end method

.method public InappPurchase()V
    .locals 0

    .prologue
    .line 575
    return-void
.end method

.method public SetTimer(IJJ)V
    .locals 4
    .param p1, "timerID"    # I
    .param p2, "firetime"    # J
    .param p4, "intervaltime"    # J

    .prologue
    const-wide/16 v2, 0x0

    .line 505
    const/4 v0, 0x0

    .local v0, "idx":I
    :goto_0
    iget v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->maxIndex:I

    if-le v0, v1, :cond_0

    .line 513
    invoke-direct {p0}, Lcom/com2us/wrapper/WrapperRenderer;->getAvailableIndex()I

    move-result v0

    .line 514
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->timerList:[I

    aput p1, v1, v0

    .line 515
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->intervaltimeList:[J

    aput-wide p4, v1, v0

    .line 516
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->firetimeList:[J

    aput-wide p2, v1, v0

    .line 517
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->losstimeList:[J

    aput-wide v2, v1, v0

    .line 518
    :goto_1
    return-void

    .line 506
    :cond_0
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->timerList:[I

    aget v1, v1, v0

    if-ne v1, p1, :cond_1

    .line 507
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->intervaltimeList:[J

    aput-wide p4, v1, v0

    .line 508
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->firetimeList:[J

    aput-wide p2, v1, v0

    .line 509
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->losstimeList:[J

    aput-wide v2, v1, v0

    goto :goto_1

    .line 505
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public UnsetTimer(I)V
    .locals 5
    .param p1, "timerID"    # I

    .prologue
    const-wide/16 v3, 0x0

    .line 521
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->maxIndex:I

    if-le v0, v1, :cond_1

    .line 535
    :cond_0
    :goto_1
    return-void

    .line 522
    :cond_1
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->timerList:[I

    aget v1, v1, v0

    if-ne v1, p1, :cond_3

    .line 523
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->timerList:[I

    const/4 v2, 0x0

    aput v2, v1, v0

    .line 524
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->intervaltimeList:[J

    aput-wide v3, v1, v0

    .line 525
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->firetimeList:[J

    aput-wide v3, v1, v0

    .line 526
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->losstimeList:[J

    aput-wide v3, v1, v0

    .line 527
    iget v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->maxIndex:I

    if-ne v0, v1, :cond_3

    .line 529
    :cond_2
    iget v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->maxIndex:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->maxIndex:I

    .line 530
    iget v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->maxIndex:I

    if-ltz v1, :cond_0

    .line 531
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->timerList:[I

    iget v2, p0, Lcom/com2us/wrapper/WrapperRenderer;->maxIndex:I

    aget v1, v1, v2

    if-eqz v1, :cond_2

    goto :goto_1

    .line 521
    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public UpdateCurTime()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 538
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer;->SystemCurrentTime:[J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget v3, p0, Lcom/com2us/wrapper/WrapperRenderer;->GMTOffsetTime:I

    int-to-long v3, v3

    add-long/2addr v1, v3

    aput-wide v1, v0, v5

    .line 539
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer;->AppUpTime:[I

    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->SystemCurrentTime:[J

    aget-wide v1, v1, v5

    iget-wide v3, p0, Lcom/com2us/wrapper/WrapperRenderer;->initialTime:J

    sub-long/2addr v1, v3

    long-to-int v1, v1

    aput v1, v0, v5

    .line 540
    return-void
.end method

.method public confirmQueueEvent()V
    .locals 1

    .prologue
    .line 72
    const/4 v0, 0x1

    sput-boolean v0, Lcom/com2us/wrapper/WrapperRenderer;->mIsConfirmQueueEvent:Z

    .line 73
    return-void
.end method

.method public getRendererState()I
    .locals 1

    .prologue
    .line 551
    iget v0, p0, Lcom/com2us/wrapper/WrapperRenderer;->rendererState:I

    return v0
.end method

.method public onDestroy()V
    .locals 3

    .prologue
    .line 349
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->isPaused:Z

    .line 351
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->maxIndex:I

    if-le v0, v1, :cond_0

    .line 353
    const/4 v1, -0x1

    iput v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->maxIndex:I

    .line 355
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->activity:Lcom/com2us/wrapper/WrapperActivity;

    new-instance v2, Lcom/com2us/wrapper/WrapperRenderer$5;

    invoke-direct {v2, p0}, Lcom/com2us/wrapper/WrapperRenderer$5;-><init>(Lcom/com2us/wrapper/WrapperRenderer;)V

    invoke-virtual {v1, v2}, Lcom/com2us/wrapper/WrapperActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 394
    const/4 v1, 0x6

    iput v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->rendererState:I

    .line 395
    return-void

    .line 352
    :cond_0
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->timerList:[I

    const/4 v2, 0x0

    aput v2, v1, v0

    .line 351
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 1
    .param p1, "gl"    # Ljavax/microedition/khronos/opengles/GL10;

    .prologue
    .line 400
    iget-boolean v0, p0, Lcom/com2us/wrapper/WrapperRenderer;->isPaused:Z

    if-eqz v0, :cond_1

    .line 409
    :cond_0
    :goto_0
    return-void

    .line 403
    :cond_1
    invoke-virtual {p0}, Lcom/com2us/wrapper/WrapperRenderer;->process()V

    .line 405
    iget-boolean v0, p0, Lcom/com2us/wrapper/WrapperRenderer;->isPaused:Z

    if-nez v0, :cond_0

    .line 408
    invoke-static {}, Lcom/com2us/wrapper/WrapperRenderer;->nativeReDraw()V

    goto :goto_0
.end method

.method protected onNativePause()V
    .locals 2

    .prologue
    .line 286
    invoke-virtual {p0}, Lcom/com2us/wrapper/WrapperRenderer;->UpdateCurTime()V

    .line 287
    invoke-static {}, Lcom/com2us/wrapper/WrapperRenderer;->nativePause()V

    .line 289
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer;->mModuleManager:Lcom/com2us/module/ModuleManager;

    invoke-virtual {v0}, Lcom/com2us/module/ModuleManager;->onCletPaused()V

    .line 291
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer;->soundManager:Lcom/com2us/wrapper/SoundManager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/com2us/wrapper/SoundManager;->StopCurrent(Z)V

    .line 292
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer;->soundManager:Lcom/com2us/wrapper/SoundManager;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/com2us/wrapper/SoundManager;->GetCurrentPlaying(Z)I

    move-result v0

    iput v0, p0, Lcom/com2us/wrapper/WrapperRenderer;->pauseBGMID:I

    .line 293
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer;->soundManager:Lcom/com2us/wrapper/SoundManager;

    iget v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->pauseBGMID:I

    invoke-virtual {v0, v1}, Lcom/com2us/wrapper/SoundManager;->GetCurrentState(I)I

    move-result v0

    if-nez v0, :cond_0

    .line 294
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer;->soundManager:Lcom/com2us/wrapper/SoundManager;

    iget v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->pauseBGMID:I

    invoke-virtual {v0, v1}, Lcom/com2us/wrapper/SoundManager;->SoundPause(I)I

    .line 295
    :cond_0
    return-void
.end method

.method protected onNativeResume()V
    .locals 1

    .prologue
    .line 299
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer;->wrapperData:Lcom/com2us/wrapper/WrapperData;

    invoke-virtual {v0}, Lcom/com2us/wrapper/WrapperData;->isAppRunning()Z

    move-result v0

    if-nez v0, :cond_0

    .line 304
    :goto_0
    return-void

    .line 302
    :cond_0
    invoke-virtual {p0}, Lcom/com2us/wrapper/WrapperRenderer;->UpdateCurTime()V

    .line 303
    invoke-static {}, Lcom/com2us/wrapper/WrapperRenderer;->nativeResume()V

    goto :goto_0
.end method

.method protected onNativeResumeClet()V
    .locals 3

    .prologue
    const/4 v2, -0x1

    .line 308
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer;->wrapperData:Lcom/com2us/wrapper/WrapperData;

    invoke-virtual {v0}, Lcom/com2us/wrapper/WrapperData;->isAppRunning()Z

    move-result v0

    if-nez v0, :cond_0

    .line 323
    :goto_0
    return-void

    .line 311
    :cond_0
    iget v0, p0, Lcom/com2us/wrapper/WrapperRenderer;->pauseBGMID:I

    if-eq v0, v2, :cond_1

    .line 313
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer;->soundManager:Lcom/com2us/wrapper/SoundManager;

    iget v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->pauseBGMID:I

    invoke-virtual {v0, v1}, Lcom/com2us/wrapper/SoundManager;->SoundResume(I)I

    .line 314
    iput v2, p0, Lcom/com2us/wrapper/WrapperRenderer;->pauseBGMID:I

    .line 317
    :cond_1
    invoke-virtual {p0}, Lcom/com2us/wrapper/WrapperRenderer;->UpdateCurTime()V

    .line 318
    invoke-static {}, Lcom/com2us/wrapper/WrapperRenderer;->nativeResumeClet()V

    .line 320
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer;->mModuleManager:Lcom/com2us/module/ModuleManager;

    invoke-virtual {v0}, Lcom/com2us/module/ModuleManager;->onCletResumed()V

    .line 322
    invoke-virtual {p0}, Lcom/com2us/wrapper/WrapperRenderer;->InappPurchase()V

    goto :goto_0
.end method

.method public onPause()V
    .locals 3

    .prologue
    .line 102
    iget v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->rendererState:I

    const/4 v2, 0x6

    if-ne v1, v2, :cond_2

    .line 147
    :cond_0
    :goto_0
    return-void

    .line 108
    :cond_1
    const-wide/16 v1, 0x32

    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 105
    :cond_2
    :goto_1
    iget-boolean v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->isRendererInit:Z

    if-eqz v1, :cond_1

    .line 115
    iget v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->rendererState:I

    const/4 v2, 0x2

    if-eq v1, v2, :cond_0

    .line 118
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->GetTexStoreEnable()Z

    move-result v1

    if-nez v1, :cond_4

    .line 119
    invoke-virtual {p0}, Lcom/com2us/wrapper/WrapperRenderer;->onDestroy()V

    goto :goto_0

    .line 109
    :catch_0
    move-exception v0

    .line 111
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_1

    .line 124
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :cond_3
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-virtual {v1}, Lcom/com2us/wrapper/WrapperEventHandler;->getEvent()Lcom/com2us/wrapper/EventItem;

    .line 123
    :cond_4
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-virtual {v1}, Lcom/com2us/wrapper/WrapperEventHandler;->isEventEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 126
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->wrapperView:Landroid/opengl/GLSurfaceView;

    new-instance v2, Lcom/com2us/wrapper/WrapperRenderer$2;

    invoke-direct {v2, p0}, Lcom/com2us/wrapper/WrapperRenderer$2;-><init>(Lcom/com2us/wrapper/WrapperRenderer;)V

    invoke-virtual {v1, v2}, Landroid/opengl/GLSurfaceView;->queueEvent(Ljava/lang/Runnable;)V

    .line 146
    const/4 v1, 0x0

    iput v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->rendererState:I

    goto :goto_0
.end method

.method public onResume()V
    .locals 4

    .prologue
    .line 151
    :goto_0
    iget v2, p0, Lcom/com2us/wrapper/WrapperRenderer;->rendererState:I

    if-eqz v2, :cond_1

    iget v2, p0, Lcom/com2us/wrapper/WrapperRenderer;->rendererState:I

    const/4 v3, 0x1

    if-eq v2, v3, :cond_1

    .line 161
    iget-object v2, p0, Lcom/com2us/wrapper/WrapperRenderer;->wrapperView:Landroid/opengl/GLSurfaceView;

    iget-object v3, p0, Lcom/com2us/wrapper/WrapperRenderer;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-virtual {v2, v3}, Landroid/opengl/GLSurfaceView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 162
    iget-object v2, p0, Lcom/com2us/wrapper/WrapperRenderer;->wrapperView:Landroid/opengl/GLSurfaceView;

    invoke-virtual {v2}, Landroid/opengl/GLSurfaceView;->onResume()V

    .line 164
    :goto_1
    iget-object v2, p0, Lcom/com2us/wrapper/WrapperRenderer;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-virtual {v2}, Lcom/com2us/wrapper/WrapperEventHandler;->isEventEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 167
    iget-boolean v2, p0, Lcom/com2us/wrapper/WrapperRenderer;->isPaused:Z

    if-eqz v2, :cond_0

    .line 169
    const/4 v2, 0x3

    iput v2, p0, Lcom/com2us/wrapper/WrapperRenderer;->rendererState:I

    .line 171
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/com2us/wrapper/WrapperRenderer$3;

    invoke-direct {v2, p0}, Lcom/com2us/wrapper/WrapperRenderer$3;-><init>(Lcom/com2us/wrapper/WrapperRenderer;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 213
    .local v1, "waitingThread":Ljava/lang/Thread;
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 216
    .end local v1    # "waitingThread":Ljava/lang/Thread;
    :cond_0
    return-void

    .line 154
    :cond_1
    const-wide/16 v2, 0x32

    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 155
    :catch_0
    move-exception v0

    .line 157
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    .line 165
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :cond_2
    iget-object v2, p0, Lcom/com2us/wrapper/WrapperRenderer;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-virtual {v2}, Lcom/com2us/wrapper/WrapperEventHandler;->getEvent()Lcom/com2us/wrapper/EventItem;

    goto :goto_1
.end method

.method public onResumeClet()V
    .locals 4

    .prologue
    .line 220
    :goto_0
    iget v2, p0, Lcom/com2us/wrapper/WrapperRenderer;->rendererState:I

    const/4 v3, 0x4

    if-ne v2, v3, :cond_1

    .line 230
    iget-boolean v2, p0, Lcom/com2us/wrapper/WrapperRenderer;->isPaused:Z

    if-eqz v2, :cond_0

    .line 232
    new-instance v0, Lcom/com2us/wrapper/WrapperRenderer$4;

    invoke-direct {v0, p0}, Lcom/com2us/wrapper/WrapperRenderer$4;-><init>(Lcom/com2us/wrapper/WrapperRenderer;)V

    .line 275
    .local v0, "delayThread":Ljava/lang/Thread;
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 277
    .end local v0    # "delayThread":Ljava/lang/Thread;
    :cond_0
    return-void

    .line 223
    :cond_1
    const-wide/16 v2, 0x32

    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 224
    :catch_0
    move-exception v1

    .line 226
    .local v1, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0
.end method

.method public onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V
    .locals 0
    .param p1, "gl"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p2, "width"    # I
    .param p3, "height"    # I

    .prologue
    .line 413
    return-void
.end method

.method public onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .locals 7
    .param p1, "gl"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p2, "config"    # Ljavax/microedition/khronos/egl/EGLConfig;

    .prologue
    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 417
    const-string v0, "HGRendererProbe"

    const-string v1, "onSurfaceCreated entered"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x0

    iget-boolean v3, p0, Lcom/com2us/wrapper/WrapperRenderer;->isRendererInit:Z

    if-nez v3, :cond_0

    .line 419
    iget-object v3, p0, Lcom/com2us/wrapper/WrapperRenderer;->wrapperJinterface:Lcom/com2us/wrapper/WrapperJinterface;

    invoke-virtual {v3}, Lcom/com2us/wrapper/WrapperJinterface;->initialize()V

    const-string v0, "HGRendererProbe"

    const-string v1, "WrapperJinterface.initialize returned"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x0

    .line 421
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/TimeZone;->getRawOffset()I

    move-result v3

    iput v3, p0, Lcom/com2us/wrapper/WrapperRenderer;->GMTOffsetTime:I

    .line 422
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget v5, p0, Lcom/com2us/wrapper/WrapperRenderer;->GMTOffsetTime:I

    int-to-long v5, v5

    add-long/2addr v3, v5

    iput-wide v3, p0, Lcom/com2us/wrapper/WrapperRenderer;->initialTime:J

    .line 423
    invoke-virtual {p0}, Lcom/com2us/wrapper/WrapperRenderer;->UpdateCurTime()V

    .line 425
    iget-object v3, p0, Lcom/com2us/wrapper/WrapperRenderer;->wrapperJinterface:Lcom/com2us/wrapper/WrapperJinterface;

    invoke-virtual {v3}, Lcom/com2us/wrapper/WrapperJinterface;->setDisplay()V

    .line 426
    const/4 v3, 0x3

    new-array v0, v3, [I

    .line 427
    .local v0, "parameter":[I
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->GetRealScreenWidth()I

    move-result v3

    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->GetRealScreenHeight()I

    move-result v4

    invoke-static {v0, v3, v4}, Lcom/com2us/wrapper/WrapperRenderer;->nativePreInit([III)V

    .line 428
    iget-object v3, p0, Lcom/com2us/wrapper/WrapperRenderer;->wrapperJinterface:Lcom/com2us/wrapper/WrapperJinterface;

    aget v4, v0, v1

    aget v5, v0, v2

    const/4 v6, 0x2

    aget v6, v0, v6

    if-nez v6, :cond_1

    :goto_0
    invoke-virtual {v3, v4, v5, v1}, Lcom/com2us/wrapper/WrapperJinterface;->setTextViewHeight(IIZ)V

    .line 429
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->wrapperJinterface:Lcom/com2us/wrapper/WrapperJinterface;

    invoke-virtual {v1}, Lcom/com2us/wrapper/WrapperJinterface;->setTextViewAdditionalLine()V

    .line 430
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->wrapperJinterface:Lcom/com2us/wrapper/WrapperJinterface;

    iget-object v3, p0, Lcom/com2us/wrapper/WrapperRenderer;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-virtual {v1, v3}, Lcom/com2us/wrapper/WrapperJinterface;->initTextView(Landroid/content/Context;)V

    .line 431
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->wrapperJinterface:Lcom/com2us/wrapper/WrapperJinterface;

    invoke-virtual {v1}, Lcom/com2us/wrapper/WrapperJinterface;->setPixel()V

    .line 434
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->SystemCurrentTime:[J

    iget-object v3, p0, Lcom/com2us/wrapper/WrapperRenderer;->AppUpTime:[I

    iget-object v4, p0, Lcom/com2us/wrapper/WrapperRenderer;->wrapperJinterface:Lcom/com2us/wrapper/WrapperJinterface;

    invoke-virtual {v4}, Lcom/com2us/wrapper/WrapperJinterface;->getPixel()[I

    move-result-object v4

    iget-object v5, p0, Lcom/com2us/wrapper/WrapperRenderer;->activity:Lcom/com2us/wrapper/WrapperActivity;

    invoke-virtual {v5}, Lcom/com2us/wrapper/WrapperActivity;->getGyroManager()Lcom/com2us/wrapper/GyroManager;

    move-result-object v5

    invoke-virtual {v5}, Lcom/com2us/wrapper/GyroManager;->getGyro()[F

    move-result-object v5

    iget-object v6, p0, Lcom/com2us/wrapper/WrapperRenderer;->activity:Lcom/com2us/wrapper/WrapperActivity;

    const-string v0, "HGRendererProbe"

    const-string v1, "calling nativeInit"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->SystemCurrentTime:[J

    invoke-static {v1, v3, v4, v5, v6}, Lcom/com2us/wrapper/WrapperRenderer;->nativeInit([J[I[I[FLjava/lang/Object;)V

    const-string v0, "HGRendererProbe"

    const-string v1, "nativeInit returned"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 436
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer;->mModuleManager:Lcom/com2us/module/ModuleManager;

    invoke-virtual {v1}, Lcom/com2us/module/ModuleManager;->onCletStarted()V

    .line 438
    iput-boolean v2, p0, Lcom/com2us/wrapper/WrapperRenderer;->isRendererInit:Z

    .line 440
    .end local v0    # "parameter":[I
    :cond_0
    return-void

    .restart local v0    # "parameter":[I
    :cond_1
    move v1, v2

    .line 428
    goto :goto_0
.end method

.method protected process()V
    .locals 11

    .prologue
    const/4 v10, 0x0

    const-wide/16 v8, 0x0

    .line 444
    const/4 v1, 0x0

    .line 445
    .local v1, "item":Lcom/com2us/wrapper/EventItem;
    :cond_0
    :goto_0
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperRenderer;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-virtual {v4}, Lcom/com2us/wrapper/WrapperEventHandler;->isEventEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 459
    invoke-virtual {p0}, Lcom/com2us/wrapper/WrapperRenderer;->UpdateCurTime()V

    .line 462
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget v4, p0, Lcom/com2us/wrapper/WrapperRenderer;->maxIndex:I

    if-le v0, v4, :cond_4

    .line 491
    .end local v0    # "i":I
    :cond_1
    return-void

    .line 446
    :cond_2
    iget-boolean v4, p0, Lcom/com2us/wrapper/WrapperRenderer;->isPaused:Z

    if-nez v4, :cond_1

    .line 449
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperRenderer;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-virtual {v4}, Lcom/com2us/wrapper/WrapperEventHandler;->getEvent()Lcom/com2us/wrapper/EventItem;

    move-result-object v1

    .line 450
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperRenderer;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-virtual {v1}, Lcom/com2us/wrapper/EventItem;->getTouchCount()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/com2us/wrapper/WrapperEventHandler;->SetPointCount(I)V

    .line 451
    invoke-virtual {p0}, Lcom/com2us/wrapper/WrapperRenderer;->UpdateCurTime()V

    .line 452
    invoke-virtual {v1}, Lcom/com2us/wrapper/EventItem;->getType()I

    move-result v4

    invoke-virtual {v1}, Lcom/com2us/wrapper/EventItem;->getParam1()I

    move-result v5

    invoke-virtual {v1}, Lcom/com2us/wrapper/EventItem;->getParam2()I

    move-result v6

    invoke-virtual {v1}, Lcom/com2us/wrapper/EventItem;->getTouchCount()I

    move-result v7

    invoke-static {v4, v5, v6, v7}, Lcom/com2us/wrapper/WrapperRenderer;->nativeEvent(IIII)V

    .line 455
    invoke-virtual {v1}, Lcom/com2us/wrapper/EventItem;->getType()I

    move-result v4

    const v5, -0x7ffffffd

    if-eq v4, v5, :cond_3

    invoke-virtual {v1}, Lcom/com2us/wrapper/EventItem;->getType()I

    move-result v4

    const v5, -0x7ffffffa

    if-ne v4, v5, :cond_0

    .line 456
    :cond_3
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperRenderer;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-virtual {v1}, Lcom/com2us/wrapper/EventItem;->getTouchCount()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    invoke-virtual {v4, v5}, Lcom/com2us/wrapper/WrapperEventHandler;->SetPointCount(I)V

    goto :goto_0

    .line 463
    .restart local v0    # "i":I
    :cond_4
    iget-boolean v4, p0, Lcom/com2us/wrapper/WrapperRenderer;->isPaused:Z

    if-nez v4, :cond_1

    .line 466
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperRenderer;->SystemCurrentTime:[J

    aget-wide v4, v4, v10

    iget-object v6, p0, Lcom/com2us/wrapper/WrapperRenderer;->firetimeList:[J

    aget-wide v6, v6, v0

    sub-long/2addr v4, v6

    iget-object v6, p0, Lcom/com2us/wrapper/WrapperRenderer;->losstimeList:[J

    aget-wide v6, v6, v0

    add-long v2, v4, v6

    .line 467
    .local v2, "losstime":J
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperRenderer;->timerList:[I

    aget v4, v4, v0

    if-eqz v4, :cond_7

    cmp-long v4, v2, v8

    if-ltz v4, :cond_7

    .line 468
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperRenderer;->firetimeList:[J

    aput-wide v8, v4, v0

    .line 470
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperRenderer;->timerList:[I

    aget v4, v4, v0

    invoke-static {v4}, Lcom/com2us/wrapper/WrapperRenderer;->nativeRender(I)V

    .line 472
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperRenderer;->firetimeList:[J

    aget-wide v4, v4, v0

    cmp-long v4, v4, v8

    if-nez v4, :cond_9

    .line 473
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperRenderer;->timerList:[I

    aput v10, v4, v0

    .line 474
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperRenderer;->intervaltimeList:[J

    aput-wide v8, v4, v0

    .line 475
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperRenderer;->firetimeList:[J

    aput-wide v8, v4, v0

    .line 476
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperRenderer;->losstimeList:[J

    aput-wide v8, v4, v0

    .line 477
    iget v4, p0, Lcom/com2us/wrapper/WrapperRenderer;->maxIndex:I

    if-ne v0, v4, :cond_6

    .line 479
    :cond_5
    iget v4, p0, Lcom/com2us/wrapper/WrapperRenderer;->maxIndex:I

    add-int/lit8 v4, v4, -0x1

    iput v4, p0, Lcom/com2us/wrapper/WrapperRenderer;->maxIndex:I

    .line 480
    iget v4, p0, Lcom/com2us/wrapper/WrapperRenderer;->maxIndex:I

    if-gez v4, :cond_8

    .line 488
    :cond_6
    :goto_2
    invoke-virtual {p0}, Lcom/com2us/wrapper/WrapperRenderer;->UpdateCurTime()V

    .line 462
    :cond_7
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_1

    .line 481
    :cond_8
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperRenderer;->timerList:[I

    iget v5, p0, Lcom/com2us/wrapper/WrapperRenderer;->maxIndex:I

    aget v4, v4, v5

    if-eqz v4, :cond_5

    goto :goto_2

    .line 484
    :cond_9
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperRenderer;->intervaltimeList:[J

    aget-wide v4, v4, v0

    cmp-long v4, v4, v8

    if-eqz v4, :cond_6

    .line 485
    iget-object v4, p0, Lcom/com2us/wrapper/WrapperRenderer;->losstimeList:[J

    iget-object v5, p0, Lcom/com2us/wrapper/WrapperRenderer;->intervaltimeList:[J

    aget-wide v5, v5, v0

    rem-long v5, v2, v5

    aput-wide v5, v4, v0

    goto :goto_2
.end method

.method protected processResumeClet()V
    .locals 4

    .prologue
    .line 327
    iget-object v2, p0, Lcom/com2us/wrapper/WrapperRenderer;->activity:Lcom/com2us/wrapper/WrapperActivity;

    const-string v3, "keyguard"

    invoke-virtual {v2, v3}, Lcom/com2us/wrapper/WrapperActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    .line 329
    .local v0, "keyguardManager":Landroid/app/KeyguardManager;
    invoke-virtual {v0}, Landroid/app/KeyguardManager;->inKeyguardRestrictedInputMode()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 332
    iget-object v2, p0, Lcom/com2us/wrapper/WrapperRenderer;->unlockReceiver:Lcom/com2us/wrapper/WrapperRenderer$CUnlockReceiver;

    if-nez v2, :cond_0

    .line 334
    new-instance v2, Lcom/com2us/wrapper/WrapperRenderer$CUnlockReceiver;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/com2us/wrapper/WrapperRenderer$CUnlockReceiver;-><init>(Lcom/com2us/wrapper/WrapperRenderer;Lcom/com2us/wrapper/WrapperRenderer$CUnlockReceiver;)V

    iput-object v2, p0, Lcom/com2us/wrapper/WrapperRenderer;->unlockReceiver:Lcom/com2us/wrapper/WrapperRenderer$CUnlockReceiver;

    .line 335
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    .line 336
    .local v1, "unlockReceiverfilter":Landroid/content/IntentFilter;
    const-string v2, "android.intent.action.USER_PRESENT"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 337
    iget-object v2, p0, Lcom/com2us/wrapper/WrapperRenderer;->activity:Lcom/com2us/wrapper/WrapperActivity;

    iget-object v3, p0, Lcom/com2us/wrapper/WrapperRenderer;->unlockReceiver:Lcom/com2us/wrapper/WrapperRenderer$CUnlockReceiver;

    invoke-virtual {v2, v3, v1}, Lcom/com2us/wrapper/WrapperActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 345
    .end local v1    # "unlockReceiverfilter":Landroid/content/IntentFilter;
    :cond_0
    :goto_0
    return-void

    .line 343
    :cond_1
    invoke-virtual {p0}, Lcom/com2us/wrapper/WrapperRenderer;->onResumeClet()V

    goto :goto_0
.end method

.method public setPaused(Z)V
    .locals 0
    .param p1, "_isPaused"    # Z

    .prologue
    .line 546
    iput-boolean p1, p0, Lcom/com2us/wrapper/WrapperRenderer;->isPaused:Z

    .line 547
    return-void
.end method
