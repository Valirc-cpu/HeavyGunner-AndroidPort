.class Lcom/com2us/wrapper/AudioClip$onPreparedListener;
.super Ljava/lang/Object;
.source "AudioClip.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/wrapper/AudioClip;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "onPreparedListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/wrapper/AudioClip;


# direct methods
.method private constructor <init>(Lcom/com2us/wrapper/AudioClip;)V
    .locals 0

    .prologue
    .line 44
    iput-object p1, p0, Lcom/com2us/wrapper/AudioClip$onPreparedListener;->this$0:Lcom/com2us/wrapper/AudioClip;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/com2us/wrapper/AudioClip;Lcom/com2us/wrapper/AudioClip$onPreparedListener;)V
    .locals 0

    .prologue
    .line 44
    invoke-direct {p0, p1}, Lcom/com2us/wrapper/AudioClip$onPreparedListener;-><init>(Lcom/com2us/wrapper/AudioClip;)V

    return-void
.end method


# virtual methods
.method public onPrepared(Landroid/media/MediaPlayer;)V
    .locals 4
    .param p1, "mp"    # Landroid/media/MediaPlayer;

    .prologue
    .line 48
    iget-object v2, p0, Lcom/com2us/wrapper/AudioClip$onPreparedListener;->this$0:Lcom/com2us/wrapper/AudioClip;

    const/4 v3, 0x1

    invoke-static {v2, v3}, Lcom/com2us/wrapper/AudioClip;->access$0(Lcom/com2us/wrapper/AudioClip;Z)V

    .line 49
    :goto_0
    iget-object v2, p0, Lcom/com2us/wrapper/AudioClip$onPreparedListener;->this$0:Lcom/com2us/wrapper/AudioClip;

    invoke-static {v2}, Lcom/com2us/wrapper/AudioClip;->access$1(Lcom/com2us/wrapper/AudioClip;)Ljava/util/Vector;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Vector;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 64
    return-void

    .line 50
    :cond_0
    iget-object v2, p0, Lcom/com2us/wrapper/AudioClip$onPreparedListener;->this$0:Lcom/com2us/wrapper/AudioClip;

    invoke-static {v2}, Lcom/com2us/wrapper/AudioClip;->access$1(Lcom/com2us/wrapper/AudioClip;)Ljava/util/Vector;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/util/Vector;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/wrapper/AudioClip$SavedEvent;

    .line 51
    .local v0, "savedevent":Lcom/com2us/wrapper/AudioClip$SavedEvent;
    iget v1, v0, Lcom/com2us/wrapper/AudioClip$SavedEvent;->value:F

    .line 52
    .local v1, "value":F
    iget v2, v0, Lcom/com2us/wrapper/AudioClip$SavedEvent;->method:I

    packed-switch v2, :pswitch_data_0

    goto :goto_0

    .line 53
    :pswitch_0
    iget-object v2, p0, Lcom/com2us/wrapper/AudioClip$onPreparedListener;->this$0:Lcom/com2us/wrapper/AudioClip;

    invoke-virtual {v2}, Lcom/com2us/wrapper/AudioClip;->play()V

    goto :goto_0

    .line 54
    :pswitch_1
    iget-object v2, p0, Lcom/com2us/wrapper/AudioClip$onPreparedListener;->this$0:Lcom/com2us/wrapper/AudioClip;

    invoke-virtual {v2, v1}, Lcom/com2us/wrapper/AudioClip;->play(F)V

    goto :goto_0

    .line 55
    :pswitch_2
    iget-object v2, p0, Lcom/com2us/wrapper/AudioClip$onPreparedListener;->this$0:Lcom/com2us/wrapper/AudioClip;

    invoke-virtual {v2}, Lcom/com2us/wrapper/AudioClip;->pause()V

    goto :goto_0

    .line 56
    :pswitch_3
    iget-object v2, p0, Lcom/com2us/wrapper/AudioClip$onPreparedListener;->this$0:Lcom/com2us/wrapper/AudioClip;

    invoke-virtual {v2}, Lcom/com2us/wrapper/AudioClip;->resume()V

    goto :goto_0

    .line 57
    :pswitch_4
    iget-object v2, p0, Lcom/com2us/wrapper/AudioClip$onPreparedListener;->this$0:Lcom/com2us/wrapper/AudioClip;

    invoke-virtual {v2}, Lcom/com2us/wrapper/AudioClip;->stop()V

    goto :goto_0

    .line 58
    :pswitch_5
    iget-object v2, p0, Lcom/com2us/wrapper/AudioClip$onPreparedListener;->this$0:Lcom/com2us/wrapper/AudioClip;

    invoke-virtual {v2, v1}, Lcom/com2us/wrapper/AudioClip;->loop(F)V

    goto :goto_0

    .line 59
    :pswitch_6
    iget-object v2, p0, Lcom/com2us/wrapper/AudioClip$onPreparedListener;->this$0:Lcom/com2us/wrapper/AudioClip;

    invoke-virtual {v2}, Lcom/com2us/wrapper/AudioClip;->release()V

    goto :goto_0

    .line 60
    :pswitch_7
    iget-object v2, p0, Lcom/com2us/wrapper/AudioClip$onPreparedListener;->this$0:Lcom/com2us/wrapper/AudioClip;

    invoke-virtual {v2, v1}, Lcom/com2us/wrapper/AudioClip;->setVolume(F)V

    goto :goto_0

    .line 52
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
    .end packed-switch
.end method
