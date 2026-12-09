.class Lcom/com2us/hub/activity/m;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/widget/AdapterView$OnItemClickListener;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/l;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/l;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/m;->a:Lcom/com2us/hub/activity/l;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/m;)Lcom/com2us/hub/activity/l;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/m;->a:Lcom/com2us/hub/activity/l;

    return-object v0
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    const-string v0, "mj"

    const-string v1, "onItemClick ActivityAccountEditPubavatar"

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Landroid/widget/AdapterView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    check-cast p2, Landroid/widget/ImageView;

    invoke-virtual {p2}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    iget-object v1, p0, Lcom/com2us/hub/activity/m;->a:Lcom/com2us/hub/activity/l;

    invoke-static {v1}, Lcom/com2us/hub/activity/l;->a(Lcom/com2us/hub/activity/l;)Lcom/com2us/hub/activity/j;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/j;->a(Lcom/com2us/hub/activity/j;)Lcom/com2us/hub/activity/i;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/i;->a(Lcom/com2us/hub/activity/i;)Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v3, "R.drawable.state_games_gameicon_onload"

    invoke-static {v3}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    move-object v1, v2

    check-cast v1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v4

    move-object v1, v3

    check-cast v1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-static {v4, v1}, Lcom/com2us/hub/util/Util;->isEqualOfBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)Z

    move-result v1

    if-eqz v1, :cond_0

    :goto_0
    return-void

    :cond_0
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v3, p0, Lcom/com2us/hub/activity/m;->a:Lcom/com2us/hub/activity/l;

    invoke-static {v3}, Lcom/com2us/hub/activity/l;->a(Lcom/com2us/hub/activity/l;)Lcom/com2us/hub/activity/j;

    move-result-object v3

    invoke-static {v3}, Lcom/com2us/hub/activity/j;->a(Lcom/com2us/hub/activity/j;)Lcom/com2us/hub/activity/i;

    move-result-object v3

    invoke-static {v3}, Lcom/com2us/hub/activity/i;->a(Lcom/com2us/hub/activity/i;)Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setIcon(Landroid/graphics/drawable/Drawable;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    iget-object v3, p0, Lcom/com2us/hub/activity/m;->a:Lcom/com2us/hub/activity/l;

    invoke-static {v3}, Lcom/com2us/hub/activity/l;->a(Lcom/com2us/hub/activity/l;)Lcom/com2us/hub/activity/j;

    move-result-object v3

    invoke-static {v3}, Lcom/com2us/hub/activity/j;->a(Lcom/com2us/hub/activity/j;)Lcom/com2us/hub/activity/i;

    move-result-object v3

    invoke-static {v3}, Lcom/com2us/hub/activity/i;->a(Lcom/com2us/hub/activity/i;)Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;

    move-result-object v3

    const-string v4, "R.string.HUB_ACCOUNTEDIT_PUBAVATAR_DIALOG_TITLE"

    invoke-static {v4}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    iget-object v3, p0, Lcom/com2us/hub/activity/m;->a:Lcom/com2us/hub/activity/l;

    invoke-static {v3}, Lcom/com2us/hub/activity/l;->a(Lcom/com2us/hub/activity/l;)Lcom/com2us/hub/activity/j;

    move-result-object v3

    invoke-static {v3}, Lcom/com2us/hub/activity/j;->a(Lcom/com2us/hub/activity/j;)Lcom/com2us/hub/activity/i;

    move-result-object v3

    invoke-static {v3}, Lcom/com2us/hub/activity/i;->a(Lcom/com2us/hub/activity/i;)Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;

    move-result-object v3

    const-string v4, "R.string.HUB_ACCOUNTEDIT_PUBAVATAR_DIALOG_MESSAGE"

    invoke-static {v4}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    iget-object v3, p0, Lcom/com2us/hub/activity/m;->a:Lcom/com2us/hub/activity/l;

    invoke-static {v3}, Lcom/com2us/hub/activity/l;->a(Lcom/com2us/hub/activity/l;)Lcom/com2us/hub/activity/j;

    move-result-object v3

    invoke-static {v3}, Lcom/com2us/hub/activity/j;->a(Lcom/com2us/hub/activity/j;)Lcom/com2us/hub/activity/i;

    move-result-object v3

    invoke-static {v3}, Lcom/com2us/hub/activity/i;->a(Lcom/com2us/hub/activity/i;)Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;

    move-result-object v3

    const-string v4, "R.string.HUB_ACCOUNTEDIT_PUBAVATAR_DIALOG_YES"

    invoke-static {v4}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/com2us/hub/activity/n;

    invoke-direct {v4, p0, v2, v0}, Lcom/com2us/hub/activity/n;-><init>(Lcom/com2us/hub/activity/m;Landroid/graphics/drawable/Drawable;Ljava/lang/String;)V

    invoke-virtual {v1, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/m;->a:Lcom/com2us/hub/activity/l;

    invoke-static {v1}, Lcom/com2us/hub/activity/l;->a(Lcom/com2us/hub/activity/l;)Lcom/com2us/hub/activity/j;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/j;->a(Lcom/com2us/hub/activity/j;)Lcom/com2us/hub/activity/i;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/i;->a(Lcom/com2us/hub/activity/i;)Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;

    move-result-object v1

    const-string v2, "R.string.HUB_ACCOUNTEDIT_PUBAVATAR_DIALOG_NO"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/com2us/hub/activity/p;

    invoke-direct {v2, p0}, Lcom/com2us/hub/activity/p;-><init>(Lcom/com2us/hub/activity/m;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto/16 :goto_0
.end method
