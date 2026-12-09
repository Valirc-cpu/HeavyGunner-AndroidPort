.class Lcom/com2us/wrapper/WrapperRenderer$2$1;
.super Ljava/lang/Object;
.source "WrapperRenderer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/WrapperRenderer$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/com2us/wrapper/WrapperRenderer$2;


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/WrapperRenderer$2;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperRenderer$2$1;->this$1:Lcom/com2us/wrapper/WrapperRenderer$2;

    .line 131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 136
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer$2$1;->this$1:Lcom/com2us/wrapper/WrapperRenderer$2;

    invoke-static {v0}, Lcom/com2us/wrapper/WrapperRenderer$2;->access$0(Lcom/com2us/wrapper/WrapperRenderer$2;)Lcom/com2us/wrapper/WrapperRenderer;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/wrapper/WrapperRenderer;->wrapperView:Landroid/opengl/GLSurfaceView;

    invoke-virtual {v0}, Landroid/opengl/GLSurfaceView;->onPause()V

    .line 137
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer$2$1;->this$1:Lcom/com2us/wrapper/WrapperRenderer$2;

    invoke-static {v0}, Lcom/com2us/wrapper/WrapperRenderer$2;->access$0(Lcom/com2us/wrapper/WrapperRenderer$2;)Lcom/com2us/wrapper/WrapperRenderer;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/wrapper/WrapperRenderer;->wrapperView:Landroid/opengl/GLSurfaceView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/opengl/GLSurfaceView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 138
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer$2$1;->this$1:Lcom/com2us/wrapper/WrapperRenderer$2;

    invoke-static {v0}, Lcom/com2us/wrapper/WrapperRenderer$2;->access$0(Lcom/com2us/wrapper/WrapperRenderer$2;)Lcom/com2us/wrapper/WrapperRenderer;

    move-result-object v0

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/com2us/wrapper/WrapperRenderer;->isPaused:Z

    .line 139
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer$2$1;->this$1:Lcom/com2us/wrapper/WrapperRenderer$2;

    invoke-static {v0}, Lcom/com2us/wrapper/WrapperRenderer$2;->access$0(Lcom/com2us/wrapper/WrapperRenderer$2;)Lcom/com2us/wrapper/WrapperRenderer;

    move-result-object v0

    const/4 v1, 0x2

    iput v1, v0, Lcom/com2us/wrapper/WrapperRenderer;->rendererState:I

    .line 140
    return-void
.end method
