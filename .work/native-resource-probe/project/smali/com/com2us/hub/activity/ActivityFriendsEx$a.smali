.class Lcom/com2us/hub/activity/ActivityFriendsEx$a;
.super Landroid/support/v4/view/PagerAdapter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/activity/ActivityFriendsEx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field private a:I

.field final synthetic a:Lcom/com2us/hub/activity/ActivityFriendsEx;

.field private b:I

.field private c:I

.field private d:I

.field private e:I


# direct methods
.method private constructor <init>(Lcom/com2us/hub/activity/ActivityFriendsEx;)V
    .locals 1

    iput-object p1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    invoke-direct {p0}, Landroid/support/v4/view/PagerAdapter;-><init>()V

    const/4 v0, 0x4

    iput v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->a:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->b:I

    const/4 v0, 0x1

    iput v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->c:I

    const/4 v0, 0x2

    iput v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->d:I

    const/4 v0, 0x3

    iput v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->e:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/com2us/hub/activity/ActivityFriendsEx;Lcom/com2us/hub/activity/ActivityFriendsEx$a;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/com2us/hub/activity/ActivityFriendsEx$a;-><init>(Lcom/com2us/hub/activity/ActivityFriendsEx;)V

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

.method public finishUpdate(Landroid/view/ViewGroup;)V
    .locals 0

    return-void
.end method

.method public getCount()I
    .locals 1

    iget v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->a:I

    return v0
.end method

.method public getItemPosition(Ljava/lang/Object;)I
    .locals 1

    const/4 v0, -0x2

    return v0
.end method

.method public getPageTitle(I)Ljava/lang/CharSequence;
    .locals 6

    const-string v0, ""

    iget v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->b:I

    if-ne p1, v1, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    const-string v1, "R.string.HUB_FRIENDS_STATUS_BAR_1"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    const-string v5, "R.string.HUB_FRIENDS_STATUS_BAR_1_FOR_NULL"

    invoke-static {v5}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/com2us/hub/activity/ActivityFriendsEx;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/com2us/hub/activity/ActivityFriendsEx;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    iget v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->c:I

    if-ne p1, v1, :cond_2

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    const-string v1, "R.string.HUB_FRIENDS_STATUS_BAR_2"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsEx;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    iget v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->d:I

    if-ne p1, v1, :cond_3

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    const-string v1, "R.string.HUB_FRIENDS_STATUS_BAR_3"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsEx;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_3
    iget v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->e:I

    if-ne p1, v1, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    const-string v1, "R.string.HUB_FRIENDS_STATUS_BAR_4"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsEx;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 5

    const/4 v4, 0x0

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v0

    iget v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->b:I

    if-ne p2, v1, :cond_1

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfGame()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsEx;->a(Lcom/com2us/hub/activity/ActivityFriendsEx;)Landroid/widget/ListView;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_game_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v1}, Lcom/com2us/hub/activity/FriendListViewAdapter;->notifyDataSetChanged()V

    check-cast p1, Landroid/support/v4/view/ViewPager;

    invoke-virtual {p1, v0, v4}, Landroid/support/v4/view/ViewPager;->addView(Landroid/view/View;I)V

    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    const-string v3, "R.string.HUB_FRIENDS_NOT_EXIST"

    invoke-static {v3}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/com2us/hub/activity/ActivityFriendsEx;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/com2us/hub/activity/ActivityFriendsEx;->a(Lcom/com2us/hub/activity/ActivityFriendsEx;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    check-cast p1, Landroid/support/v4/view/ViewPager;

    invoke-virtual {p1, v0, v4}, Landroid/support/v4/view/ViewPager;->addView(Landroid/view/View;I)V

    goto :goto_0

    :cond_1
    iget v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->c:I

    if-ne p2, v1, :cond_3

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfOther()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_2

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsEx;->b(Lcom/com2us/hub/activity/ActivityFriendsEx;)Landroid/widget/ListView;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_other_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v1}, Lcom/com2us/hub/activity/FriendListViewAdapter;->notifyDataSetChanged()V

    check-cast p1, Landroid/support/v4/view/ViewPager;

    invoke-virtual {p1, v0, v4}, Landroid/support/v4/view/ViewPager;->addView(Landroid/view/View;I)V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    const-string v3, "R.string.HUB_FRIENDS_NOT_EXIST"

    invoke-static {v3}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/com2us/hub/activity/ActivityFriendsEx;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/com2us/hub/activity/ActivityFriendsEx;->a(Lcom/com2us/hub/activity/ActivityFriendsEx;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    check-cast p1, Landroid/support/v4/view/ViewPager;

    invoke-virtual {p1, v0, v4}, Landroid/support/v4/view/ViewPager;->addView(Landroid/view/View;I)V

    goto :goto_0

    :cond_3
    iget v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->d:I

    if-ne p2, v1, :cond_5

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfRequestToMe()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_4

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsEx;->c(Lcom/com2us/hub/activity/ActivityFriendsEx;)Landroid/widget/ListView;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_request_to_me_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v1}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->notifyDataSetChanged()V

    check-cast p1, Landroid/support/v4/view/ViewPager;

    invoke-virtual {p1, v0, v4}, Landroid/support/v4/view/ViewPager;->addView(Landroid/view/View;I)V

    goto :goto_0

    :cond_4
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    const-string v3, "R.string.HUB_FRIENDS_NO_REQUEST_FROM_OTHER_TO_YOU"

    invoke-static {v3}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/com2us/hub/activity/ActivityFriendsEx;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/com2us/hub/activity/ActivityFriendsEx;->a(Lcom/com2us/hub/activity/ActivityFriendsEx;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    check-cast p1, Landroid/support/v4/view/ViewPager;

    invoke-virtual {p1, v0, v4}, Landroid/support/v4/view/ViewPager;->addView(Landroid/view/View;I)V

    goto/16 :goto_0

    :cond_5
    iget v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->e:I

    if-ne p2, v1, :cond_7

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfRequestToYou()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_6

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsEx;->d(Lcom/com2us/hub/activity/ActivityFriendsEx;)Landroid/widget/ListView;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_request_to_you_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v1}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->notifyDataSetChanged()V

    check-cast p1, Landroid/support/v4/view/ViewPager;

    invoke-virtual {p1, v0, v4}, Landroid/support/v4/view/ViewPager;->addView(Landroid/view/View;I)V

    goto/16 :goto_0

    :cond_6
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityFriendsEx$a;->a:Lcom/com2us/hub/activity/ActivityFriendsEx;

    const-string v3, "R.string.HUB_FRIENDS_NO_REQUEST_FROM_YOU_TO_OHTER"

    invoke-static {v3}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/com2us/hub/activity/ActivityFriendsEx;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/com2us/hub/activity/ActivityFriendsEx;->a(Lcom/com2us/hub/activity/ActivityFriendsEx;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    check-cast p1, Landroid/support/v4/view/ViewPager;

    invoke-virtual {p1, v0, v4}, Landroid/support/v4/view/ViewPager;->addView(Landroid/view/View;I)V

    goto/16 :goto_0

    :cond_7
    const/4 v0, 0x0

    goto/16 :goto_0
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

.method public restoreState(Landroid/os/Parcelable;Ljava/lang/ClassLoader;)V
    .locals 0

    return-void
.end method

.method public saveState()Landroid/os/Parcelable;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public startUpdate(Landroid/view/View;)V
    .locals 0

    return-void
.end method
