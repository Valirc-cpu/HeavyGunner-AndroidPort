.class Lcom/com2us/hub/activity/ed;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityMyInfo;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityMyInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ed;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ed;)Lcom/com2us/hub/activity/ActivityMyInfo;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ed;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 4

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getPubavatarBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getPriavatarBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    iget-object v2, p0, Lcom/com2us/hub/activity/ed;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

    new-instance v3, Lcom/com2us/hub/activity/ee;

    invoke-direct {v3, p0, v1, v0}, Lcom/com2us/hub/activity/ee;-><init>(Lcom/com2us/hub/activity/ed;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V

    invoke-virtual {v2, v3}, Lcom/com2us/hub/activity/ActivityMyInfo;->runOnUiThread(Ljava/lang/Runnable;)V

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/activity/ed;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityMyInfo;->refreshProfile()V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method
