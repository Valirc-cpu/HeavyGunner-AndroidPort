.class Lcom/com2us/wrapper/WrapperRenderer$2;
.super Ljava/lang/Object;
.source "WrapperRenderer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/WrapperRenderer;->onPause()V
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
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperRenderer$2;->this$0:Lcom/com2us/wrapper/WrapperRenderer;

    .line 126
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/com2us/wrapper/WrapperRenderer$2;)Lcom/com2us/wrapper/WrapperRenderer;
    .locals 1

    .prologue
    .line 126
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer$2;->this$0:Lcom/com2us/wrapper/WrapperRenderer;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 128
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer$2;->this$0:Lcom/com2us/wrapper/WrapperRenderer;

    invoke-virtual {v1}, Lcom/com2us/wrapper/WrapperRenderer;->onNativePause()V

    .line 129
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperRenderer$2;->this$0:Lcom/com2us/wrapper/WrapperRenderer;

    const/4 v2, 0x1

    iput v2, v1, Lcom/com2us/wrapper/WrapperRenderer;->rendererState:I

    .line 131
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/com2us/wrapper/WrapperRenderer$2$1;

    invoke-direct {v1, p0}, Lcom/com2us/wrapper/WrapperRenderer$2$1;-><init>(Lcom/com2us/wrapper/WrapperRenderer$2;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 142
    .local v0, "pauseThread":Ljava/lang/Thread;
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 143
    return-void
.end method
