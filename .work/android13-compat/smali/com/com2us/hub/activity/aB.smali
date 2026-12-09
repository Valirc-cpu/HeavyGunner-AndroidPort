.class Lcom/com2us/hub/activity/aB;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/aA;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/aA;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/aB;->a:Lcom/com2us/hub/activity/aA;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    :try_start_0
    invoke-static {}, Lcom/com2us/hub/internal/UIAssistance;->dismissProgressDialog()V

    iget-object v0, p0, Lcom/com2us/hub/activity/aB;->a:Lcom/com2us/hub/activity/aA;

    invoke-static {v0}, Lcom/com2us/hub/activity/aA;->a(Lcom/com2us/hub/activity/aA;)Lcom/com2us/hub/activity/ActivityFriendsEx;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_request_to_me_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->notifyDataSetChanged()V

    iget-object v0, p0, Lcom/com2us/hub/activity/aB;->a:Lcom/com2us/hub/activity/aA;

    invoke-static {v0}, Lcom/com2us/hub/activity/aA;->a(Lcom/com2us/hub/activity/aA;)Lcom/com2us/hub/activity/ActivityFriendsEx;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityFriendsEx;->hub_lv_friend_request_to_you_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->notifyDataSetChanged()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method
