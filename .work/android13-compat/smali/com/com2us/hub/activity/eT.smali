.class Lcom/com2us/hub/activity/eT;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/widget/AdapterView$OnItemClickListener;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityMyInfoEx;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityMyInfoEx;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/eT;->a:Lcom/com2us/hub/activity/ActivityMyInfoEx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/activity/eT;->a:Lcom/com2us/hub/activity/ActivityMyInfoEx;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a(Lcom/com2us/hub/activity/ActivityMyInfoEx;)Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    move-result-object v0

    invoke-virtual {v0, p3}, Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;->getItem(I)Lcom/com2us/hub/api/resource/GameItem;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/eT;->a:Lcom/com2us/hub/activity/ActivityMyInfoEx;

    invoke-virtual {v1}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->getParent()Landroid/app/Activity;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/com2us/hub/api/ui/Dashboard;->startGamePage(Landroid/app/Activity;Lcom/com2us/hub/api/resource/GameItem;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method
