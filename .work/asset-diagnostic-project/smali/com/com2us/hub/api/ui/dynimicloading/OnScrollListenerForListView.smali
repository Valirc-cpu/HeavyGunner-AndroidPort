.class public Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/AbsListView$OnScrollListener;


# instance fields
.field private a:Landroid/app/Activity;

.field private a:Lcom/com2us/hub/api/ui/ViewChanger;

.field private a:Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListViewDelegate;

.field private a:Ljava/lang/Runnable;

.field private a:Z


# direct methods
.method public constructor <init>(Landroid/app/Activity;Landroid/widget/ListView;Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListViewDelegate;)V
    .locals 4

    const/4 v3, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean v3, p0, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;->a:Z

    new-instance v0, Lcom/com2us/hub/api/ui/dynimicloading/a;

    invoke-direct {v0, p0}, Lcom/com2us/hub/api/ui/dynimicloading/a;-><init>(Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;)V

    iput-object v0, p0, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;->a:Ljava/lang/Runnable;

    iput-object p1, p0, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;->a:Landroid/app/Activity;

    iput-object p3, p0, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;->a:Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListViewDelegate;

    iget-object v0, p0, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;->a:Landroid/app/Activity;

    const-string v1, "layout_inflater"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    const-string v1, "R.layout.hub_item_list_more_data"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/ui/ViewChanger;

    iput-object v0, p0, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    iget-object v0, p0, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    invoke-virtual {p2, v0}, Landroid/widget/ListView;->addFooterView(Landroid/view/View;)V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;)Landroid/app/Activity;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;->a:Landroid/app/Activity;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;)Lcom/com2us/hub/api/ui/ViewChanger;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;)Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListViewDelegate;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;->a:Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListViewDelegate;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;->a:Z

    return-void
.end method


# virtual methods
.method public onScroll(Landroid/widget/AbsListView;III)V
    .locals 2

    add-int v0, p2, p3

    if-ne v0, p4, :cond_0

    iget-boolean v0, p0, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;->a:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;->a:Z

    new-instance v0, Ljava/lang/Thread;

    iget-object v1, p0, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;->a:Ljava/lang/Runnable;

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_0
    return-void
.end method

.method public onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .locals 0

    return-void
.end method
