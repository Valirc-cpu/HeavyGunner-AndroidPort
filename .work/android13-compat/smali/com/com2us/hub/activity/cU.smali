.class Lcom/com2us/hub/activity/cU;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/widget/AdapterView$OnItemSelectedListener;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityGames;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityGames;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/cU;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/com2us/hub/activity/cU;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityGames;->a(Lcom/com2us/hub/activity/ActivityGames;)Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    :try_start_0
    iget-object v1, p0, Lcom/com2us/hub/activity/cU;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityGames;->a(Lcom/com2us/hub/activity/ActivityGames;)Lcom/com2us/hub/activity/MoreGamesGallery;

    move-result-object v1

    iput p3, v1, Lcom/com2us/hub/activity/MoreGamesGallery;->a:I

    if-ge p3, v0, :cond_1

    iget-object v1, p0, Lcom/com2us/hub/activity/cU;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityGames;->a(Lcom/com2us/hub/activity/ActivityGames;)Lcom/com2us/hub/activity/MoreGamesGallery;

    move-result-object v1

    mul-int/lit8 v0, v0, 0x64

    add-int/2addr v0, p3

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Lcom/com2us/hub/activity/MoreGamesGallery;->setSelection(IZ)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    mul-int/lit8 v1, v0, 0x5a

    if-lt p3, v1, :cond_0

    iget-object v1, p0, Lcom/com2us/hub/activity/cU;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityGames;->a(Lcom/com2us/hub/activity/ActivityGames;)Lcom/com2us/hub/activity/MoreGamesGallery;

    move-result-object v1

    mul-int/lit8 v0, v0, 0x5a

    sub-int v0, p3, v0

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Lcom/com2us/hub/activity/MoreGamesGallery;->setSelection(IZ)V
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;)V"
        }
    .end annotation

    return-void
.end method
