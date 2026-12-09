.class Lcom/com2us/hub/activity/au;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityFriends;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityFriends;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/au;->a:Lcom/com2us/hub/activity/ActivityFriends;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/com2us/hub/activity/au;->a:Lcom/com2us/hub/activity/ActivityFriends;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriends;->a(Lcom/com2us/hub/activity/ActivityFriends;)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v0, p0, Lcom/com2us/hub/activity/au;->a:Lcom/com2us/hub/activity/ActivityFriends;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriends;->a(Lcom/com2us/hub/activity/ActivityFriends;)Landroid/widget/RadioGroup;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/RadioGroup;->setVisibility(I)V

    iget-object v0, p0, Lcom/com2us/hub/activity/au;->a:Lcom/com2us/hub/activity/ActivityFriends;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriends;->a(Lcom/com2us/hub/activity/ActivityFriends;)Landroid/widget/ImageButton;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setVisibility(I)V

    iget-object v0, p0, Lcom/com2us/hub/activity/au;->a:Lcom/com2us/hub/activity/ActivityFriends;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriends;->a(Lcom/com2us/hub/activity/ActivityFriends;)Landroid/widget/RadioGroup;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/RadioGroup;->getCheckedRadioButtonId()I

    move-result v0

    const-string v1, "R.id.hub_friend_1"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    if-ne v0, v1, :cond_5

    iget-object v0, p0, Lcom/com2us/hub/activity/au;->a:Lcom/com2us/hub/activity/ActivityFriends;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriends;->a(Lcom/com2us/hub/activity/ActivityFriends;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    :cond_0
    :goto_0
    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/au;->a:Lcom/com2us/hub/activity/ActivityFriends;

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_game_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v1}, Lcom/com2us/hub/activity/FriendListViewAdapter;->isInit()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/com2us/hub/activity/au;->a:Lcom/com2us/hub/activity/ActivityFriends;

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_game_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfGame()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/FriendListViewAdapter;->set(Ljava/util/ArrayList;)V

    :cond_1
    iget-object v1, p0, Lcom/com2us/hub/activity/au;->a:Lcom/com2us/hub/activity/ActivityFriends;

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_other_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v1}, Lcom/com2us/hub/activity/FriendListViewAdapter;->isInit()Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/com2us/hub/activity/au;->a:Lcom/com2us/hub/activity/ActivityFriends;

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_other_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfOther()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/FriendListViewAdapter;->set(Ljava/util/ArrayList;)V

    :cond_2
    iget-object v1, p0, Lcom/com2us/hub/activity/au;->a:Lcom/com2us/hub/activity/ActivityFriends;

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_request_to_me_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v1}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->isInit()Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v1, p0, Lcom/com2us/hub/activity/au;->a:Lcom/com2us/hub/activity/ActivityFriends;

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_request_to_me_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfRequestToMe()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->set(Ljava/util/ArrayList;)V

    :cond_3
    iget-object v1, p0, Lcom/com2us/hub/activity/au;->a:Lcom/com2us/hub/activity/ActivityFriends;

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_request_to_you_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v1}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->isInit()Z

    move-result v1

    if-nez v1, :cond_4

    iget-object v1, p0, Lcom/com2us/hub/activity/au;->a:Lcom/com2us/hub/activity/ActivityFriends;

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_request_to_you_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfRequestToYou()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->set(Ljava/util/ArrayList;)V

    :cond_4
    const-string v1, "mj"

    const-string v2, "ActivityFriends refreshListViewForFriendsTab/refreshListViewForRequestsTab"

    invoke-static {v1, v2}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/com2us/hub/activity/au;->a:Lcom/com2us/hub/activity/ActivityFriends;

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_game_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfGame()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/FriendListViewAdapter;->set(Ljava/util/ArrayList;)V

    iget-object v1, p0, Lcom/com2us/hub/activity/au;->a:Lcom/com2us/hub/activity/ActivityFriends;

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_other_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfOther()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/com2us/hub/activity/FriendListViewAdapter;->set(Ljava/util/ArrayList;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/au;->a:Lcom/com2us/hub/activity/ActivityFriends;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriends;->a(Lcom/com2us/hub/activity/ActivityFriends;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/au;->a:Lcom/com2us/hub/activity/ActivityFriends;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriends;->b(Lcom/com2us/hub/activity/ActivityFriends;)V

    return-void

    :cond_5
    const-string v1, "R.id.hub_friend_2"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/au;->a:Lcom/com2us/hub/activity/ActivityFriends;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriends;->a(Lcom/com2us/hub/activity/ActivityFriends;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    goto/16 :goto_0
.end method
