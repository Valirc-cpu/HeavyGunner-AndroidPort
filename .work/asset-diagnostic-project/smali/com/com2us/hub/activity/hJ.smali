.class Lcom/com2us/hub/activity/hJ;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendProfile;


# instance fields
.field private final synthetic a:I


# direct methods
.method constructor <init>(I)V
    .locals 0

    iput p1, p0, Lcom/com2us/hub/activity/hJ;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    new-instance v0, Lcom/com2us/hub/jni/HubParamFactory;

    invoke-direct {v0}, Lcom/com2us/hub/jni/HubParamFactory;-><init>()V

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubCommandType;->HubCommandType_UserProfile:Lcom/com2us/hub/api/CSHubType$HubCommandType;

    const/4 v2, -0x1

    iget v3, p0, Lcom/com2us/hub/activity/hJ;->a:I

    invoke-static {v1, v2, v0, v3}, Lcom/com2us/hub/activity/HubConstant;->HubCallback(Lcom/com2us/hub/api/CSHubType$HubCommandType;ILcom/com2us/hub/jni/HubParamFactory;I)V

    return-void
.end method

.method public onSuccess(Lcom/com2us/hub/api/resource/User;Ljava/util/ArrayList;ILjava/util/ArrayList;I)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/com2us/hub/api/resource/User;",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/com2us/hub/api/resource/User;",
            ">;I",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/com2us/hub/api/resource/GameItem;",
            ">;I)V"
        }
    .end annotation

    invoke-static {p1}, Lcom/com2us/hub/activity/HubConstant;->HubAddToUserPool(Lcom/com2us/hub/api/resource/User;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/jni/HubParamFactory;

    invoke-direct {v1}, Lcom/com2us/hub/jni/HubParamFactory;-><init>()V

    sget-object v2, Lcom/com2us/hub/jni/HubParamFactory$ParamType;->HubParamUser:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    invoke-virtual {v1, v2}, Lcom/com2us/hub/jni/HubParamFactory;->AddParamType(Lcom/com2us/hub/jni/HubParamFactory$ParamType;)V

    invoke-virtual {v1, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    iget-object v0, p1, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubCommandType;->HubCommandType_UserProfile:Lcom/com2us/hub/api/CSHubType$HubCommandType;

    const/4 v2, 0x0

    iget v3, p0, Lcom/com2us/hub/activity/hJ;->a:I

    invoke-static {v0, v2, v1, v3}, Lcom/com2us/hub/activity/HubConstant;->HubCallback(Lcom/com2us/hub/api/CSHubType$HubCommandType;ILcom/com2us/hub/jni/HubParamFactory;I)V

    return-void
.end method
