.class Lcom/com2us/hub/activity/dd;
.super Landroid/webkit/WebChromeClient;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityGamesDesc;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityGamesDesc;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/dd;->a:Lcom/com2us/hub/activity/ActivityGamesDesc;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/webkit/WebView;I)V
    .locals 3

    const/16 v2, 0x64

    iget-object v0, p0, Lcom/com2us/hub/activity/dd;->a:Lcom/com2us/hub/activity/ActivityGamesDesc;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityGamesDesc;->a:Landroid/widget/ProgressBar;

    invoke-virtual {v0}, Landroid/widget/ProgressBar;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/dd;->a:Lcom/com2us/hub/activity/ActivityGamesDesc;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityGamesDesc;->a:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setMax(I)V

    iget-object v0, p0, Lcom/com2us/hub/activity/dd;->a:Lcom/com2us/hub/activity/ActivityGamesDesc;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityGamesDesc;->a:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    iget-object v0, p0, Lcom/com2us/hub/activity/dd;->a:Lcom/com2us/hub/activity/ActivityGamesDesc;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityGamesDesc;->openProgressBar()V

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/dd;->a:Lcom/com2us/hub/activity/ActivityGamesDesc;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityGamesDesc;->a:Landroid/widget/ProgressBar;

    invoke-virtual {v0, p2}, Landroid/widget/ProgressBar;->setProgress(I)V

    if-ne p2, v2, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/dd;->a:Lcom/com2us/hub/activity/ActivityGamesDesc;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityGamesDesc;->closeProgressBar()V

    :cond_1
    return-void
.end method
