.class Lcom/com2us/hub/activity/bm;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityFriendsEx;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityFriendsEx;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/bm;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/activity/bm;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_other_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/FriendListViewAdapter;->notifyDataSetChanged()V

    iget-object v0, p0, Lcom/com2us/hub/activity/bm;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsEx;->b(Lcom/com2us/hub/activity/ActivityFriendsEx;Z)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    :try_start_1
    iget-object v0, p0, Lcom/com2us/hub/activity/bm;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityFriendsEx;->finish()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    goto :goto_0
.end method
