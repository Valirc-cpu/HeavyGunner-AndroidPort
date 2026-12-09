.class Lcom/com2us/wrapper/WrapperRenderer$1;
.super Ljava/lang/Object;
.source "WrapperRenderer.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/WrapperRenderer;-><init>(Landroid/opengl/GLSurfaceView;Lcom/com2us/wrapper/WrapperActivity;)V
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
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperRenderer$1;->this$0:Lcom/com2us/wrapper/WrapperRenderer;

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 1
    .param p1, "view"    # Landroid/view/View;
    .param p2, "focused"    # Z

    .prologue
    .line 92
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer$1;->this$0:Lcom/com2us/wrapper/WrapperRenderer;

    iget-object v0, v0, Lcom/com2us/wrapper/WrapperRenderer;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-virtual {v0}, Lcom/com2us/wrapper/WrapperEventHandler;->ResetPointCount()V

    .line 93
    return-void
.end method
