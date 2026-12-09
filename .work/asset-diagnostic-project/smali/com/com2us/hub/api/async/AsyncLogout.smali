.class public Lcom/com2us/hub/api/async/AsyncLogout;
.super Ljava/lang/Object;


# instance fields
.field a:Landroid/content/Context;

.field a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateLogout;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateLogout;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/com2us/hub/api/async/AsyncLogout;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/com2us/hub/api/async/AsyncLogout;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateLogout;

    return-void
.end method


# virtual methods
.method public request()V
    .locals 2

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/com2us/hub/api/async/s;

    invoke-direct {v1, p0}, Lcom/com2us/hub/api/async/s;-><init>(Lcom/com2us/hub/api/async/AsyncLogout;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
