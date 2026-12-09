.class Lcom/com2us/hub/activity/aM;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/aK;

.field private final synthetic a:Ljava/lang/Integer;

.field private final synthetic a:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/aK;Ljava/lang/String;Ljava/lang/Integer;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/aM;->a:Lcom/com2us/hub/activity/aK;

    iput-object p2, p0, Lcom/com2us/hub/activity/aM;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/com2us/hub/activity/aM;->a:Ljava/lang/Integer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/activity/aM;->a:Lcom/com2us/hub/activity/aK;

    invoke-static {v0}, Lcom/com2us/hub/activity/aK;->a(Lcom/com2us/hub/activity/aK;)Lcom/com2us/hub/activity/ActivityFriendsEx;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/aM;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/UIAssistance;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/aM;->a:Lcom/com2us/hub/activity/aK;

    invoke-static {v0}, Lcom/com2us/hub/activity/aK;->a(Lcom/com2us/hub/activity/aK;)Lcom/com2us/hub/activity/ActivityFriendsEx;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_request_to_me_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    iget-object v1, p0, Lcom/com2us/hub/activity/aM;->a:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    sget v2, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_DENY_ACCEPT:I

    iget-object v3, p0, Lcom/com2us/hub/activity/aM;->a:Lcom/com2us/hub/activity/aK;

    invoke-static {v3}, Lcom/com2us/hub/activity/aK;->a(Lcom/com2us/hub/activity/aK;)Lcom/com2us/hub/activity/ActivityFriendsEx;

    move-result-object v3

    invoke-static {v3}, Lcom/com2us/hub/activity/ActivityFriendsEx;->c(Lcom/com2us/hub/activity/ActivityFriendsEx;)Landroid/widget/ListView;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->changeState(IILandroid/widget/ListView;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method
