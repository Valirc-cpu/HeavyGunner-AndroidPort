.class Lcom/com2us/hub/activity/gZ;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/FragmentActivitySimple;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/FragmentActivitySimple;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/gZ;->a:Lcom/com2us/hub/activity/FragmentActivitySimple;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    const-string v0, "mj"

    const-string v1, "\ub418\ub124"

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/gZ;->a:Lcom/com2us/hub/activity/FragmentActivitySimple;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/FragmentActivitySimple;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/api/ui/Dashboard;->startSearchFriendsPage(Landroid/app/Activity;)Z

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/com2us/hub/activity/gZ;->a:Lcom/com2us/hub/activity/FragmentActivitySimple;

    invoke-virtual {v1}, Lcom/com2us/hub/activity/FragmentActivitySimple;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const-class v2, Lcom/com2us/hub/activity/ActivityJoin;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v1, p0, Lcom/com2us/hub/activity/gZ;->a:Lcom/com2us/hub/activity/FragmentActivitySimple;

    invoke-virtual {v1, v0}, Lcom/com2us/hub/activity/FragmentActivitySimple;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
