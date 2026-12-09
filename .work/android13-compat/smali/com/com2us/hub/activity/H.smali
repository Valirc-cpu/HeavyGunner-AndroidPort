.class Lcom/com2us/hub/activity/H;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/G;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/G;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/H;->a:Lcom/com2us/hub/activity/G;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/H;->a:Lcom/com2us/hub/activity/G;

    invoke-static {v0}, Lcom/com2us/hub/activity/G;->a(Lcom/com2us/hub/activity/G;)Lcom/com2us/hub/activity/ActivityFriends;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriends;->a(Lcom/com2us/hub/activity/ActivityFriends;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    iget-object v0, p0, Lcom/com2us/hub/activity/H;->a:Lcom/com2us/hub/activity/G;

    invoke-static {v0}, Lcom/com2us/hub/activity/G;->a(Lcom/com2us/hub/activity/G;)Lcom/com2us/hub/activity/ActivityFriends;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriends;->a(Lcom/com2us/hub/activity/ActivityFriends;)V

    return-void
.end method
