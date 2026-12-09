.class public Lcom/com2us/hub/activity/ActivityGames;
.super Lcom/com2us/hub/activity/HubActivity;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;,
        Lcom/com2us/hub/activity/ActivityGames$AsyncDataOnline;
    }
.end annotation


# static fields
.field public static final rollingDuration:I = 0xbb8


# instance fields
.field private a:Landroid/widget/ListView;

.field private a:Landroid/widget/RadioGroup;

.field private a:Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;

.field private a:Lcom/com2us/hub/activity/ActivityGames$AsyncDataOnline;

.field private a:Lcom/com2us/hub/activity/MoreGamesGallery;

.field private a:Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;

.field private a:Lcom/com2us/hub/activity/MoreGamesListViewAdapter;

.field private a:Lcom/com2us/hub/activity/hc;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0}, Lcom/com2us/hub/activity/HubActivity;-><init>()V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesGallery;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Landroid/widget/ListView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesListViewAdapter;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/hc;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/ActivityGames$AsyncDataOnline;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Landroid/widget/RadioGroup;

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityGames;)Landroid/widget/ListView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Landroid/widget/ListView;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityGames;)Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityGames;)Lcom/com2us/hub/activity/MoreGamesGallery;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesGallery;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityGames;)Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityGames;)Lcom/com2us/hub/activity/MoreGamesListViewAdapter;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesListViewAdapter;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityGames;)Lcom/com2us/hub/activity/hc;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/hc;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityGames;Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityGames;Lcom/com2us/hub/activity/hc;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/hc;

    return-void
.end method


# virtual methods
.method a(IILandroid/content/Intent;)V
    .locals 0

    return-void
.end method

.method public changeAnimation()V
    .locals 11

    const/4 v10, 0x0

    const/4 v2, 0x0

    const/4 v1, 0x1

    new-instance v9, Landroid/view/animation/AnimationSet;

    invoke-direct {v9, v1}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {v9, v0}, Landroid/view/animation/AnimationSet;->setInterpolator(Landroid/view/animation/Interpolator;)V

    invoke-virtual {v9, v1}, Landroid/view/animation/AnimationSet;->setFillEnabled(Z)V

    invoke-virtual {v9, v1}, Landroid/view/animation/AnimationSet;->setFillBefore(Z)V

    invoke-virtual {v9, v10}, Landroid/view/animation/AnimationSet;->setFillAfter(Z)V

    new-instance v0, Lcom/com2us/hub/activity/cX;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/cX;-><init>(Lcom/com2us/hub/activity/ActivityGames;)V

    invoke-virtual {v9, v0}, Landroid/view/animation/AnimationSet;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    new-instance v0, Landroid/view/animation/AlphaAnimation;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v2, v3}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    const-wide/16 v3, 0x12c

    invoke-virtual {v0, v3, v4}, Landroid/view/animation/Animation;->setDuration(J)V

    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setFillEnabled(Z)V

    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setFillBefore(Z)V

    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    new-instance v3, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v3}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {v0, v3}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    invoke-virtual {v9, v0}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    new-instance v0, Landroid/view/animation/TranslateAnimation;

    const/high16 v6, -0x40800000    # -1.0f

    move v3, v1

    move v4, v2

    move v5, v1

    move v7, v1

    move v8, v2

    invoke-direct/range {v0 .. v8}, Landroid/view/animation/TranslateAnimation;-><init>(IFIFIFIF)V

    const-wide/16 v2, 0x96

    invoke-virtual {v0, v2, v3}, Landroid/view/animation/Animation;->setDuration(J)V

    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setFillEnabled(Z)V

    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setFillBefore(Z)V

    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    new-instance v1, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    invoke-virtual {v9, v0}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    new-instance v0, Landroid/view/animation/LayoutAnimationController;

    const v1, 0x3e4ccccd    # 0.2f

    invoke-direct {v0, v9, v1}, Landroid/view/animation/LayoutAnimationController;-><init>(Landroid/view/animation/Animation;F)V

    invoke-virtual {v0, v10}, Landroid/view/animation/LayoutAnimationController;->setOrder(I)V

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Landroid/widget/ListView;

    new-instance v2, Lcom/com2us/hub/activity/cY;

    invoke-direct {v2, p0}, Lcom/com2us/hub/activity/cY;-><init>(Lcom/com2us/hub/activity/ActivityGames;)V

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setLayoutAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Landroid/widget/ListView;

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->setLayoutAnimation(Landroid/view/animation/LayoutAnimationController;)V

    return-void
