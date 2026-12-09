.class Lcom/com2us/hub/activity/cH;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/cH;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/cH;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/cH;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 6

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/activity/cH;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;)Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    move-result-object v0

    iget-object v3, v0, Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;->listData:Ljava/util/ArrayList;

    monitor-enter v3
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    iget-object v0, p0, Lcom/com2us/hub/activity/cH;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;Z)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/rosemary/RosemaryWSGame;

    invoke-direct {v1}, Lcom/com2us/hub/rosemary/RosemaryWSGame;-><init>()V

    iget-object v2, p0, Lcom/com2us/hub/activity/cH;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;

    invoke-static {v2}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0xa

    iget-object v5, p0, Lcom/com2us/hub/activity/cH;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;

    invoke-static {v5}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;)Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    move-result-object v5

    iget-object v5, v5, Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-virtual {v1, v0, v2, v4, v5}, Lcom/com2us/hub/rosemary/RosemaryWSGame;->userGameList(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;II)Ljava/util/HashMap;

    move-result-object v0

    const-string v1, "games"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v2, v1, :cond_0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/cH;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;

    new-instance v1, Lcom/com2us/hub/activity/cI;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/cI;-><init>(Lcom/com2us/hub/activity/cH;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->runOnUiThread(Ljava/lang/Runnable;)V

    monitor-exit v3

    :goto_1
    return-void

    :cond_0
    iget-object v1, p0, Lcom/com2us/hub/activity/cH;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;)Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    move-result-object v1

    iget-object v4, v1, Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/com2us/hub/api/resource/GameItem;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_0

    :cond_1
    :try_start_2
    iget-object v0, p0, Lcom/com2us/hub/activity/cH;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;

    iget-object v1, p0, Lcom/com2us/hub/activity/cH;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_2
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_2
    :try_start_3
    monitor-exit v3

    goto :goto_1

    :catchall_0
    move-exception v0

    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catch Ljava/lang/NullPointerException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception v0

    goto :goto_1

    :catch_1
    move-exception v0

    :try_start_5
    iget-object v0, p0, Lcom/com2us/hub/activity/cH;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->finish()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_2
.end method
