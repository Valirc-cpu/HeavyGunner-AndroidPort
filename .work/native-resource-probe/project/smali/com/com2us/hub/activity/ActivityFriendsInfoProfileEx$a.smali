.class Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx$a;
.super Landroid/support/v4/view/PagerAdapter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field private a:I

.field final synthetic a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

.field private b:I

.field private c:I


# direct methods
.method private constructor <init>(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)V
    .locals 1

    iput-object p1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx$a;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    invoke-direct {p0}, Landroid/support/v4/view/PagerAdapter;-><init>()V

    const/4 v0, 0x2

    iput v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx$a;->a:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx$a;->b:I

    const/4 v0, 0x1

    iput v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx$a;->c:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx$a;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx$a;-><init>(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)V

    return-void
.end method


# virtual methods
.method public destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0

    check-cast p1, Landroid/support/v4/view/ViewPager;

    check-cast p3, Landroid/view/View;

    invoke-virtual {p1, p3}, Landroid/support/v4/view/ViewPager;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public getCount()I
    .locals 1

    iget v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx$a;->a:I

    return v0
.end method

.method public getItemPosition(Ljava/lang/Object;)I
    .locals 1

    const/4 v0, -0x2

    return v0
.end method

.method public getPageTitle(I)Ljava/lang/CharSequence;
    .locals 5

    const-string v0, ""

    iget v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx$a;->b:I

    if-ne p1, v1, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx$a;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    const-string v1, "R.string.HUB_MYINFO_STATUS_BAR_2"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->getString(I)Ljava/lang/String;

    move-result-object v0

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    iget v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx$a;->c:I

    if-ne p1, v1, :cond_0

    const-string v0, "R.string.HUB_MYINFO_STATUS_BAR_3"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getMainActivity()Landroid/app/Activity;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx$a;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    invoke-static {v4}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/resource/User;

    move-result-object v4

    iget-object v4, v4, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    aput-object v4, v2, v3

    invoke-virtual {v1, v0, v2}, Landroid/app/Activity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "mj"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getPageTitle id is "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 3

    const/4 v2, 0x0

    const/4 v0, 0x0

    iget v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx$a;->b:I

    if-ne p2, v1, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx$a;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Landroid/widget/ListView;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx$a;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;->notifyDataSetChanged()V

    check-cast p1, Landroid/support/v4/view/ViewPager;

    invoke-virtual {p1, v0, v2}, Landroid/support/v4/view/ViewPager;->addView(Landroid/view/View;I)V

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    iget v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx$a;->c:I

    if-ne p2, v1, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx$a;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->b(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Landroid/widget/ListView;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx$a;->a:Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;->notifyDataSetChanged()V

    check-cast p1, Landroid/support/v4/view/ViewPager;

    invoke-virtual {p1, v0, v2}, Landroid/support/v4/view/ViewPager;->addView(Landroid/view/View;I)V

    goto :goto_0
.end method

.method public isViewFromObject(Landroid/view/View;Ljava/lang/Object;)Z
    .locals 1

    if-ne p1, p2, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
