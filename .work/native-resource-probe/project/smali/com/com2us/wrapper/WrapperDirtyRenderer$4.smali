.class Lcom/com2us/wrapper/WrapperDirtyRenderer$4;
.super Ljava/lang/Thread;
.source "WrapperDirtyRenderer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/WrapperDirtyRenderer;->onResumeClet()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/wrapper/WrapperDirtyRenderer;


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/WrapperDirtyRenderer;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer$4;->this$0:Lcom/com2us/wrapper/WrapperDirtyRenderer;

    .line 147
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/com2us/wrapper/WrapperDirtyRenderer$4;)Lcom/com2us/wrapper/WrapperDirtyRenderer;
    .locals 1

    .prologue
    .line 147
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer$4;->this$0:Lcom/com2us/wrapper/WrapperDirtyRenderer;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 152
    :cond_0
    const-wide/16 v1, 0x12c

    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 156
    :goto_0
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer$4;->this$0:Lcom/com2us/wrapper/WrapperDirtyRenderer;

    iget v1, v1, Lcom/com2us/wrapper/WrapperDirtyRenderer;->rendererState:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_2

    .line 200
    :cond_1
    :goto_1
    return-void

    .line 153
    :catch_0
    move-exception v0

    .line 154
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    .line 158
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_2
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer$4;->this$0:Lcom/com2us/wrapper/WrapperDirtyRenderer;

    iget v1, v1, Lcom/com2us/wrapper/WrapperDirtyRenderer;->rendererState:I

    const/4 v2, 0x4

    if-ne v1, v2, :cond_0

    .line 160
    sget-boolean v1, Lcom/com2us/wrapper/WrapperDirtyRenderer;->isResumeCletAddQueue:Z

    if-nez v1, :cond_1

    .line 163
    const/4 v1, 0x1

    sput-boolean v1, Lcom/com2us/wrapper/WrapperDirtyRenderer;->isResumeCletAddQueue:Z

    .line 165
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer$4;->this$0:Lcom/com2us/wrapper/WrapperDirtyRenderer;

    iget-object v1, v1, Lcom/com2us/wrapper/WrapperDirtyRenderer;->wrapperView:Landroid/opengl/GLSurfaceView;

    new-instance v2, Lcom/com2us/wrapper/WrapperDirtyRenderer$4$1;

    invoke-direct {v2, p0}, Lcom/com2us/wrapper/WrapperDirtyRenderer$4$1;-><init>(Lcom/com2us/wrapper/WrapperDirtyRenderer$4;)V

    invoke-virtual {v1, v2}, Landroid/opengl/GLSurfaceView;->queueEvent(Ljava/lang/Runnable;)V

    goto :goto_1
.end method
