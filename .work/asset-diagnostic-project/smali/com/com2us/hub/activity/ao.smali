.class Lcom/com2us/hub/activity/ao;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/an;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/an;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ao;->a:Lcom/com2us/hub/activity/an;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    const/4 v4, 0x1

    const/4 v3, 0x0

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ao;->a:Lcom/com2us/hub/activity/an;

    invoke-static {v1}, Lcom/com2us/hub/activity/an;->a(Lcom/com2us/hub/activity/an;)Lcom/com2us/hub/activity/ActivityFriends;

    move-result-object v1

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_request_to_me_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfRequestToMe()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->set(Ljava/util/ArrayList;)V

    iget-object v1, p0, Lcom/com2us/hub/activity/ao;->a:Lcom/com2us/hub/activity/an;

    invoke-static {v1}, Lcom/com2us/hub/activity/an;->a(Lcom/com2us/hub/activity/an;)Lcom/com2us/hub/activity/ActivityFriends;

    move-result-object v1

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_request_to_you_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfRequestToYou()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->set(Ljava/util/ArrayList;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ao;->a:Lcom/com2us/hub/activity/an;

    invoke-static {v0}, Lcom/com2us/hub/activity/an;->a(Lcom/com2us/hub/activity/an;)Lcom/com2us/hub/activity/ActivityFriends;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriends;->a(Lcom/com2us/hub/activity/ActivityFriends;)Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ao;->a:Lcom/com2us/hub/activity/an;

    invoke-static {v1}, Lcom/com2us/hub/activity/an;->a(Lcom/com2us/hub/activity/an;)Lcom/com2us/hub/activity/ActivityFriends;

    move-result-object v1

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_request_to_me_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v1}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getCount()I

    move-result v1

    invoke-static {}, Lcom/com2us/hub/activity/ActivityFriends;->a()I

    move-result v2

    mul-int/2addr v1, v2

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v0, p0, Lcom/com2us/hub/activity/ao;->a:Lcom/com2us/hub/activity/an;

    invoke-static {v0}, Lcom/com2us/hub/activity/an;->a(Lcom/com2us/hub/activity/an;)Lcom/com2us/hub/activity/ActivityFriends;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriends;->b(Lcom/com2us/hub/activity/ActivityFriends;)Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ao;->a:Lcom/com2us/hub/activity/an;

    invoke-static {v1}, Lcom/com2us/hub/activity/an;->a(Lcom/com2us/hub/activity/an;)Lcom/com2us/hub/activity/ActivityFriends;

    move-result-object v1

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_request_to_you_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v1}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getCount()I

    move-result v1

    invoke-static {}, Lcom/com2us/hub/activity/ActivityFriends;->a()I

    move-result v2

    mul-int/2addr v1, v2

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v0, p0, Lcom/com2us/hub/activity/ao;->a:Lcom/com2us/hub/activity/an;

    invoke-static {v0}, Lcom/com2us/hub/activity/an;->a(Lcom/com2us/hub/activity/an;)Lcom/com2us/hub/activity/ActivityFriends;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_request_to_me_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getCount()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/ao;->a:Lcom/com2us/hub/activity/an;

    invoke-static {v0}, Lcom/com2us/hub/activity/an;->a(Lcom/com2us/hub/activity/an;)Lcom/com2us/hub/activity/ActivityFriends;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriends;->d(Lcom/com2us/hub/activity/ActivityFriends;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    :goto_0
    iget-object v0, p0, Lcom/com2us/hub/activity/ao;->a:Lcom/com2us/hub/activity/an;

    invoke-static {v0}, Lcom/com2us/hub/activity/an;->a(Lcom/com2us/hub/activity/an;)Lcom/com2us/hub/activity/ActivityFriends;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_request_to_you_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getCount()I

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/ao;->a:Lcom/com2us/hub/activity/an;

    invoke-static {v0}, Lcom/com2us/hub/activity/an;->a(Lcom/com2us/hub/activity/an;)Lcom/com2us/hub/activity/ActivityFriends;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriends;->e(Lcom/com2us/hub/activity/ActivityFriends;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    :goto_1
    iget-object v0, p0, Lcom/com2us/hub/activity/ao;->a:Lcom/com2us/hub/activity/an;

    invoke-static {v0}, Lcom/com2us/hub/activity/an;->a(Lcom/com2us/hub/activity/an;)Lcom/com2us/hub/activity/ActivityFriends;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_request_to_you_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->notifyDataSetChanged()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ao;->a:Lcom/com2us/hub/activity/an;

    invoke-static {v0}, Lcom/com2us/hub/activity/an;->a(Lcom/com2us/hub/activity/an;)Lcom/com2us/hub/activity/ActivityFriends;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_request_to_me_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->notifyDataSetChanged()V

    invoke-static {}, Lcom/com2us/hub/internal/UIAssistance;->dismissProgressDialog()V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/ao;->a:Lcom/com2us/hub/activity/an;

    invoke-static {v0}, Lcom/com2us/hub/activity/an;->a(Lcom/com2us/hub/activity/an;)Lcom/com2us/hub/activity/ActivityFriends;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriends;->d(Lcom/com2us/hub/activity/ActivityFriends;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    invoke-virtual {v0, v4}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/com2us/hub/activity/ao;->a:Lcom/com2us/hub/activity/an;

    invoke-static {v0}, Lcom/com2us/hub/activity/an;->a(Lcom/com2us/hub/activity/an;)Lcom/com2us/hub/activity/ActivityFriends;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriends;->e(Lcom/com2us/hub/activity/ActivityFriends;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    invoke-virtual {v0, v4}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    goto :goto_1
.end method
