.class Lcom/com2us/hub/activity/w;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityCommonWebView$b;

.field private final synthetic a:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityCommonWebView$b;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/w;->a:Lcom/com2us/hub/activity/ActivityCommonWebView$b;

    iput-object p2, p0, Lcom/com2us/hub/activity/w;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/w;->a:Lcom/com2us/hub/activity/ActivityCommonWebView$b;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityCommonWebView$b;->a(Lcom/com2us/hub/activity/ActivityCommonWebView$b;)Lcom/com2us/hub/activity/ActivityCommonWebView;

    move-result-object v0

    const-string v1, "startYoutube toast"

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/UIAssistance;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/w;->a:Lcom/com2us/hub/activity/ActivityCommonWebView$b;

    iget-object v1, p0, Lcom/com2us/hub/activity/w;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityCommonWebView$b;->c(Ljava/lang/String;)V

    return-void
.end method
