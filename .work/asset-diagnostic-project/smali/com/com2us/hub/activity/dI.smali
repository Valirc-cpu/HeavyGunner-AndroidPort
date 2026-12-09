.class Lcom/com2us/hub/activity/dI;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:Landroid/view/View;

.field final synthetic a:Lcom/com2us/hub/activity/dH;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/dH;Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/dI;->a:Lcom/com2us/hub/activity/dH;

    iput-object p2, p0, Lcom/com2us/hub/activity/dI;->a:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/dI;)Lcom/com2us/hub/activity/dH;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/dI;->a:Lcom/com2us/hub/activity/dH;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/dI;->a:Landroid/view/View;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    iget-object v0, p0, Lcom/com2us/hub/activity/dI;->a:Lcom/com2us/hub/activity/dH;

    invoke-static {v0}, Lcom/com2us/hub/activity/dH;->a(Lcom/com2us/hub/activity/dH;)Lcom/com2us/hub/activity/ActivityLogin;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityLogin;->b(Lcom/com2us/hub/activity/ActivityLogin;)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/dJ;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/dJ;-><init>(Lcom/com2us/hub/activity/dI;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
