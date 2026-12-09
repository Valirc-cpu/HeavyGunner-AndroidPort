.class public Lcom/com2us/hub/activity/TabControllerEx;
.super Landroid/support/v4/app/FragmentActivity;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/hub/activity/TabControllerEx$TabManager;
    }
.end annotation


# instance fields
.field a:Landroid/widget/TabHost;

.field a:Lcom/com2us/hub/activity/TabControllerEx$TabManager;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/support/v4/app/FragmentActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 4

    const/4 v3, 0x0

    const-string v0, "R.style.HubTheme"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/TabControllerEx;->setTheme(I)V

    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    sget v0, Lcom/com2us/hub/R$layout;->tabs_fragment:I

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/TabControllerEx;->setContentView(I)V

    const v0, 0x1020012

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/TabControllerEx;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TabHost;

    iput-object v0, p0, Lcom/com2us/hub/activity/TabControllerEx;->a:Landroid/widget/TabHost;

    iget-object v0, p0, Lcom/com2us/hub/activity/TabControllerEx;->a:Landroid/widget/TabHost;

    invoke-virtual {v0}, Landroid/widget/TabHost;->setup()V

    new-instance v0, Lcom/com2us/hub/activity/TabControllerEx$TabManager;

    iget-object v1, p0, Lcom/com2us/hub/activity/TabControllerEx;->a:Landroid/widget/TabHost;

    const v2, 0x1020011

    invoke-direct {v0, p0, v1, v2}, Lcom/com2us/hub/activity/TabControllerEx$TabManager;-><init>(Landroid/support/v4/app/FragmentActivity;Landroid/widget/TabHost;I)V

    iput-object v0, p0, Lcom/com2us/hub/activity/TabControllerEx;->a:Lcom/com2us/hub/activity/TabControllerEx$TabManager;

    iget-object v0, p0, Lcom/com2us/hub/activity/TabControllerEx;->a:Lcom/com2us/hub/activity/TabControllerEx$TabManager;

    iget-object v1, p0, Lcom/com2us/hub/activity/TabControllerEx;->a:Landroid/widget/TabHost;

    const-string v2, "simple"

    invoke-virtual {v1, v2}, Landroid/widget/TabHost;->newTabSpec(Ljava/lang/String;)Landroid/widget/TabHost$TabSpec;

    move-result-object v1

    const-string v2, "Simple"

    invoke-virtual {v1, v2}, Landroid/widget/TabHost$TabSpec;->setIndicator(Ljava/lang/CharSequence;)Landroid/widget/TabHost$TabSpec;

    move-result-object v1

    const-class v2, Lcom/com2us/hub/activity/FragmentActivitySimple;

    invoke-virtual {v0, v1, v2, v3}, Lcom/com2us/hub/activity/TabControllerEx$TabManager;->addTab(Landroid/widget/TabHost$TabSpec;Ljava/lang/Class;Landroid/os/Bundle;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/TabControllerEx;->a:Lcom/com2us/hub/activity/TabControllerEx$TabManager;

    iget-object v1, p0, Lcom/com2us/hub/activity/TabControllerEx;->a:Landroid/widget/TabHost;

    const-string v2, "contacts"

    invoke-virtual {v1, v2}, Landroid/widget/TabHost;->newTabSpec(Ljava/lang/String;)Landroid/widget/TabHost$TabSpec;

    move-result-object v1

    const-string v2, "Contacts"

    invoke-virtual {v1, v2}, Landroid/widget/TabHost$TabSpec;->setIndicator(Ljava/lang/CharSequence;)Landroid/widget/TabHost$TabSpec;

    move-result-object v1

    const-class v2, Lcom/com2us/hub/activity/MyListFragment;

    invoke-virtual {v0, v1, v2, v3}, Lcom/com2us/hub/activity/TabControllerEx$TabManager;->addTab(Landroid/widget/TabHost$TabSpec;Ljava/lang/Class;Landroid/os/Bundle;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/TabControllerEx;->a:Lcom/com2us/hub/activity/TabControllerEx$TabManager;

    iget-object v1, p0, Lcom/com2us/hub/activity/TabControllerEx;->a:Landroid/widget/TabHost;

    const-string v2, "custom"

    invoke-virtual {v1, v2}, Landroid/widget/TabHost;->newTabSpec(Ljava/lang/String;)Landroid/widget/TabHost$TabSpec;

    move-result-object v1

    const-string v2, "Custom"

    invoke-virtual {v1, v2}, Landroid/widget/TabHost$TabSpec;->setIndicator(Ljava/lang/CharSequence;)Landroid/widget/TabHost$TabSpec;

    move-result-object v1

    const-class v2, Lcom/com2us/hub/activity/MyListFragment;

    invoke-virtual {v0, v1, v2, v3}, Lcom/com2us/hub/activity/TabControllerEx$TabManager;->addTab(Landroid/widget/TabHost$TabSpec;Ljava/lang/Class;Landroid/os/Bundle;)V

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/TabControllerEx;->a:Landroid/widget/TabHost;

    const-string v1, "tab"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TabHost;->setCurrentTabByTag(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    const-string v0, "tab"

    iget-object v1, p0, Lcom/com2us/hub/activity/TabControllerEx;->a:Landroid/widget/TabHost;

    invoke-virtual {v1}, Landroid/widget/TabHost;->getCurrentTabTag()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
