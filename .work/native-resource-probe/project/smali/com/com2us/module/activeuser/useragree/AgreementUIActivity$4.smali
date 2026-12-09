.class Lcom/com2us/module/activeuser/useragree/AgreementUIActivity$4;
.super Ljava/lang/Object;
.source "AgreementUIActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->createOkButton(Ljava/lang/String;)Landroid/view/ViewGroup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;


# direct methods
.method constructor <init>(Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity$4;->this$0:Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;

    .line 537
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1, "paramView"    # Landroid/view/View;

    .prologue
    .line 545
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity$4;->this$0:Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;

    invoke-static {v0}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->access$5(Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;)I

    move-result v0

    iget-object v1, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity$4;->this$0:Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;

    invoke-static {v1}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->access$1(Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;)I

    move-result v1

    if-ne v0, v1, :cond_2

    .line 553
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity$4;->this$0:Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;

    invoke-static {v0}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->access$0(Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;)I

    move-result v0

    iget-object v1, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity$4;->this$0:Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;

    invoke-static {v1}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->access$6(Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;)I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 555
    invoke-static {}, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->getInstance()Lcom/com2us/module/activeuser/useragree/UserAgreeManager;

    move-result-object v0

    const/16 v1, 0x3e9

    invoke-virtual {v0, v1}, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->onUserAgreeResult(I)V

    .line 564
    :goto_0
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity$4;->this$0:Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->destroyParentActivity:Z

    .line 566
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity$4;->this$0:Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;

    invoke-virtual {v0}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->finish()V

    .line 571
    :goto_1
    return-void

    .line 557
    :cond_0
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity$4;->this$0:Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;

    invoke-static {v0}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->access$0(Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;)I

    move-result v0

    iget-object v1, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity$4;->this$0:Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;

    invoke-static {v1}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->access$7(Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;)I

    move-result v1

    if-ne v0, v1, :cond_1

    .line 558
    invoke-static {}, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->getInstance()Lcom/com2us/module/activeuser/useragree/UserAgreeManager;

    move-result-object v0

    const/16 v1, 0x3e8

    invoke-virtual {v0, v1}, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->onUserAgreeResult(I)V

    goto :goto_0

    .line 561
    :cond_1
    invoke-static {}, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->getInstance()Lcom/com2us/module/activeuser/useragree/UserAgreeManager;

    move-result-object v0

    const/16 v1, 0x2712

    invoke-virtual {v0, v1}, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->onUserAgreeResult(I)V

    goto :goto_0

    .line 569
    :cond_2
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity$4;->this$0:Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;

    invoke-static {v0}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->access$8(Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_1
.end method
