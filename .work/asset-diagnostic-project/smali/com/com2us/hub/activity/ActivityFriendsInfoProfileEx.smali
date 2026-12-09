.class public Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;
.super Landroid/app/Activity;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx$a;
    }
.end annotation


# instance fields
.field private a:I

.field private a:Landroid/support/v4/view/PagerTitleStrip;

.field private a:Landroid/support/v4/view/ViewPager;

.field private a:Landroid/widget/ImageButton;

.field private a:Landroid/widget/ImageView;

.field private a:Landroid/widget/LinearLayout;

.field private a:Landroid/widget/ListView;

.field private a:Landroid/widget/TextView;

.field private a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx$a;

.field private a:Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

.field private a:Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

.field private a:Lcom/com2us/hub/api/resource/User;

.field private a:Lcom/com2us/hub/api/ui/ViewChanger;

.field private a:Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

.field private a:Z

.field private b:I

.field private b:Landroid/widget/ImageButton;

.field private b:Landroid/widget/ImageView;

.field private b:Landroid/widget/ListView;

.field private b:Landroid/widget/TextView;

.field private b:Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

.field private final c:I

.field private c:Landroid/widget/ImageView;

.field private c:Landroid/widget/TextView;

.field private final d:I

.field private d:Landroid/widget/ImageView;

.field private final e:I

.field private e:Landroid/widget/ImageView;

.field private final f:I


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v1, 0x0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/16 v0, 0xa

    iput v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:I

    const/16 v0, 0x4c

    iput v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->b:I

    iput-boolean v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Z

    iput v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->c:I

    const/4 v0, 0x1

    iput v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->d:I

    const/4 v0, 0x2

    iput v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->e:I

    const/4 v0, 0x3

    iput v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->f:I

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)I
    .locals 1

    iget v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:I

    return v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Landroid/support/v4/view/ViewPager;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Landroid/support/v4/view/ViewPager;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Landroid/widget/ImageView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Landroid/widget/ListView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Landroid/widget/ListView;

    return-object v0
.end method

