.class Lcom/com2us/hub/activity/eZ;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/eY;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/eY;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/eZ;->a:Lcom/com2us/hub/activity/eY;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    invoke-static {}, Lcom/com2us/hub/internal/UIAssistance;->dismissProgressDialog()V

    new-instance v1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/com2us/hub/activity/eZ;->a:Lcom/com2us/hub/activity/eY;

    invoke-static {v0}, Lcom/com2us/hub/activity/eY;->a(Lcom/com2us/hub/activity/eY;)Lcom/com2us/hub/activity/ActivityMyInfoEx;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->getParent()Landroid/app/Activity;

    move-result-object v0

    const-class v2, Lcom/com2us/hub/activity/ActivityLogin;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v0, 0x20000000

    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string v0, "animation"

    const-string v2, "no"

    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/com2us/hub/activity/eZ;->a:Lcom/com2us/hub/activity/eY;

    invoke-static {v0}, Lcom/com2us/hub/activity/eY;->a(Lcom/com2us/hub/activity/eY;)Lcom/com2us/hub/activity/ActivityMyInfoEx;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->getParent()Landroid/app/Activity;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/TabGroupActivity;

    const-string v2, "ActivityLogin"

    invoke-virtual {v0, v2, v1}, Lcom/com2us/hub/activity/TabGroupActivity;->startChildActivity(Ljava/lang/String;Landroid/content/Intent;)V

    return-void
.end method
