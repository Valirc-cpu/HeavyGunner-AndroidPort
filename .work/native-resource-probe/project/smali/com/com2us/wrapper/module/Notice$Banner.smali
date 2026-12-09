.class Lcom/com2us/wrapper/module/Notice$Banner;
.super Ljava/lang/Object;
.source "Notice.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/wrapper/module/Notice;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Banner"
.end annotation


# instance fields
.field _bannerImgHor:Landroid/graphics/Bitmap;

.field _bannerImgHorUrl:Ljava/lang/String;

.field _bannerImgPad:Landroid/graphics/Bitmap;

.field _bannerImgPadUrl:Ljava/lang/String;

.field _bannerImgVer:Landroid/graphics/Bitmap;

.field _bannerImgVerUrl:Ljava/lang/String;

.field _bid:I

.field _downurl:Ljava/lang/String;

.field _pid:I

.field _priority:I

.field _reward:I

.field final synthetic this$0:Lcom/com2us/wrapper/module/Notice;


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/module/Notice;)V
    .locals 2

    .prologue
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1752
    iput-object p1, p0, Lcom/com2us/wrapper/module/Notice$Banner;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1753
    iput v1, p0, Lcom/com2us/wrapper/module/Notice$Banner;->_pid:I

    .line 1754
    iput v1, p0, Lcom/com2us/wrapper/module/Notice$Banner;->_bid:I

    .line 1755
    iput-object v0, p0, Lcom/com2us/wrapper/module/Notice$Banner;->_bannerImgVer:Landroid/graphics/Bitmap;

    .line 1756
    iput-object v0, p0, Lcom/com2us/wrapper/module/Notice$Banner;->_bannerImgHor:Landroid/graphics/Bitmap;

    .line 1757
    iput-object v0, p0, Lcom/com2us/wrapper/module/Notice$Banner;->_bannerImgPad:Landroid/graphics/Bitmap;

    .line 1758
    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/wrapper/module/Notice$Banner;->_bannerImgVerUrl:Ljava/lang/String;

    .line 1759
    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/wrapper/module/Notice$Banner;->_bannerImgHorUrl:Ljava/lang/String;

    .line 1760
    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/wrapper/module/Notice$Banner;->_bannerImgPadUrl:Ljava/lang/String;

    .line 1761
    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/wrapper/module/Notice$Banner;->_downurl:Ljava/lang/String;

    .line 1762
    iput v1, p0, Lcom/com2us/wrapper/module/Notice$Banner;->_priority:I

    .line 1763
    iput v1, p0, Lcom/com2us/wrapper/module/Notice$Banner;->_reward:I

    return-void
.end method
