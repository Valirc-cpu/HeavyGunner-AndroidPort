.class public Lcom/com2us/hub/activity/TabController;
.super Landroid/app/ActivityGroup;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/hub/activity/TabController$a;
    }
.end annotation


# instance fields
.field private a:Landroid/app/LocalActivityManager;

.field private a:Landroid/widget/Button;

.field private a:Landroid/widget/ImageView;

.field private a:Landroid/widget/TabHost;

.field private a:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private b:Landroid/widget/ImageView;

.field private b:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Landroid/widget/ImageView;",
            ">;"
        }
    .end annotation
.end field

.field private c:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0}, Landroid/app/ActivityGroup;-><init>()V

    iput-object v0, p0, Lcom/com2us/hub/activity/TabController;->a:Ljava/util/ArrayList;

    iput-object v0, p0, Lcom/com2us/hub/activity/TabController;->a:Landroid/widget/Button;

    iput-object v0, p0, Lcom/com2us/hub/activity/TabController;->a:Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/com2us/hub/activity/TabController;->b:Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/com2us/hub/activity/TabController;->c:Landroid/widget/ImageView;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/com2us/hub/activity/TabController;->b:Ljava/util/ArrayList;

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/TabController;)Landroid/widget/TabHost;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/TabController;->a:Landroid/widget/TabHost;

    return-object v0
.end method

.method private a(IJZ)V
    .locals 11

    new-instance v10, Landroid/view/animation/AnimationSet;

    const/4 v0, 0x1

    invoke-direct {v10, v0}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    if-eqz p4, :cond_0

    new-instance v0, Landroid/view/animation/AlphaAnimation;

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    move-object v9, v0

    :goto_0
    invoke-virtual {v9, p2, p3}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    const/4 v0, 0x1

    invoke-virtual {v9, v0}, Landroid/view/animation/AlphaAnimation;->setFillEnabled(Z)V

    const/4 v0, 0x1

    invoke-virtual {v9, v0}, Landroid/view/animation/AlphaAnimation;->setFillAfter(Z)V

    if-eqz p4, :cond_1

    new-instance v0, Landroid/view/animation/ScaleAnimation;

    const v1, 0x3f333333    # 0.7f

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3f333333    # 0.7f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x1

    const/high16 v6, 0x3f000000    # 0.5f

    const/4 v7, 0x1

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct/range {v0 .. v8}, Landroid/view/animation/ScaleAnimation;-><init>(FFFFIFIF)V

    :goto_1
    invoke-virtual {v0, p2, p3}, Landroid/view/animation/ScaleAnimation;->setDuration(J)V

    const/4 v1, 0x1

    invoke-virtual {v10, v1}, Landroid/view/animation/AnimationSet;->setFillAfter(Z)V

    invoke-virtual {v10, v9}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    invoke-virtual {v10, v0}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/TabController;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0, v10}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    return-void

    :cond_0
    new-instance v0, Landroid/view/animation/AlphaAnimation;

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    move-object v9, v0

    goto :goto_0

    :cond_1
    new-instance v0, Landroid/view/animation/ScaleAnimation;

    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x3f333333    # 0.7f

    const/high16 v3, 0x3f800000    # 1.0f

    const v4, 0x3f333333    # 0.7f

    const/4 v5, 0x1

    const/high16 v6, 0x3f000000    # 0.5f

    const/4 v7, 0x1

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct/range {v0 .. v8}, Landroid/view/animation/ScaleAnimation;-><init>(FFFFIFIF)V

    goto :goto_1
.end method

