.class Lcom/com2us/hub/activity/aF;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestAction;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityFriendsEx;

.field private final synthetic a:Ljava/lang/Integer;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityFriendsEx;Ljava/lang/Integer;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/aF;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    iput-object p2, p0, Lcom/com2us/hub/activity/aF;->a:Ljava/lang/Integer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/aF;)Lcom/com2us/hub/activity/ActivityFriendsEx;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/aF;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    return-object v0
.end method


# virtual methods
.method public onAlreadyAcceptBeforeCancel(Ljava/lang/String;Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onAlreadyCancelBeforeAccept(Ljava/lang/String;Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/com2us/hub/activity/aF;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    new-instance v1, Lcom/com2us/hub/activity/aI;

    iget-object v2, p0, Lcom/com2us/hub/activity/aF;->a:Ljava/lang/Integer;

    invoke-direct {v1, p0, p4, v2}, Lcom/com2us/hub/activity/aI;-><init>(Lcom/com2us/hub/activity/aF;Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsEx;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/com2us/hub/activity/aF;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    new-instance v1, Lcom/com2us/hub/activity/aH;

    iget-object v2, p0, Lcom/com2us/hub/activity/aF;->a:Ljava/lang/Integer;

    invoke-direct {v1, p0, p3, v2}, Lcom/com2us/hub/activity/aH;-><init>(Lcom/com2us/hub/activity/aF;Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsEx;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/String;Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;)V
    .locals 3

    iget-object v0, p0, Lcom/com2us/hub/activity/aF;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    new-instance v1, Lcom/com2us/hub/activity/aG;

    iget-object v2, p0, Lcom/com2us/hub/activity/aF;->a:Ljava/lang/Integer;

    invoke-direct {v1, p0, v2}, Lcom/com2us/hub/activity/aG;-><init>(Lcom/com2us/hub/activity/aF;Ljava/lang/Integer;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsEx;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
