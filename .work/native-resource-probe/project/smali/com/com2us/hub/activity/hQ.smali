.class Lcom/com2us/hub/activity/hQ;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateVerifyUserIDPasswd;


# instance fields
.field private final synthetic a:I


# direct methods
.method constructor <init>(I)V
    .locals 0

    iput p1, p0, Lcom/com2us/hub/activity/hQ;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    new-instance v0, Lcom/com2us/hub/jni/HubParamFactory;

    invoke-direct {v0}, Lcom/com2us/hub/jni/HubParamFactory;-><init>()V

    const-string v1, "none"

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    const-string v1, "210"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubCommandType;->HubCommandType_VerifyUserPassword:Lcom/com2us/hub/api/CSHubType$HubCommandType;

    const/4 v2, -0x1

    iget v3, p0, Lcom/com2us/hub/activity/hQ;->a:I

    invoke-static {v1, v2, v0, v3}, Lcom/com2us/hub/activity/HubConstant;->HubCallback(Lcom/com2us/hub/api/CSHubType$HubCommandType;ILcom/com2us/hub/jni/HubParamFactory;I)V

    return-void
.end method

.method public onSuccess()V
    .locals 4

    new-instance v0, Lcom/com2us/hub/jni/HubParamFactory;

    invoke-direct {v0}, Lcom/com2us/hub/jni/HubParamFactory;-><init>()V

    const-string v1, "none"

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubCommandType;->HubCommandType_VerifyUserPassword:Lcom/com2us/hub/api/CSHubType$HubCommandType;

    const/4 v2, 0x0

    iget v3, p0, Lcom/com2us/hub/activity/hQ;->a:I

    invoke-static {v1, v2, v0, v3}, Lcom/com2us/hub/activity/HubConstant;->HubCallback(Lcom/com2us/hub/api/CSHubType$HubCommandType;ILcom/com2us/hub/jni/HubParamFactory;I)V

    return-void
.end method
