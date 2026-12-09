.class public Lcom/com2us/hub/activity/ActivityFriends;
.super Lcom/com2us/hub/activity/HubActivity;


# static fields
.field private static a:I

.field public static isInitInUserLoggin:Z

.field public static numOfLoad:I


# instance fields
.field private a:Landroid/widget/ImageButton;

.field private a:Landroid/widget/ListView;

.field private a:Landroid/widget/RadioGroup;

.field private a:Landroid/widget/TextView;

.field private a:Lcom/com2us/hub/api/ui/ViewChanger;

.field private a:Z

.field private b:Landroid/widget/ListView;

.field private b:Landroid/widget/TextView;

.field private b:Lcom/com2us/hub/api/ui/ViewChanger;

.field private b:Z

.field private c:Landroid/widget/ListView;

.field private c:Lcom/com2us/hub/api/ui/ViewChanger;

.field private d:Landroid/widget/ListView;

.field private d:Lcom/com2us/hub/api/ui/ViewChanger;

.field private e:Lcom/com2us/hub/api/ui/ViewChanger;

.field public hub_lv_friend_game_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

.field public hub_lv_friend_other_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

.field public hub_lv_friend_request_to_me_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

.field public hub_lv_friend_request_to_you_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x3

    sput v0, Lcom/com2us/hub/activity/ActivityFriends;->numOfLoad:I

    const/16 v0, 0x4c

    sput v0, Lcom/com2us/hub/activity/ActivityFriends;->a:I

    const/4 v0, 0x0

    sput-boolean v0, Lcom/com2us/hub/activity/ActivityFriends;->isInitInUserLoggin:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0}, Lcom/com2us/hub/activity/HubActivity;-><init>()V

    iput-boolean v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->a:Z

    iput-boolean v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->b:Z

    return-void
.end method

.method static synthetic a()I
    .locals 1

    sget v0, Lcom/com2us/hub/activity/ActivityFriends;->a:I

    return v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriends;)Landroid/widget/ImageButton;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->a:Landroid/widget/ImageButton;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriends;)Landroid/widget/ListView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->c:Landroid/widget/ListView;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriends;)Landroid/widget/RadioGroup;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->a:Landroid/widget/RadioGroup;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriends;)Landroid/widget/TextView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->a:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriends;)Lcom/com2us/hub/api/ui/ViewChanger;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    return-object v0
.end method

.method private a()V
    .locals 2

    new-instance v0, Lcom/com2us/hub/activity/aj;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/aj;-><init>(Lcom/com2us/hub/activity/ActivityFriends;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriends;->runOnUiThread(Ljava/lang/Runnable;)V

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/com2us/hub/activity/ak;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/ak;-><init>(Lcom/com2us/hub/activity/ActivityFriends;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriends;)V
    .locals 0

    invoke-direct {p0}, Lcom/com2us/hub/activity/ActivityFriends;->c()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriends;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/com2us/hub/activity/ActivityFriends;->a:Z

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivityFriends;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->a:Z

    return v0
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivityFriends;)Landroid/widget/ListView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->d:Landroid/widget/ListView;

    return-object v0
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivityFriends;)Lcom/com2us/hub/api/ui/ViewChanger;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->b:Lcom/com2us/hub/api/ui/ViewChanger;

    return-object v0
.end method

