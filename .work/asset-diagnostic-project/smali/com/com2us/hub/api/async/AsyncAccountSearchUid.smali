.class public Lcom/com2us/hub/api/async/AsyncAccountSearchUid;
.super Ljava/lang/Object;


# instance fields
.field a:Landroid/content/Context;

.field a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateAccountSearchUid;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateAccountSearchUid;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/com2us/hub/api/async/AsyncAccountSearchUid;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/com2us/hub/api/async/AsyncAccountSearchUid;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateAccountSearchUid;

    return-void
.end method


# virtual methods
.method public request(Lcom/com2us/hub/api/resource/CurrentUser;[Ljava/lang/String;)V
    .locals 2

    if-eqz p2, :cond_0

    array-length v0, p2

    if-nez v0, :cond_1

    :cond_0
    const-string v0, "Second argument(uids) must not be empty or null \u200b\u200bin the array"

    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/com2us/hub/api/async/b;

    invoke-direct {v1, p0, p2}, Lcom/com2us/hub/api/async/b;-><init>(Lcom/com2us/hub/api/async/AsyncAccountSearchUid;[Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
