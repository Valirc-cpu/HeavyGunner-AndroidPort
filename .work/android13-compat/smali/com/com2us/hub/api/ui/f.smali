.class Lcom/com2us/hub/api/ui/f;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:Landroid/view/animation/Animation;

.field private final synthetic a:Landroid/widget/LinearLayout;

.field final synthetic a:Lcom/com2us/hub/api/ui/c;


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/ui/c;Landroid/widget/LinearLayout;Landroid/view/animation/Animation;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/ui/f;->a:Lcom/com2us/hub/api/ui/c;

    iput-object p2, p0, Lcom/com2us/hub/api/ui/f;->a:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/com2us/hub/api/ui/f;->a:Landroid/view/animation/Animation;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/api/ui/f;->a:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/f;->a:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/com2us/hub/api/ui/f;->a:Landroid/view/animation/Animation;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method
