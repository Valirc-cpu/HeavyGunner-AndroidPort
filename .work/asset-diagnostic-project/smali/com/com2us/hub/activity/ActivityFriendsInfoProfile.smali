.class public Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;
.super Landroid/app/Activity;


# instance fields
.field private a:I

.field private a:Landroid/widget/ImageButton;

.field private a:Landroid/widget/ImageView;

.field private a:Landroid/widget/LinearLayout;

.field private a:Landroid/widget/ListView;

.field private a:Landroid/widget/TextView;

.field private a:Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

.field private a:Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

.field private a:Lcom/com2us/hub/api/resource/User;

.field private a:Lcom/com2us/hub/api/ui/ViewChanger;

.field private a:Z

.field private final b:I

.field private b:Landroid/widget/ImageButton;

.field private b:Landroid/widget/ImageView;

.field private b:Landroid/widget/ListView;

.field private b:Landroid/widget/TextView;

.field private b:Lcom/com2us/hub/api/ui/ViewChanger;

.field private final c:I

.field private c:Landroid/widget/ImageView;

.field private c:Landroid/widget/TextView;

.field private c:Lcom/com2us/hub/api/ui/ViewChanger;

.field private final d:I

.field private d:Landroid/widget/ImageView;

.field private d:Landroid/widget/TextView;

.field private final e:I

.field private e:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v1, 0x0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/16 v0, 0x4c

    iput v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:I

    iput-boolean v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:Z

    iput v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->b:I

    const/4 v0, 0x1

    iput v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->c:I

    const/4 v0, 0x2

    iput v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->d:I

    const/4 v0, 0x3

    iput v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->e:I

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)I
    .locals 1

    iget v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:I

    return v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Landroid/widget/ImageView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Landroid/widget/ListView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:Landroid/widget/ListView;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Landroid/widget/TextView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/api/resource/User;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:Lcom/com2us/hub/api/resource/User;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/api/ui/ViewChanger;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->c:Lcom/com2us/hub/api/ui/ViewChanger;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;Lcom/com2us/hub/api/resource/User;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:Lcom/com2us/hub/api/resource/User;

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:Z

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:Z

    return v0
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Landroid/widget/ImageView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->b:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Landroid/widget/ListView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->b:Landroid/widget/ListView;

    return-object v0
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Landroid/widget/TextView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->b:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/api/ui/ViewChanger;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    return-object v0
.end method

