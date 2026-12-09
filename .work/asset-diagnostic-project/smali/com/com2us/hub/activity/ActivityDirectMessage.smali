.class public Lcom/com2us/hub/activity/ActivityDirectMessage;
.super Landroid/app/Activity;


# instance fields
.field private a:Landroid/widget/LinearLayout;

.field private a:Landroid/widget/ListView;

.field private a:Lcom/com2us/hub/activity/DirectMessageListViewAdapter;

.field private a:Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityDirectMessage;)Lcom/com2us/hub/activity/DirectMessageListViewAdapter;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityDirectMessage;->a:Lcom/com2us/hub/activity/DirectMessageListViewAdapter;

    return-object v0
.end method


# virtual methods
.method public clickBtnRefresh(Landroid/view/View;)V
    .locals 2

    const-string v0, "mj"

    const-string v1, "\ub9ac\ud50c\ub808\uc2dc"

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    const/4 v2, 0x0

    const-string v0, "R.style.HubTheme"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityDirectMessage;->setTheme(I)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "R.layout.hub_activity_direct_message"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityDirectMessage;->setContentView(I)V

    const-string v0, "R.id.contents"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityDirectMessage;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityDirectMessage;->a:Landroid/widget/LinearLayout;

    new-instance v0, Landroid/widget/ListView;

    invoke-direct {v0, p0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityDirectMessage;->a:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityDirectMessage;->a:Landroid/widget/ListView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityDirectMessage;->a:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setCacheColorHint(I)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityDirectMessage;->a:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setDrawSelectorOnTop(Z)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityDirectMessage;->a:Landroid/widget/ListView;

    const v1, 0x106000d

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setSelector(I)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityDirectMessage;->a:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setFocusable(Z)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityDirectMessage;->a:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityDirectMessage;->a:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Lcom/com2us/hub/activity/DirectMessageListViewAdapter;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/DirectMessageListViewAdapter;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityDirectMessage;->a:Lcom/com2us/hub/activity/DirectMessageListViewAdapter;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityDirectMessage;->a:Landroid/widget/ListView;

    new-instance v1, Lcom/com2us/hub/activity/y;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/y;-><init>(Lcom/com2us/hub/activity/ActivityDirectMessage;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    new-instance v0, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityDirectMessage;->a:Landroid/widget/ListView;

    new-instance v2, Lcom/com2us/hub/activity/A;

    invoke-direct {v2, p0}, Lcom/com2us/hub/activity/A;-><init>(Lcom/com2us/hub/activity/ActivityDirectMessage;)V

    invoke-direct {v0, p0, v1, v2}, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;-><init>(Landroid/app/Activity;Landroid/widget/ListView;Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListViewDelegate;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityDirectMessage;->a:Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityDirectMessage;->a:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityDirectMessage;->a:Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityDirectMessage;->a:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityDirectMessage;->a:Lcom/com2us/hub/activity/DirectMessageListViewAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityDirectMessage;->a:Lcom/com2us/hub/activity/DirectMessageListViewAdapter;

    iget-object v1, v1, Lcom/com2us/hub/activity/DirectMessageListViewAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityDirectMessage;->a:Lcom/com2us/hub/activity/DirectMessageListViewAdapter;

    iget-object v1, v1, Lcom/com2us/hub/activity/DirectMessageListViewAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityDirectMessage;->a:Lcom/com2us/hub/activity/DirectMessageListViewAdapter;

    iget-object v1, v1, Lcom/com2us/hub/activity/DirectMessageListViewAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityDirectMessage;->a:Lcom/com2us/hub/activity/DirectMessageListViewAdapter;

    iget-object v1, v1, Lcom/com2us/hub/activity/DirectMessageListViewAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityDirectMessage;->a:Lcom/com2us/hub/activity/DirectMessageListViewAdapter;

    iget-object v1, v1, Lcom/com2us/hub/activity/DirectMessageListViewAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/com2us/hub/activity/D;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/D;-><init>(Lcom/com2us/hub/activity/ActivityDirectMessage;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityDirectMessage;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected onPause()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method protected onRestart()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onRestart()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    return-void
.end method

.method protected onStop()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    return-void
.end method
