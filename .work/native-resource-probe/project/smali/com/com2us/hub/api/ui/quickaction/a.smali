.class Lcom/com2us/hub/api/ui/quickaction/a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field final synthetic a:Lcom/com2us/hub/api/ui/quickaction/PopupWindows;


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/ui/quickaction/PopupWindows;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/ui/quickaction/a;->a:Lcom/com2us/hub/api/ui/quickaction/PopupWindows;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/api/ui/quickaction/a;->a:Lcom/com2us/hub/api/ui/quickaction/PopupWindows;

    iget-object v0, v0, Lcom/com2us/hub/api/ui/quickaction/PopupWindows;->mWindow:Landroid/widget/PopupWindow;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
