.class Lcom/com2us/hub/activity/o;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:Landroid/content/DialogInterface;

.field private final synthetic a:Landroid/graphics/Bitmap;

.field final synthetic a:Lcom/com2us/hub/activity/n;

.field private final synthetic a:Ljava/lang/String;

.field private final synthetic a:[B


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/n;Ljava/lang/String;Landroid/content/DialogInterface;[BLandroid/graphics/Bitmap;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/o;->a:Lcom/com2us/hub/activity/n;

    iput-object p2, p0, Lcom/com2us/hub/activity/o;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/com2us/hub/activity/o;->a:Landroid/content/DialogInterface;

    iput-object p4, p0, Lcom/com2us/hub/activity/o;->a:[B

    iput-object p5, p0, Lcom/com2us/hub/activity/o;->a:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryWSAccount;

    invoke-direct {v0}, Lcom/com2us/hub/rosemary/RosemaryWSAccount;-><init>()V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/hub/activity/o;->a:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/com2us/hub/rosemary/RosemaryWSAccount;->publicAvatarModify(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object v0

    const-string v1, "result"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "result"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "100"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/o;->a:Landroid/content/DialogInterface;

    invoke-interface {v0}, Landroid/content/DialogInterface;->dismiss()V

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "url"

    iget-object v2, p0, Lcom/com2us/hub/activity/o;->a:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "icon"

    iget-object v2, p0, Lcom/com2us/hub/activity/o;->a:[B

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[B)Landroid/content/Intent;

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/hub/activity/o;->a:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lcom/com2us/hub/activity/o;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v1, Lcom/com2us/hub/api/resource/CurrentUser;->bmp_pubavatar:Landroid/graphics/Bitmap;

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/hub/activity/o;->a:Ljava/lang/String;

    iput-object v2, v1, Lcom/com2us/hub/api/resource/CurrentUser;->pubavatar:Ljava/lang/String;

    iget-object v1, p0, Lcom/com2us/hub/activity/o;->a:Lcom/com2us/hub/activity/n;

    invoke-static {v1}, Lcom/com2us/hub/activity/n;->a(Lcom/com2us/hub/activity/n;)Lcom/com2us/hub/activity/m;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/m;->a(Lcom/com2us/hub/activity/m;)Lcom/com2us/hub/activity/l;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/l;->a(Lcom/com2us/hub/activity/l;)Lcom/com2us/hub/activity/j;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/j;->a(Lcom/com2us/hub/activity/j;)Lcom/com2us/hub/activity/i;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/i;->a(Lcom/com2us/hub/activity/i;)Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;

    move-result-object v1

    const/4 v2, -0x1

    invoke-virtual {v1, v2, v0}, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->setResult(ILandroid/content/Intent;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/o;->a:Lcom/com2us/hub/activity/n;

    invoke-static {v0}, Lcom/com2us/hub/activity/n;->a(Lcom/com2us/hub/activity/n;)Lcom/com2us/hub/activity/m;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/m;->a(Lcom/com2us/hub/activity/m;)Lcom/com2us/hub/activity/l;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/l;->a(Lcom/com2us/hub/activity/l;)Lcom/com2us/hub/activity/j;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/j;->a(Lcom/com2us/hub/activity/j;)Lcom/com2us/hub/activity/i;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/i;->a(Lcom/com2us/hub/activity/i;)Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->finish()V

    :goto_0
    invoke-static {}, Lcom/com2us/hub/internal/UIAssistance;->dismissProgressDialog()V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/o;->a:Lcom/com2us/hub/activity/n;

    invoke-static {v0}, Lcom/com2us/hub/activity/n;->a(Lcom/com2us/hub/activity/n;)Lcom/com2us/hub/activity/m;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/m;->a(Lcom/com2us/hub/activity/m;)Lcom/com2us/hub/activity/l;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/l;->a(Lcom/com2us/hub/activity/l;)Lcom/com2us/hub/activity/j;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/j;->a(Lcom/com2us/hub/activity/j;)Lcom/com2us/hub/activity/i;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/i;->a(Lcom/com2us/hub/activity/i;)Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/o;->a:Lcom/com2us/hub/activity/n;

    invoke-static {v1}, Lcom/com2us/hub/activity/n;->a(Lcom/com2us/hub/activity/n;)Lcom/com2us/hub/activity/m;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/m;->a(Lcom/com2us/hub/activity/m;)Lcom/com2us/hub/activity/l;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/l;->a(Lcom/com2us/hub/activity/l;)Lcom/com2us/hub/activity/j;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/j;->a(Lcom/com2us/hub/activity/j;)Lcom/com2us/hub/activity/i;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/i;->a(Lcom/com2us/hub/activity/i;)Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "R.string.HUB_ERRORMSG_NETWORK_OFFLINE"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/UIAssistance;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0
.end method
