.class Lcom/com2us/hub/activity/gv;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivitySearchFriendsHub;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivitySearchFriendsHub;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/gv;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/gv;)Lcom/com2us/hub/activity/ActivitySearchFriendsHub;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/gv;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/com2us/hub/activity/gv;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    new-instance v1, Lcom/com2us/hub/activity/gw;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/gw;-><init>(Lcom/com2us/hub/activity/gv;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->runOnUiThread(Ljava/lang/Runnable;)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/gv;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->a:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x4

    if-ge v2, v3, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/gv;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    new-instance v1, Lcom/com2us/hub/activity/gx;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/gx;-><init>(Lcom/com2us/hub/activity/gv;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_0
    return-void

    :cond_0
    new-instance v2, Lcom/com2us/hub/rosemary/RosemaryWSFriend;

    invoke-direct {v2}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;-><init>()V

    sget-object v3, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;->HubSearch:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    invoke-virtual {v2, v0, v3, v1}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;->friendSearch(Lcom/com2us/hub/api/resource/CurrentUser;Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object v0

    const-string v1, "registeredusers"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/com2us/hub/activity/gv;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    new-instance v2, Lcom/com2us/hub/activity/gy;

    invoke-direct {v2, p0}, Lcom/com2us/hub/activity/gy;-><init>(Lcom/com2us/hub/activity/gv;)V

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_1
    iget-object v1, p0, Lcom/com2us/hub/activity/gv;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    new-instance v2, Lcom/com2us/hub/activity/gA;

    invoke-direct {v2, p0, v0}, Lcom/com2us/hub/activity/gA;-><init>(Lcom/com2us/hub/activity/gv;Ljava/util/ArrayList;)V

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/com2us/hub/activity/gv;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    new-instance v2, Lcom/com2us/hub/activity/gz;

    invoke-direct {v2, p0}, Lcom/com2us/hub/activity/gz;-><init>(Lcom/com2us/hub/activity/gv;)V

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_1
.end method
