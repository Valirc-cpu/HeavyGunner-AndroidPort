.class Lcom/com2us/hub/api/ui/dynimicloading/a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/ui/dynimicloading/a;->a:Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/api/ui/dynimicloading/a;)Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/ui/dynimicloading/a;->a:Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/api/ui/dynimicloading/a;->a:Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

    invoke-static {v0}, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;->a(Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;)Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListViewDelegate;

    move-result-object v0

    invoke-interface {v0}, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListViewDelegate;->onDataLoadingAndReturnIsMoreData()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/api/ui/dynimicloading/a;->a:Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;->a(Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;Z)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/dynimicloading/a;->a:Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

    invoke-static {v0}, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;->a(Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;)Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListViewDelegate;

    move-result-object v0

    invoke-interface {v0}, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListViewDelegate;->onReadyToNextDataLoading()V

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/api/ui/dynimicloading/a;->a:Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

    invoke-static {v0}, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;->a(Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/api/ui/dynimicloading/b;

    invoke-direct {v1, p0}, Lcom/com2us/hub/api/ui/dynimicloading/b;-><init>(Lcom/com2us/hub/api/ui/dynimicloading/a;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    iget-object v0, p0, Lcom/com2us/hub/api/ui/dynimicloading/a;->a:Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;->a(Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;Z)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/dynimicloading/a;->a:Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

    invoke-static {v0}, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;->a(Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;)Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListViewDelegate;

    move-result-object v0

    invoke-interface {v0}, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListViewDelegate;->onDataLoadEnd()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_0
.end method
