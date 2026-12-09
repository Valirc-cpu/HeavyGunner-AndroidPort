.class Lcom/com2us/hub/activity/cz;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/cw;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/cw;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/cz;->a:Lcom/com2us/hub/activity/cw;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/activity/cz;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/cz;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    const-string v1, "none"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/cz;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/cz;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/cz;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    const-string v1, "added"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/cz;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    iget-object v0, p0, Lcom/com2us/hub/activity/cz;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->finish()V

    goto :goto_0

    :cond_1
    :try_start_1
    iget-object v0, p0, Lcom/com2us/hub/activity/cz;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/com2us/hub/activity/cz;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    const-string v1, "request"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/com2us/hub/activity/cz;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/com2us/hub/activity/cz;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/com2us/hub/activity/cz;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    const-string v1, "requested"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/com2us/hub/activity/cz;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    goto/16 :goto_0

    :cond_3
    iget-object v0, p0, Lcom/com2us/hub/activity/cz;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/com2us/hub/activity/cz;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    const-string v1, "me"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/com2us/hub/activity/cz;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    goto/16 :goto_0

    :cond_4
    iget-object v0, p0, Lcom/com2us/hub/activity/cz;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_0
.end method
