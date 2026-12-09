.class public Lcom/com2us/hub/activity/ActivityFriendsEx;
.super Lcom/com2us/hub/activity/HubActivity;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/hub/activity/ActivityFriendsEx$a;
    }
.end annotation


# instance fields
.field private a:I

.field private a:Landroid/support/v4/view/PagerTitleStrip;

.field private a:Landroid/support/v4/view/ViewPager;

.field private a:Landroid/widget/ImageButton;

.field private a:Landroid/widget/ListView;

.field private a:Lcom/com2us/hub/activity/ActivityFriendsEx$a;

.field private a:Lcom/com2us/hub/api/ui/ViewChanger;

.field private a:Lcom/com2us/hub/api/ui/ViewPagerGuide;

.field private a:Ljava/lang/Runnable;

.field private a:Z

.field private b:Landroid/widget/ListView;

.field private b:Lcom/com2us/hub/api/ui/ViewChanger;

.field private b:Ljava/lang/Runnable;

.field private b:Z

.field private c:Landroid/widget/ListView;

.field private c:Lcom/com2us/hub/api/ui/ViewChanger;

.field private c:Ljava/lang/Runnable;

.field private d:Landroid/widget/ListView;

.field private d:Ljava/lang/Runnable;

.field public hub_lv_friend_game_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

.field public hub_lv_friend_other_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

.field public hub_lv_friend_request_to_me_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

.field public hub_lv_friend_request_to_you_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v1, 0x0

    invoke-direct {p0}, Lcom/com2us/hub/activity/HubActivity;-><init>()V

    const/16 v0, 0xa

    iput v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->a:I

    iput-boolean v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->a:Z

    iput-boolean v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->b:Z

    new-instance v0, Lcom/com2us/hub/activity/aw;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/aw;-><init>(Lcom/com2us/hub/activity/ActivityFriendsEx;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->a:Ljava/lang/Runnable;

    new-instance v0, Lcom/com2us/hub/activity/aO;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/aO;-><init>(Lcom/com2us/hub/activity/ActivityFriendsEx;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->b:Ljava/lang/Runnable;

    new-instance v0, Lcom/com2us/hub/activity/bk;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/bk;-><init>(Lcom/com2us/hub/activity/ActivityFriendsEx;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->c:Ljava/lang/Runnable;

    new-instance v0, Lcom/com2us/hub/activity/bm;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/bm;-><init>(Lcom/com2us/hub/activity/ActivityFriendsEx;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->d:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsEx;)I
    .locals 1

    iget v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->a:I

    return v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsEx;)Landroid/widget/ListView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->a:Landroid/widget/ListView;

    return-object v0
.end method

.method private a(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 5

    const/4 v4, 0x1

    const/high16 v0, 0x42200000    # 40.0f

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsEx;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    invoke-static {v4, v0, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    float-to-int v0, v0

    const/high16 v1, 0x41700000    # 15.0f

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsEx;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    invoke-static {v4, v1, v2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v1

    float-to-int v1, v1

    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsEx;->getResources()Landroid/content/res/Resources;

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

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsEx;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 1

    invoke-direct {p0, p1, p2}, Lcom/com2us/hub/activity/ActivityFriendsEx;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsEx;)Lcom/com2us/hub/api/ui/ViewChanger;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->b:Lcom/com2us/hub/api/ui/ViewChanger;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsEx;)Lcom/com2us/hub/api/ui/ViewPagerGuide;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->a:Lcom/com2us/hub/api/ui/ViewPagerGuide;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsEx;)Ljava/lang/Runnable;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->b:Ljava/lang/Runnable;

    return-object v0
.end method

.method private a(Landroid/widget/ListView;)V
    .locals 5

    const/4 v4, -0x1

    const/4 v3, 0x0

    const/4 v0, 0x1

    const/high16 v1, 0x41f00000    # 30.0f

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsEx;->getResources()Landroid/content/res/Resources;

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

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsEx;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->a:Z

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriendsEx;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->a:Z

    return v0
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivityFriendsEx;)Landroid/widget/ListView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->b:Landroid/widget/ListView;

    return-object v0
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivityFriendsEx;)Lcom/com2us/hub/api/ui/ViewChanger;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->c:Lcom/com2us/hub/api/ui/ViewChanger;

    return-object v0
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivityFriendsEx;)Ljava/lang/Runnable;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->d:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivityFriendsEx;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->b:Z

    return-void
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivityFriendsEx;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->b:Z

    return v0
