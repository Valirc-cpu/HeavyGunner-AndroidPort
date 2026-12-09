.class Lcom/com2us/hub/activity/gA;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/gv;

.field private final synthetic a:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/gv;Ljava/util/ArrayList;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/gA;->a:Lcom/com2us/hub/activity/gv;

    iput-object p2, p0, Lcom/com2us/hub/activity/gA;->a:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/com2us/hub/activity/gA;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v1, v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/gA;->a:Lcom/com2us/hub/activity/gv;

    invoke-static {v0}, Lcom/com2us/hub/activity/gv;->a(Lcom/com2us/hub/activity/gv;)Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsHub;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->notifyDataSetChanged()V

    invoke-static {}, Lcom/com2us/hub/internal/UIAssistance;->dismissProgressDialog()V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/gA;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    const-string v2, "none"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/com2us/hub/activity/gA;->a:Lcom/com2us/hub/activity/gv;

    invoke-static {v0}, Lcom/com2us/hub/activity/gv;->a(Lcom/com2us/hub/activity/gv;)Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsHub;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    move-result-object v2

    iget-object v0, p0, Lcom/com2us/hub/activity/gA;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    sget v3, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_REQUEST:I

    invoke-virtual {v2, v0, v3}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->add(Lcom/com2us/hub/api/resource/User;I)V

    :cond_1
    :goto_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/com2us/hub/activity/gA;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    const-string v2, "added"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/com2us/hub/activity/gA;->a:Lcom/com2us/hub/activity/gv;

    invoke-static {v0}, Lcom/com2us/hub/activity/gv;->a(Lcom/com2us/hub/activity/gv;)Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsHub;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    move-result-object v2

    iget-object v0, p0, Lcom/com2us/hub/activity/gA;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    sget v3, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_ADDED:I

    invoke-virtual {v2, v0, v3}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->add(Lcom/com2us/hub/api/resource/User;I)V

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lcom/com2us/hub/activity/gA;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    const-string v2, "request"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/com2us/hub/activity/gA;->a:Lcom/com2us/hub/activity/gv;

    invoke-static {v0}, Lcom/com2us/hub/activity/gv;->a(Lcom/com2us/hub/activity/gv;)Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsHub;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    move-result-object v2

    iget-object v0, p0, Lcom/com2us/hub/activity/gA;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    sget v3, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_CANCEL:I

    invoke-virtual {v2, v0, v3}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->add(Lcom/com2us/hub/api/resource/User;I)V

    goto :goto_1

    :cond_4
    iget-object v0, p0, Lcom/com2us/hub/activity/gA;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    const-string v2, "requested"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/gA;->a:Lcom/com2us/hub/activity/gv;

    invoke-static {v0}, Lcom/com2us/hub/activity/gv;->a(Lcom/com2us/hub/activity/gv;)Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsHub;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    move-result-object v2

    iget-object v0, p0, Lcom/com2us/hub/activity/gA;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    sget v3, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_DENY_ACCEPT:I

    invoke-virtual {v2, v0, v3}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->add(Lcom/com2us/hub/api/resource/User;I)V

    goto/16 :goto_1
.end method
