.class Lcom/com2us/hub/api/async/j;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;

.field final synthetic a:Lcom/com2us/hub/api/async/AsyncFriendRequestAction;

.field private final synthetic a:Lcom/com2us/hub/api/resource/CurrentUser;

.field private final synthetic a:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/async/AsyncFriendRequestAction;Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/async/j;->a:Lcom/com2us/hub/api/async/AsyncFriendRequestAction;

    iput-object p2, p0, Lcom/com2us/hub/api/async/j;->a:Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;

    iput-object p3, p0, Lcom/com2us/hub/api/async/j;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    iput-object p4, p0, Lcom/com2us/hub/api/async/j;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    const/4 v6, 0x0

    iget-object v0, p0, Lcom/com2us/hub/api/async/j;->a:Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;->HubFriendRequestActionType_Accept:Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "accept"

    move-object v1, v0

    :goto_0
    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryWSFriend;

    invoke-direct {v0}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;-><init>()V

    iget-object v2, p0, Lcom/com2us/hub/api/async/j;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    iget-object v3, p0, Lcom/com2us/hub/api/async/j;->a:Ljava/lang/String;

    invoke-virtual {v0, v2, v3, v1}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;->friendRequestAction(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object v3

    const-string v0, "result"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, "result"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v2, "100"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, "opponentuid"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v2, "remove"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/com2us/hub/api/async/j;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/com2us/hub/api/resource/FriendsManager;->removeUserOfFriends(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v1, "mj"

    const-string v2, "\uc0ad\uc81c\uc131\uacf5"

    invoke-static {v1, v2}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_1
    iget-object v1, p0, Lcom/com2us/hub/api/async/j;->a:Lcom/com2us/hub/api/async/AsyncFriendRequestAction;

    invoke-static {v1}, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;->a(Lcom/com2us/hub/api/async/AsyncFriendRequestAction;)Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestAction;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/hub/api/async/j;->a:Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;

    invoke-interface {v1, v0, v2}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestAction;->onSuccess(Ljava/lang/String;Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;)V

    :goto_2
    return-void

    :cond_1
    iget-object v0, p0, Lcom/com2us/hub/api/async/j;->a:Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;->HubFriendRequestActionType_Cancel:Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "cancel"

    move-object v1, v0

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/com2us/hub/api/async/j;->a:Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;->HubFriendRequestActionType_Deny:Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "deny"

    move-object v1, v0

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/com2us/hub/api/async/j;->a:Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;->HubFriendRequestActionType_Remove:Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "remove"

    move-object v1, v0

    goto :goto_0

    :cond_4
    iget-object v0, p0, Lcom/com2us/hub/api/async/j;->a:Lcom/com2us/hub/api/async/AsyncFriendRequestAction;

    invoke-static {v0}, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;->a(Lcom/com2us/hub/api/async/AsyncFriendRequestAction;)Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestAction;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "210"

    const-string v3, ""

    invoke-interface {v0, v1, v2, v3}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestAction;->onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_5
    const-string v1, "mj"

    const-string v2, "\uc0ad\uc81c\uc2e4\ud328"

    invoke-static {v1, v2}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_6
    const-string v0, "result"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const-string v0, "result"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "300"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const-string v0, "opponentuid"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "friendtype"

    invoke-virtual {v3, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lcom/com2us/hub/api/async/j;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    invoke-virtual {v2}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/com2us/hub/api/resource/FriendsManager;->isFriend(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-nez v2, :cond_7

    new-instance v2, Lcom/com2us/hub/api/async/AsyncFriendProfile;

    iget-object v3, p0, Lcom/com2us/hub/api/async/j;->a:Lcom/com2us/hub/api/async/AsyncFriendRequestAction;

    invoke-static {v3}, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;->a(Lcom/com2us/hub/api/async/AsyncFriendRequestAction;)Landroid/content/Context;

    move-result-object v3

    new-instance v4, Lcom/com2us/hub/api/async/k;

    iget-object v5, p0, Lcom/com2us/hub/api/async/j;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    invoke-direct {v4, p0, v5}, Lcom/com2us/hub/api/async/k;-><init>(Lcom/com2us/hub/api/async/j;Lcom/com2us/hub/api/resource/CurrentUser;)V

    invoke-direct {v2, v3, v4}, Lcom/com2us/hub/api/async/AsyncFriendProfile;-><init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendProfile;)V

    iget-object v3, p0, Lcom/com2us/hub/api/async/j;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    invoke-virtual {v2, v3, v0, v6, v6}, Lcom/com2us/hub/api/async/AsyncFriendProfile;->request(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;II)V

    :cond_7
    iget-object v2, p0, Lcom/com2us/hub/api/async/j;->a:Lcom/com2us/hub/api/async/AsyncFriendRequestAction;

    invoke-static {v2}, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;->a(Lcom/com2us/hub/api/async/AsyncFriendRequestAction;)Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestAction;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/hub/api/async/j;->a:Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;

    invoke-interface {v2, v0, v3, v1}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestAction;->onAlreadyAcceptBeforeCancel(Ljava/lang/String;Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;Ljava/lang/String;)V

    goto/16 :goto_2

    :cond_8
    const-string v0, "result"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string v0, "result"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "310"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string v0, ""

    const-string v1, ""

    const-string v0, "result"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v2, "resultmsg"

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e

    :try_start_0
    const-string v1, "resultmsg"

    invoke-virtual {v3, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "|"

    invoke-static {v1, v2}, Lcom/com2us/hub/util/Util;->stringToArrayListByToken(Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v2, v1

    :goto_3
    const-string v1, "opponentuid"

    invoke-virtual {v3, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v3, p0, Lcom/com2us/hub/api/async/j;->a:Lcom/com2us/hub/api/async/AsyncFriendRequestAction;

    invoke-static {v3}, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;->a(Lcom/com2us/hub/api/async/AsyncFriendRequestAction;)Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestAction;

    move-result-object v3

    iget-object v4, p0, Lcom/com2us/hub/api/async/j;->a:Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;

    invoke-interface {v3, v1, v4, v0, v2}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestAction;->onAlreadyCancelBeforeAccept(Ljava/lang/String;Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_2

    :catch_0
    move-exception v1

    iget-object v1, p0, Lcom/com2us/hub/api/async/j;->a:Lcom/com2us/hub/api/async/AsyncFriendRequestAction;

    invoke-static {v1}, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;->a(Lcom/com2us/hub/api/async/AsyncFriendRequestAction;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "R.string.HUB_ERRORMSG_NETWORK_OFFLINE"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    move-object v2, v1

    goto :goto_3

    :cond_9
    const-string v0, ""

    const-string v1, ""

    const-string v2, "result"

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a

    const-string v2, "resultmsg"

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    :cond_a
    const-string v0, "result"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :try_start_1
    const-string v1, "resultmsg"

    invoke-virtual {v3, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "|"

    invoke-static {v1, v2}, Lcom/com2us/hub/util/Util;->stringToArrayListByToken(Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :cond_b
    :goto_4
    iget-object v2, p0, Lcom/com2us/hub/api/async/j;->a:Lcom/com2us/hub/api/async/AsyncFriendRequestAction;

    invoke-static {v2}, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;->a(Lcom/com2us/hub/api/async/AsyncFriendRequestAction;)Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestAction;

    move-result-object v2

    invoke-interface {v2, v3, v0, v1}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestAction;->onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_2

    :catch_1
    move-exception v1

    iget-object v1, p0, Lcom/com2us/hub/api/async/j;->a:Lcom/com2us/hub/api/async/AsyncFriendRequestAction;

    invoke-static {v1}, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;->a(Lcom/com2us/hub/api/async/AsyncFriendRequestAction;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "R.string.HUB_ERRORMSG_NETWORK_OFFLINE"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_c
    const-string v2, "errorcode"

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_d

    const-string v2, "errormsg"

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    :cond_d
    const-string v0, "result"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "errormsg"

    invoke-virtual {v3, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    goto :goto_4

    :cond_e
    move-object v2, v1

    goto/16 :goto_3
.end method
