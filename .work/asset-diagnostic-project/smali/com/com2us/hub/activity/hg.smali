.class Lcom/com2us/hub/activity/hg;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateLogin;


# instance fields
.field private final synthetic a:I

.field private final synthetic a:Ljava/lang/String;

.field private final synthetic a:Z

.field private final synthetic b:Z


# direct methods
.method constructor <init>(ZZLjava/lang/String;I)V
    .locals 0

    iput-boolean p1, p0, Lcom/com2us/hub/activity/hg;->a:Z

    iput-boolean p2, p0, Lcom/com2us/hub/activity/hg;->b:Z

    iput-object p3, p0, Lcom/com2us/hub/activity/hg;->a:Ljava/lang/String;

    iput p4, p0, Lcom/com2us/hub/activity/hg;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const/16 v1, -0x24

    if-eqz p2, :cond_0

    const-string v0, "200"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/com2us/hub/activity/hg;->a:I

    invoke-static {v0, v1}, Lcom/com2us/hub/activity/HubConstant;->HubCallback(II)V

    :goto_0
    return-void

    :cond_0
    if-eqz p2, :cond_1

    const-string v0, "210"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/com2us/hub/activity/hg;->a:I

    invoke-static {v0, v1}, Lcom/com2us/hub/activity/HubConstant;->HubCallback(II)V

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_2

    const-string v0, "220"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget v0, p0, Lcom/com2us/hub/activity/hg;->a:I

    const/16 v1, -0x42

    invoke-static {v0, v1}, Lcom/com2us/hub/activity/HubConstant;->HubCallback(II)V

    goto :goto_0

    :cond_2
    if-eqz p2, :cond_3

    const-string v0, "230"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/com2us/hub/activity/hg;->a:I

    const/16 v1, -0x18

    invoke-static {v0, v1}, Lcom/com2us/hub/activity/HubConstant;->HubCallback(II)V

    goto :goto_0

    :cond_3
    if-eqz p2, :cond_4

    const-string v0, "240"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget v0, p0, Lcom/com2us/hub/activity/hg;->a:I

    const/16 v1, -0x13

    invoke-static {v0, v1}, Lcom/com2us/hub/activity/HubConstant;->HubCallback(II)V

    goto :goto_0

    :cond_4
    iget v0, p0, Lcom/com2us/hub/activity/hg;->a:I

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/com2us/hub/activity/HubConstant;->HubCallback(II)V

    goto :goto_0
.end method

.method public onSuccess(Lcom/com2us/hub/api/resource/CurrentUser;)V
    .locals 2

    iget-boolean v0, p0, Lcom/com2us/hub/activity/hg;->a:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/com2us/hub/api/resource/CurrentUser;->isTemp()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/com2us/hub/api/ui/Dashboard;->isOpen()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p1, Lcom/com2us/hub/api/resource/CurrentUser;->nickname:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/com2us/hub/api/resource/CurrentUser;->getPubavatarBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/api/ui/Notification;->playWelcome(Ljava/lang/String;Landroid/graphics/Bitmap;)Z

    :cond_0
    iget-boolean v0, p0, Lcom/com2us/hub/activity/hg;->b:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/hg;->a:Ljava/lang/String;

    invoke-static {v0}, Lcom/com2us/hub/activity/HubConstant;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-static {v0}, Lcom/com2us/hub/activity/HubConstant;->setJoinTempPassword(Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/com2us/hub/facebook/SessionStore;->clear(Landroid/content/Context;)V

    invoke-static {p1}, Lcom/com2us/hub/activity/HubConstant;->HubAddToUserPool(Lcom/com2us/hub/api/resource/User;)Ljava/lang/String;

    iget v0, p0, Lcom/com2us/hub/activity/hg;->a:I

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/com2us/hub/activity/HubConstant;->HubCallback(II)V

    return-void

    :cond_1
    iget-object v0, p0, Lcom/com2us/hub/activity/hg;->a:Ljava/lang/String;

    goto :goto_0
.end method