.end method

.method static synthetic c(Lcom/com2us/hub/activity/ActivityFriendsEx;)Landroid/widget/ListView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->c:Landroid/widget/ListView;

    return-object v0
.end method

.method static synthetic c(Lcom/com2us/hub/activity/ActivityFriendsEx;)Ljava/lang/Runnable;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->a:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic d(Lcom/com2us/hub/activity/ActivityFriendsEx;)Landroid/widget/ListView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->d:Landroid/widget/ListView;

    return-object v0
.end method

.method static synthetic d(Lcom/com2us/hub/activity/ActivityFriendsEx;)Ljava/lang/Runnable;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->c:Ljava/lang/Runnable;

    return-object v0
.end method


# virtual methods
.method a(IILandroid/content/Intent;)V
    .locals 0

    return-void
.end method

.method public clickAcceptToMe(Landroid/view/View;)V
    .locals 5

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_request_to_me_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getItem(I)Lcom/com2us/hub/api/resource/User;

    move-result-object v2

    new-instance v3, Lcom/com2us/hub/activity/aJ;

    invoke-direct {v3, p0, v0}, Lcom/com2us/hub/activity/aJ;-><init>(Lcom/com2us/hub/activity/ActivityFriendsEx;Ljava/lang/Integer;)V

    invoke-virtual {p0, v3}, Lcom/com2us/hub/activity/ActivityFriendsEx;->runOnUiThread(Ljava/lang/Runnable;)V

    new-instance v3, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;

    new-instance v4, Lcom/com2us/hub/activity/aK;

    invoke-direct {v4, p0, v2, v0}, Lcom/com2us/hub/activity/aK;-><init>(Lcom/com2us/hub/activity/ActivityFriendsEx;Lcom/com2us/hub/api/resource/User;Ljava/lang/Integer;)V

    invoke-direct {v3, p0, v4}, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;-><init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestAction;)V

    iget-object v0, v2, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    sget-object v2, Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;->HubFriendRequestActionType_Accept:Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;

    invoke-virtual {v3, v1, v0, v2}, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;->request(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;)V

    return-void
.end method

.method public clickAcceptToYou(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public clickCancelToMe(Landroid/view/View;)V
    .locals 5

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_request_to_me_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getItem(I)Lcom/com2us/hub/api/resource/User;

    move-result-object v2

    new-instance v3, Lcom/com2us/hub/activity/aU;

    invoke-direct {v3, p0, v0}, Lcom/com2us/hub/activity/aU;-><init>(Lcom/com2us/hub/activity/ActivityFriendsEx;Ljava/lang/Integer;)V

    invoke-virtual {p0, v3}, Lcom/com2us/hub/activity/ActivityFriendsEx;->runOnUiThread(Ljava/lang/Runnable;)V

    new-instance v3, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;

    new-instance v4, Lcom/com2us/hub/activity/aV;

    invoke-direct {v4, p0, v0}, Lcom/com2us/hub/activity/aV;-><init>(Lcom/com2us/hub/activity/ActivityFriendsEx;Ljava/lang/Integer;)V

    invoke-direct {v3, p0, v4}, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;-><init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestAction;)V

    iget-object v0, v2, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    sget-object v2, Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;->HubFriendRequestActionType_Cancel:Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;

    invoke-virtual {v3, v1, v0, v2}, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;->request(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;)V

    return-void
.end method

