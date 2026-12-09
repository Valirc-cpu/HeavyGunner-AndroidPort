.class Lcom/com2us/hub/activity/gC;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

.field private final synthetic a:Lcom/com2us/hub/api/resource/CurrentUser;

.field private final synthetic a:Ljava/lang/Integer;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivitySearchFriendsHub;Ljava/lang/Integer;Lcom/com2us/hub/api/resource/CurrentUser;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/gC;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    iput-object p2, p0, Lcom/com2us/hub/activity/gC;->a:Ljava/lang/Integer;

    iput-object p3, p0, Lcom/com2us/hub/activity/gC;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/gC;)Lcom/com2us/hub/activity/ActivitySearchFriendsHub;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/gC;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lcom/com2us/hub/activity/gC;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsHub;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/gC;->a:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getItem(I)Lcom/com2us/hub/api/resource/User;

    move-result-object v1

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryWSFriend;

    invoke-direct {v0}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;-><init>()V

    iget-object v2, p0, Lcom/com2us/hub/activity/gC;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    iget-object v3, v1, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    iget-object v4, v1, Lcom/com2us/hub/api/resource/User;->requestfrom:Ljava/lang/String;

    invoke-static {v4}, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;->getEnum(Ljava/lang/String;)Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    move-result-object v4

    invoke-virtual {v0, v2, v3, v4}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;->friendRequest(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;)Ljava/util/HashMap;

    move-result-object v2

    const-string v0, "result"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "result"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v3, "100"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/gC;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    new-instance v1, Lcom/com2us/hub/activity/gD;

    iget-object v2, p0, Lcom/com2us/hub/activity/gC;->a:Ljava/lang/Integer;

    invoke-direct {v1, p0, v2}, Lcom/com2us/hub/activity/gD;-><init>(Lcom/com2us/hub/activity/gC;Ljava/lang/Integer;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_0
    return-void

    :cond_0
    const-string v0, "result"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "result"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v2, "300"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfGame()Ljava/util/ArrayList;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/gC;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    new-instance v1, Lcom/com2us/hub/activity/gE;

    iget-object v2, p0, Lcom/com2us/hub/activity/gC;->a:Ljava/lang/Integer;

    invoke-direct {v1, p0, v2}, Lcom/com2us/hub/activity/gE;-><init>(Lcom/com2us/hub/activity/gC;Ljava/lang/Integer;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/com2us/hub/activity/gC;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    new-instance v1, Lcom/com2us/hub/activity/gF;

    iget-object v2, p0, Lcom/com2us/hub/activity/gC;->a:Ljava/lang/Integer;

    invoke-direct {v1, p0, v2}, Lcom/com2us/hub/activity/gF;-><init>(Lcom/com2us/hub/activity/gC;Ljava/lang/Integer;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0
.end method
