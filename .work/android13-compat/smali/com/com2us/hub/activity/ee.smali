.class Lcom/com2us/hub/activity/ee;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:Landroid/graphics/Bitmap;

.field final synthetic a:Lcom/com2us/hub/activity/ed;

.field private final synthetic b:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ed;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ee;->a:Lcom/com2us/hub/activity/ed;

    iput-object p2, p0, Lcom/com2us/hub/activity/ee;->a:Landroid/graphics/Bitmap;

    iput-object p3, p0, Lcom/com2us/hub/activity/ee;->b:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const/4 v3, 0x2

    const/high16 v2, 0x41300000    # 11.0f

    iget-object v0, p0, Lcom/com2us/hub/activity/ee;->a:Lcom/com2us/hub/activity/ed;

    invoke-static {v0}, Lcom/com2us/hub/activity/ed;->a(Lcom/com2us/hub/activity/ed;)Lcom/com2us/hub/activity/ActivityMyInfo;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityMyInfo;->a(Lcom/com2us/hub/activity/ActivityMyInfo;)Landroid/widget/ImageView;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ee;->a:Landroid/graphics/Bitmap;

    invoke-static {v1, v2, v3}, Lcom/com2us/hub/util/Util;->setRoundedCornerBitmap(Landroid/graphics/Bitmap;FI)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ee;->a:Lcom/com2us/hub/activity/ed;

    invoke-static {v0}, Lcom/com2us/hub/activity/ed;->a(Lcom/com2us/hub/activity/ed;)Lcom/com2us/hub/activity/ActivityMyInfo;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityMyInfo;->b(Lcom/com2us/hub/activity/ActivityMyInfo;)Landroid/widget/ImageView;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ee;->b:Landroid/graphics/Bitmap;

    invoke-static {v1, v2, v3}, Lcom/com2us/hub/util/Util;->setRoundedCornerBitmap(Landroid/graphics/Bitmap;FI)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method
