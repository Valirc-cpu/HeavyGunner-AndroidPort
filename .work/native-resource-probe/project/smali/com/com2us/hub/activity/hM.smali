.class Lcom/com2us/hub/activity/hM;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:I


# direct methods
.method constructor <init>(I)V
    .locals 0

    iput p1, p0, Lcom/com2us/hub/activity/hM;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget v0, p0, Lcom/com2us/hub/activity/hM;->a:I

    if-nez v0, :cond_0

    sget-object v0, Lcom/com2us/hub/api/CSHubType$IconPositionType;->HubIconPositionType_TopLeft:Lcom/com2us/hub/api/CSHubType$IconPositionType;

    invoke-static {v0}, Lcom/com2us/hub/api/ui/Dashboard;->showHubIcon(Lcom/com2us/hub/api/CSHubType$IconPositionType;)Z

    :goto_0
    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "com2ushubbutton"

    const-string v2, "id"

    sget-object v3, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    sget-object v1, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    invoke-virtual {v1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    return-void

    :cond_0
    iget v0, p0, Lcom/com2us/hub/activity/hM;->a:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    sget-object v0, Lcom/com2us/hub/api/CSHubType$IconPositionType;->HubIconPositionType_TopRight:Lcom/com2us/hub/api/CSHubType$IconPositionType;

    invoke-static {v0}, Lcom/com2us/hub/api/ui/Dashboard;->showHubIcon(Lcom/com2us/hub/api/CSHubType$IconPositionType;)Z

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/com2us/hub/activity/hM;->a:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    sget-object v0, Lcom/com2us/hub/api/CSHubType$IconPositionType;->HubIconPositionType_BottomLeft:Lcom/com2us/hub/api/CSHubType$IconPositionType;

    invoke-static {v0}, Lcom/com2us/hub/api/ui/Dashboard;->showHubIcon(Lcom/com2us/hub/api/CSHubType$IconPositionType;)Z

    goto :goto_0

    :cond_2
    iget v0, p0, Lcom/com2us/hub/activity/hM;->a:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_3

    sget-object v0, Lcom/com2us/hub/api/CSHubType$IconPositionType;->HubIconPositionType_BottomRight:Lcom/com2us/hub/api/CSHubType$IconPositionType;

    invoke-static {v0}, Lcom/com2us/hub/api/ui/Dashboard;->showHubIcon(Lcom/com2us/hub/api/CSHubType$IconPositionType;)Z

    goto :goto_0

    :cond_3
    sget-object v0, Lcom/com2us/hub/api/CSHubType$IconPositionType;->HubIconPositionType_TopRight:Lcom/com2us/hub/api/CSHubType$IconPositionType;

    invoke-static {v0}, Lcom/com2us/hub/api/ui/Dashboard;->showHubIcon(Lcom/com2us/hub/api/CSHubType$IconPositionType;)Z

    goto :goto_0
.end method
