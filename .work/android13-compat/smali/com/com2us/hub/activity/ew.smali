.class Lcom/com2us/hub/activity/ew;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:Landroid/graphics/Bitmap;

.field final synthetic a:Lcom/com2us/hub/activity/ActivityMyInfoEdit;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityMyInfoEdit;Landroid/graphics/Bitmap;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ew;->a:Lcom/com2us/hub/activity/ActivityMyInfoEdit;

    iput-object p2, p0, Lcom/com2us/hub/activity/ew;->a:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ew;)Lcom/com2us/hub/activity/ActivityMyInfoEdit;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ew;->a:Lcom/com2us/hub/activity/ActivityMyInfoEdit;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 7

    const/16 v2, 0x64

    iget-object v0, p0, Lcom/com2us/hub/activity/ew;->a:Landroid/graphics/Bitmap;

    invoke-static {v0}, Lcom/com2us/hub/util/Util;->getByteArrFromBitmap(Landroid/graphics/Bitmap;)[B

    iget-object v0, p0, Lcom/com2us/hub/activity/ew;->a:Landroid/graphics/Bitmap;

    const/4 v1, 0x1

    invoke-static {v0, v2, v2, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v5

    iget-object v0, p0, Lcom/com2us/hub/activity/ew;->a:Landroid/graphics/Bitmap;

    invoke-static {v0}, Lcom/com2us/hub/util/Util;->getByteArrFromBitmap(Landroid/graphics/Bitmap;)[B

    move-result-object v0

    new-instance v1, Ljava/lang/String;

    invoke-static {v0}, Lcom/com2us/hub/util/Util;->encodeBase64([B)[B

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/String;-><init>([B)V

    invoke-static {v0}, Lcom/com2us/hub/util/Util;->getMD5Hash([B)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v4

    new-instance v2, Lcom/com2us/hub/rosemary/RosemaryWSAccount;

    invoke-direct {v2}, Lcom/com2us/hub/rosemary/RosemaryWSAccount;-><init>()V

    const-string v3, "public"

    invoke-virtual {v2, v4, v3, v1, v0}, Lcom/com2us/hub/rosemary/RosemaryWSAccount;->privateAvatarModify(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object v2

    iget-object v6, p0, Lcom/com2us/hub/activity/ew;->a:Lcom/com2us/hub/activity/ActivityMyInfoEdit;

    new-instance v0, Lcom/com2us/hub/activity/ex;

    iget-object v3, p0, Lcom/com2us/hub/activity/ew;->a:Landroid/graphics/Bitmap;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/com2us/hub/activity/ex;-><init>(Lcom/com2us/hub/activity/ew;Ljava/util/HashMap;Landroid/graphics/Bitmap;Lcom/com2us/hub/api/resource/CurrentUser;Landroid/graphics/Bitmap;)V

    invoke-virtual {v6, v0}, Lcom/com2us/hub/activity/ActivityMyInfoEdit;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
