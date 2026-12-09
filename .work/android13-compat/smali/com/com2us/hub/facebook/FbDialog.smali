.class public Lcom/com2us/hub/facebook/FbDialog;
.super Landroid/app/Dialog;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/hub/facebook/FbDialog$a;
    }
.end annotation


# static fields
.field static final a:I = -0x927b4c

.field static final a:Landroid/widget/FrameLayout$LayoutParams;

.field static final a:Ljava/lang/String; = "touch"

.field static final a:[F

.field static final b:I = 0x4

.field static final b:Ljava/lang/String; = "icon.png"

.field static final b:[F

.field static final c:I = 0x2


# instance fields
.field private a:Landroid/app/ProgressDialog;

.field private a:Landroid/webkit/WebView;

.field private a:Landroid/widget/FrameLayout;

.field private a:Landroid/widget/ImageView;

.field private a:Lcom/com2us/hub/facebook/Facebook$DialogListener;

.field private c:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v2, 0x2

    const/4 v1, -0x1

    new-array v0, v2, [F

    fill-array-data v0, :array_0

    sput-object v0, Lcom/com2us/hub/facebook/FbDialog;->a:[F

    new-array v0, v2, [F

    fill-array-data v0, :array_1

    sput-object v0, Lcom/com2us/hub/facebook/FbDialog;->b:[F

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    sput-object v0, Lcom/com2us/hub/facebook/FbDialog;->a:Landroid/widget/FrameLayout$LayoutParams;

    return-void

    :array_0
    .array-data 4
        0x41a00000    # 20.0f
        0x42700000    # 60.0f
    .end array-data

    :array_1
    .array-data 4
        0x42200000    # 40.0f
        0x42700000    # 60.0f
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lcom/com2us/hub/facebook/Facebook$DialogListener;)V
    .locals 1

    const v0, 0x1030010

    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object p2, p0, Lcom/com2us/hub/facebook/FbDialog;->c:Ljava/lang/String;

    iput-object p3, p0, Lcom/com2us/hub/facebook/FbDialog;->a:Lcom/com2us/hub/facebook/Facebook$DialogListener;

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/facebook/FbDialog;)Landroid/app/ProgressDialog;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/facebook/FbDialog;->a:Landroid/app/ProgressDialog;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/facebook/FbDialog;)Landroid/webkit/WebView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/facebook/FbDialog;->a:Landroid/webkit/WebView;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/facebook/FbDialog;)Landroid/widget/FrameLayout;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/facebook/FbDialog;->a:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/facebook/FbDialog;)Landroid/widget/ImageView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/facebook/FbDialog;->a:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/facebook/FbDialog;)Lcom/com2us/hub/facebook/Facebook$DialogListener;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/facebook/FbDialog;->a:Lcom/com2us/hub/facebook/Facebook$DialogListener;

    return-object v0
.end method

.method private a()V
    .locals 2

    new-instance v0, Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/com2us/hub/facebook/FbDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/com2us/hub/facebook/FbDialog;->a:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/com2us/hub/facebook/FbDialog;->a:Landroid/widget/ImageView;

    new-instance v1, Lcom/com2us/hub/facebook/d;

    invoke-direct {v1, p0}, Lcom/com2us/hub/facebook/d;-><init>(Lcom/com2us/hub/facebook/FbDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p0}, Lcom/com2us/hub/facebook/FbDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "R.drawable.close"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/facebook/FbDialog;->a:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/com2us/hub/facebook/FbDialog;->a:Landroid/widget/ImageView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method private a(I)V
    .locals 4

    const/4 v3, 0x0

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/com2us/hub/facebook/FbDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/webkit/WebView;

    invoke-virtual {p0}, Lcom/com2us/hub/facebook/FbDialog;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/com2us/hub/facebook/FbDialog;->a:Landroid/webkit/WebView;

    iget-object v1, p0, Lcom/com2us/hub/facebook/FbDialog;->a:Landroid/webkit/WebView;

    invoke-virtual {v1, v3}, Landroid/webkit/WebView;->setVerticalScrollBarEnabled(Z)V

    iget-object v1, p0, Lcom/com2us/hub/facebook/FbDialog;->a:Landroid/webkit/WebView;

    invoke-virtual {v1, v3}, Landroid/webkit/WebView;->setHorizontalScrollBarEnabled(Z)V

    iget-object v1, p0, Lcom/com2us/hub/facebook/FbDialog;->a:Landroid/webkit/WebView;

    new-instance v2, Lcom/com2us/hub/facebook/FbDialog$a;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/com2us/hub/facebook/FbDialog$a;-><init>(Lcom/com2us/hub/facebook/FbDialog;Lcom/com2us/hub/facebook/FbDialog$a;)V

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    iget-object v1, p0, Lcom/com2us/hub/facebook/FbDialog;->a:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    iget-object v1, p0, Lcom/com2us/hub/facebook/FbDialog;->a:Landroid/webkit/WebView;

    iget-object v2, p0, Lcom/com2us/hub/facebook/FbDialog;->c:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/com2us/hub/facebook/FbDialog;->a:Landroid/webkit/WebView;

    sget-object v2, Lcom/com2us/hub/facebook/FbDialog;->a:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, Lcom/com2us/hub/facebook/FbDialog;->a:Landroid/webkit/WebView;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->setVisibility(I)V

    invoke-virtual {v0, p1, p1, p1, p1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v1, p0, Lcom/com2us/hub/facebook/FbDialog;->a:Landroid/webkit/WebView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v1, p0, Lcom/com2us/hub/facebook/FbDialog;->a:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    const/4 v2, 0x1

    const/4 v4, -0x1

    const/4 v3, -0x2

    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    new-instance v0, Landroid/app/ProgressDialog;

    invoke-virtual {p0}, Lcom/com2us/hub/facebook/FbDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/com2us/hub/facebook/FbDialog;->a:Landroid/app/ProgressDialog;

    iget-object v0, p0, Lcom/com2us/hub/facebook/FbDialog;->a:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->requestWindowFeature(I)Z

    iget-object v0, p0, Lcom/com2us/hub/facebook/FbDialog;->a:Landroid/app/ProgressDialog;

    const-string v1, "Loading..."

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    invoke-virtual {p0, v2}, Lcom/com2us/hub/facebook/FbDialog;->requestWindowFeature(I)Z

    new-instance v0, Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Lcom/com2us/hub/facebook/FbDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/com2us/hub/facebook/FbDialog;->a:Landroid/widget/FrameLayout;

    invoke-direct {p0}, Lcom/com2us/hub/facebook/FbDialog;->a()V

    iget-object v0, p0, Lcom/com2us/hub/facebook/FbDialog;->a:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    invoke-direct {p0, v0}, Lcom/com2us/hub/facebook/FbDialog;->a(I)V

    iget-object v0, p0, Lcom/com2us/hub/facebook/FbDialog;->a:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/com2us/hub/facebook/FbDialog;->a:Landroid/widget/ImageView;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/com2us/hub/facebook/FbDialog;->a:Landroid/widget/FrameLayout;

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v1, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lcom/com2us/hub/facebook/FbDialog;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
