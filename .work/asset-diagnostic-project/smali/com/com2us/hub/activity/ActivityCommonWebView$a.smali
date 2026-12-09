.class Lcom/com2us/hub/activity/ActivityCommonWebView$a;
.super Landroid/webkit/WebViewClient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/activity/ActivityCommonWebView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityCommonWebView;


# direct methods
.method private constructor <init>(Lcom/com2us/hub/activity/ActivityCommonWebView;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ActivityCommonWebView$a;->a:Lcom/com2us/hub/activity/ActivityCommonWebView;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/com2us/hub/activity/ActivityCommonWebView;Lcom/com2us/hub/activity/ActivityCommonWebView$a;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/com2us/hub/activity/ActivityCommonWebView$a;-><init>(Lcom/com2us/hub/activity/ActivityCommonWebView;)V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityCommonWebView$a;)Lcom/com2us/hub/activity/ActivityCommonWebView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityCommonWebView$a;->a:Lcom/com2us/hub/activity/ActivityCommonWebView;

    return-object v0
.end method


# virtual methods
.method public onLoadResource(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 3

    const-string v0, "mj"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "WebViewClient onLoadResource : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onLoadResource(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method

.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 2

    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityCommonWebView$a;->a:Lcom/com2us/hub/activity/ActivityCommonWebView;

    new-instance v1, Lcom/com2us/hub/activity/v;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/v;-><init>(Lcom/com2us/hub/activity/ActivityCommonWebView$a;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityCommonWebView;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 2

    invoke-super {p0, p1, p2, p3}, Landroid/webkit/WebViewClient;->onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityCommonWebView$a;->a:Lcom/com2us/hub/activity/ActivityCommonWebView;

    new-instance v1, Lcom/com2us/hub/activity/u;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/u;-><init>(Lcom/com2us/hub/activity/ActivityCommonWebView$a;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityCommonWebView;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-super {p0, p1, p2, p3, p4}, Landroid/webkit/WebViewClient;->onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 3

    const-string v0, "mj"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "WebViewClient shouldOverrideUrlLoading : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    const/4 v0, 0x1

    return v0
.end method
