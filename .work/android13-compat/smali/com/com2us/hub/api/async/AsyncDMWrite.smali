.class public Lcom/com2us/hub/api/async/AsyncDMWrite;
.super Ljava/lang/Object;


# instance fields
.field private a:Landroid/content/Context;

.field a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateDMWrite;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateDMWrite;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/com2us/hub/api/async/AsyncDMWrite;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/com2us/hub/api/async/AsyncDMWrite;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateDMWrite;

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/api/async/AsyncDMWrite;)Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/async/AsyncDMWrite;->a:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/api/async/AsyncDMWrite;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/async/AsyncDMWrite;->a:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public request(Lcom/com2us/hub/api/resource/CurrentUser;Lcom/com2us/hub/api/resource/dm/DirectMessage;Z)V
    .locals 2

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/com2us/hub/api/async/f;

    invoke-direct {v1, p0, p1, p3, p2}, Lcom/com2us/hub/api/async/f;-><init>(Lcom/com2us/hub/api/async/AsyncDMWrite;Lcom/com2us/hub/api/resource/CurrentUser;ZLcom/com2us/hub/api/resource/dm/DirectMessage;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
