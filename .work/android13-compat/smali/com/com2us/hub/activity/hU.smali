.class Lcom/com2us/hub/activity/hU;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:I

.field private final synthetic a:Lcom/com2us/hub/api/CSHubType$HubCommandType;

.field private final synthetic a:Lcom/com2us/hub/jni/HubParamFactory;


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/CSHubType$HubCommandType;ILcom/com2us/hub/jni/HubParamFactory;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/hU;->a:Lcom/com2us/hub/api/CSHubType$HubCommandType;

    iput p2, p0, Lcom/com2us/hub/activity/hU;->a:I

    iput-object p3, p0, Lcom/com2us/hub/activity/hU;->a:Lcom/com2us/hub/jni/HubParamFactory;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/com2us/hub/activity/hU;->a:Lcom/com2us/hub/api/CSHubType$HubCommandType;

    invoke-virtual {v0}, Lcom/com2us/hub/api/CSHubType$HubCommandType;->ordinal()I

    move-result v0

    iget v1, p0, Lcom/com2us/hub/activity/hU;->a:I

    iget-object v2, p0, Lcom/com2us/hub/activity/hU;->a:Lcom/com2us/hub/jni/HubParamFactory;

    invoke-virtual {v2}, Lcom/com2us/hub/jni/HubParamFactory;->GetData()[Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/hub/activity/hU;->a:Lcom/com2us/hub/jni/HubParamFactory;

    invoke-virtual {v3}, Lcom/com2us/hub/jni/HubParamFactory;->GetDataCount()I

    move-result v3

    invoke-static {v0, v1, v2, v3}, Lcom/com2us/hub/activity/HubConstant;->a(II[Ljava/lang/String;I)V

    return-void
.end method
