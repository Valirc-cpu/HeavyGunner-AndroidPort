.class Lcom/com2us/hub/api/async/f;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/api/async/AsyncDMWrite;

.field private final synthetic a:Lcom/com2us/hub/api/resource/CurrentUser;

.field private final synthetic a:Lcom/com2us/hub/api/resource/dm/DirectMessage;

.field private final synthetic a:Z


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/async/AsyncDMWrite;Lcom/com2us/hub/api/resource/CurrentUser;ZLcom/com2us/hub/api/resource/dm/DirectMessage;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/async/f;->a:Lcom/com2us/hub/api/async/AsyncDMWrite;

    iput-object p2, p0, Lcom/com2us/hub/api/async/f;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    iput-boolean p3, p0, Lcom/com2us/hub/api/async/f;->a:Z

    iput-object p4, p0, Lcom/com2us/hub/api/async/f;->a:Lcom/com2us/hub/api/resource/dm/DirectMessage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    const/4 v4, 0x0

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryWSDirectMSG;

    invoke-direct {v0}, Lcom/com2us/hub/rosemary/RosemaryWSDirectMSG;-><init>()V

    iget-object v1, p0, Lcom/com2us/hub/api/async/f;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    iget-boolean v2, p0, Lcom/com2us/hub/api/async/f;->a:Z

    iget-object v3, p0, Lcom/com2us/hub/api/async/f;->a:Lcom/com2us/hub/api/resource/dm/DirectMessage;

    invoke-virtual {v0, v1, v2, v3}, Lcom/com2us/hub/rosemary/RosemaryWSDirectMSG;->dmWrite(Lcom/com2us/hub/api/resource/CurrentUser;ZLcom/com2us/hub/api/resource/dm/DirectMessage;)Ljava/util/HashMap;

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

    iget-object v0, p0, Lcom/com2us/hub/api/async/f;->a:Lcom/com2us/hub/api/async/AsyncDMWrite;

    iget-object v0, v0, Lcom/com2us/hub/api/async/AsyncDMWrite;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateDMWrite;

    invoke-interface {v0, v2}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateDMWrite;->onSuccess(Ljava/lang/Object;)V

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
    iget-object v3, p0, Lcom/com2us/hub/api/async/f;->a:Lcom/com2us/hub/api/async/AsyncDMWrite;

    iget-object v3, v3, Lcom/com2us/hub/api/async/AsyncDMWrite;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateDMWrite;

    invoke-interface {v3, v2, v0, v1}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateDMWrite;->onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/api/async/f;->a:Lcom/com2us/hub/api/async/AsyncDMWrite;

    invoke-static {v0, v4}, Lcom/com2us/hub/api/async/AsyncDMWrite;->a(Lcom/com2us/hub/api/async/AsyncDMWrite;Landroid/content/Context;)V

    iget-object v0, p0, Lcom/com2us/hub/api/async/f;->a:Lcom/com2us/hub/api/async/AsyncDMWrite;

    iput-object v4, v0, Lcom/com2us/hub/api/async/AsyncDMWrite;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateDMWrite;

    goto :goto_0

    :catch_0
    move-exception v1

    iget-object v1, p0, Lcom/com2us/hub/api/async/f;->a:Lcom/com2us/hub/api/async/AsyncDMWrite;

    invoke-static {v1}, Lcom/com2us/hub/api/async/AsyncDMWrite;->a(Lcom/com2us/hub/api/async/AsyncDMWrite;)Landroid/content/Context;

    move-result-object v1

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
