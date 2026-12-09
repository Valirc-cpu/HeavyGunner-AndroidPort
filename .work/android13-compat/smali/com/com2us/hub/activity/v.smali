.class Lcom/com2us/hub/activity/v;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityCommonWebView$a;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityCommonWebView$a;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/v;->a:Lcom/com2us/hub/activity/ActivityCommonWebView$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/v;->a:Lcom/com2us/hub/activity/ActivityCommonWebView$a;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityCommonWebView$a;->a(Lcom/com2us/hub/activity/ActivityCommonWebView$a;)Lcom/com2us/hub/activity/ActivityCommonWebView;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityCommonWebView;->a(Lcom/com2us/hub/activity/ActivityCommonWebView;)Landroid/widget/ProgressBar;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    return-void
.end method
