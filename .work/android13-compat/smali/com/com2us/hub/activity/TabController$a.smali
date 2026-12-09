.class Lcom/com2us/hub/activity/TabController$a;
.super Landroid/widget/RelativeLayout;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/activity/TabController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field private a:Landroid/widget/ImageView;

.field final synthetic a:Lcom/com2us/hub/activity/TabController;


# direct methods
.method public constructor <init>(Lcom/com2us/hub/activity/TabController;Landroid/content/Context;II)V
    .locals 5

    const/4 v4, 0x1

    const/4 v3, 0x0

    iput-object p1, p0, Lcom/com2us/hub/activity/TabController$a;->a:Lcom/com2us/hub/activity/TabController;

    invoke-direct {p0, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/TabController$a;->a:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/com2us/hub/activity/TabController$a;->a:Landroid/widget/ImageView;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setFocusable(Z)V

    iget-object v0, p0, Lcom/com2us/hub/activity/TabController$a;->a:Landroid/widget/ImageView;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/TabController$a;->a:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/TabController$a;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, p3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const/high16 v0, 0x40e00000    # 7.0f

    invoke-virtual {p0}, Lcom/com2us/hub/activity/TabController$a;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    invoke-static {v4, v0, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    float-to-int v0, v0

    const/high16 v1, 0x41d00000    # 26.0f

    invoke-virtual {p0}, Lcom/com2us/hub/activity/TabController$a;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    invoke-static {v4, v1, v2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v1

    float-to-int v1, v1

    iget-object v2, p0, Lcom/com2us/hub/activity/TabController$a;->a:Landroid/widget/ImageView;

    invoke-virtual {v2, v3, v0, v3, v3}, Landroid/widget/ImageView;->setPadding(IIII)V

    iget-object v0, p0, Lcom/com2us/hub/activity/TabController$a;->a:Landroid/widget/ImageView;

    const/4 v2, -0x1

    invoke-virtual {p0, v0, v2, v1}, Lcom/com2us/hub/activity/TabController$a;->addView(Landroid/view/View;II)V

    iget-object v0, p0, Lcom/com2us/hub/activity/TabController$a;->a:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v1, 0xf

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object v1, p0, Lcom/com2us/hub/activity/TabController$a;->a:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lcom/com2us/hub/activity/in;

    invoke-direct {v0, p0, p4}, Lcom/com2us/hub/activity/in;-><init>(Lcom/com2us/hub/activity/TabController$a;I)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/TabController$a;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/TabController$a;)Lcom/com2us/hub/activity/TabController;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/TabController$a;->a:Lcom/com2us/hub/activity/TabController;

    return-object v0
.end method


# virtual methods
.method public a()V
    .locals 1

    invoke-virtual {p0}, Lcom/com2us/hub/activity/TabController$a;->removeAllViews()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/com2us/hub/activity/TabController$a;->a:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/com2us/hub/activity/TabController$a;->a:Lcom/com2us/hub/activity/TabController;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/TabController;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/util/Util;->recursiveRecycle(Landroid/view/View;)V

    return-void
.end method
