.class public Lcom/com2us/wrapper/WrapperDirtyRenderer;
.super Lcom/com2us/wrapper/WrapperRenderer;
.source "WrapperDirtyRenderer.java"


# static fields
.field private static isTimerThreadWait:Z

.field private static final timerSyncKey:Ljava/lang/Object;


# instance fields
.field private timerThread:Ljava/lang/Thread;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 14
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/com2us/wrapper/WrapperDirtyRenderer;->timerSyncKey:Ljava/lang/Object;

    .line 15
    const/4 v0, 0x0

    sput-boolean v0, Lcom/com2us/wrapper/WrapperDirtyRenderer;->isTimerThreadWait:Z

    .line 12
    return-void
.end method

.method public constructor <init>(Landroid/opengl/GLSurfaceView;Lcom/com2us/wrapper/WrapperActivity;)V
    .locals 2
    .param p1, "_wrapperView"    # Landroid/opengl/GLSurfaceView;
    .param p2, "_activity"    # Lcom/com2us/wrapper/WrapperActivity;

    .prologue
    .line 20
    invoke-direct {p0, p1, p2}, Lcom/com2us/wrapper/WrapperRenderer;-><init>(Landroid/opengl/GLSurfaceView;Lcom/com2us/wrapper/WrapperActivity;)V

    .line 237
    new-instance v0, Lcom/com2us/wrapper/WrapperDirtyRenderer$1;

    invoke-direct {v0, p0}, Lcom/com2us/wrapper/WrapperDirtyRenderer$1;-><init>(Lcom/com2us/wrapper/WrapperDirtyRenderer;)V

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer;->timerThread:Ljava/lang/Thread;

    .line 21
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer;->wrapperView:Landroid/opengl/GLSurfaceView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/opengl/GLSurfaceView;->setRenderMode(I)V

    .line 22
    return-void
.end method

.method static synthetic access$0()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 14
    sget-object v0, Lcom/com2us/wrapper/WrapperDirtyRenderer;->timerSyncKey:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$1(Z)V
    .locals 0

    .prologue
    .line 15
    sput-boolean p0, Lcom/com2us/wrapper/WrapperDirtyRenderer;->isTimerThreadWait:Z

    return-void
.end method

.method static synthetic access$2()Z
    .locals 1

    .prologue
    .line 15
    sget-boolean v0, Lcom/com2us/wrapper/WrapperDirtyRenderer;->isTimerThreadWait:Z

    return v0
.end method


# virtual methods
.method public Flush()V
    .locals 1

    .prologue
    .line 234
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer;->wrapperView:Landroid/opengl/GLSurfaceView;

    invoke-virtual {v0}, Landroid/opengl/GLSurfaceView;->requestRender()V

    .line 235
    return-void
.end method

.method public onDestroy()V
    .locals 0

    .prologue
    .line 209
    invoke-super {p0}, Lcom/com2us/wrapper/WrapperRenderer;->onDestroy()V

    .line 210
    return-void
.end method

.method public onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 0
    .param p1, "gl"    # Ljavax/microedition/khronos/opengles/GL10;

    .prologue
    .line 213
    return-void
.end method

.method public onPause()V
    .locals 3

    .prologue
    .line 27
    iget v1, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer;->rendererState:I

    const/4 v2, 0x6

    if-ne v1, v2, :cond_2

    .line 71
    :cond_0
    :goto_0
    return-void

    .line 33
    :cond_1
    const-wide/16 v1, 0x12c

    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 30
    :cond_2
    :goto_1
    iget-boolean v1, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer;->isRendererInit:Z

    if-eqz v1, :cond_1

    .line 39
    iget v1, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer;->rendererState:I

    const/4 v2, 0x2

    if-eq v1, v2, :cond_0

    .line 42
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->GetTexStoreEnable()Z

    move-result v1

    if-nez v1, :cond_4

    .line 43
    invoke-virtual {p0}, Lcom/com2us/wrapper/WrapperDirtyRenderer;->onDestroy()V

    goto :goto_0

    .line 34
    :catch_0
    move-exception v0

    .line 35
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1

    .line 48
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_3
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-virtual {v1}, Lcom/com2us/wrapper/WrapperEventHandler;->getEvent()Lcom/com2us/wrapper/EventItem;

    .line 47
    :cond_4
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-virtual {v1}, Lcom/com2us/wrapper/WrapperEventHandler;->isEventEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 50
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer;->wrapperView:Landroid/opengl/GLSurfaceView;

    new-instance v2, Lcom/com2us/wrapper/WrapperDirtyRenderer$2;

    invoke-direct {v2, p0}, Lcom/com2us/wrapper/WrapperDirtyRenderer$2;-><init>(Lcom/com2us/wrapper/WrapperDirtyRenderer;)V

    invoke-virtual {v1, v2}, Landroid/opengl/GLSurfaceView;->queueEvent(Ljava/lang/Runnable;)V

    .line 70
    const/4 v1, 0x0

    iput v1, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer;->rendererState:I

    goto :goto_0
