.class Lcom/com2us/hub/util/a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# instance fields
.field private final synthetic a:Landroid/graphics/Bitmap;

.field private final synthetic a:Landroid/view/animation/AlphaAnimation;

.field private final synthetic a:Landroid/widget/ImageView;

.field final synthetic a:Lcom/com2us/hub/util/HubAnimation;


# direct methods
.method constructor <init>(Lcom/com2us/hub/util/HubAnimation;Landroid/widget/ImageView;Landroid/graphics/Bitmap;Landroid/view/animation/AlphaAnimation;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/util/a;->a:Lcom/com2us/hub/util/HubAnimation;

    iput-object p2, p0, Lcom/com2us/hub/util/a;->a:Landroid/widget/ImageView;

    iput-object p3, p0, Lcom/com2us/hub/util/a;->a:Landroid/graphics/Bitmap;

    iput-object p4, p0, Lcom/com2us/hub/util/a;->a:Landroid/view/animation/AlphaAnimation;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/util/a;->a:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/com2us/hub/util/a;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Lcom/com2us/hub/util/a;->a:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/com2us/hub/util/a;->a:Landroid/view/animation/AlphaAnimation;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 0

    return-void
.end method
