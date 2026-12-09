.class Lcom/com2us/hub/activity/hF;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequest;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAlreadyRequestFriendToMe(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    new-instance v0, Lcom/com2us/hub/jni/HubParamFactory;

    invoke-direct {v0}, Lcom/com2us/hub/jni/HubParamFactory;-><init>()V

    sget-object v1, Lcom/com2us/hub/jni/HubParamFactory$ParamType;->HubParamFriends:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParamType(Lcom/com2us/hub/jni/HubParamFactory$ParamType;)V

    const-string v1, "0"

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    const-string v1, "1"

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    const-string v1, "0"

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    const-string v1, "0"

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    const-string v1, "5"

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubCommandType;->HubCommandType_FriendRequest:Lcom/com2us/hub/api/CSHubType$HubCommandType;

    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, Lcom/com2us/hub/activity/HubConstant;->HubCallback(Lcom/com2us/hub/api/CSHubType$HubCommandType;ILcom/com2us/hub/jni/HubParamFactory;)V

    return-void
.end method

.method public onAlreadyRequestFriendToYou(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    new-instance v0, Lcom/com2us/hub/jni/HubParamFactory;

    invoke-direct {v0}, Lcom/com2us/hub/jni/HubParamFactory;-><init>()V

    sget-object v1, Lcom/com2us/hub/jni/HubParamFactory$ParamType;->HubParamFriends:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParamType(Lcom/com2us/hub/jni/HubParamFactory$ParamType;)V

    const-string v1, "0"

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    const-string v1, "1"

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    const-string v1, "0"

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    const-string v1, "0"

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    const-string v1, "4"

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubCommandType;->HubCommandType_FriendRequest:Lcom/com2us/hub/api/CSHubType$HubCommandType;

    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, Lcom/com2us/hub/activity/HubConstant;->HubCallback(Lcom/com2us/hub/api/CSHubType$HubCommandType;ILcom/com2us/hub/jni/HubParamFactory;)V

    return-void
.end method

.method public onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    new-instance v0, Lcom/com2us/hub/jni/HubParamFactory;

    invoke-direct {v0}, Lcom/com2us/hub/jni/HubParamFactory;-><init>()V

    sget-object v1, Lcom/com2us/hub/jni/HubParamFactory$ParamType;->HubParamFriends:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParamType(Lcom/com2us/hub/jni/HubParamFactory$ParamType;)V

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubCommandType;->HubCommandType_FriendRequest:Lcom/com2us/hub/api/CSHubType$HubCommandType;

    const/4 v2, -0x1

    invoke-static {v1, v2, v0}, Lcom/com2us/hub/activity/HubConstant;->HubCallback(Lcom/com2us/hub/api/CSHubType$HubCommandType;ILcom/com2us/hub/jni/HubParamFactory;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/String;)V
    .locals 3

    new-instance v0, Lcom/com2us/hub/jni/HubParamFactory;

    invoke-direct {v0}, Lcom/com2us/hub/jni/HubParamFactory;-><init>()V

    sget-object v1, Lcom/com2us/hub/jni/HubParamFactory$ParamType;->HubParamFriends:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParamType(Lcom/com2us/hub/jni/HubParamFactory$ParamType;)V

    const-string v1, "0"

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    const-string v1, "1"

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    const-string v1, "0"

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    const-string v1, "0"

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    const-string v1, "3"

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubCommandType;->HubCommandType_FriendRequest:Lcom/com2us/hub/api/CSHubType$HubCommandType;

    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, Lcom/com2us/hub/activity/HubConstant;->HubCallback(Lcom/com2us/hub/api/CSHubType$HubCommandType;ILcom/com2us/hub/jni/HubParamFactory;)V

    return-void
.end method
