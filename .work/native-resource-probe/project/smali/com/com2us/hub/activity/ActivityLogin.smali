.class public Lcom/com2us/hub/activity/ActivityLogin;
.super Lcom/com2us/hub/activity/HubActivity;


# instance fields
.field private a:Landroid/widget/Button;

.field private a:Landroid/widget/EditText;

.field private a:Landroid/widget/LinearLayout;

.field private a:Landroid/widget/TextView;

.field private a:Ljava/lang/String;

.field private b:Landroid/widget/EditText;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/com2us/hub/activity/HubActivity;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityLogin;)Landroid/widget/Button;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityLogin;->a:Landroid/widget/Button;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityLogin;)Landroid/widget/EditText;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityLogin;->a:Landroid/widget/EditText;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityLogin;)Landroid/widget/LinearLayout;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityLogin;->a:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityLogin;)Landroid/widget/TextView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityLogin;->a:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityLogin;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityLogin;->a:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivityLogin;)Landroid/widget/EditText;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityLogin;->b:Landroid/widget/EditText;

    return-object v0
.end method


# virtual methods
.method a(IILandroid/content/Intent;)V
    .locals 0

    return-void
.end method

.method public clickBtnJoin(Landroid/view/View;)V
    .locals 1

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityLogin;->getParent()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/api/ui/Dashboard;->startJoinPage(Landroid/app/Activity;)Z

    return-void
.end method

