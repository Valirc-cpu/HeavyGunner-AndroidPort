.class Lcom/com2us/hub/activity/n;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private final synthetic a:Landroid/graphics/drawable/Drawable;

.field final synthetic a:Lcom/com2us/hub/activity/m;

.field private final synthetic a:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/m;Landroid/graphics/drawable/Drawable;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/n;->a:Lcom/com2us/hub/activity/m;

    iput-object p2, p0, Lcom/com2us/hub/activity/n;->a:Landroid/graphics/drawable/Drawable;

    iput-object p3, p0, Lcom/com2us/hub/activity/n;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/n;)Lcom/com2us/hub/activity/m;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/n;->a:Lcom/com2us/hub/activity/m;

    return-object v0
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 9

    iget-object v0, p0, Lcom/com2us/hub/activity/n;->a:Landroid/graphics/drawable/Drawable;

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v6

    invoke-static {v6}, Lcom/com2us/hub/util/Util;->getByteArrFromBitmap(Landroid/graphics/Bitmap;)[B

    move-result-object v7

    iget-object v0, p0, Lcom/com2us/hub/activity/n;->a:Lcom/com2us/hub/activity/m;

    invoke-static {v0}, Lcom/com2us/hub/activity/m;->a(Lcom/com2us/hub/activity/m;)Lcom/com2us/hub/activity/l;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/l;->a(Lcom/com2us/hub/activity/l;)Lcom/com2us/hub/activity/j;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/j;->a(Lcom/com2us/hub/activity/j;)Lcom/com2us/hub/activity/i;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/i;->a(Lcom/com2us/hub/activity/i;)Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;

    move-result-object v0

    const-string v1, ""

    iget-object v2, p0, Lcom/com2us/hub/activity/n;->a:Lcom/com2us/hub/activity/m;

    invoke-static {v2}, Lcom/com2us/hub/activity/m;->a(Lcom/com2us/hub/activity/m;)Lcom/com2us/hub/activity/l;

    move-result-object v2

    invoke-static {v2}, Lcom/com2us/hub/activity/l;->a(Lcom/com2us/hub/activity/l;)Lcom/com2us/hub/activity/j;

    move-result-object v2

    invoke-static {v2}, Lcom/com2us/hub/activity/j;->a(Lcom/com2us/hub/activity/j;)Lcom/com2us/hub/activity/i;

    move-result-object v2

    invoke-static {v2}, Lcom/com2us/hub/activity/i;->a(Lcom/com2us/hub/activity/i;)Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "R.string.HUB_NETWORK_LOADING"

    invoke-static {v3}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Landroid/app/ProgressDialog;->show(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZZLandroid/content/DialogInterface$OnCancelListener;)Landroid/app/ProgressDialog;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/internal/UIAssistance;->showProgressDialog(Landroid/app/ProgressDialog;)Landroid/app/ProgressDialog;

    new-instance v8, Ljava/lang/Thread;

    new-instance v0, Lcom/com2us/hub/activity/o;

    iget-object v2, p0, Lcom/com2us/hub/activity/n;->a:Ljava/lang/String;

    move-object v1, p0

    move-object v3, p1

    move-object v4, v7

    move-object v5, v6

    invoke-direct/range {v0 .. v5}, Lcom/com2us/hub/activity/o;-><init>(Lcom/com2us/hub/activity/n;Ljava/lang/String;Landroid/content/DialogInterface;[BLandroid/graphics/Bitmap;)V

    invoke-direct {v8, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v8}, Ljava/lang/Thread;->start()V

    return-void
.end method
