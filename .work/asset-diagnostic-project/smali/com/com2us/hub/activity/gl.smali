.class Lcom/com2us/hub/activity/gl;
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
.field final synthetic a:Lcom/com2us/hub/activity/ActivitySearchFriendsHub;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivitySearchFriendsHub;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/gl;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/com2us/hub/activity/gl;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsHub;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    move-result-object v0

    invoke-virtual {v0, p3}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getItem(I)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getMainActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/com2us/hub/api/ui/Dashboard;->startProfilePage(Landroid/app/Activity;Lcom/com2us/hub/api/resource/User;)Z

    return-void
.end method
