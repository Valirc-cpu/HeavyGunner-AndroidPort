.class Lcom/com2us/hub/api/ui/g;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field private final synthetic a:Landroid/support/v4/view/ViewPager;

.field final synthetic a:Lcom/com2us/hub/api/ui/ViewPagerGuide;


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/ui/ViewPagerGuide;Landroid/support/v4/view/ViewPager;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/ui/g;->a:Lcom/com2us/hub/api/ui/ViewPagerGuide;

    iput-object p2, p0, Lcom/com2us/hub/api/ui/g;->a:Landroid/support/v4/view/ViewPager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x2

    :try_start_0
    new-array v1, v1, [I

    iget-object v2, p0, Lcom/com2us/hub/api/ui/g;->a:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v2, v1}, Landroid/support/v4/view/ViewPager;->getLocationOnScreen([I)V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    const/4 v3, 0x1

    aget v1, v1, v3

    int-to-float v1, v1

    invoke-virtual {p2, v2, v1}, Landroid/view/MotionEvent;->setLocation(FF)V

    iget-object v1, p0, Lcom/com2us/hub/api/ui/g;->a:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v1, p2}, Landroid/support/v4/view/ViewPager;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-ne v1, v0, :cond_0

    iget-object v1, p0, Lcom/com2us/hub/api/ui/g;->a:Lcom/com2us/hub/api/ui/ViewPagerGuide;

    invoke-static {v1}, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a(Lcom/com2us/hub/api/ui/ViewPagerGuide;)Landroid/widget/PopupWindow;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/PopupWindow;->dismiss()V
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/ArithmeticException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    :catch_0
    move-exception v1

    goto :goto_0

    :catch_1
    move-exception v1

    goto :goto_0
.end method
