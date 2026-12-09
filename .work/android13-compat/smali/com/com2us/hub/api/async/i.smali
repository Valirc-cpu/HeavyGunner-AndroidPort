.class Lcom/com2us/hub/api/async/i;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/api/async/AsyncFriendRequest;

.field private final synthetic a:Lcom/com2us/hub/api/resource/CurrentUser;

.field private final synthetic a:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

.field private final synthetic a:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/async/AsyncFriendRequest;Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/async/i;->a:Lcom/com2us/hub/api/async/AsyncFriendRequest;

    iput-object p2, p0, Lcom/com2us/hub/api/async/i;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    iput-object p3, p0, Lcom/com2us/hub/api/async/i;->a:Ljava/lang/String;

    iput-object p4, p0, Lcom/com2us/hub/api/async/i;->a:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    const/4 v1, 0x0

    const/4 v4, 0x1

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryWSFriend;

    invoke-direct {v0}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;-><init>()V

    iget-object v2, p0, Lcom/com2us/hub/api/async/i;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    iget-object v3, p0, Lcom/com2us/hub/api/async/i;->a:Ljava/lang/String;

    iget-object v5, p0, Lcom/com2us/hub/api/async/i;->a:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    invoke-virtual {v0, v2, v3, v5}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;->friendRequest(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;)Ljava/util/HashMap;

    move-result-object v3

    const-string v0, "result"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "result"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v2, "100"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "opponentuid"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    new-instance v2, Lcom/com2us/hub/api/sync/SyncFriendProfile;

    iget-object v3, p0, Lcom/com2us/hub/api/async/i;->a:Lcom/com2us/hub/api/async/AsyncFriendRequest;

    invoke-static {v3}, Lcom/com2us/hub/api/async/AsyncFriendRequest;->a(Lcom/com2us/hub/api/async/AsyncFriendRequest;)Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/com2us/hub/api/sync/SyncFriendProfile;-><init>(Landroid/content/Context;)V

    iget-object v3, p0, Lcom/com2us/hub/api/async/i;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    invoke-virtual {v2, v3, v0}, Lcom/com2us/hub/api/sync/SyncFriendProfile;->request(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;)Lcom/com2us/hub/api/resource/User;

    move-result-object v5

    if-eqz v5, :cond_0

    iget-object v2, p0, Lcom/com2us/hub/api/async/i;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    invoke-virtual {v2}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfRequestToYou()Ljava/util/ArrayList;

    move-result-object v6

    move v2, v1

    move v3, v1

    :goto_0
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v2, v1, :cond_1

    if-nez v3, :cond_0

    iget-object v1, p0, Lcom/com2us/hub/api/async/i;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfRequestToYou()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    iget-object v1, p0, Lcom/com2us/hub/api/async/i;->a:Lcom/com2us/hub/api/async/AsyncFriendRequest;

    invoke-static {v1}, Lcom/com2us/hub/api/async/AsyncFriendRequest;->a(Lcom/com2us/hub/api/async/AsyncFriendRequest;)Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequest;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequest;->onSuccess(Ljava/lang/String;)V

    :goto_1
    return-void

    :cond_1
    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/com2us/hub/api/resource/User;

    iget-object v1, v1, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    move v3, v4

    :cond_2
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_0

    :cond_3
    const-string v0, "result"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string v0, "result"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "300"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string v0, "opponentuid"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "friendtype"

    invoke-virtual {v3, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "result"

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v5, "resultmsg"

    invoke-virtual {v3, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    const-string v5, "resultmsg"

    invoke-virtual {v3, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v5, "|"

    invoke-static {v3, v5}, Lcom/com2us/hub/util/Util;->stringToArrayListByToken(Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    :goto_2
    new-instance v4, Lcom/com2us/hub/api/sync/SyncFriendProfile;

    iget-object v5, p0, Lcom/com2us/hub/api/async/i;->a:Lcom/com2us/hub/api/async/AsyncFriendRequest;

    invoke-static {v5}, Lcom/com2us/hub/api/async/AsyncFriendRequest;->a(Lcom/com2us/hub/api/async/AsyncFriendRequest;)Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/com2us/hub/api/sync/SyncFriendProfile;-><init>(Landroid/content/Context;)V

    iget-object v5, p0, Lcom/com2us/hub/api/async/i;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    invoke-virtual {v4, v5, v0}, Lcom/com2us/hub/api/sync/SyncFriendProfile;->request(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;)Lcom/com2us/hub/api/resource/User;

    move-result-object v4

    if-eqz v4, :cond_4

    iget-object v5, v4, Lcom/com2us/hub/api/resource/User;->friendtype:Ljava/lang/String;

    if-eqz v5, :cond_6

    iget-object v5, v4, Lcom/com2us/hub/api/resource/User;->friendtype:Ljava/lang/String;

    const-string v6, "game_friends"

    if-ne v5, v6, :cond_6

    iget-object v5, p0, Lcom/com2us/hub/api/async/i;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    invoke-virtual {v5}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v5

    invoke-virtual {v5}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfGame()Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4
    :goto_3
    iget-object v4, p0, Lcom/com2us/hub/api/async/i;->a:Lcom/com2us/hub/api/async/AsyncFriendRequest;

    invoke-static {v4}, Lcom/com2us/hub/api/async/AsyncFriendRequest;->a(Lcom/com2us/hub/api/async/AsyncFriendRequest;)Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequest;

    move-result-object v4

    invoke-interface {v4, v0, v1, v2, v3}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequest;->onAlreadyRequestFriendToMe(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_5
    iget-object v3, p0, Lcom/com2us/hub/api/async/i;->a:Lcom/com2us/hub/api/async/AsyncFriendRequest;

    invoke-static {v3}, Lcom/com2us/hub/api/async/AsyncFriendRequest;->a(Lcom/com2us/hub/api/async/AsyncFriendRequest;)Landroid/content/Context;

    move-result-object v3

    const-string v4, "R.string.HUB_FRIENDS_INFO_PROFILE_REQUEST_FRIEND_ALREADY_FROM_YOU_TO_ME"

    invoke-static {v4}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_6
    iget-object v5, v4, Lcom/com2us/hub/api/resource/User;->friendtype:Ljava/lang/String;

    if-eqz v5, :cond_4

    iget-object v5, v4, Lcom/com2us/hub/api/resource/User;->friendtype:Ljava/lang/String;

    const-string v6, "other_friends"

    if-ne v5, v6, :cond_4

    iget-object v5, p0, Lcom/com2us/hub/api/async/i;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    invoke-virtual {v5}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v5

    invoke-virtual {v5}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfOther()Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_7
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

    const-string v0, "opponentuid"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "result"

    invoke-virtual {v3, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "resultmsg"

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    const-string v2, "resultmsg"

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v3, "|"

    invoke-static {v2, v3}, Lcom/com2us/hub/util/Util;->stringToArrayListByToken(Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    :goto_4
    iget-object v3, p0, Lcom/com2us/hub/api/async/i;->a:Lcom/com2us/hub/api/async/AsyncFriendRequest;

    invoke-static {v3}, Lcom/com2us/hub/api/async/AsyncFriendRequest;->a(Lcom/com2us/hub/api/async/AsyncFriendRequest;)Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequest;

    move-result-object v3

    invoke-interface {v3, v0, v1, v2}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequest;->onAlreadyRequestFriendToYou(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_8
    iget-object v2, p0, Lcom/com2us/hub/api/async/i;->a:Lcom/com2us/hub/api/async/AsyncFriendRequest;

    invoke-static {v2}, Lcom/com2us/hub/api/async/AsyncFriendRequest;->a(Lcom/com2us/hub/api/async/AsyncFriendRequest;)Landroid/content/Context;

    move-result-object v2

    const-string v3, "R.string.HUB_FRIENDS_INFO_PROFILE_REQUEST_FRIEND_ALREADY_FROM_ME_TO_YOU"

    invoke-static {v3}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_4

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

    :cond_b
    :goto_5
    iget-object v2, p0, Lcom/com2us/hub/api/async/i;->a:Lcom/com2us/hub/api/async/AsyncFriendRequest;

    invoke-static {v2}, Lcom/com2us/hub/api/async/AsyncFriendRequest;->a(Lcom/com2us/hub/api/async/AsyncFriendRequest;)Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequest;

    move-result-object v2

    invoke-interface {v2, v3, v0, v1}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequest;->onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    :catch_0
    move-exception v1

    iget-object v1, p0, Lcom/com2us/hub/api/async/i;->a:Lcom/com2us/hub/api/async/AsyncFriendRequest;

    invoke-static {v1}, Lcom/com2us/hub/api/async/AsyncFriendRequest;->a(Lcom/com2us/hub/api/async/AsyncFriendRequest;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "R.string.HUB_ERRORMSG_NETWORK_OFFLINE"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_5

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

    goto :goto_5
.end method
