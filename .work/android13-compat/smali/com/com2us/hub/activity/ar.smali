.class Lcom/com2us/hub/activity/ar;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/widget/AdapterView$OnItemClickListener;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityFriends;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityFriends;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ar;->a:Lcom/com2us/hub/activity/ActivityFriends;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    const-string v0, "mk"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "hub_lv_friend_request_to_you with index : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ar;->a:Lcom/com2us/hub/activity/ActivityFriends;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_request_to_you_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0, p3}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getItem(I)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ar;->a:Lcom/com2us/hub/activity/ActivityFriends;

    invoke-virtual {v1}, Lcom/com2us/hub/activity/ActivityFriends;->getParent()Landroid/app/Activity;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/com2us/hub/api/ui/Dashboard;->startProfilePage(Landroid/app/Activity;Lcom/com2us/hub/api/resource/User;)Z

    return-void
.end method
