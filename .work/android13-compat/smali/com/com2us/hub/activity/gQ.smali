.class Lcom/com2us/hub/activity/gQ;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/gP;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/gP;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/gQ;->a:Lcom/com2us/hub/activity/gP;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    invoke-static {}, Lcom/com2us/hub/internal/UIAssistance;->dismissProgressDialog()V

    iget-object v0, p0, Lcom/com2us/hub/activity/gQ;->a:Lcom/com2us/hub/activity/gP;

    invoke-static {v0}, Lcom/com2us/hub/activity/gP;->a(Lcom/com2us/hub/activity/gP;)Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/gQ;->a:Lcom/com2us/hub/activity/gP;

    invoke-static {v1}, Lcom/com2us/hub/activity/gP;->a(Lcom/com2us/hub/activity/gP;)Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;

    move-result-object v1

    const-string v2, "R.string.HUB_FRIENDS_INFO_UPDATE_SUCCESS"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/UIAssistance;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
