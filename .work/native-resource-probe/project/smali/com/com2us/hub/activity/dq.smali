.class Lcom/com2us/hub/activity/dq;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/dq;->a:Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 2

    const/4 v1, 0x1

    iget-object v0, p0, Lcom/com2us/hub/activity/dq;->a:Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->a(Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;)Lcom/com2us/hub/activity/ActivityJoin;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityJoin;->a:Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->cancel(Z)Z

    iget-object v0, p0, Lcom/com2us/hub/activity/dq;->a:Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->a:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method
