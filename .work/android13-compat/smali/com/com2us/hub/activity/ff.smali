.class Lcom/com2us/hub/activity/ff;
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
.field final synthetic a:Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ff;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;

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

    iget-object v0, p0, Lcom/com2us/hub/activity/ff;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    move-result-object v0

    invoke-virtual {v0, p3}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getItem(I)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ff;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;

    invoke-static {v1, v0}, Lcom/com2us/hub/api/ui/Dashboard;->startProfilePage(Landroid/app/Activity;Lcom/com2us/hub/api/resource/User;)Z

    return-void
.end method
