.class public Lcom/com2us/hub/activity/TabControllerEx$TabManager;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/TabHost$OnTabChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/activity/TabControllerEx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TabManager"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/hub/activity/TabControllerEx$TabManager$a;,
        Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;
    }
.end annotation


# instance fields
.field private final a:I

.field private final a:Landroid/support/v4/app/FragmentActivity;

.field private final a:Landroid/widget/TabHost;

.field a:Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;

.field private final a:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/support/v4/app/FragmentActivity;Landroid/widget/TabHost;I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/com2us/hub/activity/TabControllerEx$TabManager;->a:Ljava/util/HashMap;

    iput-object p1, p0, Lcom/com2us/hub/activity/TabControllerEx$TabManager;->a:Landroid/support/v4/app/FragmentActivity;

    iput-object p2, p0, Lcom/com2us/hub/activity/TabControllerEx$TabManager;->a:Landroid/widget/TabHost;

    iput p3, p0, Lcom/com2us/hub/activity/TabControllerEx$TabManager;->a:I

    iget-object v0, p0, Lcom/com2us/hub/activity/TabControllerEx$TabManager;->a:Landroid/widget/TabHost;

    invoke-virtual {v0, p0}, Landroid/widget/TabHost;->setOnTabChangedListener(Landroid/widget/TabHost$OnTabChangeListener;)V

    return-void
.end method


# virtual methods
.method public addTab(Landroid/widget/TabHost$TabSpec;Ljava/lang/Class;Landroid/os/Bundle;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/TabHost$TabSpec;",
            "Ljava/lang/Class",
            "<*>;",
            "Landroid/os/Bundle;",
            ")V"
        }
    .end annotation

    new-instance v0, Lcom/com2us/hub/activity/TabControllerEx$TabManager$a;

    iget-object v1, p0, Lcom/com2us/hub/activity/TabControllerEx$TabManager;->a:Landroid/support/v4/app/FragmentActivity;

    invoke-direct {v0, v1}, Lcom/com2us/hub/activity/TabControllerEx$TabManager$a;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v0}, Landroid/widget/TabHost$TabSpec;->setContent(Landroid/widget/TabHost$TabContentFactory;)Landroid/widget/TabHost$TabSpec;

    invoke-virtual {p1}, Landroid/widget/TabHost$TabSpec;->getTag()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;

    invoke-direct {v1, v0, p2, p3}, Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/os/Bundle;)V

    iget-object v2, p0, Lcom/com2us/hub/activity/TabControllerEx$TabManager;->a:Landroid/support/v4/app/FragmentActivity;

    invoke-virtual {v2}, Landroid/support/v4/app/FragmentActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/support/v4/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/support/v4/app/Fragment;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;->a(Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;Landroid/support/v4/app/Fragment;)V

    invoke-static {v1}, Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;->a(Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;)Landroid/support/v4/app/Fragment;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-static {v1}, Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;->a(Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;)Landroid/support/v4/app/Fragment;

    move-result-object v2

    invoke-virtual {v2}, Landroid/support/v4/app/Fragment;->isDetached()Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/com2us/hub/activity/TabControllerEx$TabManager;->a:Landroid/support/v4/app/FragmentActivity;

    invoke-virtual {v2}, Landroid/support/v4/app/FragmentActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v2

    invoke-virtual {v2}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v2

    invoke-static {v1}, Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;->a(Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;)Landroid/support/v4/app/Fragment;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/support/v4/app/FragmentTransaction;->detach(Landroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    invoke-virtual {v2}, Landroid/support/v4/app/FragmentTransaction;->commit()I

    :cond_0
    iget-object v2, p0, Lcom/com2us/hub/activity/TabControllerEx$TabManager;->a:Ljava/util/HashMap;

    invoke-virtual {v2, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/com2us/hub/activity/TabControllerEx$TabManager;->a:Landroid/widget/TabHost;

    invoke-virtual {v0, p1}, Landroid/widget/TabHost;->addTab(Landroid/widget/TabHost$TabSpec;)V

    return-void
.end method

.method public onTabChanged(Ljava/lang/String;)V
    .locals 5

    iget-object v0, p0, Lcom/com2us/hub/activity/TabControllerEx$TabManager;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;

    iget-object v1, p0, Lcom/com2us/hub/activity/TabControllerEx$TabManager;->a:Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;

    if-eq v1, v0, :cond_2

    iget-object v1, p0, Lcom/com2us/hub/activity/TabControllerEx$TabManager;->a:Landroid/support/v4/app/FragmentActivity;

    invoke-virtual {v1}, Landroid/support/v4/app/FragmentActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/hub/activity/TabControllerEx$TabManager;->a:Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/com2us/hub/activity/TabControllerEx$TabManager;->a:Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;

    invoke-static {v2}, Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;->a(Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;)Landroid/support/v4/app/Fragment;

    move-result-object v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/com2us/hub/activity/TabControllerEx$TabManager;->a:Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;

    invoke-static {v2}, Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;->a(Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;)Landroid/support/v4/app/Fragment;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/support/v4/app/FragmentTransaction;->detach(Landroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    :cond_0
    if-eqz v0, :cond_1

    invoke-static {v0}, Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;->a(Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;)Landroid/support/v4/app/Fragment;

    move-result-object v2

    if-nez v2, :cond_3

    invoke-static {v0}, Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;->a(Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;)Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0}, Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;->a(Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;)Landroid/os/Bundle;

    move-result-object v3

    iget-object v4, p0, Lcom/com2us/hub/activity/TabControllerEx$TabManager;->a:Landroid/support/v4/app/FragmentActivity;

    invoke-static {v4, v2, v3}, Landroid/support/v4/app/Fragment;->instantiate(Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;)Landroid/support/v4/app/Fragment;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;->a(Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;Landroid/support/v4/app/Fragment;)V

    iget v2, p0, Lcom/com2us/hub/activity/TabControllerEx$TabManager;->a:I

    invoke-static {v0}, Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;->a(Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;)Landroid/support/v4/app/Fragment;

    move-result-object v3

    invoke-static {v0}, Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;->a(Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Landroid/support/v4/app/FragmentTransaction;->add(ILandroid/support/v4/app/Fragment;Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    :cond_1
    :goto_0
    iput-object v0, p0, Lcom/com2us/hub/activity/TabControllerEx$TabManager;->a:Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;

    invoke-virtual {v1}, Landroid/support/v4/app/FragmentTransaction;->commit()I

    iget-object v0, p0, Lcom/com2us/hub/activity/TabControllerEx$TabManager;->a:Landroid/support/v4/app/FragmentActivity;

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->executePendingTransactions()Z

    :cond_2
    return-void

    :cond_3
    invoke-static {v0}, Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;->a(Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;)Landroid/support/v4/app/Fragment;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/support/v4/app/FragmentTransaction;->attach(Landroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    goto :goto_0
.end method