.method private b()V
    .locals 3

    new-instance v0, Lcom/com2us/hub/activity/am;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/am;-><init>(Lcom/com2us/hub/activity/ActivityFriends;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriends;->runOnUiThread(Ljava/lang/Runnable;)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v1

    new-instance v2, Lcom/com2us/hub/activity/an;

    invoke-direct {v2, p0, v0}, Lcom/com2us/hub/activity/an;-><init>(Lcom/com2us/hub/activity/ActivityFriends;Lcom/com2us/hub/api/resource/CurrentUser;)V

    invoke-virtual {v1, v2}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendRequestList(Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestList;)V

    return-void
.end method

.method static synthetic b(Lcom/com2us/hub/activity/ActivityFriends;)V
    .locals 0

    invoke-direct {p0}, Lcom/com2us/hub/activity/ActivityFriends;->d()V

    return-void
.end method

.method static synthetic c(Lcom/com2us/hub/activity/ActivityFriends;)Landroid/widget/ListView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->a:Landroid/widget/ListView;

    return-object v0
.end method

.method static synthetic c(Lcom/com2us/hub/activity/ActivityFriends;)Lcom/com2us/hub/api/ui/ViewChanger;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->c:Lcom/com2us/hub/api/ui/ViewChanger;

    return-object v0
.end method

.method private c()V
    .locals 10

    const/4 v9, 0x3

    const/4 v8, 0x2

    const/4 v7, 0x1

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->a:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->b:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v2

    iget v2, v2, Lcom/com2us/hub/api/resource/FriendsManager;->game_friends_count:I

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v0

    iget v3, v0, Lcom/com2us/hub/api/resource/FriendsManager;->other_friends_count:I

    const-string v0, "mj"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "refreshListViewForFriendsTab : "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "mj"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "hub_lv_friend_game_adapter.getCount() : "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_game_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v5}, Lcom/com2us/hub/activity/FriendListViewAdapter;->getCount()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "mj"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "hub_lv_friend_other_adapter.getCount() : "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_other_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v5}, Lcom/com2us/hub/activity/FriendListViewAdapter;->getCount()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    move v0, v1

    :goto_0
    iget-object v4, p0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_game_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v4}, Lcom/com2us/hub/activity/FriendListViewAdapter;->getCount()I

    move-result v4

    if-lt v0, v4, :cond_0

    move v0, v1

    :goto_1
    iget-object v4, p0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_other_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v4}, Lcom/com2us/hub/activity/FriendListViewAdapter;->getCount()I

    move-result v4

    if-lt v0, v4, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_game_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/FriendListViewAdapter;->notifyDataSetChanged()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_other_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/FriendListViewAdapter;->notifyDataSetChanged()V

    if-nez v2, :cond_2

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->b:Lcom/com2us/hub/api/ui/ViewChanger;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    :goto_2
    if-nez v3, :cond_4

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->c:Lcom/com2us/hub/api/ui/ViewChanger;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    :goto_3
    return-void

    :cond_0
    iget-object v4, p0, Lcom/com2us/hub/activity/ActivityFriends;->a:Landroid/widget/ListView;

    invoke-virtual {v4}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    iget v5, v4, Landroid/view/ViewGroup$LayoutParams;->height:I

    sget v6, Lcom/com2us/hub/activity/ActivityFriends;->a:I

    add-int/2addr v5, v6

    iput v5, v4, Landroid/view/ViewGroup$LayoutParams;->height:I

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    iget-object v4, p0, Lcom/com2us/hub/activity/ActivityFriends;->b:Landroid/widget/ListView;

    invoke-virtual {v4}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    iget v5, v4, Landroid/view/ViewGroup$LayoutParams;->height:I

    sget v6, Lcom/com2us/hub/activity/ActivityFriends;->a:I

    add-int/2addr v5, v6

    iput v5, v4, Landroid/view/ViewGroup$LayoutParams;->height:I

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    if-gt v2, v9, :cond_3

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->b:Lcom/com2us/hub/api/ui/ViewChanger;

    invoke-virtual {v0, v7}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    goto :goto_2

    :cond_3
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->b:Lcom/com2us/hub/api/ui/ViewChanger;

    invoke-virtual {v0, v8}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    goto :goto_2

    :cond_4
    if-gt v3, v9, :cond_5

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->c:Lcom/com2us/hub/api/ui/ViewChanger;

    invoke-virtual {v0, v7}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    goto :goto_3

    :cond_5
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->c:Lcom/com2us/hub/api/ui/ViewChanger;

    invoke-virtual {v0, v8}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    goto :goto_3
.end method

.method static synthetic c(Lcom/com2us/hub/activity/ActivityFriends;)V
    .locals 0

    invoke-direct {p0}, Lcom/com2us/hub/activity/ActivityFriends;->b()V

    return-void
.end method

.method static synthetic d(Lcom/com2us/hub/activity/ActivityFriends;)Landroid/widget/ListView;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->b:Landroid/widget/ListView;

    return-object v0
.end method

