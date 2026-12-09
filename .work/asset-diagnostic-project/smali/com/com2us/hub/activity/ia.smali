.class Lcom/com2us/hub/activity/ia;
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

    const/4 v0, 0x2

    invoke-static {v0}, Lcom/com2us/hub/api/ui/Dashboard;->open(I)Z

    return-void
.end method
