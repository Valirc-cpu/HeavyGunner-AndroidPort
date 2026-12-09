.class Lcom/com2us/module/newsbanner2/NewsBannerUI$3;
.super Ljava/lang/Object;
.source "NewsBannerUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/module/newsbanner2/NewsBannerUI;->createUI(IIILcom/com2us/module/newsbanner2/NewsBannerCallBack;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;


# direct methods
.method constructor <init>(Lcom/com2us/module/newsbanner2/NewsBannerUI;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$3;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    .line 164
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1, "paramView"    # Landroid/view/View;

    .prologue
    .line 168
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$3;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$0(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Lcom/com2us/module/util/Logger;

    move-result-object v0

    const-string v1, "[NewsBannerUI]CloseView onClick"

    invoke-virtual {v0, v1}, Lcom/com2us/module/util/Logger;->v(Ljava/lang/String;)V

    .line 169
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$3;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-virtual {v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->closeTab()V

    .line 170
    return-void
.end method
