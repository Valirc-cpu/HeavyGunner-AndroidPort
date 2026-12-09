.class Lcom/com2us/hub/activity/ft;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListViewDelegate;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ft;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ft;)Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ft;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;

    return-object v0
.end method


# virtual methods
.method public onDataLoadEnd()V
    .locals 0

    return-void
.end method

.method public onDataLoadingAndReturnIsMoreData()Z
    .locals 9

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/com2us/hub/activity/ft;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;

    iget-object v1, p0, Lcom/com2us/hub/activity/ft;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;

    iget-object v2, p0, Lcom/com2us/hub/activity/ft;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;

    invoke-static {v2}, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getCount()I

    move-result v2

    const/16 v4, 0xa

    invoke-virtual {v0, v1, v2, v4}, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->getContacts(Landroid/content/Context;II)Ljava/util/ArrayList;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return v3

    :cond_0
    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    move v1, v3

    move v2, v3

    :goto_1
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v1, v0, :cond_2

    if-eqz v2, :cond_1

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v5, v0}, Ljava/lang/StringBuffer;->deleteCharAt(I)Ljava/lang/StringBuffer;

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryWSFriend;

    invoke-direct {v0}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;-><init>()V

    sget-object v1, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;->AddressBook:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v4, v1, v2}, Lcom/com2us/hub/rosemary/RosemaryWSFriend;->friendSearch(Lcom/com2us/hub/api/resource/CurrentUser;Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object v0

    const-string v1, "registeredusers"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    move v4, v3

    :goto_2
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v4, v1, :cond_4

    :cond_1
    :goto_3
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v3, v0, :cond_7

    const/4 v3, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->email:Ljava/lang/String;

    const-string v7, ""

    if-eq v0, v7, :cond_3

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->email:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v7, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, "|"

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v2, v2, 0x1

    :cond_3
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_4
    move v5, v3

    :goto_4
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v5, v1, :cond_5

    add-int/lit8 v1, v4, 0x1

    move v4, v1

    goto :goto_2

    :cond_5
    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/com2us/hub/api/resource/User;

    iget-object v2, v1, Lcom/com2us/hub/api/resource/User;->email:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/com2us/hub/api/resource/User;

    iget-object v1, v1, Lcom/com2us/hub/api/resource/User;->email:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/com2us/hub/api/resource/User;

    iget-object v7, v1, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/com2us/hub/api/resource/User;

    invoke-virtual {v6, v4, v1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/com2us/hub/api/resource/User;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/com2us/hub/api/resource/User;

    iget-object v2, v2, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v8, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, " ( "

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, " ) "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    :cond_6
    add-int/lit8 v1, v5, 0x1

    move v5, v1

    goto :goto_4

    :cond_7
    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    const-string v1, "mj"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "User status "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v0, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " / "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, v0, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    const-string v2, "none"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    iget-object v1, p0, Lcom/com2us/hub/activity/ft;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    move-result-object v1

    sget v2, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_REQUEST:I

    invoke-virtual {v1, v0, v2}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->add(Lcom/com2us/hub/api/resource/User;I)V

    :goto_5
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_3

    :cond_8
    iget-object v1, v0, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    const-string v2, "added"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    iget-object v1, p0, Lcom/com2us/hub/activity/ft;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    move-result-object v1

    sget v2, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_ADDED:I

    invoke-virtual {v1, v0, v2}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->add(Lcom/com2us/hub/api/resource/User;I)V

    goto :goto_5

    :cond_9
    iget-object v1, v0, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    const-string v2, "request"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    iget-object v1, p0, Lcom/com2us/hub/activity/ft;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    move-result-object v1

    sget v2, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_CANCEL:I

    invoke-virtual {v1, v0, v2}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->add(Lcom/com2us/hub/api/resource/User;I)V

    goto :goto_5

    :cond_a
    iget-object v1, v0, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    const-string v2, "requested"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    iget-object v1, p0, Lcom/com2us/hub/activity/ft;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    move-result-object v1

    sget v2, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_DENY_ACCEPT:I

    invoke-virtual {v1, v0, v2}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->add(Lcom/com2us/hub/api/resource/User;I)V

    goto :goto_5

    :cond_b
    iget-object v1, p0, Lcom/com2us/hub/activity/ft;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->add(Lcom/com2us/hub/api/resource/User;)V

    goto :goto_5
.end method

.method public onReadyToNextDataLoading()V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/ft;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;

    new-instance v1, Lcom/com2us/hub/activity/fu;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/fu;-><init>(Lcom/com2us/hub/activity/ft;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
