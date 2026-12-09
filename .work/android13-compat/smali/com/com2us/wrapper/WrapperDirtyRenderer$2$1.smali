.class Lcom/com2us/wrapper/WrapperDirtyRenderer$2$1;
.super Ljava/lang/Object;
.source "WrapperDirtyRenderer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/WrapperDirtyRenderer$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/com2us/wrapper/WrapperDirtyRenderer$2;


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/WrapperDirtyRenderer$2;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer$2$1;->this$1:Lcom/com2us/wrapper/WrapperDirtyRenderer$2;

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 60
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer$2$1;->this$1:Lcom/com2us/wrapper/WrapperDirtyRenderer$2;

    invoke-static {v0}, Lcom/com2us/wrapper/WrapperDirtyRenderer$2;->access$0(Lcom/com2us/wrapper/WrapperDirtyRenderer$2;)Lcom/com2us/wrapper/WrapperDirtyRenderer;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/wrapper/WrapperDirtyRenderer;->wrapperView:Landroid/opengl/GLSurfaceView;

    invoke-virtual {v0}, Landroid/opengl/GLSurfaceView;->onPause()V

    .line 61
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer$2$1;->this$1:Lcom/com2us/wrapper/WrapperDirtyRenderer$2;

    invoke-static {v0}, Lcom/com2us/wrapper/WrapperDirtyRenderer$2;->access$0(Lcom/com2us/wrapper/WrapperDirtyRenderer$2;)Lcom/com2us/wrapper/WrapperDirtyRenderer;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/wrapper/WrapperDirtyRenderer;->wrapperView:Landroid/opengl/GLSurfaceView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/opengl/GLSurfaceView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 62
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer$2$1;->this$1:Lcom/com2us/wrapper/WrapperDirtyRenderer$2;

    invoke-static {v0}, Lcom/com2us/wrapper/WrapperDirtyRenderer$2;->access$0(Lcom/com2us/wrapper/WrapperDirtyRenderer$2;)Lcom/com2us/wrapper/WrapperDirtyRenderer;

    move-result-object v0

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/com2us/wrapper/WrapperDirtyRenderer;->isPaused:Z

    .line 63
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer$2$1;->this$1:Lcom/com2us/wrapper/WrapperDirtyRenderer$2;

    invoke-static {v0}, Lcom/com2us/wrapper/WrapperDirtyRenderer$2;->access$0(Lcom/com2us/wrapper/WrapperDirtyRenderer$2;)Lcom/com2us/wrapper/WrapperDirtyRenderer;

    move-result-object v0

    const/4 v1, 0x2

    iput v1, v0, Lcom/com2us/wrapper/WrapperDirtyRenderer;->rendererState:I

    .line 64
    return-void
.end method
