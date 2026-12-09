.class Lcom/com2us/hub/activity/dJ;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/dI;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/dI;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/dJ;->a:Lcom/com2us/hub/activity/dI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/com2us/hub/activity/dJ;->a:Lcom/com2us/hub/activity/dI;

    invoke-static {v0}, Lcom/com2us/hub/activity/dI;->a(Lcom/com2us/hub/activity/dI;)Lcom/com2us/hub/activity/dH;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/dH;->a(Lcom/com2us/hub/activity/dH;)Lcom/com2us/hub/activity/ActivityLogin;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityLogin;->a(Lcom/com2us/hub/activity/ActivityLogin;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/api/CSHub;->setLastLoginID(Ljava/lang/String;)Z

    new-instance v1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/com2us/hub/activity/dJ;->a:Lcom/com2us/hub/activity/dI;

    invoke-static {v0}, Lcom/com2us/hub/activity/dI;->a(Lcom/com2us/hub/activity/dI;)Lcom/com2us/hub/activity/dH;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/dH;->a(Lcom/com2us/hub/activity/dH;)Lcom/com2us/hub/activity/ActivityLogin;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityLogin;->getParent()Landroid/app/Activity;

    move-result-object v0

    const-class v2, Lcom/com2us/hub/activity/ActivityMyInfoEx;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "isUILogin"

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    iget-object v0, p0, Lcom/com2us/hub/activity/dJ;->a:Lcom/com2us/hub/activity/dI;

    invoke-static {v0}, Lcom/com2us/hub/activity/dI;->a(Lcom/com2us/hub/activity/dI;)Lcom/com2us/hub/activity/dH;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/dH;->a(Lcom/com2us/hub/activity/dH;)Lcom/com2us/hub/activity/ActivityLogin;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityLogin;->getParent()Landroid/app/Activity;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/TabGroupActivity;

    const-class v2, Lcom/com2us/hub/activity/ActivityMyInfoEx;

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Lcom/com2us/hub/activity/TabGroupActivity;->startChildActivity(Ljava/lang/String;Landroid/content/Intent;)V

    invoke-static {}, Lcom/com2us/hub/internal/UIAssistance;->dismissProgressDialog()V

    return-void
.end method
