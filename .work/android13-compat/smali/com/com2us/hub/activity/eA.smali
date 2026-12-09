.class Lcom/com2us/hub/activity/eA;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityMyInfoEx;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityMyInfoEx;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/eA;->a:Lcom/com2us/hub/activity/ActivityMyInfoEx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/eA;->a:Lcom/com2us/hub/activity/ActivityMyInfoEx;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a(Lcom/com2us/hub/activity/ActivityMyInfoEx;)Lcom/com2us/hub/api/ui/ViewPagerGuide;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/ui/ViewPagerGuide;->startAnimation()V

    return-void
.end method
