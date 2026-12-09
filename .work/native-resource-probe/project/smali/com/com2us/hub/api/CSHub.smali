.class public Lcom/com2us/hub/api/CSHub;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;
    .locals 1

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    return-object v0
.end method

.method public static initialize(Landroid/app/Activity;Lcom/com2us/hub/api/CSHubSettings;Lcom/com2us/hub/api/CSHubDelegate;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/com2us/hub/internal/CSHubInternal;->initialize(Landroid/app/Activity;Lcom/com2us/hub/api/CSHubSettings;Lcom/com2us/hub/api/CSHubDelegate;)Z

    return-void
.end method

.method public static isUserLoggedIn()Z
    .locals 1

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->isUserLoggedIn()Z

    move-result v0

    return v0
.end method

.method public static loginUser(Lcom/com2us/hub/api/resource/CurrentUser;)V
    .locals 1

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/com2us/hub/internal/CSHubInternal;->loginUser(Lcom/com2us/hub/api/resource/CurrentUser;)V

    return-void
.end method

.method public static logoutUser()V
    .locals 1

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->logoutUser()V

    return-void
.end method

.method public static setLastLoginID(Ljava/lang/String;)Z
    .locals 2

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getMainActivity()Landroid/app/Activity;

    move-result-object v0

    sget-object v1, Lcom/com2us/hub/api/resource/LocalStorage;->KEY_LAST_LOGIN_ID:Ljava/lang/String;

    invoke-static {v0, v1, p0}, Lcom/com2us/hub/api/resource/LocalStorage;->setDataValueWithKey(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    const/4 v0, 0x1

    return v0
.end method

.method public static useTestServer()V
    .locals 0

    invoke-static {}, Lcom/com2us/hub/rosemary/RosemarySharedData;->useTestServer()V

    return-void
.end method
