.class Lcom/com2us/hub/api/async/n;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/api/async/AsyncLastLoginInfo;


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/async/AsyncLastLoginInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/async/n;->a:Lcom/com2us/hub/api/async/AsyncLastLoginInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryWSAuth;

    invoke-direct {v0}, Lcom/com2us/hub/rosemary/RosemaryWSAuth;-><init>()V

    invoke-virtual {v0}, Lcom/com2us/hub/rosemary/RosemaryWSAuth;->getUserInfo()Ljava/util/HashMap;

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

    new-instance v1, Lcom/com2us/hub/api/resource/User;

    invoke-direct {v1}, Lcom/com2us/hub/api/resource/User;-><init>()V

    const-string v0, "nickname"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    const-string v0, "email"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/User;->email:Ljava/lang/String;

    iget-object v0, p0, Lcom/com2us/hub/api/async/n;->a:Lcom/com2us/hub/api/async/AsyncLastLoginInfo;

    iget-object v0, v0, Lcom/com2us/hub/api/async/AsyncLastLoginInfo;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateLastLoginInfo;

    invoke-interface {v0, v1}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateLastLoginInfo;->onSuccess(Lcom/com2us/hub/api/resource/User;)V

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
    iget-object v3, p0, Lcom/com2us/hub/api/async/n;->a:Lcom/com2us/hub/api/async/AsyncLastLoginInfo;

    iget-object v3, v3, Lcom/com2us/hub/api/async/AsyncLastLoginInfo;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateLastLoginInfo;

    invoke-interface {v3, v2, v0, v1}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateLastLoginInfo;->onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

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
