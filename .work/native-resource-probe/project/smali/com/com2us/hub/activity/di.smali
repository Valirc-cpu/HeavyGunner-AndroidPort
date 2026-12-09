.class Lcom/com2us/hub/activity/di;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityImageViewer$a;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityImageViewer$a;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/di;->a:Lcom/com2us/hub/activity/ActivityImageViewer$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 3

    iget-object v0, p0, Lcom/com2us/hub/activity/di;->a:Lcom/com2us/hub/activity/ActivityImageViewer$a;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityImageViewer$a;->a(Lcom/com2us/hub/activity/ActivityImageViewer$a;)Lcom/com2us/hub/activity/ActivityImageViewer;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityImageViewer;->a(Lcom/com2us/hub/activity/ActivityImageViewer;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/di;->a:Lcom/com2us/hub/activity/ActivityImageViewer$a;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityImageViewer$a;->a(Lcom/com2us/hub/activity/ActivityImageViewer$a;)Lcom/com2us/hub/activity/ActivityImageViewer;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityImageViewer;->a(Lcom/com2us/hub/activity/ActivityImageViewer;)Landroid/widget/ImageView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/ImageView;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    sub-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    iget-object v2, p0, Lcom/com2us/hub/activity/di;->a:Lcom/com2us/hub/activity/ActivityImageViewer$a;

    invoke-static {v2}, Lcom/com2us/hub/activity/ActivityImageViewer$a;->a(Lcom/com2us/hub/activity/ActivityImageViewer$a;)Lcom/com2us/hub/activity/ActivityImageViewer;

    move-result-object v2

    invoke-static {v2}, Lcom/com2us/hub/activity/ActivityImageViewer;->a(Lcom/com2us/hub/activity/ActivityImageViewer;)Landroid/widget/ImageView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/ImageView;->getHeight()I

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    sub-int v0, v2, v0

    div-int/lit8 v0, v0, 0x2

    iget-object v2, p0, Lcom/com2us/hub/activity/di;->a:Lcom/com2us/hub/activity/ActivityImageViewer$a;

    invoke-static {v2}, Lcom/com2us/hub/activity/ActivityImageViewer$a;->a(Lcom/com2us/hub/activity/ActivityImageViewer$a;)Lcom/com2us/hub/activity/ActivityImageViewer;

    move-result-object v2

    iget-object v2, v2, Lcom/com2us/hub/activity/ActivityImageViewer;->a:Landroid/graphics/Matrix;

    int-to-float v1, v1

    int-to-float v0, v0

    invoke-virtual {v2, v1, v0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    iget-object v0, p0, Lcom/com2us/hub/activity/di;->a:Lcom/com2us/hub/activity/ActivityImageViewer$a;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityImageViewer$a;->a(Lcom/com2us/hub/activity/ActivityImageViewer$a;)Lcom/com2us/hub/activity/ActivityImageViewer;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityImageViewer;->a(Lcom/com2us/hub/activity/ActivityImageViewer;)Landroid/widget/ImageView;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/di;->a:Lcom/com2us/hub/activity/ActivityImageViewer$a;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityImageViewer$a;->a(Lcom/com2us/hub/activity/ActivityImageViewer$a;)Lcom/com2us/hub/activity/ActivityImageViewer;

    move-result-object v1

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivityImageViewer;->a:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    return-void
.end method