.end method

.method public onResume()V
    .locals 5

    .prologue
    const/4 v4, 0x3

    .line 76
    :goto_0
    iget v2, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer;->rendererState:I

    if-eqz v2, :cond_1

    iget v2, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer;->rendererState:I

    const/4 v3, 0x1

    if-eq v2, v3, :cond_1

    .line 86
    iget-object v2, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer;->wrapperView:Landroid/opengl/GLSurfaceView;

    iget-object v3, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-virtual {v2, v3}, Landroid/opengl/GLSurfaceView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 87
    iget-object v2, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer;->wrapperView:Landroid/opengl/GLSurfaceView;

    invoke-virtual {v2}, Landroid/opengl/GLSurfaceView;->onResume()V

    .line 88
    :goto_1
    iget-object v2, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-virtual {v2}, Lcom/com2us/wrapper/WrapperEventHandler;->isEventEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 90
    iget-boolean v2, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer;->isPaused:Z

    if-eqz v2, :cond_0

    .line 92
    iput v4, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer;->rendererState:I

    .line 94
    iput v4, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer;->rendererState:I

    .line 96
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/com2us/wrapper/WrapperDirtyRenderer$3;

    invoke-direct {v2, p0}, Lcom/com2us/wrapper/WrapperDirtyRenderer$3;-><init>(Lcom/com2us/wrapper/WrapperDirtyRenderer;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 139
    .local v1, "waitingThread":Ljava/lang/Thread;
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 141
    .end local v1    # "waitingThread":Ljava/lang/Thread;
    :cond_0
    return-void

    .line 79
    :cond_1
    const-wide/16 v2, 0x32

    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 80
    :catch_0
    move-exception v0

    .line 82
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    .line 89
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :cond_2
    iget-object v2, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-virtual {v2}, Lcom/com2us/wrapper/WrapperEventHandler;->getEvent()Lcom/com2us/wrapper/EventItem;

    goto :goto_1
.end method

.method public onResumeClet()V
    .locals 2

    .prologue
    .line 145
    iget-boolean v1, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer;->isPaused:Z

    if-eqz v1, :cond_0

    .line 147
    new-instance v0, Lcom/com2us/wrapper/WrapperDirtyRenderer$4;

    invoke-direct {v0, p0}, Lcom/com2us/wrapper/WrapperDirtyRenderer$4;-><init>(Lcom/com2us/wrapper/WrapperDirtyRenderer;)V

    .line 202
    .local v0, "delayThread":Ljava/lang/Thread;
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 204
    .end local v0    # "delayThread":Ljava/lang/Thread;
    :cond_0
    return-void
.end method

.method public onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V
    .locals 0
    .param p1, "gl"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p2, "width"    # I
    .param p3, "height"    # I

    .prologue
    .line 218
    return-void
.end method

.method public onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .locals 1
    .param p1, "gl"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p2, "config"    # Ljavax/microedition/khronos/egl/EGLConfig;

    .prologue
    .line 223
    iget-boolean v0, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer;->isRendererInit:Z

    if-nez v0, :cond_0

    .line 225
    invoke-super {p0, p1, p2}, Lcom/com2us/wrapper/WrapperRenderer;->onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V

    .line 226
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer;->timerThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 227
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer;->isRendererInit:Z

    .line 229
    :cond_0
    return-void
.end method
