.class Lcom/com2us/module/newsbanner2/NewsBannerUI$WebViewCallBack;
.super Landroid/webkit/WebViewClient;
.source "NewsBannerUI.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/module/newsbanner2/NewsBannerUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "WebViewCallBack"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

.field webProgressDialog:Landroid/app/ProgressDialog;

.field webViewDialog:Landroid/app/Dialog;


# direct methods
.method public constructor <init>(Lcom/com2us/module/newsbanner2/NewsBannerUI;Landroid/app/Dialog;)V
    .locals 1
    .param p2, "dialog"    # Landroid/app/Dialog;

    .prologue
    const/4 v0, 0x0

    .line 857
    iput-object p1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$WebViewCallBack;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    .line 855
    iput-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$WebViewCallBack;->webProgressDialog:Landroid/app/ProgressDialog;

    .line 856
    iput-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$WebViewCallBack;->webViewDialog:Landroid/app/Dialog;

    .line 858
    iput-object p2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$WebViewCallBack;->webViewDialog:Landroid/app/Dialog;

    .line 859
    return-void
.end method


# virtual methods
.method public onLoadResource(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 2
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "url"    # Ljava/lang/String;

    .prologue
    .line 862
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$WebViewCallBack;->webProgressDialog:Landroid/app/ProgressDialog;

    if-nez v0, :cond_0

    .line 863
    new-instance v0, Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$WebViewCallBack;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v1}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$1(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$WebViewCallBack;->webProgressDialog:Landroid/app/ProgressDialog;

    .line 864
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$WebViewCallBack;->webProgressDialog:Landroid/app/ProgressDialog;

    const-string v1, "Loading..."

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 865
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$WebViewCallBack;->webProgressDialog:Landroid/app/ProgressDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 866
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$WebViewCallBack;->webProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 868
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onLoadResource(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 869
    return-void
.end method

.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 1
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "url"    # Ljava/lang/String;

    .prologue
    .line 873
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 874
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$WebViewCallBack;->webProgressDialog:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$WebViewCallBack;->webProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 875
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$WebViewCallBack;->webProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 876
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$WebViewCallBack;->webViewDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 878
    :cond_0
    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 1
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "url"    # Ljava/lang/String;

    .prologue
    .line 883
    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 884
    const/4 v0, 0x0

    return v0
.end method
