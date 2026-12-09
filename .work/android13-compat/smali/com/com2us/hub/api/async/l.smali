.class Lcom/com2us/hub/api/async/l;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/api/async/AsyncFriendRequestList;

.field private final synthetic a:Lcom/com2us/hub/api/resource/CurrentUser;


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/async/AsyncFriendRequestList;Lcom/com2us/hub/api/resource/CurrentUser;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/async/l;->a:Lcom/com2us/hub/api/async/AsyncFriendRequestList;

    iput-object p2, p0, Lcom/com2us/hub/api/async/l;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryWSFriend;

    invoke-direct {v0}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;-><init>()V

    iget-object v1, p0, Lcom/com2us/hub/api/async/l;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;->friendRequestList(Lcom/com2us/hub/api/resource/CurrentUser;)Ljava/util/HashMap;

    move-result-object v2

    const-string v0, "result"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "result"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "100"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "friendrequests"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v2, v1, :cond_0

    iget-object v1, p0, Lcom/com2us/hub/api/async/l;->a:Lcom/com2us/hub/api/async/AsyncFriendRequestList;

    iget-object v1, v1, Lcom/com2us/hub/api/async/AsyncFriendRequestList;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestList;

    invoke-interface {v1, v0}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestList;->onSuccess(Ljava/util/ArrayList;)V

    :goto_1
    return-void

    :cond_0
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/com2us/hub/api/resource/User;

    iget-object v1, v1, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    const-string v3, "requested"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/com2us/hub/api/resource/User;

    iget-object v3, p0, Lcom/com2us/hub/api/async/l;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    invoke-virtual {v3}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v3

    iget-object v4, v1, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/com2us/hub/api/resource/FriendsManager;->isRequested(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-nez v3, :cond_1

    iget-object v3, p0, Lcom/com2us/hub/api/async/l;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    invoke-virtual {v3}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfRequestToMe()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    :goto_2
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_0

    :cond_2
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/com2us/hub/api/resource/User;

    iget-object v1, v1, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    const-string v3, "request"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/com2us/hub/api/resource/User;

    iget-object v3, p0, Lcom/com2us/hub/api/async/l;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    invoke-virtual {v3}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v3

    iget-object v4, v1, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/com2us/hub/api/resource/FriendsManager;->isRequest(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-nez v3, :cond_1

    iget-object v3, p0, Lcom/com2us/hub/api/async/l;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    invoke-virtual {v3}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfRequestToYou()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_3
    const-string v0, ""

    const-string v1, ""

    const-string v3, "result"

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    const-string v3, "resultmsg"

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    :cond_4
    const-string v0, "result"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :try_start_0
    const-string v1, "resultmsg"

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v3, "|"

    invoke-static {v1, v3}, Lcom/com2us/hub/util/Util;->stringToArrayListByToken(Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_5
    :goto_3
    iget-object v3, p0, Lcom/com2us/hub/api/async/l;->a:Lcom/com2us/hub/api/async/AsyncFriendRequestList;

    iget-object v3, v3, Lcom/com2us/hub/api/async/AsyncFriendRequestList;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestList;

    invoke-interface {v3, v2, v0, v1}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestList;->onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    :catch_0
    move-exception v1

    iget-object v1, p0, Lcom/com2us/hub/api/async/l;->a:Lcom/com2us/hub/api/async/AsyncFriendRequestList;

    iget-object v1, v1, Lcom/com2us/hub/api/async/AsyncFriendRequestList;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v3, "R.string.HUB_ERRORMSG_NETWORK_OFFLINE"

    invoke-static {v3}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    :cond_6
    const-string v3, "errorcode"

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, "errormsg"

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    :cond_7
    const-string v0, "result"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "errormsg"

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    goto :goto_3
.end method
