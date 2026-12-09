.class Lcom/com2us/module/newsbanner2/NewsBannerUI$4;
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
    iput-object p1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$4;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    .line 175
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "paramView"    # Landroid/view/View;

    .prologue
    .line 179
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$4;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-virtual {v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->onBannerClicked()V

    .line 180
    return-void
.end method
