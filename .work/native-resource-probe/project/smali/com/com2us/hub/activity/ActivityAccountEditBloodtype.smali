.class public Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;
.super Lcom/com2us/hub/activity/HubActivity;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/hub/activity/ActivityAccountEditBloodtype$AsyncTaskForAccountEdit;
    }
.end annotation


# instance fields
.field a:Landroid/widget/TextView;

.field a:Lcom/com2us/hub/activity/ActivityAccountEditBloodtype$AsyncTaskForAccountEdit;

.field a:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/com2us/hub/activity/HubActivity;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Lcom/com2us/hub/activity/ActivityAccountEditBloodtype$AsyncTaskForAccountEdit;

    return-void
.end method


# virtual methods
.method a(IILandroid/content/Intent;)V
    .locals 0

    return-void
.end method

.method public clickBtnSave(Landroid/view/View;)V
    .locals 4

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Lcom/com2us/hub/activity/ActivityAccountEditBloodtype$AsyncTaskForAccountEdit;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Lcom/com2us/hub/activity/ActivityAccountEditBloodtype$AsyncTaskForAccountEdit;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype$AsyncTaskForAccountEdit;->getStatus()Landroid/os/AsyncTask$Status;

    move-result-object v0

    sget-object v1, Landroid/os/AsyncTask$Status;->RUNNING:Landroid/os/AsyncTask$Status;

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask$Status;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    new-instance v0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype$AsyncTaskForAccountEdit;

    invoke-direct {v0, p0, p1}, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype$AsyncTaskForAccountEdit;-><init>(Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;Landroid/view/View;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Lcom/com2us/hub/activity/ActivityAccountEditBloodtype$AsyncTaskForAccountEdit;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Lcom/com2us/hub/activity/ActivityAccountEditBloodtype$AsyncTaskForAccountEdit;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Ljava/lang/String;

    aput-object v3, v1, v2

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype$AsyncTaskForAccountEdit;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0
.end method

.method public clickEditBloodtype(Landroid/view/View;)V
    .locals 4

    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "R.string.HUB_ACCOUNTEDIT_BLOODTYPE_TEXT_A"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "R.string.HUB_ACCOUNTEDIT_BLOODTYPE_TEXT_B"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "R.string.HUB_ACCOUNTEDIT_BLOODTYPE_TEXT_AB"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "R.string.HUB_ACCOUNTEDIT_BLOODTYPE_TEXT_O"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "R.string.HUB_ACCOUNTEDIT_BLOODTYPE_TEXT_NONE"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    new-instance v1, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->getParent()Landroid/app/Activity;

    move-result-object v2

    const v3, 0x1090011

    invoke-direct {v1, v2, v3, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->getParent()Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v2, -0x1

    new-instance v3, Lcom/com2us/hub/activity/c;

    invoke-direct {v3, p0}, Lcom/com2us/hub/activity/c;-><init>(Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems(Landroid/widget/ListAdapter;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method public clickNavigationBack(Landroid/view/View;)V
    .locals 0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->onBackPressed()V

    return-void
.end method

.method public onBackPressed()V
    .locals 3

    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/com2us/hub/activity/TabController;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x24000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    const-string v0, "R.style.HubTheme"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->setTheme(I)V

    invoke-super {p0, p1}, Lcom/com2us/hub/activity/HubActivity;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "R.layout.hub_activity_account_edit_bloodtype"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->setContentView(I)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    const-string v0, "R.id.editText_Bloodtype"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Landroid/widget/TextView;

    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->bloodtype:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->bloodtype:Ljava/lang/String;

    const-string v2, "U"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Landroid/widget/TextView;

    const-string v1, "R.string.HUB_ACCOUNTEDIT_BLOODTYPE_TEXT_NONE"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v0, "U"

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Ljava/lang/String;

    :cond_1
    :goto_0
    return-void

    :cond_2
    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->bloodtype:Ljava/lang/String;

    const-string v2, "A"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Landroid/widget/TextView;

    const-string v1, "R.string.HUB_ACCOUNTEDIT_BLOODTYPE_TEXT_A"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v0, "A"

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Ljava/lang/String;

    goto :goto_0

    :cond_3
    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->bloodtype:Ljava/lang/String;

    const-string v2, "B"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Landroid/widget/TextView;

    const-string v1, "R.string.HUB_ACCOUNTEDIT_BLOODTYPE_TEXT_B"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v0, "B"

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Ljava/lang/String;

    goto :goto_0

    :cond_4
    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->bloodtype:Ljava/lang/String;

    const-string v2, "AB"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Landroid/widget/TextView;

    const-string v1, "R.string.HUB_ACCOUNTEDIT_BLOODTYPE_TEXT_AB"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v0, "AB"

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Ljava/lang/String;

    goto :goto_0

    :cond_5
    iget-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->bloodtype:Ljava/lang/String;

    const-string v1, "O"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Landroid/widget/TextView;

    const-string v1, "R.string.HUB_ACCOUNTEDIT_BLOODTYPE_TEXT_O"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v0, "O"

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->a:Ljava/lang/String;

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

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityAccountEditBloodtype;->onBackPressed()V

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
