.class Lcom/com2us/hub/activity/cZ;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityGames;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityGames;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/cZ;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const/4 v3, 0x1

    iget-object v0, p0, Lcom/com2us/hub/activity/cZ;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityGames;->a(Lcom/com2us/hub/activity/ActivityGames;)Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;->notifyDataSetChanged()V

    new-instance v0, Landroid/view/animation/AlphaAnimation;

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    const-wide/16 v1, 0x320

    invoke-virtual {v0, v1, v2}, Landroid/view/animation/Animation;->setDuration(J)V

    invoke-virtual {v0, v3}, Landroid/view/animation/Animation;->setFillEnabled(Z)V

    invoke-virtual {v0, v3}, Landroid/view/animation/Animation;->setFillBefore(Z)V

    invoke-virtual {v0, v3}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    new-instance v1, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    iget-object v1, p0, Lcom/com2us/hub/activity/cZ;->a:Lcom/com2us/hub/activity/ActivityGames;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityGames;->a(Lcom/com2us/hub/activity/ActivityGames;)Lcom/com2us/hub/activity/MoreGamesGallery;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/com2us/hub/activity/MoreGamesGallery;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method
