.class public Lcom/com2us/hub/activity/ActivitySearchFriendsHub;
.super Landroid/app/Activity;


# static fields
.field private static a:I


# instance fields
.field a:Landroid/widget/EditText;

.field a:Landroid/widget/ListView;

.field private a:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x4c

    sput v0, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->a:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/ActivitySearchFriendsHub;)Lcom/com2us/hub/activity/FriendRequestListViewAdapter;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->a:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    return-object v0
.end method


# virtual methods
.method public clickAcceptToYou(Landroid/view/View;)V
    .locals 4

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    new-instance v2, Lcom/com2us/hub/activity/gp;

    invoke-direct {v2, p0, v0}, Lcom/com2us/hub/activity/gp;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsHub;Ljava/lang/Integer;)V

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->runOnUiThread(Ljava/lang/Runnable;)V

    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/com2us/hub/activity/gq;

    invoke-direct {v3, p0, v0, v1}, Lcom/com2us/hub/activity/gq;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsHub;Ljava/lang/Integer;Lcom/com2us/hub/api/resource/CurrentUser;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public clickCancelToYou(Landroid/view/View;)V
    .locals 4

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    const-string v1, "mj"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "clickCancelToYou : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    new-instance v2, Lcom/com2us/hub/activity/gG;

    invoke-direct {v2, p0, v0}, Lcom/com2us/hub/activity/gG;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsHub;Ljava/lang/Integer;)V

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->runOnUiThread(Ljava/lang/Runnable;)V

    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/com2us/hub/activity/gH;

    invoke-direct {v3, p0, v0, v1}, Lcom/com2us/hub/activity/gH;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsHub;Ljava/lang/Integer;Lcom/com2us/hub/api/resource/CurrentUser;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public clickDenyToYou(Landroid/view/View;)V
    .locals 4

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    new-instance v2, Lcom/com2us/hub/activity/gK;

    invoke-direct {v2, p0, v0}, Lcom/com2us/hub/activity/gK;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsHub;Ljava/lang/Integer;)V

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->runOnUiThread(Ljava/lang/Runnable;)V

    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/com2us/hub/activity/gm;

    invoke-direct {v3, p0, v0, v1}, Lcom/com2us/hub/activity/gm;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsHub;Ljava/lang/Integer;Lcom/com2us/hub/api/resource/CurrentUser;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public clickRequestToYou(Landroid/view/View;)V
    .locals 4

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    const-string v1, "mj"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "clickRequestToYou : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    new-instance v2, Lcom/com2us/hub/activity/gB;

    invoke-direct {v2, p0, v0}, Lcom/com2us/hub/activity/gB;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsHub;Ljava/lang/Integer;)V

    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->runOnUiThread(Ljava/lang/Runnable;)V

    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/com2us/hub/activity/gC;

    invoke-direct {v3, p0, v0, v1}, Lcom/com2us/hub/activity/gC;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsHub;Ljava/lang/Integer;Lcom/com2us/hub/api/resource/CurrentUser;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public clickSearch(Landroid/view/View;)V
    .locals 2

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/com2us/hub/activity/gv;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/gv;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsHub;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 4

    const-string v0, "R.style.HubTheme"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->setTheme(I)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 v0, 0x1

    const/high16 v1, 0x42500000    # 52.0f

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    invoke-static {v0, v1, v2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    float-to-int v0, v0

    add-int/lit8 v0, v0, 0x3

    sput v0, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->a:I

    const-string v0, "R.layout.hub_activity_search_friends_hub"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->setContentView(I)V

    const-string v0, "R.id.editText_search"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->a:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->a:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    const-string v0, "R.id.hub_lv_friend_request_to_you"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->a:Landroid/widget/ListView;

    new-instance v0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    sget v1, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_REQUEST:I

    const-string v2, "R.layout.hub_item_friend_request_to_you_cell"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v0, p0, v1, v2}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;-><init>(Landroid/app/Activity;II)V

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->a:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->a:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->a:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->a:Landroid/widget/ListView;

    new-instance v1, Lcom/com2us/hub/activity/gl;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/gl;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsHub;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    invoke-virtual {p0}, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/gt;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/gt;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsHub;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->a:Landroid/widget/EditText;

    new-instance v1, Lcom/com2us/hub/activity/gu;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/gu;-><init>(Lcom/com2us/hub/activity/ActivitySearchFriendsHub;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->a:Lcom/com2us/hub/activity/FriendRequestListViewAdapter;

    iget-object v0, v0, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->imageLoader:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-virtual {v0}, Lcom/com2us/hub/httpclient/ImageLoader;->destroy()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    return-void
.end method
