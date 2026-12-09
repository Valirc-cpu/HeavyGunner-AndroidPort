.class Lcom/com2us/hub/activity/cc;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListViewDelegate;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/cc;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/cc;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/cc;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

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

    new-instance v2, Lcom/com2us/hub/rosemary/RosemaryWSGame;

    invoke-direct {v2}, Lcom/com2us/hub/rosemary/RosemaryWSGame;-><init>()V

    iget-object v3, p0, Lcom/com2us/hub/activity/cc;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    invoke-static {v3}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/resource/User;

    move-result-object v3

    iget-object v3, v3, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    iget-object v4, p0, Lcom/com2us/hub/activity/cc;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    invoke-static {v4}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)I

    move-result v4

    iget-object v5, p0, Lcom/com2us/hub/activity/cc;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    invoke-static {v5}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    move-result-object v5

    iget-object v5, v5, Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-virtual {v2, v0, v3, v4, v5}, Lcom/com2us/hub/rosemary/RosemaryWSGame;->userGameList(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;II)Ljava/util/HashMap;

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

    const-string v0, "mj"

    const-string v2, "\uac8c\uc784\uc774 \uc5c6\uc2b5\ub2c8\ub2e4."

    invoke-static {v0, v2}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/cc;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    new-instance v2, Lcom/com2us/hub/activity/cd;

    invoke-direct {v2, p0}, Lcom/com2us/hub/activity/cd;-><init>(Lcom/com2us/hub/activity/cc;)V

    invoke-virtual {v0, v2}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    :goto_0
    return v1

    :cond_1
    const-string v0, "games"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-eqz v2, :cond_0

    :goto_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v1, v2, :cond_2

    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    iget-object v2, p0, Lcom/com2us/hub/activity/cc;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    invoke-static {v2}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    move-result-object v2

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/com2us/hub/activity/cc;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    new-instance v3, Lcom/com2us/hub/activity/ce;

    invoke-direct {v3, p0, v0, v1}, Lcom/com2us/hub/activity/ce;-><init>(Lcom/com2us/hub/activity/cc;Ljava/util/ArrayList;I)V

    invoke-virtual {v2, v3}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method

.method public onReadyToNextDataLoading()V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/cc;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    new-instance v1, Lcom/com2us/hub/activity/cf;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/cf;-><init>(Lcom/com2us/hub/activity/cc;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
