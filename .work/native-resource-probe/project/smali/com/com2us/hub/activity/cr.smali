.class Lcom/com2us/hub/activity/cr;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestAction;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/cq;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/cq;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/cr;->a:Lcom/com2us/hub/activity/cq;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/cr;)Lcom/com2us/hub/activity/cq;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/cr;->a:Lcom/com2us/hub/activity/cq;

    return-object v0
.end method


# virtual methods
.method public onAlreadyAcceptBeforeCancel(Ljava/lang/String;Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/cr;->a:Lcom/com2us/hub/activity/cq;

    invoke-static {v0}, Lcom/com2us/hub/activity/cq;->a(Lcom/com2us/hub/activity/cq;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/cv;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/cv;-><init>(Lcom/com2us/hub/activity/cr;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onAlreadyCancelBeforeAccept(Ljava/lang/String;Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/cr;->a:Lcom/com2us/hub/activity/cq;

    invoke-static {v0}, Lcom/com2us/hub/activity/cq;->a(Lcom/com2us/hub/activity/cq;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/cu;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/cu;-><init>(Lcom/com2us/hub/activity/cr;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/cr;->a:Lcom/com2us/hub/activity/cq;

    invoke-static {v0}, Lcom/com2us/hub/activity/cq;->a(Lcom/com2us/hub/activity/cq;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/ct;

    invoke-direct {v1, p0, p3}, Lcom/com2us/hub/activity/ct;-><init>(Lcom/com2us/hub/activity/cr;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/String;Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;)V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/cr;->a:Lcom/com2us/hub/activity/cq;

    invoke-static {v0}, Lcom/com2us/hub/activity/cq;->a(Lcom/com2us/hub/activity/cq;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/cs;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/cs;-><init>(Lcom/com2us/hub/activity/cr;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
