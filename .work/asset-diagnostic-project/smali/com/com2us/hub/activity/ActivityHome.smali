.class public Lcom/com2us/hub/activity/ActivityHome;
.super Lcom/com2us/hub/activity/HubActivity;


# instance fields
.field a:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/com2us/hub/activity/HubActivity;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/com2us/hub/activity/ActivityHome;->a:Z

    return-void
.end method


# virtual methods
.method a(IILandroid/content/Intent;)V
    .locals 0

    return-void
.end method

.method public clickBtnJoin(Landroid/view/View;)V
    .locals 3

    new-instance v1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityHome;->getParent()Landroid/app/Activity;

    move-result-object v0

    const-class v2, Lcom/com2us/hub/activity/ActivityJoin;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityHome;->getParent()Landroid/app/Activity;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/TabGroupActivity;

    const-string v2, "ActivityJoin"

    invoke-virtual {v0, v2, v1}, Lcom/com2us/hub/activity/TabGroupActivity;->startChildActivity(Ljava/lang/String;Landroid/content/Intent;)V

    return-void
.end method

.method public clickBtnLogin(Landroid/view/View;)V
    .locals 3

    new-instance v1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityHome;->getParent()Landroid/app/Activity;

    move-result-object v0

    const-class v2, Lcom/com2us/hub/activity/ActivityLogin;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityHome;->getParent()Landroid/app/Activity;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/TabGroupActivity;

    const-string v2, "ActivityLogin"

    invoke-virtual {v0, v2, v1}, Lcom/com2us/hub/activity/TabGroupActivity;->startChildActivity(Ljava/lang/String;Landroid/content/Intent;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    invoke-super {p0, p1, p2, p3}, Lcom/com2us/hub/activity/HubActivity;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method public onBackPressed()V
    .locals 1

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityHome;->getParent()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getParent()Landroid/app/Activity;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/TabController;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/TabController;->closeHub()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "R.style.HubTheme"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityHome;->setTheme(I)V

    invoke-super {p0, p1}, Lcom/com2us/hub/activity/HubActivity;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "R.layout.hub_activity_home"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityHome;->setContentView(I)V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityHome;->onBackPressed()V

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 4

    invoke-super {p0, p1}, Lcom/com2us/hub/activity/HubActivity;->onNewIntent(Landroid/content/Intent;)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->isUserLoggedIn()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityHome;->getParent()Landroid/app/Activity;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/TabGroupActivity;

    new-instance v1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityHome;->getParent()Landroid/app/Activity;

    move-result-object v2

    const-class v3, Lcom/com2us/hub/activity/ActivityLogin;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "ActivityLogin"

    invoke-virtual {v0, v2, v1}, Lcom/com2us/hub/activity/TabGroupActivity;->startChildActivity(Ljava/lang/String;Landroid/content/Intent;)V

    :cond_0
    return-void
.end method

.method protected onResume()V
    .locals 5

    const-wide/16 v3, 0x64

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onResume()V

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityHome;->getParent()Landroid/app/Activity;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/TabGroupActivity;

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->isUserLoggedIn()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityHome;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcom/com2us/hub/activity/dg;

    invoke-direct {v2, p0, v0}, Lcom/com2us/hub/activity/dg;-><init>(Lcom/com2us/hub/activity/ActivityHome;Lcom/com2us/hub/activity/TabGroupActivity;)V

    invoke-virtual {v1, v2, v3, v4}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    :goto_0
    return-void

    :cond_1
    sget-boolean v1, Lcom/com2us/hub/activity/HubConstant;->isForwardingActivityLogin:Z

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    sput-boolean v1, Lcom/com2us/hub/activity/HubConstant;->isForwardingActivityLogin:Z

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityHome;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcom/com2us/hub/activity/dh;

    invoke-direct {v2, p0, v0}, Lcom/com2us/hub/activity/dh;-><init>(Lcom/com2us/hub/activity/ActivityHome;Lcom/com2us/hub/activity/TabGroupActivity;)V

    invoke-virtual {v1, v2, v3, v4}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0
.end method
