.class Lcom/com2us/hub/activity/a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityAccountEditAuth;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityAccountEditAuth;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/a;->a:Lcom/com2us/hub/activity/ActivityAccountEditAuth;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    packed-switch p2, :pswitch_data_0

    :goto_0
    iget-object v0, p0, Lcom/com2us/hub/activity/a;->a:Lcom/com2us/hub/activity/ActivityAccountEditAuth;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->a:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/a;->a:Lcom/com2us/hub/activity/ActivityAccountEditAuth;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->a:Ljava/lang/String;

    const-string v1, "0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/a;->a:Lcom/com2us/hub/activity/ActivityAccountEditAuth;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->a:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/com2us/hub/activity/a;->a:Lcom/com2us/hub/activity/ActivityAccountEditAuth;

    const-string v2, "R.string.HUB_ACCOUNTEDIT_AUTH_TEXT_EVERYONE"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/a;->a:Lcom/com2us/hub/activity/ActivityAccountEditAuth;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->a:Landroid/widget/ViewFlipper;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ViewFlipper;->setDisplayedChild(I)V

    iget-object v0, p0, Lcom/com2us/hub/activity/a;->a:Lcom/com2us/hub/activity/ActivityAccountEditAuth;

    const-string v1, "0"

    iput-object v1, v0, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->a:Ljava/lang/String;

    :cond_1
    :goto_1
    return-void

    :pswitch_0
    iget-object v0, p0, Lcom/com2us/hub/activity/a;->a:Lcom/com2us/hub/activity/ActivityAccountEditAuth;

    const-string v1, "0"

    iput-object v1, v0, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->a:Ljava/lang/String;

    goto :goto_0

    :pswitch_1
    iget-object v0, p0, Lcom/com2us/hub/activity/a;->a:Lcom/com2us/hub/activity/ActivityAccountEditAuth;

    const-string v1, "1"

    iput-object v1, v0, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->a:Ljava/lang/String;

    goto :goto_0

    :pswitch_2
    iget-object v0, p0, Lcom/com2us/hub/activity/a;->a:Lcom/com2us/hub/activity/ActivityAccountEditAuth;

    const-string v1, "2"

    iput-object v1, v0, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->a:Ljava/lang/String;

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/com2us/hub/activity/a;->a:Lcom/com2us/hub/activity/ActivityAccountEditAuth;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->a:Ljava/lang/String;

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/com2us/hub/activity/a;->a:Lcom/com2us/hub/activity/ActivityAccountEditAuth;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->a:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/com2us/hub/activity/a;->a:Lcom/com2us/hub/activity/ActivityAccountEditAuth;

    const-string v2, "R.string.HUB_ACCOUNTEDIT_AUTH_TEXT_FRIENDONLY"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/a;->a:Lcom/com2us/hub/activity/ActivityAccountEditAuth;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->a:Landroid/widget/ViewFlipper;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ViewFlipper;->setDisplayedChild(I)V

    iget-object v0, p0, Lcom/com2us/hub/activity/a;->a:Lcom/com2us/hub/activity/ActivityAccountEditAuth;

    const-string v1, "1"

    iput-object v1, v0, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->a:Ljava/lang/String;

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lcom/com2us/hub/activity/a;->a:Lcom/com2us/hub/activity/ActivityAccountEditAuth;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->a:Ljava/lang/String;

    const-string v1, "2"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/a;->a:Lcom/com2us/hub/activity/ActivityAccountEditAuth;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->a:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/com2us/hub/activity/a;->a:Lcom/com2us/hub/activity/ActivityAccountEditAuth;

    const-string v2, "R.string.HUB_ACCOUNTEDIT_AUTH_TEXT_NONE"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/a;->a:Lcom/com2us/hub/activity/ActivityAccountEditAuth;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->a:Landroid/widget/ViewFlipper;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/ViewFlipper;->setDisplayedChild(I)V

    iget-object v0, p0, Lcom/com2us/hub/activity/a;->a:Lcom/com2us/hub/activity/ActivityAccountEditAuth;

    const-string v1, "2"

    iput-object v1, v0, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->a:Ljava/lang/String;

    goto :goto_1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method
