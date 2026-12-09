.class Lcom/com2us/hub/activity/io;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:I

.field private final synthetic a:Landroid/view/View;

.field final synthetic a:Lcom/com2us/hub/activity/TabGroupActivity;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/TabGroupActivity;Landroid/view/View;I)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/io;->a:Lcom/com2us/hub/activity/TabGroupActivity;

    iput-object p2, p0, Lcom/com2us/hub/activity/io;->a:Landroid/view/View;

    iput p3, p0, Lcom/com2us/hub/activity/io;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v1, p0, Lcom/com2us/hub/activity/io;->a:Landroid/view/View;

    iget-object v2, p0, Lcom/com2us/hub/activity/io;->a:Lcom/com2us/hub/activity/TabGroupActivity;

    iget-object v0, p0, Lcom/com2us/hub/activity/io;->a:Lcom/com2us/hub/activity/TabGroupActivity;

    invoke-static {v0}, Lcom/com2us/hub/activity/TabGroupActivity;->a(Lcom/com2us/hub/activity/TabGroupActivity;)Ljava/util/ArrayList;

    move-result-object v0

    iget v3, p0, Lcom/com2us/hub/activity/io;->a:I

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v3, "fromInToTop"

    invoke-virtual {v2, v0, v3}, Lcom/com2us/hub/activity/TabGroupActivity;->getNavigationAnimation(Ljava/lang/String;Ljava/lang/String;)Landroid/view/animation/Animation;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/io;->a:Lcom/com2us/hub/activity/TabGroupActivity;

    iget-object v1, p0, Lcom/com2us/hub/activity/io;->a:Landroid/view/View;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/TabGroupActivity;->setContentView(Landroid/view/View;)V

    return-void
.end method
