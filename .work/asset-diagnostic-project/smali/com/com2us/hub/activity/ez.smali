.class Lcom/com2us/hub/activity/ez;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:Landroid/graphics/Bitmap;

.field final synthetic a:Lcom/com2us/hub/activity/ey;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ey;Landroid/graphics/Bitmap;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ez;->a:Lcom/com2us/hub/activity/ey;

    iput-object p2, p0, Lcom/com2us/hub/activity/ez;->a:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/com2us/hub/activity/ez;->a:Lcom/com2us/hub/activity/ey;

    invoke-static {v0}, Lcom/com2us/hub/activity/ey;->a(Lcom/com2us/hub/activity/ey;)Lcom/com2us/hub/activity/ActivityMyInfoEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a(Lcom/com2us/hub/activity/ActivityMyInfoEx;)Landroid/widget/ImageView;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ez;->a:Landroid/graphics/Bitmap;

    const/high16 v2, 0x41300000    # 11.0f

    const/4 v3, 0x2

    invoke-static {v1, v2, v3}, Lcom/com2us/hub/util/Util;->setRoundedCornerBitmap(Landroid/graphics/Bitmap;FI)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method
