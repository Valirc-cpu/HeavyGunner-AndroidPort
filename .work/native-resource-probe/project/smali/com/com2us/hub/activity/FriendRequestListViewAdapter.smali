.class public Lcom/com2us/hub/activity/FriendRequestListViewAdapter;
.super Landroid/widget/BaseAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/hub/activity/FriendRequestListViewAdapter$a;
    }
.end annotation


# static fields
.field public static STATE_ADDED:I

.field public static STATE_CANCEL:I

.field public static STATE_DENY_ACCEPT:I

.field public static STATE_ERROR:I

.field public static STATE_INVITE:I

.field public static STATE_REQUEST:I

.field public static STATE_SPINNER:I


# instance fields
.field private a:I

.field private a:Landroid/app/Activity;

.field private a:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/com2us/hub/api/resource/User;",
            ">;"
        }
    .end annotation
.end field

.field private b:I

.field private b:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public imageLoader:Lcom/com2us/hub/httpclient/ImageLoader;

.field public mInflater:Landroid/view/LayoutInflater;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    sput v0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_DENY_ACCEPT:I

    const/4 v0, 0x1

    sput v0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_REQUEST:I

    const/4 v0, 0x2

    sput v0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_CANCEL:I

    const/4 v0, 0x3

    sput v0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_ADDED:I

    const/4 v0, 0x4

    sput v0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_ERROR:I

    const/4 v0, 0x5

    sput v0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_SPINNER:I

    const/4 v0, 0x6

    sput v0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_INVITE:I

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;II)V
    .locals 5

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->imageLoader:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->mInflater:Landroid/view/LayoutInflater;

    iput p2, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->b:I

    iput p3, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->a:I

    iput-object p1, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->a:Landroid/app/Activity;

    new-instance v0, Lcom/com2us/hub/httpclient/ImageLoader;

    iget-object v1, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->a:Landroid/app/Activity;

    const-string v2, "R.drawable.state_games_gameicon_onload"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    sget-object v3, Lcom/com2us/hub/api/resource/LocalStorage;->IMAGE_CACHE_DIR:Ljava/lang/String;

    new-instance v4, Lcom/com2us/hub/activity/hb;

    invoke-direct {v4, p0}, Lcom/com2us/hub/activity/hb;-><init>(Lcom/com2us/hub/activity/FriendRequestListViewAdapter;)V

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/com2us/hub/httpclient/ImageLoader;-><init>(Landroid/content/Context;ILjava/lang/String;Lcom/com2us/hub/httpclient/ImageLoaderDelegate;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->imageLoader:Lcom/com2us/hub/httpclient/ImageLoader;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->a:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->b:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public add(Lcom/com2us/hub/api/resource/User;)V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->b:Ljava/util/ArrayList;

    iget v1, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->b:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public add(Lcom/com2us/hub/api/resource/User;I)V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->b:Ljava/util/ArrayList;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public changeState(II)V
    .locals 3

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->b:Ljava/util/ArrayList;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0, p1, v2, v2}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const-string v1, "R.id.btns_flipper"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ViewFlipper;

    invoke-virtual {v0, p2}, Landroid/widget/ViewFlipper;->setDisplayedChild(I)V

    return-void
.end method

.method public changeState(IILandroid/widget/ListView;)V
    .locals 4

    iget-object v0, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->b:Ljava/util/ArrayList;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p3}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v0

    const-string v1, "mj"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "position : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " visiblePosition : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " changeState : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sub-int v3, p1, v0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    sub-int v0, p1, v0

    invoke-virtual {p3, v0}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    const-string v1, "R.id.btns_flipper"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/ui/ViewChanger;

    invoke-virtual {v0, p2}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    goto :goto_0
.end method

