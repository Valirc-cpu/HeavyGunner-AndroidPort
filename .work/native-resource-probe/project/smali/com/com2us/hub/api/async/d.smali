.class Lcom/com2us/hub/api/async/d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:Lcom/com2us/hub/api/CSHubType$HubDMReadReadTargetType;

.field private final synthetic a:Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;

.field final synthetic a:Lcom/com2us/hub/api/async/AsyncDMRead;

.field private final synthetic a:Lcom/com2us/hub/api/resource/CurrentUser;

.field private final synthetic a:Ljava/lang/String;

.field private final synthetic a:Z


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/async/AsyncDMRead;Lcom/com2us/hub/api/resource/CurrentUser;ZLcom/com2us/hub/api/CSHubType$HubDMReadReadTargetType;Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/async/d;->a:Lcom/com2us/hub/api/async/AsyncDMRead;

    iput-object p2, p0, Lcom/com2us/hub/api/async/d;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    iput-boolean p3, p0, Lcom/com2us/hub/api/async/d;->a:Z

    iput-object p4, p0, Lcom/com2us/hub/api/async/d;->a:Lcom/com2us/hub/api/CSHubType$HubDMReadReadTargetType;

    iput-object p5, p0, Lcom/com2us/hub/api/async/d;->a:Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;

    iput-object p6, p0, Lcom/com2us/hub/api/async/d;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    const/4 v6, 0x0

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryWSDirectMSG;

    invoke-direct {v0}, Lcom/com2us/hub/rosemary/RosemaryWSDirectMSG;-><init>()V

    iget-object v1, p0, Lcom/com2us/hub/api/async/d;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    iget-boolean v2, p0, Lcom/com2us/hub/api/async/d;->a:Z

    iget-object v3, p0, Lcom/com2us/hub/api/async/d;->a:Lcom/com2us/hub/api/CSHubType$HubDMReadReadTargetType;

    iget-object v4, p0, Lcom/com2us/hub/api/async/d;->a:Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;

    iget-object v5, p0, Lcom/com2us/hub/api/async/d;->a:Ljava/lang/String;

    invoke-virtual/range {v0 .. v5}, Lcom/com2us/hub/rosemary/RosemaryWSDirectMSG;->dmRead(Lcom/com2us/hub/api/resource/CurrentUser;ZLcom/com2us/hub/api/CSHubType$HubDMReadReadTargetType;Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object v3

    const-string v0, "result"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "result"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "100"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "userlist"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string v0, "userlist"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    move-object v1, v0

    :goto_0
    const-string v0, "viainfo"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, "viainfo"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    move-object v2, v0

    :goto_1
    const-string v0, "messages"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "messages"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    :goto_2
    iget-object v4, p0, Lcom/com2us/hub/api/async/d;->a:Lcom/com2us/hub/api/async/AsyncDMRead;

    iget-object v4, v4, Lcom/com2us/hub/api/async/AsyncDMRead;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateDMRead;

    invoke-interface {v4, v3, v1, v2, v0}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateDMRead;->onSuccess(Ljava/lang/Object;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    :goto_3
    return-void

    :cond_0
    const-string v1, ""

    const-string v0, ""

    const-string v2, "result"

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "resultmsg"

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    :cond_1
    const-string v0, "result"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    :try_start_0
    const-string v0, "resultmsg"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "|"

    invoke-static {v0, v2}, Lcom/com2us/hub/util/Util;->stringToArrayListByToken(Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    :goto_4
    iget-object v2, p0, Lcom/com2us/hub/api/async/d;->a:Lcom/com2us/hub/api/async/AsyncDMRead;

    iget-object v2, v2, Lcom/com2us/hub/api/async/AsyncDMRead;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateDMRead;

    invoke-interface {v2, v3, v1, v0}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateDMRead;->onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/api/async/d;->a:Lcom/com2us/hub/api/async/AsyncDMRead;

    invoke-static {v0, v6}, Lcom/com2us/hub/api/async/AsyncDMRead;->a(Lcom/com2us/hub/api/async/AsyncDMRead;Landroid/content/Context;)V

    iget-object v0, p0, Lcom/com2us/hub/api/async/d;->a:Lcom/com2us/hub/api/async/AsyncDMRead;

    iput-object v6, v0, Lcom/com2us/hub/api/async/AsyncDMRead;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateDMRead;

    goto :goto_3

    :catch_0
    move-exception v0

    iget-object v0, p0, Lcom/com2us/hub/api/async/d;->a:Lcom/com2us/hub/api/async/AsyncDMRead;

    invoke-static {v0}, Lcom/com2us/hub/api/async/AsyncDMRead;->a(Lcom/com2us/hub/api/async/AsyncDMRead;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v2, "R.string.HUB_ERRORMSG_NETWORK_OFFLINE"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_3
    const-string v2, "errorcode"

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "errormsg"

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    :cond_4
    const-string v0, "result"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v0, "errormsg"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_5
    move-object v0, v6

    goto/16 :goto_2

    :cond_6
    move-object v2, v6

    goto/16 :goto_1

    :cond_7
    move-object v1, v6

    goto/16 :goto_0
.end method
