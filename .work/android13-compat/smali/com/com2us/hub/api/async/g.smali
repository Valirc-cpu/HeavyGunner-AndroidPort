.class Lcom/com2us/hub/api/async/g;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:I

.field final synthetic a:Lcom/com2us/hub/api/async/AsyncFriendList;

.field private final synthetic a:Lcom/com2us/hub/rosemary/RosemaryType$FriendType;

.field private final synthetic a:Ljava/lang/String;

.field private final synthetic b:I


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/async/AsyncFriendList;Ljava/lang/String;IILcom/com2us/hub/rosemary/RosemaryType$FriendType;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/async/g;->a:Lcom/com2us/hub/api/async/AsyncFriendList;

    iput-object p2, p0, Lcom/com2us/hub/api/async/g;->a:Ljava/lang/String;

    iput p3, p0, Lcom/com2us/hub/api/async/g;->a:I

    iput p4, p0, Lcom/com2us/hub/api/async/g;->b:I

    iput-object p5, p0, Lcom/com2us/hub/api/async/g;->a:Lcom/com2us/hub/rosemary/RosemaryType$FriendType;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryWSFriend;

    invoke-direct {v0}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;-><init>()V

    iget-object v2, p0, Lcom/com2us/hub/api/async/g;->a:Ljava/lang/String;

    iget v3, p0, Lcom/com2us/hub/api/async/g;->a:I

    iget v4, p0, Lcom/com2us/hub/api/async/g;->b:I

    iget-object v5, p0, Lcom/com2us/hub/api/async/g;->a:Lcom/com2us/hub/rosemary/RosemaryType$FriendType;

    invoke-virtual {v5}, Lcom/com2us/hub/rosemary/RosemaryType$FriendType;->getCode()Ljava/lang/String;

    move-result-object v5

    invoke-virtual/range {v0 .. v5}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;->friendList(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;IILjava/lang/String;)Ljava/util/HashMap;

    move-result-object v2

    const-string v0, "result"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "result"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v3, "100"

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "friends"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Ljava/util/ArrayList;

    const-string v0, "game_friends_count"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const-string v0, "other_friends_count"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const/4 v0, 0x0

    move v2, v0

    :goto_0
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v2, v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/api/async/g;->a:Lcom/com2us/hub/api/async/AsyncFriendList;

    invoke-static {v0}, Lcom/com2us/hub/api/async/AsyncFriendList;->a(Lcom/com2us/hub/api/async/AsyncFriendList;)Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendList;

    move-result-object v0

    iget v2, p0, Lcom/com2us/hub/api/async/g;->a:I

    iget v3, p0, Lcom/com2us/hub/api/async/g;->b:I

    iget-object v6, p0, Lcom/com2us/hub/api/async/g;->a:Lcom/com2us/hub/rosemary/RosemaryType$FriendType;

    move-object v1, v7

    invoke-interface/range {v0 .. v6}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendList;->onSuccess(Ljava/util/ArrayList;IIIILcom/com2us/hub/rosemary/RosemaryType$FriendType;)V

    :goto_1
    return-void

    :cond_0
    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->friendtype:Ljava/lang/String;

    sget-object v3, Lcom/com2us/hub/rosemary/RosemaryType$FriendType;->GameFriends:Lcom/com2us/hub/rosemary/RosemaryType$FriendType;

    invoke-virtual {v3}, Lcom/com2us/hub/rosemary/RosemaryType$FriendType;->getCode()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v3

    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    invoke-virtual {v3, v0}, Lcom/com2us/hub/api/resource/FriendsManager;->isFriend(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfGame()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    :goto_2
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_0

    :cond_2
    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->friendtype:Ljava/lang/String;

    sget-object v3, Lcom/com2us/hub/rosemary/RosemaryType$FriendType;->OtherFriends:Lcom/com2us/hub/rosemary/RosemaryType$FriendType;

    invoke-virtual {v3}, Lcom/com2us/hub/rosemary/RosemaryType$FriendType;->getCode()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v3

    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    invoke-virtual {v3, v0}, Lcom/com2us/hub/api/resource/FriendsManager;->isFriend(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfOther()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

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
    iget-object v3, p0, Lcom/com2us/hub/api/async/g;->a:Lcom/com2us/hub/api/async/AsyncFriendList;

    invoke-static {v3}, Lcom/com2us/hub/api/async/AsyncFriendList;->a(Lcom/com2us/hub/api/async/AsyncFriendList;)Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendList;

    move-result-object v3

    invoke-interface {v3, v2, v0, v1}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendList;->onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    :catch_0
    move-exception v1

    iget-object v1, p0, Lcom/com2us/hub/api/async/g;->a:Lcom/com2us/hub/api/async/AsyncFriendList;

    invoke-static {v1}, Lcom/com2us/hub/api/async/AsyncFriendList;->a(Lcom/com2us/hub/api/async/AsyncFriendList;)Landroid/content/Context;

    move-result-object v1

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
