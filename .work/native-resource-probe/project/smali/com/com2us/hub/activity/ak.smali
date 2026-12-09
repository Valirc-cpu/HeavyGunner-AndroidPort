.class Lcom/com2us/hub/activity/ak;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityFriends;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityFriends;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ak;->a:Lcom/com2us/hub/activity/ActivityFriends;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ak;)Lcom/com2us/hub/activity/ActivityFriends;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ak;->a:Lcom/com2us/hub/activity/ActivityFriends;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v4, 0x0

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryWSFriend;

    invoke-direct {v0}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;-><init>()V

    iget-object v2, v1, Lcom/com2us/hub/api/resource/CurrentUser;->uid:Ljava/lang/String;

    sget v3, Lcom/com2us/hub/activity/ActivityFriends;->numOfLoad:I

    const-string v5, "both"

    invoke-virtual/range {v0 .. v5}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;->friendList(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;IILjava/lang/String;)Ljava/util/HashMap;

    move-result-object v2

    const-string v0, "game_friends_count"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const-string v0, "other_friends_count"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const-string v0, "friends"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    :goto_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v4, v2, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/ak;->a:Lcom/com2us/hub/activity/ActivityFriends;

    new-instance v1, Lcom/com2us/hub/activity/al;

    invoke-direct {v1, p0, v3, v5}, Lcom/com2us/hub/activity/al;-><init>(Lcom/com2us/hub/activity/ak;II)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriends;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :cond_0
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/com2us/hub/api/resource/User;

    iget-object v2, v2, Lcom/com2us/hub/api/resource/User;->friendtype:Ljava/lang/String;

    const-string v6, "game_friends"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfGame()Ljava/util/ArrayList;

    move-result-object v6

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/com2us/hub/api/resource/User;

    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v2, p0, Lcom/com2us/hub/activity/ak;->a:Lcom/com2us/hub/activity/ActivityFriends;

    invoke-static {v2}, Lcom/com2us/hub/activity/ActivityFriends;->c(Lcom/com2us/hub/activity/ActivityFriends;)Landroid/widget/ListView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget v6, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-static {}, Lcom/com2us/hub/activity/ActivityFriends;->a()I

    move-result v7

    add-int/2addr v6, v7

    iput v6, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_1
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/com2us/hub/api/resource/User;

    iget-object v2, v2, Lcom/com2us/hub/api/resource/User;->friendtype:Ljava/lang/String;

    const-string v6, "other_friends"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfOther()Ljava/util/ArrayList;

    move-result-object v6

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/com2us/hub/api/resource/User;

    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v2, p0, Lcom/com2us/hub/activity/ak;->a:Lcom/com2us/hub/activity/ActivityFriends;

    invoke-static {v2}, Lcom/com2us/hub/activity/ActivityFriends;->d(Lcom/com2us/hub/activity/ActivityFriends;)Landroid/widget/ListView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget v6, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-static {}, Lcom/com2us/hub/activity/ActivityFriends;->a()I

    move-result v7

    add-int/2addr v6, v7

    iput v6, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    goto :goto_1
.end method
