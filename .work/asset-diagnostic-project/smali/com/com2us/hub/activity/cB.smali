.class Lcom/com2us/hub/activity/cB;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/cA;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/cA;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/cB;->a:Lcom/com2us/hub/activity/cA;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    new-instance v0, Lcom/com2us/hub/api/ui/ViewPagerGuide;

    iget-object v1, p0, Lcom/com2us/hub/activity/cB;->a:Lcom/com2us/hub/activity/cA;

    invoke-static {v1}, Lcom/com2us/hub/activity/cA;->a(Lcom/com2us/hub/activity/cA;)Lcom/com2us/hub/activity/cw;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/hub/activity/cB;->a:Lcom/com2us/hub/activity/cA;

    invoke-static {v2}, Lcom/com2us/hub/activity/cA;->a(Lcom/com2us/hub/activity/cA;)Lcom/com2us/hub/activity/cw;

    move-result-object v2

    invoke-static {v2}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v2

    invoke-static {v2}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Landroid/support/v4/view/ViewPager;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/api/ui/ViewPagerGuide;-><init>(Landroid/app/Activity;Landroid/support/v4/view/ViewPager;)V

    invoke-virtual {v0}, Lcom/com2us/hub/api/ui/ViewPagerGuide;->startAnimation()V

    return-void
.end method
