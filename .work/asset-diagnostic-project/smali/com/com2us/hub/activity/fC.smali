.class Lcom/com2us/hub/activity/fC;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/fB;

.field private final synthetic a:Ljava/lang/Integer;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/fB;Ljava/lang/Integer;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/fC;->a:Lcom/com2us/hub/activity/fB;

    iput-object p2, p0, Lcom/com2us/hub/activity/fC;->a:Ljava/lang/Integer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/com2us/hub/activity/fC;->a:Lcom/com2us/hub/activity/fB;

    invoke-static {v0}, Lcom/com2us/hub/activity/fB;->a(Lcom/com2us/hub/activity/fB;)Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/fC;->a:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    sget v2, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_REQUEST:I

    iget-object v3, p0, Lcom/com2us/hub/activity/fC;->a:Lcom/com2us/hub/activity/fB;

    invoke-static {v3}, Lcom/com2us/hub/activity/fB;->a(Lcom/com2us/hub/activity/fB;)Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;

    move-result-object v3

    iget-object v3, v3, Lcom/com2us/hub/activity/ActivitySearchFriendsDeviceEx;->a:Landroid/widget/ListView;

    invoke-virtual {v0, v1, v2, v3}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->changeState(IILandroid/widget/ListView;)V

    return-void
.end method
