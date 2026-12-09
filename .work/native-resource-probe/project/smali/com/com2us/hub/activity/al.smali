.class Lcom/com2us/hub/activity/al;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:I

.field final synthetic a:Lcom/com2us/hub/activity/ak;

.field private final synthetic b:I


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ak;II)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/al;->a:Lcom/com2us/hub/activity/ak;

    iput p2, p0, Lcom/com2us/hub/activity/al;->a:I

    iput p3, p0, Lcom/com2us/hub/activity/al;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/al;->a:Lcom/com2us/hub/activity/ak;

    invoke-static {v1}, Lcom/com2us/hub/activity/ak;->a(Lcom/com2us/hub/activity/ak;)Lcom/com2us/hub/activity/ActivityFriends;

    move-result-object v1

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_game_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfGame()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/FriendListViewAdapter;->set(Ljava/util/ArrayList;)V

    iget-object v1, p0, Lcom/com2us/hub/activity/al;->a:Lcom/com2us/hub/activity/ak;

    invoke-static {v1}, Lcom/com2us/hub/activity/ak;->a(Lcom/com2us/hub/activity/ak;)Lcom/com2us/hub/activity/ActivityFriends;

    move-result-object v1

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_other_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfOther()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/com2us/hub/activity/FriendListViewAdapter;->set(Ljava/util/ArrayList;)V

    iget v0, p0, Lcom/com2us/hub/activity/al;->a:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/al;->a:Lcom/com2us/hub/activity/ak;

    invoke-static {v0}, Lcom/com2us/hub/activity/ak;->a(Lcom/com2us/hub/activity/ak;)Lcom/com2us/hub/activity/ActivityFriends;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriends;->b(Lcom/com2us/hub/activity/ActivityFriends;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    :goto_0
    iget v0, p0, Lcom/com2us/hub/activity/al;->b:I

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/com2us/hub/activity/al;->a:Lcom/com2us/hub/activity/ak;

    invoke-static {v0}, Lcom/com2us/hub/activity/ak;->a(Lcom/com2us/hub/activity/ak;)Lcom/com2us/hub/activity/ActivityFriends;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriends;->c(Lcom/com2us/hub/activity/ActivityFriends;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    :goto_1
    iget-object v0, p0, Lcom/com2us/hub/activity/al;->a:Lcom/com2us/hub/activity/ak;

    invoke-static {v0}, Lcom/com2us/hub/activity/ak;->a(Lcom/com2us/hub/activity/ak;)Lcom/com2us/hub/activity/ActivityFriends;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_game_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/FriendListViewAdapter;->notifyDataSetChanged()V

    iget-object v0, p0, Lcom/com2us/hub/activity/al;->a:Lcom/com2us/hub/activity/ak;

    invoke-static {v0}, Lcom/com2us/hub/activity/ak;->a(Lcom/com2us/hub/activity/ak;)Lcom/com2us/hub/activity/ActivityFriends;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_other_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/FriendListViewAdapter;->notifyDataSetChanged()V

    invoke-static {}, Lcom/com2us/hub/internal/UIAssistance;->dismissProgressDialog()V

    return-void

    :cond_0
    iget v0, p0, Lcom/com2us/hub/activity/al;->a:I

    if-gt v0, v6, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/al;->a:Lcom/com2us/hub/activity/ak;

    invoke-static {v0}, Lcom/com2us/hub/activity/ak;->a(Lcom/com2us/hub/activity/ak;)Lcom/com2us/hub/activity/ActivityFriends;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriends;->b(Lcom/com2us/hub/activity/ActivityFriends;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    invoke-virtual {v0, v4}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/com2us/hub/activity/al;->a:Lcom/com2us/hub/activity/ak;

    invoke-static {v0}, Lcom/com2us/hub/activity/ak;->a(Lcom/com2us/hub/activity/ak;)Lcom/com2us/hub/activity/ActivityFriends;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriends;->b(Lcom/com2us/hub/activity/ActivityFriends;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    invoke-virtual {v0, v5}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    goto :goto_0

    :cond_2
    iget v0, p0, Lcom/com2us/hub/activity/al;->b:I

    if-gt v0, v6, :cond_3

    iget-object v0, p0, Lcom/com2us/hub/activity/al;->a:Lcom/com2us/hub/activity/ak;

    invoke-static {v0}, Lcom/com2us/hub/activity/ak;->a(Lcom/com2us/hub/activity/ak;)Lcom/com2us/hub/activity/ActivityFriends;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriends;->c(Lcom/com2us/hub/activity/ActivityFriends;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    invoke-virtual {v0, v4}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lcom/com2us/hub/activity/al;->a:Lcom/com2us/hub/activity/ak;

    invoke-static {v0}, Lcom/com2us/hub/activity/ak;->a(Lcom/com2us/hub/activity/ak;)Lcom/com2us/hub/activity/ActivityFriends;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriends;->c(Lcom/com2us/hub/activity/ActivityFriends;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    invoke-virtual {v0, v5}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    goto :goto_1
.end method
