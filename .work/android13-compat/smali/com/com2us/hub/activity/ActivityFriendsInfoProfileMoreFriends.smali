.class public Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;
.super Landroid/app/Activity;


# instance fields
.field private a:Landroid/widget/ListView;

.field private a:Landroid/widget/TextView;

.field private a:Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

.field private a:Lcom/com2us/hub/api/resource/User;

.field private a:Lcom/com2us/hub/api/ui/ViewChanger;

.field private a:Ljava/lang/Runnable;

.field private a:Ljava/lang/String;

.field private a:Z

.field private b:Ljava/lang/Runnable;

.field public final numOfLoad:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/16 v0, 0xa

    iput v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->numOfLoad:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a:Z

    new-instance v0, Lcom/com2us/hub/activity/cC;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/cC;-><init>(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a:Ljava/lang/Runnable;

    new-instance v0, Lcom/com2us/hub/activity/cE;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/cE;-><init>(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->b:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;)Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a:Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;)Lcom/com2us/hub/api/ui/ViewChanger;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;)Ljava/lang/Runnable;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->b:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a:Z

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a:Z

    return v0
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;)Ljava/lang/Runnable;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a:Ljava/lang/Runnable;

    return-object v0
.end method


# virtual methods
.method public onBackPressed()V
    .locals 0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    const/4 v4, 0x0

    const-string v0, "R.style.HubTheme"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->setTheme(I)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "R.layout.hub_activity_friends_info_profile_more_friends"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->setContentView(I)V

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "user"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a:Lcom/com2us/hub/api/resource/User;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a:Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a:Ljava/lang/String;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a:Ljava/lang/String;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->finish()V

    :cond_0
    const-string v0, "R.id.navigationTitle"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a:Landroid/widget/TextView;

    const-string v1, "R.string.HUB_MYINFO_STATUS_BAR_3"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a:Lcom/com2us/hub/api/resource/User;

    iget-object v3, v3, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    aput-object v3, v2, v4

    invoke-virtual {p0, v1, v2}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v0, "R.id.hub_lv_friends_list"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a:Landroid/widget/ListView;

    const-string v0, "layout_inflater"

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    const-string v1, "R.layout.hub_item_list_more_data"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/ui/ViewChanger;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->addFooterView(Landroid/view/View;)V

    new-instance v0, Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a:Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a:Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a:Landroid/widget/ListView;

    new-instance v1, Lcom/com2us/hub/activity/cF;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/cF;-><init>(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a:Landroid/widget/ListView;

    new-instance v1, Lcom/com2us/hub/activity/cG;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/cG;-><init>(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    const/4 v1, 0x0

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a:Landroid/widget/ListView;

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a:Landroid/widget/TextView;

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a:Ljava/lang/String;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a:Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;->destroy()V

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a:Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a:Lcom/com2us/hub/api/resource/User;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/util/Util;->recursiveRecycle(Landroid/view/View;)V

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->a:Ljava/lang/Runnable;

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->b:Ljava/lang/Runnable;

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;->onBackPressed()V

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method protected onResume()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    return-void
.end method

.method protected onStop()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    return-void
.end method
