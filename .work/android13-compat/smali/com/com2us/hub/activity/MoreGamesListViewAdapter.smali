.class public Lcom/com2us/hub/activity/MoreGamesListViewAdapter;
.super Landroid/widget/BaseAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/hub/activity/MoreGamesListViewAdapter$a;
    }
.end annotation


# instance fields
.field public final TYPEALL:I

.field public final TYPEFREE:I

.field public final TYPEPAID:I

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

.field public listTypeAll:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public listTypeFree:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public listTypePaid:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public mInflater:Landroid/view/LayoutInflater;

.field public typeFilter:I


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 5

    const/4 v1, 0x0

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listData:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listTypeAll:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listTypePaid:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listTypeFree:Ljava/util/ArrayList;

    iput v1, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->TYPEALL:I

    const/4 v0, 0x1

    iput v0, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->TYPEPAID:I

    const/4 v0, 0x2

    iput v0, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->TYPEFREE:I

    iput v1, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->typeFilter:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->imageLoader:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->mInflater:Landroid/view/LayoutInflater;

    iput-object p1, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->a:Landroid/app/Activity;

    new-instance v0, Lcom/com2us/hub/httpclient/ImageLoader;

    iget-object v1, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->a:Landroid/app/Activity;

    const-string v2, "R.drawable.state_games_gameicon_onload"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    sget-object v3, Lcom/com2us/hub/api/resource/LocalStorage;->IMAGE_CACHE_DIR:Ljava/lang/String;

    new-instance v4, Lcom/com2us/hub/activity/ig;

    invoke-direct {v4, p0}, Lcom/com2us/hub/activity/ig;-><init>(Lcom/com2us/hub/activity/MoreGamesListViewAdapter;)V

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/com2us/hub/httpclient/ImageLoader;-><init>(Landroid/content/Context;ILjava/lang/String;Lcom/com2us/hub/httpclient/ImageLoaderDelegate;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->imageLoader:Lcom/com2us/hub/httpclient/ImageLoader;

    return-void
.end method


# virtual methods
.method public destory()V
    .locals 6

    const/4 v1, 0x0

    const/4 v5, 0x0

    iget-object v0, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    move v2, v1

    :goto_0
    if-lt v2, v3, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->imageLoader:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-virtual {v0}, Lcom/com2us/hub/httpclient/ImageLoader;->destroy()V

    iput-object v5, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->imageLoader:Lcom/com2us/hub/httpclient/ImageLoader;

    :goto_1
    if-lt v1, v3, :cond_3

    iget-object v0, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iput-object v5, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listData:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listTypeAll:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iput-object v5, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listTypeAll:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listTypePaid:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iput-object v5, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listTypePaid:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listTypeFree:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iput-object v5, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listTypeFree:Ljava/util/ArrayList;

    iput-object v5, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->mInflater:Landroid/view/LayoutInflater;

    iput-object v5, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->a:Landroid/app/Activity;

    return-void

    :cond_0
    const/4 v0, 0x0

    const/4 v4, 0x0

    :try_start_0
    invoke-virtual {p0, v2, v0, v4}, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v4

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter$a;

    if-eqz v0, :cond_1

    iput-object v5, v0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter$a;->a:Landroid/widget/RelativeLayout;

    iput-object v5, v0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter$a;->a:Landroid/widget/ImageView;

    iput-object v5, v0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter$a;->a:Landroid/widget/TextView;

    iput-object v5, v0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter$a;->b:Landroid/widget/TextView;

    :cond_1
    invoke-virtual {v4, v5}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-static {v4}, Lcom/com2us/hub/util/Util;->recursiveRecycle(Landroid/view/View;)V

    :cond_2
    :goto_2
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/MoreGamesListViewItemData;

    iput-object v5, v0, Lcom/com2us/hub/activity/MoreGamesListViewItemData;->b:Ljava/lang/String;

    iput-object v5, v0, Lcom/com2us/hub/activity/MoreGamesListViewItemData;->a:Landroid/graphics/drawable/Drawable;

    iput-object v5, v0, Lcom/com2us/hub/activity/MoreGamesListViewItemData;->a:Ljava/lang/String;

    iput-object v5, v0, Lcom/com2us/hub/activity/MoreGamesListViewItemData;->e:Ljava/lang/String;

    iput-object v5, v0, Lcom/com2us/hub/activity/MoreGamesListViewItemData;->c:Ljava/lang/String;

    iput-object v5, v0, Lcom/com2us/hub/activity/MoreGamesListViewItemData;->d:Ljava/lang/String;

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_2
.end method

.method public getCount()I
    .locals 2

    iget v0, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->typeFilter:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listTypeAll:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_0
    return v0

    :cond_0
    iget v0, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->typeFilter:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listTypePaid:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->typeFilter:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listTypeFree:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getItem(I)Lcom/com2us/hub/activity/MoreGamesListViewItemData;
    .locals 2

    iget v0, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->typeFilter:I

    if-nez v0, :cond_0

    iget-object v1, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listData:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listTypeAll:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/MoreGamesListViewItemData;

    :goto_0
    return-object v0

    :cond_0
    iget v0, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->typeFilter:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    iget-object v1, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listData:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listTypePaid:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/MoreGamesListViewItemData;

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->typeFilter:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    iget-object v1, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listData:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->listTypeFree:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/MoreGamesListViewItemData;

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->getItem(I)Lcom/com2us/hub/activity/MoreGamesListViewItemData;

    move-result-object v0

    return-object v0
.end method

.method public getItemId(I)J
    .locals 2

    iget v0, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->typeFilter:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    :cond_0
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    const/4 v2, 0x0

    if-nez p2, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->mInflater:Landroid/view/LayoutInflater;

    const-string v1, "R.layout.hub_item_moregames_cell"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    new-instance v1, Lcom/com2us/hub/activity/MoreGamesListViewAdapter$a;

    invoke-direct {v1, p0, v2}, Lcom/com2us/hub/activity/MoreGamesListViewAdapter$a;-><init>(Lcom/com2us/hub/activity/MoreGamesListViewAdapter;Lcom/com2us/hub/activity/MoreGamesListViewAdapter$a;)V

    const-string v0, "R.id.realCell"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, v1, Lcom/com2us/hub/activity/MoreGamesListViewAdapter$a;->a:Landroid/widget/RelativeLayout;

    const-string v0, "R.id.name"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v1, Lcom/com2us/hub/activity/MoreGamesListViewAdapter$a;->a:Landroid/widget/TextView;

    const-string v0, "R.id.icon"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, v1, Lcom/com2us/hub/activity/MoreGamesListViewAdapter$a;->a:Landroid/widget/ImageView;

    const-string v0, "R.id.publisher"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v1, Lcom/com2us/hub/activity/MoreGamesListViewAdapter$a;->b:Landroid/widget/TextView;

    invoke-virtual {p2, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    move-object v0, v1

    :goto_0
    iget-object v1, v0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter$a;->a:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->getItem(I)Lcom/com2us/hub/activity/MoreGamesListViewItemData;

    move-result-object v2

    iget-object v2, v2, Lcom/com2us/hub/activity/MoreGamesListViewItemData;->c:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, v0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter$a;->b:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->getItem(I)Lcom/com2us/hub/activity/MoreGamesListViewItemData;

    move-result-object v2

    iget-object v2, v2, Lcom/com2us/hub/activity/MoreGamesListViewItemData;->d:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->getItem(I)Lcom/com2us/hub/activity/MoreGamesListViewItemData;

    move-result-object v1

    iget-object v1, v1, Lcom/com2us/hub/activity/MoreGamesListViewItemData;->d:Ljava/lang/String;

    if-eqz v1, :cond_0

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->getItem(I)Lcom/com2us/hub/activity/MoreGamesListViewItemData;

    move-result-object v1

    iget-object v1, v1, Lcom/com2us/hub/activity/MoreGamesListViewItemData;->d:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_2

    :cond_0
    iget-object v1, v0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter$a;->b:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_1
    rem-int/lit8 v1, p1, 0x2

    if-nez v1, :cond_3

    iget-object v1, v0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter$a;->a:Landroid/widget/RelativeLayout;

    const-string v2, "R.drawable.xml_list_selector_even"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->setBackgroundResource(I)V

    :goto_2
    iget-object v1, v0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter$a;->a:Landroid/widget/ImageView;

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->getItem(I)Lcom/com2us/hub/activity/MoreGamesListViewItemData;

    move-result-object v2

    iget-object v2, v2, Lcom/com2us/hub/activity/MoreGamesListViewItemData;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->imageLoader:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->getItem(I)Lcom/com2us/hub/activity/MoreGamesListViewItemData;

    move-result-object v2

    iget-object v2, v2, Lcom/com2us/hub/activity/MoreGamesListViewItemData;->a:Ljava/lang/String;

    iget-object v3, p0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter;->a:Landroid/app/Activity;

    iget-object v0, v0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter$a;->a:Landroid/widget/ImageView;

    invoke-virtual {v1, v2, v3, v0}, Lcom/com2us/hub/httpclient/ImageLoader;->bindImage(Ljava/lang/String;Landroid/app/Activity;Landroid/widget/ImageView;)V

    return-object p2

    :cond_1
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter$a;

    goto :goto_0

    :cond_2
    iget-object v1, v0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter$a;->b:Landroid/widget/TextView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    :cond_3
    iget-object v1, v0, Lcom/com2us/hub/activity/MoreGamesListViewAdapter$a;->a:Landroid/widget/RelativeLayout;

    const-string v2, "R.drawable.xml_list_selector_odd"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->setBackgroundResource(I)V

    goto :goto_2
.end method

.method public notifyDataSetChanged()V
    .locals 0

    invoke-super {p0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    return-void
.end method
