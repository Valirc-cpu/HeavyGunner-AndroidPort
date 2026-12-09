.class Lcom/com2us/wrapper/WrapperRenderer$5$1;
.super Ljava/lang/Object;
.source "WrapperRenderer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/WrapperRenderer$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/com2us/wrapper/WrapperRenderer$5;


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/WrapperRenderer$5;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperRenderer$5$1;->this$1:Lcom/com2us/wrapper/WrapperRenderer$5;

    .line 357
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 359
    :goto_0
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer$5$1;->this$1:Lcom/com2us/wrapper/WrapperRenderer$5;

    invoke-static {v1}, Lcom/com2us/wrapper/WrapperRenderer$5;->access$0(Lcom/com2us/wrapper/WrapperRenderer$5;)Lcom/com2us/wrapper/WrapperRenderer;

    move-result-object v1

    iget-boolean v1, v1, Lcom/com2us/wrapper/WrapperRenderer;->isNative:Z

    if-eqz v1, :cond_0

    .line 369
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer$5$1;->this$1:Lcom/com2us/wrapper/WrapperRenderer$5;

    invoke-static {v1}, Lcom/com2us/wrapper/WrapperRenderer$5;->access$0(Lcom/com2us/wrapper/WrapperRenderer$5;)Lcom/com2us/wrapper/WrapperRenderer;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/wrapper/WrapperRenderer;->UpdateCurTime()V

    .line 370
    invoke-static {}, Lcom/com2us/wrapper/WrapperRenderer;->access$0()V

    .line 372
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer$5$1;->this$1:Lcom/com2us/wrapper/WrapperRenderer$5;

    invoke-static {v1}, Lcom/com2us/wrapper/WrapperRenderer$5;->access$0(Lcom/com2us/wrapper/WrapperRenderer$5;)Lcom/com2us/wrapper/WrapperRenderer;

    move-result-object v1

    iget-object v1, v1, Lcom/com2us/wrapper/WrapperRenderer;->mModuleManager:Lcom/com2us/module/ModuleManager;

    invoke-virtual {v1}, Lcom/com2us/module/ModuleManager;->onCletDestroyed()V

    .line 374
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer$5$1;->this$1:Lcom/com2us/wrapper/WrapperRenderer$5;

    invoke-static {v1}, Lcom/com2us/wrapper/WrapperRenderer$5;->access$0(Lcom/com2us/wrapper/WrapperRenderer$5;)Lcom/com2us/wrapper/WrapperRenderer;

    move-result-object v1

    const/4 v2, 0x0

    iput-boolean v2, v1, Lcom/com2us/wrapper/WrapperRenderer;->isNative:Z

    .line 375
    return-void

    .line 362
    :cond_0
    const-wide/16 v1, 0x32

    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 363
    :catch_0
    move-exception v0

    .line 365
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0
.end method
