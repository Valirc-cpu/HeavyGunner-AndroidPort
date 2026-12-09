.class public Lcom/com2us/hub/activity/ActivityGames$AsyncDataOnline;
.super Landroid/os/AsyncTask;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/activity/ActivityGames;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "AsyncDataOnline"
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
.field final synthetic a:Lcom/com2us/hub/activity/ActivityGames;


# direct methods
.method public constructor <init>(Lcom/com2us/hub/activity/ActivityGames;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOnline;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOnline;->doInBackground([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/String;)[Ljava/lang/String;
    .locals 7

    const/4 v6, 0x0

    const-string v0, "mj"

    const-string v1, "AsyncDataOnline Start"

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryWSMoregames;

    invoke-direct {v0}, Lcom/com2us/hub/rosemary/RosemaryWSMoregames;-><init>()V

    invoke-static {}, Lcom/com2us/hub/rosemary/RosemarySharedData;->getRosemarySharedData()Lcom/com2us/hub/rosemary/RosemarySharedData;

    move-result-object v1

    iget-object v1, v1, Lcom/com2us/hub/rosemary/RosemarySharedData;->appid:Ljava/lang/String;

    const-string v2, "NOT"

    invoke-virtual {v0, v1, v2}, Lcom/com2us/hub/rosemary/RosemaryWSMoregames;->getFeaturedInfoWithAppID(Ljava/lang/String;Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object v2

    const-string v0, "result"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string v1, "offline"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "timeout"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "unknownhost"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const-string v0, "mj"

    const-string v1, "setting up offline"

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOnline;->cancel(Z)Z

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOnline;->a:Lcom/com2us/hub/activity/ActivityGames;

    new-instance v1, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOnline;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-direct {v1, v2}, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;-><init>(Lcom/com2us/hub/activity/ActivityGames;)V

    invoke-static {v0, v1}, Lcom/com2us/hub/activity/ActivityGames;->a(Lcom/com2us/hub/activity/ActivityGames;Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOnline;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityGames;->a(Lcom/com2us/hub/activity/ActivityGames;)Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :goto_0
    return-object v6

    :cond_1
    const-string v0, "games"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    const-string v1, "mj"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "listdata size is "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "largelist"

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    const-string v1, "smalllist"

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    const-string v3, "gamelist"

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    const-string v3, "mj"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "gamelist size is "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOnline;->a:Lcom/com2us/hub/activity/ActivityGames;

    new-instance v4, Lcom/com2us/hub/activity/hc;

    invoke-direct {v4, v1, v2, v0}, Lcom/com2us/hub/activity/hc;-><init>(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    invoke-static {v3, v4}, Lcom/com2us/hub/activity/ActivityGames;->a(Lcom/com2us/hub/activity/ActivityGames;Lcom/com2us/hub/activity/hc;)V

    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd HH:mm:ss"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    const-string v1, "gmt"

    invoke-static {v1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOnline;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityGames;->a(Lcom/com2us/hub/activity/ActivityGames;)Lcom/com2us/hub/activity/hc;

    move-result-object v1

    new-instance v2, Ljava/lang/String;

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    iput-object v2, v1, Lcom/com2us/hub/activity/hc;->a:Ljava/lang/String;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOnline;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityGames;->a(Lcom/com2us/hub/activity/ActivityGames;)Lcom/com2us/hub/activity/hc;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOnline;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-virtual {v1}, Lcom/com2us/hub/activity/ActivityGames;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/hc;->a(Landroid/content/Context;)Z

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

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOnline;->onPostExecute([Ljava/lang/String;)V

    return-void
.end method

.method protected onPostExecute([Ljava/lang/String;)V
    .locals 1

    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    invoke-static {}, Lcom/com2us/hub/internal/UIAssistance;->dismissProgressDialog()V

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOnline;->isCancelled()Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOnline;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityGames;->updateMoreGamesView()V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method protected onPreExecute()V
    .locals 6

    const/4 v3, 0x1

    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOnline;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityGames;->getParent()Landroid/app/Activity;

    move-result-object v0

    const-string v1, ""

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOnline;->a:Lcom/com2us/hub/activity/ActivityGames;

    const-string v4, "R.string.HUB_NETWORK_LOADING"

    invoke-static {v4}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/com2us/hub/activity/ActivityGames;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v5, Lcom/com2us/hub/activity/dc;

    invoke-direct {v5, p0}, Lcom/com2us/hub/activity/dc;-><init>(Lcom/com2us/hub/activity/ActivityGames$AsyncDataOnline;)V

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

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOnline;->onProgressUpdate([Ljava/lang/Integer;)V

    return-void
.end method
