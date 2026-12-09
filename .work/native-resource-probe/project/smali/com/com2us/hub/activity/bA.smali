.class Lcom/com2us/hub/activity/bA;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListViewDelegate;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityFriendsInfoGame;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityFriendsInfoGame;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/bA;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoGame;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/bA;)Lcom/com2us/hub/activity/ActivityFriendsInfoGame;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/bA;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoGame;

    return-object v0
.end method


# virtual methods
.method public onDataLoadEnd()V
    .locals 0

    return-void
.end method

.method public onDataLoadingAndReturnIsMoreData()Z
    .locals 6

    const/4 v1, 0x0

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    new-instance v2, Lcom/com2us/hub/rosemary/RosemaryWSFriend;

    invoke-direct {v2}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;-><init>()V

    sget v3, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->numOfLoad:I

    iget-object v4, p0, Lcom/com2us/hub/activity/bA;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoGame;

    invoke-static {v4}, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoGame;)Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    move-result-object v4

    iget-object v4, v4, Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    iget-object v5, p0, Lcom/com2us/hub/activity/bA;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoGame;

    invoke-static {v5}, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoGame;)Lcom/com2us/hub/api/resource/GameItem;

    move-result-object v5

    iget-object v5, v5, Lcom/com2us/hub/api/resource/GameItem;->gameindex:Ljava/lang/String;

    invoke-virtual {v2, v0, v3, v4, v5}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;->gameFriendList(Lcom/com2us/hub/api/resource/CurrentUser;IILjava/lang/String;)Ljava/util/HashMap;

    move-result-object v2

    const-string v0, "count"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "count"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-gtz v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/bA;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoGame;

    new-instance v2, Lcom/com2us/hub/activity/bB;

    invoke-direct {v2, p0}, Lcom/com2us/hub/activity/bB;-><init>(Lcom/com2us/hub/activity/bA;)V

    invoke-virtual {v0, v2}, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    move v0, v1

    :goto_0
    return v0

    :cond_1
    const-string v0, "friends"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-nez v2, :cond_2

    move v0, v1

    goto :goto_0

    :cond_2
    move v2, v1

    :goto_1
    :try_start_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v2, v1, :cond_3

    :goto_2
    const/4 v0, 0x1

    goto :goto_0

    :cond_3
    iget-object v1, p0, Lcom/com2us/hub/activity/bA;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoGame;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoGame;)Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    move-result-object v1

    iget-object v3, v1, Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/com2us/hub/api/resource/User;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_1

    :catch_0
    move-exception v0

    iget-object v0, p0, Lcom/com2us/hub/activity/bA;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoGame;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->finish()V

    goto :goto_2
.end method

.method public onReadyToNextDataLoading()V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/bA;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoGame;

    new-instance v1, Lcom/com2us/hub/activity/bD;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/bD;-><init>(Lcom/com2us/hub/activity/bA;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
