.class Lcom/com2us/hub/activity/bC;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/bB;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/bB;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/bC;->a:Lcom/com2us/hub/activity/bB;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/activity/bC;->a:Lcom/com2us/hub/activity/bB;

    invoke-static {v0}, Lcom/com2us/hub/activity/bB;->a(Lcom/com2us/hub/activity/bB;)Lcom/com2us/hub/activity/bA;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/bA;->a(Lcom/com2us/hub/activity/bA;)Lcom/com2us/hub/activity/ActivityFriendsInfoGame;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/bC;->a:Lcom/com2us/hub/activity/bB;

    invoke-static {v1}, Lcom/com2us/hub/activity/bB;->a(Lcom/com2us/hub/activity/bB;)Lcom/com2us/hub/activity/bA;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/bA;->a(Lcom/com2us/hub/activity/bA;)Lcom/com2us/hub/activity/ActivityFriendsInfoGame;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/hub/activity/bC;->a:Lcom/com2us/hub/activity/bB;

    invoke-static {v2}, Lcom/com2us/hub/activity/bB;->a(Lcom/com2us/hub/activity/bB;)Lcom/com2us/hub/activity/bA;

    move-result-object v2

    invoke-static {v2}, Lcom/com2us/hub/activity/bA;->a(Lcom/com2us/hub/activity/bA;)Lcom/com2us/hub/activity/ActivityFriendsInfoGame;

    move-result-object v2

    const-string v3, "R.string.HUB_MYINFO_FRIENDS_LIST_NO_EXIST"

    invoke-static {v3}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoGame;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/bC;->a:Lcom/com2us/hub/activity/bB;

    invoke-static {v1}, Lcom/com2us/hub/activity/bB;->a(Lcom/com2us/hub/activity/bB;)Lcom/com2us/hub/activity/bA;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/bA;->a(Lcom/com2us/hub/activity/bA;)Lcom/com2us/hub/activity/ActivityFriendsInfoGame;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoGame;)Landroid/widget/ListView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->addFooterView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method
