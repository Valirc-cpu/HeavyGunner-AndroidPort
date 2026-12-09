.class Lcom/com2us/hub/activity/gP;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;

.field private final synthetic a:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/gP;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;

    iput-object p2, p0, Lcom/com2us/hub/activity/gP;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/gP;)Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/gP;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 3

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/rosemary/RosemaryWSFriend;

    invoke-direct {v1}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;-><init>()V

    iget-object v2, p0, Lcom/com2us/hub/activity/gP;->a:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;->friendRequestInvite(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object v1

    const-string v0, "result"

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "result"

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v2, "100"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/gP;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;

    new-instance v1, Lcom/com2us/hub/activity/gQ;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/gQ;-><init>(Lcom/com2us/hub/activity/gP;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_0
    return-void

    :cond_0
    const-string v0, "resultmsg"

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/gP;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;

    new-instance v2, Lcom/com2us/hub/activity/gR;

    invoke-direct {v2, p0, v1}, Lcom/com2us/hub/activity/gR;-><init>(Lcom/com2us/hub/activity/gP;Ljava/util/HashMap;)V

    invoke-virtual {v0, v2}, Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/com2us/hub/activity/gP;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;

    new-instance v1, Lcom/com2us/hub/activity/gS;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/gS;-><init>(Lcom/com2us/hub/activity/gP;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsInvite;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0
.end method
