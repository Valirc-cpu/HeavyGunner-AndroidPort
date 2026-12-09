.class Lcom/com2us/hub/activity/ib;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/com2us/hub/api/ui/Dashboard;->startSearchFriendsPage(Landroid/app/Activity;)Z

    return-void
.end method
