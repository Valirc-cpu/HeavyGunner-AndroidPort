.class public Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;
.super Lcom/com2us/hub/activity/HubActivity;


# instance fields
.field private a:I

.field private a:Landroid/widget/LinearLayout;

.field private a:Lcom/com2us/hub/httpclient/ImageLoader;

.field private a:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Landroid/widget/GridView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/com2us/hub/activity/HubActivity;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->a:Lcom/com2us/hub/httpclient/ImageLoader;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->a:Ljava/util/ArrayList;

    const/4 v0, 0x0

    iput v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->a:I

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;)I
    .locals 1

    iget v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->a:I

    return v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;)Landroid/widget/LinearLayout;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->a:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;)Lcom/com2us/hub/httpclient/ImageLoader;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->a:Lcom/com2us/hub/httpclient/ImageLoader;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;)Ljava/util/ArrayList;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->a:Ljava/util/ArrayList;

    return-object v0
.end method


# virtual methods
.method a(IILandroid/content/Intent;)V
    .locals 0

    return-void
.end method

.method public clickNavigationBack(Landroid/view/View;)V
    .locals 0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->onBackPressed()V

    return-void
.end method

.method public onBackPressed()V
    .locals 0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    const-string v0, "R.style.HubTheme"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->setTheme(I)V

    invoke-super {p0, p1}, Lcom/com2us/hub/activity/HubActivity;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "R.layout.hub_activity_account_edit_pubavatar"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->setContentView(I)V

    const/4 v0, 0x1

    const/high16 v1, 0x42ba0000    # 93.0f

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    invoke-static {v0, v1, v2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->a:I

    const-string v0, "R.id.hub_contents"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->a:Landroid/widget/LinearLayout;

    new-instance v0, Lcom/com2us/hub/httpclient/ImageLoader;

    const-string v1, "R.drawable.state_games_gameicon_onload"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    sget-object v2, Lcom/com2us/hub/api/resource/LocalStorage;->IMAGE_CACHE_DIR:Ljava/lang/String;

    new-instance v3, Lcom/com2us/hub/activity/f;

    invoke-direct {v3, p0}, Lcom/com2us/hub/activity/f;-><init>(Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;)V

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/com2us/hub/httpclient/ImageLoader;-><init>(Landroid/content/Context;ILjava/lang/String;Lcom/com2us/hub/httpclient/ImageLoaderDelegate;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->a:Lcom/com2us/hub/httpclient/ImageLoader;

    new-instance v0, Lcom/com2us/hub/activity/g;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/g;-><init>(Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->a:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-virtual {v0}, Lcom/com2us/hub/httpclient/ImageLoader;->destroy()V

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onDestroy()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->onBackPressed()V

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method protected onPause()V
    .locals 0

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 2

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onResume()V

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/com2us/hub/activity/i;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/i;-><init>(Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method protected onStop()V
    .locals 0

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onStop()V

    return-void
.end method
