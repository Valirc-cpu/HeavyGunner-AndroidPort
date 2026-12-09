.class Lcom/com2us/hub/activity/fn;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/fl;

.field private final synthetic a:Ljava/lang/Integer;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/fl;Ljava/lang/Integer;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/fn;->a:Lcom/com2us/hub/activity/fl;

    iput-object p2, p0, Lcom/com2us/hub/activity/fn;->a:Ljava/lang/Integer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/com2us/hub/activity/fn;->a:Lcom/com2us/hub/activity/fl;

    invoke-static {v0}, Lcom/com2us/hub/activity/fl;->a(Lcom/com2us/hub/activity/fl;)Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/fn;->a:Lcom/com2us/hub/activity/fl;

    invoke-static {v1}, Lcom/com2us/hub/activity/fl;->a(Lcom/com2us/hub/activity/fl;)Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;

    move-result-object v1

    const-string v2, "R.string.HUB_FRIENDS_INFO_UPDATE_FAIL"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/UIAssistance;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/fn;->a:Lcom/com2us/hub/activity/fl;

    invoke-static {v0}, Lcom/com2us/hub/activity/fl;->a(Lcom/com2us/hub/activity/fl;)Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/fn;->a:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    sget v2, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_REQUEST:I

    iget-object v3, p0, Lcom/com2us/hub/activity/fn;->a:Lcom/com2us/hub/activity/fl;

    invoke-static {v3}, Lcom/com2us/hub/activity/fl;->a(Lcom/com2us/hub/activity/fl;)Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;

    move-result-object v3

    iget-object v3, v3, Lcom/com2us/hub/activity/ActivitySearchFriendsDevice;->a:Landroid/widget/ListView;

    invoke-virtual {v0, v1, v2, v3}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->changeState(IILandroid/widget/ListView;)V

    return-void
.end method
