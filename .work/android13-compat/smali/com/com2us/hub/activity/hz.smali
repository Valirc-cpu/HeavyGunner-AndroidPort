.class Lcom/com2us/hub/activity/hz;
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
    .locals 2

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    const-string v1, "R.id.com2ushubbutton"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/com2us/hub/api/ui/Dashboard;->attachHubIcon(Landroid/widget/ImageButton;)Z

    new-instance v1, Lcom/com2us/hub/activity/hA;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/hA;-><init>(Lcom/com2us/hub/activity/hz;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method
