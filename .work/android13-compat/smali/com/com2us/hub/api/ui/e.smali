.class Lcom/com2us/hub/api/ui/e;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# instance fields
.field private final synthetic a:Landroid/widget/LinearLayout;

.field final synthetic a:Lcom/com2us/hub/api/ui/c;


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/ui/c;Landroid/widget/LinearLayout;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/ui/e;->a:Lcom/com2us/hub/api/ui/c;

    iput-object p2, p0, Lcom/com2us/hub/api/ui/e;->a:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/api/ui/e;->a:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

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
