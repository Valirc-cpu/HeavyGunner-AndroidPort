.class Lcom/com2us/hub/api/resource/a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:Lcom/com2us/hub/api/resource/TempUser$AsyncDelegateJoinTempUser;

.field final synthetic a:Lcom/com2us/hub/api/resource/TempUser;

.field private final synthetic a:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/resource/TempUser;Ljava/lang/String;Lcom/com2us/hub/api/resource/TempUser$AsyncDelegateJoinTempUser;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/a;->a:Lcom/com2us/hub/api/resource/TempUser;

    iput-object p2, p0, Lcom/com2us/hub/api/resource/a;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/com2us/hub/api/resource/a;->a:Lcom/com2us/hub/api/resource/TempUser$AsyncDelegateJoinTempUser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    const/4 v8, 0x0

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryWSAuth;

    invoke-direct {v0}, Lcom/com2us/hub/rosemary/RosemaryWSAuth;-><init>()V

    iget-object v1, p0, Lcom/com2us/hub/api/resource/a;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/rosemary/RosemaryWSAuth;->setTempJoin(Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object v2

    const-string v0, "result"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "result"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "100"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v1, Lcom/com2us/hub/api/resource/CurrentUser;

    invoke-direct {v1}, Lcom/com2us/hub/api/resource/CurrentUser;-><init>()V

    const-string v0, "uid"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->uid:Ljava/lang/String;

    const-string v0, "nickname"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->nickname:Ljava/lang/String;

    iget-object v0, p0, Lcom/com2us/hub/api/resource/a;->a:Lcom/com2us/hub/api/resource/TempUser;

    new-instance v3, Lcom/com2us/hub/api/resource/TempUser$a;

    iget-object v4, p0, Lcom/com2us/hub/api/resource/a;->a:Lcom/com2us/hub/api/resource/TempUser;

    iget-object v5, v1, Lcom/com2us/hub/api/resource/CurrentUser;->uid:Ljava/lang/String;

    iget-object v6, v1, Lcom/com2us/hub/api/resource/CurrentUser;->nickname:Ljava/lang/String;

    iget-object v7, p0, Lcom/com2us/hub/api/resource/a;->a:Ljava/lang/String;

    invoke-direct {v3, v4, v5, v6, v7}, Lcom/com2us/hub/api/resource/TempUser$a;-><init>(Lcom/com2us/hub/api/resource/TempUser;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0, v3}, Lcom/com2us/hub/api/resource/TempUser;->a(Lcom/com2us/hub/api/resource/TempUser;Lcom/com2us/hub/api/resource/TempUser$a;)V

    iget-object v0, p0, Lcom/com2us/hub/api/resource/a;->a:Lcom/com2us/hub/api/resource/TempUser;

    iget-object v3, p0, Lcom/com2us/hub/api/resource/a;->a:Lcom/com2us/hub/api/resource/TempUser;

    invoke-static {v3}, Lcom/com2us/hub/api/resource/TempUser;->a(Lcom/com2us/hub/api/resource/TempUser;)Lcom/com2us/hub/api/resource/TempUser$a;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/com2us/hub/api/resource/TempUser;->a(Lcom/com2us/hub/api/resource/TempUser;Lcom/com2us/hub/api/resource/TempUser$a;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/api/resource/a;->a:Lcom/com2us/hub/api/resource/TempUser;

    iget-object v2, p0, Lcom/com2us/hub/api/resource/a;->a:Lcom/com2us/hub/api/resource/TempUser;

    invoke-virtual {v2}, Lcom/com2us/hub/api/resource/TempUser;->load()Lcom/com2us/hub/api/resource/TempUser$a;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/com2us/hub/api/resource/TempUser;->a(Lcom/com2us/hub/api/resource/TempUser;Lcom/com2us/hub/api/resource/TempUser$a;)V

    iget-object v0, p0, Lcom/com2us/hub/api/resource/a;->a:Lcom/com2us/hub/api/resource/TempUser$AsyncDelegateJoinTempUser;

    iget-object v2, v1, Lcom/com2us/hub/api/resource/CurrentUser;->uid:Ljava/lang/String;

    iget-object v1, v1, Lcom/com2us/hub/api/resource/CurrentUser;->nickname:Ljava/lang/String;

    iget-object v3, p0, Lcom/com2us/hub/api/resource/a;->a:Ljava/lang/String;

    invoke-interface {v0, v2, v1, v3}, Lcom/com2us/hub/api/resource/TempUser$AsyncDelegateJoinTempUser;->onSuccess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/api/resource/a;->a:Lcom/com2us/hub/api/resource/TempUser$AsyncDelegateJoinTempUser;

    invoke-interface {v0, v2, v8, v8}, Lcom/com2us/hub/api/resource/TempUser$AsyncDelegateJoinTempUser;->onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const-string v0, ""

    const-string v1, ""

    const-string v3, "result"

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    const-string v3, "resultmsg"

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    :cond_2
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

    :cond_3
    :goto_1
    iget-object v3, p0, Lcom/com2us/hub/api/resource/a;->a:Lcom/com2us/hub/api/resource/TempUser$AsyncDelegateJoinTempUser;

    invoke-interface {v3, v2, v0, v1}, Lcom/com2us/hub/api/resource/TempUser$AsyncDelegateJoinTempUser;->onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :catch_0
    move-exception v1

    const-string v1, ""

    goto :goto_1

    :cond_4
    const-string v3, "errorcode"

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    const-string v3, "errormsg"

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    :cond_5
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
