.class Lcom/com2us/hub/activity/fU;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/fU;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    new-instance v0, Lcom/com2us/hub/api/ui/ViewPagerGuide;

    iget-object v1, p0, Lcom/com2us/hub/activity/fU;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    iget-object v2, p0, Lcom/com2us/hub/activity/fU;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    invoke-static {v2}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Landroid/support/v4/view/ViewPager;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/api/ui/ViewPagerGuide;-><init>(Landroid/app/Activity;Landroid/support/v4/view/ViewPager;)V

    invoke-virtual {v0}, Lcom/com2us/hub/api/ui/ViewPagerGuide;->startAnimation()V

    return-void
.end method