.method static synthetic c(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Landroid/widget/ImageView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->e:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic c(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Landroid/widget/TextView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->c:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic c(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/api/ui/ViewChanger;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->b:Lcom/com2us/hub/api/ui/ViewChanger;

    return-object v0
.end method

.method static synthetic d(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Landroid/widget/ImageView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->d:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic d(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Landroid/widget/TextView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->d:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic e(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Landroid/widget/ImageView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->c:Landroid/widget/ImageView;

    return-object v0
.end method


# virtual methods
.method public clickMoreFriends(Landroid/view/View;)V
    .locals 3

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "user"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "user"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    invoke-virtual {p0, v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public clickMoreGames(Landroid/view/View;)V
    .locals 3

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "user"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "user"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    invoke-virtual {p0, v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public onBackPressed()V
    .locals 0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    const-string v0, "R.style.HubTheme"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->setTheme(I)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 v0, 0x1

    const/high16 v1, 0x42500000    # 52.0f

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    invoke-static {v0, v1, v2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    float-to-int v0, v0

    add-int/lit8 v0, v0, 0x3

    iput v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:I

    const-string v0, "R.layout.hub_activity_friends_info_profile"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->setContentView(I)V

    const-string v0, "R.id.navigationTitle"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:Landroid/widget/TextView;

    const-string v0, "R.id.statusBarFriendsList"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->b:Landroid/widget/TextView;

    const-string v0, "R.id.customButtonContainer"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:Landroid/widget/LinearLayout;

    const-string v0, "R.id.hub_lv_games"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:Landroid/widget/ListView;

    const-string v0, "R.id.hub_lv_friends"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->b:Landroid/widget/ListView;

    const-string v0, "R.id.hub_iv_profile_avatar"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:Landroid/widget/ImageView;

    const-string v0, "R.id.hub_tv_profile_username"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->c:Landroid/widget/TextView;

    const-string v0, "R.id.hub_tv_profile_comment"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->d:Landroid/widget/TextView;

    const-string v0, "R.id.hub_iv_profile_bloodtype"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->b:Landroid/widget/ImageView;

    const-string v0, "R.id.hub_iv_profile_status"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->c:Landroid/widget/ImageView;

    const-string v0, "R.id.hub_iv_profile_country"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->d:Landroid/widget/ImageView;

    const-string v0, "R.id.hub_iv_profile_gender"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->e:Landroid/widget/ImageView;

    const-string v0, "R.id.hub_btn_add_friend"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:Landroid/widget/ImageButton;

    const-string v0, "R.id.hub_btn_delete_friend"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->b:Landroid/widget/ImageButton;

    const-string v0, "R.id.vf_hub_lv_games"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/ui/ViewChanger;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    const-string v0, "R.id.vf_hub_lv_friends"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/ui/ViewChanger;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->b:Lcom/com2us/hub/api/ui/ViewChanger;

    const-string v0, "R.id.hub_friend_btn_flipper"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/ui/ViewChanger;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->c:Lcom/com2us/hub/api/ui/ViewChanger;

    new-instance v0, Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    new-instance v0, Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:Landroid/widget/ListView;

    new-instance v1, Lcom/com2us/hub/activity/bE;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/bE;-><init>(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->b:Landroid/widget/ListView;

    new-instance v1, Lcom/com2us/hub/activity/bF;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/bF;-><init>(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:Landroid/widget/ImageButton;

    new-instance v1, Lcom/com2us/hub/activity/bG;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/bG;-><init>(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->b:Landroid/widget/ImageButton;

    new-instance v1, Lcom/com2us/hub/activity/bM;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/bM;-><init>(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->refreshProfile()V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 4

    const/4 v3, 0x1

    const/4 v2, 0x0

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    move-result v0

    const-string v1, "HOME"

    invoke-interface {p1, v2, v2, v2, v1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    const-string v1, "EXIT"

    invoke-interface {p1, v2, v3, v3, v1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    invoke-interface {p1, v2}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v1

    const v2, 0x1080053

    invoke-interface {v1, v2}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    invoke-interface {p1, v3}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v1

    const v2, 0x1080050

    invoke-interface {v1, v2}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    return v0
.end method

.method protected onDestroy()V
    .locals 3

    const/4 v2, 0x0

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    const-string v0, "mj"

    const-string v1, "ActivityFriendsInfoProfile onDestory"

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->b:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->b:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->b:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->b:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;->destroy()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;->destroy()V

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:Landroid/widget/ImageView;

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->c:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->d:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->b:Landroid/widget/ImageView;

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->c:Landroid/widget/ImageView;

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->d:Landroid/widget/ImageView;

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->e:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:Landroid/widget/ImageButton;

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:Landroid/widget/ImageButton;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->b:Landroid/widget/ImageButton;

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->b:Landroid/widget/ImageButton;

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->b:Lcom/com2us/hub/api/ui/ViewChanger;

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a:Lcom/com2us/hub/api/resource/User;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/util/Util;->recursiveRecycle(Landroid/view/View;)V

    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->setResult(I)V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 3

    const/4 v2, 0x1

    const-string v0, "mj"

    const-string v1, "onKeyDown"

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x4

    if-ne p1, v0, :cond_1

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->onBackPressed()V

    :cond_0
    :goto_0
    return v2

    :cond_1
    const/16 v0, 0x52

    if-ne p1, v0, :cond_0

    goto :goto_0
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 3

    const/4 v0, 0x1

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    invoke-super {p0, p1}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    :goto_0
    return v0

    :pswitch_0
    const-string v1, "mj"

    const-string v2, "onOptionsItemSelected goHome"

    invoke-static {v1, v2}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :pswitch_1
    invoke-static {}, Lcom/com2us/hub/api/ui/Dashboard;->close()Z

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method protected onResume()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    return-void
.end method

.method public refreshProfile()V
    .locals 5

    const/4 v4, 0x3

    new-instance v0, Lcom/com2us/hub/activity/bS;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/bS;-><init>(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->runOnUiThread(Ljava/lang/Runnable;)V

    new-instance v1, Lcom/com2us/hub/api/async/AsyncFriendProfile;

    new-instance v0, Lcom/com2us/hub/activity/bU;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/bU;-><init>(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)V

    invoke-direct {v1, p0, v0}, Lcom/com2us/hub/api/async/AsyncFriendProfile;-><init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendProfile;)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v2

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v3, "user"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    invoke-virtual {v1, v2, v0, v4, v4}, Lcom/com2us/hub/api/async/AsyncFriendProfile;->request(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;II)V

    return-void
.end method
