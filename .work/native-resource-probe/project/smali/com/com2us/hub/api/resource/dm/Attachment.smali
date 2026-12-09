.class public Lcom/com2us/hub/api/resource/dm/Attachment;
.super Ljava/lang/Object;


# instance fields
.field private a:I

.field private a:Landroid/graphics/Bitmap;

.field private a:Ljava/lang/String;

.field private b:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getImg()Landroid/graphics/Bitmap;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/Attachment;->a:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getThumbheight()I
    .locals 1

    iget v0, p0, Lcom/com2us/hub/api/resource/dm/Attachment;->b:I

    return v0
.end method

.method public getThumbnail()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/Attachment;->a:Ljava/lang/String;

    return-object v0
.end method

.method public getThumbwidth()I
    .locals 1

    iget v0, p0, Lcom/com2us/hub/api/resource/dm/Attachment;->a:I

    return v0
.end method

.method public setImg(Landroid/graphics/Bitmap;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/Attachment;->a:Landroid/graphics/Bitmap;

    return-void
.end method

.method public setThumbheight(I)V
    .locals 0

    iput p1, p0, Lcom/com2us/hub/api/resource/dm/Attachment;->b:I

    return-void
.end method

.method public setThumbnail(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/Attachment;->a:Ljava/lang/String;

    return-void
.end method

.method public setThumbwidth(I)V
    .locals 0

    iput p1, p0, Lcom/com2us/hub/api/resource/dm/Attachment;->a:I

    return-void
.end method
