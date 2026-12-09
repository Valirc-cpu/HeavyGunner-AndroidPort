.class Lcom/com2us/hub/activity/eb;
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
.field final synthetic a:Lcom/com2us/hub/activity/ActivityMyInfo;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityMyInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/eb;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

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

    iget-object v0, p0, Lcom/com2us/hub/activity/eb;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityMyInfo;->a(Lcom/com2us/hub/activity/ActivityMyInfo;)Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    move-result-object v0

    invoke-virtual {v0, p3}, Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;->getItem(I)Lcom/com2us/hub/api/resource/GameItem;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/eb;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

    invoke-virtual {v1}, Lcom/com2us/hub/activity/ActivityMyInfo;->getParent()Landroid/app/Activity;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/com2us/hub/api/ui/Dashboard;->startGamePage(Landroid/app/Activity;Lcom/com2us/hub/api/resource/GameItem;)Z

    return-void
.end method
