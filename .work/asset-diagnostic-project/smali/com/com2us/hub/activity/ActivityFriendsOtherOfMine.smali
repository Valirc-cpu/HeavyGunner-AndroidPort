.class public Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;
.super Landroid/app/Activity;


# instance fields
.field private a:I

.field private a:Landroid/widget/ListView;

.field private a:Landroid/widget/TextView;

.field private a:Lcom/com2us/hub/activity/FriendListViewAdapter;

.field private a:Lcom/com2us/hub/api/ui/ViewChanger;

.field private a:Ljava/lang/Runnable;

.field private a:Z

.field private b:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/16 v0, 0xa

    iput v0, p0, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->a:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->a:Z

    new-instance v0, Lcom/com2us/hub/activity/cN;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/cN;-><init>(Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->a:Ljava/lang/Runnable;

    new-instance v0, Lcom/com2us/hub/activity/cP;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/cP;-><init>(Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->b:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;)I
    .locals 1

    iget v0, p0, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->a:I

    return v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;)Lcom/com2us/hub/activity/FriendListViewAdapter;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->a:Lcom/com2us/hub/activity/FriendListViewAdapter;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;)Lcom/com2us/hub/api/ui/ViewChanger;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;)Ljava/lang/Runnable;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->b:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->a:Z

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->a:Z

    return v0
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;)Ljava/lang/Runnable;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->a:Ljava/lang/Runnable;

    return-object v0
.end method


# virtual methods
.method public onBackPressed()V
    .locals 0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    const-string v0, "R.style.HubTheme"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->setTheme(I)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "R.layout.hub_activity_friends_other"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->setContentView(I)V

    const-string v0, "R.id.hub_friends_other_list"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->a:Landroid/widget/ListView;

    const-string v0, "layout_inflater"

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    const-string v1, "R.layout.hub_item_list_more_data"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/ui/ViewChanger;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->a:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->addFooterView(Landroid/view/View;)V

    new-instance v0, Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/FriendListViewAdapter;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->a:Lcom/com2us/hub/activity/FriendListViewAdapter;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->a:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfOther()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/FriendListViewAdapter;->set(Ljava/util/ArrayList;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->a:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->a:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->a:Landroid/widget/ListView;

    new-instance v1, Lcom/com2us/hub/activity/cQ;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/cQ;-><init>(Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->a:Landroid/widget/ListView;

    new-instance v1, Lcom/com2us/hub/activity/cR;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/cR;-><init>(Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    const/4 v1, 0x0

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->a:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->a:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->a:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->a:Landroid/widget/ListView;

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->a:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->a:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/FriendListViewAdapter;->destroy()V

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->a:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/util/Util;->recursiveRecycle(Landroid/view/View;)V

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->a:Ljava/lang/Runnable;

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->b:Ljava/lang/Runnable;

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->onBackPressed()V

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method protected onResume()V
    .locals 1

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    new-instance v0, Lcom/com2us/hub/activity/cS;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/cS;-><init>(Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
