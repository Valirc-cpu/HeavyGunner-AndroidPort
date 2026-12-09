.class Lcom/com2us/hub/httpclient/ImageLoader$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/httpclient/ImageLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field a:Landroid/graphics/Bitmap;

.field a:Landroid/widget/ImageView;

.field final synthetic a:Lcom/com2us/hub/httpclient/ImageLoader;


# direct methods
.method public constructor <init>(Lcom/com2us/hub/httpclient/ImageLoader;Landroid/graphics/Bitmap;Landroid/widget/ImageView;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/httpclient/ImageLoader$a;->a:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/com2us/hub/httpclient/ImageLoader$a;->a:Landroid/graphics/Bitmap;

    iput-object p3, p0, Lcom/com2us/hub/httpclient/ImageLoader$a;->a:Landroid/widget/ImageView;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader$a;->a:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader$a;->a:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/com2us/hub/httpclient/ImageLoader$a;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader$a;->a:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/com2us/hub/httpclient/ImageLoader$a;->a:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-static {v1}, Lcom/com2us/hub/httpclient/ImageLoader;->a(Lcom/com2us/hub/httpclient/ImageLoader;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0
.end method
