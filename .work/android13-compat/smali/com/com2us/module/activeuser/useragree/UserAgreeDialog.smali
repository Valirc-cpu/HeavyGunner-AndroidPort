.class public Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;
.super Landroid/app/Dialog;
.source "UserAgreeDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/module/activeuser/useragree/UserAgreeDialog$UserAgreeWebViewClient;
    }
.end annotation


# static fields
.field static final DIMENSIONS_DIFF_LANDSCAPE:[F

.field static final DIMENSIONS_DIFF_PORTRAIT:[F

.field private static final ZOOM_PARAMS:Landroid/widget/FrameLayout$LayoutParams;


# instance fields
.field private btnText:Ljava/lang/String;

.field private closeBitmap:Landroid/graphics/Bitmap;

.field private volatile destroyed:Z

.field private logoBitmap:Landroid/graphics/Bitmap;

.field private mSpinner:Landroid/app/ProgressDialog;

.field private mainLayout:Landroid/widget/LinearLayout;

.field private scale:F

.field private titleView:Landroid/widget/TextView;

.field private url:Ljava/lang/String;

.field private webView:Landroid/webkit/WebView;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    const/4 v1, 0x2

    .line 51
    new-array v0, v1, [F

    fill-array-data v0, :array_0

    sput-object v0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->DIMENSIONS_DIFF_LANDSCAPE:[F

    .line 52
    new-array v0, v1, [F

    fill-array-data v0, :array_1

    sput-object v0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->DIMENSIONS_DIFF_PORTRAIT:[F

    .line 199
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 200
    const/4 v1, -0x1

    .line 201
    const/4 v2, -0x2

    .line 202
    const/16 v3, 0x50

    .line 199
    invoke-direct {v0, v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    sput-object v0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->ZOOM_PARAMS:Landroid/widget/FrameLayout$LayoutParams;

    .line 49
    return-void

    .line 51
    nop

    :array_0
    .array-data 4
        0x41c80000    # 25.0f
        0x41c80000    # 25.0f
    .end array-data

    .line 52
    :array_1
    .array-data 4
        0x41c80000    # 25.0f
        0x41c80000    # 25.0f
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 69
    invoke-direct {p0, p1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 66
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->destroyed:Z

    .line 71
    return-void
.end method

.method static synthetic access$0(Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 59
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->url:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1(Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;)Landroid/app/ProgressDialog;
    .locals 1

    .prologue
    .line 54
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->mSpinner:Landroid/app/ProgressDialog;

    return-object v0
.end method

.method static synthetic access$2(Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;)Z
    .locals 1

    .prologue
    .line 66
    iget-boolean v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->destroyed:Z

    return v0
.end method

.method private createButton()V
    .locals 8

    .prologue
    const/4 v7, -0x1

    const/4 v6, -0x2

    .line 251
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v1, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 252
    .local v1, "layout":Landroid/widget/LinearLayout;
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setWeightSum(F)V

    .line 253
    const/16 v4, 0x11

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 254
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42080000    # 34.0f

    iget v5, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->scale:F

    mul-float/2addr v4, v5

    float-to-int v4, v4

    invoke-direct {v2, v7, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 255
    .local v2, "layoutParams":Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v4, -0x3df80000    # -34.0f

    iget v5, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->scale:F

    mul-float/2addr v4, v5

    float-to-int v4, v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 256
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 257
    new-instance v0, Landroid/widget/Button;

    invoke-virtual {p0}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v0, v4}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 258
    .local v0, "btn":Landroid/widget/Button;
    invoke-virtual {v0, v7}, Landroid/widget/Button;->setTextColor(I)V

    .line 259
    new-instance v4, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v5, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->logoBitmap:Landroid/graphics/Bitmap;

    invoke-direct {v4, v5}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 260
    iget-object v4, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->btnText:Ljava/lang/String;

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 261
    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v4, v6, v6}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 283
    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setClickable(Z)V

    .line 284
    new-instance v4, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog$3;

    invoke-direct {v4, p0}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog$3;-><init>(Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;)V

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 292
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 293
    .local v3, "params":Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v4, 0x3f000000    # 0.5f

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 294
    invoke-virtual {v0, v3}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 296
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 297
    const/high16 v4, -0x1000000

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 298
    iget-object v4, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->mainLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 299
    return-void
.end method

.method private createTitle()V
    .locals 10

    .prologue
    const/16 v9, 0xa

    const/4 v8, -0x2

    .line 149
    const/4 v6, 0x1

    invoke-virtual {p0, v6}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->requestWindowFeature(I)Z

    .line 151
    new-instance v2, Landroid/widget/RelativeLayout;

    invoke-virtual {p0}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v2, v6}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 152
    .local v2, "layout":Landroid/widget/RelativeLayout;
    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v6, -0x1

    const/16 v7, 0x64

    invoke-direct {v3, v6, v7}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 154
    .local v3, "params":Landroid/widget/RelativeLayout$LayoutParams;
    new-instance v5, Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 155
    .local v5, "titleView":Landroid/widget/ImageView;
    iget-object v6, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->logoBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 157
    new-instance v6, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v6, v8, v8}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 159
    new-instance v1, Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v1, v6}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 160
    .local v1, "closeView":Landroid/widget/ImageView;
    iget-object v6, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->closeBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v6}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 161
    new-instance v6, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v6, v8, v8}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v6}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 162
    new-instance v6, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog$2;

    invoke-direct {v6, p0}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog$2;-><init>(Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;)V

    invoke-virtual {v1, v6}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 172
    new-instance v4, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v4, v8, v8}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 173
    .local v4, "titleParams":Landroid/widget/RelativeLayout$LayoutParams;
    const/16 v6, 0x9

    invoke-virtual {v4, v6}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 174
    const/16 v6, 0xd

    invoke-virtual {v4, v6}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 175
    iput v9, v4, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    .line 177
    iput v9, v4, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 178
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v0, v8, v8}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 181
    .local v0, "closeParams":Landroid/widget/RelativeLayout$LayoutParams;
    invoke-virtual {v1, v9, v9, v9, v9}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 182
    const/16 v6, 0xb

    invoke-virtual {v0, v6}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 183
    const/16 v6, 0xf

    invoke-virtual {v0, v6}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 185
    invoke-virtual {v2, v5, v4}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 186
    invoke-virtual {v2, v1, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 187
    const/high16 v6, -0x1000000

    invoke-virtual {v2, v6}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    .line 194
    iget-object v6, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->mainLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 196
    return-void
.end method

.method private createWebView()V
    .locals 5

    .prologue
    const/4 v4, -0x1

    .line 223
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 224
    .local v0, "layout":Landroid/widget/LinearLayout;
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 225
    .local v1, "layoutParams":Landroid/widget/LinearLayout$LayoutParams;
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 226
    new-instance v2, Landroid/webkit/WebView;

    invoke-virtual {p0}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->webView:Landroid/webkit/WebView;

    .line 227
    iget-object v2, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->webView:Landroid/webkit/WebView;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v3, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 228
    iget-object v2, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->webView:Landroid/webkit/WebView;

    new-instance v3, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog$UserAgreeWebViewClient;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog$UserAgreeWebViewClient;-><init>(Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;Lcom/com2us/module/activeuser/useragree/UserAgreeDialog$UserAgreeWebViewClient;)V

    invoke-virtual {v2, v3}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 229
    iget-object v2, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->webView:Landroid/webkit/WebView;

    invoke-virtual {v2}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 238
    iget-object v2, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->webView:Landroid/webkit/WebView;

    iget-object v3, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->url:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 240
    iget-object v2, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 241
    iget-object v2, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->mainLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 244
    return-void
.end method

.method private createWebViewForKindle()V
    .locals 6

    .prologue
    const/4 v5, -0x1

    const/4 v4, -0x2

    .line 207
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 208
    .local v0, "layout":Landroid/widget/LinearLayout;
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 209
    .local v1, "layoutParams":Landroid/widget/LinearLayout$LayoutParams;
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 210
    new-instance v2, Landroid/webkit/WebView;

    invoke-virtual {p0}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->webView:Landroid/webkit/WebView;

    .line 211
    iget-object v2, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->webView:Landroid/webkit/WebView;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v3, v5, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 212
    iget-object v2, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->webView:Landroid/webkit/WebView;

    new-instance v3, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog$UserAgreeWebViewClient;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog$UserAgreeWebViewClient;-><init>(Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;Lcom/com2us/module/activeuser/useragree/UserAgreeDialog$UserAgreeWebViewClient;)V

    invoke-virtual {v2, v3}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 213
    iget-object v2, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->webView:Landroid/webkit/WebView;

    invoke-virtual {v2}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 215
    iget-object v2, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->webView:Landroid/webkit/WebView;

    iget-object v3, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->url:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 217
    iget-object v2, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 218
    iget-object v2, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->mainLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 219
    return-void
.end method


# virtual methods
.method destroy()V
    .locals 1

    .prologue
    .line 140
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->destroyed:Z

    .line 141
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->mSpinner:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_0

    .line 142
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->mSpinner:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 143
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->mSpinner:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->hide()V

    .line 145
    :cond_0
    invoke-virtual {p0}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->dismiss()V

    .line 146
    return-void
.end method

.method public onBackPressed()V
    .locals 0

    .prologue
    .line 302
    invoke-super {p0}, Landroid/app/Dialog;->onBackPressed()V

    .line 303
    invoke-virtual {p0}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->destroy()V

    .line 304
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 10
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/high16 v9, 0x3f000000    # 0.5f

    const/4 v8, 0x1

    const/4 v6, 0x0

    const/4 v5, -0x1

    .line 75
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    .line 77
    invoke-virtual {p0}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Window;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v3

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    .line 79
    .local v1, "display":Landroid/view/Display;
    invoke-virtual {p0}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    .line 78
    iput v3, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->scale:F

    .line 81
    invoke-virtual {p0}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    iget v2, v3, Landroid/content/res/Configuration;->orientation:I

    .line 83
    .local v2, "orientation":I
    const/4 v3, 0x2

    if-ne v2, v3, :cond_0

    .line 84
    sget-object v0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->DIMENSIONS_DIFF_LANDSCAPE:[F

    .line 86
    .local v0, "dimensions":[F
    :goto_0
    new-instance v3, Landroid/app/ProgressDialog;

    invoke-virtual {p0}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->mSpinner:Landroid/app/ProgressDialog;

    .line 87
    iget-object v3, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->mSpinner:Landroid/app/ProgressDialog;

    invoke-virtual {v3, v8}, Landroid/app/ProgressDialog;->requestWindowFeature(I)Z

    .line 88
    iget-object v3, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->mSpinner:Landroid/app/ProgressDialog;

    const-string v4, "Loading..."

    invoke-virtual {v3, v4}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 89
    iget-object v3, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->mSpinner:Landroid/app/ProgressDialog;

    new-instance v4, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog$1;

    invoke-direct {v4, p0}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog$1;-><init>(Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;)V

    invoke-virtual {v3, v4}, Landroid/app/ProgressDialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 102
    iget-object v3, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->mSpinner:Landroid/app/ProgressDialog;

    invoke-virtual {v3, v6}, Landroid/app/ProgressDialog;->setCanceledOnTouchOutside(Z)V

    .line 105
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->mainLayout:Landroid/widget/LinearLayout;

    .line 106
    iget-object v3, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->mainLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 107
    iget-object v3, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->mainLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 109
    invoke-direct {p0}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->createTitle()V

    .line 111
    invoke-virtual {p0, v6}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->setCanceledOnTouchOutside(Z)V

    .line 117
    sget-object v3, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    const-string v4, "Kindle Fire"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 118
    invoke-direct {p0}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->createWebViewForKindle()V

    .line 119
    iget-object v3, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->mainLayout:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v4, v5, v5}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v3, v4}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    :goto_1
    return-void

    .line 84
    .end local v0    # "dimensions":[F
    :cond_0
    sget-object v0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->DIMENSIONS_DIFF_PORTRAIT:[F

    goto :goto_0

    .line 122
    .restart local v0    # "dimensions":[F
    :cond_1
    invoke-direct {p0}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->createWebView()V

    .line 123
    iget-object v3, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->mainLayout:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    .line 124
    invoke-virtual {v1}, Landroid/view/Display;->getWidth()I

    move-result v5

    aget v6, v0, v6

    iget v7, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->scale:F

    mul-float/2addr v6, v7

    add-float/2addr v6, v9

    float-to-int v6, v6

    sub-int/2addr v5, v6

    .line 125
    invoke-virtual {v1}, Landroid/view/Display;->getHeight()I

    move-result v6

    aget v7, v0, v8

    iget v8, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->scale:F

    mul-float/2addr v7, v8

    add-float/2addr v7, v9

    float-to-int v7, v7

    sub-int/2addr v6, v7

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 123
    invoke-virtual {p0, v3, v4}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    .line 309
    invoke-super {p0, p1, p2}, Landroid/app/Dialog;->onKeyDown(ILandroid/view/KeyEvent;)Z

    .line 310
    const/4 v0, 0x1

    return v0
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 1
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    .line 315
    invoke-super {p0, p1, p2}, Landroid/app/Dialog;->onKeyUp(ILandroid/view/KeyEvent;)Z

    .line 316
    const/4 v0, 0x1

    return v0
.end method

.method setBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V
    .locals 0
    .param p1, "logo"    # Landroid/graphics/Bitmap;
    .param p2, "button"    # Landroid/graphics/Bitmap;

    .prologue
    .line 135
    iput-object p1, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->logoBitmap:Landroid/graphics/Bitmap;

    .line 136
    iput-object p2, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->closeBitmap:Landroid/graphics/Bitmap;

    .line 137
    return-void
.end method

.method setUrl(Ljava/lang/String;)V
    .locals 0
    .param p1, "url"    # Ljava/lang/String;

    .prologue
    .line 131
    iput-object p1, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->url:Ljava/lang/String;

    .line 132
    return-void
.end method
