.class Lcom/com2us/hub/activity/hZ;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:I

.field private final synthetic a:Lcom/com2us/hub/api/CSHubType$HubEventType;

.field private final synthetic a:Lcom/com2us/hub/jni/HubParamFactory;


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/CSHubType$HubEventType;Lcom/com2us/hub/jni/HubParamFactory;I)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/hZ;->a:Lcom/com2us/hub/api/CSHubType$HubEventType;

    iput-object p2, p0, Lcom/com2us/hub/activity/hZ;->a:Lcom/com2us/hub/jni/HubParamFactory;

    iput p3, p0, Lcom/com2us/hub/activity/hZ;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/com2us/hub/activity/hZ;->a:Lcom/com2us/hub/api/CSHubType$HubEventType;

    invoke-virtual {v0}, Lcom/com2us/hub/api/CSHubType$HubEventType;->ordinal()I

    move-result v0

    iget-object v1, p0, Lcom/com2us/hub/activity/hZ;->a:Lcom/com2us/hub/jni/HubParamFactory;

    invoke-virtual {v1}, Lcom/com2us/hub/jni/HubParamFactory;->GetData()[Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/hub/activity/hZ;->a:Lcom/com2us/hub/jni/HubParamFactory;

    invoke-virtual {v2}, Lcom/com2us/hub/jni/HubParamFactory;->GetDataCount()I

    move-result v2

    iget v3, p0, Lcom/com2us/hub/activity/hZ;->a:I

    invoke-static {v0, v1, v2, v3}, Lcom/com2us/hub/activity/HubConstant;->a(I[Ljava/lang/String;II)V

    return-void
.end method
