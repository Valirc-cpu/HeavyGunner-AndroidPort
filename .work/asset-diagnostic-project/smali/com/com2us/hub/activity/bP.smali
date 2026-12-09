.class Lcom/com2us/hub/activity/bP;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/bN;

.field private final synthetic a:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/bN;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/bP;->a:Lcom/com2us/hub/activity/bN;

    iput-object p2, p0, Lcom/com2us/hub/activity/bP;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/activity/bP;->a:Lcom/com2us/hub/activity/bN;

    invoke-static {v0}, Lcom/com2us/hub/activity/bN;->a(Lcom/com2us/hub/activity/bN;)Lcom/com2us/hub/activity/bM;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/bM;->a(Lcom/com2us/hub/activity/bM;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    iget-object v0, p0, Lcom/com2us/hub/activity/bP;->a:Lcom/com2us/hub/activity/bN;

    invoke-static {v0}, Lcom/com2us/hub/activity/bN;->a(Lcom/com2us/hub/activity/bN;)Lcom/com2us/hub/activity/bM;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/bM;->a(Lcom/com2us/hub/activity/bM;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/bP;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/UIAssistance;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method
