.class Lcom/com2us/hub/activity/gz;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/gv;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/gv;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/gz;->a:Lcom/com2us/hub/activity/gv;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/gz;->a:Lcom/com2us/hub/activity/gv;

    invoke-static {v0}, Lcom/com2us/hub/activity/gv;->a(Lcom/com2us/hub/activity/gv;)Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsHub;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getCount()I

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/gz;->a:Lcom/com2us/hub/activity/gv;

    invoke-static {v0}, Lcom/com2us/hub/activity/gv;->a(Lcom/com2us/hub/activity/gv;)Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsHub;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->clear()V

    iget-object v0, p0, Lcom/com2us/hub/activity/gz;->a:Lcom/com2us/hub/activity/gv;

    invoke-static {v0}, Lcom/com2us/hub/activity/gv;->a(Lcom/com2us/hub/activity/gv;)Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsHub;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method
