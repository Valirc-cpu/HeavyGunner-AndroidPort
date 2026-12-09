.class Lcom/com2us/wrapper/WrapperDirtyRenderer$1$1;
.super Ljava/lang/Object;
.source "WrapperDirtyRenderer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/WrapperDirtyRenderer$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/com2us/wrapper/WrapperDirtyRenderer$1;


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/WrapperDirtyRenderer$1;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer$1$1;->this$1:Lcom/com2us/wrapper/WrapperDirtyRenderer$1;

    .line 258
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 260
    :goto_0
    invoke-static {}, Lcom/com2us/wrapper/WrapperDirtyRenderer;->access$2()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 269
    invoke-static {}, Lcom/com2us/wrapper/WrapperDirtyRenderer;->access$0()Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 271
    :try_start_0
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer$1$1;->this$1:Lcom/com2us/wrapper/WrapperDirtyRenderer$1;

    invoke-static {v1}, Lcom/com2us/wrapper/WrapperDirtyRenderer$1;->access$0(Lcom/com2us/wrapper/WrapperDirtyRenderer$1;)Lcom/com2us/wrapper/WrapperDirtyRenderer;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/wrapper/WrapperDirtyRenderer;->process()V

    .line 272
    invoke-static {}, Lcom/com2us/wrapper/WrapperDirtyRenderer;->access$0()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    .line 273
    const/4 v1, 0x0

    invoke-static {v1}, Lcom/com2us/wrapper/WrapperDirtyRenderer;->access$1(Z)V

    .line 269
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 275
    return-void

    .line 263
    :cond_0
    const-wide/16 v1, 0x32

    :try_start_1
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 264
    :catch_0
    move-exception v0

    .line 266
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    .line 269
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method
