.class Lcom/com2us/hub/activity/ho;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/api/CSHubDelegate;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDashboardAppear()V
    .locals 1

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_MainOpen:Lcom/com2us/hub/api/CSHubType$HubEventType;

    invoke-static {v0}, Lcom/com2us/hub/activity/HubConstant;->postHandlerForEventCallback(Lcom/com2us/hub/api/CSHubType$HubEventType;)V

    return-void
.end method

.method public onDashboardDisappear()V
    .locals 1

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_MainClose:Lcom/com2us/hub/api/CSHubType$HubEventType;

    invoke-static {v0}, Lcom/com2us/hub/activity/HubConstant;->postHandlerForEventCallback(Lcom/com2us/hub/api/CSHubType$HubEventType;)V

    return-void
.end method

.method public userLoggedIn(Lcom/com2us/hub/api/resource/CurrentUser;)V
    .locals 0

    return-void
.end method

.method public userLoggedOut(Lcom/com2us/hub/api/resource/User;)V
    .locals 0

    return-void
.end method
