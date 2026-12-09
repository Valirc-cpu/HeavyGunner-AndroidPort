.class Lcom/com2us/hub/activity/bB;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/bA;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/bA;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/bB;->a:Lcom/com2us/hub/activity/bA;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/bB;)Lcom/com2us/hub/activity/bA;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/bB;->a:Lcom/com2us/hub/activity/bA;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/bB;->a:Lcom/com2us/hub/activity/bA;

    invoke-static {v0}, Lcom/com2us/hub/activity/bA;->a(Lcom/com2us/hub/activity/bA;)Lcom/com2us/hub/activity/ActivityFriendsInfoGame;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/bC;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/bC;-><init>(Lcom/com2us/hub/activity/bB;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoGame;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
