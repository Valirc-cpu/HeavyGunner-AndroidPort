.class Lcom/com2us/wrapper/WrapperDirtyRenderer$1;
.super Ljava/lang/Thread;
.source "WrapperDirtyRenderer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/wrapper/WrapperDirtyRenderer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/wrapper/WrapperDirtyRenderer;


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/WrapperDirtyRenderer;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer$1;->this$0:Lcom/com2us/wrapper/WrapperDirtyRenderer;

    .line 237
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/com2us/wrapper/WrapperDirtyRenderer$1;)Lcom/com2us/wrapper/WrapperDirtyRenderer;
    .locals 1

    .prologue
    .line 237
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer$1;->this$0:Lcom/com2us/wrapper/WrapperDirtyRenderer;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 5

    .prologue
    .line 242
    :goto_0
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer$1;->this$0:Lcom/com2us/wrapper/WrapperDirtyRenderer;

    iget-boolean v1, v1, Lcom/com2us/wrapper/WrapperDirtyRenderer;->isPaused:Z

    if-eqz v1, :cond_1

    .line 244
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer$1;->this$0:Lcom/com2us/wrapper/WrapperDirtyRenderer;

    iget-boolean v1, v1, Lcom/com2us/wrapper/WrapperDirtyRenderer;->isFinish:Z

    if-eqz v1, :cond_0

    .line 289
    return-void

    .line 247
    :cond_0
    invoke-static {}, Lcom/com2us/wrapper/WrapperDirtyRenderer;->access$0()Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 250
    const/4 v1, 0x1

    :try_start_0
    invoke-static {v1}, Lcom/com2us/wrapper/WrapperDirtyRenderer;->access$1(Z)V

    .line 251
    invoke-static {}, Lcom/com2us/wrapper/WrapperDirtyRenderer;->access$0()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 247
    :goto_1
    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 258
    :cond_1
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer$1;->this$0:Lcom/com2us/wrapper/WrapperDirtyRenderer;

    iget-object v1, v1, Lcom/com2us/wrapper/WrapperDirtyRenderer;->wrapperView:Landroid/opengl/GLSurfaceView;

    new-instance v2, Lcom/com2us/wrapper/WrapperDirtyRenderer$1$1;

    invoke-direct {v2, p0}, Lcom/com2us/wrapper/WrapperDirtyRenderer$1$1;-><init>(Lcom/com2us/wrapper/WrapperDirtyRenderer$1;)V

    invoke-virtual {v1, v2}, Landroid/opengl/GLSurfaceView;->queueEvent(Ljava/lang/Runnable;)V

    .line 278
    invoke-static {}, Lcom/com2us/wrapper/WrapperDirtyRenderer;->access$0()Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 281
    const/4 v1, 0x1

    :try_start_2
    invoke-static {v1}, Lcom/com2us/wrapper/WrapperDirtyRenderer;->access$1(Z)V

    .line 282
    invoke-static {}, Lcom/com2us/wrapper/WrapperDirtyRenderer;->access$0()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V

    .line 283
    const-wide/16 v3, 0x5

    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 278
    :goto_2
    :try_start_3
    monitor-exit v2

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v1

    .line 252
    :catch_0
    move-exception v0

    .line 253
    .local v0, "e":Ljava/lang/Exception;
    :try_start_4
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1

    .line 247
    .end local v0    # "e":Ljava/lang/Exception;
    :catchall_1
    move-exception v1

    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v1

    .line 284
    :catch_1
    move-exception v0

    .line 285
    .restart local v0    # "e":Ljava/lang/Exception;
    :try_start_5
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_2
.end method
