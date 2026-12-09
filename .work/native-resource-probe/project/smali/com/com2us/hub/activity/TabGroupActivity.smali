.class public Lcom/com2us/hub/activity/TabGroupActivity;
.super Landroid/app/ActivityGroup;


# instance fields
.field private a:Landroid/app/LocalActivityManager;

.field private a:Lcom/com2us/hub/activity/NavigationAnimation;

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


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/ActivityGroup;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/TabGroupActivity;)Landroid/app/LocalActivityManager;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/TabGroupActivity;->a:Landroid/app/LocalActivityManager;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/TabGroupActivity;)Ljava/util/ArrayList;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/TabGroupActivity;->a:Ljava/util/ArrayList;

    return-object v0
.end method

.method private a(I)V
    .locals 5

    const/4 v4, 0x1

    const/4 v3, 0x0

    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {p0}, Lcom/com2us/hub/activity/TabGroupActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v2, 0x10100ae

    invoke-virtual {v1, v2, v0, v4}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    new-array v1, v4, [I

    aput p1, v1, v3

    invoke-virtual {p0, v0, v1}, Lcom/com2us/hub/activity/TabGroupActivity;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object v0

    invoke-virtual {v0, v3, v3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v1

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    if-eqz v1, :cond_0

    :try_start_0
    invoke-static {p0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/TabGroupActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method


# virtual methods
.method a()V
    .locals 1

    const v0, 0x10100b8

    invoke-direct {p0, v0}, Lcom/com2us/hub/activity/TabGroupActivity;->a(I)V

    return-void
.end method

.method b()V
    .locals 1

    const v0, 0x10100ba

    invoke-direct {p0, v0}, Lcom/com2us/hub/activity/TabGroupActivity;->a(I)V

    return-void
.end method

.method c()V
    .locals 1

    const v0, 0x10100b9

    invoke-direct {p0, v0}, Lcom/com2us/hub/activity/TabGroupActivity;->a(I)V

    return-void
.end method

.method public clickNavigationBack(Landroid/view/View;)V
    .locals 0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/TabGroupActivity;->onBackPressed()V

    return-void
.end method

.method d()V
    .locals 1

    const v0, 0x10100bb

    invoke-direct {p0, v0}, Lcom/com2us/hub/activity/TabGroupActivity;->a(I)V

    return-void
.end method

.method public finishFromChild(Landroid/app/Activity;)V
    .locals 5

    const/4 v4, 0x1

    iget-object v0, p0, Lcom/com2us/hub/activity/TabGroupActivity;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v1, v0, -0x1

    if-ge v1, v4, :cond_0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/TabGroupActivity;->finish()V

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/TabGroupActivity;->a:Landroid/app/LocalActivityManager;

    invoke-virtual {v0}, Landroid/app/LocalActivityManager;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    iget-object v0, p0, Lcom/com2us/hub/activity/TabGroupActivity;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v3, "fromTopToOut"

    invoke-virtual {p0, v0, v3}, Lcom/com2us/hub/activity/TabGroupActivity;->getNavigationAnimation(Ljava/lang/String;Ljava/lang/String;)Landroid/view/animation/Animation;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    iget-object v2, p0, Lcom/com2us/hub/activity/TabGroupActivity;->a:Landroid/app/LocalActivityManager;

    iget-object v0, p0, Lcom/com2us/hub/activity/TabGroupActivity;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v2, v0, v4}, Landroid/app/LocalActivityManager;->destroyActivity(Ljava/lang/String;Z)Landroid/view/Window;

    iget-object v0, p0, Lcom/com2us/hub/activity/TabGroupActivity;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    add-int/lit8 v1, v1, -0x1

    iget-object v0, p0, Lcom/com2us/hub/activity/TabGroupActivity;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v2, p0, Lcom/com2us/hub/activity/TabGroupActivity;->a:Landroid/app/LocalActivityManager;

    invoke-virtual {v2, v0}, Landroid/app/LocalActivityManager;->getActivity(Ljava/lang/String;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const/high16 v3, 0x4000000

    invoke-virtual {v2, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    iget-object v3, p0, Lcom/com2us/hub/activity/TabGroupActivity;->a:Landroid/app/LocalActivityManager;

    invoke-virtual {v3, v0, v2}, Landroid/app/LocalActivityManager;->startActivity(Ljava/lang/String;Landroid/content/Intent;)Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v2, Lcom/com2us/hub/activity/io;

    invoke-direct {v2, p0, v0, v1}, Lcom/com2us/hub/activity/io;-><init>(Lcom/com2us/hub/activity/TabGroupActivity;Landroid/view/View;I)V

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/TabGroupActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method protected getNavigationAnimation(Ljava/lang/String;Ljava/lang/String;)Landroid/view/animation/Animation;
    .locals 2

    const/4 v0, 0x0

    const-string v1, "fromTopToOut"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/com2us/hub/activity/TabGroupActivity;->a:Lcom/com2us/hub/activity/NavigationAnimation;

    invoke-virtual {v1, v0}, Lcom/com2us/hub/activity/NavigationAnimation;->outToRightAnimation(Landroid/view/animation/Animation$AnimationListener;)Landroid/view/animation/Animation;

    move-result-object v0

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    const-string v1, "fromOutToTop"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/com2us/hub/activity/TabGroupActivity;->a:Lcom/com2us/hub/activity/NavigationAnimation;

    invoke-virtual {v1, v0}, Lcom/com2us/hub/activity/NavigationAnimation;->inFromRightAnimation(Landroid/view/animation/Animation$AnimationListener;)Landroid/view/animation/Animation;

    move-result-object v0

    goto :goto_0

    :cond_2
    const-string v1, "fromTopToIn"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/com2us/hub/activity/TabGroupActivity;->a:Lcom/com2us/hub/activity/NavigationAnimation;

    invoke-virtual {v1, v0}, Lcom/com2us/hub/activity/NavigationAnimation;->outToLeftAnimation(Landroid/view/animation/Animation$AnimationListener;)Landroid/view/animation/Animation;

    move-result-object v0

    goto :goto_0

    :cond_3
    const-string v1, "fromInToTop"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/com2us/hub/activity/TabGroupActivity;->a:Lcom/com2us/hub/activity/NavigationAnimation;

    invoke-virtual {v1, v0}, Lcom/com2us/hub/activity/NavigationAnimation;->inFromLeftAnimation(Landroid/view/animation/Animation$AnimationListener;)Landroid/view/animation/Animation;

    move-result-object v0

    goto :goto_0
.end method

.method public isActivityAnimation(Landroid/app/Activity;)Z
    .locals 1

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getAnimation()Landroid/view/animation/Animation;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getAnimation()Landroid/view/animation/Animation;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/animation/Animation;->hasEnded()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 4

    invoke-super {p0, p1, p2, p3}, Landroid/app/ActivityGroup;->onActivityResult(IILandroid/content/Intent;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/TabGroupActivity;->a:Landroid/app/LocalActivityManager;

    invoke-virtual {v0}, Landroid/app/LocalActivityManager;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/HubActivity;

    const-string v1, "hub"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "TabGroupActivity onActivityResult"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2, p3}, Lcom/com2us/hub/activity/HubActivity;->a(IILandroid/content/Intent;)V

    return-void
.end method

.method public onBackPressed()V
    .locals 4

    const/4 v3, 0x4

    iget-object v0, p0, Lcom/com2us/hub/activity/TabGroupActivity;->a:Landroid/app/LocalActivityManager;

    invoke-virtual {v0}, Landroid/app/LocalActivityManager;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/TabGroupActivity;->a:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_0

    const-string v1, "mj"

    const-string v2, "close hub > 0"

    invoke-static {v1, v2}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Landroid/view/KeyEvent;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v3}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-virtual {v0, v3, v1}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    :goto_0
    return-void

    :cond_0
    const-string v0, "mj"

    const-string v1, "close hub <= 0"

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/com2us/hub/activity/TabGroupActivity;->getParent()Landroid/app/Activity;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/TabController;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/TabController;->closeHub()V

    goto :goto_0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "R.style.HubTheme"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/TabGroupActivity;->setTheme(I)V

    invoke-super {p0, p1}, Landroid/app/ActivityGroup;->onCreate(Landroid/os/Bundle;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/com2us/hub/activity/TabGroupActivity;->a:Ljava/util/ArrayList;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/TabGroupActivity;->getLocalActivityManager()Landroid/app/LocalActivityManager;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/activity/TabGroupActivity;->a:Landroid/app/LocalActivityManager;

    new-instance v0, Lcom/com2us/hub/activity/NavigationAnimation;

    invoke-direct {v0}, Lcom/com2us/hub/activity/NavigationAnimation;-><init>()V

    iput-object v0, p0, Lcom/com2us/hub/activity/TabGroupActivity;->a:Lcom/com2us/hub/activity/NavigationAnimation;

    return-void
.end method

.method protected onDestroy()V
    .locals 4

    const/4 v3, 0x0

    const-string v0, "mj"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, " / "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "destory"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/TabGroupActivity;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/com2us/hub/activity/TabGroupActivity;->a:Landroid/app/LocalActivityManager;

    invoke-virtual {v0}, Landroid/app/LocalActivityManager;->removeAllActivities()V

    iput-object v3, p0, Lcom/com2us/hub/activity/TabGroupActivity;->a:Ljava/util/ArrayList;

    iput-object v3, p0, Lcom/com2us/hub/activity/TabGroupActivity;->a:Landroid/app/LocalActivityManager;

    iput-object v3, p0, Lcom/com2us/hub/activity/TabGroupActivity;->a:Lcom/com2us/hub/activity/NavigationAnimation;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/TabGroupActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/util/Util;->recursiveRecycle(Landroid/view/View;)V

    invoke-super {p0}, Landroid/app/ActivityGroup;->onDestroy()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/TabGroupActivity;->onBackPressed()V

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method protected startChildActivity(Ljava/lang/String;Landroid/content/Intent;)V
    .locals 3

    const-string v0, "hub"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "startChildActivity /"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/ in "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/TabGroupActivity;->a:Landroid/app/LocalActivityManager;

    invoke-virtual {v0}, Landroid/app/LocalActivityManager;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/ip;

    invoke-direct {v1, p0, v0, p1, p2}, Lcom/com2us/hub/activity/ip;-><init>(Lcom/com2us/hub/activity/TabGroupActivity;Landroid/app/Activity;Ljava/lang/String;Landroid/content/Intent;)V

    invoke-virtual {p0, v1}, Lcom/com2us/hub/activity/TabGroupActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    const/high16 v0, 0x4000000

    invoke-virtual {p2, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    iget-object v0, p0, Lcom/com2us/hub/activity/TabGroupActivity;->a:Landroid/app/LocalActivityManager;

    invoke-virtual {v0}, Landroid/app/LocalActivityManager;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/TabGroupActivity;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/com2us/hub/activity/TabGroupActivity;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_1
    if-ltz v0, :cond_0

    iget-object v1, p0, Lcom/com2us/hub/activity/TabGroupActivity;->a:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v1, Lcom/com2us/hub/activity/iq;

    invoke-direct {v1, p0, p1, p2, v0}, Lcom/com2us/hub/activity/iq;-><init>(Lcom/com2us/hub/activity/TabGroupActivity;Ljava/lang/String;Landroid/content/Intent;I)V

    invoke-virtual {p0, v1}, Lcom/com2us/hub/activity/TabGroupActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lcom/com2us/hub/activity/TabGroupActivity;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getAnimation()Landroid/view/animation/Animation;

    move-result-object v1

    if-eqz v1, :cond_3

    new-instance v2, Lcom/com2us/hub/activity/ir;

    invoke-direct {v2, p0, v0}, Lcom/com2us/hub/activity/ir;-><init>(Lcom/com2us/hub/activity/TabGroupActivity;I)V

    invoke-virtual {v1, v2}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    :cond_3
    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    :cond_4
    new-instance v0, Lcom/com2us/hub/activity/is;

    invoke-direct {v0, p0, p1, p2}, Lcom/com2us/hub/activity/is;-><init>(Lcom/com2us/hub/activity/TabGroupActivity;Ljava/lang/String;Landroid/content/Intent;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/TabGroupActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0
.end method
