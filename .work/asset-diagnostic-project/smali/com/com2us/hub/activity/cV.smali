.class Lcom/com2us/hub/activity/cV;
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
.field final synthetic a:Lcom/com2us/hub/activity/ActivityGames;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityGames;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/cV;->a:Lcom/com2us/hub/activity/ActivityGames;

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

    iget-object v0, p0, Lcom/com2us/hub/activity/cV;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityGames;->a(Lcom/com2us/hub/activity/ActivityGames;)Lcom/com2us/hub/activity/MoreGamesListViewAdapter;

    move-result-object v0

    iget v0, v0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->typeFilter:I

    iget-object v1, p0, Lcom/com2us/hub/activity/cV;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityGames;->a(Lcom/com2us/hub/activity/ActivityGames;)Lcom/com2us/hub/activity/MoreGamesListViewAdapter;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/cV;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityGames;->a(Lcom/com2us/hub/activity/ActivityGames;)Lcom/com2us/hub/activity/MoreGamesListViewAdapter;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listTypePaid:Ljava/util/ArrayList;

    add-int/lit8 v1, p3, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :goto_0
    iget-object v1, p0, Lcom/com2us/hub/activity/cV;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityGames;->a(Lcom/com2us/hub/activity/ActivityGames;)Lcom/com2us/hub/activity/MoreGamesListViewAdapter;

    move-result-object v1

    iget-object v1, v1, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/MoreGamesListViewItemData;

    iget-object v0, v0, Lcom/com2us/hub/activity/MoreGamesListViewItemData;->b:Ljava/lang/String;

    iget-object v1, p0, Lcom/com2us/hub/activity/cV;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-virtual {v1, v0}, Lcom/com2us/hub/activity/ActivityGames;->startWebViewWithGameIndex(Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/cV;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityGames;->a(Lcom/com2us/hub/activity/ActivityGames;)Lcom/com2us/hub/activity/MoreGamesListViewAdapter;

    move-result-object v0

    iget v0, v0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->typeFilter:I

    iget-object v1, p0, Lcom/com2us/hub/activity/cV;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityGames;->a(Lcom/com2us/hub/activity/ActivityGames;)Lcom/com2us/hub/activity/MoreGamesListViewAdapter;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/cV;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityGames;->a(Lcom/com2us/hub/activity/ActivityGames;)Lcom/com2us/hub/activity/MoreGamesListViewAdapter;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listTypeFree:Ljava/util/ArrayList;

    add-int/lit8 v1, p3, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/com2us/hub/activity/cV;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityGames;->a(Lcom/com2us/hub/activity/ActivityGames;)Lcom/com2us/hub/activity/MoreGamesListViewAdapter;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listTypeAll:Ljava/util/ArrayList;

    add-int/lit8 v1, p3, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_0
.end method
