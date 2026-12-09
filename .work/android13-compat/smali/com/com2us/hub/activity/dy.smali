.class Lcom/com2us/hub/activity/dy;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityJoinAdditional;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityJoinAdditional;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/dy;->a:Lcom/com2us/hub/activity/ActivityJoinAdditional;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/com2us/hub/activity/dy;->a:Lcom/com2us/hub/activity/ActivityJoinAdditional;

    const-class v2, Lcom/com2us/hub/activity/ActivityLogin;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x20000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/4 v0, 0x1

    sput-boolean v0, Lcom/com2us/hub/activity/HubConstant;->isForwardingActivityLogin:Z

    iget-object v0, p0, Lcom/com2us/hub/activity/dy;->a:Lcom/com2us/hub/activity/ActivityJoinAdditional;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a(Lcom/com2us/hub/activity/ActivityJoinAdditional;)V

    return-void
.end method
