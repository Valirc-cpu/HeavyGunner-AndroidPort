.class Lcom/com2us/hub/activity/fE;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;

.field private final synthetic a:Lcom/com2us/hub/api/resource/User;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;Lcom/com2us/hub/api/resource/User;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/fE;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;

    iput-object p2, p0, Lcom/com2us/hub/activity/fE;->a:Lcom/com2us/hub/api/resource/User;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    const-string v0, "mj"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invite : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/com2us/hub/activity/fE;->a:Lcom/com2us/hub/api/resource/User;

    iget-object v2, v2, Lcom/com2us/hub/api/resource/User;->email:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getMainActivity()Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/fE;->a:Lcom/com2us/hub/api/resource/User;

    iget-object v1, v1, Lcom/com2us/hub/api/resource/User;->email:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/com2us/hub/api/ui/Dashboard;->startInviteFriendsPage(Landroid/app/Activity;Ljava/lang/String;)Z

    return-void
.end method