.method private a(Landroid/widget/TabHost;II)V
    .locals 4

    const/4 v0, 0x0

    if-ne p2, p3, :cond_2

    :goto_0
    :try_start_0
    invoke-virtual {p1}, Landroid/widget/TabHost;->getTabWidget()Landroid/widget/TabWidget;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/TabWidget;->getChildCount()I

    move-result v1

    if-lt v0, v1, :cond_0

    :goto_1
    return-void

    :cond_0
    if-ne v0, p3, :cond_1

    const-wide/16 v1, 0x32

    const/4 v3, 0x1

    invoke-direct {p0, p3, v1, v2, v3}, Lcom/com2us/hub/activity/TabController;->b(IJZ)V

    const-wide/16 v1, 0x32

    const/4 v3, 0x1

    invoke-direct {p0, p3, v1, v2, v3}, Lcom/com2us/hub/activity/TabController;->a(IJZ)V

    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const-wide/16 v1, 0x32

    const/4 v3, 0x0

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/com2us/hub/activity/TabController;->b(IJZ)V

    const-wide/16 v1, 0x32

    const/4 v3, 0x0

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/com2us/hub/activity/TabController;->a(IJZ)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/NullPointerException;->printStackTrace()V

    goto :goto_1

    :cond_2
    const-wide/16 v0, 0xc8

    const/4 v2, 0x0

    :try_start_1
    invoke-direct {p0, p2, v0, v1, v2}, Lcom/com2us/hub/activity/TabController;->b(IJZ)V

    const-wide/16 v0, 0xc8

    const/4 v2, 0x0

    invoke-direct {p0, p2, v0, v1, v2}, Lcom/com2us/hub/activity/TabController;->a(IJZ)V

    const-wide/16 v0, 0x96

    const/4 v2, 0x1

    invoke-direct {p0, p3, v0, v1, v2}, Lcom/com2us/hub/activity/TabController;->b(IJZ)V

    const-wide/16 v0, 0x96

    const/4 v2, 0x1

    invoke-direct {p0, p3, v0, v1, v2}, Lcom/com2us/hub/activity/TabController;->a(IJZ)V
    :try_end_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1
.end method

.method static synthetic a(Lcom/com2us/hub/activity/TabController;Landroid/widget/TabHost;II)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/com2us/hub/activity/TabController;->a(Landroid/widget/TabHost;II)V

    return-void
.end method

.method private b(IJZ)V
    .locals 4

    const/4 v3, 0x1

    const/high16 v2, 0x3f800000    # 1.0f

    const v1, 0x3ecccccd    # 0.4f

    if-eqz p4, :cond_0

    new-instance v0, Landroid/view/animation/AlphaAnimation;

    invoke-direct {v0, v1, v2}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    :goto_0
    invoke-virtual {v0, p2, p3}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    invoke-virtual {v0, v3}, Landroid/view/animation/AlphaAnimation;->setFillEnabled(Z)V

    invoke-virtual {v0, v3}, Landroid/view/animation/AlphaAnimation;->setFillAfter(Z)V

    iget-object v1, p0, Lcom/com2us/hub/activity/TabController;->a:Landroid/widget/TabHost;

    invoke-virtual {v1}, Landroid/widget/TabHost;->getTabWidget()Landroid/widget/TabWidget;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/widget/TabWidget;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void

    :cond_0
    new-instance v0, Landroid/view/animation/AlphaAnimation;

    invoke-direct {v0, v2, v1}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    goto :goto_0
.end method


# virtual methods
.method public clickBtnHubClose(Landroid/view/View;)V
    .locals 0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/TabController;->closeHub()V

    return-void
.end method