.method static synthetic d(Lcom/com2us/hub/activity/ActivityFriends;)Lcom/com2us/hub/api/ui/ViewChanger;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->d:Lcom/com2us/hub/api/ui/ViewChanger;

    return-object v0
.end method

.method private d()V
    .locals 6

    const/4 v5, 0x1

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->c:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->d:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    move v0, v1

    :goto_0
    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_request_to_me_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v2}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getCount()I

    move-result v2

    if-lt v0, v2, :cond_0

    move v0, v1

    :goto_1
    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_request_to_you_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v2}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getCount()I

    move-result v2

    if-lt v0, v2, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_request_to_me_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->notifyDataSetChanged()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_request_to_you_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->notifyDataSetChanged()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_request_to_me_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getCount()I

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->d:Lcom/com2us/hub/api/ui/ViewChanger;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    :goto_2
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_request_to_you_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->getCount()I

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->e:Lcom/com2us/hub/api/ui/ViewChanger;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    :goto_3
    return-void

    :cond_0
    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityFriends;->c:Landroid/widget/ListView;

    invoke-virtual {v2}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget v3, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    sget v4, Lcom/com2us/hub/activity/ActivityFriends;->a:I

    add-int/2addr v3, v4

    iput v3, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityFriends;->d:Landroid/widget/ListView;

    invoke-virtual {v2}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget v3, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    sget v4, Lcom/com2us/hub/activity/ActivityFriends;->a:I

    add-int/2addr v3, v4

    iput v3, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->d:Lcom/com2us/hub/api/ui/ViewChanger;

    invoke-virtual {v0, v5}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    goto :goto_2

    :cond_3
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->e:Lcom/com2us/hub/api/ui/ViewChanger;

    invoke-virtual {v0, v5}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    goto :goto_3
.end method

.method static synthetic e(Lcom/com2us/hub/activity/ActivityFriends;)Lcom/com2us/hub/api/ui/ViewChanger;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->e:Lcom/com2us/hub/api/ui/ViewChanger;

    return-object v0
.end method


# virtual methods
.method a(IILandroid/content/Intent;)V
    .locals 0

    return-void
.end method

