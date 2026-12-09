.class Lcom/com2us/hub/activity/G;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/RadioGroup$OnCheckedChangeListener;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityFriends;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityFriends;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/G;->a:Lcom/com2us/hub/activity/ActivityFriends;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/G;)Lcom/com2us/hub/activity/ActivityFriends;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/G;->a:Lcom/com2us/hub/activity/ActivityFriends;

    return-object v0
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/RadioGroup;I)V
    .locals 3

    const-string v0, "mj"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onCheckedChanged Radio id is "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/com2us/hub/activity/G;->a:Lcom/com2us/hub/activity/ActivityFriends;

    invoke-static {v2}, Lcom/com2us/hub/activity/ActivityFriends;->a(Lcom/com2us/hub/activity/ActivityFriends;)Landroid/widget/RadioGroup;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/RadioGroup;->getCheckedRadioButtonId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->isUserLoggedIn()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    const-string v0, "R.id.hub_friend_1"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    if-ne p2, v0, :cond_3

    iget-object v0, p0, Lcom/com2us/hub/activity/G;->a:Lcom/com2us/hub/activity/ActivityFriends;

    new-instance v1, Lcom/com2us/hub/activity/H;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/H;-><init>(Lcom/com2us/hub/activity/G;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriends;->runOnUiThread(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/G;->a:Lcom/com2us/hub/activity/ActivityFriends;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriends;->a(Lcom/com2us/hub/activity/ActivityFriends;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v1, p0, Lcom/com2us/hub/activity/G;->a:Lcom/com2us/hub/activity/ActivityFriends;

    iget-object v0, p0, Lcom/com2us/hub/activity/G;->a:Lcom/com2us/hub/activity/ActivityFriends;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriends;->a(Lcom/com2us/hub/activity/ActivityFriends;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    :goto_1
    invoke-static {v1, v0}, Lcom/com2us/hub/activity/ActivityFriends;->a(Lcom/com2us/hub/activity/ActivityFriends;Z)V

    goto :goto_0

    :cond_2
    const/4 v0, 0x1

    goto :goto_1

    :cond_3
    const-string v0, "R.id.hub_friend_2"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    if-ne p2, v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/G;->a:Lcom/com2us/hub/activity/ActivityFriends;

    new-instance v1, Lcom/com2us/hub/activity/I;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/I;-><init>(Lcom/com2us/hub/activity/G;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriends;->runOnUiThread(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/G;->a:Lcom/com2us/hub/activity/ActivityFriends;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriends;->c(Lcom/com2us/hub/activity/ActivityFriends;)V

    goto :goto_0
.end method
