.class Lcom/com2us/hub/activity/bH;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequest;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/bG;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/bG;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/bH;->a:Lcom/com2us/hub/activity/bG;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/bH;)Lcom/com2us/hub/activity/bG;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/bH;->a:Lcom/com2us/hub/activity/bG;

    return-object v0
.end method


# virtual methods
.method public onAlreadyRequestFriendToMe(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const-string v0, "mj"

    const-string v1, "onAlreadyRequestFriendToMe"

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    const-string v0, "game_friends"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "other_friends"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/bH;->a:Lcom/com2us/hub/activity/bG;

    invoke-static {v0}, Lcom/com2us/hub/activity/bG;->a(Lcom/com2us/hub/activity/bG;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/bK;

    invoke-direct {v1, p0, p4}, Lcom/com2us/hub/activity/bK;-><init>(Lcom/com2us/hub/activity/bH;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onAlreadyRequestFriendToYou(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/bH;->a:Lcom/com2us/hub/activity/bG;

    invoke-static {v0}, Lcom/com2us/hub/activity/bG;->a(Lcom/com2us/hub/activity/bG;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/bL;

    invoke-direct {v1, p0, p3}, Lcom/com2us/hub/activity/bL;-><init>(Lcom/com2us/hub/activity/bH;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const-string v0, "mj"

    const-string v1, "onFail"

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/bH;->a:Lcom/com2us/hub/activity/bG;

    invoke-static {v0}, Lcom/com2us/hub/activity/bG;->a(Lcom/com2us/hub/activity/bG;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/bJ;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/bJ;-><init>(Lcom/com2us/hub/activity/bH;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/String;)V
    .locals 2

    const-string v0, "mj"

    const-string v1, "onSuccess"

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/bH;->a:Lcom/com2us/hub/activity/bG;

    invoke-static {v0}, Lcom/com2us/hub/activity/bG;->a(Lcom/com2us/hub/activity/bG;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/bI;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/bI;-><init>(Lcom/com2us/hub/activity/bH;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
