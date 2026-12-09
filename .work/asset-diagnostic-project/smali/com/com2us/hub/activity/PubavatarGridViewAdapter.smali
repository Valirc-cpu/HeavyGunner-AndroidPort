.class public Lcom/com2us/hub/activity/PubavatarGridViewAdapter;
.super Landroid/widget/BaseAdapter;


# instance fields
.field private a:I

.field private a:Landroid/app/Activity;

.field private a:Lcom/com2us/hub/httpclient/ImageLoader;

.field private b:I

.field private c:I

.field public listData:Ljava/util/ArrayList;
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
.method public constructor <init>(Landroid/app/Activity;Lcom/com2us/hub/httpclient/ImageLoader;)V
    .locals 4

    const/high16 v3, 0x428c0000    # 70.0f

    const/4 v2, 0x1

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/com2us/hub/activity/PubavatarGridViewAdapter;->listData:Ljava/util/ArrayList;

    iput-object p1, p0, Lcom/com2us/hub/activity/PubavatarGridViewAdapter;->a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/com2us/hub/activity/PubavatarGridViewAdapter;->a:Lcom/com2us/hub/httpclient/ImageLoader;

    const/high16 v0, 0x41000000    # 8.0f

    iget-object v1, p0, Lcom/com2us/hub/activity/PubavatarGridViewAdapter;->a:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    invoke-static {v2, v0, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/com2us/hub/activity/PubavatarGridViewAdapter;->a:I

    iget-object v0, p0, Lcom/com2us/hub/activity/PubavatarGridViewAdapter;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    invoke-static {v2, v3, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/com2us/hub/activity/PubavatarGridViewAdapter;->b:I

    iget-object v0, p0, Lcom/com2us/hub/activity/PubavatarGridViewAdapter;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    invoke-static {v2, v3, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/com2us/hub/activity/PubavatarGridViewAdapter;->c:I

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/PubavatarGridViewAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/PubavatarGridViewAdapter;->getItem(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getItem(I)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/PubavatarGridViewAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getItemId(I)J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    if-nez p2, :cond_0

    new-instance p2, Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/com2us/hub/activity/PubavatarGridViewAdapter;->a:Landroid/app/Activity;

    invoke-direct {p2, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/widget/AbsListView$LayoutParams;

    iget v1, p0, Lcom/com2us/hub/activity/PubavatarGridViewAdapter;->b:I

    iget v2, p0, Lcom/com2us/hub/activity/PubavatarGridViewAdapter;->c:I

    invoke-direct {v0, v1, v2}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    iget v0, p0, Lcom/com2us/hub/activity/PubavatarGridViewAdapter;->a:I

    iget v1, p0, Lcom/com2us/hub/activity/PubavatarGridViewAdapter;->a:I

    iget v2, p0, Lcom/com2us/hub/activity/PubavatarGridViewAdapter;->a:I

    iget v3, p0, Lcom/com2us/hub/activity/PubavatarGridViewAdapter;->a:I

    invoke-virtual {p2, v0, v1, v2, v3}, Landroid/widget/ImageView;->setPadding(IIII)V

    :goto_0
    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/PubavatarGridViewAdapter;->getItem(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/PubavatarGridViewAdapter;->a:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/PubavatarGridViewAdapter;->getItem(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/hub/activity/PubavatarGridViewAdapter;->a:Landroid/app/Activity;

    invoke-virtual {v0, v1, v2, p2}, Lcom/com2us/hub/httpclient/ImageLoader;->bindImage(Ljava/lang/String;Landroid/app/Activity;Landroid/widget/ImageView;)V

    return-object p2

    :cond_0
    check-cast p2, Landroid/widget/ImageView;

    goto :goto_0
.end method
