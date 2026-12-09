.class Lcom/com2us/wrapper/AudioClip$SavedEvent;
.super Ljava/lang/Object;
.source "AudioClip.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/wrapper/AudioClip;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SavedEvent"
.end annotation


# instance fields
.field public method:I

.field final synthetic this$0:Lcom/com2us/wrapper/AudioClip;

.field public value:F


# direct methods
.method public constructor <init>(Lcom/com2us/wrapper/AudioClip;IF)V
    .locals 0
    .param p2, "_method"    # I
    .param p3, "_value"    # F

    .prologue
    .line 28
    iput-object p1, p0, Lcom/com2us/wrapper/AudioClip$SavedEvent;->this$0:Lcom/com2us/wrapper/AudioClip;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput p2, p0, Lcom/com2us/wrapper/AudioClip$SavedEvent;->method:I

    .line 30
    iput p3, p0, Lcom/com2us/wrapper/AudioClip$SavedEvent;->value:F

    .line 31
    return-void
.end method
