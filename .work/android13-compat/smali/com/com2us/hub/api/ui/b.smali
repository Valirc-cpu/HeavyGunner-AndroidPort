.class Lcom/com2us/hub/api/ui/b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:I

.field private final synthetic a:Landroid/app/Activity;

.field private final synthetic a:Landroid/graphics/Bitmap;

.field private final synthetic a:Ljava/lang/String;

.field private final synthetic b:I

.field private final synthetic c:I


# direct methods
.method constructor <init>(Landroid/app/Activity;IIILandroid/graphics/Bitmap;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/ui/b;->a:Landroid/app/Activity;

    iput p2, p0, Lcom/com2us/hub/api/ui/b;->a:I

    iput p3, p0, Lcom/com2us/hub/api/ui/b;->b:I

    iput p4, p0, Lcom/com2us/hub/api/ui/b;->c:I

    iput-object p5, p0, Lcom/com2us/hub/api/ui/b;->a:Landroid/graphics/Bitmap;

    iput-object p6, p0, Lcom/com2us/hub/api/ui/b;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    iget-object v8, p0, Lcom/com2us/hub/api/ui/b;->a:Landroid/app/Activity;

    new-instance v0, Lcom/com2us/hub/api/ui/c;

    iget-object v2, p0, Lcom/com2us/hub/api/ui/b;->a:Landroid/app/Activity;

    iget v3, p0, Lcom/com2us/hub/api/ui/b;->a:I

    iget v4, p0, Lcom/com2us/hub/api/ui/b;->b:I

    iget v5, p0, Lcom/com2us/hub/api/ui/b;->c:I

    iget-object v6, p0, Lcom/com2us/hub/api/ui/b;->a:Landroid/graphics/Bitmap;

    iget-object v7, p0, Lcom/com2us/hub/api/ui/b;->a:Ljava/lang/String;

    move-object v1, p0

    invoke-direct/range {v0 .. v7}, Lcom/com2us/hub/api/ui/c;-><init>(Lcom/com2us/hub/api/ui/b;Landroid/app/Activity;IIILandroid/graphics/Bitmap;Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
