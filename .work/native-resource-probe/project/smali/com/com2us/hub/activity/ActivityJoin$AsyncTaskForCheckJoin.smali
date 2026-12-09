.class public Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;
.super Landroid/os/AsyncTask;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/activity/ActivityJoin;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "AsyncTaskForCheckJoin"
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

    iput-object p1, p0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->a:Lcom/com2us/hub/activity/ActivityJoin;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->a:Landroid/view/View;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->a:[Ljava/lang/String;

    iput-object p2, p0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->a:Landroid/view/View;

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;)Lcom/com2us/hub/activity/ActivityJoin;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->a:Lcom/com2us/hub/activity/ActivityJoin;

    return-object v0
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->doInBackground([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/String;)[Ljava/lang/String;
    .locals 9

    const/4 v4, 0x3

    const/4 v3, 0x2

    const/4 v8, 0x0

    const/4 v7, 0x1

    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/String;

    const-string v0, "0"

    aput-object v0, v1, v8

    const-string v0, "0"

    aput-object v0, v1, v7

    const-string v0, "0"

    aput-object v0, v1, v3

    const-string v0, "0"

    aput-object v0, v1, v4

    iput-object p1, p0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->a:[Ljava/lang/String;

    const-string v0, ""

    aget-object v0, p1, v8

    aget-object v2, p1, v7

    aget-object v3, p1, v3

    aget-object v4, p1, v4

    :try_start_0
    invoke-static {v0}, Lcom/com2us/hub/activity/HubException;->getErrorCodeWithEmail(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "00000"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    new-instance v0, Lcom/com2us/hub/activity/HubException;

    invoke-direct {v0, v5}, Lcom/com2us/hub/activity/HubException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Lcom/com2us/hub/activity/HubException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/HubException;->getErrorCode()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v8

    invoke-virtual {v0}, Lcom/com2us/hub/activity/HubException;->getErrorMessage()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v7

    :goto_0
    return-object v1

    :cond_0
    :try_start_1
    invoke-static {v2}, Lcom/com2us/hub/activity/HubException;->getErrorCodeWithPassword(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "00000"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    new-instance v0, Lcom/com2us/hub/activity/HubException;

    invoke-direct {v0, v5}, Lcom/com2us/hub/activity/HubException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static {v3}, Lcom/com2us/hub/activity/HubException;->getErrorCodeWithUsername(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "00000"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    new-instance v0, Lcom/com2us/hub/activity/HubException;

    invoke-direct {v0, v5}, Lcom/com2us/hub/activity/HubException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v4}, Lcom/com2us/hub/activity/HubException;->getErrorCodeWithAge(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "00000"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    new-instance v0, Lcom/com2us/hub/activity/HubException;

    invoke-direct {v0, v4}, Lcom/com2us/hub/activity/HubException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    new-instance v0, Lcom/com2us/hub/activity/HubException;

    const-string v2, "99999"

    iget-object v3, p0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->a:Lcom/com2us/hub/activity/ActivityJoin;

    invoke-virtual {v3}, Lcom/com2us/hub/activity/ActivityJoin;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "R.string.HUB_ERRORMSG_JOIN_HUBID_EQUAL_PASSWORD"

    invoke-static {v4}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Lcom/com2us/hub/activity/HubException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v0

    :cond_4
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    new-instance v2, Lcom/com2us/hub/rosemary/RosemaryWSAuth;

    invoke-direct {v2}, Lcom/com2us/hub/rosemary/RosemaryWSAuth;-><init>()V

    invoke-virtual {v2, v0}, Lcom/com2us/hub/rosemary/RosemaryWSAuth;->getStatusExistEmail(Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object v4

    const-string v0, "result"

    invoke-virtual {v4, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "result"

    invoke-virtual {v4, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v5, "100"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    :cond_5
    const-string v0, "resultmsg"

    invoke-virtual {v4, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    new-instance v2, Lcom/com2us/hub/activity/HubException;

    const-string v3, "99999"

    const-string v0, "resultmsg"

    invoke-virtual {v4, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v4, "|"

    invoke-static {v0, v4}, Lcom/com2us/hub/util/Util;->stringToArrayListByToken(Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {v2, v3, v0}, Lcom/com2us/hub/activity/HubException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v2

    :cond_6
    const-string v0, "result"

    invoke-virtual {v4, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    new-instance v2, Lcom/com2us/hub/activity/HubException;

    const-string v0, "result"

    invoke-virtual {v4, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {v2, v0}, Lcom/com2us/hub/activity/HubException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_7
    new-instance v2, Lcom/com2us/hub/activity/HubException;

    const-string v3, "99999"

    const-string v0, "result"

    invoke-virtual {v4, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {v2, v3, v0}, Lcom/com2us/hub/activity/HubException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v2

    :cond_8
    invoke-virtual {v4}, Ljava/util/HashMap;->clear()V

    invoke-virtual {v2, v3}, Lcom/com2us/hub/rosemary/RosemaryWSAuth;->getStatusExistNickName(Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object v2

    const-string v0, "result"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string v0, "result"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v3, "100"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    :cond_9
    const-string v0, "resultmsg"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    new-instance v3, Lcom/com2us/hub/activity/HubException;

    const-string v4, "99999"

    const-string v0, "resultmsg"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v2, "|"

    invoke-static {v0, v2}, Lcom/com2us/hub/util/Util;->stringToArrayListByToken(Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {v3, v4, v0}, Lcom/com2us/hub/activity/HubException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v3

    :cond_a
    const-string v0, "result"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    new-instance v3, Lcom/com2us/hub/activity/HubException;

    const-string v0, "result"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {v3, v0}, Lcom/com2us/hub/activity/HubException;-><init>(Ljava/lang/String;)V

    throw v3

    :cond_b
    new-instance v3, Lcom/com2us/hub/activity/HubException;

    const-string v4, "99999"

    const-string v0, "result"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {v3, v4, v0}, Lcom/com2us/hub/activity/HubException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v3

    :cond_c
    const/4 v0, 0x0

    const-string v2, "00000"

    aput-object v2, v1, v0

    const/4 v0, 0x1

    const-string v2, "00000"

    aput-object v2, v1, v0
    :try_end_1
    .catch Lcom/com2us/hub/activity/HubException; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_0
.end method

.method protected onCancelled()V
    .locals 2

    invoke-super {p0}, Landroid/os/AsyncTask;->onCancelled()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->a:Landroid/view/View;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->onPostExecute([Ljava/lang/String;)V

    return-void
.end method

.method protected onPostExecute([Ljava/lang/String;)V
    .locals 6

    const/4 v1, 0x1

    const/4 v5, 0x0

    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    invoke-static {}, Lcom/com2us/hub/internal/UIAssistance;->dismissProgressDialog()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->a:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    aget-object v0, p1, v5

    aget-object v1, p1, v1

    const-string v2, "00000"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->a:Lcom/com2us/hub/activity/ActivityJoin;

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

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->a:Lcom/com2us/hub/activity/ActivityJoin;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityJoin;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/UIAssistance;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->a:Lcom/com2us/hub/activity/ActivityJoin;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityJoin;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const-string v1, "R.layout.hub_dialog_join_complete"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    const-string v0, "R.id.textView_policy_username"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const-string v1, "R.id.textView_policy_email"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->a:[Ljava/lang/String;

    const/4 v4, 0x2

    aget-object v3, v3, v4

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->a:[Ljava/lang/String;

    aget-object v0, v0, v5

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->a:Lcom/com2us/hub/activity/ActivityJoin;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->a:Lcom/com2us/hub/activity/ActivityJoin;

    const-string v3, "R.string.HUB_JOIN_MODAL_CONFIRM_SUBJECT"

    invoke-static {v3}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/com2us/hub/activity/ActivityJoin;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->a:Lcom/com2us/hub/activity/ActivityJoin;

    const-string v3, "R.string.HUB_JOIN_MODAL_CONFIRM_CANCEL"

    invoke-static {v3}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/com2us/hub/activity/ActivityJoin;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcom/com2us/hub/activity/dr;

    invoke-direct {v3, p0}, Lcom/com2us/hub/activity/dr;-><init>(Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;)V

    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->a:Lcom/com2us/hub/activity/ActivityJoin;

    const-string v3, "R.string.HUB_JOIN_MODAL_CONFIRM_CONFIRM"

    invoke-static {v3}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/com2us/hub/activity/ActivityJoin;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcom/com2us/hub/activity/ds;

    invoke-direct {v3, p0}, Lcom/com2us/hub/activity/ds;-><init>(Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;)V

    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto/16 :goto_0
.end method

.method protected onPreExecute()V
    .locals 6

    const/4 v3, 0x1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->a:Lcom/com2us/hub/activity/ActivityJoin;

    const-string v1, ""

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->a:Lcom/com2us/hub/activity/ActivityJoin;

    invoke-virtual {v2}, Lcom/com2us/hub/activity/ActivityJoin;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v4, "R.string.HUB_NETWORK_LOADING"

    invoke-static {v4}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v5, Lcom/com2us/hub/activity/dq;

    invoke-direct {v5, p0}, Lcom/com2us/hub/activity/dq;-><init>(Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;)V

    move v4, v3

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

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->onProgressUpdate([Ljava/lang/Integer;)V

    return-void
.end method
