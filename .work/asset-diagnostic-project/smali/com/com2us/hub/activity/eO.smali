.class Lcom/com2us/hub/activity/eO;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListViewDelegate;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityMyInfoEx;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityMyInfoEx;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/eO;->a:Lcom/com2us/hub/activity/ActivityMyInfoEx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/eO;)Lcom/com2us/hub/activity/ActivityMyInfoEx;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/eO;->a:Lcom/com2us/hub/activity/ActivityMyInfoEx;

    return-object v0
.end method


# virtual methods
.method public onDataLoadEnd()V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/eO;->a:Lcom/com2us/hub/activity/ActivityMyInfoEx;

    new-instance v1, Lcom/com2us/hub/activity/eS;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/eS;-><init>(Lcom/com2us/hub/activity/eO;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onDataLoadingAndReturnIsMoreData()Z
    .locals 7

    const/4 v6, 0x0

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryWSFriend;

    invoke-direct {v0}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;-><init>()V

    iget-object v2, v1, Lcom/com2us/hub/api/resource/CurrentUser;->uid:Ljava/lang/String;

    iget-object v3, p0, Lcom/com2us/hub/activity/eO;->a:Lcom/com2us/hub/activity/ActivityMyInfoEx;

    invoke-static {v3}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a(Lcom/com2us/hub/activity/ActivityMyInfoEx;)I

    move-result v3

    iget-object v4, p0, Lcom/com2us/hub/activity/eO;->a:Lcom/com2us/hub/activity/ActivityMyInfoEx;

    invoke-static {v4}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a(Lcom/com2us/hub/activity/ActivityMyInfoEx;)Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    move-result-object v4

    iget-object v4, v4, Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    const-string v5, "all"

    invoke-virtual/range {v0 .. v5}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;->friendList(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;IILjava/lang/String;)Ljava/util/HashMap;

    move-result-object v1

    const-string v0, "game_friends_count"

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "other_friends_count"

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "game_friends_count"

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const-string v0, "other_friends_count"

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    add-int/2addr v0, v2

    if-gtz v0, :cond_1

    const-string v0, "mj"

    const-string v1, "\uce5c\uad6c\uac00 \uc5c6\uc2b5\ub2c8\ub2e4."

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/eO;->a:Lcom/com2us/hub/activity/ActivityMyInfoEx;

    new-instance v1, Lcom/com2us/hub/activity/eP;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/eP;-><init>(Lcom/com2us/hub/activity/eO;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    :goto_0
    return v6

    :cond_1
    const-string v0, "friends"

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_0

    move v2, v6

    :goto_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v2, v1, :cond_2

    const/4 v6, 0x1

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lcom/com2us/hub/activity/eO;->a:Lcom/com2us/hub/activity/ActivityMyInfoEx;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a(Lcom/com2us/hub/activity/ActivityMyInfoEx;)Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/com2us/hub/api/resource/User;

    if-nez v1, :cond_4

    :cond_3
    :goto_2
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_1

    :cond_4
    iget-object v3, p0, Lcom/com2us/hub/activity/eO;->a:Lcom/com2us/hub/activity/ActivityMyInfoEx;

    new-instance v4, Lcom/com2us/hub/activity/eQ;

    invoke-direct {v4, p0, v1}, Lcom/com2us/hub/activity/eQ;-><init>(Lcom/com2us/hub/activity/eO;Lcom/com2us/hub/api/resource/User;)V

    invoke-virtual {v3, v4}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_2
.end method

.method public onReadyToNextDataLoading()V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/eO;->a:Lcom/com2us/hub/activity/ActivityMyInfoEx;

    new-instance v1, Lcom/com2us/hub/activity/eR;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/eR;-><init>(Lcom/com2us/hub/activity/eO;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
