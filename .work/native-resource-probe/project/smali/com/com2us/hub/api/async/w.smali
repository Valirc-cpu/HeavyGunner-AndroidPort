.class Lcom/com2us/hub/api/async/w;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/api/async/AsyncVerifyUserIDPasswd;

.field private final synthetic a:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/async/AsyncVerifyUserIDPasswd;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/async/w;->a:Lcom/com2us/hub/api/async/AsyncVerifyUserIDPasswd;

    iput-object p2, p0, Lcom/com2us/hub/api/async/w;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/rosemary/RosemaryWSAccount;

    invoke-direct {v1}, Lcom/com2us/hub/rosemary/RosemaryWSAccount;-><init>()V

    iget-object v2, p0, Lcom/com2us/hub/api/async/w;->a:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Lcom/com2us/hub/rosemary/RosemaryWSAccount;->verifyUserIDPass(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object v2

    const-string v0, "result"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "result"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "100"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/api/async/w;->a:Lcom/com2us/hub/api/async/AsyncVerifyUserIDPasswd;

    invoke-static {v0}, Lcom/com2us/hub/api/async/AsyncVerifyUserIDPasswd;->a(Lcom/com2us/hub/api/async/AsyncVerifyUserIDPasswd;)Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateVerifyUserIDPasswd;

    move-result-object v0

    invoke-interface {v0}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateVerifyUserIDPasswd;->onSuccess()V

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
    iget-object v3, p0, Lcom/com2us/hub/api/async/w;->a:Lcom/com2us/hub/api/async/AsyncVerifyUserIDPasswd;

    invoke-static {v3}, Lcom/com2us/hub/api/async/AsyncVerifyUserIDPasswd;->a(Lcom/com2us/hub/api/async/AsyncVerifyUserIDPasswd;)Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateVerifyUserIDPasswd;

    move-result-object v3

    invoke-interface {v3, v2, v0, v1}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateVerifyUserIDPasswd;->onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :catch_0
    move-exception v1

    const-string v1, ""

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
