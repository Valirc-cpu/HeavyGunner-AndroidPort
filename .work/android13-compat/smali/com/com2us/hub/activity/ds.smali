.class Lcom/com2us/hub/activity/ds;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ds;->a:Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    iget-object v0, p0, Lcom/com2us/hub/activity/ds;->a:Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->a(Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;)Lcom/com2us/hub/activity/ActivityJoin;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityJoin;->a:Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForJoin;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/ds;->a:Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->a(Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;)Lcom/com2us/hub/activity/ActivityJoin;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityJoin;->a:Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForJoin;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForJoin;->getStatus()Landroid/os/AsyncTask$Status;

    move-result-object v0

    sget-object v1, Landroid/os/AsyncTask$Status;->RUNNING:Landroid/os/AsyncTask$Status;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/ds;->a:Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->a(Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;)Lcom/com2us/hub/activity/ActivityJoin;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityJoin;->a:Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForJoin;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForJoin;->cancel(Z)Z

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/ds;->a:Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->a(Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;)Lcom/com2us/hub/activity/ActivityJoin;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForJoin;

    iget-object v2, p0, Lcom/com2us/hub/activity/ds;->a:Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;

    invoke-static {v2}, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->a(Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;)Lcom/com2us/hub/activity/ActivityJoin;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/hub/activity/ds;->a:Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;

    iget-object v3, v3, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->a:Landroid/view/View;

    invoke-direct {v1, v2, v3}, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForJoin;-><init>(Lcom/com2us/hub/activity/ActivityJoin;Landroid/view/View;)V

    iput-object v1, v0, Lcom/com2us/hub/activity/ActivityJoin;->a:Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForJoin;

    iget-object v0, p0, Lcom/com2us/hub/activity/ds;->a:Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->a(Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;)Lcom/com2us/hub/activity/ActivityJoin;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityJoin;->a:Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForJoin;

    iget-object v1, p0, Lcom/com2us/hub/activity/ds;->a:Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForCheckJoin;->a:[Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityJoin$AsyncTaskForJoin;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
