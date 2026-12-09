.class Lcom/com2us/hub/activity/in;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field private final synthetic a:I

.field final synthetic a:Lcom/com2us/hub/activity/TabController$a;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/TabController$a;I)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/in;->a:Lcom/com2us/hub/activity/TabController$a;

    iput p2, p0, Lcom/com2us/hub/activity/in;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4

    const/4 v1, 0x0

    const/4 v0, 0x1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "mj"

    const-string v3, "HubTabItemView ACTION_DOWN"

    invoke-static {v2, v3}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    iget-object v2, p0, Lcom/com2us/hub/activity/in;->a:Lcom/com2us/hub/activity/TabController$a;

    invoke-static {v2}, Lcom/com2us/hub/activity/TabController$a;->a(Lcom/com2us/hub/activity/TabController$a;)Lcom/com2us/hub/activity/TabController;

    move-result-object v2

    invoke-static {v2}, Lcom/com2us/hub/activity/TabController;->a(Lcom/com2us/hub/activity/TabController;)Landroid/widget/TabHost;

    move-result-object v2

    iget v3, p0, Lcom/com2us/hub/activity/in;->a:I

    invoke-virtual {v2, v3}, Landroid/widget/TabHost;->setCurrentTab(I)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return v0

    :catch_0
    move-exception v0

    move v0, v1

    goto :goto_0

    :cond_0
    if-ne v2, v0, :cond_1

    const-string v1, "mj"

    const-string v2, "HubTabItemView ACTION_UP"

    invoke-static {v1, v2}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    move v0, v1

    goto :goto_0
.end method
