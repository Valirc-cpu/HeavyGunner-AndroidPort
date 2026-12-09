.class Lcom/com2us/hub/activity/eJ;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListViewDelegate;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityMyInfoEx;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityMyInfoEx;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/eJ;->a:Lcom/com2us/hub/activity/ActivityMyInfoEx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/eJ;)Lcom/com2us/hub/activity/ActivityMyInfoEx;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/eJ;->a:Lcom/com2us/hub/activity/ActivityMyInfoEx;

    return-object v0
.end method


# virtual methods
.method public onDataLoadEnd()V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/eJ;->a:Lcom/com2us/hub/activity/ActivityMyInfoEx;

    new-instance v1, Lcom/com2us/hub/activity/eN;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/eN;-><init>(Lcom/com2us/hub/activity/eJ;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->runOnUiThread(Ljava/lang/Runnable;)V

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

    iget-object v3, v0, Lcom/com2us/hub/api/resource/CurrentUser;->uid:Ljava/lang/String;

    iget-object v4, p0, Lcom/com2us/hub/activity/eJ;->a:Lcom/com2us/hub/activity/ActivityMyInfoEx;

    invoke-static {v4}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a(Lcom/com2us/hub/activity/ActivityMyInfoEx;)I

    move-result v4

    iget-object v5, p0, Lcom/com2us/hub/activity/eJ;->a:Lcom/com2us/hub/activity/ActivityMyInfoEx;

    invoke-static {v5}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a(Lcom/com2us/hub/activity/ActivityMyInfoEx;)Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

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

    iget-object v0, p0, Lcom/com2us/hub/activity/eJ;->a:Lcom/com2us/hub/activity/ActivityMyInfoEx;

    new-instance v2, Lcom/com2us/hub/activity/eK;

    invoke-direct {v2, p0}, Lcom/com2us/hub/activity/eK;-><init>(Lcom/com2us/hub/activity/eJ;)V

    invoke-virtual {v0, v2}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->runOnUiThread(Ljava/lang/Runnable;)V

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

    move v2, v1

    :goto_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v2, v1, :cond_2

    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lcom/com2us/hub/activity/eJ;->a:Lcom/com2us/hub/activity/ActivityMyInfoEx;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a(Lcom/com2us/hub/activity/ActivityMyInfoEx;)Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/com2us/hub/api/resource/GameItem;

    iget-object v3, p0, Lcom/com2us/hub/activity/eJ;->a:Lcom/com2us/hub/activity/ActivityMyInfoEx;

    new-instance v4, Lcom/com2us/hub/activity/eL;

    invoke-direct {v4, p0, v1}, Lcom/com2us/hub/activity/eL;-><init>(Lcom/com2us/hub/activity/eJ;Lcom/com2us/hub/api/resource/GameItem;)V

    invoke-virtual {v3, v4}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_3
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_1
.end method

.method public onReadyToNextDataLoading()V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/eJ;->a:Lcom/com2us/hub/activity/ActivityMyInfoEx;

    new-instance v1, Lcom/com2us/hub/activity/eM;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/eM;-><init>(Lcom/com2us/hub/activity/eJ;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
