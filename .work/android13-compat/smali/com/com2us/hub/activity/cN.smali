.class Lcom/com2us/hub/activity/cN;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/cN;->a:Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/cN;)Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/cN;->a:Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 6

    iget-object v0, p0, Lcom/com2us/hub/activity/cN;->a:Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->a(Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;Z)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryWSFriend;

    invoke-direct {v0}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;-><init>()V

    iget-object v2, v1, Lcom/com2us/hub/api/resource/CurrentUser;->uid:Ljava/lang/String;

    iget-object v3, p0, Lcom/com2us/hub/activity/cN;->a:Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;

    invoke-static {v3}, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->a(Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;)I

    move-result v3

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v4

    invoke-virtual {v4}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfOther()Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    const-string v5, "other_friends"

    invoke-virtual/range {v0 .. v5}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;->friendList(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;IILjava/lang/String;)Ljava/util/HashMap;

    move-result-object v0

    const-string v2, "friends"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v3, v2, :cond_0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/com2us/hub/activity/cN;->a:Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;

    new-instance v1, Lcom/com2us/hub/activity/cO;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/cO;-><init>(Lcom/com2us/hub/activity/cN;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_1
    return-void

    :cond_0
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/com2us/hub/api/resource/User;

    iget-object v2, v2, Lcom/com2us/hub/api/resource/User;->friendtype:Ljava/lang/String;

    const-string v4, "game_friends"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/com2us/hub/api/resource/User;

    iget-object v2, v2, Lcom/com2us/hub/api/resource/User;->friendtype:Ljava/lang/String;

    const-string v4, "other_friends"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v4

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/com2us/hub/api/resource/User;

    iget-object v2, v2, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    invoke-virtual {v4, v2}, Lcom/com2us/hub/api/resource/FriendsManager;->isFriend(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfOther()Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/com2us/hub/api/resource/User;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/com2us/hub/activity/cN;->a:Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;

    iget-object v1, p0, Lcom/com2us/hub/activity/cN;->a:Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->a(Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_1
.end method
