.class public Lcom/com2us/hub/activity/ActivityFriendsInfoGame;
.super Landroid/app/Activity;


# static fields
.field public static numOfLoad:I


# instance fields
.field private a:Landroid/widget/ImageView;

.field private a:Landroid/widget/ListView;

.field private a:Landroid/widget/TextView;

.field private a:Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

.field private a:Lcom/com2us/hub/api/resource/GameItem;

.field private a:Lcom/com2us/hub/api/ui/ViewChanger;

.field private a:Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

.field private a:Z

.field private b:Landroid/widget/TextView;

.field private c:Landroid/widget/TextView;

.field private d:Landroid/widget/TextView;

.field public imageLoader:Lcom/com2us/hub/httpclient/ImageLoader;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0xa

    sput v0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->numOfLoad:I

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->imageLoader:Lcom/com2us/hub/httpclient/ImageLoader;

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoGame;)Landroid/widget/ListView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Landroid/widget/ListView;

    return-object v0
.end method

.method private a(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 5

    const/4 v4, 0x1

    const/high16 v0, 0x41f00000    # 30.0f

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    invoke-static {v4, v0, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    float-to-int v0, v0

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    invoke-static {v4, v1, v2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v1

    float-to-int v1, v1

    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->getResources()Landroid/content/res/Resources;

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

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoGame;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 1

    invoke-direct {p0, p1, p2}, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoGame;)Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsInfoGame;)Lcom/com2us/hub/api/resource/GameItem;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Lcom/com2us/hub/api/resource/GameItem;

    return-object v0
.end method


# virtual methods
.method public clickGameDesc(Landroid/view/View;)V
    .locals 2

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Lcom/com2us/hub/api/resource/GameItem;

    iget-object v1, v1, Lcom/com2us/hub/api/resource/GameItem;->descriptionurl:Ljava/lang/String;

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public onBackPressed()V
    .locals 0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    const-string v0, "R.style.HubTheme"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->setTheme(I)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "R.layout.hub_activity_friends_info_game"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->setContentView(I)V

    const-string v0, "R.id.hub_lv_friends_list"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Landroid/widget/ListView;

    const-string v0, "R.id.hub_status_bar_gamename"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->d:Landroid/widget/TextView;

    new-instance v0, Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Landroid/widget/ListView;

    new-instance v1, Lcom/com2us/hub/activity/by;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/by;-><init>(Lcom/com2us/hub/activity/ActivityFriendsInfoGame;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    new-instance v0, Lcom/com2us/hub/httpclient/ImageLoader;

    const-string v1, "R.drawable.state_games_gameicon_onload"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    sget-object v2, Lcom/com2us/hub/api/resource/LocalStorage;->IMAGE_CACHE_DIR:Ljava/lang/String;

    new-instance v3, Lcom/com2us/hub/activity/bz;

    invoke-direct {v3, p0}, Lcom/com2us/hub/activity/bz;-><init>(Lcom/com2us/hub/activity/ActivityFriendsInfoGame;)V

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/com2us/hub/httpclient/ImageLoader;-><init>(Landroid/content/Context;ILjava/lang/String;Lcom/com2us/hub/httpclient/ImageLoaderDelegate;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->imageLoader:Lcom/com2us/hub/httpclient/ImageLoader;

    const-string v0, "R.id.navigationTitle"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Landroid/widget/TextView;

    const-string v0, "R.id.hub_game_icon"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Landroid/widget/ImageView;

    const-string v0, "R.id.hub_game_name"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->b:Landroid/widget/TextView;

    const-string v0, "R.id.hub_game_publisher"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->c:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "gameItem"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/GameItem;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Lcom/com2us/hub/api/resource/GameItem;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Lcom/com2us/hub/api/resource/GameItem;

    iget-object v1, v1, Lcom/com2us/hub/api/resource/GameItem;->gamename:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->b:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Lcom/com2us/hub/api/resource/GameItem;

    iget-object v1, v1, Lcom/com2us/hub/api/resource/GameItem;->gamename:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->d:Landroid/widget/TextView;

    const-string v1, "R.string.HUB_FRIENDS_STATUS_BAR_1"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Lcom/com2us/hub/api/resource/GameItem;

    iget-object v4, v4, Lcom/com2us/hub/api/resource/GameItem;->gamename:Ljava/lang/String;

    aput-object v4, v2, v3

    invoke-virtual {p0, v1, v2}, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Lcom/com2us/hub/api/resource/GameItem;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/GameItem;->publisher:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Lcom/com2us/hub/api/resource/GameItem;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/GameItem;->publisher:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->c:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_0
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Lcom/com2us/hub/api/resource/GameItem;

    iget-object v1, v1, Lcom/com2us/hub/api/resource/GameItem;->iconimageurl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->imageLoader:Lcom/com2us/hub/httpclient/ImageLoader;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Lcom/com2us/hub/api/resource/GameItem;

    iget-object v1, v1, Lcom/com2us/hub/api/resource/GameItem;->iconimageurl:Ljava/lang/String;

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Landroid/widget/ImageView;

    invoke-virtual {v0, v1, p0, v2}, Lcom/com2us/hub/httpclient/ImageLoader;->bindImage(Ljava/lang/String;Landroid/app/Activity;Landroid/widget/ImageView;)V

    new-instance v0, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Landroid/widget/ListView;

    new-instance v2, Lcom/com2us/hub/activity/bA;

    invoke-direct {v2, p0}, Lcom/com2us/hub/activity/bA;-><init>(Lcom/com2us/hub/activity/ActivityFriendsInfoGame;)V

    invoke-direct {v0, p0, v1, v2}, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;-><init>(Landroid/app/Activity;Landroid/widget/ListView;Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListViewDelegate;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void

    :cond_1
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->c:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Lcom/com2us/hub/api/resource/GameItem;

    iget-object v1, v1, Lcom/com2us/hub/api/resource/GameItem;->publisher:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0
.end method

.method protected onDestroy()V
    .locals 3

    const/4 v2, 0x0

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->removeFooterView(Landroid/view/View;)Z

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Landroid/widget/ListView;

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;->destroy()V

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Landroid/widget/ImageView;

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->b:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->c:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a:Lcom/com2us/hub/api/resource/GameItem;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->imageLoader:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-virtual {v0}, Lcom/com2us/hub/httpclient/ImageLoader;->destroy()V

    iput-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->imageLoader:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->getWindow()Landroid/view/Window;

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

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->onBackPressed()V

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method protected onResume()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    return-void
.end method