.method private a(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 5

    const/4 v4, 0x1

    const/high16 v0, 0x41f00000    # 30.0f

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    invoke-static {v4, v0, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    float-to-int v0, v0

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    invoke-static {v4, v1, v2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v1

    float-to-int v1, v1

    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    invoke-static {v4, v2, v3}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v2

    float-to-int v2, v2

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v4, -0x767677

    invoke-static {v4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    const/16 v4, 0x30

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    int-to-float v2, v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v2, 0x0

    invoke-virtual {v3, v1, v0, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v3
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Landroid/widget/TextView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 1

    invoke-direct {p0, p1, p2}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/resource/User;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Lcom/com2us/hub/api/resource/User;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/ui/ViewChanger;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    return-object v0
.end method

.method private a(Landroid/widget/ListView;)V
    .locals 5

    const/4 v4, -0x1

    const/4 v3, 0x0

    const/4 v0, 0x1

    const/high16 v1, 0x41f00000    # 30.0f

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    invoke-static {v0, v1, v2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    float-to-int v0, v0

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v1, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p1, v3, v0, v3, v3}, Landroid/widget/ListView;->setPadding(IIII)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p1, v3}, Landroid/widget/ListView;->setCacheColorHint(I)V

    invoke-virtual {p1, v3}, Landroid/widget/ListView;->setDrawSelectorOnTop(Z)V

    const v0, 0x106000d

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setSelector(I)V

    invoke-virtual {p1, v3}, Landroid/widget/ListView;->setFocusable(Z)V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;Lcom/com2us/hub/api/resource/User;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Lcom/com2us/hub/api/resource/User;

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Z

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Z

    return v0
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Landroid/widget/ImageView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->b:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Landroid/widget/ListView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->b:Landroid/widget/ListView;

    return-object v0
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Landroid/widget/TextView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->b:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic c(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Landroid/widget/ImageView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->e:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic c(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Landroid/widget/TextView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->c:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic d(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Landroid/widget/ImageView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->d:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic e(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Landroid/widget/ImageView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->c:Landroid/widget/ImageView;

    return-object v0
.end method


# virtual methods
.method public clickMoreFriends(Landroid/view/View;)V
    .locals 3

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->getIntent()Landroid/content/Intent;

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

    invoke-virtual {p0, v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public clickMoreGames(Landroid/view/View;)V
    .locals 3

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->getIntent()Landroid/content/Intent;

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

    invoke-virtual {p0, v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public onBackPressed()V
    .locals 0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    const-string v0, "R.style.HubTheme"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->setTheme(I)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "user"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Lcom/com2us/hub/api/resource/User;

    const/4 v0, 0x1

    const/high16 v1, 0x42500000    # 52.0f

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    invoke-static {v0, v1, v2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    float-to-int v0, v0

    add-int/lit8 v0, v0, 0x3

    iput v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->b:I

    const-string v0, "R.layout.hub_activity_friends_info_profile_ex"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->setContentView(I)V

    const-string v0, "R.id.hub_viewpager_profile"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v4/view/ViewPager;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Landroid/support/v4/view/ViewPager;

    const-string v0, "R.id.hub_pagertitlestrip_profile"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v4/view/PagerTitleStrip;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Landroid/support/v4/view/PagerTitleStrip;

    new-instance v0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx$a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx$a;-><init>(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx$a;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx$a;

    const-string v0, "R.id.navigationTitle"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Landroid/widget/TextView;

    const-string v0, "R.id.customButtonContainer"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Landroid/widget/LinearLayout;

    new-instance v0, Landroid/widget/ListView;

    invoke-direct {v0, p0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Landroid/widget/ListView;

    new-instance v0, Landroid/widget/ListView;

    invoke-direct {v0, p0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->b:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Landroid/widget/ListView;

    invoke-direct {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Landroid/widget/ListView;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->b:Landroid/widget/ListView;

    invoke-direct {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Landroid/widget/ListView;)V

    const-string v0, "R.id.hub_iv_profile_avatar"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Landroid/widget/ImageView;

    new-instance v1, Lcom/com2us/hub/activity/bZ;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/bZ;-><init>(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v0, "R.id.hub_tv_profile_username"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->b:Landroid/widget/TextView;

    const-string v0, "R.id.hub_tv_profile_comment"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->c:Landroid/widget/TextView;

    const-string v0, "R.id.hub_iv_profile_bloodtype"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->b:Landroid/widget/ImageView;

    const-string v0, "R.id.hub_iv_profile_status"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->c:Landroid/widget/ImageView;

    const-string v0, "R.id.hub_iv_profile_country"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->d:Landroid/widget/ImageView;

    const-string v0, "R.id.hub_iv_profile_gender"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->e:Landroid/widget/ImageView;

    const-string v0, "R.id.hub_btn_add_friend"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Landroid/widget/ImageButton;

    const-string v0, "R.id.hub_btn_delete_friend"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->b:Landroid/widget/ImageButton;

    const-string v0, "R.id.hub_friend_btn_flipper"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/ui/ViewChanger;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    new-instance v0, Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    new-instance v0, Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Landroid/widget/ListView;

    new-instance v1, Lcom/com2us/hub/activity/ca;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/ca;-><init>(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->b:Landroid/widget/ListView;

    new-instance v1, Lcom/com2us/hub/activity/cb;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/cb;-><init>(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    new-instance v0, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Landroid/widget/ListView;

    new-instance v2, Lcom/com2us/hub/activity/cc;

    invoke-direct {v2, p0}, Lcom/com2us/hub/activity/cc;-><init>(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)V

    invoke-direct {v0, p0, v1, v2}, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;-><init>(Landroid/app/Activity;Landroid/widget/ListView;Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListViewDelegate;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

    new-instance v0, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->b:Landroid/widget/ListView;

    new-instance v2, Lcom/com2us/hub/activity/cg;

    invoke-direct {v2, p0}, Lcom/com2us/hub/activity/cg;-><init>(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)V

    invoke-direct {v0, p0, v1, v2}, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;-><init>(Landroid/app/Activity;Landroid/widget/ListView;Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListViewDelegate;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->b:Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Landroid/support/v4/view/ViewPager;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx$a;

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->b:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->b:Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->b:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Landroid/widget/ImageButton;

    new-instance v1, Lcom/com2us/hub/activity/ck;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/ck;-><init>(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->b:Landroid/widget/ImageButton;

    new-instance v1, Lcom/com2us/hub/activity/cq;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/cq;-><init>(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->refreshProfile()V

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

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->b:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->b:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->b:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;->destroy()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;->destroy()V

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Landroid/widget/ImageView;

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->b:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->c:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->b:Landroid/widget/ImageView;

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->c:Landroid/widget/ImageView;

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->d:Landroid/widget/ImageView;

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->e:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Landroid/widget/ImageButton;

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Landroid/widget/ImageButton;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->b:Landroid/widget/ImageButton;

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->b:Landroid/widget/ImageButton;

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a:Lcom/com2us/hub/api/resource/User;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/util/Util;->recursiveRecycle(Landroid/view/View;)V

    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->setResult(I)V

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

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->onBackPressed()V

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

    new-instance v1, Lcom/com2us/hub/api/async/AsyncFriendProfile;

    new-instance v0, Lcom/com2us/hub/activity/cw;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/cw;-><init>(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)V

    invoke-direct {v1, p0, v0}, Lcom/com2us/hub/api/async/AsyncFriendProfile;-><init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendProfile;)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v2

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v3, "user"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    invoke-virtual {v1, v2, v0, v4, v4}, Lcom/com2us/hub/api/async/AsyncFriendProfile;->request(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;II)V

    return-void
.end method
