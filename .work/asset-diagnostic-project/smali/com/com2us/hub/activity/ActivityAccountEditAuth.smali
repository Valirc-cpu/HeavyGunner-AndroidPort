.class public Lcom/com2us/hub/activity/ActivityAccountEditAuth;
.super Lcom/com2us/hub/activity/HubActivity;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/hub/activity/ActivityAccountEditAuth$AsyncTaskForAccountEdit;
    }
.end annotation


# instance fields
.field a:Landroid/widget/TextView;

.field a:Landroid/widget/ViewFlipper;

.field a:Lcom/com2us/hub/activity/ActivityAccountEditAuth$AsyncTaskForAccountEdit;

.field a:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/com2us/hub/activity/HubActivity;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->a:Lcom/com2us/hub/activity/ActivityAccountEditAuth$AsyncTaskForAccountEdit;

    return-void
.end method


# virtual methods
.method a(IILandroid/content/Intent;)V
    .locals 0

    return-void
.end method

.method public clickBtnSave(Landroid/view/View;)V
    .locals 4

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->a:Lcom/com2us/hub/activity/ActivityAccountEditAuth$AsyncTaskForAccountEdit;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->a:Lcom/com2us/hub/activity/ActivityAccountEditAuth$AsyncTaskForAccountEdit;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityAccountEditAuth$AsyncTaskForAccountEdit;->getStatus()Landroid/os/AsyncTask$Status;

    move-result-object v0

    sget-object v1, Landroid/os/AsyncTask$Status;->RUNNING:Landroid/os/AsyncTask$Status;

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask$Status;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    new-instance v0, Lcom/com2us/hub/activity/ActivityAccountEditAuth$AsyncTaskForAccountEdit;

    invoke-direct {v0, p0, p1}, Lcom/com2us/hub/activity/ActivityAccountEditAuth$AsyncTaskForAccountEdit;-><init>(Lcom/com2us/hub/activity/ActivityAccountEditAuth;Landroid/view/View;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->a:Lcom/com2us/hub/activity/ActivityAccountEditAuth$AsyncTaskForAccountEdit;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->a:Lcom/com2us/hub/activity/ActivityAccountEditAuth$AsyncTaskForAccountEdit;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->a:Ljava/lang/String;

    aput-object v3, v1, v2

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityAccountEditAuth$AsyncTaskForAccountEdit;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0
.end method

.method public clickEditAuth(Landroid/view/View;)V
    .locals 4

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "R.string.HUB_ACCOUNTEDIT_AUTH_TEXT_EVERYONE"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "R.string.HUB_ACCOUNTEDIT_AUTH_TEXT_FRIENDONLY"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "R.string.HUB_ACCOUNTEDIT_AUTH_TEXT_NONE"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    new-instance v1, Landroid/widget/ArrayAdapter;

    const v2, 0x1090011

    invoke-direct {v1, p0, v2, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v2, -0x1

    new-instance v3, Lcom/com2us/hub/activity/a;

    invoke-direct {v3, p0}, Lcom/com2us/hub/activity/a;-><init>(Lcom/com2us/hub/activity/ActivityAccountEditAuth;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems(Landroid/widget/ListAdapter;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method public clickNavigationBack(Landroid/view/View;)V
    .locals 0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->onBackPressed()V

    return-void
.end method

.method public onBackPressed()V
    .locals 3

    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/com2us/hub/activity/ActivityMyInfoEdit;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x24000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    const-string v0, "R.style.HubTheme"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->setTheme(I)V

    invoke-super {p0, p1}, Lcom/com2us/hub/activity/HubActivity;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "R.layout.hub_activity_account_edit_auth"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->setContentView(I)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    const-string v0, "R.id.editText_Auth"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->a:Landroid/widget/TextView;

    const-string v0, "R.id.hub_auth_desc"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ViewFlipper;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->a:Landroid/widget/ViewFlipper;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->a:Landroid/widget/ViewFlipper;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "R.anim.hub_status_left_in"

    invoke-static {v3}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v3

    invoke-static {v2, v3}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/ViewFlipper;->setInAnimation(Landroid/view/animation/Animation;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->a:Landroid/widget/ViewFlipper;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "R.anim.hub_status_left_out"

    invoke-static {v3}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v3

    invoke-static {v2, v3}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/ViewFlipper;->setOutAnimation(Landroid/view/animation/Animation;)V

    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->auth:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->auth:Ljava/lang/String;

    const-string v2, "0"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->a:Landroid/widget/TextView;

    const-string v1, "R.string.HUB_ACCOUNTEDIT_AUTH_TEXT_EVERYONE"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->a:Landroid/widget/ViewFlipper;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ViewFlipper;->setDisplayedChild(I)V

    const-string v0, "0"

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->a:Ljava/lang/String;

    :cond_1
    :goto_0
    return-void

    :cond_2
    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->auth:Ljava/lang/String;

    const-string v2, "1"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->a:Landroid/widget/TextView;

    const-string v1, "R.string.HUB_ACCOUNTEDIT_AUTH_TEXT_FRIENDONLY"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->a:Landroid/widget/ViewFlipper;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ViewFlipper;->setDisplayedChild(I)V

    const-string v0, "1"

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->a:Ljava/lang/String;

    goto :goto_0

    :cond_3
    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->auth:Ljava/lang/String;

    const-string v1, "2"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->a:Landroid/widget/TextView;

    const-string v1, "R.string.HUB_ACCOUNTEDIT_AUTH_TEXT_NONE"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->a:Landroid/widget/ViewFlipper;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/ViewFlipper;->setDisplayedChild(I)V

    const-string v0, "2"

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->a:Ljava/lang/String;

    goto :goto_0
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

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityAccountEditAuth;->onBackPressed()V

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/com2us/hub/activity/HubActivity;->onNewIntent(Landroid/content/Intent;)V

    return-void
.end method

.method protected onPause()V
    .locals 0

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onPause()V

    return-void
.end method

.method protected onRestart()V
    .locals 0

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onRestart()V

    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Bundle;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/com2us/hub/activity/HubActivity;->onRestoreInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method protected onResume()V
    .locals 0

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onResume()V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/com2us/hub/activity/HubActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method protected onStart()V
    .locals 0

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onStart()V

    return-void
.end method

.method protected onStop()V
    .locals 0

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onStop()V

    return-void
.end method
