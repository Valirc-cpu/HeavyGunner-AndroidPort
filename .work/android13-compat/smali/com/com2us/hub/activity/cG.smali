.class Lcom/com2us/hub/activity/cG;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/AbsListView$OnScrollListener;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/cG;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScroll(Landroid/widget/AbsListView;III)V
    .locals 3

    add-int v0, p2, p3

    if-ne v0, p4, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/cG;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/cG;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->b(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;)Ljava/lang/Runnable;

    move-result-object v1

    monitor-enter v1

    :try_start_0
    new-instance v0, Ljava/lang/Thread;

    iget-object v2, p0, Lcom/com2us/hub/activity/cG;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;

    invoke-static {v2}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->b(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    monitor-exit v1

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .locals 0

    return-void
.end method
