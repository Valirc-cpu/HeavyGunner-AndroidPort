.class Lcom/com2us/hub/activity/U;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/R;

.field private final synthetic a:Ljava/lang/Integer;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/R;Ljava/lang/Integer;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/U;->a:Lcom/com2us/hub/activity/R;

    iput-object p2, p0, Lcom/com2us/hub/activity/U;->a:Ljava/lang/Integer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/com2us/hub/activity/U;->a:Lcom/com2us/hub/activity/R;

    invoke-static {v0}, Lcom/com2us/hub/activity/R;->a(Lcom/com2us/hub/activity/R;)Lcom/com2us/hub/activity/ActivityFriends;

    move-result-object v0

    const-string v1, "\uc2e4\ud328\ud558\uc600\uc2b5\ub2c8\ub2e4."

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/UIAssistance;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/U;->a:Lcom/com2us/hub/activity/R;

    invoke-static {v0}, Lcom/com2us/hub/activity/R;->a(Lcom/com2us/hub/activity/R;)Lcom/com2us/hub/activity/ActivityFriends;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_request_to_me_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    iget-object v1, p0, Lcom/com2us/hub/activity/U;->a:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    sget v2, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_REQUEST:I

    invoke-virtual {v0, v1, v2}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->changeState(II)V

    return-void
.end method
