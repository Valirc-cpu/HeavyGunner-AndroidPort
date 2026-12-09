.class Lcom/com2us/hub/activity/dk;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityJoin;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityJoin;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/dk;->a:Lcom/com2us/hub/activity/ActivityJoin;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/dk;)Lcom/com2us/hub/activity/ActivityJoin;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/dk;->a:Lcom/com2us/hub/activity/ActivityJoin;

    return-object v0
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 4

    if-eqz p2, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/dk;->a:Lcom/com2us/hub/activity/ActivityJoin;

    const-string v1, "R.string.HUB_JOIN_MODAL_PRIVACY_CONTENTS"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityJoin;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/com2us/hub/activity/dk;->a:Lcom/com2us/hub/activity/ActivityJoin;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Lcom/com2us/hub/activity/dk;->a:Lcom/com2us/hub/activity/ActivityJoin;

    const-string v3, "R.string.HUB_JOIN_MODAL_PRIVACY_TITLE"

    invoke-static {v3}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/com2us/hub/activity/ActivityJoin;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/dk;->a:Lcom/com2us/hub/activity/ActivityJoin;

    const-string v2, "R.string.HUB_JOIN_MODAL_PRIVACY_NO"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/ActivityJoin;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/com2us/hub/activity/dl;

    invoke-direct {v2, p0}, Lcom/com2us/hub/activity/dl;-><init>(Lcom/com2us/hub/activity/dk;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/dk;->a:Lcom/com2us/hub/activity/ActivityJoin;

    const-string v2, "R.string.HUB_JOIN_MODAL_PRIVACY_YES"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/ActivityJoin;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/com2us/hub/activity/dm;

    invoke-direct {v2, p0}, Lcom/com2us/hub/activity/dm;-><init>(Lcom/com2us/hub/activity/dk;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/dn;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/dn;-><init>(Lcom/com2us/hub/activity/dk;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    :cond_0
    return-void
.end method
