.class Lcom/com2us/hub/activity/A;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListViewDelegate;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityDirectMessage;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityDirectMessage;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/A;->a:Lcom/com2us/hub/activity/ActivityDirectMessage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/A;)Lcom/com2us/hub/activity/ActivityDirectMessage;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/A;->a:Lcom/com2us/hub/activity/ActivityDirectMessage;

    return-object v0
.end method


# virtual methods
.method public onDataLoadEnd()V
    .locals 0

    return-void
.end method

.method public onDataLoadingAndReturnIsMoreData()Z
    .locals 2

    const-wide/16 v0, 0x5dc

    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    iget-object v0, p0, Lcom/com2us/hub/activity/A;->a:Lcom/com2us/hub/activity/ActivityDirectMessage;

    new-instance v1, Lcom/com2us/hub/activity/B;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/B;-><init>(Lcom/com2us/hub/activity/A;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityDirectMessage;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 v0, 0x1

    return v0

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public onReadyToNextDataLoading()V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/A;->a:Lcom/com2us/hub/activity/ActivityDirectMessage;

    new-instance v1, Lcom/com2us/hub/activity/C;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/C;-><init>(Lcom/com2us/hub/activity/A;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityDirectMessage;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
