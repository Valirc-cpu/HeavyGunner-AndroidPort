.class Lcom/com2us/hub/activity/hw;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:I

.field private final synthetic a:Lcom/com2us/hub/api/CSHubType$HubCommandType;


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/CSHubType$HubCommandType;I)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/hw;->a:Lcom/com2us/hub/api/CSHubType$HubCommandType;

    iput p2, p0, Lcom/com2us/hub/activity/hw;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/activity/hw;->a:Lcom/com2us/hub/api/CSHubType$HubCommandType;

    iget v1, p0, Lcom/com2us/hub/activity/hw;->a:I

    invoke-static {v0, v1}, Lcom/com2us/hub/activity/HubConstant;->HubCallback(Lcom/com2us/hub/api/CSHubType$HubCommandType;I)V
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubCommandType;->HubCommandType_Login:Lcom/com2us/hub/api/CSHubType$HubCommandType;

    :goto_0
    return-void

    :catch_0
    move-exception v0

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubCommandType;->HubCommandType_Login:Lcom/com2us/hub/api/CSHubType$HubCommandType;

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubCommandType;->HubCommandType_Login:Lcom/com2us/hub/api/CSHubType$HubCommandType;

    throw v0
.end method
