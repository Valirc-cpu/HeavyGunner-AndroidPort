.class Lcom/com2us/hub/activity/ac;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/aa;

.field private final synthetic a:Ljava/lang/Integer;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/aa;Ljava/lang/Integer;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ac;->a:Lcom/com2us/hub/activity/aa;

    iput-object p2, p0, Lcom/com2us/hub/activity/ac;->a:Ljava/lang/Integer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/com2us/hub/activity/ac;->a:Lcom/com2us/hub/activity/aa;

    invoke-static {v0}, Lcom/com2us/hub/activity/aa;->a(Lcom/com2us/hub/activity/aa;)Lcom/com2us/hub/activity/ActivityFriends;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_request_to_you_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    iget-object v1, p0, Lcom/com2us/hub/activity/ac;->a:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    sget v2, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_ADDED:I

    iget-object v3, p0, Lcom/com2us/hub/activity/ac;->a:Lcom/com2us/hub/activity/aa;

    invoke-static {v3}, Lcom/com2us/hub/activity/aa;->a(Lcom/com2us/hub/activity/aa;)Lcom/com2us/hub/activity/ActivityFriends;

    move-result-object v3

    invoke-static {v3}, Lcom/com2us/hub/activity/ActivityFriends;->b(Lcom/com2us/hub/activity/ActivityFriends;)Landroid/widget/ListView;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->changeState(IILandroid/widget/ListView;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ac;->a:Lcom/com2us/hub/activity/aa;

    invoke-static {v0}, Lcom/com2us/hub/activity/aa;->a(Lcom/com2us/hub/activity/aa;)Lcom/com2us/hub/activity/ActivityFriends;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_game_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/FriendListViewAdapter;->notifyDataSetChanged()V

    return-void
.end method
