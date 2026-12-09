.class Lcom/com2us/wrapper/module/Notice$9;
.super Ljava/lang/Object;
.source "Notice.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/module/Notice;->destroyNotice()V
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
    iput-object p1, p0, Lcom/com2us/wrapper/module/Notice$9;->this$0:Lcom/com2us/wrapper/module/Notice;

    .line 1053
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 1057
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$9;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$32(Lcom/com2us/wrapper/module/Notice;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1058
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$9;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$47(Lcom/com2us/wrapper/module/Notice;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$9;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$47(Lcom/com2us/wrapper/module/Notice;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 1059
    :cond_0
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$9;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$12(Lcom/com2us/wrapper/module/Notice;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$9;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$12(Lcom/com2us/wrapper/module/Notice;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 1061
    :cond_1
    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$64(I)V

    .line 1064
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$9;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0, v2}, Lcom/com2us/wrapper/module/Notice;->access$52(Lcom/com2us/wrapper/module/Notice;Lcom/com2us/wrapper/module/Notice$NoticeView;)V

    .line 1066
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$9;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0, v2}, Lcom/com2us/wrapper/module/Notice;->access$54(Lcom/com2us/wrapper/module/Notice;Lcom/com2us/wrapper/module/Notice$NoticeView;)V

    .line 1068
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$9;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$57(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/FrameLayout;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1069
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$9;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$57(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 1070
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$9;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0, v2}, Lcom/com2us/wrapper/module/Notice;->access$50(Lcom/com2us/wrapper/module/Notice;Landroid/widget/FrameLayout;)V

    .line 1073
    :cond_2
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$9;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 1074
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$9;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1075
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$9;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0, v2}, Lcom/com2us/wrapper/module/Notice;->access$49(Lcom/com2us/wrapper/module/Notice;Landroid/widget/LinearLayout;)V

    .line 1078
    :cond_3
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$9;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0, v1}, Lcom/com2us/wrapper/module/Notice;->access$63(Lcom/com2us/wrapper/module/Notice;Z)V

    .line 1080
    :cond_4
    return-void
.end method
