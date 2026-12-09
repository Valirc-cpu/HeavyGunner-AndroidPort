.class public Lcom/com2us/hub/api/ui/quickaction/ActionItem;
.super Ljava/lang/Object;


# instance fields
.field private a:Landroid/graphics/Bitmap;

.field private a:Landroid/graphics/drawable/Drawable;

.field private a:Ljava/lang/String;

.field private a:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/com2us/hub/api/ui/quickaction/ActionItem;->a:Landroid/graphics/drawable/Drawable;

    return-void
.end method


# virtual methods
.method public getIcon()Landroid/graphics/drawable/Drawable;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/ui/quickaction/ActionItem;->a:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getThumb()Landroid/graphics/Bitmap;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/ui/quickaction/ActionItem;->a:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/ui/quickaction/ActionItem;->a:Ljava/lang/String;

    return-object v0
.end method

.method public isSelected()Z
    .locals 1

    iget-boolean v0, p0, Lcom/com2us/hub/api/ui/quickaction/ActionItem;->a:Z

    return v0
.end method

.method public setIcon(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/ui/quickaction/ActionItem;->a:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setSelected(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/com2us/hub/api/ui/quickaction/ActionItem;->a:Z

    return-void
.end method

.method public setThumb(Landroid/graphics/Bitmap;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/ui/quickaction/ActionItem;->a:Landroid/graphics/Bitmap;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/ui/quickaction/ActionItem;->a:Ljava/lang/String;

    return-void
.end method
