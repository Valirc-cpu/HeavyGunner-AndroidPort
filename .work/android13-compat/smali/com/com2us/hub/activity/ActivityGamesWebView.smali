.class public Lcom/com2us/hub/activity/ActivityGamesWebView;
.super Lcom/com2us/hub/activity/HubActivity;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/hub/activity/ActivityGamesWebView$a;,
        Lcom/com2us/hub/activity/ActivityGamesWebView$b;
    }
.end annotation


# instance fields
.field private a:Landroid/webkit/WebView;

.field private a:Landroid/widget/ProgressBar;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/com2us/hub/activity/HubActivity;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityGamesWebView;)Landroid/widget/ProgressBar;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGamesWebView;->a:Landroid/widget/ProgressBar;

    return-object v0
.end method


# virtual methods
.method a(IILandroid/content/Intent;)V
    .locals 0

    return-void
.end method

.method public onBackPressed()V
    .locals 1

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityGamesWebView;->getParent()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getParent()Landroid/app/Activity;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/TabController;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/TabController;->closeHub()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 5

    const/4 v4, 0x0

    const/4 v3, 0x1

    const-string v0, "R.style.HubTheme"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityGamesWebView;->setTheme(I)V

    invoke-super {p0, p1}, Lcom/com2us/hub/activity/HubActivity;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "R.layout.hub_activity_games_webview"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityGamesWebView;->setContentView(I)V

    const-string v0, "R.id.hub_progressbar"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityGamesWebView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityGamesWebView;->a:Landroid/widget/ProgressBar;

    const-string v0, "R.id.webview"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityGamesWebView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityGamesWebView;->a:Landroid/webkit/WebView;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGamesWebView;->a:Landroid/webkit/WebView;

    new-instance v1, Lcom/com2us/hub/activity/ActivityGamesWebView$b;

    invoke-direct {v1, p0, v4}, Lcom/com2us/hub/activity/ActivityGamesWebView$b;-><init>(Lcom/com2us/hub/activity/ActivityGamesWebView;Lcom/com2us/hub/activity/ActivityGamesWebView$b;)V

    const-string v2, "HubJSBridge"

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGamesWebView;->a:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setPluginsEnabled(Z)V

    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setJavaScriptCanOpenWindowsAutomatically(Z)V

    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setLoadsImagesAutomatically(Z)V

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setSupportMultipleWindows(Z)V

    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setPluginsEnabled(Z)V

    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setSupportMultipleWindows(Z)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGamesWebView;->a:Landroid/webkit/WebView;

    const/high16 v1, 0x2000000

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setScrollBarStyle(I)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGamesWebView;->a:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->requestFocus()Z

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGamesWebView;->a:Landroid/webkit/WebView;

    new-instance v1, Lcom/com2us/hub/activity/de;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/de;-><init>(Lcom/com2us/hub/activity/ActivityGamesWebView;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGamesWebView;->a:Landroid/webkit/WebView;

    new-instance v1, Lcom/com2us/hub/activity/ActivityGamesWebView$a;

    invoke-direct {v1, p0, v4}, Lcom/com2us/hub/activity/ActivityGamesWebView$a;-><init>(Lcom/com2us/hub/activity/ActivityGamesWebView;Lcom/com2us/hub/activity/ActivityGamesWebView$a;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getMainActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget-object v0, v0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "en"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_0
    const-string v0, "eng"

    :cond_1
    :goto_0
    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getSettings()Lcom/com2us/hub/api/CSHubSettings;

    move-result-object v1

    iget-object v1, v1, Lcom/com2us/hub/api/CSHubSettings;->appid:Ljava/lang/String;

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityGamesWebView;->a:Landroid/webkit/WebView;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "http://m.com2us.com/link/moregames?nolayout=true&appid="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "&lang="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void

    :cond_2
    const-string v1, "ko"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v0, "kor"

    goto :goto_0

    :cond_3
    const-string v1, "cn"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "zh"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    :cond_4
    const-string v0, "zho"

    goto :goto_0

    :cond_5
    const-string v1, "jp"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "ja"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_6
    const-string v0, "jpn"

    goto :goto_0
.end method

.method protected onDestroy()V
    .locals 3

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onDestroy()V

    const-string v0, "mj"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, " / "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "destory"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityGamesWebView;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/util/Util;->recursiveRecycle(Landroid/view/View;)V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGamesWebView;->a:Landroid/webkit/WebView;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGamesWebView;->a:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGamesWebView;->a:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->goBack()V

    :cond_0
    :goto_0
    const/4 v0, 0x1

    return v0

    :cond_1
    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityGamesWebView;->onBackPressed()V

    goto :goto_0
.end method

.method protected onPause()V
    .locals 0

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onPause()V

    return-void
.end method

.method protected onRestart()V
    .locals 0

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onRestart()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onResume()V

    return-void
.end method

.method protected onStart()V
    .locals 0

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onStart()V

    return-void
.end method

.method protected onStop()V
    .locals 0

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onStop()V

    return-void
.end method
