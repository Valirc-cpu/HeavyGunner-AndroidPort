.class public Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;
.super Landroid/os/AsyncTask;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/activity/ActivityGames;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "AsyncDataOffline"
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

    iput-object p1, p0, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;)Lcom/com2us/hub/activity/ActivityGames;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;->a:Lcom/com2us/hub/activity/ActivityGames;

    return-object v0
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;->doInBackground([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/String;)[Ljava/lang/String;
    .locals 3

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;->a:Lcom/com2us/hub/activity/ActivityGames;

    new-instance v1, Lcom/com2us/hub/activity/hc;

    invoke-direct {v1, v2, v2, v2}, Lcom/com2us/hub/activity/hc;-><init>(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    invoke-static {v0, v1}, Lcom/com2us/hub/activity/ActivityGames;->a(Lcom/com2us/hub/activity/ActivityGames;Lcom/com2us/hub/activity/hc;)V

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityGames;->a(Lcom/com2us/hub/activity/ActivityGames;)Lcom/com2us/hub/activity/hc;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-virtual {v1}, Lcom/com2us/hub/activity/ActivityGames;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/hc;->b(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;->a:Lcom/com2us/hub/activity/ActivityGames;

    new-instance v1, Lcom/com2us/hub/activity/db;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/db;-><init>(Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityGames;->runOnUiThread(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityGames;->clearGamesListData()Z

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;->cancel(Z)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    return-object v2

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method protected onCancelled()V
    .locals 0

    invoke-super {p0}, Landroid/os/AsyncTask;->onCancelled()V

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;->onPostExecute([Ljava/lang/String;)V

    return-void
.end method

.method protected onPostExecute([Ljava/lang/String;)V
    .locals 1

    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    invoke-static {}, Lcom/com2us/hub/internal/UIAssistance;->dismissProgressDialog()V

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;->isCancelled()Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityGames;->updateMoreGamesView()V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method protected onPreExecute()V
    .locals 0

    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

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

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;->onProgressUpdate([Ljava/lang/Integer;)V

    return-void
.end method
