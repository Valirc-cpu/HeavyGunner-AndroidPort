.class Lcom/com2us/hub/activity/hV;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:I

.field private final synthetic a:Lcom/com2us/hub/api/CSHubType$HubCommandType;

.field private final synthetic a:Lcom/com2us/hub/jni/HubParamFactory;

.field private final synthetic b:I


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/CSHubType$HubCommandType;ILcom/com2us/hub/jni/HubParamFactory;I)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/hV;->a:Lcom/com2us/hub/api/CSHubType$HubCommandType;

    iput p2, p0, Lcom/com2us/hub/activity/hV;->a:I

    iput-object p3, p0, Lcom/com2us/hub/activity/hV;->a:Lcom/com2us/hub/jni/HubParamFactory;

    iput p4, p0, Lcom/com2us/hub/activity/hV;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lcom/com2us/hub/activity/hV;->a:Lcom/com2us/hub/api/CSHubType$HubCommandType;

    invoke-virtual {v0}, Lcom/com2us/hub/api/CSHubType$HubCommandType;->ordinal()I

    move-result v0

    iget v1, p0, Lcom/com2us/hub/activity/hV;->a:I

    iget-object v2, p0, Lcom/com2us/hub/activity/hV;->a:Lcom/com2us/hub/jni/HubParamFactory;

    invoke-virtual {v2}, Lcom/com2us/hub/jni/HubParamFactory;->GetData()[Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/hub/activity/hV;->a:Lcom/com2us/hub/jni/HubParamFactory;

    invoke-virtual {v3}, Lcom/com2us/hub/jni/HubParamFactory;->GetDataCount()I

    move-result v3

    iget v4, p0, Lcom/com2us/hub/activity/hV;->b:I

    invoke-static {v0, v1, v2, v3, v4}, Lcom/com2us/hub/activity/HubConstant;->a(II[Ljava/lang/String;II)V

    return-void
.end method
