.class Lcom/com2us/wrapper/WrapperRenderer$3;
.super Ljava/lang/Object;
.source "WrapperRenderer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/WrapperRenderer;->onResume()V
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
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperRenderer$3;->this$0:Lcom/com2us/wrapper/WrapperRenderer;

    .line 171
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/com2us/wrapper/WrapperRenderer$3;)Lcom/com2us/wrapper/WrapperRenderer;
    .locals 1

    .prologue
    .line 171
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer$3;->this$0:Lcom/com2us/wrapper/WrapperRenderer;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 176
    const/4 v1, 0x0

    sput-boolean v1, Lcom/com2us/wrapper/WrapperRenderer;->mIsConfirmQueueEvent:Z

    .line 177
    :goto_0
    sget-boolean v1, Lcom/com2us/wrapper/WrapperRenderer;->mIsConfirmQueueEvent:Z

    if-eqz v1, :cond_0

    .line 198
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer$3;->this$0:Lcom/com2us/wrapper/WrapperRenderer;

    iget v1, v1, Lcom/com2us/wrapper/WrapperRenderer;->rendererState:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    .line 211
    :goto_1
    return-void

    .line 181
    :cond_0
    const-wide/16 v1, 0x12c

    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 188
    :goto_2
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer$3;->this$0:Lcom/com2us/wrapper/WrapperRenderer;

    iget-object v1, v1, Lcom/com2us/wrapper/WrapperRenderer;->wrapperView:Landroid/opengl/GLSurfaceView;

    new-instance v2, Lcom/com2us/wrapper/WrapperRenderer$3$1;

    invoke-direct {v2, p0}, Lcom/com2us/wrapper/WrapperRenderer$3$1;-><init>(Lcom/com2us/wrapper/WrapperRenderer$3;)V

    invoke-virtual {v1, v2}, Landroid/opengl/GLSurfaceView;->queueEvent(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 183
    :catch_0
    move-exception v0

    .line 185
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_2

    .line 201
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_1
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer$3;->this$0:Lcom/com2us/wrapper/WrapperRenderer;

    iget-object v1, v1, Lcom/com2us/wrapper/WrapperRenderer;->wrapperView:Landroid/opengl/GLSurfaceView;

    new-instance v2, Lcom/com2us/wrapper/WrapperRenderer$3$2;

    invoke-direct {v2, p0}, Lcom/com2us/wrapper/WrapperRenderer$3$2;-><init>(Lcom/com2us/wrapper/WrapperRenderer$3;)V

    invoke-virtual {v1, v2}, Landroid/opengl/GLSurfaceView;->queueEvent(Ljava/lang/Runnable;)V

    goto :goto_1
.end method
