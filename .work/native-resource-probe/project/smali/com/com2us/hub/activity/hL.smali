.class Lcom/com2us/hub/activity/hL;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateDMRead;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubCommandType;->HubCommandType_DMRead:Lcom/com2us/hub/api/CSHubType$HubCommandType;

    const/4 v1, -0x1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/com2us/hub/activity/HubConstant;->HubCallback(Lcom/com2us/hub/api/CSHubType$HubCommandType;ILcom/com2us/hub/jni/HubParamFactory;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/Object;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/com2us/hub/api/resource/User;",
            ">;",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/com2us/hub/api/resource/dm/MessageViaInfo;",
            ">;",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/com2us/hub/api/resource/dm/DirectMessage;",
            ">;)V"
        }
    .end annotation

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubCommandType;->HubCommandType_DMRead:Lcom/com2us/hub/api/CSHubType$HubCommandType;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/com2us/hub/activity/HubConstant;->HubCallback(Lcom/com2us/hub/api/CSHubType$HubCommandType;ILcom/com2us/hub/jni/HubParamFactory;)V

    return-void
.end method
