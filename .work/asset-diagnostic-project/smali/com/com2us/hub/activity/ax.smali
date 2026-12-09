.class Lcom/com2us/hub/activity/ax;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/aw;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/aw;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ax;->a:Lcom/com2us/hub/activity/aw;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/activity/ax;->a:Lcom/com2us/hub/activity/aw;

    invoke-static {v0}, Lcom/com2us/hub/activity/aw;->a(Lcom/com2us/hub/activity/aw;)Lcom/com2us/hub/activity/ActivityFriendsEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsEx;->a(Lcom/com2us/hub/activity/ActivityFriendsEx;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    :try_start_1
    iget-object v0, p0, Lcom/com2us/hub/activity/ax;->a:Lcom/com2us/hub/activity/aw;

    invoke-static {v0}, Lcom/com2us/hub/activity/aw;->a(Lcom/com2us/hub/activity/aw;)Lcom/com2us/hub/activity/ActivityFriendsEx;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityFriendsEx;->finish()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    goto :goto_0
.end method
