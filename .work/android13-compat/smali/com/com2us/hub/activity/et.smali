.class Lcom/com2us/hub/activity/et;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityMyInfoEdit;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityMyInfoEdit;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/et;->a:Lcom/com2us/hub/activity/ActivityMyInfoEdit;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/et;)Lcom/com2us/hub/activity/ActivityMyInfoEdit;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/et;->a:Lcom/com2us/hub/activity/ActivityMyInfoEdit;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 5

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/CurrentUser;->pubavatar:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    new-instance v1, Ljava/lang/String;

    invoke-static {v0}, Lcom/com2us/hub/util/Util;->encodeBase64([B)[B

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/String;-><init>([B)V

    invoke-static {v0}, Lcom/com2us/hub/util/Util;->getMD5Hash([B)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v2

    new-instance v3, Lcom/com2us/hub/rosemary/RosemaryWSAccount;

    invoke-direct {v3}, Lcom/com2us/hub/rosemary/RosemaryWSAccount;-><init>()V

    const-string v4, "url"

    invoke-virtual {v3, v2, v4, v1, v0}, Lcom/com2us/hub/rosemary/RosemaryWSAccount;->privateAvatarModify(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/et;->a:Lcom/com2us/hub/activity/ActivityMyInfoEdit;

    new-instance v3, Lcom/com2us/hub/activity/eu;

    invoke-direct {v3, p0, v0, v2}, Lcom/com2us/hub/activity/eu;-><init>(Lcom/com2us/hub/activity/et;Ljava/util/HashMap;Lcom/com2us/hub/api/resource/CurrentUser;)V

    invoke-virtual {v1, v3}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
