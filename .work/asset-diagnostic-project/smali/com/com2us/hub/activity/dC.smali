.class Lcom/com2us/hub/activity/dC;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityLogin;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityLogin;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/dC;->a:Lcom/com2us/hub/activity/ActivityLogin;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/com2us/hub/activity/dC;->a:Lcom/com2us/hub/activity/ActivityLogin;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityLogin;->a(Lcom/com2us/hub/activity/ActivityLogin;)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {}, Lcom/com2us/hub/api/CSHubSettings;->getVersionInfo()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {}, Lcom/com2us/hub/api/CSHubSettings;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/dC;->a:Lcom/com2us/hub/activity/ActivityLogin;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityLogin;->a(Lcom/com2us/hub/activity/ActivityLogin;)Landroid/widget/TextView;

    move-result-object v0

    const/high16 v1, 0x41700000    # 15.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v0, p0, Lcom/com2us/hub/activity/dC;->a:Lcom/com2us/hub/activity/ActivityLogin;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityLogin;->a(Lcom/com2us/hub/activity/ActivityLogin;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DEBUG MODE  "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/com2us/hub/activity/dC;->a:Lcom/com2us/hub/activity/ActivityLogin;

    invoke-static {v2}, Lcom/com2us/hub/activity/ActivityLogin;->a(Lcom/com2us/hub/activity/ActivityLogin;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