.method public clickAcceptToMe(Landroid/view/View;)V
    .locals 4

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    new-instance v2, Lcom/com2us/hub/activity/M;

    invoke-direct {v2, p0, v0}, Lcom/com2us/hub/activity/M;-><init>(Lcom/com2us/hub/activity/ActivityFriends;Ljava/lang/Integer;)V

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityFriends;->runOnUiThread(Ljava/lang/Runnable;)V

    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/com2us/hub/activity/N;

    invoke-direct {v3, p0, v0, v1}, Lcom/com2us/hub/activity/N;-><init>(Lcom/com2us/hub/activity/ActivityFriends;Ljava/lang/Integer;Lcom/com2us/hub/api/resource/CurrentUser;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public clickAcceptToYou(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public clickCancelToMe(Landroid/view/View;)V
    .locals 4

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    new-instance v2, Lcom/com2us/hub/activity/V;

    invoke-direct {v2, p0, v0}, Lcom/com2us/hub/activity/V;-><init>(Lcom/com2us/hub/activity/ActivityFriends;Ljava/lang/Integer;)V

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityFriends;->runOnUiThread(Ljava/lang/Runnable;)V

    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/com2us/hub/activity/W;

    invoke-direct {v3, p0, v0, v1}, Lcom/com2us/hub/activity/W;-><init>(Lcom/com2us/hub/activity/ActivityFriends;Ljava/lang/Integer;Lcom/com2us/hub/api/resource/CurrentUser;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public clickCancelToYou(Landroid/view/View;)V
    .locals 4

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    new-instance v2, Lcom/com2us/hub/activity/ae;

    invoke-direct {v2, p0, v0}, Lcom/com2us/hub/activity/ae;-><init>(Lcom/com2us/hub/activity/ActivityFriends;Ljava/lang/Integer;)V

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityFriends;->runOnUiThread(Ljava/lang/Runnable;)V

    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/com2us/hub/activity/ag;

    invoke-direct {v3, p0, v0, v1}, Lcom/com2us/hub/activity/ag;-><init>(Lcom/com2us/hub/activity/ActivityFriends;Ljava/lang/Integer;Lcom/com2us/hub/api/resource/CurrentUser;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public clickDenyToMe(Landroid/view/View;)V
    .locals 4

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    new-instance v2, Lcom/com2us/hub/activity/av;

    invoke-direct {v2, p0, v0}, Lcom/com2us/hub/activity/av;-><init>(Lcom/com2us/hub/activity/ActivityFriends;Ljava/lang/Integer;)V

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityFriends;->runOnUiThread(Ljava/lang/Runnable;)V

    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/com2us/hub/activity/J;

    invoke-direct {v3, p0, v0, v1}, Lcom/com2us/hub/activity/J;-><init>(Lcom/com2us/hub/activity/ActivityFriends;Ljava/lang/Integer;Lcom/com2us/hub/api/resource/CurrentUser;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public clickDenyToYou(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public clickFindFriends(Landroid/view/View;)V
    .locals 1

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getMainActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/api/ui/Dashboard;->startSearchFriendsPage(Landroid/app/Activity;)Z

    return-void
.end method

.method public clickMoreFriendGame(Landroid/view/View;)V
    .locals 2

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/com2us/hub/activity/ActivityFriendsGameOfMine;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriends;->getParent()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public clickMoreFriendOther(Landroid/view/View;)V
    .locals 2

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/com2us/hub/activity/ActivityFriendsOtherOfMine;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriends;->getParent()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public clickRequestToMe(Landroid/view/View;)V
    .locals 4

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    new-instance v2, Lcom/com2us/hub/activity/Q;

    invoke-direct {v2, p0, v0}, Lcom/com2us/hub/activity/Q;-><init>(Lcom/com2us/hub/activity/ActivityFriends;Ljava/lang/Integer;)V

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityFriends;->runOnUiThread(Ljava/lang/Runnable;)V

    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/com2us/hub/activity/R;

    invoke-direct {v3, p0, v0, v1}, Lcom/com2us/hub/activity/R;-><init>(Lcom/com2us/hub/activity/ActivityFriends;Ljava/lang/Integer;Lcom/com2us/hub/api/resource/CurrentUser;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public clickRequestToYou(Landroid/view/View;)V
    .locals 4

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    new-instance v2, Lcom/com2us/hub/activity/Z;

    invoke-direct {v2, p0, v0}, Lcom/com2us/hub/activity/Z;-><init>(Lcom/com2us/hub/activity/ActivityFriends;Ljava/lang/Integer;)V

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivityFriends;->runOnUiThread(Ljava/lang/Runnable;)V

    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/com2us/hub/activity/aa;

    invoke-direct {v3, p0, v0, v1}, Lcom/com2us/hub/activity/aa;-><init>(Lcom/com2us/hub/activity/ActivityFriends;Ljava/lang/Integer;Lcom/com2us/hub/api/resource/CurrentUser;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public close(Landroid/view/View;)V
    .locals 0

    invoke-static {}, Lcom/com2us/hub/api/ui/Dashboard;->close()Z

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    invoke-super {p0, p1, p2, p3}, Lcom/com2us/hub/activity/HubActivity;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method public onBackPressed()V
    .locals 3

    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriends;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriends;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriends;->getParent()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getParent()Landroid/app/Activity;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/TabController;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/TabController;->closeHub()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6

    const/4 v5, 0x3

    const/4 v2, 0x1

    const-string v0, "R.style.HubTheme"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriends;->setTheme(I)V

    invoke-super {p0, p1}, Lcom/com2us/hub/activity/HubActivity;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "R.layout.hub_activity_friends"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriends;->setContentView(I)V

    const/high16 v0, 0x42500000    # 52.0f

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriends;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    invoke-static {v2, v0, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    float-to-int v0, v0

    add-int/lit8 v0, v0, 0x3

    sput v0, Lcom/com2us/hub/activity/ActivityFriends;->a:I

    const-string v0, "R.id.hub_lv_friend_game"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriends;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->a:Landroid/widget/ListView;

    const-string v0, "R.id.hub_lv_friend_other"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriends;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->b:Landroid/widget/ListView;

    const-string v0, "R.id.hub_lv_friend_request_to_me"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriends;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->c:Landroid/widget/ListView;

    const-string v0, "R.id.hub_lv_friend_request_to_you"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriends;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->d:Landroid/widget/ListView;

    const-string v0, "R.id.navigationTitle"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriends;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->a:Landroid/widget/TextView;

    const-string v0, "R.id.hub_status_bar_gamename"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriends;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->b:Landroid/widget/TextView;

    const-string v0, "R.id.hub_friendtype_flipper"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriends;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/ui/ViewChanger;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    const-string v0, "R.id.vf_more_friend_game"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriends;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/ui/ViewChanger;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->b:Lcom/com2us/hub/api/ui/ViewChanger;

    const-string v0, "R.id.vf_more_friend_other"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriends;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/ui/ViewChanger;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->c:Lcom/com2us/hub/api/ui/ViewChanger;

    const-string v0, "R.id.vf_friend_request_to_me_no_list"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriends;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/ui/ViewChanger;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->d:Lcom/com2us/hub/api/ui/ViewChanger;

    const-string v0, "R.id.vf_friend_request_to_you_no_list"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriends;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/ui/ViewChanger;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->e:Lcom/com2us/hub/api/ui/ViewChanger;

    const-string v0, "R.id.hub_btn_search_friends"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriends;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->a:Landroid/widget/ImageButton;

    const-string v0, "R.id.segment_friendtype"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriends;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioGroup;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->a:Landroid/widget/RadioGroup;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->a:Landroid/widget/RadioGroup;

    const-string v1, "R.id.hub_friend_1"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/RadioGroup;->check(I)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->a:Landroid/widget/RadioGroup;

    new-instance v1, Lcom/com2us/hub/activity/G;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/G;-><init>(Lcom/com2us/hub/activity/ActivityFriends;)V

    invoke-virtual {v0, v1}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->b:Landroid/widget/TextView;

    const-string v1, "R.string.HUB_FRIENDS_STATUS_BAR_1"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    const-string v4, "R.string.HUB_FRIENDS_STATUS_BAR_1_FOR_NULL"

    invoke-static {v4}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {p0, v4}, Lcom/com2us/hub/activity/ActivityFriends;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-virtual {p0, v1, v2}, Lcom/com2us/hub/activity/ActivityFriends;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v0, Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/FriendListViewAdapter;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_game_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    new-instance v0, Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/FriendListViewAdapter;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_other_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_game_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v0, v5}, Lcom/com2us/hub/activity/FriendListViewAdapter;->setMaxCount(I)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_other_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v0, v5}, Lcom/com2us/hub/activity/FriendListViewAdapter;->setMaxCount(I)V

    new-instance v0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    sget v1, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_DENY_ACCEPT:I

    const-string v2, "R.layout.hub_item_friend_request_to_me_cell"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v0, p0, v1, v2}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;-><init>(Landroid/app/Activity;II)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_request_to_me_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    new-instance v0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    sget v1, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_CANCEL:I

    const-string v2, "R.layout.hub_item_friend_request_to_you_cell"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v0, p0, v1, v2}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;-><init>(Landroid/app/Activity;II)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_request_to_you_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->a:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_game_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->b:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_other_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->c:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_request_to_me_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->d:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_request_to_you_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->a:Landroid/widget/ListView;

    new-instance v1, Lcom/com2us/hub/activity/af;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/af;-><init>(Lcom/com2us/hub/activity/ActivityFriends;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->b:Landroid/widget/ListView;

    new-instance v1, Lcom/com2us/hub/activity/ap;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/ap;-><init>(Lcom/com2us/hub/activity/ActivityFriends;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->c:Landroid/widget/ListView;

    new-instance v1, Lcom/com2us/hub/activity/aq;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/aq;-><init>(Lcom/com2us/hub/activity/ActivityFriends;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->d:Landroid/widget/ListView;

    new-instance v1, Lcom/com2us/hub/activity/ar;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/ar;-><init>(Lcom/com2us/hub/activity/ActivityFriends;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriends;->a:Landroid/widget/TextView;

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriends;->a:Lcom/com2us/hub/api/ui/ViewChanger;

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriends;->b:Lcom/com2us/hub/api/ui/ViewChanger;

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriends;->c:Lcom/com2us/hub/api/ui/ViewChanger;

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriends;->d:Lcom/com2us/hub/api/ui/ViewChanger;

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriends;->e:Lcom/com2us/hub/api/ui/ViewChanger;

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriends;->a:Landroid/widget/ImageButton;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->a:Landroid/widget/RadioGroup;

    invoke-virtual {v0, v1}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriends;->a:Landroid/widget/RadioGroup;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->a:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->b:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->c:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->d:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->a:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->b:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->c:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->d:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriends;->a:Landroid/widget/ListView;

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriends;->b:Landroid/widget/ListView;

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriends;->c:Landroid/widget/ListView;

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriends;->d:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_game_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/FriendListViewAdapter;->destroy()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_other_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/FriendListViewAdapter;->destroy()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_request_to_me_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->destroy()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_request_to_you_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->destroy()V

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_game_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_other_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_request_to_me_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    iput-object v1, p0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_request_to_you_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriends;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/util/Util;->recursiveRecycle(Landroid/view/View;)V

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onDestroy()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 3

    const-string v0, "mj"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ActivityFriends keyCode : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x4

    if-ne p1, v0, :cond_1

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivityFriends;->onBackPressed()V

    :cond_0
    :goto_0
    const/4 v0, 0x1

    return v0

    :cond_1
    const/16 v0, 0x54

    if-ne p1, v0, :cond_0

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getMainActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/api/ui/Dashboard;->startSearchFriendsPage(Landroid/app/Activity;)Z

    goto :goto_0
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 3

    invoke-super {p0, p1}, Lcom/com2us/hub/activity/HubActivity;->onNewIntent(Landroid/content/Intent;)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_game_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfGame()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/FriendListViewAdapter;->set(Ljava/util/ArrayList;)V

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_other_adapter:Lcom/com2us/hub/activity/FriendListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfOther()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/FriendListViewAdapter;->set(Ljava/util/ArrayList;)V

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_request_to_me_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfRequestToMe()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->set(Ljava/util/ArrayList;)V

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivityFriends;->hub_lv_friend_request_to_you_adapter:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfRequestToYou()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->set(Ljava/util/ArrayList;)V

    return-void
.end method

.method protected onResume()V
    .locals 3

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onResume()V

    sget-boolean v0, Lcom/com2us/hub/activity/ActivityFriends;->isInitInUserLoggin:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivityFriends;->a:Landroid/widget/RadioGroup;

    const-string v1, "R.id.hub_friend_1"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/RadioGroup;->check(I)V

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/com2us/hub/activity/ActivityFriends;->isInitInUserLoggin:Z

    const-string v0, "mj"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onResume Radio id is "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityFriends;->a:Landroid/widget/RadioGroup;

    invoke-virtual {v2}, Landroid/widget/RadioGroup;->getCheckedRadioButtonId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->isUserLoggedIn()Z

    move-result v0

    if-nez v0, :cond_2

    new-instance v0, Lcom/com2us/hub/activity/at;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/at;-><init>(Lcom/com2us/hub/activity/ActivityFriends;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriends;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void

    :cond_2
    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->isUserLoggedIn()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Lcom/com2us/hub/activity/au;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/au;-><init>(Lcom/com2us/hub/activity/ActivityFriends;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriends;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method protected onStart()V
    .locals 1

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onStart()V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->isUserLoggedIn()Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    new-instance v0, Lcom/com2us/hub/activity/as;

    invoke-direct {v0, p0}, Lcom/com2us/hub/activity/as;-><init>(Lcom/com2us/hub/activity/ActivityFriends;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivityFriends;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method protected onStop()V
    .locals 3

    invoke-super {p0}, Lcom/com2us/hub/activity/HubActivity;->onStop()V

    const-string v0, "mj"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onStop Radio id is "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/com2us/hub/activity/ActivityFriends;->a:Landroid/widget/RadioGroup;

    invoke-virtual {v2}, Landroid/widget/RadioGroup;->getCheckedRadioButtonId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
