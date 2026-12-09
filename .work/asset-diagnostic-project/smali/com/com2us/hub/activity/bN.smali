.class Lcom/com2us/hub/activity/bN;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestAction;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/bM;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/bM;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/bN;->a:Lcom/com2us/hub/activity/bM;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/bN;)Lcom/com2us/hub/activity/bM;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/bN;->a:Lcom/com2us/hub/activity/bM;

    return-object v0
.end method


# virtual methods
.method public onAlreadyAcceptBeforeCancel(Ljava/lang/String;Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/bN;->a:Lcom/com2us/hub/activity/bM;

    invoke-static {v0}, Lcom/com2us/hub/activity/bM;->a(Lcom/com2us/hub/activity/bM;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/bR;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/bR;-><init>(Lcom/com2us/hub/activity/bN;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onAlreadyCancelBeforeAccept(Ljava/lang/String;Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/bN;->a:Lcom/com2us/hub/activity/bM;

    invoke-static {v0}, Lcom/com2us/hub/activity/bM;->a(Lcom/com2us/hub/activity/bM;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/bQ;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/bQ;-><init>(Lcom/com2us/hub/activity/bN;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/bN;->a:Lcom/com2us/hub/activity/bM;

    invoke-static {v0}, Lcom/com2us/hub/activity/bM;->a(Lcom/com2us/hub/activity/bM;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/bP;

    invoke-direct {v1, p0, p3}, Lcom/com2us/hub/activity/bP;-><init>(Lcom/com2us/hub/activity/bN;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/String;Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;)V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/bN;->a:Lcom/com2us/hub/activity/bM;

    invoke-static {v0}, Lcom/com2us/hub/activity/bM;->a(Lcom/com2us/hub/activity/bM;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/bO;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/bO;-><init>(Lcom/com2us/hub/activity/bN;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
