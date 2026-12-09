.class Lcom/com2us/hub/activity/ir;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# instance fields
.field private final synthetic a:I

.field final synthetic a:Lcom/com2us/hub/activity/TabGroupActivity;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/TabGroupActivity;I)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ir;->a:Lcom/com2us/hub/activity/TabGroupActivity;

    iput p2, p0, Lcom/com2us/hub/activity/ir;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 3

    iget-object v0, p0, Lcom/com2us/hub/activity/ir;->a:Lcom/com2us/hub/activity/TabGroupActivity;

    invoke-static {v0}, Lcom/com2us/hub/activity/TabGroupActivity;->a(Lcom/com2us/hub/activity/TabGroupActivity;)Landroid/app/LocalActivityManager;

    move-result-object v1

    iget-object v0, p0, Lcom/com2us/hub/activity/ir;->a:Lcom/com2us/hub/activity/TabGroupActivity;

    invoke-static {v0}, Lcom/com2us/hub/activity/TabGroupActivity;->a(Lcom/com2us/hub/activity/TabGroupActivity;)Ljava/util/ArrayList;

    move-result-object v0

    iget v2, p0, Lcom/com2us/hub/activity/ir;->a:I

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Landroid/app/LocalActivityManager;->destroyActivity(Ljava/lang/String;Z)Landroid/view/Window;

    iget-object v0, p0, Lcom/com2us/hub/activity/ir;->a:Lcom/com2us/hub/activity/TabGroupActivity;

    invoke-static {v0}, Lcom/com2us/hub/activity/TabGroupActivity;->a(Lcom/com2us/hub/activity/TabGroupActivity;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/com2us/hub/activity/ir;->a:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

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