.method public clickBtnLogin(Landroid/view/View;)V
    .locals 6

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    const-string v0, "R.id.editText_id"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityLogin;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v0, "R.id.editText_pw"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityLogin;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_1

    :cond_0
    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityLogin;->getParent()Landroid/app/Activity;

    move-result-object v0

    const-string v1, "R.string.HUB_ERRORMSG_LOGIN_CORRECTLY"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/com2us/hub/activity/ActivityLogin;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/UIAssistance;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    :goto_0
    return-void

    :cond_1
    new-instance v2, Lcom/com2us/hub/activity/dG;

    invoke-direct {v2, p0}, Lcom/com2us/hub/activity/dG;-><init>(Lcom/com2us/hub/activity/ActivityLogin;)V

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityLogin;->runOnUiThread(Ljava/lang/Runnable;)V

    new-instance v2, Lcom/com2us/hub/api/async/AsyncLogin;

    new-instance v3, Lcom/com2us/hub/activity/dH;

    invoke-direct {v3, p0, p0, p1}, Lcom/com2us/hub/activity/dH;-><init>(Lcom/com2us/hub/activity/ActivityLogin;Landroid/app/Activity;Landroid/view/View;)V

    invoke-direct {v2, p0, v3}, Lcom/com2us/hub/api/async/AsyncLogin;-><init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateLogin;)V

    invoke-static {v0}, Lcom/com2us/hub/activity/HubConstant;->setJoinTempPassword(Ljava/lang/String;)Ljava/lang/String;

    const-string v3, "mj"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "setJoinTempPassword in ActivityLogin : "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityLogin;->a:Ljava/lang/String;

    invoke-virtual {v2, v1, v0}, Lcom/com2us/hub/api/async/AsyncLogin;->request(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public clickForgetPassword(Landroid/view/View;)V
    .locals 2

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/com2us/hub/activity/HubConstant;->HubGetForgotURL()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityLogin;->getParent()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public clickNavigationBack(Landroid/view/View;)V
    .locals 0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityLogin;->onBackPressed()V

    return-void
.end method

.method public onBackPressed()V
    .locals 3

    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityLogin;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityLogin;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityLogin;->getParent()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getParent()Landroid/app/Activity;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/TabController;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/TabController;->closeHub()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    const-string v0, "R.style.HubTheme"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityLogin;->setTheme(I)V

    invoke-super {p0, p1}, Lcom/com2us/hub/activity/HubActivity;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "R.layout.hub_activity_login"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityLogin;->setContentView(I)V

    const-string v0, "R.id.editText_id"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityLogin;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityLogin;->a:Landroid/widget/EditText;

    const-string v0, "R.id.editText_pw"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityLogin;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityLogin;->b:Landroid/widget/EditText;

    const-string v0, "R.id.hub_version"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityLogin;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityLogin;->a:Landroid/widget/TextView;

    const-string v0, "R.id.hub_login_window"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityLogin;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityLogin;->a:Landroid/widget/LinearLayout;

    const-string v0, "R.id.hub_myinfo_login_btn"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityLogin;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityLogin;->a:Landroid/widget/Button;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityLogin;->a:Landroid/widget/EditText;

    new-instance v1, Lcom/com2us/hub/activity/dA;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/dA;-><init>(Lcom/com2us/hub/activity/ActivityLogin;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityLogin;->b:Landroid/widget/EditText;

    new-instance v1, Lcom/com2us/hub/activity/dB;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/dB;-><init>(Lcom/com2us/hub/activity/ActivityLogin;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    new-instance v0, Lcom/com2us/hub/activity/dC;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/dC;-><init>(Lcom/com2us/hub/activity/ActivityLogin;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityLogin;->runOnUiThread(Ljava/lang/Runnable;)V

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityLogin;->getApplication()Landroid/app/Application;

    move-result-object v0

    sget-object v1, Lcom/com2us/hub/api/resource/LocalStorage;->KEY_LAST_LOGIN_ID:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/com2us/hub/api/resource/LocalStorage;->getDataValueWithKey(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityLogin;->a:Ljava/lang/String;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityLogin;->a:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityLogin;->a:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityLogin;->a:Landroid/widget/EditText;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityLogin;->b:Landroid/widget/EditText;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityLogin;->a:Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityLogin;->a:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityLogin;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/util/Util;->recursiveRecycle(Landroid/view/View;)V

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onDestroy()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityLogin;->onBackPressed()V

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 3

    invoke-super {p0, p1}, Lcom/com2us/hub/activity/HubActivity;->onNewIntent(Landroid/content/Intent;)V

    const-string v0, "isLogout"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    const-string v1, "errorCode"

    const/4 v2, -0x1

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    if-eqz v0, :cond_0

    const-string v0, "mj"

    const-string v2, "HubCommandType_Logout"

    invoke-static {v0, v2}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubCommandType;->HubCommandType_Logout:Lcom/com2us/hub/api/CSHubType$HubCommandType;

    invoke-static {v0, v1}, Lcom/com2us/hub/activity/HubConstant;->postHandlerForCallback(Lcom/com2us/hub/api/CSHubType$HubCommandType;I)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->logoutUser()V

    :cond_0
    return-void
.end method

.method protected onPause()V
    .locals 0

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 4

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onResume()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityLogin;->a:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->isUserLoggedIn()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityLogin;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/dD;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/dD;-><init>(Lcom/com2us/hub/activity/ActivityLogin;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityLogin;->a:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityLogin;->getApplication()Landroid/app/Application;

    move-result-object v0

    sget-object v1, Lcom/com2us/hub/api/resource/LocalStorage;->KEY_LAST_LOGIN_ID:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/com2us/hub/api/resource/LocalStorage;->getDataValueWithKey(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityLogin;->a:Ljava/lang/String;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityLogin;->a:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityLogin;->a:Ljava/lang/String;

    :cond_0
    new-instance v0, Lcom/com2us/hub/activity/dE;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/dE;-><init>(Lcom/com2us/hub/activity/ActivityLogin;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityLogin;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void

    :cond_2
    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityLogin;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/dF;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/dF;-><init>(Lcom/com2us/hub/activity/ActivityLogin;)V

    const-wide/16 v2, 0xa

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0
.end method

.method protected onStart()V
    .locals 1

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onStart()V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->isUserLoggedIn()Z

    return-void
.end method
