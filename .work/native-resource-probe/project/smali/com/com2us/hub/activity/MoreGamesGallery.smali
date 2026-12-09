.class public Lcom/com2us/hub/activity/MoreGamesGallery;
.super Landroid/widget/Gallery;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/hub/activity/MoreGamesGallery$a;
    }
.end annotation


# instance fields
.field a:I

.field private a:Landroid/content/Context;

.field a:Z

.field public rollingHandler:Lcom/com2us/hub/activity/MoreGamesGallery$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    invoke-direct {p0, p1, p2}, Landroid/widget/Gallery;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x1

    iput v0, p0, Lcom/com2us/hub/activity/MoreGamesGallery;->a:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/com2us/hub/activity/MoreGamesGallery;->a:Landroid/content/Context;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/com2us/hub/activity/MoreGamesGallery;->a:Z

    new-instance v0, Lcom/com2us/hub/activity/MoreGamesGallery$a;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/MoreGamesGallery$a;-><init>(Lcom/com2us/hub/activity/MoreGamesGallery;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/MoreGamesGallery;->rollingHandler:Lcom/com2us/hub/activity/MoreGamesGallery$a;

    iput-object p1, p0, Lcom/com2us/hub/activity/MoreGamesGallery;->a:Landroid/content/Context;

    const/16 v0, 0xa

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/MoreGamesGallery;->setSpacing(I)V

    return-void
.end method


# virtual methods
.method public alignGallery()V
    .locals 4

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/com2us/hub/activity/MoreGamesGallery;->a:Landroid/content/Context;

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/Display;->getHeight()I

    invoke-virtual {p0}, Lcom/com2us/hub/activity/MoreGamesGallery;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    div-int/lit16 v2, v1, 0xe2

    rem-int/lit8 v2, v2, 0x2

    if-nez v2, :cond_0

    mul-int/lit8 v2, v1, 0x2

    iput v2, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    div-int/lit8 v1, v1, 0x4

    invoke-virtual {p0, v1, v3}, Lcom/com2us/hub/activity/MoreGamesGallery;->scrollTo(II)V

    :goto_0
    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/MoreGamesGallery;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    :cond_0
    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {p0, v3, v3}, Lcom/com2us/hub/activity/MoreGamesGallery;->scrollTo(II)V

    goto :goto_0
.end method

.method public destroy()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/com2us/hub/activity/MoreGamesGallery;->a:Landroid/content/Context;

    iput-object v0, p0, Lcom/com2us/hub/activity/MoreGamesGallery;->rollingHandler:Lcom/com2us/hub/activity/MoreGamesGallery$a;

    invoke-static {p0}, Lcom/com2us/hub/util/Util;->recursiveRecycle(Landroid/view/View;)V

    return-void
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/com2us/hub/activity/MoreGamesGallery;->a:Z

    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/Gallery;->onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z

    move-result v0

    return v0
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 1

    iget-boolean v0, p0, Lcom/com2us/hub/activity/MoreGamesGallery;->a:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/com2us/hub/activity/MoreGamesGallery;->a:Z

    :cond_0
    invoke-super {p0, p1}, Landroid/widget/Gallery;->onLongPress(Landroid/view/MotionEvent;)V

    return-void
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/MoreGamesGallery;->rollingHandler:Lcom/com2us/hub/activity/MoreGamesGallery$a;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/MoreGamesGallery$a;->removeMessages(I)V

    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/Gallery;->onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z

    move-result v0

    return v0
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 4

    const/4 v3, 0x0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/MoreGamesGallery;->getAdapter()Landroid/widget/SpinnerAdapter;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;

    iget-boolean v1, p0, Lcom/com2us/hub/activity/MoreGamesGallery;->a:Z

    if-eqz v1, :cond_1

    iput-boolean v3, p0, Lcom/com2us/hub/activity/MoreGamesGallery;->a:Z

    :cond_0
    :goto_0
    return v3

    :cond_1
    iget-object v1, v0, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p0}, Lcom/com2us/hub/activity/MoreGamesGallery;->getScrollX()I

    move-result v2

    add-int/2addr v1, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {p0, v1, v2}, Lcom/com2us/hub/activity/MoreGamesGallery;->pointToPosition(II)I

    move-result v1

    iget-object v2, v0, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    rem-int/2addr v1, v2

    :try_start_0
    iget-object v0, v0, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/MoreGamesListViewItemData;

    iget-object v1, v0, Lcom/com2us/hub/activity/MoreGamesListViewItemData;->b:Ljava/lang/String;

    iget-object v0, p0, Lcom/com2us/hub/activity/MoreGamesGallery;->a:Landroid/content/Context;

    check-cast v0, Lcom/com2us/hub/activity/ActivityGames;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityGames;->startWebViewWithGameIndex(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, p0, Lcom/com2us/hub/activity/MoreGamesGallery;->rollingHandler:Lcom/com2us/hub/activity/MoreGamesGallery$a;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/com2us/hub/activity/MoreGamesGallery$a;->removeMessages(I)V

    :cond_0
    :goto_0
    invoke-super {p0, p1}, Landroid/widget/Gallery;->onTouchEvent(Landroid/view/MotionEvent;)Z

    :goto_1
    return v0

    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    const/4 v3, 0x2

    if-eq v2, v3, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    if-ne v2, v0, :cond_2

    iget-object v2, p0, Lcom/com2us/hub/activity/MoreGamesGallery;->rollingHandler:Lcom/com2us/hub/activity/MoreGamesGallery$a;

    const-wide/16 v3, 0xbb8

    invoke-virtual {v2, v3, v4}, Lcom/com2us/hub/activity/MoreGamesGallery$a;->a(J)V

    goto :goto_0

    :catch_0
    move-exception v0

    move v0, v1

    goto :goto_1

    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    const/4 v3, 0x3

    if-ne v2, v3, :cond_0

    iget-object v2, p0, Lcom/com2us/hub/activity/MoreGamesGallery;->rollingHandler:Lcom/com2us/hub/activity/MoreGamesGallery$a;

    const-wide/16 v3, 0xbb8

    invoke-virtual {v2, v3, v4}, Lcom/com2us/hub/activity/MoreGamesGallery$a;->a(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0
.end method

.method public slideLeft()V
    .locals 3

    const/4 v2, 0x0

    iget v0, p0, Lcom/com2us/hub/activity/MoreGamesGallery;->a:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/com2us/hub/activity/MoreGamesGallery;->a:I

    const/16 v0, 0x15

    new-instance v1, Landroid/view/KeyEvent;

    invoke-direct {v1, v2, v2}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lcom/com2us/hub/activity/MoreGamesGallery;->onKeyDown(ILandroid/view/KeyEvent;)Z

    return-void
.end method

.method public slideRight()V
    .locals 3

    const/4 v2, 0x0

    iget v0, p0, Lcom/com2us/hub/activity/MoreGamesGallery;->a:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/com2us/hub/activity/MoreGamesGallery;->a:I

    const/16 v0, 0x16

    new-instance v1, Landroid/view/KeyEvent;

    invoke-direct {v1, v2, v2}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lcom/com2us/hub/activity/MoreGamesGallery;->onKeyDown(ILandroid/view/KeyEvent;)Z

    return-void
.end method
