.class public Lcom/com2us/hub/api/async/AsyncDMReadConfirm;
.super Ljava/lang/Object;


# instance fields
.field private a:Landroid/content/Context;

.field a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateDMReadConfirm;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateDMReadConfirm;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/com2us/hub/api/async/AsyncDMReadConfirm;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/com2us/hub/api/async/AsyncDMReadConfirm;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateDMReadConfirm;

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/api/async/AsyncDMReadConfirm;)Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/async/AsyncDMReadConfirm;->a:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/api/async/AsyncDMReadConfirm;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/async/AsyncDMReadConfirm;->a:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public request(Lcom/com2us/hub/api/resource/CurrentUser;[Ljava/lang/String;Lcom/com2us/hub/rosemary/RosemaryType$ConfirmType;)V
    .locals 2

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/com2us/hub/api/async/e;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/com2us/hub/api/async/e;-><init>(Lcom/com2us/hub/api/async/AsyncDMReadConfirm;Lcom/com2us/hub/api/resource/CurrentUser;[Ljava/lang/String;Lcom/com2us/hub/rosemary/RosemaryType$ConfirmType;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
