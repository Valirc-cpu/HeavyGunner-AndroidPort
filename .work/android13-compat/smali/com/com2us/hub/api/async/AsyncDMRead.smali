.class public Lcom/com2us/hub/api/async/AsyncDMRead;
.super Ljava/lang/Object;


# instance fields
.field private a:Landroid/content/Context;

.field a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateDMRead;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateDMRead;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/com2us/hub/api/async/AsyncDMRead;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/com2us/hub/api/async/AsyncDMRead;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateDMRead;

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/api/async/AsyncDMRead;)Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/async/AsyncDMRead;->a:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/api/async/AsyncDMRead;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/async/AsyncDMRead;->a:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public request(Lcom/com2us/hub/api/resource/CurrentUser;ZLcom/com2us/hub/api/CSHubType$HubDMReadReadTargetType;Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;Ljava/lang/String;)V
    .locals 8

    new-instance v7, Ljava/lang/Thread;

    new-instance v0, Lcom/com2us/hub/api/async/d;

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/com2us/hub/api/async/d;-><init>(Lcom/com2us/hub/api/async/AsyncDMRead;Lcom/com2us/hub/api/resource/CurrentUser;ZLcom/com2us/hub/api/CSHubType$HubDMReadReadTargetType;Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;Ljava/lang/String;)V

    invoke-direct {v7, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v7}, Ljava/lang/Thread;->start()V

    return-void
.end method
