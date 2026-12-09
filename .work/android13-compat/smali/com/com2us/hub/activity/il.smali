.class Lcom/com2us/hub/activity/il;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/TabController;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/TabController;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/il;->a:Lcom/com2us/hub/activity/TabController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/com2us/hub/activity/il;->a:Lcom/com2us/hub/activity/TabController;

    iget-object v1, p0, Lcom/com2us/hub/activity/il;->a:Lcom/com2us/hub/activity/TabController;

    invoke-static {v1}, Lcom/com2us/hub/activity/TabController;->a(Lcom/com2us/hub/activity/TabController;)Landroid/widget/TabHost;

    move-result-object v1

    invoke-static {}, Lcom/com2us/hub/api/ui/Dashboard;->getTabIndex()I

    move-result v2

    invoke-static {}, Lcom/com2us/hub/api/ui/Dashboard;->getTabIndex()I

    move-result v3

    invoke-static {v0, v1, v2, v3}, Lcom/com2us/hub/activity/TabController;->a(Lcom/com2us/hub/activity/TabController;Landroid/widget/TabHost;II)V

    return-void
.end method