.end method

.method public clearGamesListData()Z
    .locals 3

    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityGames;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "/moreGames"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/com2us/hub/util/Util;->deleteFolder(Ljava/io/File;)Z

    const/4 v0, 0x1

    return v0
.end method

.method public clickArrowLeft(Landroid/view/View;)V
    .locals 3

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesGallery;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/MoreGamesGallery;->slideLeft()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesGallery;

    iget-object v0, v0, Lcom/com2us/hub/activity/MoreGamesGallery;->rollingHandler:Lcom/com2us/hub/activity/MoreGamesGallery$a;

    const-wide/16 v1, 0x2710

    invoke-virtual {v0, v1, v2}, Lcom/com2us/hub/activity/MoreGamesGallery$a;->a(J)V

    return-void
.end method

.method public clickArrowRight(Landroid/view/View;)V
    .locals 3

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesGallery;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/MoreGamesGallery;->slideRight()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesGallery;

    iget-object v0, v0, Lcom/com2us/hub/activity/MoreGamesGallery;->rollingHandler:Lcom/com2us/hub/activity/MoreGamesGallery$a;

    const-wide/16 v1, 0x2710

    invoke-virtual {v0, v1, v2}, Lcom/com2us/hub/activity/MoreGamesGallery$a;->a(J)V

    return-void
.end method

.method public clickClearData(Landroid/view/View;)V
    .locals 0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityGames;->clearGamesListData()Z

    return-void
.end method

.method public clickReloadData(Landroid/view/View;)V
    .locals 0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityGames;->reloadGamesListData()Z

    return-void
.end method

