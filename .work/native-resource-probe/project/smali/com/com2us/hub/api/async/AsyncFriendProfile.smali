.class public Lcom/com2us/hub/api/async/AsyncFriendProfile;
.super Ljava/lang/Object;


# instance fields
.field private a:Landroid/content/Context;

.field private a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendProfile;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendProfile;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/com2us/hub/api/async/AsyncFriendProfile;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/com2us/hub/api/async/AsyncFriendProfile;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendProfile;

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/api/async/AsyncFriendProfile;)Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/async/AsyncFriendProfile;->a:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/api/async/AsyncFriendProfile;)Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendProfile;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/async/AsyncFriendProfile;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendProfile;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/api/async/AsyncFriendProfile;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/async/AsyncFriendProfile;->a:Landroid/content/Context;

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/api/async/AsyncFriendProfile;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendProfile;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/async/AsyncFriendProfile;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendProfile;

    return-void
.end method


# virtual methods
.method public request(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;II)V
    .locals 7

    new-instance v6, Ljava/lang/Thread;

    new-instance v0, Lcom/com2us/hub/api/async/h;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/com2us/hub/api/async/h;-><init>(Lcom/com2us/hub/api/async/AsyncFriendProfile;Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;II)V

    invoke-direct {v6, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v6}, Ljava/lang/Thread;->start()V

    return-void
.end method
