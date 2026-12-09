.class Lcom/com2us/hub/api/async/h;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:I

.field final synthetic a:Lcom/com2us/hub/api/async/AsyncFriendProfile;

.field private final synthetic a:Lcom/com2us/hub/api/resource/CurrentUser;

.field private final synthetic a:Ljava/lang/String;

.field private final synthetic b:I


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/async/AsyncFriendProfile;Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;II)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/async/h;->a:Lcom/com2us/hub/api/async/AsyncFriendProfile;

    iput-object p2, p0, Lcom/com2us/hub/api/async/h;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    iput-object p3, p0, Lcom/com2us/hub/api/async/h;->a:Ljava/lang/String;

    iput p4, p0, Lcom/com2us/hub/api/async/h;->a:I

    iput p5, p0, Lcom/com2us/hub/api/async/h;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v7, 0x0

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryWSFriend;

    invoke-direct {v0}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;-><init>()V

    iget-object v1, p0, Lcom/com2us/hub/api/async/h;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    iget-object v2, p0, Lcom/com2us/hub/api/async/h;->a:Ljava/lang/String;

    iget v3, p0, Lcom/com2us/hub/api/async/h;->a:I

    iget v4, p0, Lcom/com2us/hub/api/async/h;->b:I

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;->friendProfile(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;II)Ljava/util/HashMap;

    move-result-object v6

    const-string v0, "result"

    invoke-virtual {v6, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "result"

    invoke-virtual {v6, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "100"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "games"

    invoke-virtual {v6, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/ArrayList;

    const-string v0, "friends"

    invoke-virtual {v6, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    const-string v0, "games_count"

    invoke-virtual {v6, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const-string v0, "friends_count"

    invoke-virtual {v6, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    new-instance v1, Lcom/com2us/hub/api/resource/User;

    invoke-direct {v1}, Lcom/com2us/hub/api/resource/User;-><init>()V

    const-string v0, "opponentuid"

    invoke-virtual {v6, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    const-string v0, "nickname"

    invoke-virtual {v6, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    const-string v0, "pubavatar"

    invoke-virtual {v6, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/User;->pubavatar:Ljava/lang/String;

    const-string v0, "privavatar"

    invoke-virtual {v6, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/User;->privavatar:Ljava/lang/String;

    const-string v0, "friendtype"

    invoke-virtual {v6, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/User;->friendtype:Ljava/lang/String;

    const-string v0, "status"

    invoke-virtual {v6, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    const-string v0, "comment"

    invoke-virtual {v6, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/User;->comment:Ljava/lang/String;

    const-string v0, "country"

    invoke-virtual {v6, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/User;->countryCode:Ljava/lang/String;

    const-string v0, "gender"

    invoke-virtual {v6, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/User;->gender:Ljava/lang/String;

    const-string v0, "bloodtype"

    invoke-virtual {v6, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/User;->bloodtype:Ljava/lang/String;

    iget-object v0, p0, Lcom/com2us/hub/api/async/h;->a:Lcom/com2us/hub/api/async/AsyncFriendProfile;

    invoke-static {v0}, Lcom/com2us/hub/api/async/AsyncFriendProfile;->a(Lcom/com2us/hub/api/async/AsyncFriendProfile;)Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendProfile;

    move-result-object v0

    invoke-interface/range {v0 .. v5}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendProfile;->onSuccess(Lcom/com2us/hub/api/resource/User;Ljava/util/ArrayList;ILjava/util/ArrayList;I)V

    iget-object v0, p0, Lcom/com2us/hub/api/async/h;->a:Lcom/com2us/hub/api/async/AsyncFriendProfile;

    invoke-static {v0, v7}, Lcom/com2us/hub/api/async/AsyncFriendProfile;->a(Lcom/com2us/hub/api/async/AsyncFriendProfile;Landroid/content/Context;)V

    iget-object v0, p0, Lcom/com2us/hub/api/async/h;->a:Lcom/com2us/hub/api/async/AsyncFriendProfile;

    invoke-static {v0, v7}, Lcom/com2us/hub/api/async/AsyncFriendProfile;->a(Lcom/com2us/hub/api/async/AsyncFriendProfile;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendProfile;)V

    :goto_0
    return-void

    :cond_0
    const-string v0, ""

    const-string v1, ""

    const-string v2, "result"

    invoke-virtual {v6, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "resultmsg"

    invoke-virtual {v6, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    :cond_1
    const-string v0, "result"

    invoke-virtual {v6, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :try_start_0
    const-string v1, "resultmsg"

    invoke-virtual {v6, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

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

    :cond_2
    :goto_1
    iget-object v2, p0, Lcom/com2us/hub/api/async/h;->a:Lcom/com2us/hub/api/async/AsyncFriendProfile;

    invoke-static {v2}, Lcom/com2us/hub/api/async/AsyncFriendProfile;->a(Lcom/com2us/hub/api/async/AsyncFriendProfile;)Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendProfile;

    move-result-object v2

    invoke-interface {v2, v6, v0, v1}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendProfile;->onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/api/async/h;->a:Lcom/com2us/hub/api/async/AsyncFriendProfile;

    invoke-static {v0, v7}, Lcom/com2us/hub/api/async/AsyncFriendProfile;->a(Lcom/com2us/hub/api/async/AsyncFriendProfile;Landroid/content/Context;)V

    iget-object v0, p0, Lcom/com2us/hub/api/async/h;->a:Lcom/com2us/hub/api/async/AsyncFriendProfile;

    invoke-static {v0, v7}, Lcom/com2us/hub/api/async/AsyncFriendProfile;->a(Lcom/com2us/hub/api/async/AsyncFriendProfile;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendProfile;)V

    goto :goto_0

    :catch_0
    move-exception v1

    iget-object v1, p0, Lcom/com2us/hub/api/async/h;->a:Lcom/com2us/hub/api/async/AsyncFriendProfile;

    invoke-static {v1}, Lcom/com2us/hub/api/async/AsyncFriendProfile;->a(Lcom/com2us/hub/api/async/AsyncFriendProfile;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "R.string.HUB_ERRORMSG_NETWORK_OFFLINE"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_3
    const-string v2, "errorcode"

    invoke-virtual {v6, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "errormsg"

    invoke-virtual {v6, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    :cond_4
    const-string v0, "result"

    invoke-virtual {v6, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "errormsg"

    invoke-virtual {v6, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    goto :goto_1
.end method
