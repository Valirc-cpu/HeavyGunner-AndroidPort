.class Lcom/com2us/hub/activity/bV;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/bU;

.field private final synthetic a:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/bU;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/bV;->a:Lcom/com2us/hub/activity/bU;

    iput-object p2, p0, Lcom/com2us/hub/activity/bV;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/bV;)Lcom/com2us/hub/activity/bU;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/bV;->a:Lcom/com2us/hub/activity/bU;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 3

    :try_start_0
    invoke-static {}, Lcom/com2us/hub/httpclient/HttpClient;->getRosemaryHttp()Lcom/com2us/hub/httpclient/RosemaryHttp;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/bV;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/httpclient/RosemaryHttp;->getCachedBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/bV;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v1}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v1

    new-instance v2, Lcom/com2us/hub/activity/bW;

    invoke-direct {v2, p0, v0}, Lcom/com2us/hub/activity/bW;-><init>(Lcom/com2us/hub/activity/bV;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method
