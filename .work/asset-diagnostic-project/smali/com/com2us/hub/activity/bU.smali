.class Lcom/com2us/hub/activity/bU;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendProfile;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/bU;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/bU;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    return-object v0
.end method


# virtual methods
.method public onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/bU;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->finish()V

    return-void
.end method

.method public onSuccess(Lcom/com2us/hub/api/resource/User;Ljava/util/ArrayList;ILjava/util/ArrayList;I)V
    .locals 7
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

    iget-object v0, p0, Lcom/com2us/hub/activity/bU;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    invoke-static {v0, p1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;Lcom/com2us/hub/api/resource/User;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/bU;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/hub/activity/bU;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    invoke-static {v2}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/api/resource/User;

    move-result-object v2

    iget-object v2, v2, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/com2us/hub/api/resource/FriendsManager;->isFriend(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-static {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;Z)V

    iget-object v0, p0, Lcom/com2us/hub/activity/bU;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/bU;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->pubavatar:Ljava/lang/String;

    :goto_0
    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getMainHandler()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/com2us/hub/activity/bV;

    invoke-direct {v2, p0, v0}, Lcom/com2us/hub/activity/bV;-><init>(Lcom/com2us/hub/activity/bU;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    iget-object v0, p0, Lcom/com2us/hub/activity/bU;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    new-instance v1, Lcom/com2us/hub/activity/bX;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/bX;-><init>(Lcom/com2us/hub/activity/bU;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->runOnUiThread(Ljava/lang/Runnable;)V

    iget-object v6, p0, Lcom/com2us/hub/activity/bU;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    new-instance v0, Lcom/com2us/hub/activity/bY;

    move-object v1, p0

    move-object v2, p4

    move-object v3, p2

    move v4, p5

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/com2us/hub/activity/bY;-><init>(Lcom/com2us/hub/activity/bU;Ljava/util/ArrayList;Ljava/util/ArrayList;II)V

    invoke-virtual {v6, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/bU;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->pubavatar:Ljava/lang/String;

    goto :goto_0
.end method
