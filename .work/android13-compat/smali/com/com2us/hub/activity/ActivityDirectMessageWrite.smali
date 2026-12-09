.class public Lcom/com2us/hub/activity/ActivityDirectMessageWrite;
.super Landroid/app/Activity;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method public clickBtnImage(Landroid/view/View;)V
    .locals 2

    const-string v0, "mj"

    const-string v1, "Image \ucca8\ubd80"

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public clickBtnSend(Landroid/view/View;)V
    .locals 5

    invoke-static {}, Lcom/com2us/hub/api/CSHub;->isUserLoggedIn()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getPubavatarBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/util/Util;->getByteArrFromBitmap(Landroid/graphics/Bitmap;)[B

    move-result-object v2

    new-instance v3, Ljava/lang/String;

    invoke-static {v2}, Lcom/com2us/hub/util/Util;->encodeBase64([B)[B

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/String;-><init>([B)V

    invoke-static {v2}, Lcom/com2us/hub/util/Util;->getMD5Hash([B)Ljava/lang/String;

    new-instance v2, Lcom/com2us/hub/api/resource/dm/DirectMessage;

    invoke-direct {v2}, Lcom/com2us/hub/api/resource/dm/DirectMessage;-><init>()V

    const-string v3, "2192792"

    invoke-virtual {v2, v3}, Lcom/com2us/hub/api/resource/dm/DirectMessage;->setOpponentUserUid(Ljava/lang/String;)V

    const-string v3, "\uc804\ub9bd\uc120\uc655\uc790"

    invoke-virtual {v2, v3}, Lcom/com2us/hub/api/resource/dm/DirectMessage;->setMsgContext(Ljava/lang/String;)V

    new-instance v3, Lcom/com2us/hub/api/resource/dm/Attachment;

    invoke-direct {v3}, Lcom/com2us/hub/api/resource/dm/Attachment;-><init>()V

    invoke-virtual {v3, v1}, Lcom/com2us/hub/api/resource/dm/Attachment;->setImg(Landroid/graphics/Bitmap;)V

    invoke-virtual {v2, v3}, Lcom/com2us/hub/api/resource/dm/DirectMessage;->setAttachment(Lcom/com2us/hub/api/resource/dm/Attachment;)V

    new-instance v1, Lcom/com2us/hub/api/async/AsyncDMWrite;

    new-instance v3, Lcom/com2us/hub/activity/E;

    invoke-direct {v3, p0}, Lcom/com2us/hub/activity/E;-><init>(Lcom/com2us/hub/activity/ActivityDirectMessageWrite;)V

    invoke-direct {v1, p0, v3}, Lcom/com2us/hub/api/async/AsyncDMWrite;-><init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateDMWrite;)V

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3}, Lcom/com2us/hub/api/async/AsyncDMWrite;->request(Lcom/com2us/hub/api/resource/CurrentUser;Lcom/com2us/hub/api/resource/dm/DirectMessage;Z)V

    :goto_0
    return-void

    :cond_0
    new-instance v0, Lcom/com2us/hub/activity/F;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/F;-><init>(Lcom/com2us/hub/activity/ActivityDirectMessageWrite;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityDirectMessageWrite;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "R.style.HubTheme"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityDirectMessageWrite;->setTheme(I)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "R.layout.hub_activity_direct_message_write"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityDirectMessageWrite;->setContentView(I)V

    return-void
.end method

.method protected onPause()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method protected onRestart()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onRestart()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    return-void
.end method

.method protected onStop()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    return-void
.end method
