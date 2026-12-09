.class Lcom/com2us/hub/api/ui/i;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/api/ui/ViewPagerGuide;


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/ui/ViewPagerGuide;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/ui/i;->a:Lcom/com2us/hub/api/ui/ViewPagerGuide;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/api/ui/i;->a:Lcom/com2us/hub/api/ui/ViewPagerGuide;

    invoke-static {v0}, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a(Lcom/com2us/hub/api/ui/ViewPagerGuide;)Landroid/widget/PopupWindow;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/api/ui/i;->a:Lcom/com2us/hub/api/ui/ViewPagerGuide;

    invoke-static {v1}, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a(Lcom/com2us/hub/api/ui/ViewPagerGuide;)Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x10

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Landroid/view/WindowManager$BadTokenException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    goto :goto_0

    :catch_2
    move-exception v0

    goto :goto_0
.end method
