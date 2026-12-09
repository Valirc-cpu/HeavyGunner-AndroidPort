.class public Lcom/com2us/hub/activity/DirectMessageListViewAdapter;
.super Landroid/widget/BaseAdapter;


# instance fields
.field private a:Landroid/app/Activity;

.field public imageLoader:Lcom/com2us/hub/httpclient/ImageLoader;

.field public listData:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/com2us/hub/api/resource/User;",
            ">;"
        }
    .end annotation
.end field

.field public mInflater:Landroid/view/LayoutInflater;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 5

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/com2us/hub/activity/DirectMessageListViewAdapter;->imageLoader:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/activity/DirectMessageListViewAdapter;->mInflater:Landroid/view/LayoutInflater;

    iput-object p1, p0, Lcom/com2us/hub/activity/DirectMessageListViewAdapter;->a:Landroid/app/Activity;

    new-instance v0, Lcom/com2us/hub/httpclient/ImageLoader;

    iget-object v1, p0, Lcom/com2us/hub/activity/DirectMessageListViewAdapter;->a:Landroid/app/Activity;

    const-string v2, "R.drawable.state_games_gameicon_onload"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    sget-object v3, Lcom/com2us/hub/api/resource/LocalStorage;->IMAGE_CACHE_DIR:Ljava/lang/String;

    new-instance v4, Lcom/com2us/hub/activity/gT;

    invoke-direct {v4, p0}, Lcom/com2us/hub/activity/gT;-><init>(Lcom/com2us/hub/activity/DirectMessageListViewAdapter;)V

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/com2us/hub/httpclient/ImageLoader;-><init>(Landroid/content/Context;ILjava/lang/String;Lcom/com2us/hub/httpclient/ImageLoaderDelegate;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/DirectMessageListViewAdapter;->imageLoader:Lcom/com2us/hub/httpclient/ImageLoader;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/com2us/hub/activity/DirectMessageListViewAdapter;->listData:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/DirectMessageListViewAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Lcom/com2us/hub/api/resource/User;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/DirectMessageListViewAdapter;->listData:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    return-object v0
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/DirectMessageListViewAdapter;->getItem(I)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    return-object v0
.end method

.method public getItemId(I)J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    const/4 v3, 0x0

    const-string v0, "mj"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getView : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    rem-int/lit8 v0, p1, 0x2

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/DirectMessageListViewAdapter;->mInflater:Landroid/view/LayoutInflater;

    const-string v1, "R.layout.hub_item_dm_request"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/DirectMessageListViewAdapter;->mInflater:Landroid/view/LayoutInflater;

    const-string v1, "R.layout.hub_item_dm_response"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    goto :goto_0
.end method

.method public notifyDataSetChanged()V
    .locals 0

    invoke-super {p0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    return-void
.end method
