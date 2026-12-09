.class Lcom/com2us/game/MainActivity$5;
.super Ljava/lang/Thread;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/game/MainActivity;->onResume()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/game/MainActivity;


# direct methods
.method constructor <init>(Lcom/com2us/game/MainActivity;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/game/MainActivity$5;->this$0:Lcom/com2us/game/MainActivity;

    .line 782
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .prologue
    const/4 v3, 0x3

    const/4 v4, 0x0

    .line 785
    const-wide/16 v1, 0x1c2

    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 789
    :goto_0
    iget-object v1, p0, Lcom/com2us/game/MainActivity$5;->this$0:Lcom/com2us/game/MainActivity;

    iget-object v2, p0, Lcom/com2us/game/MainActivity$5;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$0(Lcom/com2us/game/MainActivity;)Landroid/media/AudioManager;

    move-result-object v2

    .line 790
    invoke-virtual {v2, v3}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v2

    .line 789
    invoke-static {v1, v2}, Lcom/com2us/game/MainActivity;->access$5(Lcom/com2us/game/MainActivity;I)V

    .line 791
    iget-object v1, p0, Lcom/com2us/game/MainActivity$5;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$0(Lcom/com2us/game/MainActivity;)Landroid/media/AudioManager;

    move-result-object v1

    .line 792
    iget-object v2, p0, Lcom/com2us/game/MainActivity$5;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$6(Lcom/com2us/game/MainActivity;)I

    move-result v2

    .line 791
    invoke-virtual {v1, v3, v2, v4}, Landroid/media/AudioManager;->setStreamVolume(III)V

    .line 793
    iget-object v1, p0, Lcom/com2us/game/MainActivity$5;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v1}, Lcom/com2us/game/MainActivity;->access$3(Lcom/com2us/game/MainActivity;)Landroid/hardware/SensorManager;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/game/MainActivity$5;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$4(Lcom/com2us/game/MainActivity;)Lcom/com2us/wrapper/GyroManager;

    move-result-object v2

    .line 794
    iget-object v3, p0, Lcom/com2us/game/MainActivity$5;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v3}, Lcom/com2us/game/MainActivity;->access$7(Lcom/com2us/game/MainActivity;)Landroid/hardware/Sensor;

    move-result-object v3

    .line 793
    invoke-virtual {v1, v2, v3, v4}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 796
    return-void

    .line 786
    :catch_0
    move-exception v0

    .line 787
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method
