.class Lcom/com2us/hub/activity/dL;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityMyInfo;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityMyInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/dL;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const/4 v3, 0x0

    iget-object v1, p0, Lcom/com2us/hub/activity/dL;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

    iget-object v0, p0, Lcom/com2us/hub/activity/dL;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityMyInfo;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const-string v2, "R.id.avartar_myinfo_cells"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    invoke-static {v1, v0}, Lcom/com2us/hub/activity/ActivityMyInfo;->a(Lcom/com2us/hub/activity/ActivityMyInfo;Landroid/widget/LinearLayout;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/dL;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityMyInfo;->a(Lcom/com2us/hub/activity/ActivityMyInfo;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/dL;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityMyInfo;->a(Lcom/com2us/hub/activity/ActivityMyInfo;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_0
    iget-object v1, p0, Lcom/com2us/hub/activity/dL;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

    iget-object v0, p0, Lcom/com2us/hub/activity/dL;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityMyInfo;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const-string v2, "R.id.auth_myinfo_cells"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    invoke-static {v1, v0}, Lcom/com2us/hub/activity/ActivityMyInfo;->b(Lcom/com2us/hub/activity/ActivityMyInfo;Landroid/widget/LinearLayout;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/dL;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityMyInfo;->b(Lcom/com2us/hub/activity/ActivityMyInfo;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/dL;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityMyInfo;->b(Lcom/com2us/hub/activity/ActivityMyInfo;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_1
    iget-object v1, p0, Lcom/com2us/hub/activity/dL;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

    iget-object v0, p0, Lcom/com2us/hub/activity/dL;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityMyInfo;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const-string v2, "R.id.profileList_myinfo_cells"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    invoke-static {v1, v0}, Lcom/com2us/hub/activity/ActivityMyInfo;->c(Lcom/com2us/hub/activity/ActivityMyInfo;Landroid/widget/LinearLayout;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/dL;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityMyInfo;->c(Lcom/com2us/hub/activity/ActivityMyInfo;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/com2us/hub/activity/dL;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityMyInfo;->c(Lcom/com2us/hub/activity/ActivityMyInfo;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_2
    return-void
.end method
