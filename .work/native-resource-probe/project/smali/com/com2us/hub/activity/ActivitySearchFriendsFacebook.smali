.class public Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;
.super Landroid/app/Activity;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;,
        Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$b;,
        Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FbAPIsAuthListener;,
        Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FbAPIsLogoutListener;,
        Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;
    }
.end annotation


# static fields
.field static final a:I = 0x0

.field private static final a:Ljava/lang/String; = "220939617972895"

.field private static final a:[Ljava/lang/String;

.field static final b:I = 0x1

.field private static final b:Ljava/lang/String; = "b96319ea1a7dd640dae8ecb99447fed5"

.field private static final b:[Ljava/lang/String;


# instance fields
.field private a:Landroid/app/Activity;

.field private a:Landroid/support/v4/view/PagerTitleStrip;

.field private a:Landroid/support/v4/view/ViewPager;

.field private a:Landroid/widget/ListView;

.field private a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;

.field private a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$b;

.field private a:Lcom/com2us/hub/activity/gU;

.field private a:Lcom/com2us/hub/activity/gW;

.field private a:Lcom/com2us/hub/api/ui/ViewChanger;

.field private a:Lcom/com2us/hub/facebook/AsyncFacebookRunner;

.field private a:Lcom/com2us/hub/facebook/Facebook;

.field private a:Lcom/com2us/hub/facebook/LoginButton;

.field private b:Landroid/widget/ListView;

.field private b:Lcom/com2us/hub/activity/gW;

.field private b:Lcom/com2us/hub/api/ui/ViewChanger;

.field private c:Lcom/com2us/hub/api/ui/ViewChanger;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "Update Status"

    aput-object v1, v0, v3

    const-string v1, "App Requests"

    aput-object v1, v0, v4

    const-string v1, "Get Friends"

    aput-object v1, v0, v5

    const-string v1, "Upload Photo"

    aput-object v1, v0, v6

    const-string v1, "Place Check-in"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "Run FQL Query"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "Graph API Explorer"

    aput-object v2, v0, v1

    sput-object v0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:[Ljava/lang/String;

    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "offline_access"

    aput-object v1, v0, v3

    const-string v1, "publish_stream"

    aput-object v1, v0, v4

    const-string v1, "user_photos"

    aput-object v1, v0, v5

    const-string v1, "read_friendlists"

    aput-object v1, v0, v6

    const-string v1, "friends_photos"

    aput-object v1, v0, v7

    sput-object v0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->b:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Lcom/com2us/hub/activity/gW;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->b:Lcom/com2us/hub/activity/gW;

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Landroid/app/Activity;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Landroid/app/Activity;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Landroid/support/v4/view/ViewPager;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Landroid/support/v4/view/ViewPager;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Landroid/widget/ListView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Landroid/widget/ListView;

    return-object v0
.end method

.method private a(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 5

    const/4 v4, 0x1

    const/high16 v0, 0x42200000    # 40.0f

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    invoke-static {v4, v0, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    float-to-int v0, v0

    const/high16 v1, 0x41700000    # 15.0f

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    invoke-static {v4, v1, v2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v1

    float-to-int v1, v1

    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->getResources()Landroid/content/res/Resources;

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

.method static synthetic a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 1

    invoke-direct {p0, p1, p2}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;

    return-object v0
.end method

.method private a()Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$b;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$b;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Lcom/com2us/hub/activity/gW;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Lcom/com2us/hub/activity/gW;

    return-object v0
.end method

.method private a(Landroid/widget/ListView;)V
    .locals 5

    const/4 v4, -0x1

    const/4 v3, 0x0

    const/4 v0, 0x1

    const/high16 v1, 0x41f00000    # 30.0f

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->getResources()Landroid/content/res/Resources;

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

.method private a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$b;)V
    .locals 4

    const/16 v2, 0x8

    iput-object p1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$b;

    invoke-direct {p0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a()Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$b;

    move-result-object v0

    sget-object v1, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$b;->b:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$b;

    if-ne v0, v1, :cond_1

    const-string v0, "R.id.hub_fb_btn_login"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    const-string v0, "select name, uid, pic_square from user where uid in (select uid2 from friend where uid1=me()) order by name"

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "method"

    const-string v3, "fql.query"

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "query"

    invoke-virtual {v1, v2, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Lcom/com2us/hub/facebook/AsyncFacebookRunner;

    const/4 v2, 0x0

    new-instance v3, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;

    invoke-direct {v3, p0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FriendsRequestListener;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)V

    invoke-virtual {v0, v2, v1, v3}, Lcom/com2us/hub/facebook/AsyncFacebookRunner;->request(Ljava/lang/String;Landroid/os/Bundle;Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Landroid/app/Activity;

    new-instance v1, Lcom/com2us/hub/activity/fV;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/fV;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-direct {p0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a()Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$b;

    move-result-object v0

    sget-object v1, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$b;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$b;

    if-ne v0, v1, :cond_2

    const-string v0, "R.id.hub_fb_btn_login"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Landroid/app/Activity;

    new-instance v1, Lcom/com2us/hub/activity/fW;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/fW;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_2
    invoke-direct {p0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a()Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$b;

    move-result-object v0

    sget-object v1, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$b;->c:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$b;

    if-ne v0, v1, :cond_0

    const-string v0, "R.id.hub_fb_btn_login"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Landroid/app/Activity;

    new-instance v1, Lcom/com2us/hub/activity/fX;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/fX;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$b;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$b;)V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;Lcom/com2us/hub/activity/gW;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Lcom/com2us/hub/activity/gW;

    return-void
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Landroid/widget/ListView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->b:Landroid/widget/ListView;

    return-object v0
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Lcom/com2us/hub/activity/gW;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->b:Lcom/com2us/hub/activity/gW;

    return-object v0
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;Lcom/com2us/hub/activity/gW;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->b:Lcom/com2us/hub/activity/gW;

    return-void
.end method


# virtual methods
.method public clickAcceptToYou(Landroid/view/View;)V
    .locals 8

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Landroid/widget/ListView;

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Lcom/com2us/hub/activity/gW;

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v3

    invoke-virtual {v3}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v3

    invoke-virtual {v2, v0}, Lcom/com2us/hub/activity/gW;->a(I)Lcom/com2us/hub/api/resource/User;

    move-result-object v4

    if-nez v4, :cond_0

    :goto_0
    return-void

    :cond_0
    new-instance v5, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;

    iget-object v6, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Landroid/app/Activity;

    new-instance v7, Lcom/com2us/hub/activity/ge;

    invoke-direct {v7, p0, v2, v0, v1}, Lcom/com2us/hub/activity/ge;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;Lcom/com2us/hub/activity/gW;ILandroid/widget/ListView;)V

    invoke-direct {v5, v6, v7}, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;-><init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestAction;)V

    iget-object v4, v4, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    sget-object v6, Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;->HubFriendRequestActionType_Accept:Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;

    invoke-virtual {v5, v3, v4, v6}, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;->request(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;)V

    iget-object v3, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Landroid/app/Activity;

    new-instance v4, Lcom/com2us/hub/activity/fG;

    invoke-direct {v4, p0, v2, v0, v1}, Lcom/com2us/hub/activity/fG;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;Lcom/com2us/hub/activity/gW;ILandroid/widget/ListView;)V

    invoke-virtual {v3, v4}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method public clickCancelToYou(Landroid/view/View;)V
    .locals 8

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Landroid/widget/ListView;

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Lcom/com2us/hub/activity/gW;

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v3

    invoke-virtual {v3}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v3

    invoke-virtual {v2, v0}, Lcom/com2us/hub/activity/gW;->a(I)Lcom/com2us/hub/api/resource/User;

    move-result-object v4

    if-nez v4, :cond_0

    :goto_0
    return-void

    :cond_0
    new-instance v5, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;

    iget-object v6, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Landroid/app/Activity;

    new-instance v7, Lcom/com2us/hub/activity/fN;

    invoke-direct {v7, p0, v2, v0, v1}, Lcom/com2us/hub/activity/fN;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;Lcom/com2us/hub/activity/gW;ILandroid/widget/ListView;)V

    invoke-direct {v5, v6, v7}, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;-><init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestAction;)V

    iget-object v4, v4, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    sget-object v6, Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;->HubFriendRequestActionType_Cancel:Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;

    invoke-virtual {v5, v3, v4, v6}, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;->request(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;)V

    iget-object v3, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Landroid/app/Activity;

    new-instance v4, Lcom/com2us/hub/activity/fS;

    invoke-direct {v4, p0, v2, v0, v1}, Lcom/com2us/hub/activity/fS;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;Lcom/com2us/hub/activity/gW;ILandroid/widget/ListView;)V

    invoke-virtual {v3, v4}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method public clickDenyToYou(Landroid/view/View;)V
    .locals 8

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Landroid/widget/ListView;

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Lcom/com2us/hub/activity/gW;

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v3

    invoke-virtual {v3}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v3

    invoke-virtual {v2, v0}, Lcom/com2us/hub/activity/gW;->a(I)Lcom/com2us/hub/api/resource/User;

    move-result-object v4

    if-nez v4, :cond_0

    :goto_0
    return-void

    :cond_0
    new-instance v5, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;

    iget-object v6, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Landroid/app/Activity;

    new-instance v7, Lcom/com2us/hub/activity/fY;

    invoke-direct {v7, p0, v2, v0, v1}, Lcom/com2us/hub/activity/fY;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;Lcom/com2us/hub/activity/gW;ILandroid/widget/ListView;)V

    invoke-direct {v5, v6, v7}, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;-><init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestAction;)V

    iget-object v4, v4, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    sget-object v6, Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;->HubFriendRequestActionType_Deny:Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;

    invoke-virtual {v5, v3, v4, v6}, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;->request(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;)V

    iget-object v3, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Landroid/app/Activity;

    new-instance v4, Lcom/com2us/hub/activity/gd;

    invoke-direct {v4, p0, v2, v0, v1}, Lcom/com2us/hub/activity/gd;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;Lcom/com2us/hub/activity/gW;ILandroid/widget/ListView;)V

    invoke-virtual {v3, v4}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method public clickInviteToYou(Landroid/view/View;)V
    .locals 5

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->b:Landroid/widget/ListView;

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->b:Lcom/com2us/hub/activity/gW;

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    const-string v3, "to"

    invoke-virtual {v1, v0}, Lcom/com2us/hub/activity/gW;->a(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "link"

    const-string v1, "http://www.com2us.com"

    invoke-virtual {v2, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "picture"

    const-string v1, "http://m.com2us.com/images/logo_com2us_hub.gif"

    invoke-virtual {v2, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "name"

    const-string v1, "I`m hangin` out at Com2uS Hub."

    invoke-virtual {v2, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "caption"

    const-string v1, ""

    invoke-virtual {v2, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "description"

    const-string v1, "Wanna be a Hub friend and play exciting games?"

    invoke-virtual {v2, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    new-instance v0, Lorg/json/JSONStringer;

    invoke-direct {v0}, Lorg/json/JSONStringer;-><init>()V

    invoke-virtual {v0}, Lorg/json/JSONStringer;->object()Lorg/json/JSONStringer;

    move-result-object v0

    const-string v1, "name"

    invoke-virtual {v0, v1}, Lorg/json/JSONStringer;->key(Ljava/lang/String;)Lorg/json/JSONStringer;

    move-result-object v0

    const-string v1, "go to Com2uS Hub"

    invoke-virtual {v0, v1}, Lorg/json/JSONStringer;->value(Ljava/lang/Object;)Lorg/json/JSONStringer;

    move-result-object v0

    const-string v1, "link"

    invoke-virtual {v0, v1}, Lorg/json/JSONStringer;->key(Ljava/lang/String;)Lorg/json/JSONStringer;

    move-result-object v0

    const-string v1, "http://www.com2us.com"

    invoke-virtual {v0, v1}, Lorg/json/JSONStringer;->value(Ljava/lang/Object;)Lorg/json/JSONStringer;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONStringer;->endObject()Lorg/json/JSONStringer;

    move-result-object v0

    const-string v1, "actions"

    invoke-virtual {v0}, Lorg/json/JSONStringer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Lcom/com2us/hub/facebook/Facebook;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Landroid/app/Activity;

    const-string v3, "feed"

    iget-object v4, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Lcom/com2us/hub/activity/gU;

    invoke-virtual {v0, v1, v3, v2, v4}, Lcom/com2us/hub/facebook/Facebook;->dialog(Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;Lcom/com2us/hub/facebook/Facebook$DialogListener;)V

    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public clickRequestToYou(Landroid/view/View;)V
    .locals 8

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Landroid/widget/ListView;

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Lcom/com2us/hub/activity/gW;

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v3

    invoke-virtual {v3}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v3

    invoke-virtual {v2, v0}, Lcom/com2us/hub/activity/gW;->a(I)Lcom/com2us/hub/api/resource/User;

    move-result-object v4

    if-nez v4, :cond_0

    :goto_0
    return-void

    :cond_0
    new-instance v5, Lcom/com2us/hub/api/async/AsyncFriendRequest;

    iget-object v6, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Landroid/app/Activity;

    new-instance v7, Lcom/com2us/hub/activity/fH;

    invoke-direct {v7, p0, v2, v0, v1}, Lcom/com2us/hub/activity/fH;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;Lcom/com2us/hub/activity/gW;ILandroid/widget/ListView;)V

    invoke-direct {v5, v6, v7}, Lcom/com2us/hub/api/async/AsyncFriendRequest;-><init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequest;)V

    iget-object v4, v4, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    sget-object v6, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;->Facebook:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    invoke-virtual {v5, v3, v4, v6}, Lcom/com2us/hub/api/async/AsyncFriendRequest;->request(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;)V

    iget-object v3, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Landroid/app/Activity;

    new-instance v4, Lcom/com2us/hub/activity/fM;

    invoke-direct {v4, p0, v2, v0, v1}, Lcom/com2us/hub/activity/fM;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;Lcom/com2us/hub/activity/gW;ILandroid/widget/ListView;)V

    invoke-virtual {v3, v4}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Lcom/com2us/hub/facebook/Facebook;

    invoke-virtual {v0, p1, p2, p3}, Lcom/com2us/hub/facebook/Facebook;->authorizeCallback(IILandroid/content/Intent;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 6

    const/4 v5, 0x0

    const/4 v4, 0x0

    const-string v0, "R.style.HubTheme"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->setTheme(I)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "R.layout.hub_activity_search_friends_facebook"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->setContentView(I)V

    iput-object p0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Landroid/app/Activity;

    new-instance v0, Lcom/com2us/hub/facebook/Facebook;

    const-string v1, "220939617972895"

    invoke-direct {v0, v1}, Lcom/com2us/hub/facebook/Facebook;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Lcom/com2us/hub/facebook/Facebook;

    new-instance v0, Lcom/com2us/hub/facebook/AsyncFacebookRunner;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Lcom/com2us/hub/facebook/Facebook;

    invoke-direct {v0, v1}, Lcom/com2us/hub/facebook/AsyncFacebookRunner;-><init>(Lcom/com2us/hub/facebook/Facebook;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Lcom/com2us/hub/facebook/AsyncFacebookRunner;

    const-string v0, "R.id.hub_fb_btn_login"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/facebook/LoginButton;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Lcom/com2us/hub/facebook/LoginButton;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Lcom/com2us/hub/facebook/Facebook;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Landroid/app/Activity;

    invoke-static {v0, v1}, Lcom/com2us/hub/facebook/SessionStore;->restore(Lcom/com2us/hub/facebook/Facebook;Landroid/content/Context;)Z

    new-instance v0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FbAPIsAuthListener;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FbAPIsAuthListener;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)V

    invoke-static {v0}, Lcom/com2us/hub/facebook/SessionEvents;->addAuthListener(Lcom/com2us/hub/facebook/SessionEvents$AuthListener;)V

    new-instance v0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FbAPIsLogoutListener;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FbAPIsLogoutListener;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)V

    invoke-static {v0}, Lcom/com2us/hub/facebook/SessionEvents;->addLogoutListener(Lcom/com2us/hub/facebook/SessionEvents$LogoutListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Lcom/com2us/hub/facebook/LoginButton;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Landroid/app/Activity;

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Lcom/com2us/hub/facebook/Facebook;

    sget-object v3, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->b:[Ljava/lang/String;

    invoke-virtual {v0, v1, v4, v2, v3}, Lcom/com2us/hub/facebook/LoginButton;->init(Landroid/app/Activity;ILcom/com2us/hub/facebook/Facebook;[Ljava/lang/String;)V

    new-instance v0, Landroid/widget/ListView;

    invoke-direct {v0, p0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Landroid/widget/ListView;

    new-instance v0, Landroid/widget/ListView;

    invoke-direct {v0, p0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->b:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Landroid/widget/ListView;

    new-instance v1, Lcom/com2us/hub/activity/fF;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/fF;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->b:Landroid/widget/ListView;

    new-instance v1, Lcom/com2us/hub/activity/fT;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/fT;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    const-string v0, "R.id.hub_fb_friendtype_flipper"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/ui/ViewChanger;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    const-string v0, "R.id.hub_fb_pagertitlestrip_friends"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v4/view/PagerTitleStrip;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Landroid/support/v4/view/PagerTitleStrip;

    const-string v0, "R.id.hub_fb_viewpager_friends"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v4/view/ViewPager;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Landroid/support/v4/view/ViewPager;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Landroid/widget/ListView;

    invoke-direct {p0, v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Landroid/widget/ListView;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->b:Landroid/widget/ListView;

    invoke-direct {p0, v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Landroid/widget/ListView;)V

    const-string v0, "layout_inflater"

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    const-string v1, "R.layout.hub_item_list_more_data"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1, v5, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/ui/ViewChanger;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->b:Lcom/com2us/hub/api/ui/ViewChanger;

    const-string v0, "layout_inflater"

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    const-string v1, "R.layout.hub_item_list_more_data"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1, v5, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/ui/ViewChanger;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->c:Lcom/com2us/hub/api/ui/ViewChanger;

    new-instance v0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;

    invoke-direct {v0, p0, v5}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Landroid/support/v4/view/ViewPager;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    new-instance v0, Lcom/com2us/hub/activity/gU;

    invoke-direct {v0}, Lcom/com2us/hub/activity/gU;-><init>()V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Lcom/com2us/hub/activity/gU;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a:Lcom/com2us/hub/facebook/Facebook;

    invoke-virtual {v0}, Lcom/com2us/hub/facebook/Facebook;->isSessionValid()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$b;->b:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$b;

    invoke-direct {p0, v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$b;)V

    :goto_0
    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/fU;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/fU;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_0
    sget-object v0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$b;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$b;

    invoke-direct {p0, v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$b;)V

    goto :goto_0
.end method

.method protected onDestroy()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method
