.class Lcom/com2us/hub/activity/ii;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/httpclient/ImageLoaderDelegate;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ii;->a:Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReadyHardCacheImage(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 2

    const/high16 v0, 0x41200000    # 10.0f

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lcom/com2us/hub/util/Util;->setRoundedCornerBitmap(Landroid/graphics/Bitmap;FI)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method
