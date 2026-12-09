.class Lcom/com2us/hub/activity/cP;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/cP;->a:Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/activity/cP;->a:Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->a(Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;)Lcom/com2us/hub/activity/FriendListViewAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/FriendListViewAdapter;->notifyDataSetChanged()V

    iget-object v0, p0, Lcom/com2us/hub/activity/cP;->a:Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->a(Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;Z)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    iget-object v0, p0, Lcom/com2us/hub/activity/cP;->a:Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->finish()V

    goto :goto_0
.end method
