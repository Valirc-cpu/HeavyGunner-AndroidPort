.class public Lcom/com2us/hub/api/async/AsyncFriendRequest;
.super Ljava/lang/Object;


# instance fields
.field private a:Landroid/content/Context;

.field private a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequest;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequest;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/com2us/hub/api/async/AsyncFriendRequest;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/com2us/hub/api/async/AsyncFriendRequest;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequest;

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/api/async/AsyncFriendRequest;)Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/async/AsyncFriendRequest;->a:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/api/async/AsyncFriendRequest;)Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequest;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/async/AsyncFriendRequest;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequest;

    return-object v0
.end method


# virtual methods
.method public request(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;->Invite:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    invoke-virtual {p0, p1, p2, v0}, Lcom/com2us/hub/api/async/AsyncFriendRequest;->request(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;)V

    return-void
.end method

.method public request(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;)V
    .locals 2

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/com2us/hub/api/async/i;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/com2us/hub/api/async/i;-><init>(Lcom/com2us/hub/api/async/AsyncFriendRequest;Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
