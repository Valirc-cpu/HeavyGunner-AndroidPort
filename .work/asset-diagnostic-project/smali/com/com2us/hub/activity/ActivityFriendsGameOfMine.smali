.class public Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;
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

    iput v0, p0, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->a:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->a:Z

    new-instance v0, Lcom/com2us/hub/activity/bs;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/bs;-><init>(Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->a:Ljava/lang/Runnable;

    new-instance v0, Lcom/com2us/hub/activity/bu;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/bu;-><init>(Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->b:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;)I
    .locals 1

    iget v0, p0, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->a:I

    return v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;)Lcom/com2us/hub/activity/FriendListViewAdapter;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->a:Lcom/com2us/hub/activity/FriendListViewAdapter;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;)Lcom/com2us/hub/api/ui/ViewChanger;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;)Ljava/lang/Runnable;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->b:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->a:Z

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->a:Z

    return v0
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;)Ljava/lang/Runnable;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->a:Ljava/lang/Runnable;

    return-object v0
.end method


# virtual methods
.method public onBackPressed()V
    .locals 0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    const/4 v4, 0x0

    const-string v0, "R.style.HubTheme"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->setTheme(I)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "R.layout.hub_activity_friends_game"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->setContentView(I)V

    const-string v0, "R.id.navigationTitle"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->a:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->a:Landroid/widget/TextView;

    const-string v1, "R.string.HUB_FRIENDS_STATUS_BAR_1"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "R.string.HUB_FRIENDS_STATUS_BAR_1_FOR_NULL"

    invoke-static {v3}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->getString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-virtual {p0, v1, v2}, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v0, "R.id.hub_friends_game_list"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->a:Landroid/widget/ListView;

    const-string v0, "layout_inflater"

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    const-string v1, "R.layout.hub_item_list_more_data"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/ui/ViewChanger;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->a:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->addFooterView(Landroid/view/View;)V

    new-instance v0, Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/FriendListViewAdapter;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->a:Lcom/com2us/hub/activity/FriendListViewAdapter;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->a:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfGame()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/FriendListViewAdapter;->set(Ljava/util/ArrayList;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->a:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->a:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->a:Landroid/widget/ListView;

    new-instance v1, Lcom/com2us/hub/activity/bv;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/bv;-><init>(Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->a:Landroid/widget/ListView;

    new-instance v1, Lcom/com2us/hub/activity/bw;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/bw;-><init>(Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    const/4 v1, 0x0

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->a:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->a:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->a:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->a:Landroid/widget/ListView;

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->a:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->a:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/FriendListViewAdapter;->destroy()V

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->a:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/util/Util;->recursiveRecycle(Landroid/view/View;)V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->onBackPressed()V

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method protected onResume()V
    .locals 1

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    new-instance v0, Lcom/com2us/hub/activity/bx;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/bx;-><init>(Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
