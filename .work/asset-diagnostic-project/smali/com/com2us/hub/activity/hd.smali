.class Lcom/com2us/hub/activity/hd;
.super Lcom/com2us/hub/activity/HubCallbackListener;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/com2us/hub/activity/HubCallbackListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onCallback(Ljava/lang/Runnable;)V
    .locals 2

    :try_start_0
    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    const-string v1, "R.id.glsurfaceview"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/opengl/GLSurfaceView;

    invoke-virtual {v0, p1}, Landroid/opengl/GLSurfaceView;->queueEvent(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_2

    :goto_0
    return-void

    :catch_0
    move-exception v0

    :try_start_1
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_1
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    goto :goto_0

    :catch_2
    move-exception v0

    goto :goto_0

    :catch_3
    move-exception v0

    goto :goto_0
.end method
