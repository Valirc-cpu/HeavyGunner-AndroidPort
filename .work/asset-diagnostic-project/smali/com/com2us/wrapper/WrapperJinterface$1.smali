.class Lcom/com2us/wrapper/WrapperJinterface$1;
.super Ljava/lang/Object;
.source "WrapperJinterface.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/WrapperJinterface;->initTextView(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/wrapper/WrapperJinterface;

.field private final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/WrapperJinterface;Landroid/content/Context;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperJinterface$1;->this$0:Lcom/com2us/wrapper/WrapperJinterface;

    iput-object p2, p0, Lcom/com2us/wrapper/WrapperJinterface$1;->val$context:Landroid/content/Context;

    .line 366
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 368
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/com2us/wrapper/WrapperJinterface$1;->val$context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/com2us/wrapper/WrapperJinterface;->textView:Landroid/widget/TextView;

    .line 369
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->textView:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setDrawingCacheEnabled(Z)V

    .line 370
    sget-object v0, Lcom/com2us/wrapper/WrapperJinterface;->textView:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setDrawingCacheQuality(I)V

    .line 371
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->access$0()I

    move-result v1

    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->access$1()I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    sput-object v0, Lcom/com2us/wrapper/WrapperJinterface;->layoutparams:Landroid/view/ViewGroup$LayoutParams;

    .line 372
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->access$2()Lcom/com2us/wrapper/WrapperActivity;

    move-result-object v0

    sget-object v1, Lcom/com2us/wrapper/WrapperJinterface;->textView:Landroid/widget/TextView;

    sget-object v2, Lcom/com2us/wrapper/WrapperJinterface;->layoutparams:Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v0, v1, v2}, Lcom/com2us/wrapper/WrapperActivity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 373
    return-void
.end method