.method public clickCancelToYou(Landroid/view/View;)V
    .locals 5

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_request_to_you_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getItem(I)Lcom/com2us/hub/api/resource/User;

    move-result-object v2

    new-instance v3, Lcom/com2us/hub/activity/bf;

    invoke-direct {v3, p0, v0}, Lcom/com2us/hub/activity/bf;-><init>(Lcom/com2us/hub/activity/ActivityFriendsEx;Ljava/lang/Integer;)V

    invoke-virtual {p0, v3}, Lcom/com2us/hub/activity/ActivityFriendsEx;->runOnUiThread(Ljava/lang/Runnable;)V

    new-instance v3, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;

    new-instance v4, Lcom/com2us/hub/activity/bg;

    invoke-direct {v4, p0, v0}, Lcom/com2us/hub/activity/bg;-><init>(Lcom/com2us/hub/activity/ActivityFriendsEx;Ljava/lang/Integer;)V

    invoke-direct {v3, p0, v4}, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;-><init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestAction;)V

    iget-object v0, v2, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    sget-object v2, Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;->HubFriendRequestActionType_Cancel:Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;

    invoke-virtual {v3, v1, v0, v2}, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;->request(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;)V

    return-void
.end method

.method public clickDenyToMe(Landroid/view/View;)V
    .locals 5

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_request_to_me_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getItem(I)Lcom/com2us/hub/api/resource/User;

    move-result-object v2

    new-instance v3, Lcom/com2us/hub/activity/aE;

    invoke-direct {v3, p0, v0}, Lcom/com2us/hub/activity/aE;-><init>(Lcom/com2us/hub/activity/ActivityFriendsEx;Ljava/lang/Integer;)V

    invoke-virtual {p0, v3}, Lcom/com2us/hub/activity/ActivityFriendsEx;->runOnUiThread(Ljava/lang/Runnable;)V

    new-instance v3, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;

    new-instance v4, Lcom/com2us/hub/activity/aF;

    invoke-direct {v4, p0, v0}, Lcom/com2us/hub/activity/aF;-><init>(Lcom/com2us/hub/activity/ActivityFriendsEx;Ljava/lang/Integer;)V

    invoke-direct {v3, p0, v4}, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;-><init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestAction;)V

    iget-object v0, v2, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    sget-object v2, Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;->HubFriendRequestActionType_Deny:Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;

    invoke-virtual {v3, v1, v0, v2}, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;->request(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;)V

    return-void
.end method

.method public clickDenyToYou(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public clickFindFriends(Landroid/view/View;)V
    .locals 1

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getMainActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/api/ui/Dashboard;->startSearchFriendsPage(Landroid/app/Activity;)Z

    return-void
.end method

.method public clickRequestToMe(Landroid/view/View;)V
    .locals 5

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_request_to_me_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getItem(I)Lcom/com2us/hub/api/resource/User;

    move-result-object v2

    new-instance v3, Lcom/com2us/hub/activity/aN;

    invoke-direct {v3, p0, v0}, Lcom/com2us/hub/activity/aN;-><init>(Lcom/com2us/hub/activity/ActivityFriendsEx;Ljava/lang/Integer;)V

    invoke-virtual {p0, v3}, Lcom/com2us/hub/activity/ActivityFriendsEx;->runOnUiThread(Ljava/lang/Runnable;)V

    new-instance v3, Lcom/com2us/hub/api/async/AsyncFriendRequest;

    new-instance v4, Lcom/com2us/hub/activity/aP;

    invoke-direct {v4, p0, v2, v0}, Lcom/com2us/hub/activity/aP;-><init>(Lcom/com2us/hub/activity/ActivityFriendsEx;Lcom/com2us/hub/api/resource/User;Ljava/lang/Integer;)V

    invoke-direct {v3, p0, v4}, Lcom/com2us/hub/api/async/AsyncFriendRequest;-><init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequest;)V

    iget-object v0, v2, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    iget-object v2, v2, Lcom/com2us/hub/api/resource/User;->requestfrom:Ljava/lang/String;

    invoke-static {v2}, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;->getEnum(Ljava/lang/String;)Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    move-result-object v2

    invoke-virtual {v3, v1, v0, v2}, Lcom/com2us/hub/api/async/AsyncFriendRequest;->request(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;)V

    return-void
