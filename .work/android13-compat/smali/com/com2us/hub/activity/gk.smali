.class Lcom/com2us/hub/activity/gk;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/gj;

.field private final synthetic a:Ljava/lang/String;

.field private final synthetic a:[I

.field private final synthetic a:[Lcom/com2us/hub/api/resource/User;

.field private final synthetic b:[I


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/gj;Ljava/lang/String;[I[Lcom/com2us/hub/api/resource/User;[I)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/gk;->a:Lcom/com2us/hub/activity/gj;

    iput-object p2, p0, Lcom/com2us/hub/activity/gk;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/com2us/hub/activity/gk;->a:[I

    iput-object p4, p0, Lcom/com2us/hub/activity/gk;->a:[Lcom/com2us/hub/api/resource/User;

    iput-object p5, p0, Lcom/com2us/hub/activity/gk;->b:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/activity/gk;->a:Lcom/com2us/hub/activity/gj;

    invoke-static {v0}, Lcom/com2us/hub/activity/gj;->a(Lcom/com2us/hub/activity/gj;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    move-result-object v7

    new-instance v0, Lcom/com2us/hub/activity/gW;

    iget-object v1, p0, Lcom/com2us/hub/activity/gk;->a:Lcom/com2us/hub/activity/gj;

    invoke-static {v1}, Lcom/com2us/hub/activity/gj;->a(Lcom/com2us/hub/activity/gj;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Landroid/app/Activity;

    move-result-object v1

    sget v2, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_REQUEST:I

    const-string v3, "R.layout.hub_item_friend_request_to_you_cell"

    invoke-static {v3}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v3

    new-instance v4, Lorg/json/JSONArray;

    iget-object v5, p0, Lcom/com2us/hub/activity/gk;->a:Ljava/lang/String;

    invoke-direct {v4, v5}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/com2us/hub/activity/gk;->a:[I

    iget-object v6, p0, Lcom/com2us/hub/activity/gk;->a:[Lcom/com2us/hub/api/resource/User;

    invoke-direct/range {v0 .. v6}, Lcom/com2us/hub/activity/gW;-><init>(Landroid/app/Activity;IILorg/json/JSONArray;[I[Lcom/com2us/hub/api/resource/User;)V

    invoke-static {v7, v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;Lcom/com2us/hub/activity/gW;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/gk;->a:Lcom/com2us/hub/activity/gj;

    invoke-static {v0}, Lcom/com2us/hub/activity/gj;->a(Lcom/com2us/hub/activity/gj;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    move-result-object v7

    new-instance v0, Lcom/com2us/hub/activity/gW;

    iget-object v1, p0, Lcom/com2us/hub/activity/gk;->a:Lcom/com2us/hub/activity/gj;

    invoke-static {v1}, Lcom/com2us/hub/activity/gj;->a(Lcom/com2us/hub/activity/gj;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Landroid/app/Activity;

    move-result-object v1

    sget v2, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_INVITE:I

    const-string v3, "R.layout.hub_item_friend_request_to_you_cell"

    invoke-static {v3}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v3

    new-instance v4, Lorg/json/JSONArray;

    iget-object v5, p0, Lcom/com2us/hub/activity/gk;->a:Ljava/lang/String;

    invoke-direct {v4, v5}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/com2us/hub/activity/gk;->b:[I

    const/4 v6, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/com2us/hub/activity/gW;-><init>(Landroid/app/Activity;IILorg/json/JSONArray;[I[Lcom/com2us/hub/api/resource/User;)V

    invoke-static {v7, v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->b(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;Lcom/com2us/hub/activity/gW;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    iget-object v0, p0, Lcom/com2us/hub/activity/gk;->a:Lcom/com2us/hub/activity/gj;

    invoke-static {v0}, Lcom/com2us/hub/activity/gj;->a(Lcom/com2us/hub/activity/gj;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Lcom/com2us/hub/activity/gW;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/gW;->a()V

    iget-object v0, p0, Lcom/com2us/hub/activity/gk;->a:Lcom/com2us/hub/activity/gj;

    invoke-static {v0}, Lcom/com2us/hub/activity/gj;->a(Lcom/com2us/hub/activity/gj;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->b(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Lcom/com2us/hub/activity/gW;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/gW;->a()V

    iget-object v0, p0, Lcom/com2us/hub/activity/gk;->a:Lcom/com2us/hub/activity/gj;

    invoke-static {v0}, Lcom/com2us/hub/activity/gj;->a(Lcom/com2us/hub/activity/gj;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Landroid/widget/ListView;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

    iget-object v2, p0, Lcom/com2us/hub/activity/gk;->a:Lcom/com2us/hub/activity/gj;

    invoke-static {v2}, Lcom/com2us/hub/activity/gj;->a(Lcom/com2us/hub/activity/gj;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;

    move-result-object v2

    invoke-static {v2}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    move-result-object v2

    invoke-static {v2}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Landroid/app/Activity;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/hub/activity/gk;->a:Lcom/com2us/hub/activity/gj;

    invoke-static {v3}, Lcom/com2us/hub/activity/gj;->a(Lcom/com2us/hub/activity/gj;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;

    move-result-object v3

    invoke-static {v3}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    move-result-object v3

    invoke-static {v3}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Landroid/widget/ListView;

    move-result-object v3

    new-instance v4, Lcom/com2us/hub/activity/gX;

    iget-object v5, p0, Lcom/com2us/hub/activity/gk;->a:Lcom/com2us/hub/activity/gj;

    invoke-static {v5}, Lcom/com2us/hub/activity/gj;->a(Lcom/com2us/hub/activity/gj;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;

    move-result-object v5

    invoke-static {v5}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    move-result-object v5

    invoke-static {v5}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Landroid/app/Activity;

    move-result-object v5

    iget-object v6, p0, Lcom/com2us/hub/activity/gk;->a:Lcom/com2us/hub/activity/gj;

    invoke-static {v6}, Lcom/com2us/hub/activity/gj;->a(Lcom/com2us/hub/activity/gj;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;

    move-result-object v6

    invoke-static {v6}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    move-result-object v6

    invoke-static {v6}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Lcom/com2us/hub/activity/gW;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Lcom/com2us/hub/activity/gX;-><init>(Landroid/app/Activity;Lcom/com2us/hub/activity/gW;)V

    invoke-direct {v1, v2, v3, v4}, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;-><init>(Landroid/app/Activity;Landroid/widget/ListView;Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListViewDelegate;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/gk;->a:Lcom/com2us/hub/activity/gj;

    invoke-static {v0}, Lcom/com2us/hub/activity/gj;->a(Lcom/com2us/hub/activity/gj;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->b(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Landroid/widget/ListView;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

    iget-object v2, p0, Lcom/com2us/hub/activity/gk;->a:Lcom/com2us/hub/activity/gj;

    invoke-static {v2}, Lcom/com2us/hub/activity/gj;->a(Lcom/com2us/hub/activity/gj;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;

    move-result-object v2

    invoke-static {v2}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    move-result-object v2

    invoke-static {v2}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Landroid/app/Activity;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/hub/activity/gk;->a:Lcom/com2us/hub/activity/gj;

    invoke-static {v3}, Lcom/com2us/hub/activity/gj;->a(Lcom/com2us/hub/activity/gj;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;

    move-result-object v3

    invoke-static {v3}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    move-result-object v3

    invoke-static {v3}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->b(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Landroid/widget/ListView;

    move-result-object v3

    new-instance v4, Lcom/com2us/hub/activity/gX;

    iget-object v5, p0, Lcom/com2us/hub/activity/gk;->a:Lcom/com2us/hub/activity/gj;

    invoke-static {v5}, Lcom/com2us/hub/activity/gj;->a(Lcom/com2us/hub/activity/gj;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;

    move-result-object v5

    invoke-static {v5}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    move-result-object v5

    invoke-static {v5}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Landroid/app/Activity;

    move-result-object v5

    iget-object v6, p0, Lcom/com2us/hub/activity/gk;->a:Lcom/com2us/hub/activity/gj;

    invoke-static {v6}, Lcom/com2us/hub/activity/gj;->a(Lcom/com2us/hub/activity/gj;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;

    move-result-object v6

    invoke-static {v6}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    move-result-object v6

    invoke-static {v6}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->b(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Lcom/com2us/hub/activity/gW;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Lcom/com2us/hub/activity/gX;-><init>(Landroid/app/Activity;Lcom/com2us/hub/activity/gW;)V

    invoke-direct {v1, v2, v3, v4}, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;-><init>(Landroid/app/Activity;Landroid/widget/ListView;Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListViewDelegate;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/gk;->a:Lcom/com2us/hub/activity/gj;

    invoke-static {v0}, Lcom/com2us/hub/activity/gj;->a(Lcom/com2us/hub/activity/gj;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Landroid/widget/ListView;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/gk;->a:Lcom/com2us/hub/activity/gj;

    invoke-static {v1}, Lcom/com2us/hub/activity/gj;->a(Lcom/com2us/hub/activity/gj;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Lcom/com2us/hub/activity/gW;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/gk;->a:Lcom/com2us/hub/activity/gj;

    invoke-static {v0}, Lcom/com2us/hub/activity/gj;->a(Lcom/com2us/hub/activity/gj;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->b(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Landroid/widget/ListView;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/gk;->a:Lcom/com2us/hub/activity/gj;

    invoke-static {v1}, Lcom/com2us/hub/activity/gj;->a(Lcom/com2us/hub/activity/gj;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->b(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Lcom/com2us/hub/activity/gW;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/gk;->a:Lcom/com2us/hub/activity/gj;

    invoke-static {v0}, Lcom/com2us/hub/activity/gj;->a(Lcom/com2us/hub/activity/gj;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Lcom/com2us/hub/activity/gW;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/gW;->getCount()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/gk;->a:Lcom/com2us/hub/activity/gj;

    invoke-static {v0}, Lcom/com2us/hub/activity/gj;->a(Lcom/com2us/hub/activity/gj;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Lcom/com2us/hub/activity/gW;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/gW;->notifyDataSetChanged()V

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/gk;->a:Lcom/com2us/hub/activity/gj;

    invoke-static {v0}, Lcom/com2us/hub/activity/gj;->a(Lcom/com2us/hub/activity/gj;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->b(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Lcom/com2us/hub/activity/gW;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/gW;->getCount()I

    move-result v0

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/gk;->a:Lcom/com2us/hub/activity/gj;

    invoke-static {v0}, Lcom/com2us/hub/activity/gj;->a(Lcom/com2us/hub/activity/gj;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->b(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Lcom/com2us/hub/activity/gW;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/gW;->notifyDataSetChanged()V

    :cond_1
    iget-object v0, p0, Lcom/com2us/hub/activity/gk;->a:Lcom/com2us/hub/activity/gj;

    invoke-static {v0}, Lcom/com2us/hub/activity/gj;->a(Lcom/com2us/hub/activity/gj;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;->notifyDataSetChanged()V

    iget-object v0, p0, Lcom/com2us/hub/activity/gk;->a:Lcom/com2us/hub/activity/gj;

    invoke-static {v0}, Lcom/com2us/hub/activity/gj;->a(Lcom/com2us/hub/activity/gj;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    move-result-object v0

    sget-object v1, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$b;->c:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$b;

    invoke-static {v0, v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$b;)V

    return-void

    :catch_0
    move-exception v0

    goto/16 :goto_0
.end method
