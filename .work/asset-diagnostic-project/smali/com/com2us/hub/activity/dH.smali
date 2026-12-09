.class Lcom/com2us/hub/activity/dH;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateLogin;


# instance fields
.field private final synthetic a:Landroid/app/Activity;

.field private final synthetic a:Landroid/view/View;

.field final synthetic a:Lcom/com2us/hub/activity/ActivityLogin;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityLogin;Landroid/app/Activity;Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/dH;->a:Lcom/com2us/hub/activity/ActivityLogin;

    iput-object p2, p0, Lcom/com2us/hub/activity/dH;->a:Landroid/app/Activity;

    iput-object p3, p0, Lcom/com2us/hub/activity/dH;->a:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/dH;)Lcom/com2us/hub/activity/ActivityLogin;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/dH;->a:Lcom/com2us/hub/activity/ActivityLogin;

    return-object v0
.end method


# virtual methods
.method public onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/com2us/hub/activity/dH;->a:Lcom/com2us/hub/activity/ActivityLogin;

    new-instance v1, Lcom/com2us/hub/activity/dK;

    iget-object v2, p0, Lcom/com2us/hub/activity/dH;->a:Landroid/view/View;

    invoke-direct {v1, p0, p3, v2}, Lcom/com2us/hub/activity/dK;-><init>(Lcom/com2us/hub/activity/dH;Ljava/lang/String;Landroid/view/View;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityLogin;->runOnUiThread(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/dH;->a:Lcom/com2us/hub/activity/ActivityLogin;

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityLogin;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    iget-object v1, p0, Lcom/com2us/hub/activity/dH;->a:Lcom/com2us/hub/activity/ActivityLogin;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityLogin;->b(Lcom/com2us/hub/activity/ActivityLogin;)Landroid/widget/EditText;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubCommandType;->HubCommandType_Login:Lcom/com2us/hub/api/CSHubType$HubCommandType;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/com2us/hub/activity/HubConstant;->postHandlerForCallback(Lcom/com2us/hub/api/CSHubType$HubCommandType;I)V

    return-void
.end method

.method public onSuccess(Lcom/com2us/hub/api/resource/CurrentUser;)V
    .locals 3

    iget-object v0, p0, Lcom/com2us/hub/activity/dH;->a:Lcom/com2us/hub/activity/ActivityLogin;

    new-instance v1, Lcom/com2us/hub/activity/dI;

    iget-object v2, p0, Lcom/com2us/hub/activity/dH;->a:Landroid/view/View;

    invoke-direct {v1, p0, v2}, Lcom/com2us/hub/activity/dI;-><init>(Lcom/com2us/hub/activity/dH;Landroid/view/View;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityLogin;->runOnUiThread(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/dH;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/com2us/hub/facebook/SessionStore;->clear(Landroid/content/Context;)V

    new-instance v0, Lcom/com2us/hub/jni/HubParamFactory;

    invoke-direct {v0}, Lcom/com2us/hub/jni/HubParamFactory;-><init>()V

    iget-object v1, p1, Lcom/com2us/hub/api/resource/CurrentUser;->uid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/com2us/hub/api/resource/CurrentUser;->nickname:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/com2us/hub/api/resource/CurrentUser;->comment:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/com2us/hub/api/resource/CurrentUser;->status:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/com2us/hub/api/resource/CurrentUser;->gender:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/com2us/hub/api/resource/CurrentUser;->bloodtype:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/com2us/hub/api/resource/CurrentUser;->friendtype:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/com2us/hub/api/resource/CurrentUser;->countryCode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/com2us/hub/api/resource/CurrentUser;->countryName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/com2us/hub/api/resource/CurrentUser;->pubavatar:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/com2us/hub/api/resource/CurrentUser;->privavatar:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {v0}, Lcom/com2us/hub/jni/HubParamFactory;->GetData()[Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lcom/com2us/hub/jni/HubParamFactory;->GetDataCount()I

    move-result v0

    invoke-static {v1, v0}, Lcom/com2us/hub/activity/HubConstant;->callHubAddUserData([Ljava/lang/String;I)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubCommandType;->HubCommandType_Login:Lcom/com2us/hub/api/CSHubType$HubCommandType;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/com2us/hub/activity/HubConstant;->postHandlerForCallback(Lcom/com2us/hub/api/CSHubType$HubCommandType;I)V

    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method
