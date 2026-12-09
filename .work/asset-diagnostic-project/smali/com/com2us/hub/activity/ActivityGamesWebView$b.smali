.class Lcom/com2us/hub/activity/ActivityGamesWebView$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/activity/ActivityGamesWebView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityGamesWebView;


# direct methods
.method private constructor <init>(Lcom/com2us/hub/activity/ActivityGamesWebView;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ActivityGamesWebView$b;->a:Lcom/com2us/hub/activity/ActivityGamesWebView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/com2us/hub/activity/ActivityGamesWebView;Lcom/com2us/hub/activity/ActivityGamesWebView$b;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/com2us/hub/activity/ActivityGamesWebView$b;-><init>(Lcom/com2us/hub/activity/ActivityGamesWebView;)V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityGamesWebView$b;)Lcom/com2us/hub/activity/ActivityGamesWebView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGamesWebView$b;->a:Lcom/com2us/hub/activity/ActivityGamesWebView;

    return-object v0
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .locals 2

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityGamesWebView$b;->a:Lcom/com2us/hub/activity/ActivityGamesWebView;

    invoke-virtual {v1}, Lcom/com2us/hub/activity/ActivityGamesWebView;->getParent()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityGamesWebView$b;->a:Lcom/com2us/hub/activity/ActivityGamesWebView;

    invoke-virtual {v1}, Lcom/com2us/hub/activity/ActivityGamesWebView;->getParent()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0
.end method

.method public b(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGamesWebView$b;->a:Lcom/com2us/hub/activity/ActivityGamesWebView;

    new-instance v1, Lcom/com2us/hub/activity/df;

    invoke-direct {v1, p0, p1}, Lcom/com2us/hub/activity/df;-><init>(Lcom/com2us/hub/activity/ActivityGamesWebView$b;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityGamesWebView;->runOnUiThread(Ljava/lang/Runnable;)V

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

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityGamesWebView$b;->a:Lcom/com2us/hub/activity/ActivityGamesWebView;

    invoke-virtual {v1, v0}, Lcom/com2us/hub/activity/ActivityGamesWebView;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
