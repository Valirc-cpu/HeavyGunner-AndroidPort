.class Lcom/com2us/hub/activity/aA;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestList;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityFriendsEx;

.field private final synthetic a:Lcom/com2us/hub/api/resource/CurrentUser;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityFriendsEx;Lcom/com2us/hub/api/resource/CurrentUser;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/aA;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    iput-object p2, p0, Lcom/com2us/hub/activity/aA;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/aA;)Lcom/com2us/hub/activity/ActivityFriendsEx;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/aA;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    return-object v0
.end method


# virtual methods
.method public onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onSuccess(Ljava/util/ArrayList;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/com2us/hub/api/resource/User;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/com2us/hub/activity/aA;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_request_to_me_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    iget-object v1, p0, Lcom/com2us/hub/activity/aA;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfRequestToMe()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->set(Ljava/util/ArrayList;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/aA;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_request_to_you_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    iget-object v1, p0, Lcom/com2us/hub/activity/aA;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfRequestToYou()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->set(Ljava/util/ArrayList;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/aA;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    new-instance v1, Lcom/com2us/hub/activity/aB;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/aB;-><init>(Lcom/com2us/hub/activity/aA;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsEx;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
