.class Lcom/com2us/wrapper/WrapperDirtyRenderer$2;
.super Ljava/lang/Object;
.source "WrapperDirtyRenderer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/WrapperDirtyRenderer;->onPause()V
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
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer$2;->this$0:Lcom/com2us/wrapper/WrapperDirtyRenderer;

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/com2us/wrapper/WrapperDirtyRenderer$2;)Lcom/com2us/wrapper/WrapperDirtyRenderer;
    .locals 1

    .prologue
    .line 50
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer$2;->this$0:Lcom/com2us/wrapper/WrapperDirtyRenderer;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 52
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer$2;->this$0:Lcom/com2us/wrapper/WrapperDirtyRenderer;

    invoke-virtual {v1}, Lcom/com2us/wrapper/WrapperDirtyRenderer;->onNativePause()V

    .line 53
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperDirtyRenderer$2;->this$0:Lcom/com2us/wrapper/WrapperDirtyRenderer;

    const/4 v2, 0x1

    iput v2, v1, Lcom/com2us/wrapper/WrapperDirtyRenderer;->rendererState:I

    .line 55
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/com2us/wrapper/WrapperDirtyRenderer$2$1;

    invoke-direct {v1, p0}, Lcom/com2us/wrapper/WrapperDirtyRenderer$2$1;-><init>(Lcom/com2us/wrapper/WrapperDirtyRenderer$2;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 66
    .local v0, "pauseThread":Ljava/lang/Thread;
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 67
    return-void
.end method
