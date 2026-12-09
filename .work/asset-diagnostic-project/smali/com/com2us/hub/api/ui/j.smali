.class Lcom/com2us/hub/api/ui/j;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/api/ui/ViewPagerGuide;


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/ui/ViewPagerGuide;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/ui/j;->a:Lcom/com2us/hub/api/ui/ViewPagerGuide;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/api/ui/j;->a:Lcom/com2us/hub/api/ui/ViewPagerGuide;

    invoke-static {v0}, Lcom/com2us/hub/api/ui/ViewPagerGuide;->a(Lcom/com2us/hub/api/ui/ViewPagerGuide;)Landroid/widget/PopupWindow;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V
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
