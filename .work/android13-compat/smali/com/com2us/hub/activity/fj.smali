.class Lcom/com2us/hub/activity/fj;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/fh;

.field private final synthetic a:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/fh;Ljava/util/ArrayList;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/fj;->a:Lcom/com2us/hub/activity/fh;

    iput-object p2, p0, Lcom/com2us/hub/activity/fj;->a:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    const/4 v6, 0x0

    const/4 v5, 0x1

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/com2us/hub/activity/fj;->a:Lcom/com2us/hub/activity/fh;

    invoke-static {v0}, Lcom/com2us/hub/activity/fh;->a(Lcom/com2us/hub/activity/fh;)Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getCount()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/fj;->a:Lcom/com2us/hub/activity/fh;

    invoke-static {v0}, Lcom/com2us/hub/activity/fh;->a(Lcom/com2us/hub/activity/fh;)Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    invoke-virtual {v0, v5}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/fj;->a:Lcom/com2us/hub/activity/fh;

    invoke-static {v0}, Lcom/com2us/hub/activity/fh;->a(Lcom/com2us/hub/activity/fh;)Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->notifyDataSetChanged()V

    move v1, v2

    :goto_0
    iget-object v0, p0, Lcom/com2us/hub/activity/fj;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v1, v0, :cond_2

    iget-object v0, p0, Lcom/com2us/hub/activity/fj;->a:Lcom/com2us/hub/activity/fh;

    invoke-static {v0}, Lcom/com2us/hub/activity/fh;->a(Lcom/com2us/hub/activity/fh;)Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->b(Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getCount()I

    move-result v0

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/fj;->a:Lcom/com2us/hub/activity/fh;

    invoke-static {v0}, Lcom/com2us/hub/activity/fh;->a(Lcom/com2us/hub/activity/fh;)Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->b:Lcom/com2us/hub/api/ui/ViewChanger;

    invoke-virtual {v0, v5}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    :cond_1
    iget-object v0, p0, Lcom/com2us/hub/activity/fj;->a:Lcom/com2us/hub/activity/fh;

    invoke-static {v0}, Lcom/com2us/hub/activity/fh;->a(Lcom/com2us/hub/activity/fh;)Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->b(Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->notifyDataSetChanged()V

    invoke-static {}, Lcom/com2us/hub/internal/UIAssistance;->dismissProgressDialog()V

    return-void

    :cond_2
    iget-object v0, p0, Lcom/com2us/hub/activity/fj;->a:Lcom/com2us/hub/activity/fh;

    invoke-static {v0}, Lcom/com2us/hub/activity/fh;->a(Lcom/com2us/hub/activity/fh;)Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->b(Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    move-result-object v3

    iget-object v0, p0, Lcom/com2us/hub/activity/fj;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    sget v4, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_INVITE:I

    invoke-virtual {v3, v0, v4}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->add(Lcom/com2us/hub/api/resource/User;I)V

    iget-object v0, p0, Lcom/com2us/hub/activity/fj;->a:Lcom/com2us/hub/activity/fh;

    invoke-static {v0}, Lcom/com2us/hub/activity/fh;->a(Lcom/com2us/hub/activity/fh;)Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->b(Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    move-result-object v0

    invoke-virtual {v0, v1, v6, v6}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setClickable(Z)V

    iget-object v0, p0, Lcom/com2us/hub/activity/fj;->a:Lcom/com2us/hub/activity/fh;

    invoke-static {v0}, Lcom/com2us/hub/activity/fh;->a(Lcom/com2us/hub/activity/fh;)Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->b:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v3, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-static {}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->a()I

    move-result v4

    add-int/2addr v3, v4

    iput v3, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method
