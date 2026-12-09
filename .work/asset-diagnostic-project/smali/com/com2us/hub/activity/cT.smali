.class Lcom/com2us/hub/activity/cT;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/RadioGroup$OnCheckedChangeListener;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityGames;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityGames;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/cT;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/RadioGroup;I)V
    .locals 2

    const-string v0, "R.id.button_All"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    if-ne p2, v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/cT;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityGames;->a(Lcom/com2us/hub/activity/ActivityGames;)Lcom/com2us/hub/activity/MoreGamesListViewAdapter;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/cT;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityGames;->a(Lcom/com2us/hub/activity/ActivityGames;)Lcom/com2us/hub/activity/MoreGamesListViewAdapter;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x0

    iput v1, v0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->typeFilter:I

    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/com2us/hub/activity/cT;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityGames;->a(Lcom/com2us/hub/activity/ActivityGames;)Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ListView;->startLayoutAnimation()V

    iget-object v0, p0, Lcom/com2us/hub/activity/cT;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityGames;->a(Lcom/com2us/hub/activity/ActivityGames;)Lcom/com2us/hub/activity/MoreGamesListViewAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->notifyDataSetChanged()V

    iget-object v0, p0, Lcom/com2us/hub/activity/cT;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityGames;->a(Lcom/com2us/hub/activity/ActivityGames;)Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ListView;->requestLayout()V

    return-void

    :cond_1
    const-string v0, "R.id.button_Paid"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    if-ne p2, v0, :cond_2

    iget-object v0, p0, Lcom/com2us/hub/activity/cT;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityGames;->a(Lcom/com2us/hub/activity/ActivityGames;)Lcom/com2us/hub/activity/MoreGamesListViewAdapter;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/cT;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityGames;->a(Lcom/com2us/hub/activity/ActivityGames;)Lcom/com2us/hub/activity/MoreGamesListViewAdapter;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x1

    iput v1, v0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->typeFilter:I

    goto :goto_0

    :cond_2
    const-string v0, "R.id.button_Free"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    if-ne p2, v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/cT;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityGames;->a(Lcom/com2us/hub/activity/ActivityGames;)Lcom/com2us/hub/activity/MoreGamesListViewAdapter;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/cT;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityGames;->a(Lcom/com2us/hub/activity/ActivityGames;)Lcom/com2us/hub/activity/MoreGamesListViewAdapter;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x2

    iput v1, v0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->typeFilter:I

    goto :goto_0
.end method