.method public onBackPressed()V
    .locals 1

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityGames;->getParent()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getParent()Landroid/app/Activity;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/TabController;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/TabController;->closeHub()V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    invoke-super {p0, p1}, Lcom/com2us/hub/activity/HubActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    new-instance v0, Lcom/com2us/hub/activity/cW;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/cW;-><init>(Lcom/com2us/hub/activity/ActivityGames;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityGames;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 5

    const/4 v4, 0x1

    const/4 v3, 0x0

    const-string v0, "R.style.HubTheme"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityGames;->setTheme(I)V

    invoke-super {p0, p1}, Lcom/com2us/hub/activity/HubActivity;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "R.layout.hub_activity_games"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityGames;->setContentView(I)V

    const-string v0, "R.id.segment_costType"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityGames;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioGroup;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Landroid/widget/RadioGroup;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Landroid/widget/RadioGroup;

    new-instance v1, Lcom/com2us/hub/activity/cT;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/cT;-><init>(Lcom/com2us/hub/activity/ActivityGames;)V

    invoke-virtual {v0, v1}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    const-string v0, "R.id.game_list_view"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityGames;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Landroid/widget/ListView;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityGames;->changeAnimation()V

    const-string v0, "layout_inflater"

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityGames;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    const-string v1, "R.layout.hub_header_games"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Landroid/widget/ListView;

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->addHeaderView(Landroid/view/View;)V

    const-string v0, "R.id.gallery"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityGames;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/MoreGamesGallery;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesGallery;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesGallery;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/MoreGamesGallery;->alignGallery()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesGallery;

    const/16 v1, 0x3e8

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/MoreGamesGallery;->setAnimationDuration(I)V

    new-instance v0, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesGallery;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/MoreGamesGallery;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesGallery;

    invoke-virtual {v0, v3}, Lcom/com2us/hub/activity/MoreGamesGallery;->setCallbackDuringFling(Z)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesGallery;

    new-instance v1, Lcom/com2us/hub/activity/cU;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/cU;-><init>(Lcom/com2us/hub/activity/ActivityGames;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/MoreGamesGallery;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    new-instance v0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesListViewAdapter;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Landroid/widget/ListView;

    invoke-virtual {v0, v3}, Landroid/widget/ListView;->setFocusable(Z)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesListViewAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Landroid/widget/ListView;

    invoke-virtual {v0, v4}, Landroid/widget/ListView;->setChoiceMode(I)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Landroid/widget/ListView;

    invoke-virtual {v0, v4}, Landroid/widget/ListView;->setSelected(Z)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Landroid/widget/ListView;

    new-instance v1, Lcom/com2us/hub/activity/cV;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/cV;-><init>(Lcom/com2us/hub/activity/ActivityGames;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    new-instance v0, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOnline;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOnline;-><init>(Lcom/com2us/hub/activity/ActivityGames;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/ActivityGames$AsyncDataOnline;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/ActivityGames$AsyncDataOnline;

    new-array v1, v3, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOnline;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method protected onDestroy()V
    .locals 5

    const/4 v4, 0x1

    const/4 v3, 0x0

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onDestroy()V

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

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/hc;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/hc;

    iget-object v0, v0, Lcom/com2us/hub/activity/hc;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/hc;

    iget-object v0, v0, Lcom/com2us/hub/activity/hc;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/hc;

    iget-object v0, v0, Lcom/com2us/hub/activity/hc;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/hc;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/com2us/hub/activity/hc;->a:Ljava/lang/String;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/hc;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/com2us/hub/activity/hc;->b:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/hc;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/com2us/hub/activity/hc;->a:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/hc;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/com2us/hub/activity/hc;->c:Ljava/util/ArrayList;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/hc;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesGallery;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesGallery;

    invoke-virtual {v0, v3}, Lcom/com2us/hub/activity/MoreGamesGallery;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesGallery;

    invoke-virtual {v0, v3}, Lcom/com2us/hub/activity/MoreGamesGallery;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesGallery;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/MoreGamesGallery;->destroy()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesGallery;

    invoke-virtual {v0, v3}, Lcom/com2us/hub/activity/MoreGamesGallery;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    :cond_1
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Landroid/widget/ListView;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Landroid/widget/ListView;

    invoke-virtual {v0, v3}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Landroid/widget/ListView;

    invoke-virtual {v0, v3}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Landroid/widget/ListView;

    invoke-virtual {v0, v3}, Landroid/widget/ListView;->setLayoutAnimation(Landroid/view/animation/LayoutAnimationController;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Landroid/widget/ListView;

    invoke-virtual {v0, v3}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    :cond_2
    iput-object v3, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesGallery;

    iput-object v3, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;->destory()V

    :cond_3
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesListViewAdapter;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->destory()V

    :cond_4
    iput-object v3, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;

    iput-object v3, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesListViewAdapter;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/ActivityGames$AsyncDataOnline;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/ActivityGames$AsyncDataOnline;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOnline;->getStatus()Landroid/os/AsyncTask$Status;

    move-result-object v0

    sget-object v1, Landroid/os/AsyncTask$Status;->FINISHED:Landroid/os/AsyncTask$Status;

    if-eq v0, v1, :cond_5

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/ActivityGames$AsyncDataOnline;

    invoke-virtual {v0, v4}, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOnline;->cancel(Z)Z

    :cond_5
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;->getStatus()Landroid/os/AsyncTask$Status;

    move-result-object v0

    sget-object v1, Landroid/os/AsyncTask$Status;->FINISHED:Landroid/os/AsyncTask$Status;

    if-eq v0, v1, :cond_6

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;

    invoke-virtual {v0, v4}, Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;->cancel(Z)Z

    :cond_6
    iput-object v3, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/ActivityGames$AsyncDataOnline;

    iput-object v3, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/ActivityGames$AsyncDataOffline;

    iput-object v3, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Landroid/widget/RadioGroup;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityGames;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/util/Util;->recursiveRecycle(Landroid/view/View;)V

    return-void

    :catch_0
    move-exception v0

    goto/16 :goto_0
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityGames;->onBackPressed()V

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method protected onPause()V
    .locals 2

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onPause()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesGallery;

    iget-object v0, v0, Lcom/com2us/hub/activity/MoreGamesGallery;->rollingHandler:Lcom/com2us/hub/activity/MoreGamesGallery$a;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/MoreGamesGallery$a;->removeMessages(I)V

    return-void
.end method

.method protected onRestart()V
    .locals 0

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onRestart()V

    return-void
.end method

.method protected onResume()V
    .locals 3

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onResume()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesGallery;

    iget-object v0, v0, Lcom/com2us/hub/activity/MoreGamesGallery;->rollingHandler:Lcom/com2us/hub/activity/MoreGamesGallery$a;

    const-wide/16 v1, 0xbb8

    invoke-virtual {v0, v1, v2}, Lcom/com2us/hub/activity/MoreGamesGallery$a;->a(J)V

    return-void
.end method

.method protected onStart()V
    .locals 0

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onStart()V

    return-void
.end method

.method protected onStop()V
    .locals 0

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onStop()V

    return-void
.end method

.method public reloadGamesListData()Z
    .locals 1

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityGames;->clearGamesListData()Z

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;

    iget-object v0, v0, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesListViewAdapter;

    iget-object v0, v0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listTypeAll:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesListViewAdapter;

    iget-object v0, v0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listTypePaid:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesListViewAdapter;

    iget-object v0, v0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listTypeFree:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesListViewAdapter;

    iget-object v0, v0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;->notifyDataSetChanged()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->notifyDataSetChanged()V

    const/4 v0, 0x1

    return v0
.end method

.method public startWebViewWithGameIndex(Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/hc;

    invoke-virtual {v0, p1}, Lcom/com2us/hub/activity/hc;->a(Ljava/lang/String;)Lcom/com2us/hub/api/resource/GameItem;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lcom/com2us/hub/api/resource/GameItem;->linkmobile:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityGames;->getParent()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public updateMoreGamesView()V
    .locals 7

    const/4 v6, 0x0

    const/4 v2, 0x0

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move v1, v2

    :goto_0
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/hc;

    iget-object v0, v0, Lcom/com2us/hub/activity/hc;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/hc;

    iget-object v0, v0, Lcom/com2us/hub/activity/hc;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v1, v0, :cond_2

    :cond_0
    new-instance v0, Lcom/com2us/hub/activity/cZ;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/cZ;-><init>(Lcom/com2us/hub/activity/ActivityGames;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityGames;->runOnUiThread(Ljava/lang/Runnable;)V

    move v1, v2

    :goto_1
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/hc;

    iget-object v0, v0, Lcom/com2us/hub/activity/hc;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/hc;

    iget-object v0, v0, Lcom/com2us/hub/activity/hc;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v2, v0, :cond_4

    :cond_1
    new-instance v0, Lcom/com2us/hub/activity/da;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/da;-><init>(Lcom/com2us/hub/activity/ActivityGames;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityGames;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :cond_2
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/hc;

    iget-object v0, v0, Lcom/com2us/hub/activity/hc;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v4, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/hc;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/activity/hc;->a(Ljava/lang/String;)Lcom/com2us/hub/api/resource/GameItem;

    move-result-object v4

    if-nez v4, :cond_3

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/hc;

    iget-object v0, v0, Lcom/com2us/hub/activity/hc;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :goto_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_3
    new-instance v5, Lcom/com2us/hub/activity/MoreGamesListViewItemData;

    invoke-direct {v5}, Lcom/com2us/hub/activity/MoreGamesListViewItemData;-><init>()V

    iput-object v0, v5, Lcom/com2us/hub/activity/MoreGamesListViewItemData;->b:Ljava/lang/String;

    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v0, v6}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v0, v5, Lcom/com2us/hub/activity/MoreGamesListViewItemData;->a:Landroid/graphics/drawable/Drawable;

    iget-object v0, v4, Lcom/com2us/hub/api/resource/GameItem;->smallimageurl:Ljava/lang/String;

    iput-object v0, v5, Lcom/com2us/hub/activity/MoreGamesListViewItemData;->a:Ljava/lang/String;

    iget-object v0, v4, Lcom/com2us/hub/api/resource/GameItem;->linkmobile:Ljava/lang/String;

    iput-object v0, v5, Lcom/com2us/hub/activity/MoreGamesListViewItemData;->e:Ljava/lang/String;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;

    iget-object v0, v0, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;

    iget-object v0, v0, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/MoreGamesListViewItemData;

    iget-object v0, v0, Lcom/com2us/hub/activity/MoreGamesListViewItemData;->a:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_4
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/hc;

    iget-object v0, v0, Lcom/com2us/hub/activity/hc;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v4, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/hc;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/activity/hc;->a(Ljava/lang/String;)Lcom/com2us/hub/api/resource/GameItem;

    move-result-object v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/hc;

    iget-object v0, v0, Lcom/com2us/hub/activity/hc;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    add-int/lit8 v0, v1, 0x1

    :goto_3
    add-int/lit8 v2, v2, 0x1

    move v1, v0

    goto/16 :goto_1

    :cond_5
    new-instance v4, Lcom/com2us/hub/activity/MoreGamesListViewItemData;

    invoke-direct {v4}, Lcom/com2us/hub/activity/MoreGamesListViewItemData;-><init>()V

    iget-object v5, v0, Lcom/com2us/hub/api/resource/GameItem;->iconimageurl:Ljava/lang/String;

    iput-object v5, v4, Lcom/com2us/hub/activity/MoreGamesListViewItemData;->a:Ljava/lang/String;

    new-instance v5, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v5, v6}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v5, v4, Lcom/com2us/hub/activity/MoreGamesListViewItemData;->a:Landroid/graphics/drawable/Drawable;

    iget-object v5, v0, Lcom/com2us/hub/api/resource/GameItem;->gameindex:Ljava/lang/String;

    iput-object v5, v4, Lcom/com2us/hub/activity/MoreGamesListViewItemData;->b:Ljava/lang/String;

    iget-object v5, v0, Lcom/com2us/hub/api/resource/GameItem;->gamename:Ljava/lang/String;

    iput-object v5, v4, Lcom/com2us/hub/activity/MoreGamesListViewItemData;->c:Ljava/lang/String;

    iget-object v5, v0, Lcom/com2us/hub/api/resource/GameItem;->publisher:Ljava/lang/String;

    iput-object v5, v4, Lcom/com2us/hub/activity/MoreGamesListViewItemData;->d:Ljava/lang/String;

    iget-object v5, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesListViewAdapter;

    iget-object v5, v5, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v4, v0, Lcom/com2us/hub/api/resource/GameItem;->allgame:Ljava/lang/String;

    if-eqz v4, :cond_6

    iget-object v4, v0, Lcom/com2us/hub/api/resource/GameItem;->allgame:Ljava/lang/String;

    const-string v5, "1"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    iget-object v4, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesListViewAdapter;

    iget-object v4, v4, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listTypeAll:Ljava/util/ArrayList;

    sub-int v5, v2, v1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_6
    iget-object v4, v0, Lcom/com2us/hub/api/resource/GameItem;->paid:Ljava/lang/String;

    if-eqz v4, :cond_7

    iget-object v0, v0, Lcom/com2us/hub/api/resource/GameItem;->paid:Ljava/lang/String;

    const-string v4, "1"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesListViewAdapter;

    iget-object v0, v0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listTypePaid:Ljava/util/ArrayList;

    sub-int v4, v2, v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_4
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesListViewAdapter;

    iget-object v0, v0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/MoreGamesListViewItemData;

    iget-object v0, v0, Lcom/com2us/hub/activity/MoreGamesListViewItemData;->a:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v0, v1

    goto :goto_3

    :cond_7
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityGames;->a:Lcom/com2us/hub/activity/MoreGamesListViewAdapter;

    iget-object v0, v0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listTypeFree:Ljava/util/ArrayList;

    sub-int v4, v2, v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4
.end method
