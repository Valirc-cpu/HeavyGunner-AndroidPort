.class Lcom/com2us/hub/activity/dj;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityImageViewer$a;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityImageViewer$a;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/dj;->a:Lcom/com2us/hub/activity/ActivityImageViewer$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/dj;->a:Lcom/com2us/hub/activity/ActivityImageViewer$a;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityImageViewer$a;->a(Lcom/com2us/hub/activity/ActivityImageViewer$a;)Lcom/com2us/hub/activity/ActivityImageViewer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityImageViewer;->finish()V

    return-void
.end method
