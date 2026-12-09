.class Lcom/com2us/hub/activity/hI;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:I

.field private final synthetic a:Lcom/com2us/hub/api/resource/User;


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/resource/User;I)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/hI;->a:Lcom/com2us/hub/api/resource/User;

    iput p2, p0, Lcom/com2us/hub/activity/hI;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/com2us/hub/activity/hI;->a:Lcom/com2us/hub/api/resource/User;

    invoke-static {v0}, Lcom/com2us/hub/activity/HubConstant;->HubAddToUserPool(Lcom/com2us/hub/api/resource/User;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/jni/HubParamFactory;

    invoke-direct {v1}, Lcom/com2us/hub/jni/HubParamFactory;-><init>()V

    sget-object v2, Lcom/com2us/hub/jni/HubParamFactory$ParamType;->HubParamUser:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    invoke-virtual {v1, v2}, Lcom/com2us/hub/jni/HubParamFactory;->AddParamType(Lcom/com2us/hub/jni/HubParamFactory$ParamType;)V

    invoke-virtual {v1, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/hI;->a:Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubCommandType;->HubCommandType_UserProfile:Lcom/com2us/hub/api/CSHubType$HubCommandType;

    const/4 v2, 0x0

    iget v3, p0, Lcom/com2us/hub/activity/hI;->a:I

    invoke-static {v0, v2, v1, v3}, Lcom/com2us/hub/activity/HubConstant;->HubCallback(Lcom/com2us/hub/api/CSHubType$HubCommandType;ILcom/com2us/hub/jni/HubParamFactory;I)V

    return-void
.end method
