.class Lcom/com2us/hub/activity/e;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityAccountEditGender;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityAccountEditGender;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/e;->a:Lcom/com2us/hub/activity/ActivityAccountEditGender;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    packed-switch p2, :pswitch_data_0

    :goto_0
    iget-object v0, p0, Lcom/com2us/hub/activity/e;->a:Lcom/com2us/hub/activity/ActivityAccountEditGender;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityAccountEditGender;->a:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/e;->a:Lcom/com2us/hub/activity/ActivityAccountEditGender;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityAccountEditGender;->a:Ljava/lang/String;

    const-string v1, "U"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/e;->a:Lcom/com2us/hub/activity/ActivityAccountEditGender;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityAccountEditGender;->a:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/com2us/hub/activity/e;->a:Lcom/com2us/hub/activity/ActivityAccountEditGender;

    const-string v2, "R.string.HUB_ACCOUNTEDIT_GENDER_TEXT_NOT"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/ActivityAccountEditGender;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    :goto_1
    return-void

    :pswitch_0
    iget-object v0, p0, Lcom/com2us/hub/activity/e;->a:Lcom/com2us/hub/activity/ActivityAccountEditGender;

    const-string v1, "M"

    iput-object v1, v0, Lcom/com2us/hub/activity/ActivityAccountEditGender;->a:Ljava/lang/String;

    goto :goto_0

    :pswitch_1
    iget-object v0, p0, Lcom/com2us/hub/activity/e;->a:Lcom/com2us/hub/activity/ActivityAccountEditGender;

    const-string v1, "F"

    iput-object v1, v0, Lcom/com2us/hub/activity/ActivityAccountEditGender;->a:Ljava/lang/String;

    goto :goto_0

    :pswitch_2
    iget-object v0, p0, Lcom/com2us/hub/activity/e;->a:Lcom/com2us/hub/activity/ActivityAccountEditGender;

    const-string v1, "U"

    iput-object v1, v0, Lcom/com2us/hub/activity/ActivityAccountEditGender;->a:Ljava/lang/String;

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/com2us/hub/activity/e;->a:Lcom/com2us/hub/activity/ActivityAccountEditGender;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityAccountEditGender;->a:Ljava/lang/String;

    const-string v1, "M"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/com2us/hub/activity/e;->a:Lcom/com2us/hub/activity/ActivityAccountEditGender;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityAccountEditGender;->a:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/com2us/hub/activity/e;->a:Lcom/com2us/hub/activity/ActivityAccountEditGender;

    const-string v2, "R.string.HUB_ACCOUNTEDIT_GENDER_TEXT_MAN"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/ActivityAccountEditGender;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lcom/com2us/hub/activity/e;->a:Lcom/com2us/hub/activity/ActivityAccountEditGender;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityAccountEditGender;->a:Ljava/lang/String;

    const-string v1, "F"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/e;->a:Lcom/com2us/hub/activity/ActivityAccountEditGender;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityAccountEditGender;->a:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/com2us/hub/activity/e;->a:Lcom/com2us/hub/activity/ActivityAccountEditGender;

    const-string v2, "R.string.HUB_ACCOUNTEDIT_GENDER_TEXT_WOMAN"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/ActivityAccountEditGender;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method
