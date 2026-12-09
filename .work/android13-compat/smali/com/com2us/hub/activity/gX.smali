.class Lcom/com2us/hub/activity/gX;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListViewDelegate;


# instance fields
.field private a:Landroid/app/Activity;

.field private a:Lcom/com2us/hub/activity/gW;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lcom/com2us/hub/activity/gW;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/com2us/hub/activity/gX;->a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/com2us/hub/activity/gX;->a:Lcom/com2us/hub/activity/gW;

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/gX;)Lcom/com2us/hub/activity/gW;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/gX;->a:Lcom/com2us/hub/activity/gW;

    return-object v0
.end method


# virtual methods
.method public onDataLoadEnd()V
    .locals 0

    return-void
.end method

.method public onDataLoadingAndReturnIsMoreData()Z
    .locals 2

    const-wide/16 v0, 0x7d0

    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    iget-object v0, p0, Lcom/com2us/hub/activity/gX;->a:Lcom/com2us/hub/activity/gW;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/gW;->a()V

    iget-object v0, p0, Lcom/com2us/hub/activity/gX;->a:Lcom/com2us/hub/activity/gW;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/gW;->a()Z

    move-result v0

    return v0

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public onReadyToNextDataLoading()V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/gX;->a:Landroid/app/Activity;

    new-instance v1, Lcom/com2us/hub/activity/gY;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/gY;-><init>(Lcom/com2us/hub/activity/gX;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
