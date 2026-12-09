.class public Lcom/com2us/hub/activity/ActivityJoinAdditional$AsyncTaskForJoinAddinfo;
.super Landroid/os/AsyncTask;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/activity/ActivityJoinAdditional;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "AsyncTaskForJoinAddinfo"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Ljava/lang/String;",
        "Ljava/lang/Integer;",
        "[",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field a:Landroid/view/View;

.field final synthetic a:Lcom/com2us/hub/activity/ActivityJoinAdditional;

.field a:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/com2us/hub/activity/ActivityJoinAdditional;Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x0

    iput-object p1, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional$AsyncTaskForJoinAddinfo;->a:Lcom/com2us/hub/activity/ActivityJoinAdditional;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional$AsyncTaskForJoinAddinfo;->a:Landroid/view/View;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional$AsyncTaskForJoinAddinfo;->a:[Ljava/lang/String;

    iput-object p2, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional$AsyncTaskForJoinAddinfo;->a:Landroid/view/View;

    return-void
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/ActivityJoinAdditional$AsyncTaskForJoinAddinfo;->doInBackground([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/String;)[Ljava/lang/String;
    .locals 12

    const/4 v11, 0x6

    const/4 v7, 0x5

    const/4 v2, 0x4

    const/4 v10, 0x0

    const/4 v9, 0x1

    const/16 v0, 0x8

    new-array v8, v0, [Ljava/lang/String;

    const-string v0, "0"

    aput-object v0, v8, v10

    const-string v0, "0"

    aput-object v0, v8, v9

    const/4 v0, 0x2

    const-string v1, "0"

    aput-object v1, v8, v0

    const/4 v0, 0x3

    const-string v1, "0"

    aput-object v1, v8, v0

    const-string v0, "0"

    aput-object v0, v8, v2

    const-string v0, "0"

    aput-object v0, v8, v7

    const-string v0, "0"

    aput-object v0, v8, v11

    const/4 v0, 0x7

    const-string v1, "0"

    aput-object v1, v8, v0

    iput-object p1, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional$AsyncTaskForJoinAddinfo;->a:[Ljava/lang/String;

    const-string v0, ""

    aget-object v4, p1, v2

    aget-object v6, p1, v7

    aget-object v3, p1, v11

    const/4 v0, 0x7

    aget-object v5, p1, v0

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional$AsyncTaskForJoinAddinfo;->a:Lcom/com2us/hub/activity/ActivityJoinAdditional;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a(Lcom/com2us/hub/activity/ActivityJoinAdditional;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    aget-object v1, p1, v2

    iput-object v1, v0, Lcom/com2us/hub/api/resource/User;->gender:Ljava/lang/String;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional$AsyncTaskForJoinAddinfo;->a:Lcom/com2us/hub/activity/ActivityJoinAdditional;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a(Lcom/com2us/hub/activity/ActivityJoinAdditional;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    aget-object v1, p1, v7

    iput-object v1, v0, Lcom/com2us/hub/api/resource/User;->countryCode:Ljava/lang/String;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional$AsyncTaskForJoinAddinfo;->a:Lcom/com2us/hub/activity/ActivityJoinAdditional;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a(Lcom/com2us/hub/activity/ActivityJoinAdditional;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    aget-object v1, p1, v11

    iput-object v1, v0, Lcom/com2us/hub/api/resource/User;->birthday:Ljava/lang/String;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional$AsyncTaskForJoinAddinfo;->a:Lcom/com2us/hub/activity/ActivityJoinAdditional;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a(Lcom/com2us/hub/activity/ActivityJoinAdditional;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    const/4 v1, 0x7

    aget-object v1, p1, v1

    iput-object v1, v0, Lcom/com2us/hub/api/resource/User;->phonenumber:Ljava/lang/String;

    :try_start_0
    invoke-static {v4}, Lcom/com2us/hub/activity/HubException;->getErrorCodeWithGender(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "00000"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    new-instance v1, Lcom/com2us/hub/activity/HubException;

    invoke-direct {v1, v0}, Lcom/com2us/hub/activity/HubException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_0
    .catch Lcom/com2us/hub/activity/HubException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/HubException;->getErrorCode()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v8, v10

    invoke-virtual {v0}, Lcom/com2us/hub/activity/HubException;->getErrorMessage()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v8, v9

    :cond_0
    :goto_0
    return-object v8

    :cond_1
    :try_start_1
    invoke-static {v5}, Lcom/com2us/hub/activity/HubException;->getErrorCodeWithPhonenumber(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "00000"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    new-instance v1, Lcom/com2us/hub/activity/HubException;

    invoke-direct {v1, v0}, Lcom/com2us/hub/activity/HubException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_2
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryWSAuth;

    invoke-direct {v0}, Lcom/com2us/hub/rosemary/RosemaryWSAuth;-><init>()V

    const/4 v1, 0x2

    aget-object v1, p1, v1

    const/4 v2, 0x1

    aget-object v2, p1, v2

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-static {v2}, Lcom/com2us/hub/util/Util;->getMD5Hash([B)Ljava/lang/String;

    move-result-object v2

    const-string v7, "0"

    invoke-virtual/range {v0 .. v7}, Lcom/com2us/hub/rosemary/RosemaryWSAuth;->setJoinAddInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object v1

    const-string v0, "result"

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "result"

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v2, "210"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Lcom/com2us/hub/activity/HubException;

    const-string v1, "210"

    const-string v2, "Error"

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/activity/HubException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v0

    :cond_3
    const-string v0, "result"

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v2, "200"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance v0, Lcom/com2us/hub/activity/HubException;

    const-string v1, "200"

    const-string v2, "Error"

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/activity/HubException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v0

    :cond_4
    const-string v0, "result"

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "100"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    const-string v1, "00000"

    aput-object v1, v8, v0

    const/4 v0, 0x1

    const-string v1, "00000"

    aput-object v1, v8, v0
    :try_end_1
    .catch Lcom/com2us/hub/activity/HubException; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_0
.end method

.method protected onCancelled()V
    .locals 2

    invoke-super {p0}, Landroid/os/AsyncTask;->onCancelled()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional$AsyncTaskForJoinAddinfo;->a:Landroid/view/View;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/ActivityJoinAdditional$AsyncTaskForJoinAddinfo;->onPostExecute([Ljava/lang/String;)V

    return-void
.end method

.method protected onPostExecute([Ljava/lang/String;)V
    .locals 4

    const/4 v3, 0x1

    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    invoke-static {}, Lcom/com2us/hub/internal/UIAssistance;->dismissProgressDialog()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional$AsyncTaskForJoinAddinfo;->a:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setEnabled(Z)V

    const/4 v0, 0x0

    aget-object v0, p1, v0

    aget-object v1, p1, v3

    const-string v2, "00000"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional$AsyncTaskForJoinAddinfo;->a:Lcom/com2us/hub/activity/ActivityJoinAdditional;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/UIAssistance;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void

    :cond_0
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional$AsyncTaskForJoinAddinfo;->a:Lcom/com2us/hub/activity/ActivityJoinAdditional;

    const-class v2, Lcom/com2us/hub/activity/ActivityLogin;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x20000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    sput-boolean v3, Lcom/com2us/hub/activity/HubConstant;->isForwardingActivityLogin:Z

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional$AsyncTaskForJoinAddinfo;->a:Lcom/com2us/hub/activity/ActivityJoinAdditional;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a(Lcom/com2us/hub/activity/ActivityJoinAdditional;)V

    goto :goto_0
.end method

.method protected onPreExecute()V
    .locals 6

    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional$AsyncTaskForJoinAddinfo;->a:Lcom/com2us/hub/activity/ActivityJoinAdditional;

    const-string v1, ""

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityJoinAdditional$AsyncTaskForJoinAddinfo;->a:Lcom/com2us/hub/activity/ActivityJoinAdditional;

    invoke-virtual {v2}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->getResources()Landroid/content/res/Resources;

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

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/ActivityJoinAdditional$AsyncTaskForJoinAddinfo;->onProgressUpdate([Ljava/lang/Integer;)V

    return-void
.end method
