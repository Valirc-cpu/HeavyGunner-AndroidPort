.class Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;
.super Landroid/support/v4/view/PagerAdapter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field private a:I

.field final synthetic a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

.field private b:I

.field private c:I


# direct methods
.method private constructor <init>(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)V
    .locals 1

    iput-object p1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    invoke-direct {p0}, Landroid/support/v4/view/PagerAdapter;-><init>()V

    const/4 v0, 0x2

    iput v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;->a:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;->b:I

    const/4 v0, 0x1

    iput v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;->c:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)V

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

    iget v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;->a:I

    return v0
.end method

.method public getItemPosition(Ljava/lang/Object;)I
    .locals 1

    const/4 v0, -0x2

    return v0
.end method

.method public getPageTitle(I)Ljava/lang/CharSequence;
    .locals 2

    const-string v0, ""

    iget v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;->b:I

    if-ne p1, v1, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    const-string v1, "R.string.HUB_FINDFRIENDS_FACEBOOK_STATUS_BAR_1"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->getString(I)Ljava/lang/String;

    move-result-object v0

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    iget v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;->c:I

    if-ne p1, v1, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    const-string v1, "R.string.HUB_FINDFRIENDS_FACEBOOK_STATUS_BAR_2"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 5

    const/4 v4, 0x0

    iget v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;->b:I

    if-ne p2, v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Lcom/com2us/hub/activity/gW;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Lcom/com2us/hub/activity/gW;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/gW;->getCount()I

    move-result v0

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Landroid/widget/ListView;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Lcom/com2us/hub/activity/gW;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/activity/gW;->notifyDataSetChanged()V

    check-cast p1, Landroid/support/v4/view/ViewPager;

    invoke-virtual {p1, v0, v4}, Landroid/support/v4/view/ViewPager;->addView(Landroid/view/View;I)V

    :goto_0
    return-object v0

    :cond_0
    iget v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;->c:I

    if-ne p2, v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->b(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Lcom/com2us/hub/activity/gW;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->b(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Lcom/com2us/hub/activity/gW;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/gW;->getCount()I

    move-result v0

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->b(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Landroid/widget/ListView;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->b(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Lcom/com2us/hub/activity/gW;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/activity/gW;->notifyDataSetChanged()V

    check-cast p1, Landroid/support/v4/view/ViewPager;

    invoke-virtual {p1, v0, v4}, Landroid/support/v4/view/ViewPager;->addView(Landroid/view/View;I)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$a;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    const-string v3, "R.string.HUB_FRIENDS_NOT_EXIST"

    invoke-static {v3}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    check-cast p1, Landroid/support/v4/view/ViewPager;

    invoke-virtual {p1, v0, v4}, Landroid/support/v4/view/ViewPager;->addView(Landroid/view/View;I)V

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
