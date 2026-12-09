.class Lcom/com2us/wrapper/WrapperRenderer$4$1;
.super Ljava/lang/Object;
.source "WrapperRenderer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/WrapperRenderer$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/com2us/wrapper/WrapperRenderer$4;


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/WrapperRenderer$4;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperRenderer$4$1;->this$1:Lcom/com2us/wrapper/WrapperRenderer$4;

    .line 251
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 254
    :goto_0
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer$4$1;->this$1:Lcom/com2us/wrapper/WrapperRenderer$4;

    invoke-static {v1}, Lcom/com2us/wrapper/WrapperRenderer$4;->access$0(Lcom/com2us/wrapper/WrapperRenderer$4;)Lcom/com2us/wrapper/WrapperRenderer;

    move-result-object v1

    iget-object v1, v1, Lcom/com2us/wrapper/WrapperRenderer;->wrapperData:Lcom/com2us/wrapper/WrapperData;

    invoke-virtual {v1}, Lcom/com2us/wrapper/WrapperData;->isAppRunning()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 263
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer$4$1;->this$1:Lcom/com2us/wrapper/WrapperRenderer$4;

    invoke-static {v1}, Lcom/com2us/wrapper/WrapperRenderer$4;->access$0(Lcom/com2us/wrapper/WrapperRenderer$4;)Lcom/com2us/wrapper/WrapperRenderer;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/wrapper/WrapperRenderer;->onNativeResumeClet()V

    .line 265
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer$4$1;->this$1:Lcom/com2us/wrapper/WrapperRenderer$4;

    invoke-static {v1}, Lcom/com2us/wrapper/WrapperRenderer$4;->access$0(Lcom/com2us/wrapper/WrapperRenderer$4;)Lcom/com2us/wrapper/WrapperRenderer;

    move-result-object v1

    const/4 v2, 0x5

    iput v2, v1, Lcom/com2us/wrapper/WrapperRenderer;->rendererState:I

    .line 266
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer$4$1;->this$1:Lcom/com2us/wrapper/WrapperRenderer$4;

    invoke-static {v1}, Lcom/com2us/wrapper/WrapperRenderer$4;->access$0(Lcom/com2us/wrapper/WrapperRenderer$4;)Lcom/com2us/wrapper/WrapperRenderer;

    move-result-object v1

    iput-boolean v3, v1, Lcom/com2us/wrapper/WrapperRenderer;->isPaused:Z

    .line 267
    sput-boolean v3, Lcom/com2us/wrapper/WrapperRenderer;->isResumeCletAddQueue:Z

    .line 268
    return-void

    .line 257
    :cond_0
    const-wide/16 v1, 0x12c

    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 258
    :catch_0
    move-exception v0

    .line 259
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method
