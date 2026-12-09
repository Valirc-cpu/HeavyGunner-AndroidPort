.class Lcom/com2us/hub/activity/cJ;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/cJ;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/activity/cJ;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;)Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;->notifyDataSetChanged()V

    iget-object v0, p0, Lcom/com2us/hub/activity/cJ;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;Z)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    iget-object v0, p0, Lcom/com2us/hub/activity/cJ;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->finish()V

    goto :goto_0
.end method
