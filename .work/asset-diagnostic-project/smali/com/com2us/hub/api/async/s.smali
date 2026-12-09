.class Lcom/com2us/hub/api/async/s;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/api/async/AsyncLogout;


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/async/AsyncLogout;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/async/s;->a:Lcom/com2us/hub/api/async/AsyncLogout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    const/4 v4, 0x0

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    new-instance v2, Lcom/com2us/hub/rosemary/RosemaryWSAuth;

    invoke-direct {v2}, Lcom/com2us/hub/rosemary/RosemaryWSAuth;-><init>()V

    if-nez v0, :cond_5

    new-instance v0, Lcom/com2us/hub/api/resource/CurrentUser;

    invoke-direct {v0}, Lcom/com2us/hub/api/resource/CurrentUser;-><init>()V

    move-object v1, v0

    :goto_0
    invoke-virtual {v2, v1}, Lcom/com2us/hub/rosemary/RosemaryWSAuth;->setLogout(Lcom/com2us/hub/api/resource/CurrentUser;)Ljava/util/HashMap;

    move-result-object v2

    const-string v0, "result"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "result"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v3, "100"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->logoutUser()V

    iget-object v0, p0, Lcom/com2us/hub/api/async/s;->a:Lcom/com2us/hub/api/async/AsyncLogout;

    iget-object v0, v0, Lcom/com2us/hub/api/async/AsyncLogout;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateLogout;

    invoke-interface {v0, v1}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateLogout;->onSuccess(Lcom/com2us/hub/api/resource/User;)V

    :goto_1
    iget-object v0, p0, Lcom/com2us/hub/api/async/s;->a:Lcom/com2us/hub/api/async/AsyncLogout;

    iput-object v4, v0, Lcom/com2us/hub/api/async/AsyncLogout;->a:Landroid/content/Context;

    iget-object v0, p0, Lcom/com2us/hub/api/async/s;->a:Lcom/com2us/hub/api/async/AsyncLogout;

    iput-object v4, v0, Lcom/com2us/hub/api/async/AsyncLogout;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateLogout;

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
    :goto_2
    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v3

    invoke-virtual {v3}, Lcom/com2us/hub/internal/CSHubInternal;->logoutUser()V

    iget-object v3, p0, Lcom/com2us/hub/api/async/s;->a:Lcom/com2us/hub/api/async/AsyncLogout;

    iget-object v3, v3, Lcom/com2us/hub/api/async/AsyncLogout;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateLogout;

    invoke-interface {v3, v2, v0, v1}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateLogout;->onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :catch_0
    move-exception v1

    const-string v1, ""

    goto :goto_2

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

    goto :goto_2

    :cond_5
    move-object v1, v0

    goto/16 :goto_0
.end method
