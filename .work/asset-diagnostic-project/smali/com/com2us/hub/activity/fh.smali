.class Lcom/com2us/hub/activity/fh;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/fh;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/fh;)Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/fh;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v3, 0x0

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x6

    if-lt v0, v1, :cond_9

    iget-object v0, p0, Lcom/com2us/hub/activity/fh;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;

    new-instance v1, Lcom/com2us/hub/activity/fi;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/fi;-><init>(Lcom/com2us/hub/activity/fh;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->runOnUiThread(Ljava/lang/Runnable;)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v2

    iget-object v0, p0, Lcom/com2us/hub/activity/fh;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;

    iget-object v1, p0, Lcom/com2us/hub/activity/fh;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;

    invoke-virtual {v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->getContacts(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v6

    const-string v0, "mj"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "Contact list size is "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    move v1, v3

    :goto_0
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v1, v0, :cond_0

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v4, v0}, Ljava/lang/StringBuffer;->deleteCharAt(I)Ljava/lang/StringBuffer;

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryWSFriend;

    invoke-direct {v0}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;-><init>()V

    sget-object v1, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;->AddressBook:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v2, v1, v4}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;->friendSearch(Lcom/com2us/hub/api/resource/CurrentUser;Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object v0

    const-string v1, "registeredusers"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    move v4, v3

    :goto_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v4, v1, :cond_1

    :goto_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v3, v1, :cond_4

    iget-object v0, p0, Lcom/com2us/hub/activity/fh;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;

    new-instance v1, Lcom/com2us/hub/activity/fj;

    invoke-direct {v1, p0, v6}, Lcom/com2us/hub/activity/fj;-><init>(Lcom/com2us/hub/activity/fh;Ljava/util/ArrayList;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_3
    return-void

    :cond_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->email:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, "|"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    move v5, v3

    :goto_4
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v5, v1, :cond_2

    add-int/lit8 v1, v4, 0x1

    move v4, v1

    goto :goto_1

    :cond_2
    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/com2us/hub/api/resource/User;

    iget-object v2, v1, Lcom/com2us/hub/api/resource/User;->email:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/com2us/hub/api/resource/User;

    iget-object v1, v1, Lcom/com2us/hub/api/resource/User;->email:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/com2us/hub/api/resource/User;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/com2us/hub/api/resource/User;

    iget-object v2, v2, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, " ( "

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/com2us/hub/api/resource/User;

    iget-object v2, v2, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, " ) "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :cond_3
    add-int/lit8 v1, v5, 0x1

    move v5, v1

    goto :goto_4

    :cond_4
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/com2us/hub/api/resource/User;

    iget-object v1, v1, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    const-string v2, "none"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/com2us/hub/activity/fh;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    move-result-object v2

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/com2us/hub/api/resource/User;

    sget v4, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_REQUEST:I

    invoke-virtual {v2, v1, v4}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->add(Lcom/com2us/hub/api/resource/User;I)V

    :cond_5
    :goto_5
    iget-object v1, p0, Lcom/com2us/hub/activity/fh;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->a:Landroid/widget/ListView;

    invoke-virtual {v1}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iget v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-static {}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->a()I

    move-result v4

    add-int/2addr v2, v4

    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_2

    :cond_6
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/com2us/hub/api/resource/User;

    iget-object v1, v1, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    const-string v2, "added"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    iget-object v1, p0, Lcom/com2us/hub/activity/fh;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    move-result-object v2

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/com2us/hub/api/resource/User;

    sget v4, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_ADDED:I

    invoke-virtual {v2, v1, v4}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->add(Lcom/com2us/hub/api/resource/User;I)V

    goto :goto_5

    :cond_7
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/com2us/hub/api/resource/User;

    iget-object v1, v1, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    const-string v2, "request"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    iget-object v1, p0, Lcom/com2us/hub/activity/fh;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    move-result-object v2

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/com2us/hub/api/resource/User;

    sget v4, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_CANCEL:I

    invoke-virtual {v2, v1, v4}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->add(Lcom/com2us/hub/api/resource/User;I)V

    goto :goto_5

    :cond_8
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/com2us/hub/api/resource/User;

    iget-object v1, v1, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    const-string v2, "requested"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/com2us/hub/activity/fh;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    move-result-object v2

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/com2us/hub/api/resource/User;

    sget v4, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_DENY_ACCEPT:I

    invoke-virtual {v2, v1, v4}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->add(Lcom/com2us/hub/api/resource/User;I)V

    goto :goto_5

    :cond_9
    iget-object v0, p0, Lcom/com2us/hub/activity/fh;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Support upper Android OS 2.0"

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/UIAssistance;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_3
.end method
