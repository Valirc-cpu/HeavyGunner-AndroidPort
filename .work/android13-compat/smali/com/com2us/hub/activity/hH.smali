.class Lcom/com2us/hub/activity/hH;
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
    .locals 2

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/FriendsManager;->setFriendsFromServer()V

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubCommandType;->HubCommandType_FriendList:Lcom/com2us/hub/api/CSHubType$HubCommandType;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/com2us/hub/activity/HubConstant;->HubCallback(Lcom/com2us/hub/api/CSHubType$HubCommandType;I)V

    return-void
.end method
