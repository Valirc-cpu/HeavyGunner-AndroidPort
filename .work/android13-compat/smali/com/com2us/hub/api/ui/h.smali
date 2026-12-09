.class Lcom/com2us/hub/api/ui/h;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field private final synthetic a:Landroid/app/Activity;

.field final synthetic a:Lcom/com2us/hub/api/ui/ViewPagerGuide;


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/ui/ViewPagerGuide;Landroid/app/Activity;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/ui/h;->a:Lcom/com2us/hub/api/ui/ViewPagerGuide;

    iput-object p2, p0, Lcom/com2us/hub/api/ui/h;->a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/ui/h;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    const/4 v0, 0x0

    return v0
.end method
