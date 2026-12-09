.class public Lcom/com2us/hub/api/async/AsyncVerifyUserIDPasswd;
.super Ljava/lang/Object;


# instance fields
.field private a:Landroid/content/Context;

.field private a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateVerifyUserIDPasswd;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateVerifyUserIDPasswd;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/com2us/hub/api/async/AsyncVerifyUserIDPasswd;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/com2us/hub/api/async/AsyncVerifyUserIDPasswd;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateVerifyUserIDPasswd;

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/api/async/AsyncVerifyUserIDPasswd;)Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateVerifyUserIDPasswd;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/async/AsyncVerifyUserIDPasswd;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateVerifyUserIDPasswd;

    return-object v0
.end method


# virtual methods
.method public request(Ljava/lang/String;)V
    .locals 2

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/com2us/hub/api/async/w;

    invoke-direct {v1, p0, p1}, Lcom/com2us/hub/api/async/w;-><init>(Lcom/com2us/hub/api/async/AsyncVerifyUserIDPasswd;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
