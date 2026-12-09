.class Lcom/com2us/hub/activity/as;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityFriends;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityFriends;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/as;->a:Lcom/com2us/hub/activity/ActivityFriends;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/as;->a:Lcom/com2us/hub/activity/ActivityFriends;

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_game_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfGame()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/FriendListViewAdapter;->set(Ljava/util/ArrayList;)V

    iget-object v1, p0, Lcom/com2us/hub/activity/as;->a:Lcom/com2us/hub/activity/ActivityFriends;

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_other_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfOther()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/com2us/hub/activity/FriendListViewAdapter;->set(Ljava/util/ArrayList;)V

    return-void
.end method
