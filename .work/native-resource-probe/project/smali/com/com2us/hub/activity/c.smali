.class Lcom/com2us/hub/activity/c;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/c;->a:Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    packed-switch p2, :pswitch_data_0

    :goto_0
    iget-object v0, p0, Lcom/com2us/hub/activity/c;->a:Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/c;->a:Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Ljava/lang/String;

    const-string v1, "U"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/c;->a:Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/com2us/hub/activity/c;->a:Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;

    const-string v2, "R.string.HUB_ACCOUNTEDIT_BLOODTYPE_TEXT_NONE"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/c;->a:Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;

    const-string v1, "U"

    iput-object v1, v0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Ljava/lang/String;

    :cond_1
    :goto_1
    return-void

    :pswitch_0
    iget-object v0, p0, Lcom/com2us/hub/activity/c;->a:Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;

    const-string v1, "A"

    iput-object v1, v0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Ljava/lang/String;

    goto :goto_0

    :pswitch_1
    iget-object v0, p0, Lcom/com2us/hub/activity/c;->a:Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;

    const-string v1, "B"

    iput-object v1, v0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Ljava/lang/String;

    goto :goto_0

    :pswitch_2
    iget-object v0, p0, Lcom/com2us/hub/activity/c;->a:Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;

    const-string v1, "AB"

    iput-object v1, v0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Ljava/lang/String;

    goto :goto_0

    :pswitch_3
    iget-object v0, p0, Lcom/com2us/hub/activity/c;->a:Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;

    const-string v1, "O"

    iput-object v1, v0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Ljava/lang/String;

    goto :goto_0

    :pswitch_4
    iget-object v0, p0, Lcom/com2us/hub/activity/c;->a:Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;

    const-string v1, "U"

    iput-object v1, v0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Ljava/lang/String;

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/com2us/hub/activity/c;->a:Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Ljava/lang/String;

    const-string v1, "A"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/com2us/hub/activity/c;->a:Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/com2us/hub/activity/c;->a:Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;

    const-string v2, "R.string.HUB_ACCOUNTEDIT_BLOODTYPE_TEXT_A"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/c;->a:Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;

    const-string v1, "A"

    iput-object v1, v0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Ljava/lang/String;

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lcom/com2us/hub/activity/c;->a:Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Ljava/lang/String;

    const-string v1, "B"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/com2us/hub/activity/c;->a:Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/com2us/hub/activity/c;->a:Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;

    const-string v2, "R.string.HUB_ACCOUNTEDIT_BLOODTYPE_TEXT_B"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/c;->a:Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;

    const-string v1, "B"

    iput-object v1, v0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Ljava/lang/String;

    goto :goto_1

    :cond_4
    iget-object v0, p0, Lcom/com2us/hub/activity/c;->a:Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Ljava/lang/String;

    const-string v1, "AB"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/com2us/hub/activity/c;->a:Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/com2us/hub/activity/c;->a:Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;

    const-string v2, "R.string.HUB_ACCOUNTEDIT_BLOODTYPE_TEXT_AB"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/c;->a:Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;

    const-string v1, "AB"

    iput-object v1, v0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Ljava/lang/String;

    goto/16 :goto_1

    :cond_5
    iget-object v0, p0, Lcom/com2us/hub/activity/c;->a:Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Ljava/lang/String;

    const-string v1, "O"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/c;->a:Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/com2us/hub/activity/c;->a:Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;

    const-string v2, "R.string.HUB_ACCOUNTEDIT_BLOODTYPE_TEXT_O"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/c;->a:Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;

    const-string v1, "O"

    iput-object v1, v0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Ljava/lang/String;

    goto/16 :goto_1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
    .end packed-switch
.end method
