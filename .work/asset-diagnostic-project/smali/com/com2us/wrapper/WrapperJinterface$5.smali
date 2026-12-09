.class Lcom/com2us/wrapper/WrapperJinterface$5;
.super Ljava/lang/Object;
.source "WrapperJinterface.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/WrapperJinterface;->UninitializeDownloadView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 488
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 490
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->access$2()Lcom/com2us/wrapper/WrapperActivity;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/com2us/wrapper/WrapperActivity;->showDownloadView(Z)V

    .line 491
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->access$3()Lcom/com2us/wrapper/WrapperEventHandler;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/com2us/wrapper/WrapperEventHandler;->setHoldEvent(Z)V

    .line 492
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->access$2()Lcom/com2us/wrapper/WrapperActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/wrapper/WrapperActivity;->dismissBackgroundImage()V

    .line 493
    return-void
.end method
