.class Lcom/com2us/module/newsbanner2/NewsBannerUI$2;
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
    iput-object p1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$2;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    .line 153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1, "paramView"    # Landroid/view/View;

    .prologue
    .line 156
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$2;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$0(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Lcom/com2us/module/util/Logger;

    move-result-object v0

    const-string v1, "[NewsBannerUI]TabView onClick"

    invoke-virtual {v0, v1}, Lcom/com2us/module/util/Logger;->v(Ljava/lang/String;)V

    .line 157
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$2;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-virtual {v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->onTabClicked()V

    .line 159
    return-void
.end method
