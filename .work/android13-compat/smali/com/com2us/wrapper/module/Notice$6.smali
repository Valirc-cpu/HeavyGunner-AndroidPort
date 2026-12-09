.class Lcom/com2us/wrapper/module/Notice$6;
.super Ljava/lang/Object;
.source "Notice.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/module/Notice;->hideNotice()V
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
    iput-object p1, p0, Lcom/com2us/wrapper/module/Notice$6;->this$0:Lcom/com2us/wrapper/module/Notice;

    .line 714
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 717
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$6;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$6;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$32(Lcom/com2us/wrapper/module/Notice;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 718
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$6;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$47(Lcom/com2us/wrapper/module/Notice;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$6;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$47(Lcom/com2us/wrapper/module/Notice;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 719
    :cond_0
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$6;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$12(Lcom/com2us/wrapper/module/Notice;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$6;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$12(Lcom/com2us/wrapper/module/Notice;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 720
    :cond_1
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$6;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 722
    :cond_2
    return-void
.end method
