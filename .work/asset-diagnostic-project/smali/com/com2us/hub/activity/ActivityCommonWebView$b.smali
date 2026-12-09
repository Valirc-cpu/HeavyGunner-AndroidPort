.class Lcom/com2us/hub/activity/ActivityCommonWebView$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/activity/ActivityCommonWebView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityCommonWebView;


# direct methods
.method private constructor <init>(Lcom/com2us/hub/activity/ActivityCommonWebView;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ActivityCommonWebView$b;->a:Lcom/com2us/hub/activity/ActivityCommonWebView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/com2us/hub/activity/ActivityCommonWebView;Lcom/com2us/hub/activity/ActivityCommonWebView$b;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/com2us/hub/activity/ActivityCommonWebView$b;-><init>(Lcom/com2us/hub/activity/ActivityCommonWebView;)V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityCommonWebView$b;)Lcom/com2us/hub/activity/ActivityCommonWebView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityCommonWebView$b;->a:Lcom/com2us/hub/activity/ActivityCommonWebView;

    return-object v0
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityCommonWebView$b;->a:Lcom/com2us/hub/activity/ActivityCommonWebView;

    new-instance v1, Lcom/com2us/hub/activity/w;

    invoke-direct {v1, p0, p1}, Lcom/com2us/hub/activity/w;-><init>(Lcom/com2us/hub/activity/ActivityCommonWebView$b;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityCommonWebView;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityCommonWebView$b;->a:Lcom/com2us/hub/activity/ActivityCommonWebView;

    new-instance v1, Lcom/com2us/hub/activity/x;

    invoke-direct {v1, p0, p1}, Lcom/com2us/hub/activity/x;-><init>(Lcom/com2us/hub/activity/ActivityCommonWebView$b;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityCommonWebView;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .locals 2

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityCommonWebView$b;->a:Lcom/com2us/hub/activity/ActivityCommonWebView;

    invoke-virtual {v1, v0}, Lcom/com2us/hub/activity/ActivityCommonWebView;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
