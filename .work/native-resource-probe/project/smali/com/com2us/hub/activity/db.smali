.class Lcom/com2us/hub/activity/db;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/db;->a:Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/com2us/hub/activity/db;->a:Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;->a(Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;)Lcom/com2us/hub/activity/ActivityGames;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityGames;->getApplication()Landroid/app/Application;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/db;->a:Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;->a(Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;)Lcom/com2us/hub/activity/ActivityGames;

    move-result-object v1

    const-string v2, "R.string.HUB_ERRORMSG_NETWORK_OFFLINE"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/ActivityGames;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/UIAssistance;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
