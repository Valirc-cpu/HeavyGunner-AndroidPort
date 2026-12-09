.class Lcom/com2us/hub/activity/eE;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/eD;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/eD;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/eE;->a:Lcom/com2us/hub/activity/eD;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    :try_start_0
    invoke-static {}, Lcom/com2us/hub/internal/UIAssistance;->dismissProgressDialog()V

    new-instance v1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/com2us/hub/activity/eE;->a:Lcom/com2us/hub/activity/eD;

    invoke-static {v0}, Lcom/com2us/hub/activity/eD;->a(Lcom/com2us/hub/activity/eD;)Lcom/com2us/hub/activity/ActivityMyInfoEx;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->getParent()Landroid/app/Activity;

    move-result-object v0

    const-class v2, Lcom/com2us/hub/activity/ActivityLogin;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "isLogout"

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v0, "errorCode"

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/high16 v0, 0x20000000

    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    iget-object v0, p0, Lcom/com2us/hub/activity/eE;->a:Lcom/com2us/hub/activity/eD;

    invoke-static {v0}, Lcom/com2us/hub/activity/eD;->a(Lcom/com2us/hub/activity/eD;)Lcom/com2us/hub/activity/ActivityMyInfoEx;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->getParent()Landroid/app/Activity;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/TabGroupActivity;

    const-string v2, "ActivityLogin"

    invoke-virtual {v0, v2, v1}, Lcom/com2us/hub/activity/TabGroupActivity;->startChildActivity(Ljava/lang/String;Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method
