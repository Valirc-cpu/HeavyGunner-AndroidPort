.class Lcom/com2us/hub/activity/hk;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_LoginDestroy:Lcom/com2us/hub/api/CSHubType$HubEventType;

    invoke-static {v0}, Lcom/com2us/hub/activity/HubConstant;->HubEventCallback(Lcom/com2us/hub/api/CSHubType$HubEventType;)V

    return-void
.end method
