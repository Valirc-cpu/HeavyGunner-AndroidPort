.class Lcom/com2us/hub/api/async/m;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/api/async/AsyncFriendSearch;

.field private final synthetic a:Lcom/com2us/hub/api/resource/CurrentUser;

.field private final synthetic a:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

.field private final synthetic a:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/async/AsyncFriendSearch;Lcom/com2us/hub/api/resource/CurrentUser;Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/async/m;->a:Lcom/com2us/hub/api/async/AsyncFriendSearch;

    iput-object p2, p0, Lcom/com2us/hub/api/async/m;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    iput-object p3, p0, Lcom/com2us/hub/api/async/m;->a:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    iput-object p4, p0, Lcom/com2us/hub/api/async/m;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryWSFriend;

    invoke-direct {v0}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;-><init>()V

    iget-object v1, p0, Lcom/com2us/hub/api/async/m;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    iget-object v2, p0, Lcom/com2us/hub/api/async/m;->a:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    iget-object v3, p0, Lcom/com2us/hub/api/async/m;->a:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;->friendSearch(Lcom/com2us/hub/api/resource/CurrentUser;Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object v2

    const-string v0, "result"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "result"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "100"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "registeredusers"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/com2us/hub/api/async/m;->a:Lcom/com2us/hub/api/async/AsyncFriendSearch;

    iget-object v1, v1, Lcom/com2us/hub/api/async/AsyncFriendSearch;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendSearch;

    invoke-interface {v1, v0}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendSearch;->onSuccess(Ljava/util/ArrayList;)V

    :goto_0
    return-void

    :cond_0
    const-string v0, ""

    const-string v1, ""

    const-string v3, "result"

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "resultmsg"

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    :cond_1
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

    :cond_2
    :goto_1
    iget-object v3, p0, Lcom/com2us/hub/api/async/m;->a:Lcom/com2us/hub/api/async/AsyncFriendSearch;

    iget-object v3, v3, Lcom/com2us/hub/api/async/AsyncFriendSearch;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendSearch;

    invoke-interface {v3, v2, v0, v1}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendSearch;->onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :catch_0
    move-exception v1

    iget-object v1, p0, Lcom/com2us/hub/api/async/m;->a:Lcom/com2us/hub/api/async/AsyncFriendSearch;

    iget-object v1, v1, Lcom/com2us/hub/api/async/AsyncFriendSearch;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v3, "R.string.HUB_ERRORMSG_NETWORK_OFFLINE"

    invoke-static {v3}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_3
    const-string v3, "errorcode"

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    const-string v3, "errormsg"

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    :cond_4
    const-string v0, "result"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "errormsg"

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    goto :goto_1
.end method
