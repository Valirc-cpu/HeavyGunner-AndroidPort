.class public Lcom/com2us/hub/activity/ActivityMyInfoEx;
.super Lcom/com2us/hub/activity/HubActivity;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/hub/activity/ActivityMyInfoEx$a;
    }
.end annotation


# static fields
.field public static final CODE_PRIVATE_AVATAR_CROP_FROM_CAMERA:I = 0x7

.field public static final CODE_PRIVATE_AVATAR_PICK_FROM_ALBUM:I = 0x6

.field public static final CODE_PRIVATE_AVATAR_PICK_FROM_CAMERA:I = 0x5

.field public static final CODE_PUBLIC_AVATAR_CROP_FROM_CAMERA:I = 0x4

.field public static final CODE_PUBLIC_AVATAR_PICK_FROM_ALBUM:I = 0x3

.field public static final CODE_PUBLIC_AVATAR_PICK_FROM_CAMERA:I = 0x2

.field public static final CODE_PUBLIC_AVATAR_PICK_FROM_GAME_CHARACTER:I = 0x1

.field private static b:I


# instance fields
.field private a:I

.field private a:Landroid/support/v4/view/PagerTitleStrip;

.field private a:Landroid/support/v4/view/ViewPager;

.field private a:Landroid/widget/ImageView;

.field private a:Landroid/widget/ListView;

.field private a:Landroid/widget/TextView;

.field private a:Lcom/com2us/hub/activity/ActivityMyInfoEx$a;

.field private a:Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

.field private a:Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

.field private a:Lcom/com2us/hub/api/ui/ViewChanger;

.field private a:Lcom/com2us/hub/api/ui/ViewPagerGuide;

.field private a:Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

.field private a:Z

.field private b:Landroid/widget/ListView;

.field private b:Landroid/widget/TextView;

.field private b:Lcom/com2us/hub/api/ui/ViewChanger;

.field private b:Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

.field private c:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x4c

    sput v0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->b:I

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/com2us/hub/activity/HubActivity;-><init>()V

    const/16 v0, 0xa

    iput v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Z

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityMyInfoEx;)I
    .locals 1

    iget v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:I

    return v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityMyInfoEx;)Landroid/widget/ImageView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityMyInfoEx;)Landroid/widget/ListView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Landroid/widget/ListView;

    return-object v0
.end method

.method private a(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 5

    const/4 v4, 0x1

    const/high16 v0, 0x41f00000    # 30.0f

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    invoke-static {v4, v0, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    float-to-int v0, v0

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    invoke-static {v4, v1, v2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v1

    float-to-int v1, v1

    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->getResources()Landroid/content/res/Resources;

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

.method static synthetic a(Lcom/com2us/hub/activity/ActivityMyInfoEx;)Landroid/widget/TextView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityMyInfoEx;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 1

    invoke-direct {p0, p1, p2}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityMyInfoEx;)Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityMyInfoEx;)Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityMyInfoEx;)Lcom/com2us/hub/api/ui/ViewChanger;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityMyInfoEx;)Lcom/com2us/hub/api/ui/ViewPagerGuide;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Lcom/com2us/hub/api/ui/ViewPagerGuide;

    return-object v0
.end method

.method private a(Landroid/view/View;)V
    .locals 5

    const/4 v4, -0x1

    const/4 v3, 0x0

    const/4 v0, 0x1

    const/high16 v1, 0x41f00000    # 30.0f

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    invoke-static {v0, v1, v2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    float-to-int v0, v0

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v1, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p1, v3, v0, v3, v3}, Landroid/view/View;->setPadding(IIII)V

    return-void
.end method

.method private a(Landroid/widget/ListView;)V
    .locals 5

    const/4 v4, -0x1

    const/4 v3, 0x0

    const/4 v0, 0x1

    const/high16 v1, 0x41f00000    # 30.0f

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->getResources()Landroid/content/res/Resources;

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

.method static synthetic a(Lcom/com2us/hub/activity/ActivityMyInfoEx;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a(Landroid/view/View;)V

    return-void
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivityMyInfoEx;)Landroid/widget/ListView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->b:Landroid/widget/ListView;

    return-object v0
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivityMyInfoEx;)Lcom/com2us/hub/api/ui/ViewChanger;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->b:Lcom/com2us/hub/api/ui/ViewChanger;

    return-object v0
.end method


# virtual methods
.method a(IILandroid/content/Intent;)V
    .locals 0

    return-void
.end method

.method public clickBtnLogout(Landroid/view/View;)V
    .locals 1

    iget-boolean v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->doLogout()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Z

    :cond_0
    return-void
.end method

