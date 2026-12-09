.class Lcom/com2us/hub/activity/hx;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:Lcom/com2us/hub/api/CSHubType$HubEventType;


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/CSHubType$HubEventType;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/hx;->a:Lcom/com2us/hub/api/CSHubType$HubEventType;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/activity/hx;->a:Lcom/com2us/hub/api/CSHubType$HubEventType;

    invoke-static {v0}, Lcom/com2us/hub/activity/HubConstant;->HubEventCallback(Lcom/com2us/hub/api/CSHubType$HubEventType;)V
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Lcom/com2us/hub/activity/hx;->a:Lcom/com2us/hub/api/CSHubType$HubEventType;

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_LoginRegisterDone:Lcom/com2us/hub/api/CSHubType$HubEventType;

    if-eq v0, v1, :cond_0

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_LoginRegisterComplete:Lcom/com2us/hub/api/CSHubType$HubEventType;

    :cond_0
    :goto_0
    return-void

    :catch_0
    move-exception v0

    iget-object v0, p0, Lcom/com2us/hub/activity/hx;->a:Lcom/com2us/hub/api/CSHubType$HubEventType;

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_LoginRegisterDone:Lcom/com2us/hub/api/CSHubType$HubEventType;

    if-eq v0, v1, :cond_0

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_LoginRegisterComplete:Lcom/com2us/hub/api/CSHubType$HubEventType;

    goto :goto_0

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lcom/com2us/hub/activity/hx;->a:Lcom/com2us/hub/api/CSHubType$HubEventType;

    sget-object v2, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_LoginRegisterDone:Lcom/com2us/hub/api/CSHubType$HubEventType;

    if-eq v1, v2, :cond_1

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_LoginRegisterComplete:Lcom/com2us/hub/api/CSHubType$HubEventType;

    :cond_1
    throw v0
.end method
