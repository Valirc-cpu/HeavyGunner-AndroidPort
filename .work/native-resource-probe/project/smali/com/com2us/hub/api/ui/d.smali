.class Lcom/com2us/hub/api/ui/d;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# instance fields
.field private final synthetic a:Landroid/view/animation/Animation;

.field private final synthetic a:Landroid/widget/LinearLayout;

.field private final synthetic a:Landroid/widget/TextView;

.field final synthetic a:Lcom/com2us/hub/api/ui/c;

.field private final synthetic a:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/ui/c;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/view/animation/Animation;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/ui/d;->a:Lcom/com2us/hub/api/ui/c;

    iput-object p2, p0, Lcom/com2us/hub/api/ui/d;->a:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/com2us/hub/api/ui/d;->a:Ljava/lang/String;

    iput-object p4, p0, Lcom/com2us/hub/api/ui/d;->a:Landroid/widget/LinearLayout;

    iput-object p5, p0, Lcom/com2us/hub/api/ui/d;->a:Landroid/view/animation/Animation;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/api/ui/d;->a:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/com2us/hub/api/ui/d;->a:Landroid/view/animation/Animation;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/api/ui/d;->a:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/com2us/hub/api/ui/d;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
