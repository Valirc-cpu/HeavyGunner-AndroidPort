.class Lcom/com2us/hub/activity/ik;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/TabHost$OnTabChangeListener;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/TabController;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/TabController;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ik;->a:Lcom/com2us/hub/activity/TabController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTabChanged(Ljava/lang/String;)V
    .locals 4

    iget-object v0, p0, Lcom/com2us/hub/activity/ik;->a:Lcom/com2us/hub/activity/TabController;

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/TabController;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    iget-object v1, p0, Lcom/com2us/hub/activity/ik;->a:Lcom/com2us/hub/activity/TabController;

    invoke-static {v1}, Lcom/com2us/hub/activity/TabController;->a(Lcom/com2us/hub/activity/TabController;)Landroid/widget/TabHost;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/TabHost;->getApplicationWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    iget-object v0, p0, Lcom/com2us/hub/activity/ik;->a:Lcom/com2us/hub/activity/TabController;

    iget-object v1, p0, Lcom/com2us/hub/activity/ik;->a:Lcom/com2us/hub/activity/TabController;

    invoke-static {v1}, Lcom/com2us/hub/activity/TabController;->a(Lcom/com2us/hub/activity/TabController;)Landroid/widget/TabHost;

    move-result-object v1

    invoke-static {}, Lcom/com2us/hub/api/ui/Dashboard;->getTabIndex()I

    move-result v2

    iget-object v3, p0, Lcom/com2us/hub/activity/ik;->a:Lcom/com2us/hub/activity/TabController;

    invoke-static {v3}, Lcom/com2us/hub/activity/TabController;->a(Lcom/com2us/hub/activity/TabController;)Landroid/widget/TabHost;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/TabHost;->getCurrentTab()I

    move-result v3

    invoke-static {v0, v1, v2, v3}, Lcom/com2us/hub/activity/TabController;->a(Lcom/com2us/hub/activity/TabController;Landroid/widget/TabHost;II)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ik;->a:Lcom/com2us/hub/activity/TabController;

    invoke-static {v0}, Lcom/com2us/hub/activity/TabController;->a(Lcom/com2us/hub/activity/TabController;)Landroid/widget/TabHost;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TabHost;->getCurrentTab()I

    move-result v0

    invoke-static {v0}, Lcom/com2us/hub/api/ui/Dashboard;->setTabIndex(I)V

    return-void
.end method
