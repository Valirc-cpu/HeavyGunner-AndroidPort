.class Lcom/com2us/wrapper/WrapperRenderer$5;
.super Ljava/lang/Object;
.source "WrapperRenderer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/WrapperRenderer;->onDestroy()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/wrapper/WrapperRenderer;


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/WrapperRenderer;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperRenderer$5;->this$0:Lcom/com2us/wrapper/WrapperRenderer;

    .line 355
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/com2us/wrapper/WrapperRenderer$5;)Lcom/com2us/wrapper/WrapperRenderer;
    .locals 1

    .prologue
    .line 355
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer$5;->this$0:Lcom/com2us/wrapper/WrapperRenderer;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    .line 357
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer$5;->this$0:Lcom/com2us/wrapper/WrapperRenderer;

    iget-object v1, v1, Lcom/com2us/wrapper/WrapperRenderer;->wrapperView:Landroid/opengl/GLSurfaceView;

    new-instance v2, Lcom/com2us/wrapper/WrapperRenderer$5$1;

    invoke-direct {v2, p0}, Lcom/com2us/wrapper/WrapperRenderer$5$1;-><init>(Lcom/com2us/wrapper/WrapperRenderer$5;)V

    invoke-virtual {v1, v2}, Landroid/opengl/GLSurfaceView;->queueEvent(Ljava/lang/Runnable;)V

    .line 378
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer$5;->this$0:Lcom/com2us/wrapper/WrapperRenderer;

    iput-boolean v3, v1, Lcom/com2us/wrapper/WrapperRenderer;->isNative:Z

    .line 379
    :goto_0
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer$5;->this$0:Lcom/com2us/wrapper/WrapperRenderer;

    iget-boolean v1, v1, Lcom/com2us/wrapper/WrapperRenderer;->isNative:Z

    if-nez v1, :cond_0

    .line 389
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer$5;->this$0:Lcom/com2us/wrapper/WrapperRenderer;

    iget-object v1, v1, Lcom/com2us/wrapper/WrapperRenderer;->wrapperView:Landroid/opengl/GLSurfaceView;

    invoke-virtual {v1}, Landroid/opengl/GLSurfaceView;->onPause()V

    .line 390
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer$5;->this$0:Lcom/com2us/wrapper/WrapperRenderer;

    iput-boolean v3, v1, Lcom/com2us/wrapper/WrapperRenderer;->isFinish:Z

    .line 391
    return-void

    .line 382
    :cond_0
    const-wide/16 v1, 0x32

    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 383
    :catch_0
    move-exception v0

    .line 385
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0
.end method
