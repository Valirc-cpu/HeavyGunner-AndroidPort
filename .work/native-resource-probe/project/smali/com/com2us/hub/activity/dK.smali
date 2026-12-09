.class Lcom/com2us/hub/activity/dK;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:Landroid/view/View;

.field final synthetic a:Lcom/com2us/hub/activity/dH;

.field private final synthetic a:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/dH;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/dK;->a:Lcom/com2us/hub/activity/dH;

    iput-object p2, p0, Lcom/com2us/hub/activity/dK;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/com2us/hub/activity/dK;->a:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    invoke-static {}, Lcom/com2us/hub/internal/UIAssistance;->dismissProgressDialog()V

    iget-object v0, p0, Lcom/com2us/hub/activity/dK;->a:Lcom/com2us/hub/activity/dH;

    invoke-static {v0}, Lcom/com2us/hub/activity/dH;->a(Lcom/com2us/hub/activity/dH;)Lcom/com2us/hub/activity/ActivityLogin;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityLogin;->getParent()Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/dK;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/UIAssistance;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/dK;->a:Landroid/view/View;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    iget-object v0, p0, Lcom/com2us/hub/activity/dK;->a:Lcom/com2us/hub/activity/dH;

    invoke-static {v0}, Lcom/com2us/hub/activity/dH;->a(Lcom/com2us/hub/activity/dH;)Lcom/com2us/hub/activity/ActivityLogin;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityLogin;->b(Lcom/com2us/hub/activity/ActivityLogin;)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
