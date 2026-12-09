.class Lcom/com2us/hub/activity/ActivityImageViewer$b;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/activity/ActivityImageViewer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityImageViewer;


# direct methods
.method private constructor <init>(Lcom/com2us/hub/activity/ActivityImageViewer;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/com2us/hub/activity/ActivityImageViewer;Lcom/com2us/hub/activity/ActivityImageViewer$b;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/com2us/hub/activity/ActivityImageViewer$b;-><init>(Lcom/com2us/hub/activity/ActivityImageViewer;)V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 12

    const/4 v8, 0x2

    const/4 v7, 0x0

    const/4 v11, 0x1

    const/high16 v10, 0x41f00000    # 30.0f

    const/4 v9, 0x0

    check-cast p1, Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_0

    :goto_0
    return v11

    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    and-int/lit16 v1, v1, 0xff

    packed-switch v1, :pswitch_data_0

    :cond_1
    :goto_1
    :pswitch_0
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityImageViewer;->a:Landroid/graphics/Matrix;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    goto :goto_0

    :pswitch_1
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityImageViewer;->b:Landroid/graphics/Matrix;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivityImageViewer;->a:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityImageViewer;->a:Landroid/graphics/PointF;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/PointF;->set(FF)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    iput v11, v0, Lcom/com2us/hub/activity/ActivityImageViewer;->d:I

    goto :goto_1

    :pswitch_2
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    invoke-static {v1, p2}, Lcom/com2us/hub/activity/ActivityImageViewer;->a(Lcom/com2us/hub/activity/ActivityImageViewer;Landroid/view/MotionEvent;)F

    move-result v1

    iput v1, v0, Lcom/com2us/hub/activity/ActivityImageViewer;->a:F

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    iget v0, v0, Lcom/com2us/hub/activity/ActivityImageViewer;->a:F

    const/high16 v1, 0x41200000    # 10.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityImageViewer;->b:Landroid/graphics/Matrix;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivityImageViewer;->a:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivityImageViewer;->b:Landroid/graphics/PointF;

    invoke-static {v0, v1, p2}, Lcom/com2us/hub/activity/ActivityImageViewer;->a(Lcom/com2us/hub/activity/ActivityImageViewer;Landroid/graphics/PointF;Landroid/view/MotionEvent;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    iput v8, v0, Lcom/com2us/hub/activity/ActivityImageViewer;->d:I

    goto :goto_1

    :pswitch_3
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    iput v7, v0, Lcom/com2us/hub/activity/ActivityImageViewer;->d:I

    goto :goto_1

    :pswitch_4
    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    iget v1, v1, Lcom/com2us/hub/activity/ActivityImageViewer;->d:I

    if-ne v1, v11, :cond_6

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivityImageViewer;->a:Landroid/graphics/Matrix;

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    iget-object v2, v2, Lcom/com2us/hub/activity/ActivityImageViewer;->b:Landroid/graphics/Matrix;

    invoke-virtual {v1, v2}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    const/16 v1, 0x9

    new-array v1, v1, [F

    new-instance v2, Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getLeft()I

    move-result v3

    invoke-virtual {p1}, Landroid/widget/ImageView;->getTop()I

    move-result v4

    invoke-virtual {p1}, Landroid/widget/ImageView;->getRight()I

    move-result v5

    invoke-virtual {p1}, Landroid/widget/ImageView;->getBottom()I

    move-result v6

    invoke-direct {v2, v3, v4, v5, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object v3, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    iget-object v3, v3, Lcom/com2us/hub/activity/ActivityImageViewer;->a:Landroid/graphics/Matrix;

    invoke-virtual {v3, v1}, Landroid/graphics/Matrix;->getValues([F)V

    const/4 v3, 0x5

    aget v3, v1, v3

    aget v4, v1, v8

    aget v1, v1, v7

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v1

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float v6, v0, v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivityImageViewer;->a:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    sub-float/2addr v0, v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iget-object v7, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    iget-object v7, v7, Lcom/com2us/hub/activity/ActivityImageViewer;->a:Landroid/graphics/PointF;

    iget v7, v7, Landroid/graphics/PointF;->y:F

    sub-float/2addr v1, v7

    add-float/2addr v4, v0

    add-float/2addr v3, v1

    new-instance v7, Landroid/graphics/RectF;

    add-float/2addr v6, v4

    add-float/2addr v5, v3

    invoke-direct {v7, v4, v3, v6, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget v3, v2, Landroid/graphics/Rect;->bottom:I

    int-to-float v3, v3

    iget v4, v7, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v3, v4

    iget v4, v2, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    iget v5, v7, Landroid/graphics/RectF;->top:F

    sub-float/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    sub-float/2addr v3, v10

    iget v4, v2, Landroid/graphics/Rect;->bottom:I

    int-to-float v4, v4

    iget v5, v7, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v4, v5

    iget v5, v2, Landroid/graphics/Rect;->top:I

    int-to-float v5, v5

    iget v6, v7, Landroid/graphics/RectF;->top:F

    sub-float/2addr v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    add-float/2addr v4, v10

    iget v5, v2, Landroid/graphics/Rect;->left:I

    int-to-float v5, v5

    iget v6, v7, Landroid/graphics/RectF;->left:F

    sub-float/2addr v5, v6

    iget v6, v2, Landroid/graphics/Rect;->right:I

    int-to-float v6, v6

    iget v8, v7, Landroid/graphics/RectF;->right:F

    sub-float/2addr v6, v8

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    sub-float/2addr v5, v10

    iget v6, v2, Landroid/graphics/Rect;->left:I

    int-to-float v6, v6

    iget v8, v7, Landroid/graphics/RectF;->left:F

    sub-float/2addr v6, v8

    iget v2, v2, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    iget v7, v7, Landroid/graphics/RectF;->right:F

    sub-float/2addr v2, v7

    invoke-static {v6, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    add-float/2addr v2, v10

    cmpl-float v6, v3, v9

    if-lez v6, :cond_2

    add-float/2addr v1, v3

    :cond_2
    cmpg-float v3, v4, v9

    if-gez v3, :cond_3

    add-float/2addr v1, v4

    :cond_3
    cmpl-float v3, v5, v9

    if-lez v3, :cond_4

    add-float/2addr v0, v5

    :cond_4
    cmpg-float v3, v2, v9

    if-gez v3, :cond_5

    add-float/2addr v0, v2

    :cond_5
    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    iget-object v2, v2, Lcom/com2us/hub/activity/ActivityImageViewer;->a:Landroid/graphics/Matrix;

    invoke-virtual {v2, v0, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto/16 :goto_1

    :cond_6
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    iget v0, v0, Lcom/com2us/hub/activity/ActivityImageViewer;->d:I

    if-ne v0, v8, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    invoke-static {v0, p2}, Lcom/com2us/hub/activity/ActivityImageViewer;->a(Lcom/com2us/hub/activity/ActivityImageViewer;Landroid/view/MotionEvent;)F

    move-result v0

    const/high16 v1, 0x41200000    # 10.0f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_1

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivityImageViewer;->a:Landroid/graphics/Matrix;

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    iget-object v2, v2, Lcom/com2us/hub/activity/ActivityImageViewer;->b:Landroid/graphics/Matrix;

    invoke-virtual {v1, v2}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    iget v1, v1, Lcom/com2us/hub/activity/ActivityImageViewer;->a:F

    div-float/2addr v0, v1

    const/16 v1, 0x9

    new-array v1, v1, [F

    new-instance v2, Landroid/graphics/Matrix;

    iget-object v3, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    iget-object v3, v3, Lcom/com2us/hub/activity/ActivityImageViewer;->a:Landroid/graphics/Matrix;

    invoke-direct {v2, v3}, Landroid/graphics/Matrix;-><init>(Landroid/graphics/Matrix;)V

    iget-object v3, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    iget-object v3, v3, Lcom/com2us/hub/activity/ActivityImageViewer;->b:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->x:F

    iget-object v4, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    iget-object v4, v4, Lcom/com2us/hub/activity/ActivityImageViewer;->b:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->y:F

    invoke-virtual {v2, v0, v0, v3, v4}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    invoke-virtual {v2, v1}, Landroid/graphics/Matrix;->getValues([F)V

    aget v1, v1, v7

    const/high16 v2, 0x3f000000    # 0.5f

    cmpg-float v2, v1, v2

    if-ltz v2, :cond_7

    const/high16 v2, 0x40400000    # 3.0f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_8

    :cond_7
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityImageViewer;->a:Landroid/graphics/Matrix;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivityImageViewer;->c:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    goto/16 :goto_1

    :cond_8
    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivityImageViewer;->a:Landroid/graphics/Matrix;

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    iget-object v2, v2, Lcom/com2us/hub/activity/ActivityImageViewer;->b:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->x:F

    iget-object v3, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    iget-object v3, v3, Lcom/com2us/hub/activity/ActivityImageViewer;->b:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->y:F

    invoke-virtual {v1, v0, v0, v2, v3}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityImageViewer;->c:Landroid/graphics/Matrix;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityImageViewer$b;->a:Lcom/com2us/hub/activity/ActivityImageViewer;

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivityImageViewer;->a:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    goto/16 :goto_1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_3
        :pswitch_4
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method
