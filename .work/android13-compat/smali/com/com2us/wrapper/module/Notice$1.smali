.class Lcom/com2us/wrapper/module/Notice$1;
.super Landroid/os/Handler;
.source "Notice.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/wrapper/module/Notice;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/wrapper/module/Notice;


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/module/Notice;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/wrapper/module/Notice$1;->this$0:Lcom/com2us/wrapper/module/Notice;

    .line 271
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/com2us/wrapper/module/Notice$1;)Lcom/com2us/wrapper/module/Notice;
    .locals 1

    .prologue
    .line 271
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$1;->this$0:Lcom/com2us/wrapper/module/Notice;

    return-object v0
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 273
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$1;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$0(Lcom/com2us/wrapper/module/Notice;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$1;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$1(Lcom/com2us/wrapper/module/Notice;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 274
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$1;->this$0:Lcom/com2us/wrapper/module/Notice;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/com2us/wrapper/module/Notice;->access$2(Lcom/com2us/wrapper/module/Notice;Z)V

    .line 275
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/com2us/wrapper/module/Notice$1$1;

    invoke-direct {v1, p0}, Lcom/com2us/wrapper/module/Notice$1$1;-><init>(Lcom/com2us/wrapper/module/Notice$1;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$4(Ljava/lang/Thread;)V

    .line 281
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$5()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 282
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$1;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$6(Lcom/com2us/wrapper/module/Notice;)V

    .line 283
    const-string v0, "Show Timer End"

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$7(Ljava/lang/String;)V

    .line 285
    :cond_0
    return-void
.end method
