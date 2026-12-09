.class Lcom/com2us/hub/activity/N;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityFriends;

.field private final synthetic a:Lcom/com2us/hub/api/resource/CurrentUser;

.field private final synthetic a:Ljava/lang/Integer;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityFriends;Ljava/lang/Integer;Lcom/com2us/hub/api/resource/CurrentUser;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/N;->a:Lcom/com2us/hub/activity/ActivityFriends;

    iput-object p2, p0, Lcom/com2us/hub/activity/N;->a:Ljava/lang/Integer;

    iput-object p3, p0, Lcom/com2us/hub/activity/N;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/N;)Lcom/com2us/hub/activity/ActivityFriends;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/N;->a:Lcom/com2us/hub/activity/ActivityFriends;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lcom/com2us/hub/activity/N;->a:Lcom/com2us/hub/activity/ActivityFriends;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_request_to_me_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    iget-object v1, p0, Lcom/com2us/hub/activity/N;->a:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getItem(I)Lcom/com2us/hub/api/resource/User;

    move-result-object v1

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryWSFriend;

    invoke-direct {v0}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;-><init>()V

    iget-object v2, p0, Lcom/com2us/hub/activity/N;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    iget-object v3, v1, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    const-string v4, "accept"

    invoke-virtual {v0, v2, v3, v4}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;->friendRequestAction(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object v0

    const-string v2, "result"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "result"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v2, "100"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/N;->a:Lcom/com2us/hub/activity/ActivityFriends;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_game_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Lcom/com2us/hub/activity/FriendListViewAdapter;->add(ILcom/com2us/hub/api/resource/User;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/N;->a:Lcom/com2us/hub/activity/ActivityFriends;

    new-instance v1, Lcom/com2us/hub/activity/O;

    iget-object v2, p0, Lcom/com2us/hub/activity/N;->a:Ljava/lang/Integer;

    invoke-direct {v1, p0, v2}, Lcom/com2us/hub/activity/O;-><init>(Lcom/com2us/hub/activity/N;Ljava/lang/Integer;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriends;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/N;->a:Lcom/com2us/hub/activity/ActivityFriends;

    new-instance v1, Lcom/com2us/hub/activity/P;

    iget-object v2, p0, Lcom/com2us/hub/activity/N;->a:Ljava/lang/Integer;

    invoke-direct {v1, p0, v2}, Lcom/com2us/hub/activity/P;-><init>(Lcom/com2us/hub/activity/N;Ljava/lang/Integer;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriends;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0
.end method
