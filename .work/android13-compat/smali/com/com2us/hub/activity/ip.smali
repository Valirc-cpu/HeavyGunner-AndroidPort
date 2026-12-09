.class Lcom/com2us/hub/activity/ip;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:Landroid/app/Activity;

.field private final synthetic a:Landroid/content/Intent;

.field final synthetic a:Lcom/com2us/hub/activity/TabGroupActivity;

.field private final synthetic a:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/TabGroupActivity;Landroid/app/Activity;Ljava/lang/String;Landroid/content/Intent;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ip;->a:Lcom/com2us/hub/activity/TabGroupActivity;

    iput-object p2, p0, Lcom/com2us/hub/activity/ip;->a:Landroid/app/Activity;

    iput-object p3, p0, Lcom/com2us/hub/activity/ip;->a:Ljava/lang/String;

    iput-object p4, p0, Lcom/com2us/hub/activity/ip;->a:Landroid/content/Intent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/com2us/hub/activity/ip;->a:Landroid/app/Activity;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/ip;->a:Lcom/com2us/hub/activity/TabGroupActivity;

    invoke-static {v0}, Lcom/com2us/hub/activity/TabGroupActivity;->a(Lcom/com2us/hub/activity/TabGroupActivity;)Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ip;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v0, "hub"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "startChildActivity /"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/com2us/hub/activity/ip;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/ in 1"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ip;->a:Lcom/com2us/hub/activity/TabGroupActivity;

    invoke-static {v0}, Lcom/com2us/hub/activity/TabGroupActivity;->a(Lcom/com2us/hub/activity/TabGroupActivity;)Landroid/app/LocalActivityManager;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ip;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/com2us/hub/activity/ip;->a:Landroid/content/Intent;

    invoke-virtual {v0, v1, v2}, Landroid/app/LocalActivityManager;->startActivity(Ljava/lang/String;Landroid/content/Intent;)Landroid/view/Window;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ip;->a:Lcom/com2us/hub/activity/TabGroupActivity;

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/com2us/hub/activity/TabGroupActivity;->setContentView(Landroid/view/View;)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/com2us/hub/activity/ip;->a:Lcom/com2us/hub/activity/TabGroupActivity;

    invoke-static {v0}, Lcom/com2us/hub/activity/TabGroupActivity;->a(Lcom/com2us/hub/activity/TabGroupActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    iget-object v1, p0, Lcom/com2us/hub/activity/ip;->a:Lcom/com2us/hub/activity/TabGroupActivity;

    invoke-static {v1}, Lcom/com2us/hub/activity/TabGroupActivity;->a(Lcom/com2us/hub/activity/TabGroupActivity;)Ljava/util/ArrayList;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/hub/activity/ip;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/com2us/hub/activity/ip;->a:Landroid/content/Intent;

    const-string v2, "animation"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/com2us/hub/activity/ip;->a:Landroid/content/Intent;

    const-string v2, "animation"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "no"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    :cond_2
    iget-object v1, p0, Lcom/com2us/hub/activity/ip;->a:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/hub/activity/ip;->a:Lcom/com2us/hub/activity/TabGroupActivity;

    iget-object v3, p0, Lcom/com2us/hub/activity/ip;->a:Lcom/com2us/hub/activity/TabGroupActivity;

    invoke-static {v3}, Lcom/com2us/hub/activity/TabGroupActivity;->a(Lcom/com2us/hub/activity/TabGroupActivity;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v3, "fromTopToOut"

    invoke-virtual {v2, v0, v3}, Lcom/com2us/hub/activity/TabGroupActivity;->getNavigationAnimation(Ljava/lang/String;Ljava/lang/String;)Landroid/view/animation/Animation;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    goto :goto_0

    :cond_3
    iget-object v1, p0, Lcom/com2us/hub/activity/ip;->a:Landroid/content/Intent;

    const-string v2, "animation"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/com2us/hub/activity/ip;->a:Landroid/content/Intent;

    const-string v2, "animation"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "no"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    :cond_4
    iget-object v1, p0, Lcom/com2us/hub/activity/ip;->a:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/hub/activity/ip;->a:Lcom/com2us/hub/activity/TabGroupActivity;

    iget-object v3, p0, Lcom/com2us/hub/activity/ip;->a:Lcom/com2us/hub/activity/TabGroupActivity;

    invoke-static {v3}, Lcom/com2us/hub/activity/TabGroupActivity;->a(Lcom/com2us/hub/activity/TabGroupActivity;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v3, "fromTopToIn"

    invoke-virtual {v2, v0, v3}, Lcom/com2us/hub/activity/TabGroupActivity;->getNavigationAnimation(Ljava/lang/String;Ljava/lang/String;)Landroid/view/animation/Animation;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    goto/16 :goto_0
.end method
