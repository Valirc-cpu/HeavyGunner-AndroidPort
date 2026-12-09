.class Lcom/com2us/hub/activity/hO;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateAccountSearchUid;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubCommandType;->HubCommandType_UserBasicProfiles:Lcom/com2us/hub/api/CSHubType$HubCommandType;

    const/4 v1, -0x1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/com2us/hub/activity/HubConstant;->HubCallback(Lcom/com2us/hub/api/CSHubType$HubCommandType;ILcom/com2us/hub/jni/HubParamFactory;)V

    return-void
.end method

.method public onSuccess(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/util/ArrayList;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/com2us/hub/api/resource/CurrentUser;",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/com2us/hub/api/resource/User;",
            ">;)V"
        }
    .end annotation

    const/4 v2, 0x0

    move v1, v2

    :goto_0
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v1, v0, :cond_0

    new-instance v3, Lcom/com2us/hub/jni/HubParamFactory;

    invoke-direct {v3}, Lcom/com2us/hub/jni/HubParamFactory;-><init>()V

    sget-object v0, Lcom/com2us/hub/jni/HubParamFactory$ParamType;->HubParamUserBasicProfiles:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    invoke-virtual {v3, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParamType(Lcom/com2us/hub/jni/HubParamFactory$ParamType;)V

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    move v1, v2

    :goto_1
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v1, v0, :cond_1

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubCommandType;->HubCommandType_UserBasicProfiles:Lcom/com2us/hub/api/CSHubType$HubCommandType;

    invoke-static {v0, v2, v3}, Lcom/com2us/hub/activity/HubConstant;->HubCallback(Lcom/com2us/hub/api/CSHubType$HubCommandType;ILcom/com2us/hub/jni/HubParamFactory;)V

    return-void

    :cond_0
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    invoke-static {v0}, Lcom/com2us/hub/activity/HubConstant;->HubAddToUserPool(Lcom/com2us/hub/api/resource/User;)Ljava/lang/String;

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    invoke-virtual {v3, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1
.end method
