.class public Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;
.super Landroid/app/Activity;


# static fields
.field private static final a:I = 0xa


# instance fields
.field private a:Landroid/widget/ListView;

.field private a:Landroid/widget/TextView;

.field private a:Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

.field private a:Lcom/com2us/hub/api/resource/User;

.field private a:Lcom/com2us/hub/api/ui/ViewChanger;

.field private a:Ljava/lang/Runnable;

.field private a:Ljava/lang/String;

.field private a:Z

.field private b:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a:Z

    new-instance v0, Lcom/com2us/hub/activity/cH;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/cH;-><init>(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a:Ljava/lang/Runnable;

    new-instance v0, Lcom/com2us/hub/activity/cJ;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/cJ;-><init>(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->b:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;)Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a:Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;)Lcom/com2us/hub/api/ui/ViewChanger;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;)Ljava/lang/Runnable;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->b:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a:Z

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a:Z

    return v0
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;)Ljava/lang/Runnable;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a:Ljava/lang/Runnable;

    return-object v0
.end method


# virtual methods
.method public onBackPressed()V
    .locals 0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    const-string v0, "R.style.HubTheme"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->setTheme(I)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "R.layout.hub_activity_friends_info_profile_more_games"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->setContentView(I)V

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "user"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a:Lcom/com2us/hub/api/resource/User;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a:Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a:Ljava/lang/String;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a:Ljava/lang/String;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->finish()V

    :cond_0
    const-string v0, "R.id.navigationTitle"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a:Landroid/widget/TextView;

    const-string v1, "R.string.HUB_MYINFO_STATUS_BAR_2"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v0, "R.id.hub_lv_games_list"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a:Landroid/widget/ListView;

    const-string v0, "layout_inflater"

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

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

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->addFooterView(Landroid/view/View;)V

    new-instance v0, Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a:Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a:Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a:Landroid/widget/ListView;

    new-instance v1, Lcom/com2us/hub/activity/cK;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/cK;-><init>(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a:Landroid/widget/ListView;

    new-instance v1, Lcom/com2us/hub/activity/cL;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/cL;-><init>(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    const/4 v1, 0x0

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a:Landroid/widget/ListView;

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a:Landroid/widget/TextView;

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a:Ljava/lang/String;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a:Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;->destroy()V

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a:Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a:Lcom/com2us/hub/api/resource/User;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/util/Util;->recursiveRecycle(Landroid/view/View;)V

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->a:Ljava/lang/Runnable;

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->b:Ljava/lang/Runnable;

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->onBackPressed()V

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method protected onResume()V
    .locals 1

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    new-instance v0, Lcom/com2us/hub/activity/cM;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/cM;-><init>(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