.method public clickEditComment(Landroid/view/View;)V
    .locals 3

    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->getParent()Landroid/app/Activity;

    move-result-object v1

    const-class v2, Lcom/com2us/hub/activity/ActivityAccountEditComment;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public clickEditInfo(Landroid/view/View;)V
    .locals 2

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/com2us/hub/activity/ActivityMyInfoEdit;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public clickGotoClub(Landroid/view/View;)V
    .locals 4

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "R.string.HUB_OPEN_AT_BROWSER"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    new-instance v1, Landroid/widget/ArrayAdapter;

    const v2, 0x1090011

    invoke-direct {v1, p0, v2, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->getParent()Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v2, -0x1

    new-instance v3, Lcom/com2us/hub/activity/eG;

    invoke-direct {v3, p0}, Lcom/com2us/hub/activity/eG;-><init>(Lcom/com2us/hub/activity/ActivityMyInfoEx;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems(Landroid/widget/ListAdapter;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method public clickGotoWall(Landroid/view/View;)V
    .locals 4

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "R.string.HUB_OPEN_AT_BROWSER"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->getString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    new-instance v1, Landroid/widget/ArrayAdapter;

    const v2, 0x1090011

    invoke-direct {v1, p0, v2, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->getParent()Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v2, -0x1

    new-instance v3, Lcom/com2us/hub/activity/eH;

    invoke-direct {v3, p0}, Lcom/com2us/hub/activity/eH;-><init>(Lcom/com2us/hub/activity/ActivityMyInfoEx;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems(Landroid/widget/ListAdapter;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method public clickMoreFriends(Landroid/view/View;)V
    .locals 4

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->getParent()Landroid/app/Activity;

    move-result-object v2

    const-class v3, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreFriends;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "user"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->getParent()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public clickMoreGames(Landroid/view/View;)V
    .locals 4

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->getParent()Landroid/app/Activity;

    move-result-object v2

    const-class v3, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileMoreGames;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "user"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->getParent()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public doLogout()V
    .locals 2

    new-instance v0, Lcom/com2us/hub/activity/eC;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/eC;-><init>(Lcom/com2us/hub/activity/ActivityMyInfoEx;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->runOnUiThread(Ljava/lang/Runnable;)V

    new-instance v0, Lcom/com2us/hub/api/async/AsyncLogout;

    new-instance v1, Lcom/com2us/hub/activity/eD;

    invoke-direct {v1, p0, p0}, Lcom/com2us/hub/activity/eD;-><init>(Lcom/com2us/hub/activity/ActivityMyInfoEx;Landroid/app/Activity;)V

    invoke-direct {v0, p0, v1}, Lcom/com2us/hub/api/async/AsyncLogout;-><init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateLogout;)V

    invoke-virtual {v0}, Lcom/com2us/hub/api/async/AsyncLogout;->request()V

    return-void
.end method

.method public onBackPressed()V
    .locals 1

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->getParent()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getParent()Landroid/app/Activity;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/TabController;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/TabController;->closeHub()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    const-string v0, "R.style.HubTheme"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->setTheme(I)V

    invoke-super {p0, p1}, Lcom/com2us/hub/activity/HubActivity;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "R.layout.hub_activity_my_info_ex"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->setContentView(I)V

    const/4 v0, 0x1

    const/high16 v1, 0x42500000    # 52.0f

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    invoke-static {v0, v1, v2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    float-to-int v0, v0

    add-int/lit8 v0, v0, 0x3

    sput v0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->b:I

    const-string v0, "mj"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "cell height is :"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v2, Lcom/com2us/hub/activity/ActivityMyInfoEx;->b:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    const-string v0, "R.id.navigationTitle"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Landroid/widget/TextView;

    iget-object v2, v1, Lcom/com2us/hub/api/resource/CurrentUser;->nickname:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v0, "R.id.iv_public"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Landroid/widget/ImageView;

    const-string v0, "R.id.hub_username"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->b:Landroid/widget/TextView;

    const-string v0, "R.id.hub_comment"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->c:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->b:Landroid/widget/TextView;

    iget-object v2, v1, Lcom/com2us/hub/api/resource/CurrentUser;->nickname:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->c:Landroid/widget/TextView;

    iget-object v1, v1, Lcom/com2us/hub/api/resource/CurrentUser;->comment:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/com2us/hub/activity/ey;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/ey;-><init>(Lcom/com2us/hub/activity/ActivityMyInfoEx;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Landroid/widget/ImageView;

    new-instance v1, Lcom/com2us/hub/activity/eI;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/eI;-><init>(Lcom/com2us/hub/activity/ActivityMyInfoEx;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v0, "R.id.hub_viewpager_myinfo"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v4/view/ViewPager;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Landroid/support/v4/view/ViewPager;

    const-string v0, "R.id.hub_pagertitlestrip_myinfo"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v4/view/PagerTitleStrip;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Landroid/support/v4/view/PagerTitleStrip;

    new-instance v0, Lcom/com2us/hub/activity/ActivityMyInfoEx$a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/com2us/hub/activity/ActivityMyInfoEx$a;-><init>(Lcom/com2us/hub/activity/ActivityMyInfoEx;Lcom/com2us/hub/activity/ActivityMyInfoEx$a;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Lcom/com2us/hub/activity/ActivityMyInfoEx$a;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Landroid/support/v4/view/ViewPager;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Lcom/com2us/hub/activity/ActivityMyInfoEx$a;

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    new-instance v0, Landroid/widget/ListView;

    invoke-direct {v0, p0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Landroid/widget/ListView;

    new-instance v0, Landroid/widget/ListView;

    invoke-direct {v0, p0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->b:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Landroid/widget/ListView;

    invoke-direct {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a(Landroid/widget/ListView;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->b:Landroid/widget/ListView;

    invoke-direct {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a(Landroid/widget/ListView;)V

    const-string v0, "R.id.vf_more_games"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/ui/ViewChanger;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    const-string v0, "R.id.vf_more_friends"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/ui/ViewChanger;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->b:Lcom/com2us/hub/api/ui/ViewChanger;

    new-instance v0, Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    new-instance v0, Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    new-instance v0, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Landroid/widget/ListView;

    new-instance v2, Lcom/com2us/hub/activity/eJ;

    invoke-direct {v2, p0}, Lcom/com2us/hub/activity/eJ;-><init>(Lcom/com2us/hub/activity/ActivityMyInfoEx;)V

    invoke-direct {v0, p0, v1, v2}, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;-><init>(Landroid/app/Activity;Landroid/widget/ListView;Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListViewDelegate;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->b:Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->b:Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    new-instance v0, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->b:Landroid/widget/ListView;

    new-instance v2, Lcom/com2us/hub/activity/eO;

    invoke-direct {v2, p0}, Lcom/com2us/hub/activity/eO;-><init>(Lcom/com2us/hub/activity/ActivityMyInfoEx;)V

    invoke-direct {v0, p0, v1, v2}, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;-><init>(Landroid/app/Activity;Landroid/widget/ListView;Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListViewDelegate;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->b:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->b:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Landroid/widget/ListView;

    new-instance v1, Lcom/com2us/hub/activity/eT;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/eT;-><init>(Lcom/com2us/hub/activity/ActivityMyInfoEx;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->b:Landroid/widget/ListView;

    new-instance v1, Lcom/com2us/hub/activity/eU;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/eU;-><init>(Lcom/com2us/hub/activity/ActivityMyInfoEx;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    new-instance v0, Lcom/com2us/hub/api/ui/ViewPagerGuide;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Landroid/support/v4/view/ViewPager;

    invoke-direct {v0, p0, v1}, Lcom/com2us/hub/api/ui/ViewPagerGuide;-><init>(Landroid/app/Activity;Landroid/support/v4/view/ViewPager;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Lcom/com2us/hub/api/ui/ViewPagerGuide;

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;->destroy()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a:Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;->destroy()V

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/util/Util;->recursiveRecycle(Landroid/view/View;)V

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onDestroy()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->onBackPressed()V

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 2

    invoke-super {p0, p1}, Lcom/com2us/hub/activity/HubActivity;->onNewIntent(Landroid/content/Intent;)V

    const-string v0, "refresh"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    const-string v0, "target"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    :cond_0
    return-void
.end method

.method protected onPause()V
    .locals 4

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onPause()V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/eB;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/eB;-><init>(Lcom/com2us/hub/activity/ActivityMyInfoEx;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected onRestart()V
    .locals 0

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onRestart()V

    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Bundle;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/com2us/hub/activity/HubActivity;->onRestoreInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method protected onResume()V
    .locals 4

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onResume()V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->isUserLoggedIn()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Lcom/com2us/hub/activity/eY;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/eY;-><init>(Lcom/com2us/hub/activity/ActivityMyInfoEx;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_0
    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/eA;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/eA;-><init>(Lcom/com2us/hub/activity/ActivityMyInfoEx;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_0
    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->b:Landroid/widget/TextView;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->b:Landroid/widget/TextView;

    iget-object v2, v0, Lcom/com2us/hub/api/resource/CurrentUser;->nickname:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->c:Landroid/widget/TextView;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityMyInfoEx;->c:Landroid/widget/TextView;

    iget-object v2, v0, Lcom/com2us/hub/api/resource/CurrentUser;->comment:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getPubavatarBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/fa;

    invoke-direct {v1, p0, v0}, Lcom/com2us/hub/activity/fa;-><init>(Lcom/com2us/hub/activity/ActivityMyInfoEx;Landroid/graphics/Bitmap;)V

    invoke-virtual {p0, v1}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/com2us/hub/activity/HubActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method protected onStart()V
    .locals 3

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onStart()V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->isUserLoggedIn()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "isUILogin"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "mj"

    const-string v1, "isUILogin true"

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void

    :cond_0
    const-string v0, "mj"

    const-string v1, "isUILogin false"

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method protected onStop()V
    .locals 0

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onStop()V

    return-void
.end method

.method public refreshProfile()V
    .locals 4

    const/4 v3, 0x3

    new-instance v0, Lcom/com2us/hub/api/async/AsyncFriendProfile;

    new-instance v1, Lcom/com2us/hub/activity/eV;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/eV;-><init>(Lcom/com2us/hub/activity/ActivityMyInfoEx;)V

    invoke-direct {v0, p0, v1}, Lcom/com2us/hub/api/async/AsyncFriendProfile;-><init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendProfile;)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    iget-object v2, v1, Lcom/com2us/hub/api/resource/CurrentUser;->uid:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3, v3}, Lcom/com2us/hub/api/async/AsyncFriendProfile;->request(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;II)V

    return-void
.end method