.method public closeHub()V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/TabController;->a:Landroid/widget/Button;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/TabController;->setRequestedOrientation(I)V

    invoke-static {}, Lcom/com2us/hub/api/ui/Dashboard;->close()Z

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    invoke-super {p0, p1, p2, p3}, Landroid/app/ActivityGroup;->onActivityResult(IILandroid/content/Intent;)V

    const-string v0, "mj"

    const-string v1, "TabController onActivityResult"

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onBackPressed()V
    .locals 0

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 3

    invoke-super {p0, p1}, Landroid/app/ActivityGroup;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    const-string v0, "mj"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Local : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p1, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 6

    const-string v0, "R.style.HubTheme"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/TabController;->setTheme(I)V

    invoke-super {p0, p1}, Landroid/app/ActivityGroup;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "hub"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onCreate "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getMainActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "layout"

    const-string v2, "hub_tab_controller"

    invoke-static {v0, v1, v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/TabController;->setContentView(I)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    invoke-virtual {p0}, Lcom/com2us/hub/activity/TabController;->getLocalActivityManager()Landroid/app/LocalActivityManager;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/activity/TabController;->a:Landroid/app/LocalActivityManager;

    const-string v0, "R.id.hubTabHost"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/TabController;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TabHost;

    iput-object v0, p0, Lcom/com2us/hub/activity/TabController;->a:Landroid/widget/TabHost;

    iget-object v0, p0, Lcom/com2us/hub/activity/TabController;->a:Landroid/widget/TabHost;

    iget-object v1, p0, Lcom/com2us/hub/activity/TabController;->a:Landroid/app/LocalActivityManager;

    invoke-virtual {v0, v1}, Landroid/widget/TabHost;->setup(Landroid/app/LocalActivityManager;)V

    const-string v0, "R.id.hub_effect_for_tab_1"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/TabController;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/com2us/hub/activity/TabController;->a:Landroid/widget/ImageView;

    const-string v0, "R.id.hub_effect_for_tab_2"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/TabController;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/com2us/hub/activity/TabController;->b:Landroid/widget/ImageView;

    const-string v0, "R.id.hub_effect_for_tab_3"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/TabController;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/com2us/hub/activity/TabController;->c:Landroid/widget/ImageView;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/com2us/hub/activity/TabController;->a:Ljava/util/ArrayList;

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getSettings()Lcom/com2us/hub/api/CSHubSettings;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/CSHubSettings;->isEnableMoreGames()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/TabController;->a:Ljava/util/ArrayList;

    const-class v2, Lcom/com2us/hub/activity/ActivityGroupHome;

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/com2us/hub/activity/TabController;->a:Ljava/util/ArrayList;

    const-class v2, Lcom/com2us/hub/activity/ActivityGroupFriends;

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/com2us/hub/activity/TabController;->a:Ljava/util/ArrayList;

    const-class v2, Lcom/com2us/hub/activity/ActivityGroupGames;

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/com2us/hub/activity/TabController;->b:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/com2us/hub/activity/TabController;->a:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/com2us/hub/activity/TabController;->b:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/com2us/hub/activity/TabController;->b:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/com2us/hub/activity/TabController;->b:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/com2us/hub/activity/TabController;->c:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1
    const-string v0, "R.id.hubExitBtn"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/TabController;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/com2us/hub/activity/TabController;->a:Landroid/widget/Button;

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-class v2, Lcom/com2us/hub/activity/ActivityGroupHome;

    invoke-virtual {v0, p0, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    move-result-object v0

    iget-object v2, p0, Lcom/com2us/hub/activity/TabController;->a:Landroid/widget/TabHost;

    const-class v3, Lcom/com2us/hub/activity/ActivityGroupHome;

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TabHost;->newTabSpec(Ljava/lang/String;)Landroid/widget/TabHost$TabSpec;

    move-result-object v2

    new-instance v3, Lcom/com2us/hub/activity/TabController$a;

    const-string v4, "R.drawable.hub_tab_home"

    invoke-static {v4}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v4

    const/4 v5, 0x0

    invoke-direct {v3, p0, p0, v4, v5}, Lcom/com2us/hub/activity/TabController$a;-><init>(Lcom/com2us/hub/activity/TabController;Landroid/content/Context;II)V

    invoke-virtual {v2, v3}, Landroid/widget/TabHost$TabSpec;->setIndicator(Landroid/view/View;)Landroid/widget/TabHost$TabSpec;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/TabHost$TabSpec;->setContent(Landroid/content/Intent;)Landroid/widget/TabHost$TabSpec;

    move-result-object v0

    iget-object v2, p0, Lcom/com2us/hub/activity/TabController;->a:Landroid/widget/TabHost;

    invoke-virtual {v2, v0}, Landroid/widget/TabHost;->addTab(Landroid/widget/TabHost$TabSpec;)V

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-class v2, Lcom/com2us/hub/activity/ActivityGroupFriends;

    invoke-virtual {v0, p0, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    move-result-object v0

    iget-object v2, p0, Lcom/com2us/hub/activity/TabController;->a:Landroid/widget/TabHost;

    const-class v3, Lcom/com2us/hub/activity/ActivityGroupFriends;

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TabHost;->newTabSpec(Ljava/lang/String;)Landroid/widget/TabHost$TabSpec;

    move-result-object v2

    new-instance v3, Lcom/com2us/hub/activity/TabController$a;

    const-string v4, "R.drawable.hub_tab_friends"

    invoke-static {v4}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v4

    const/4 v5, 0x1

    invoke-direct {v3, p0, p0, v4, v5}, Lcom/com2us/hub/activity/TabController$a;-><init>(Lcom/com2us/hub/activity/TabController;Landroid/content/Context;II)V

    invoke-virtual {v2, v3}, Landroid/widget/TabHost$TabSpec;->setIndicator(Landroid/view/View;)Landroid/widget/TabHost$TabSpec;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/TabHost$TabSpec;->setContent(Landroid/content/Intent;)Landroid/widget/TabHost$TabSpec;

    move-result-object v0

    iget-object v2, p0, Lcom/com2us/hub/activity/TabController;->a:Landroid/widget/TabHost;

    invoke-virtual {v2, v0}, Landroid/widget/TabHost;->addTab(Landroid/widget/TabHost$TabSpec;)V

    if-eqz v1, :cond_0

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-class v1, Lcom/com2us/hub/activity/ActivityGroupGames;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/TabController;->a:Landroid/widget/TabHost;

    const-class v2, Lcom/com2us/hub/activity/ActivityGroupGames;

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TabHost;->newTabSpec(Ljava/lang/String;)Landroid/widget/TabHost$TabSpec;

    move-result-object v1

    new-instance v2, Lcom/com2us/hub/activity/TabController$a;

    const-string v3, "R.drawable.hub_tab_games"

    invoke-static {v3}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x2

    invoke-direct {v2, p0, p0, v3, v4}, Lcom/com2us/hub/activity/TabController$a;-><init>(Lcom/com2us/hub/activity/TabController;Landroid/content/Context;II)V

    invoke-virtual {v1, v2}, Landroid/widget/TabHost$TabSpec;->setIndicator(Landroid/view/View;)Landroid/widget/TabHost$TabSpec;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/TabHost$TabSpec;->setContent(Landroid/content/Intent;)Landroid/widget/TabHost$TabSpec;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/TabController;->a:Landroid/widget/TabHost;

    invoke-virtual {v1, v0}, Landroid/widget/TabHost;->addTab(Landroid/widget/TabHost$TabSpec;)V

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/TabController;->a:Landroid/widget/TabHost;

    new-instance v1, Lcom/com2us/hub/activity/ik;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/ik;-><init>(Lcom/com2us/hub/activity/TabController;)V

    invoke-virtual {v0, v1}, Landroid/widget/TabHost;->setOnTabChangedListener(Landroid/widget/TabHost$OnTabChangeListener;)V

    new-instance v0, Lcom/com2us/hub/activity/il;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/il;-><init>(Lcom/com2us/hub/activity/TabController;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/TabController;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :catch_0
    move-exception v0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/TabController;->finish()V

    goto/16 :goto_0

    :cond_1
    iget-object v0, p0, Lcom/com2us/hub/activity/TabController;->a:Ljava/util/ArrayList;

    const-class v2, Lcom/com2us/hub/activity/ActivityGroupHome;

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/com2us/hub/activity/TabController;->a:Ljava/util/ArrayList;

    const-class v2, Lcom/com2us/hub/activity/ActivityGroupFriends;

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/com2us/hub/activity/TabController;->b:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/com2us/hub/activity/TabController;->a:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/com2us/hub/activity/TabController;->b:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/com2us/hub/activity/TabController;->b:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/com2us/hub/activity/TabController;->c:Landroid/widget/ImageView;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto/16 :goto_1
.end method

.method protected onDestroy()V
    .locals 5

    const/4 v2, 0x0

    const/4 v4, 0x0

    const-string v0, "hub"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "onDestroy "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0}, Landroid/app/ActivityGroup;->onDestroy()V

    iget-object v0, p0, Lcom/com2us/hub/activity/TabController;->a:Landroid/widget/TabHost;

    invoke-virtual {v0, v4}, Landroid/widget/TabHost;->setOnTabChangedListener(Landroid/widget/TabHost$OnTabChangeListener;)V

    move v1, v2

    :goto_0
    iget-object v0, p0, Lcom/com2us/hub/activity/TabController;->a:Landroid/widget/TabHost;

    invoke-virtual {v0}, Landroid/widget/TabHost;->getTabWidget()Landroid/widget/TabWidget;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TabWidget;->getChildCount()I

    move-result v0

    if-lt v1, v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/TabController;->a:Landroid/widget/TabHost;

    invoke-virtual {v0}, Landroid/widget/TabHost;->clearAllTabs()V

    iput-object v4, p0, Lcom/com2us/hub/activity/TabController;->a:Landroid/widget/TabHost;

    iget-object v0, p0, Lcom/com2us/hub/activity/TabController;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iput-object v4, p0, Lcom/com2us/hub/activity/TabController;->a:Ljava/util/ArrayList;

    iput-object v4, p0, Lcom/com2us/hub/activity/TabController;->a:Landroid/widget/Button;

    :goto_1
    iget-object v0, p0, Lcom/com2us/hub/activity/TabController;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v2, v0, :cond_2

    iget-object v0, p0, Lcom/com2us/hub/activity/TabController;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iput-object v4, p0, Lcom/com2us/hub/activity/TabController;->b:Ljava/util/ArrayList;

    iput-object v4, p0, Lcom/com2us/hub/activity/TabController;->a:Landroid/widget/ImageView;

    iput-object v4, p0, Lcom/com2us/hub/activity/TabController;->b:Landroid/widget/ImageView;

    iput-object v4, p0, Lcom/com2us/hub/activity/TabController;->c:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/com2us/hub/activity/TabController;->a:Landroid/app/LocalActivityManager;

    invoke-virtual {v0}, Landroid/app/LocalActivityManager;->removeAllActivities()V

    iput-object v4, p0, Lcom/com2us/hub/activity/TabController;->a:Landroid/app/LocalActivityManager;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/TabController;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/util/Util;->recursiveRecycle(Landroid/view/View;)V

    invoke-static {}, Lcom/com2us/hub/api/ui/Dashboard;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/com2us/hub/api/ui/Dashboard;->close()Z

    :cond_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/com2us/hub/activity/TabController;->a:Landroid/widget/TabHost;

    invoke-virtual {v0}, Landroid/widget/TabHost;->getTabWidget()Landroid/widget/TabWidget;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/TabWidget;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/TabController$a;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/TabController$a;->a()V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/com2us/hub/activity/TabController;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    add-int/lit8 v2, v2, 0x1

    goto :goto_1
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 3

    const-string v0, "mj"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "TabController keyCode : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/TabController;->onBackPressed()V

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 3

    invoke-super {p0, p1}, Landroid/app/ActivityGroup;->onNewIntent(Landroid/content/Intent;)V

    const-string v0, "hub"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onNewIntent "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/TabController;->setIntent(Landroid/content/Intent;)V

    return-void
.end method

.method protected onPause()V
    .locals 3

    invoke-super {p0}, Landroid/app/ActivityGroup;->onPause()V

    const-string v0, "hub"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onPause "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onResume()V
    .locals 4

    invoke-super {p0}, Landroid/app/ActivityGroup;->onResume()V

    const-string v0, "hub"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onResume "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/com2us/hub/api/ui/Dashboard;->getTabIndex()I

    move-result v0

    iget-object v1, p0, Lcom/com2us/hub/activity/TabController;->a:Ljava/util/ArrayList;

    if-nez v1, :cond_0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/com2us/hub/activity/TabController;->a:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/com2us/hub/activity/TabController;->a:Ljava/util/ArrayList;

    const-class v2, Lcom/com2us/hub/activity/ActivityGroupHome;

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/com2us/hub/activity/TabController;->a:Ljava/util/ArrayList;

    const-class v2, Lcom/com2us/hub/activity/ActivityGroupFriends;

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/com2us/hub/activity/TabController;->a:Ljava/util/ArrayList;

    const-class v2, Lcom/com2us/hub/activity/ActivityGroupGames;

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/com2us/hub/activity/TabController;->b:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/com2us/hub/activity/TabController;->a:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/com2us/hub/activity/TabController;->b:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/com2us/hub/activity/TabController;->b:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/com2us/hub/activity/TabController;->b:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/com2us/hub/activity/TabController;->c:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    iget-object v1, p0, Lcom/com2us/hub/activity/TabController;->a:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/com2us/hub/activity/TabController;->a:Landroid/widget/TabHost;

    invoke-virtual {v1, v0}, Landroid/widget/TabHost;->setCurrentTabByTag(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/com2us/hub/activity/TabController;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/im;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/im;-><init>(Lcom/com2us/hub/activity/TabController;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected onStart()V
    .locals 3

    invoke-super {p0}, Landroid/app/ActivityGroup;->onStart()V

    const-string v0, "hub"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onStart "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/TabController;->finish()V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    invoke-super {p0, p1}, Landroid/app/ActivityGroup;->onWindowFocusChanged(Z)V

    return-void
.end method