.end method

.method public clickRequestToYou(Landroid/view/View;)V
    .locals 5

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_request_to_you_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getItem(I)Lcom/com2us/hub/api/resource/User;

    move-result-object v2

    new-instance v3, Lcom/com2us/hub/activity/aZ;

    invoke-direct {v3, p0, v0}, Lcom/com2us/hub/activity/aZ;-><init>(Lcom/com2us/hub/activity/ActivityFriendsEx;Ljava/lang/Integer;)V

    invoke-virtual {p0, v3}, Lcom/com2us/hub/activity/ActivityFriendsEx;->runOnUiThread(Ljava/lang/Runnable;)V

    new-instance v3, Lcom/com2us/hub/api/async/AsyncFriendRequest;

    new-instance v4, Lcom/com2us/hub/activity/ba;

    invoke-direct {v4, p0, v2, v0}, Lcom/com2us/hub/activity/ba;-><init>(Lcom/com2us/hub/activity/ActivityFriendsEx;Lcom/com2us/hub/api/resource/User;Ljava/lang/Integer;)V

    invoke-direct {v3, p0, v4}, Lcom/com2us/hub/api/async/AsyncFriendRequest;-><init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequest;)V

    iget-object v0, v2, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    invoke-virtual {v3, v1, v0}, Lcom/com2us/hub/api/async/AsyncFriendRequest;->request(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;)V

    return-void
.end method

