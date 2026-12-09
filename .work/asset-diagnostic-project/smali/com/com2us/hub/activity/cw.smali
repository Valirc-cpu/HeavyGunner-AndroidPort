.class Lcom/com2us/hub/activity/cw;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendProfile;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/cw;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/cw;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    return-object v0
.end method


# virtual methods
.method public onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/cw;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->finish()V

    return-void
.end method

.method public onSuccess(Lcom/com2us/hub/api/resource/User;Ljava/util/ArrayList;ILjava/util/ArrayList;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/com2us/hub/api/resource/User;",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/com2us/hub/api/resource/User;",
            ">;I",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/com2us/hub/api/resource/GameItem;",
            ">;I)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/com2us/hub/activity/cw;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    invoke-static {v0, p1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;Lcom/com2us/hub/api/resource/User;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/cw;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/hub/activity/cw;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    invoke-static {v2}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/resource/User;

    move-result-object v2

    iget-object v2, v2, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/com2us/hub/api/resource/FriendsManager;->isFriend(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-static {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;Z)V

    iget-object v0, p0, Lcom/com2us/hub/activity/cw;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/cw;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->pubavatar:Ljava/lang/String;

    :goto_0
    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getMainHandler()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/com2us/hub/activity/cx;

    invoke-direct {v2, p0, v0}, Lcom/com2us/hub/activity/cx;-><init>(Lcom/com2us/hub/activity/cw;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    iget-object v0, p0, Lcom/com2us/hub/activity/cw;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    new-instance v1, Lcom/com2us/hub/activity/cz;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/cz;-><init>(Lcom/com2us/hub/activity/cw;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->runOnUiThread(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/cw;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    new-instance v1, Lcom/com2us/hub/activity/cA;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/cA;-><init>(Lcom/com2us/hub/activity/cw;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/cw;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->pubavatar:Ljava/lang/String;

    goto :goto_0
.end method
