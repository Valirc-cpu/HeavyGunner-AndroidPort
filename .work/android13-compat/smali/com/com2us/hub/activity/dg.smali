.class Lcom/com2us/hub/activity/dg;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityHome;

.field private final synthetic a:Lcom/com2us/hub/activity/TabGroupActivity;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityHome;Lcom/com2us/hub/activity/TabGroupActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/dg;->a:Lcom/com2us/hub/activity/ActivityHome;

    iput-object p2, p0, Lcom/com2us/hub/activity/dg;->a:Lcom/com2us/hub/activity/TabGroupActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/com2us/hub/activity/dg;->a:Lcom/com2us/hub/activity/ActivityHome;

    invoke-virtual {v1}, Lcom/com2us/hub/activity/ActivityHome;->getParent()Landroid/app/Activity;

    move-result-object v1

    const-class v2, Lcom/com2us/hub/activity/ActivityLogin;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v1, p0, Lcom/com2us/hub/activity/dg;->a:Lcom/com2us/hub/activity/TabGroupActivity;

    const-string v2, "ActivityLogin"

    invoke-virtual {v1, v2, v0}, Lcom/com2us/hub/activity/TabGroupActivity;->startChildActivity(Ljava/lang/String;Landroid/content/Intent;)V

    return-void
.end method
