.class public Lcom/com2us/hub/activity/ActivityJoin;
.super Lcom/com2us/hub/activity/HubActivity;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;,
        Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForJoin;,
        Lcom/com2us/hub/activity/ActivityJoin$a;
    }
.end annotation


# static fields
.field public static final CODE_ADDITIONAL_JOIN_FINISHED:I


# instance fields
.field a:Landroid/widget/EditText;

.field a:Landroid/widget/RadioButton;

.field a:Landroid/widget/RadioGroup;

.field a:Landroid/widget/TextView;

.field a:Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;

.field a:Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForJoin;

.field b:Landroid/widget/EditText;

.field c:Landroid/widget/EditText;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0}, Lcom/com2us/hub/activity/HubActivity;-><init>()V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin;->a:Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin;->a:Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForJoin;

    return-void
.end method


# virtual methods
.method a(IILandroid/content/Intent;)V
    .locals 0

    return-void
.end method

.method public clickBtnJoinConfirm(Landroid/view/View;)V
    .locals 6

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin;->a:Landroid/widget/RadioGroup;

    invoke-virtual {v0}, Landroid/widget/RadioGroup;->getCheckedRadioButtonId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityJoin;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    const-string v1, ""

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/widget/RadioButton;->getTag()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v0, "0"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v5, "0"

    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin;->a:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin;->b:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin;->c:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v4

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lcom/com2us/hub/activity/ActivityJoin;->doJoinWithBasicInfo(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;

    return-void

    :cond_1
    const-string v0, "1"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v5, "1"

    goto :goto_0

    :cond_2
    const-string v5, "-1"

    goto :goto_0
.end method

.method public clickNavigationBack(Landroid/view/View;)V
    .locals 0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityJoin;->onBackPressed()V

    return-void
.end method

.method public clickPolicy(Landroid/view/View;)V
    .locals 5

    const/4 v4, 0x0

    const/4 v3, 0x0

    invoke-virtual {p1, v3}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityJoin;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const-string v1, "R.layout.hub_dialog_policy"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/ui/ViewChanger;

    invoke-virtual {v0, v3}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    const-string v1, "R.id.hub_policy_webview"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    new-instance v2, Lcom/com2us/hub/activity/ActivityJoin$a;

    invoke-direct {v2, p0, v4}, Lcom/com2us/hub/activity/ActivityJoin$a;-><init>(Lcom/com2us/hub/activity/ActivityJoin;Lcom/com2us/hub/activity/ActivityJoin$a;)V

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/internal/CSHubInternal;->getMainActivity()Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget-object v2, v2, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    invoke-virtual {v2}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v2, "en"

    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "https://m.member.com2us.com/viewterms.c2s?lang="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "R.string.HUB_JOIN_MODAL_POLICY_SUBJECT"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityJoin;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "R.string.HUB_JOIN_MODAL_POLICY_CLOSE"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityJoin;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/com2us/hub/activity/do;

    invoke-direct {v3, p0}, Lcom/com2us/hub/activity/do;-><init>(Lcom/com2us/hub/activity/ActivityJoin;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/dp;

    invoke-direct {v1, p0, p1}, Lcom/com2us/hub/activity/dp;-><init>(Lcom/com2us/hub/activity/ActivityJoin;Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    return-void
.end method

.method public doJoinWithBasicInfo(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 4

    const/4 v3, 0x1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin;->a:Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin;->a:Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->getStatus()Landroid/os/AsyncTask$Status;

    move-result-object v0

    sget-object v1, Landroid/os/AsyncTask$Status;->RUNNING:Landroid/os/AsyncTask$Status;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin;->a:Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;

    invoke-virtual {v0, v3}, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->cancel(Z)Z

    :cond_0
    new-instance v0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;

    invoke-direct {v0, p0, p1}, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;-><init>(Lcom/com2us/hub/activity/ActivityJoin;Landroid/view/View;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin;->a:Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin;->a:Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;

    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    aput-object p3, v1, v3

    const/4 v2, 0x2

    aput-object p4, v1, v2

    const/4 v2, 0x3

    aput-object p5, v1, v2

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    const/4 v0, 0x0

    return-object v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    const/4 v0, -0x1

    invoke-super {p0, p1, p2, p3}, Lcom/com2us/hub/activity/HubActivity;->onActivityResult(IILandroid/content/Intent;)V

    packed-switch p1, :pswitch_data_0

    :goto_0
    return-void

    :pswitch_0
    if-ne p2, v0, :cond_0

    invoke-virtual {p0, v0, p3}, Lcom/com2us/hub/activity/ActivityJoin;->setResult(ILandroid/content/Intent;)V

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityJoin;->finish()V

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v0, p3}, Lcom/com2us/hub/activity/ActivityJoin;->setResult(ILandroid/content/Intent;)V

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityJoin;->finish()V

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public onBackPressed()V
    .locals 1

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_LoginRegisterCancel:Lcom/com2us/hub/api/CSHubType$HubEventType;

    invoke-static {v0}, Lcom/com2us/hub/activity/HubConstant;->postHandlerForEventCallback(Lcom/com2us/hub/api/CSHubType$HubEventType;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityJoin;->setResult(I)V

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityJoin;->finish()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    const-string v0, "R.style.HubTheme"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityJoin;->setTheme(I)V

    invoke-super {p0, p1}, Lcom/com2us/hub/activity/HubActivity;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "R.layout.hub_activity_join"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityJoin;->setContentView(I)V

    const-string v0, "R.id.policyText"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityJoin;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin;->a:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin;->a:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityJoin;->a:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getPaintFlags()I

    move-result v1

    or-int/lit8 v1, v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setPaintFlags(I)V

    const-string v0, "R.id.editText_email"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityJoin;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin;->a:Landroid/widget/EditText;

    const-string v0, "R.id.editText_password"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityJoin;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin;->b:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin;->b:Landroid/widget/EditText;

    new-instance v1, Landroid/text/method/PasswordTransformationMethod;

    invoke-direct {v1}, Landroid/text/method/PasswordTransformationMethod;-><init>()V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    const-string v0, "R.id.editText_username"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityJoin;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin;->c:Landroid/widget/EditText;

    const-string v0, "R.id.radioBtnGroup"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityJoin;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioGroup;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin;->a:Landroid/widget/RadioGroup;

    const-string v0, "R.id.age_under"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityJoin;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin;->a:Landroid/widget/RadioButton;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin;->a:Landroid/widget/RadioButton;

    new-instance v1, Lcom/com2us/hub/activity/dk;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/dk;-><init>(Lcom/com2us/hub/activity/ActivityJoin;)V

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_LoginRegisterBegin:Lcom/com2us/hub/api/CSHubType$HubEventType;

    invoke-static {v0}, Lcom/com2us/hub/activity/HubConstant;->postHandlerForEventCallback(Lcom/com2us/hub/api/CSHubType$HubEventType;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onDestroy()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityJoin;->onBackPressed()V

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method protected onPause()V
    .locals 0

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onResume()V

    return-void
.end method
