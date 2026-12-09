.class public Lcom/com2us/hub/activity/TabsFragment;
.super Landroid/support/v4/app/Fragment;

# interfaces
.implements Landroid/widget/TabHost$OnTabChangeListener;


# static fields
.field public static final TAB_FRIENDS:Ljava/lang/String; = "friends"

.field public static final TAB_GAMES:Ljava/lang/String; = "games"

.field public static final TAB_HOME:Ljava/lang/String; = "home"

.field private static final a:Ljava/lang/String; = "FragmentTabs"


# instance fields
.field private a:I

.field private a:Landroid/view/View;

.field private a:Landroid/widget/TabHost;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/support/v4/app/Fragment;-><init>()V

    return-void
.end method

.method private a(Ljava/lang/String;II)Landroid/widget/TabHost$TabSpec;
    .locals 4

    const-string v0, "FragmentTabs"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "buildTab(): tag="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Lcom/com2us/hub/activity/TabsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget v2, Lcom/com2us/hub/R$layout;->tab:I

    iget-object v0, p0, Lcom/com2us/hub/activity/TabsFragment;->a:Landroid/view/View;

    const v3, 0x1020013

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v0, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    sget v0, Lcom/com2us/hub/R$id;->text:I

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(I)V

    iget-object v0, p0, Lcom/com2us/hub/activity/TabsFragment;->a:Landroid/widget/TabHost;

    invoke-virtual {v0, p1}, Landroid/widget/TabHost;->newTabSpec(Ljava/lang/String;)Landroid/widget/TabHost$TabSpec;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/TabHost$TabSpec;->setIndicator(Landroid/view/View;)Landroid/widget/TabHost$TabSpec;

    invoke-virtual {v0, p3}, Landroid/widget/TabHost$TabSpec;->setContent(I)Landroid/widget/TabHost$TabSpec;

    return-object v0
.end method

.method private a()V
    .locals 4

    iget-object v0, p0, Lcom/com2us/hub/activity/TabsFragment;->a:Landroid/widget/TabHost;

    invoke-virtual {v0}, Landroid/widget/TabHost;->setup()V

    iget-object v0, p0, Lcom/com2us/hub/activity/TabsFragment;->a:Landroid/widget/TabHost;

    const-string v1, "home"

    sget v2, Lcom/com2us/hub/R$string;->HUB_HOME_TITLE:I

    sget v3, Lcom/com2us/hub/R$id;->tab_1:I

    invoke-direct {p0, v1, v2, v3}, Lcom/com2us/hub/activity/TabsFragment;->a(Ljava/lang/String;II)Landroid/widget/TabHost$TabSpec;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TabHost;->addTab(Landroid/widget/TabHost$TabSpec;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/TabsFragment;->a:Landroid/widget/TabHost;

    const-string v1, "friends"

    sget v2, Lcom/com2us/hub/R$string;->HUB_ACCOUNTEDIT_AUTH_TITLE:I

    sget v3, Lcom/com2us/hub/R$id;->tab_2:I

    invoke-direct {p0, v1, v2, v3}, Lcom/com2us/hub/activity/TabsFragment;->a(Ljava/lang/String;II)Landroid/widget/TabHost$TabSpec;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TabHost;->addTab(Landroid/widget/TabHost$TabSpec;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/TabsFragment;->a:Landroid/widget/TabHost;

    const-string v1, "games"

    sget v2, Lcom/com2us/hub/R$string;->HUB_ACCOUNTEDIT_BLOODTYPE_TEXT_A:I

    sget v3, Lcom/com2us/hub/R$id;->tab_3:I

    invoke-direct {p0, v1, v2, v3}, Lcom/com2us/hub/activity/TabsFragment;->a(Ljava/lang/String;II)Landroid/widget/TabHost$TabSpec;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TabHost;->addTab(Landroid/widget/TabHost$TabSpec;)V

    return-void
.end method

.method private a(Ljava/lang/String;I)V
    .locals 2

    invoke-virtual {p0}, Lcom/com2us/hub/activity/TabsFragment;->getFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/support/v4/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/support/v4/app/Fragment;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/MyListFragment;

    invoke-direct {v1, p1}, Lcom/com2us/hub/activity/MyListFragment;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2, v1, p1}, Landroid/support/v4/app/FragmentTransaction;->replace(ILandroid/support/v4/app/Fragment;Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentTransaction;->commit()I

    :cond_0
    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 2

    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onActivityCreated(Landroid/os/Bundle;)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/TabsFragment;->setRetainInstance(Z)V

    iget-object v0, p0, Lcom/com2us/hub/activity/TabsFragment;->a:Landroid/widget/TabHost;

    invoke-virtual {v0, p0}, Landroid/widget/TabHost;->setOnTabChangedListener(Landroid/widget/TabHost$OnTabChangeListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/TabsFragment;->a:Landroid/widget/TabHost;

    iget v1, p0, Lcom/com2us/hub/activity/TabsFragment;->a:I

    invoke-virtual {v0, v1}, Landroid/widget/TabHost;->setCurrentTab(I)V

    const-string v0, "home"

    sget v1, Lcom/com2us/hub/R$id;->tab_1:I

    invoke-direct {p0, v0, v1}, Lcom/com2us/hub/activity/TabsFragment;->a(Ljava/lang/String;I)V

    return-void
.end method

.method public onAttach(Landroid/app/Activity;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onAttach(Landroid/app/Activity;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    sget v0, Lcom/com2us/hub/R$layout;->tabs_fragment:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/activity/TabsFragment;->a:Landroid/view/View;

    iget-object v0, p0, Lcom/com2us/hub/activity/TabsFragment;->a:Landroid/view/View;

    const v1, 0x1020012

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TabHost;

    iput-object v0, p0, Lcom/com2us/hub/activity/TabsFragment;->a:Landroid/widget/TabHost;

    invoke-direct {p0}, Lcom/com2us/hub/activity/TabsFragment;->a()V

    iget-object v0, p0, Lcom/com2us/hub/activity/TabsFragment;->a:Landroid/view/View;

    return-object v0
.end method

.method public onTabChanged(Ljava/lang/String;)V
    .locals 3

    const-string v0, "FragmentTabs"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onTabChanged(): tabId="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "home"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget v0, Lcom/com2us/hub/R$id;->tab_1:I

    invoke-direct {p0, p1, v0}, Lcom/com2us/hub/activity/TabsFragment;->a(Ljava/lang/String;I)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/com2us/hub/activity/TabsFragment;->a:I

    :cond_0
    :goto_0
    return-void

    :cond_1
    const-string v0, "friends"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    sget v0, Lcom/com2us/hub/R$id;->tab_2:I

    invoke-direct {p0, p1, v0}, Lcom/com2us/hub/activity/TabsFragment;->a(Ljava/lang/String;I)V

    const/4 v0, 0x1

    iput v0, p0, Lcom/com2us/hub/activity/TabsFragment;->a:I

    goto :goto_0

    :cond_2
    const-string v0, "games"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget v0, Lcom/com2us/hub/R$id;->tab_3:I

    invoke-direct {p0, p1, v0}, Lcom/com2us/hub/activity/TabsFragment;->a(Ljava/lang/String;I)V

    const/4 v0, 0x2

    iput v0, p0, Lcom/com2us/hub/activity/TabsFragment;->a:I

    goto :goto_0
.end method