.method public onBackPressed()V
    .locals 3

    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsEx;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsEx;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsEx;->getParent()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getParent()Landroid/app/Activity;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/TabController;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/TabController;->closeHub()V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    invoke-super {p0, p1}, Lcom/com2us/hub/activity/HubActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->a:Landroid/support/v4/view/PagerTitleStrip;

    invoke-virtual {v0}, Landroid/support/v4/view/PagerTitleStrip;->requestLayout()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->a:Landroid/support/v4/view/PagerTitleStrip;

    invoke-virtual {v0}, Landroid/support/v4/view/PagerTitleStrip;->invalidate()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    const/4 v3, 0x0

    const/4 v2, 0x0

    const-string v0, "R.style.HubTheme"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsEx;->setTheme(I)V

    invoke-super {p0, p1}, Lcom/com2us/hub/activity/HubActivity;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "R.layout.hub_activity_friends_ex"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsEx;->setContentView(I)V

    new-instance v0, Landroid/widget/ListView;

    invoke-direct {v0, p0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->a:Landroid/widget/ListView;

    new-instance v0, Landroid/widget/ListView;

    invoke-direct {v0, p0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->b:Landroid/widget/ListView;

    new-instance v0, Landroid/widget/ListView;

    invoke-direct {v0, p0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->c:Landroid/widget/ListView;

    new-instance v0, Landroid/widget/ListView;

    invoke-direct {v0, p0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->d:Landroid/widget/ListView;

    const-string v0, "R.id.hub_friendtype_flipper"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsEx;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/ui/ViewChanger;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    const-string v0, "R.id.hub_pagertitlestrip_friends"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsEx;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v4/view/PagerTitleStrip;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->a:Landroid/support/v4/view/PagerTitleStrip;

    const-string v0, "R.id.hub_viewpager_friends"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsEx;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v4/view/ViewPager;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->a:Landroid/support/v4/view/ViewPager;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->a:Landroid/widget/ListView;

    invoke-direct {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsEx;->a(Landroid/widget/ListView;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->b:Landroid/widget/ListView;

    invoke-direct {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsEx;->a(Landroid/widget/ListView;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->c:Landroid/widget/ListView;

    invoke-direct {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsEx;->a(Landroid/widget/ListView;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->d:Landroid/widget/ListView;

    invoke-direct {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsEx;->a(Landroid/widget/ListView;)V

    const-string v0, "R.id.hub_btn_search_friends"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsEx;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->a:Landroid/widget/ImageButton;

    const-string v0, "layout_inflater"

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsEx;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    const-string v1, "R.layout.hub_item_list_more_data"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/ui/ViewChanger;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->b:Lcom/com2us/hub/api/ui/ViewChanger;

    const-string v0, "layout_inflater"

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriendsEx;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    const-string v1, "R.layout.hub_item_list_more_data"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/ui/ViewChanger;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->c:Lcom/com2us/hub/api/ui/ViewChanger;

    new-instance v0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;

    invoke-direct {v0, p0, v2}, Lcom/com2us/hub/activity/ActivityFriendsEx$a;-><init>(Lcom/com2us/hub/activity/ActivityFriendsEx;Lcom/com2us/hub/activity/ActivityFriendsEx$a;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->a:Lcom/com2us/hub/activity/ActivityFriendsEx$a;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->a:Landroid/support/v4/view/ViewPager;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->a:Lcom/com2us/hub/activity/ActivityFriendsEx$a;

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    new-instance v0, Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/FriendListViewAdapter;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_game_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    new-instance v0, Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/FriendListViewAdapter;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_other_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    new-instance v0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    sget v1, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_DENY_ACCEPT:I

    const-string v2, "R.layout.hub_item_friend_request_to_me_cell"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v0, p0, v1, v2}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;-><init>(Landroid/app/Activity;II)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_request_to_me_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    new-instance v0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    sget v1, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_CANCEL:I

    const-string v2, "R.layout.hub_item_friend_request_to_you_cell"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v0, p0, v1, v2}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;-><init>(Landroid/app/Activity;II)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_request_to_you_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->a:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->b:Lcom/com2us/hub/api/ui/ViewChanger;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->addFooterView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->b:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->c:Lcom/com2us/hub/api/ui/ViewChanger;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->addFooterView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->a:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_game_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->b:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_other_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->c:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_request_to_me_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->d:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_request_to_you_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->a:Landroid/widget/ListView;

    new-instance v1, Lcom/com2us/hub/activity/bn;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/bn;-><init>(Lcom/com2us/hub/activity/ActivityFriendsEx;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->b:Landroid/widget/ListView;

    new-instance v1, Lcom/com2us/hub/activity/bo;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/bo;-><init>(Lcom/com2us/hub/activity/ActivityFriendsEx;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->a:Landroid/widget/ListView;

    new-instance v1, Lcom/com2us/hub/activity/bp;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/bp;-><init>(Lcom/com2us/hub/activity/ActivityFriendsEx;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->b:Landroid/widget/ListView;

    new-instance v1, Lcom/com2us/hub/activity/bq;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/bq;-><init>(Lcom/com2us/hub/activity/ActivityFriendsEx;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->c:Landroid/widget/ListView;

    new-instance v1, Lcom/com2us/hub/activity/br;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/br;-><init>(Lcom/com2us/hub/activity/ActivityFriendsEx;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->d:Landroid/widget/ListView;

    new-instance v1, Lcom/com2us/hub/activity/ay;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/ay;-><init>(Lcom/com2us/hub/activity/ActivityFriendsEx;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    new-instance v0, Lcom/com2us/hub/api/ui/ViewPagerGuide;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->a:Landroid/support/v4/view/ViewPager;

    invoke-direct {v0, p0, v1}, Lcom/com2us/hub/api/ui/ViewPagerGuide;-><init>(Landroid/app/Activity;Landroid/support/v4/view/ViewPager;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->a:Lcom/com2us/hub/api/ui/ViewPagerGuide;

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 3

    const-string v0, "mj"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ActivityFriends keyCode : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x4

    if-ne p1, v0, :cond_1

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriendsEx;->onBackPressed()V

    :cond_0
    :goto_0
    const/4 v0, 0x1

    return v0

    :cond_1
    const/16 v0, 0x54

    if-ne p1, v0, :cond_0

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getMainActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/api/ui/Dashboard;->startSearchFriendsPage(Landroid/app/Activity;)Z

    goto :goto_0
.end method

.method protected onPause()V
    .locals 4

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onPause()V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/aD;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/aD;-><init>(Lcom/com2us/hub/activity/ActivityFriendsEx;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected onRestart()V
    .locals 0

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onRestart()V

    return-void
.end method

.method protected onResume()V
    .locals 4

    const/4 v2, 0x0

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onResume()V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->isUserLoggedIn()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->isTemp()Z

    move-result v0

    if-nez v0, :cond_3

    iput-boolean v2, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->a:Z

    iput-boolean v2, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->b:Z

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->a:Landroid/widget/ImageButton;

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setVisibility(I)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/FriendsManager;->isNeedRefreshFriends()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/FriendsManager;->attachFriends()V

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->a:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v1, v2}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_game_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v1}, Lcom/com2us/hub/activity/FriendListViewAdapter;->clear()V

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_other_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v1}, Lcom/com2us/hub/activity/FriendListViewAdapter;->clear()V

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_request_to_me_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v1}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->clear()V

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_request_to_you_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v1}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->clear()V

    :cond_0
    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->a:Lcom/com2us/hub/activity/ActivityFriendsEx$a;

    invoke-virtual {v1}, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->notifyDataSetChanged()V

    const-string v1, "mj"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getFriendsManager()"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->a:Landroid/widget/ListView;

    invoke-virtual {v3}, Landroid/widget/ListView;->getCount()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_other_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v3}, Lcom/com2us/hub/activity/FriendListViewAdapter;->getCount()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->c:Landroid/widget/ListView;

    invoke-virtual {v3}, Landroid/widget/ListView;->getCount()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->d:Landroid/widget/ListView;

    invoke-virtual {v3}, Landroid/widget/ListView;->getCount()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_game_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfGame()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/FriendListViewAdapter;->set(Ljava/util/ArrayList;)V

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_other_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfOther()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/FriendListViewAdapter;->set(Ljava/util/ArrayList;)V

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_request_to_me_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfRequestToMe()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->set(Ljava/util/ArrayList;)V

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_request_to_you_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfRequestToYou()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->set(Ljava/util/ArrayList;)V

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_game_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v1}, Lcom/com2us/hub/activity/FriendListViewAdapter;->notifyDataSetChanged()V

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_other_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v1}, Lcom/com2us/hub/activity/FriendListViewAdapter;->notifyDataSetChanged()V

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_request_to_me_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v1}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->notifyDataSetChanged()V

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_request_to_you_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v1}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->notifyDataSetChanged()V

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/FriendsManager;->isNeedRefreshRequest()Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Lcom/com2us/hub/activity/az;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/az;-><init>(Lcom/com2us/hub/activity/ActivityFriendsEx;)V

    invoke-virtual {p0, v1}, Lcom/com2us/hub/activity/ActivityFriendsEx;->runOnUiThread(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v1

    new-instance v2, Lcom/com2us/hub/activity/aA;

    invoke-direct {v2, p0, v0}, Lcom/com2us/hub/activity/aA;-><init>(Lcom/com2us/hub/activity/ActivityFriendsEx;Lcom/com2us/hub/api/resource/CurrentUser;)V

    invoke-virtual {v1, v2}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendRequestList(Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestList;)V

    :cond_1
    :goto_0
    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->isUserLoggedIn()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/aC;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/aC;-><init>(Lcom/com2us/hub/activity/ActivityFriendsEx;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    return-void

    :cond_3
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    invoke-virtual {v0, v2}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx;->a:Landroid/widget/ImageButton;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    goto :goto_0
.end method

.method protected onStart()V
    .locals 0

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onStart()V

    return-void
.end method
