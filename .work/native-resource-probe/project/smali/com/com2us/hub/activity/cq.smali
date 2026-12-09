.class Lcom/com2us/hub/activity/cq;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/cq;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/cq;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/cq;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    return-object v0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    iget-object v0, p0, Lcom/com2us/hub/activity/cq;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    new-instance v0, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;

    iget-object v1, p0, Lcom/com2us/hub/activity/cq;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    new-instance v2, Lcom/com2us/hub/activity/cr;

    invoke-direct {v2, p0}, Lcom/com2us/hub/activity/cr;-><init>(Lcom/com2us/hub/activity/cq;)V

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;-><init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestAction;)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/hub/activity/cq;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    invoke-static {v3}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/resource/User;

    move-result-object v3

    iget-object v3, v3, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/com2us/hub/api/resource/FriendsManager;->isFriend(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/com2us/hub/activity/cq;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    invoke-static {v2}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/resource/User;

    move-result-object v2

    iget-object v2, v2, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    sget-object v3, Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;->HubFriendRequestActionType_Remove:Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;

    invoke-virtual {v0, v1, v2, v3}, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;->request(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;)V

    :goto_0
    return-void

    :cond_0
    iget-object v2, p0, Lcom/com2us/hub/activity/cq;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    invoke-static {v2}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/resource/User;

    move-result-object v2

    iget-object v2, v2, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    sget-object v3, Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;->HubFriendRequestActionType_Cancel:Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;

    invoke-virtual {v0, v1, v2, v3}, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;->request(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;)V

    goto :goto_0
.end method
