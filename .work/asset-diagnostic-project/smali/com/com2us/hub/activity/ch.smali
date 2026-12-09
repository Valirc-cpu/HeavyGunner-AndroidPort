.class Lcom/com2us/hub/activity/ch;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/cg;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/cg;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ch;->a:Lcom/com2us/hub/activity/cg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/activity/ch;->a:Lcom/com2us/hub/activity/cg;

    invoke-static {v0}, Lcom/com2us/hub/activity/cg;->a(Lcom/com2us/hub/activity/cg;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ch;->a:Lcom/com2us/hub/activity/cg;

    invoke-static {v1}, Lcom/com2us/hub/activity/cg;->a(Lcom/com2us/hub/activity/cg;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/hub/activity/ch;->a:Lcom/com2us/hub/activity/cg;

    invoke-static {v2}, Lcom/com2us/hub/activity/cg;->a(Lcom/com2us/hub/activity/cg;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v2

    const-string v3, "R.string.HUB_MYINFO_FRIENDS_LIST_NO_EXIST"

    invoke-static {v3}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ch;->a:Lcom/com2us/hub/activity/cg;

    invoke-static {v1}, Lcom/com2us/hub/activity/cg;->a(Lcom/com2us/hub/activity/cg;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->b(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Landroid/widget/ListView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->addFooterView(Landroid/view/View;)V

    new-instance v1, Landroid/view/animation/AlphaAnimation;

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v3}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v1, v2, v3}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/view/animation/AlphaAnimation;->setFillEnabled(Z)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/view/animation/AlphaAnimation;->setFillAfter(Z)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->startAnimation(Landroid/view/animation/Animation;)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method
