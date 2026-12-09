.class Lcom/com2us/hub/activity/bJ;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/bH;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/bH;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/bJ;->a:Lcom/com2us/hub/activity/bH;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/activity/bJ;->a:Lcom/com2us/hub/activity/bH;

    invoke-static {v0}, Lcom/com2us/hub/activity/bH;->a(Lcom/com2us/hub/activity/bH;)Lcom/com2us/hub/activity/bG;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/bG;->a(Lcom/com2us/hub/activity/bG;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    iget-object v0, p0, Lcom/com2us/hub/activity/bJ;->a:Lcom/com2us/hub/activity/bH;

    invoke-static {v0}, Lcom/com2us/hub/activity/bH;->a(Lcom/com2us/hub/activity/bH;)Lcom/com2us/hub/activity/bG;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/bG;->a(Lcom/com2us/hub/activity/bG;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/bJ;->a:Lcom/com2us/hub/activity/bH;

    invoke-static {v1}, Lcom/com2us/hub/activity/bH;->a(Lcom/com2us/hub/activity/bH;)Lcom/com2us/hub/activity/bG;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/bG;->a(Lcom/com2us/hub/activity/bG;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v1

    const-string v2, "R.string.HUB_FRIENDS_INFO_PROFILE_REQUEST_FRIEND_FAIL"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/UIAssistance;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method
