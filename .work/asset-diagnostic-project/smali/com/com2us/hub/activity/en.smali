.class Lcom/com2us/hub/activity/en;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityMyInfoEdit;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityMyInfoEdit;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/en;->a:Lcom/com2us/hub/activity/ActivityMyInfoEdit;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/en;)Lcom/com2us/hub/activity/ActivityMyInfoEdit;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/en;->a:Lcom/com2us/hub/activity/ActivityMyInfoEdit;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 3

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getPubavatarBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/en;->a:Lcom/com2us/hub/activity/ActivityMyInfoEdit;

    new-instance v2, Lcom/com2us/hub/activity/eo;

    invoke-direct {v2, p0, v0}, Lcom/com2us/hub/activity/eo;-><init>(Lcom/com2us/hub/activity/en;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
