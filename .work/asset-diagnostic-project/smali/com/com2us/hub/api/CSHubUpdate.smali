.class public Lcom/com2us/hub/api/CSHubUpdate;
.super Ljava/lang/Object;


# static fields
.field private static a:Lcom/com2us/hub/api/CSHubUpdate;


# instance fields
.field private a:Ljava/util/Date;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    sput-object v0, Lcom/com2us/hub/api/CSHubUpdate;->a:Lcom/com2us/hub/api/CSHubUpdate;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    iput-object v0, p0, Lcom/com2us/hub/api/CSHubUpdate;->a:Ljava/util/Date;

    return-void
.end method

.method public static getInstance()Lcom/com2us/hub/api/CSHubUpdate;
    .locals 1

    sget-object v0, Lcom/com2us/hub/api/CSHubUpdate;->a:Lcom/com2us/hub/api/CSHubUpdate;

    if-nez v0, :cond_0

    new-instance v0, Lcom/com2us/hub/api/CSHubUpdate;

    invoke-direct {v0}, Lcom/com2us/hub/api/CSHubUpdate;-><init>()V

    sput-object v0, Lcom/com2us/hub/api/CSHubUpdate;->a:Lcom/com2us/hub/api/CSHubUpdate;

    :cond_0
    sget-object v0, Lcom/com2us/hub/api/CSHubUpdate;->a:Lcom/com2us/hub/api/CSHubUpdate;

    return-object v0
.end method


# virtual methods
.method public changeStatus(Lcom/com2us/hub/api/resource/CurrentUser;ZLcom/com2us/hub/api/asyncdelegate/AsyncDelegateBasic;)V
    .locals 4

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryWSUpdate;

    invoke-direct {v0}, Lcom/com2us/hub/rosemary/RosemaryWSUpdate;-><init>()V

    invoke-virtual {v0, p1, p2}, Lcom/com2us/hub/rosemary/RosemaryWSUpdate;->statusChange(Lcom/com2us/hub/api/resource/CurrentUser;Z)Ljava/util/HashMap;

    move-result-object v2

    if-nez p2, :cond_0

    invoke-interface {p3, v2}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateBasic;->onSuccess(Ljava/lang/Object;)V

    :goto_0
    return-void

    :cond_0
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

    invoke-interface {p3, v2}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateBasic;->onSuccess(Ljava/lang/Object;)V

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
    invoke-interface {p3, v2, v0, v1}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateBasic;->onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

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

.method public update(Lcom/com2us/hub/api/resource/CurrentUser;)V
    .locals 2

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryWSUpdate;

    invoke-direct {v0}, Lcom/com2us/hub/rosemary/RosemaryWSUpdate;-><init>()V

    iget-object v1, p0, Lcom/com2us/hub/api/CSHubUpdate;->a:Ljava/util/Date;

    invoke-virtual {v0, p1, v1}, Lcom/com2us/hub/rosemary/RosemaryWSUpdate;->update(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/util/Date;)Ljava/util/HashMap;

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    iput-object v0, p0, Lcom/com2us/hub/api/CSHubUpdate;->a:Ljava/util/Date;

    return-void
.end method
