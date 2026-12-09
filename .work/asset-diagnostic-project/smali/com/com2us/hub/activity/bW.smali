.class Lcom/com2us/hub/activity/bW;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:Landroid/graphics/Bitmap;

.field final synthetic a:Lcom/com2us/hub/activity/bV;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/bV;Landroid/graphics/Bitmap;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/bW;->a:Lcom/com2us/hub/activity/bV;

    iput-object p2, p0, Lcom/com2us/hub/activity/bW;->a:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/activity/bW;->a:Landroid/graphics/Bitmap;

    const/high16 v1, 0x41300000    # 11.0f

    const/4 v2, 0x2

    invoke-static {v0, v1, v2}, Lcom/com2us/hub/util/Util;->setRoundedCornerBitmap(Landroid/graphics/Bitmap;FI)Landroid/graphics/Bitmap;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/bW;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    new-instance v1, Lcom/com2us/hub/util/HubAnimation;

    invoke-direct {v1}, Lcom/com2us/hub/util/HubAnimation;-><init>()V

    iget-object v2, p0, Lcom/com2us/hub/activity/bW;->a:Lcom/com2us/hub/activity/bV;

    invoke-static {v2}, Lcom/com2us/hub/activity/bV;->a(Lcom/com2us/hub/activity/bV;)Lcom/com2us/hub/activity/bU;

    move-result-object v2

    invoke-static {v2}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v2

    invoke-static {v2}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Landroid/widget/ImageView;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lcom/com2us/hub/util/HubAnimation;->startFadeInOutImageView(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V
    :try_end_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    iget-object v0, p0, Lcom/com2us/hub/activity/bW;->a:Lcom/com2us/hub/activity/bV;

    invoke-static {v0}, Lcom/com2us/hub/activity/bV;->a(Lcom/com2us/hub/activity/bV;)Lcom/com2us/hub/activity/bU;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->finish()V

    goto :goto_0

    :catch_1
    move-exception v0

    goto :goto_0
.end method
