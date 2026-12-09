.class Lcom/com2us/hub/activity/ba;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequest;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityFriendsEx;

.field private final synthetic a:Lcom/com2us/hub/api/resource/User;

.field private final synthetic a:Ljava/lang/Integer;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityFriendsEx;Lcom/com2us/hub/api/resource/User;Ljava/lang/Integer;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ba;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    iput-object p2, p0, Lcom/com2us/hub/activity/ba;->a:Lcom/com2us/hub/api/resource/User;

    iput-object p3, p0, Lcom/com2us/hub/activity/ba;->a:Ljava/lang/Integer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ba;)Lcom/com2us/hub/activity/ActivityFriendsEx;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ba;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    return-object v0
.end method


# virtual methods
.method public onAlreadyRequestFriendToMe(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/com2us/hub/activity/ba;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_game_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/com2us/hub/activity/ba;->a:Lcom/com2us/hub/api/resource/User;

    invoke-virtual {v0, v1, v2}, Lcom/com2us/hub/activity/FriendListViewAdapter;->add(ILcom/com2us/hub/api/resource/User;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ba;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    new-instance v1, Lcom/com2us/hub/activity/be;

    iget-object v2, p0, Lcom/com2us/hub/activity/ba;->a:Ljava/lang/Integer;

    invoke-direct {v1, p0, v2}, Lcom/com2us/hub/activity/be;-><init>(Lcom/com2us/hub/activity/ba;Ljava/lang/Integer;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsEx;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onAlreadyRequestFriendToYou(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/com2us/hub/activity/ba;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    new-instance v1, Lcom/com2us/hub/activity/bd;

    iget-object v2, p0, Lcom/com2us/hub/activity/ba;->a:Ljava/lang/Integer;

    invoke-direct {v1, p0, p3, v2}, Lcom/com2us/hub/activity/bd;-><init>(Lcom/com2us/hub/activity/ba;Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsEx;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/com2us/hub/activity/ba;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    new-instance v1, Lcom/com2us/hub/activity/bc;

    iget-object v2, p0, Lcom/com2us/hub/activity/ba;->a:Ljava/lang/Integer;

    invoke-direct {v1, p0, p3, v2}, Lcom/com2us/hub/activity/bc;-><init>(Lcom/com2us/hub/activity/ba;Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsEx;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/com2us/hub/activity/ba;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    new-instance v1, Lcom/com2us/hub/activity/bb;

    iget-object v2, p0, Lcom/com2us/hub/activity/ba;->a:Ljava/lang/Integer;

    invoke-direct {v1, p0, v2}, Lcom/com2us/hub/activity/bb;-><init>(Lcom/com2us/hub/activity/ba;Ljava/lang/Integer;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsEx;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
