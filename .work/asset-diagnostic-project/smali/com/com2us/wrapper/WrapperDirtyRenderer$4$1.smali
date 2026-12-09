.class Lcom/com2us/wrapper/WrapperDirtyRenderer$4$1;
.super Ljava/lang/Object;
.source "WrapperDirtyRenderer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/WrapperDirtyRenderer$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/com2us/wrapper/WrapperDirtyRenderer$4;


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/WrapperDirtyRenderer$4;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer$4$1;->this$1:Lcom/com2us/wrapper/WrapperDirtyRenderer$4;

    .line 165
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 168
    :goto_0
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer$4$1;->this$1:Lcom/com2us/wrapper/WrapperDirtyRenderer$4;

    invoke-static {v1}, Lcom/com2us/wrapper/WrapperDirtyRenderer$4;->access$0(Lcom/com2us/wrapper/WrapperDirtyRenderer$4;)Lcom/com2us/wrapper/WrapperDirtyRenderer;

    move-result-object v1

    iget-object v1, v1, Lcom/com2us/wrapper/WrapperDirtyRenderer;->wrapperData:Lcom/com2us/wrapper/WrapperData;

    invoke-virtual {v1}, Lcom/com2us/wrapper/WrapperData;->isAppRunning()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 176
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer$4$1;->this$1:Lcom/com2us/wrapper/WrapperDirtyRenderer$4;

    invoke-static {v1}, Lcom/com2us/wrapper/WrapperDirtyRenderer$4;->access$0(Lcom/com2us/wrapper/WrapperDirtyRenderer$4;)Lcom/com2us/wrapper/WrapperDirtyRenderer;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/wrapper/WrapperDirtyRenderer;->onNativeResumeClet()V

    .line 177
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer$4$1;->this$1:Lcom/com2us/wrapper/WrapperDirtyRenderer$4;

    invoke-static {v1}, Lcom/com2us/wrapper/WrapperDirtyRenderer$4;->access$0(Lcom/com2us/wrapper/WrapperDirtyRenderer$4;)Lcom/com2us/wrapper/WrapperDirtyRenderer;

    move-result-object v1

    const/4 v2, 0x5

    iput v2, v1, Lcom/com2us/wrapper/WrapperDirtyRenderer;->rendererState:I

    .line 178
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer$4$1;->this$1:Lcom/com2us/wrapper/WrapperDirtyRenderer$4;

    invoke-static {v1}, Lcom/com2us/wrapper/WrapperDirtyRenderer$4;->access$0(Lcom/com2us/wrapper/WrapperDirtyRenderer$4;)Lcom/com2us/wrapper/WrapperDirtyRenderer;

    move-result-object v1

    iput-boolean v3, v1, Lcom/com2us/wrapper/WrapperDirtyRenderer;->isPaused:Z

    .line 180
    :goto_1
    invoke-static {}, Lcom/com2us/wrapper/WrapperDirtyRenderer;->access$2()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 189
    invoke-static {}, Lcom/com2us/wrapper/WrapperDirtyRenderer;->access$0()Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 191
    :try_start_0
    invoke-static {}, Lcom/com2us/wrapper/WrapperDirtyRenderer;->access$0()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    .line 192
    const/4 v1, 0x0

    invoke-static {v1}, Lcom/com2us/wrapper/WrapperDirtyRenderer;->access$1(Z)V

    .line 189
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 194
    sput-boolean v3, Lcom/com2us/wrapper/WrapperDirtyRenderer;->isResumeCletAddQueue:Z

    .line 195
    return-void

    .line 171
    :cond_0
    const-wide/16 v1, 0x12c

    :try_start_1
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 172
    :catch_0
    move-exception v0

    .line 173
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    .line 183
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_1
    const-wide/16 v1, 0x32

    :try_start_2
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    .line 184
    :catch_1
    move-exception v0

    .line 186
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_1

    .line 189
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :catchall_0
    move-exception v1

    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v1
.end method