.method public clear()V
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public destroy()V
    .locals 5

    const/4 v4, 0x0

    iget-object v0, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-lt v1, v2, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->imageLoader:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-virtual {v0}, Lcom/com2us/hub/httpclient/ImageLoader;->destroy()V

    iput-object v4, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->imageLoader:Lcom/com2us/hub/httpclient/ImageLoader;

    iput-object v4, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->a:Ljava/util/ArrayList;

    iput-object v4, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->b:Ljava/util/ArrayList;

    iput-object v4, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->mInflater:Landroid/view/LayoutInflater;

    iput-object v4, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->a:Landroid/app/Activity;

    return-void

    :cond_0
    invoke-virtual {p0, v1, v4, v4}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter$a;

    if-eqz v0, :cond_1

    iput-object v4, v0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter$a;->a:Landroid/widget/RelativeLayout;

    iput-object v4, v0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter$a;->a:Landroid/widget/ImageView;

    iput-object v4, v0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter$a;->a:Landroid/widget/TextView;

    iput-object v4, v0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter$a;->b:Landroid/widget/TextView;

    :cond_1
    invoke-virtual {v3, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-static {v3}, Lcom/com2us/hub/util/Util;->recursiveRecycle(Landroid/view/View;)V

    :cond_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method

.method public getCount()I
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Lcom/com2us/hub/api/resource/User;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    return-object v0
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getItem(I)Lcom/com2us/hub/api/resource/User;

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

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez p2, :cond_7

    iget-object v0, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->mInflater:Landroid/view/LayoutInflater;

    iget v1, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->a:I

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    new-instance v1, Lcom/com2us/hub/activity/FriendRequestListViewAdapter$a;

    invoke-direct {v1, p0, v2}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter$a;-><init>(Lcom/com2us/hub/activity/FriendRequestListViewAdapter;Lcom/com2us/hub/activity/FriendRequestListViewAdapter$a;)V

    const-string v0, "R.id.realCell"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, v1, Lcom/com2us/hub/activity/FriendRequestListViewAdapter$a;->a:Landroid/widget/RelativeLayout;

    const-string v0, "R.id.name"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v1, Lcom/com2us/hub/activity/FriendRequestListViewAdapter$a;->a:Landroid/widget/TextView;

    const-string v0, "R.id.icon"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, v1, Lcom/com2us/hub/activity/FriendRequestListViewAdapter$a;->a:Landroid/widget/ImageView;

    const-string v0, "R.id.publisher"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v1, Lcom/com2us/hub/activity/FriendRequestListViewAdapter$a;->b:Landroid/widget/TextView;

    invoke-virtual {p2, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    move-object v0, v1

    :goto_0
    const-string v1, "R.id.btn_deny"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/view/View;->setFocusable(Z)V

    if-eqz v1, :cond_0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    :cond_0
    const-string v1, "R.id.btn_accept"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/view/View;->setFocusable(Z)V

    if-eqz v1, :cond_1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    :cond_1
    const-string v1, "R.id.btn_request"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/view/View;->setFocusable(Z)V

    if-eqz v1, :cond_2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    :cond_2
    const-string v1, "R.id.btn_cancel"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/view/View;->setFocusable(Z)V

    if-eqz v1, :cond_3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    :cond_3
    const-string v1, "R.id.btn_invite"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/view/View;->setFocusable(Z)V

    if-eqz v1, :cond_4

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    :cond_4
    iget-object v1, v0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter$a;->a:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getItem(I)Lcom/com2us/hub/api/resource/User;

    move-result-object v2

    iget-object v2, v2, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, v0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter$a;->b:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getItem(I)Lcom/com2us/hub/api/resource/User;

    move-result-object v2

    iget-object v2, v2, Lcom/com2us/hub/api/resource/User;->comment:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, v0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter$a;->b:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getItem(I)Lcom/com2us/hub/api/resource/User;

    move-result-object v2

    iget-object v2, v2, Lcom/com2us/hub/api/resource/User;->comment:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getItem(I)Lcom/com2us/hub/api/resource/User;

    move-result-object v1

    iget-object v1, v1, Lcom/com2us/hub/api/resource/User;->comment:Ljava/lang/String;

    if-eqz v1, :cond_5

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getItem(I)Lcom/com2us/hub/api/resource/User;

    move-result-object v1

    iget-object v1, v1, Lcom/com2us/hub/api/resource/User;->comment:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_8

    :cond_5
    iget-object v1, v0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter$a;->b:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_1
    iget-object v1, v0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter$a;->a:Landroid/widget/RelativeLayout;

    const-string v2, "R.drawable.xml_list_selector_even"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->setBackgroundResource(I)V

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getItem(I)Lcom/com2us/hub/api/resource/User;

    move-result-object v1

    iget-object v1, v1, Lcom/com2us/hub/api/resource/User;->bmp_pubavatar:Landroid/graphics/Bitmap;

    if-nez v1, :cond_9

    iget-object v1, v0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter$a;->a:Landroid/widget/ImageView;

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getItem(I)Lcom/com2us/hub/api/resource/User;

    move-result-object v2

    iget-object v2, v2, Lcom/com2us/hub/api/resource/User;->pubavatar:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->imageLoader:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getItem(I)Lcom/com2us/hub/api/resource/User;

    move-result-object v2

    iget-object v2, v2, Lcom/com2us/hub/api/resource/User;->pubavatar:Ljava/lang/String;

    iget-object v3, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->a:Landroid/app/Activity;

    iget-object v0, v0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter$a;->a:Landroid/widget/ImageView;

    invoke-virtual {v1, v2, v3, v0}, Lcom/com2us/hub/httpclient/ImageLoader;->bindImage(Ljava/lang/String;Landroid/app/Activity;Landroid/widget/ImageView;)V

    :goto_2
    const-string v0, "R.id.btns_flipper"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/ui/ViewChanger;

    if-eqz v0, :cond_6

    :try_start_0
    iget-object v1, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->b:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_3
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    :cond_6
    return-object p2

    :cond_7
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter$a;

    goto/16 :goto_0

    :cond_8
    iget-object v1, v0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter$a;->b:Landroid/widget/TextView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    :cond_9
    iget-object v0, v0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter$a;->a:Landroid/widget/ImageView;

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getItem(I)Lcom/com2us/hub/api/resource/User;

    move-result-object v1

    iget-object v1, v1, Lcom/com2us/hub/api/resource/User;->bmp_pubavatar:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_2

    :catch_0
    move-exception v1

    iget v1, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->b:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_3
.end method

.method public isInit()Z
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->a:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public remove(I)V
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    iget-object v0, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    return-void
.end method

.method public set(Ljava/util/ArrayList;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/com2us/hub/api/resource/User;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->a:Ljava/util/ArrayList;

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->b:Ljava/util/ArrayList;

    iget v2, p0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->b:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method
