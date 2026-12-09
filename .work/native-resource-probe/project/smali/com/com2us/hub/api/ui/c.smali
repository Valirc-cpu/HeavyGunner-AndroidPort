.class Lcom/com2us/hub/api/ui/c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:I

.field private final synthetic a:Landroid/app/Activity;

.field private final synthetic a:Landroid/graphics/Bitmap;

.field final synthetic a:Lcom/com2us/hub/api/ui/b;

.field private final synthetic a:Ljava/lang/String;

.field private final synthetic b:I

.field private final synthetic c:I


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/ui/b;Landroid/app/Activity;IIILandroid/graphics/Bitmap;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/ui/c;->a:Lcom/com2us/hub/api/ui/b;

    iput-object p2, p0, Lcom/com2us/hub/api/ui/c;->a:Landroid/app/Activity;

    iput p3, p0, Lcom/com2us/hub/api/ui/c;->a:I

    iput p4, p0, Lcom/com2us/hub/api/ui/c;->b:I

    iput p5, p0, Lcom/com2us/hub/api/ui/c;->c:I

    iput-object p6, p0, Lcom/com2us/hub/api/ui/c;->a:Landroid/graphics/Bitmap;

    iput-object p7, p0, Lcom/com2us/hub/api/ui/c;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/api/ui/c;->a:Landroid/app/Activity;

    iget v1, p0, Lcom/com2us/hub/api/ui/c;->a:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/com2us/hub/api/ui/c;->a:Landroid/app/Activity;

    iget v1, p0, Lcom/com2us/hub/api/ui/c;->b:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iget-object v0, p0, Lcom/com2us/hub/api/ui/c;->a:Landroid/app/Activity;

    iget v1, p0, Lcom/com2us/hub/api/ui/c;->c:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/com2us/hub/api/ui/c;->a:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/com2us/hub/api/ui/c;->a:Landroid/graphics/Bitmap;

    const/high16 v3, 0x41300000    # 11.0f

    const/4 v5, 0x2

    invoke-static {v1, v3, v5}, Lcom/com2us/hub/util/Util;->setRoundedCornerBitmap(Landroid/graphics/Bitmap;FI)Landroid/graphics/Bitmap;

    move-result-object v1

    new-instance v3, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v3, v1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/api/ui/c;->a:Landroid/app/Activity;

    const-string v1, "R.anim.hub_down_in_more_slow"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-static {v0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v6

    iget-object v0, p0, Lcom/com2us/hub/api/ui/c;->a:Landroid/app/Activity;

    const-string v1, "R.anim.hub_up_out_more_slow"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-static {v0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v5

    const/4 v0, 0x0

    invoke-virtual {v6, v0}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    new-instance v0, Lcom/com2us/hub/api/ui/d;

    iget-object v3, p0, Lcom/com2us/hub/api/ui/c;->a:Ljava/lang/String;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/com2us/hub/api/ui/d;-><init>(Lcom/com2us/hub/api/ui/c;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/view/animation/Animation;)V

    invoke-virtual {v6, v0}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    new-instance v0, Lcom/com2us/hub/api/ui/e;

    invoke-direct {v0, p0, v4}, Lcom/com2us/hub/api/ui/e;-><init>(Lcom/com2us/hub/api/ui/c;Landroid/widget/LinearLayout;)V

    invoke-virtual {v5, v0}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    const-wide/16 v0, 0xdac

    invoke-virtual {v5, v0, v1}, Landroid/view/animation/Animation;->setStartOffset(J)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/c;->a:Landroid/app/Activity;

    new-instance v1, Lcom/com2us/hub/api/ui/f;

    invoke-direct {v1, p0, v4, v6}, Lcom/com2us/hub/api/ui/f;-><init>(Lcom/com2us/hub/api/ui/c;Landroid/widget/LinearLayout;Landroid/view/animation/Animation;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method
