.class public Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForJoin;
.super Landroid/os/AsyncTask;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/activity/ActivityJoin;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "AsyncTaskForJoin"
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

.field final synthetic a:Lcom/com2us/hub/activity/ActivityJoin;

.field a:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/com2us/hub/activity/ActivityJoin;Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x0

    iput-object p1, p0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForJoin;->a:Lcom/com2us/hub/activity/ActivityJoin;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForJoin;->a:Landroid/view/View;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForJoin;->a:[Ljava/lang/String;

    iput-object p2, p0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForJoin;->a:Landroid/view/View;

    return-void
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForJoin;->doInBackground([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/String;)[Ljava/lang/String;
    .locals 11

    const/4 v4, 0x3

    const/4 v3, 0x2

    const/4 v10, 0x1

    const/4 v9, 0x0

    const/4 v0, 0x4

    new-array v2, v0, [Ljava/lang/String;

    const-string v0, "0"

    aput-object v0, v2, v9

    const-string v0, "0"

    aput-object v0, v2, v10

    const-string v0, "0"

    aput-object v0, v2, v3

    const-string v0, "0"

    aput-object v0, v2, v4

    iput-object p1, p0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForJoin;->a:[Ljava/lang/String;

    const-string v0, ""

    aget-object v0, p1, v9

    aget-object v1, p1, v10

    aget-object v3, p1, v3

    aget-object v4, p1, v4

    :try_start_0
    invoke-static {v0}, Lcom/com2us/hub/activity/HubException;->getErrorCodeWithEmail(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "00000"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    new-instance v0, Lcom/com2us/hub/activity/HubException;

    invoke-direct {v0, v5}, Lcom/com2us/hub/activity/HubException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Lcom/com2us/hub/activity/HubException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/HubException;->getErrorCode()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v2, v9

    invoke-virtual {v0}, Lcom/com2us/hub/activity/HubException;->getErrorMessage()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v10

    :cond_0
    :goto_0
    return-object v2

    :cond_1
    :try_start_1
    invoke-static {v1}, Lcom/com2us/hub/activity/HubException;->getErrorCodeWithPassword(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "00000"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    new-instance v0, Lcom/com2us/hub/activity/HubException;

    invoke-direct {v0, v5}, Lcom/com2us/hub/activity/HubException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v3}, Lcom/com2us/hub/activity/HubException;->getErrorCodeWithUsername(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "00000"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    new-instance v0, Lcom/com2us/hub/activity/HubException;

    invoke-direct {v0, v5}, Lcom/com2us/hub/activity/HubException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    invoke-static {v4}, Lcom/com2us/hub/activity/HubException;->getErrorCodeWithAge(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "00000"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    new-instance v0, Lcom/com2us/hub/activity/HubException;

    invoke-direct {v0, v4}, Lcom/com2us/hub/activity/HubException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4
    new-instance v4, Lcom/com2us/hub/rosemary/RosemaryWSAuth;

    invoke-direct {v4}, Lcom/com2us/hub/rosemary/RosemaryWSAuth;-><init>()V

    const/4 v5, 0x2

    aget-object v5, p1, v5

    const/4 v6, 0x0

    aget-object v6, p1, v6

    const/4 v7, 0x1

    aget-object v7, p1, v7

    invoke-virtual {v7}, Ljava/lang/String;->getBytes()[B

    move-result-object v7

    invoke-static {v7}, Lcom/com2us/hub/util/Util;->getMD5Hash([B)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x3

    aget-object v8, p1, v8

    invoke-virtual {v4, v5, v6, v7, v8}, Lcom/com2us/hub/rosemary/RosemaryWSAuth;->setJoin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object v4

    const-string v5, "result"

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    const-string v0, "99999"

    const-string v1, ""

    const-string v3, "type"

    invoke-virtual {v4, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    const-string v3, "type"

    invoke-virtual {v4, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    const-string v5, "error"

    invoke-virtual {v3, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    const-string v0, "errorcode"

    invoke-virtual {v4, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "errormsg"

    invoke-virtual {v4, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    :cond_5
    new-instance v3, Lcom/com2us/hub/activity/HubException;

    invoke-direct {v3, v0, v1}, Lcom/com2us/hub/activity/HubException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v3

    :cond_6
    const-string v5, "result"

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    const-string v6, "220"

    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7

    const-string v0, "errorcode"

    invoke-virtual {v4, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    const-string v1, "errormsg"

    invoke-virtual {v4, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    new-instance v3, Lcom/com2us/hub/activity/HubException;

    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v4, "|"

    invoke-static {v1, v4}, Lcom/com2us/hub/util/Util;->stringToArrayListByToken(Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-direct {v3, v0, v1}, Lcom/com2us/hub/activity/HubException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v3

    :cond_7
    const-string v5, "result"

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8

    const-string v5, "resultmsg"

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8

    const-string v5, "result"

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    const-string v6, "210"

    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8

    const-string v0, "resultmsg"

    invoke-virtual {v4, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "|"

    invoke-static {v0, v1}, Lcom/com2us/hub/util/Util;->stringToArrayListByToken(Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v3, 0x0

    const-string v1, "result"

    invoke-virtual {v4, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    aput-object v1, v2, v3

    const/4 v1, 0x1

    aput-object v0, v2, v1

    goto/16 :goto_0

    :cond_8
    const-string v5, "result"

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    const-string v6, "110"

    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9

    const/4 v0, 0x0

    const-string v1, "00000"

    aput-object v1, v2, v0

    const/4 v0, 0x1

    const-string v1, "Server Error"

    aput-object v1, v2, v0

    goto/16 :goto_0

    :cond_9
    const-string v5, "result"

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    const-string v5, "100"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x0

    const-string v5, "00000"

    aput-object v5, v2, v4

    const/4 v4, 0x1

    const-string v5, "00000"

    aput-object v5, v2, v4

    iget-object v4, p0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForJoin;->a:Lcom/com2us/hub/activity/ActivityJoin;

    invoke-virtual {v4}, Lcom/com2us/hub/activity/ActivityJoin;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/String;

    const/4 v6, 0x0

    sget-object v7, Lcom/com2us/hub/api/resource/LocalStorage;->KEY_JOIN_TMP_USERNAME:Ljava/lang/String;

    aput-object v7, v5, v6

    invoke-static {v4, v5}, Lcom/com2us/hub/api/resource/LocalStorage;->removeDataValueWithKey(Landroid/content/Context;[Ljava/lang/String;)Z

    iget-object v4, p0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForJoin;->a:Lcom/com2us/hub/activity/ActivityJoin;

    invoke-virtual {v4}, Lcom/com2us/hub/activity/ActivityJoin;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    sget-object v5, Lcom/com2us/hub/api/resource/LocalStorage;->KEY_LAST_LOGIN_ID:Ljava/lang/String;

    invoke-static {v4, v5, v3}, Lcom/com2us/hub/api/resource/LocalStorage;->setDataValueWithKey(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    invoke-static {v1}, Lcom/com2us/hub/activity/HubConstant;->setJoinTempPassword(Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v0}, Lcom/com2us/hub/activity/HubConstant;->setJoinTempEmail(Ljava/lang/String;)V

    invoke-static {v3}, Lcom/com2us/hub/activity/HubConstant;->setJoinTempUsername(Ljava/lang/String;)V

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_LoginRegisterComplete:Lcom/com2us/hub/api/CSHubType$HubEventType;

    invoke-static {v0}, Lcom/com2us/hub/activity/HubConstant;->postHandlerForEventCallback(Lcom/com2us/hub/api/CSHubType$HubEventType;)V

    const/4 v0, 0x0

    aget-object v0, p1, v0

    invoke-static {v0}, Lcom/com2us/hub/api/CSHub;->setLastLoginID(Ljava/lang/String;)Z
    :try_end_1
    .catch Lcom/com2us/hub/activity/HubException; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_0
.end method

.method protected onCancelled()V
    .locals 0

    invoke-super {p0}, Landroid/os/AsyncTask;->onCancelled()V

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForJoin;->onPostExecute([Ljava/lang/String;)V

    return-void
.end method

.method protected onPostExecute([Ljava/lang/String;)V
    .locals 4

    const/4 v1, 0x1

    const/4 v3, 0x0

    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    invoke-static {}, Lcom/com2us/hub/internal/UIAssistance;->dismissProgressDialog()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForJoin;->a:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    aget-object v0, p1, v3

    aget-object v1, p1, v1

    const-string v2, "00000"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForJoin;->a:Lcom/com2us/hub/activity/ActivityJoin;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityJoin;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/UIAssistance;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void

    :cond_0
    const-string v0, "00000"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForJoin;->a:Lcom/com2us/hub/activity/ActivityJoin;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityJoin;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/UIAssistance;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForJoin;->a:Lcom/com2us/hub/activity/ActivityJoin;

    const-class v2, Lcom/com2us/hub/activity/ActivityJoinAdditional;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "joinInfo"

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForJoin;->a:[Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForJoin;->a:Lcom/com2us/hub/activity/ActivityJoin;

    invoke-virtual {v1, v0, v3}, Lcom/com2us/hub/activity/ActivityJoin;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0
.end method

.method protected onPreExecute()V
    .locals 6

    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForJoin;->a:Lcom/com2us/hub/activity/ActivityJoin;

    const-string v1, ""

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForJoin;->a:Lcom/com2us/hub/activity/ActivityJoin;

    invoke-virtual {v2}, Lcom/com2us/hub/activity/ActivityJoin;->getResources()Landroid/content/res/Resources;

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

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForJoin;->onProgressUpdate([Ljava/lang/Integer;)V

    return-void
.end method
