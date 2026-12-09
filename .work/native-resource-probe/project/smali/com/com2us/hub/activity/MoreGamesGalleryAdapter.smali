.class public Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;
.super Landroid/widget/BaseAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/hub/activity/MoreGamesGalleryAdapter$a;
    }
.end annotation


# static fields
.field static final a:I = 0xe2


# instance fields
.field private a:Landroid/app/Activity;

.field public imageLoader:Lcom/com2us/hub/httpclient/ImageLoader;

.field public listData:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/com2us/hub/activity/MoreGamesListViewItemData;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 5

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;->imageLoader:Lcom/com2us/hub/httpclient/ImageLoader;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;->listData:Ljava/util/ArrayList;

    iput-object p1, p0, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;->a:Landroid/app/Activity;

    sget-object v0, Lcom/com2us/hub/R$styleable;->GalleryTheme:[I

    invoke-virtual {p1, v0}, Landroid/app/Activity;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    new-instance v0, Lcom/com2us/hub/httpclient/ImageLoader;

    iget-object v1, p0, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;->a:Landroid/app/Activity;

    const-string v2, "R.drawable.state_games_smallbanner_onload"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    sget-object v3, Lcom/com2us/hub/api/resource/LocalStorage;->IMAGE_CACHE_DIR:Ljava/lang/String;

    new-instance v4, Lcom/com2us/hub/activity/if;

    invoke-direct {v4, p0}, Lcom/com2us/hub/activity/if;-><init>(Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;)V

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/com2us/hub/httpclient/ImageLoader;-><init>(Landroid/content/Context;ILjava/lang/String;Lcom/com2us/hub/httpclient/ImageLoaderDelegate;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;->imageLoader:Lcom/com2us/hub/httpclient/ImageLoader;

    return-void
.end method


# virtual methods
.method public destory()V
    .locals 7

    const/4 v1, 0x0

    const/4 v6, 0x0

    iget-object v0, p0, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    move v2, v1

    :goto_0
    if-lt v2, v3, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;->imageLoader:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-virtual {v0}, Lcom/com2us/hub/httpclient/ImageLoader;->destroy()V

    iput-object v6, p0, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;->imageLoader:Lcom/com2us/hub/httpclient/ImageLoader;

    :goto_1
    if-lt v1, v3, :cond_3

    iget-object v0, p0, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iput-object v6, p0, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;->listData:Ljava/util/ArrayList;

    iput-object v6, p0, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;->a:Landroid/app/Activity;

    return-void

    :cond_0
    invoke-virtual {p0, v2, v6, v6}, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_2

    :try_start_0
    invoke-virtual {v4}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter$a;

    if-eqz v0, :cond_1

    const/4 v5, 0x0

    iput-object v5, v0, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter$a;->a:Landroid/widget/ImageView;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    :goto_2
    invoke-virtual {v4, v6}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-static {v4}, Lcom/com2us/hub/util/Util;->recursiveRecycle(Landroid/view/View;)V

    :cond_2
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/MoreGamesListViewItemData;

    iput-object v6, v0, Lcom/com2us/hub/activity/MoreGamesListViewItemData;->b:Ljava/lang/String;

    iput-object v6, v0, Lcom/com2us/hub/activity/MoreGamesListViewItemData;->a:Landroid/graphics/drawable/Drawable;

    iput-object v6, v0, Lcom/com2us/hub/activity/MoreGamesListViewItemData;->a:Ljava/lang/String;

    iput-object v6, v0, Lcom/com2us/hub/activity/MoreGamesListViewItemData;->e:Ljava/lang/String;

    iput-object v6, v0, Lcom/com2us/hub/activity/MoreGamesListViewItemData;->c:Ljava/lang/String;

    iput-object v6, v0, Lcom/com2us/hub/activity/MoreGamesListViewItemData;->d:Ljava/lang/String;

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_2
.end method

.method public getCount()I
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x64

    return v0
.end method

.method public getItem(I)Lcom/com2us/hub/activity/MoreGamesListViewItemData;
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;->listData:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    rem-int v1, p1, v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/MoreGamesListViewItemData;

    return-object v0
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;->getItem(I)Lcom/com2us/hub/activity/MoreGamesListViewItemData;

    move-result-object v0

    return-object v0
.end method

.method public getItemId(I)J
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    rem-int v0, p1, v0

    int-to-long v0, v0

    :goto_0
    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    goto :goto_0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 6

    iget-object v0, p0, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    rem-int v3, p1, v0

    if-nez p2, :cond_0

    new-instance v1, Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;->a:Landroid/app/Activity;

    invoke-direct {v1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v2, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter$a;

    const/4 v0, 0x0

    invoke-direct {v2, p0, v0}, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter$a;-><init>(Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;Lcom/com2us/hub/activity/MoreGamesGalleryAdapter$a;)V

    new-instance v4, Landroid/widget/Gallery$LayoutParams;

    const/16 v0, 0xe2

    const/4 v5, -0x1

    invoke-direct {v4, v0, v5}, Landroid/widget/Gallery$LayoutParams;-><init>(II)V

    move-object v0, v1

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    move-object v0, v1

    check-cast v0, Landroid/widget/ImageView;

    sget-object v4, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    move-object v0, v1

    check-cast v0, Landroid/widget/ImageView;

    const-string v4, "R.color.HubClear"

    invoke-static {v4}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    move-object v0, v1

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, v2, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter$a;->a:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    move-object v0, v2

    :goto_0
    iget-object v2, v0, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter$a;->a:Landroid/widget/ImageView;

    invoke-virtual {p0, v3}, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;->getItem(I)Lcom/com2us/hub/activity/MoreGamesListViewItemData;

    move-result-object v4

    iget-object v4, v4, Lcom/com2us/hub/activity/MoreGamesListViewItemData;->a:Ljava/lang/String;

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    iget-object v2, p0, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;->imageLoader:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-virtual {p0, v3}, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;->getItem(I)Lcom/com2us/hub/activity/MoreGamesListViewItemData;

    move-result-object v3

    iget-object v3, v3, Lcom/com2us/hub/activity/MoreGamesListViewItemData;->a:Ljava/lang/String;

    iget-object v4, p0, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter;->a:Landroid/app/Activity;

    iget-object v0, v0, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter$a;->a:Landroid/widget/ImageView;

    invoke-virtual {v2, v3, v4, v0}, Lcom/com2us/hub/httpclient/ImageLoader;->bindImage(Ljava/lang/String;Landroid/app/Activity;Landroid/widget/ImageView;)V

    return-object v1

    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/MoreGamesGalleryAdapter$a;

    move-object v1, p2

    goto :goto_0
.end method
