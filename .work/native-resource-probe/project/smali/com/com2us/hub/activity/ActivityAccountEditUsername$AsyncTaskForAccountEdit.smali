.class public Lcom/com2us/hub/activity/ActivityAccountEditUsername$AsyncTaskForAccountEdit;
.super Landroid/os/AsyncTask;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/activity/ActivityAccountEditUsername;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "AsyncTaskForAccountEdit"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Ljava/lang/String;",
        "Ljava/lang/Integer;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field a:Landroid/view/View;

.field final synthetic a:Lcom/com2us/hub/activity/ActivityAccountEditUsername;


# direct methods
.method public constructor <init>(Lcom/com2us/hub/activity/ActivityAccountEditUsername;Landroid/view/View;)V
    .locals 1

    iput-object p1, p0, Lcom/com2us/hub/activity/ActivityAccountEditUsername$AsyncTaskForAccountEdit;->a:Lcom/com2us/hub/activity/ActivityAccountEditUsername;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditUsername$AsyncTaskForAccountEdit;->a:Landroid/view/View;

    iput-object p2, p0, Lcom/com2us/hub/activity/ActivityAccountEditUsername$AsyncTaskForAccountEdit;->a:Landroid/view/View;

    return-void
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/ActivityAccountEditUsername$AsyncTaskForAccountEdit;->doInBackground([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    new-instance v0, Ljava/lang/String;

    invoke-direct {v0}, Ljava/lang/String;-><init>()V

    const/4 v1, 0x0

    :try_start_0
    aget-object v1, p1, v1

    invoke-static {v1}, Lcom/com2us/hub/activity/HubException;->getErrorCodeWithEmail(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "00000"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v0, Lcom/com2us/hub/activity/HubException;

    invoke-direct {v0, v1}, Lcom/com2us/hub/activity/HubException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Lcom/com2us/hub/activity/HubException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/HubException;->getErrorMessage()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const/4 v1, 0x0

    :try_start_1
    aget-object v1, p1, v1

    const/4 v2, 0x1

    aget-object v2, p1, v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    new-instance v0, Lcom/com2us/hub/activity/HubException;

    const-string v1, "99999"

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityAccountEditUsername$AsyncTaskForAccountEdit;->a:Lcom/com2us/hub/activity/ActivityAccountEditUsername;

    const-string v3, "R.string.HUB_ERRORMSG_ACCOUNTEDIT_EMAIL_001"

    invoke-static {v3}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/com2us/hub/activity/ActivityAccountEditUsername;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/activity/HubException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v0

    :cond_1
    const/4 v1, 0x2

    aget-object v1, p1, v1

    invoke-static {v1}, Lcom/com2us/hub/activity/HubException;->getErrorCodeWithPassword(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "00000"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    new-instance v0, Lcom/com2us/hub/activity/HubException;

    invoke-direct {v0, v1}, Lcom/com2us/hub/activity/HubException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    new-instance v1, Lcom/com2us/hub/rosemary/RosemaryWSAccount;

    invoke-direct {v1}, Lcom/com2us/hub/rosemary/RosemaryWSAccount;-><init>()V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v2

    const-string v3, "1"

    const/4 v4, 0x0

    aget-object v4, p1, v4

    const/4 v5, 0x2

    aget-object v5, p1, v5

    invoke-virtual {v5}, Ljava/lang/String;->getBytes()[B

    move-result-object v5

    invoke-static {v5}, Lcom/com2us/hub/util/Util;->getMD5Hash([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/com2us/hub/rosemary/RosemaryWSAccount;->setAccountInfoModify(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object v1

    const-string v3, "result"

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const-string v0, "result"

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :cond_3
    :goto_1
    const-string v3, "100"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    const/4 v1, 0x0

    aget-object v1, p1, v1

    iput-object v1, v2, Lcom/com2us/hub/api/resource/CurrentUser;->email:Ljava/lang/String;

    goto :goto_0

    :cond_4
    const-string v3, "errorcode"

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    const-string v3, "errormsg"

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v0, "errorcode"

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, " : "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v0, "errormsg"

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_5
    const-string v2, "resultmsg"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    new-instance v2, Lcom/com2us/hub/activity/HubException;

    const-string v3, "99999"

    const-string v0, "resultmsg"

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "|"

    invoke-static {v0, v1}, Lcom/com2us/hub/util/Util;->stringToArrayListByToken(Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {v2, v3, v0}, Lcom/com2us/hub/activity/HubException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v2

    :cond_6
    new-instance v1, Lcom/com2us/hub/activity/HubException;

    invoke-direct {v1, v0}, Lcom/com2us/hub/activity/HubException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_1
    .catch Lcom/com2us/hub/activity/HubException; {:try_start_1 .. :try_end_1} :catch_0
.end method

.method protected onCancelled()V
    .locals 2

    invoke-super {p0}, Landroid/os/AsyncTask;->onCancelled()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditUsername$AsyncTaskForAccountEdit;->a:Landroid/view/View;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/ActivityAccountEditUsername$AsyncTaskForAccountEdit;->onPostExecute(Ljava/lang/String;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/String;)V
    .locals 4

    const/4 v3, 0x1

    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    invoke-static {}, Lcom/com2us/hub/internal/UIAssistance;->dismissProgressDialog()V

    const-string v0, "100"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditUsername$AsyncTaskForAccountEdit;->a:Lcom/com2us/hub/activity/ActivityAccountEditUsername;

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityAccountEditUsername;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityAccountEditUsername$AsyncTaskForAccountEdit;->a:Lcom/com2us/hub/activity/ActivityAccountEditUsername;

    invoke-virtual {v1}, Lcom/com2us/hub/activity/ActivityAccountEditUsername;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getApplicationWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityAccountEditUsername$AsyncTaskForAccountEdit;->a:Lcom/com2us/hub/activity/ActivityAccountEditUsername;

    const-class v2, Lcom/com2us/hub/activity/ActivityMyInfoEdit;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x24000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/high16 v1, 0x20000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string v1, "refresh"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v1, "target"

    const-string v2, "email"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityAccountEditUsername$AsyncTaskForAccountEdit;->a:Lcom/com2us/hub/activity/ActivityAccountEditUsername;

    invoke-virtual {v1, v0}, Lcom/com2us/hub/activity/ActivityAccountEditUsername;->startActivity(Landroid/content/Intent;)V

    :goto_0
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditUsername$AsyncTaskForAccountEdit;->a:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setEnabled(Z)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditUsername$AsyncTaskForAccountEdit;->a:Lcom/com2us/hub/activity/ActivityAccountEditUsername;

    invoke-static {v0, p1}, Lcom/com2us/hub/internal/UIAssistance;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0
.end method

.method protected onPreExecute()V
    .locals 6

    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditUsername$AsyncTaskForAccountEdit;->a:Lcom/com2us/hub/activity/ActivityAccountEditUsername;

    const-string v1, ""

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityAccountEditUsername$AsyncTaskForAccountEdit;->a:Lcom/com2us/hub/activity/ActivityAccountEditUsername;

    invoke-virtual {v2}, Lcom/com2us/hub/activity/ActivityAccountEditUsername;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "R.string.HUB_NETWORK_LOADING"

    invoke-static {v3}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Landroid/app/ProgressDialog;->show(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZZLandroid/content/DialogInterface$OnCancelListener;)Landroid/app/ProgressDialog;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/internal/UIAssistance;->showProgressDialog(Landroid/app/ProgressDialog;)Landroid/app/ProgressDialog;

    return-void
.end method

.method protected varargs onProgressUpdate([Ljava/lang/Integer;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onProgressUpdate([Ljava/lang/Object;)V

    return-void
.end method

.method protected bridge varargs synthetic onProgressUpdate([Ljava/lang/Object;)V
    .locals 0

    check-cast p1, [Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/ActivityAccountEditUsername$AsyncTaskForAccountEdit;->onProgressUpdate([Ljava/lang/Integer;)V

    return-void
.end method
