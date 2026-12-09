.class Lcom/com2us/hub/activity/bg;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestAction;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityFriendsEx;

.field private final synthetic a:Ljava/lang/Integer;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityFriendsEx;Ljava/lang/Integer;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/bg;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    iput-object p2, p0, Lcom/com2us/hub/activity/bg;->a:Ljava/lang/Integer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/bg;)Lcom/com2us/hub/activity/ActivityFriendsEx;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/bg;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    return-object v0
.end method


# virtual methods
.method public onAlreadyAcceptBeforeCancel(Ljava/lang/String;Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onAlreadyCancelBeforeAccept(Ljava/lang/String;Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/com2us/hub/activity/bg;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    new-instance v1, Lcom/com2us/hub/activity/bj;

    iget-object v2, p0, Lcom/com2us/hub/activity/bg;->a:Ljava/lang/Integer;

    invoke-direct {v1, p0, p4, v2}, Lcom/com2us/hub/activity/bj;-><init>(Lcom/com2us/hub/activity/bg;Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsEx;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/com2us/hub/activity/bg;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    new-instance v1, Lcom/com2us/hub/activity/bi;

    iget-object v2, p0, Lcom/com2us/hub/activity/bg;->a:Ljava/lang/Integer;

    invoke-direct {v1, p0, p3, v2}, Lcom/com2us/hub/activity/bi;-><init>(Lcom/com2us/hub/activity/bg;Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsEx;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/String;Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;)V
    .locals 3

    iget-object v0, p0, Lcom/com2us/hub/activity/bg;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    new-instance v1, Lcom/com2us/hub/activity/bh;

    iget-object v2, p0, Lcom/com2us/hub/activity/bg;->a:Ljava/lang/Integer;

    invoke-direct {v1, p0, v2}, Lcom/com2us/hub/activity/bh;-><init>(Lcom/com2us/hub/activity/bg;Ljava/lang/Integer;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsEx;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
