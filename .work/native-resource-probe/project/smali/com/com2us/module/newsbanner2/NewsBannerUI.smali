.class public Lcom/com2us/module/newsbanner2/NewsBannerUI;
.super Ljava/lang/Object;
.source "NewsBannerUI.java"

# interfaces
.implements Lcom/com2us/module/newsbanner2/NewsBannerNetwork$NetworkListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/module/newsbanner2/NewsBannerUI$AutoShowBannerAnimationListener;,
        Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;,
        Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;,
        Lcom/com2us/module/newsbanner2/NewsBannerUI$WebViewCallBack;
    }
.end annotation


# instance fields
.field private activity:Landroid/app/Activity;

.field private animationType:I

.field private bannerBitmap:Landroid/graphics/Bitmap;

.field bannerData:Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;

.field bannerDataArr:[Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;

.field bannerIndex:I

.field private bannerLayout:Landroid/widget/FrameLayout;

.field private bannerOffset:I

.field private bannerOffsetClone:I

.field private bannerPosition:I

.field private bannerShowTime:J

.field private bannerView:Landroid/widget/ImageView;

.field closeBannerThread:Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;

.field private closeBitmap:Landroid/graphics/Bitmap;

.field private closeView:Landroid/widget/ImageView;

.field cpi:Lcom/com2us/module/newsbanner2/NewsBannerNetwork$CPI;

.field private dp:F

.field private enableUI:Z

.field private enalbeUIOnSuspend:I

.field private inTabBitmap:Landroid/graphics/Bitmap;

.field private isBannerShown:Z

.field private isNewBanner:Z

.field private isShowRequested:Z

.field private logger:Lcom/com2us/module/util/Logger;

.field private mainLayout:Landroid/widget/LinearLayout;

.field mainParam:Landroid/widget/FrameLayout$LayoutParams;

.field private newsBanner:Lcom/com2us/module/newsbanner2/NewsBanner;

.field private orientation:I

.field private outTabBitmap:Landroid/graphics/Bitmap;

.field private rollingThread:Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;

.field private screenHeight:I

.field private screenWidth:I

.field setting:Lcom/com2us/module/newsbanner2/NewsBannerNetwork$Setting;

.field private tabLayout:Landroid/widget/FrameLayout;

.field private tabView:Landroid/widget/ImageView;

.field tabViewParam:Landroid/widget/FrameLayout$LayoutParams;


# direct methods
.method public constructor <init>(Lcom/com2us/module/newsbanner2/NewsBanner;Landroid/app/Activity;)V
    .locals 7
    .param p1, "newsBanner"    # Lcom/com2us/module/newsbanner2/NewsBanner;
    .param p2, "activity"    # Landroid/app/Activity;

    .prologue
    const/4 v6, -0x2

    const/4 v5, 0x0

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    iput-boolean v5, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->isBannerShown:Z

    .line 66
    const/16 v3, -0x9

    iput v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->animationType:I

    .line 72
    iput v5, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerIndex:I

    .line 77
    iput-boolean v5, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->isNewBanner:Z

    .line 78
    iput-boolean v5, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->enableUI:Z

    .line 79
    iput-boolean v5, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->isShowRequested:Z

    .line 81
    const-wide/16 v3, 0x0

    iput-wide v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerShowTime:J

    .line 83
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iput-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->mainParam:Landroid/widget/FrameLayout$LayoutParams;

    .line 84
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v4, 0x11

    invoke-direct {v3, v6, v6, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    iput-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->tabViewParam:Landroid/widget/FrameLayout$LayoutParams;

    .line 708
    iput v5, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->enalbeUIOnSuspend:I

    .line 87
    iput-object p1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->newsBanner:Lcom/com2us/module/newsbanner2/NewsBanner;

    .line 88
    iput-object p2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->activity:Landroid/app/Activity;

    .line 89
    const-string v3, "NewsBanner2"

    invoke-static {v3}, Lcom/com2us/module/util/LoggerGroup;->createLogger(Ljava/lang/String;)Lcom/com2us/module/util/Logger;

    move-result-object v3

    iput-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->logger:Lcom/com2us/module/util/Logger;

    .line 91
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 92
    .local v0, "displayMetrics":Landroid/util/DisplayMetrics;
    invoke-virtual {p2}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v3

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 94
    iget v3, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    iput v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->screenHeight:I

    .line 95
    iget v3, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iput v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->screenWidth:I

    .line 98
    :try_start_0
    const-string v3, "AUTO_SHOW_TIME"

    invoke-static {v3}, Lcom/com2us/module/newsbanner2/NewsBannerProperties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 99
    .local v2, "time":Ljava/lang/String;
    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_0

    .line 100
    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerShowTime:J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 106
    .end local v2    # "time":Ljava/lang/String;
    :cond_0
    :goto_0
    iget v3, v0, Landroid/util/DisplayMetrics;->density:F

    iput v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->dp:F

    .line 107
    iget v3, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v4, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v3, v4}, Lcom/com2us/module/newsbanner2/NewsBannerData;->setApplicationScreenSize(II)V

    .line 108
    iget-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->logger:Lcom/com2us/module/util/Logger;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "[NewsBannerUI]screenHeight="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->screenHeight:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", screenWidth="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->screenWidth:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/com2us/module/util/Logger;->v(Ljava/lang/String;)V

    .line 110
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->mainLayout:Landroid/widget/LinearLayout;

    .line 112
    new-instance v3, Lcom/com2us/module/newsbanner2/NewsBannerUI$1;

    invoke-direct {v3, p0, p2}, Lcom/com2us/module/newsbanner2/NewsBannerUI$1;-><init>(Lcom/com2us/module/newsbanner2/NewsBannerUI;Landroid/app/Activity;)V

    invoke-virtual {p2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 122
    return-void

    .line 102
    :catch_0
    move-exception v1

    .line 103
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method

.method static synthetic access$0(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Lcom/com2us/module/util/Logger;
    .locals 1

    .prologue
    .line 64
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->logger:Lcom/com2us/module/util/Logger;

    return-object v0
.end method

.method static synthetic access$1(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Landroid/app/Activity;
    .locals 1

    .prologue
    .line 53
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->activity:Landroid/app/Activity;

    return-object v0
.end method

.method static synthetic access$10(Lcom/com2us/module/newsbanner2/NewsBannerUI;ILcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;)V
    .locals 0

    .prologue
    .line 409
    invoke-direct {p0, p1, p2}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->startAnimation(ILcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;)V

    return-void
.end method

.method static synthetic access$11(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Z
    .locals 1

    .prologue
    .line 60
    iget-boolean v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->isBannerShown:Z

    return v0
.end method

.method static synthetic access$12(Lcom/com2us/module/newsbanner2/NewsBannerUI;Z)V
    .locals 0

    .prologue
    .line 726
    invoke-direct {p0, p1}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->startRollingThread(Z)V

    return-void
.end method

.method static synthetic access$13(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Lcom/com2us/module/newsbanner2/NewsBanner;
    .locals 1

    .prologue
    .line 52
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->newsBanner:Lcom/com2us/module/newsbanner2/NewsBanner;

    return-object v0
.end method

.method static synthetic access$14(Lcom/com2us/module/newsbanner2/NewsBannerUI;I)V
    .locals 0

    .prologue
    .line 403
    invoke-direct {p0, p1}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->startAnimation(I)V

    return-void
.end method

.method static synthetic access$15(Lcom/com2us/module/newsbanner2/NewsBannerUI;)I
    .locals 1

    .prologue
    .line 55
    iget v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerPosition:I

    return v0
.end method

.method static synthetic access$16(Lcom/com2us/module/newsbanner2/NewsBannerUI;)I
    .locals 1

    .prologue
    .line 56
    iget v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerOffset:I

    return v0
.end method

.method static synthetic access$17(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Landroid/graphics/Bitmap;
    .locals 1

    .prologue
    .line 44
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->outTabBitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method static synthetic access$18(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Landroid/widget/ImageView;
    .locals 1

    .prologue
    .line 50
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerView:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic access$19(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Landroid/graphics/Bitmap;
    .locals 1

    .prologue
    .line 46
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerBitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method static synthetic access$2(Lcom/com2us/module/newsbanner2/NewsBannerUI;I)V
    .locals 0

    .prologue
    .line 523
    invoke-direct {p0, p1}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->changeBanner(I)V

    return-void
.end method

.method static synthetic access$20(Lcom/com2us/module/newsbanner2/NewsBannerUI;)I
    .locals 1

    .prologue
    .line 74
    iget v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->screenHeight:I

    return v0
.end method

.method static synthetic access$21(Lcom/com2us/module/newsbanner2/NewsBannerUI;)I
    .locals 1

    .prologue
    .line 57
    iget v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerOffsetClone:I

    return v0
.end method

.method static synthetic access$22(Lcom/com2us/module/newsbanner2/NewsBannerUI;I)V
    .locals 0

    .prologue
    .line 56
    iput p1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerOffset:I

    return-void
.end method

.method static synthetic access$23(Lcom/com2us/module/newsbanner2/NewsBannerUI;)F
    .locals 1

    .prologue
    .line 80
    iget v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->dp:F

    return v0
.end method

.method static synthetic access$24(Lcom/com2us/module/newsbanner2/NewsBannerUI;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 827
    invoke-direct {p0, p1}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->createWebViewDialog(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$25(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;
    .locals 1

    .prologue
    .line 898
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->rollingThread:Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;

    return-object v0
.end method

.method static synthetic access$3(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Landroid/widget/LinearLayout;
    .locals 1

    .prologue
    .line 39
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->mainLayout:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method static synthetic access$4(Lcom/com2us/module/newsbanner2/NewsBannerUI;)V
    .locals 0

    .prologue
    .line 284
    invoke-direct {p0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->destroyBitmap()V

    return-void
.end method

.method static synthetic access$5(Lcom/com2us/module/newsbanner2/NewsBannerUI;)V
    .locals 0

    .prologue
    .line 737
    invoke-direct {p0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->destroyRollingThread()V

    return-void
.end method

.method static synthetic access$6(Lcom/com2us/module/newsbanner2/NewsBannerUI;Z)V
    .locals 0

    .prologue
    .line 60
    iput-boolean p1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->isBannerShown:Z

    return-void
.end method

.method static synthetic access$7(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Landroid/widget/FrameLayout;
    .locals 1

    .prologue
    .line 41
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerLayout:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method static synthetic access$8(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Landroid/widget/FrameLayout;
    .locals 1

    .prologue
    .line 40
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->tabLayout:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method static synthetic access$9(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Landroid/graphics/Bitmap;
    .locals 1

    .prologue
    .line 43
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->inTabBitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method private changeBanner(I)V
    .locals 9
    .param p1, "bannerIndex"    # I

    .prologue
    .line 524
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->logger:Lcom/com2us/module/util/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[NewsBannerUI][changeBanner]index="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/com2us/module/util/Logger;->v(Ljava/lang/String;)V

    .line 526
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerDataArr:[Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;

    array-length v0, v0

    if-lez v0, :cond_0

    .line 528
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerDataArr:[Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;

    aget-object v8, v0, p1

    .line 531
    .local v8, "tempBannerData":Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;
    :try_start_0
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->activity:Landroid/app/Activity;

    iget v2, v8, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;->pid:I

    iget-object v3, v8, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;->verticalImgUrl:Ljava/lang/String;

    iget-object v4, v8, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;->horizonalImgUrl:Ljava/lang/String;

    iget-object v5, v8, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;->verticalImgHash:Ljava/lang/String;

    iget-object v6, v8, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;->horizonalImgHash:Ljava/lang/String;

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->setNewsBannerBitmap(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 532
    iput-object v8, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerData:Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;
    :try_end_0
    .catch Lcom/com2us/module/newsbanner2/ImageDataException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 547
    .end local v8    # "tempBannerData":Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;
    :goto_0
    return-void

    .line 533
    .restart local v8    # "tempBannerData":Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;
    :catch_0
    move-exception v7

    .line 535
    .local v7, "e":Lcom/com2us/module/newsbanner2/ImageDataException;
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->logger:Lcom/com2us/module/util/Logger;

    const-string v1, "[NewsBannerUI][changeBanner]"

    invoke-virtual {v0, v1, v7}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 536
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->newsBanner:Lcom/com2us/module/newsbanner2/NewsBanner;

    const/4 v1, -0x6

    invoke-virtual {v0, v1}, Lcom/com2us/module/newsbanner2/NewsBanner;->runNewsBannerCallback(I)V

    goto :goto_0

    .line 537
    .end local v7    # "e":Lcom/com2us/module/newsbanner2/ImageDataException;
    :catch_1
    move-exception v7

    .line 539
    .local v7, "e":Ljava/io/IOException;
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->logger:Lcom/com2us/module/util/Logger;

    const-string v1, "[NewsBannerUI][changeBanner]"

    invoke-virtual {v0, v1, v7}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 540
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->newsBanner:Lcom/com2us/module/newsbanner2/NewsBanner;

    const/4 v1, -0x2

    invoke-virtual {v0, v1}, Lcom/com2us/module/newsbanner2/NewsBanner;->runNewsBannerCallback(I)V

    goto :goto_0

    .line 544
    .end local v7    # "e":Ljava/io/IOException;
    .end local v8    # "tempBannerData":Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;
    :cond_0
    invoke-virtual {p0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->hide()V

    .line 545
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerData:Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;

    goto :goto_0
.end method

.method private createBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 1
    .param p1, "fileName"    # Ljava/lang/String;

    .prologue
    .line 296
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->createBitmap(Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method private createBitmap(Ljava/lang/String;Z)Landroid/graphics/Bitmap;
    .locals 7
    .param p1, "fileName"    # Ljava/lang/String;
    .param p2, "isDensityDefendancy"    # Z

    .prologue
    .line 300
    const/4 v2, 0x0

    .line 301
    .local v2, "is":Ljava/io/InputStream;
    const/4 v0, 0x0

    .line 303
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    :try_start_0
    iget-object v4, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->activity:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "common/NoticeImage/"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    .line 304
    new-instance v3, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v3}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 305
    .local v3, "options":Landroid/graphics/BitmapFactory$Options;
    const/4 v4, 0x1

    iput v4, v3, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 306
    const/4 v4, 0x0

    invoke-static {v2, v4, v3}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 307
    if-eqz p2, :cond_0

    .line 308
    const/16 v4, 0xa0

    invoke-virtual {v0, v4}, Landroid/graphics/Bitmap;->setDensity(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 313
    :cond_0
    if-eqz v2, :cond_1

    :try_start_1
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3

    .line 315
    .end local v3    # "options":Landroid/graphics/BitmapFactory$Options;
    :cond_1
    :goto_0
    return-object v0

    .line 309
    :catch_0
    move-exception v1

    .line 310
    .local v1, "e":Ljava/io/IOException;
    :try_start_2
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 313
    if-eqz v2, :cond_1

    :try_start_3
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_0

    :catch_1
    move-exception v4

    goto :goto_0

    .line 312
    .end local v1    # "e":Ljava/io/IOException;
    :catchall_0
    move-exception v4

    .line 313
    if-eqz v2, :cond_2

    :try_start_4
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    .line 314
    :cond_2
    :goto_1
    throw v4

    .line 313
    :catch_2
    move-exception v5

    goto :goto_1

    .restart local v3    # "options":Landroid/graphics/BitmapFactory$Options;
    :catch_3
    move-exception v4

    goto :goto_0
.end method

.method private createWebViewDialog(Ljava/lang/String;)V
    .locals 6
    .param p1, "url"    # Ljava/lang/String;

    .prologue
    const/4 v4, 0x1

    const/4 v5, -0x1

    .line 829
    new-instance v0, Landroid/app/Dialog;

    iget-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->activity:Landroid/app/Activity;

    invoke-direct {v0, v3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 830
    .local v0, "dialog":Landroid/app/Dialog;
    invoke-virtual {v0, v4}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 832
    new-instance v3, Lcom/com2us/module/newsbanner2/NewsBannerUI$14;

    invoke-direct {v3, p0}, Lcom/com2us/module/newsbanner2/NewsBannerUI$14;-><init>(Lcom/com2us/module/newsbanner2/NewsBannerUI;)V

    invoke-virtual {v0, v3}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 841
    new-instance v2, Landroid/webkit/WebView;

    iget-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->activity:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .line 842
    .local v2, "webview":Landroid/webkit/WebView;
    new-instance v3, Lcom/com2us/module/newsbanner2/NewsBannerUI$WebViewCallBack;

    invoke-direct {v3, p0, v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI$WebViewCallBack;-><init>(Lcom/com2us/module/newsbanner2/NewsBannerUI;Landroid/app/Dialog;)V

    invoke-virtual {v2, v3}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 843
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 844
    .local v1, "params":Landroid/view/ViewGroup$LayoutParams;
    invoke-virtual {v2, v1}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 846
    invoke-virtual {v2}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 847
    iget-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerData:Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;

    iget-object v3, v3, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;->linkUrl:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/webkit/WebView;->postUrl(Ljava/lang/String;[B)V

    .line 849
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/app/Dialog;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 850
    return-void
.end method

.method private destroyBitmap()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 285
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->closeBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->closeBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_0
    iput-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->closeBitmap:Landroid/graphics/Bitmap;

    .line 286
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->inTabBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->inTabBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_1
    iput-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->inTabBitmap:Landroid/graphics/Bitmap;

    .line 287
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->outTabBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->outTabBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_2
    iput-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->outTabBitmap:Landroid/graphics/Bitmap;

    .line 288
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_3
    iput-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerBitmap:Landroid/graphics/Bitmap;

    .line 289
    return-void
.end method

.method private destroyRollingThread()V
    .locals 2

    .prologue
    .line 739
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->rollingThread:Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;

    if-eqz v0, :cond_0

    .line 740
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->logger:Lcom/com2us/module/util/Logger;

    const-string v1, "[NewsBannerUI][interuptRollingThread] has been called"

    invoke-virtual {v0, v1}, Lcom/com2us/module/util/Logger;->v(Ljava/lang/String;)V

    .line 741
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->rollingThread:Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;

    invoke-virtual {v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->interupt()V

    .line 742
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->rollingThread:Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;

    .line 744
    :cond_0
    return-void
.end method

.method private isHDScreen()Z
    .locals 5

    .prologue
    const/16 v4, 0x280

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 292
    iget v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->screenHeight:I

    iget v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->screenWidth:I

    if-le v2, v3, :cond_2

    iget v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->screenWidth:I

    if-lt v2, v4, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    move v0, v1

    goto :goto_0

    :cond_2
    iget v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->screenHeight:I

    if-ge v2, v4, :cond_0

    move v0, v1

    goto :goto_0
.end method

.method private loadBitmap(I)V
    .locals 6
    .param p1, "bannerPosition"    # I

    .prologue
    .line 230
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v5, "imgNotice_Close"

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 231
    .local v1, "closeBtnFileName":Ljava/lang/StringBuilder;
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "imgNotice_News"

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 232
    .local v3, "inTabFileName":Ljava/lang/StringBuilder;
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "imgNotice_News"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 233
    .local v4, "outTabFileName":Ljava/lang/StringBuilder;
    const-string v0, "@2x"

    .line 234
    .local v0, "HDMark":Ljava/lang/String;
    const-string v2, ".png"

    .line 236
    .local v2, "extName":Ljava/lang/String;
    packed-switch p1, :pswitch_data_0

    .line 255
    :goto_0
    invoke-direct {p0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->isHDScreen()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 257
    const-string v5, "@2x"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 258
    const-string v5, "@2x"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 260
    :cond_0
    iget-object v5, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->closeBitmap:Landroid/graphics/Bitmap;

    if-nez v5, :cond_1

    .line 261
    const-string v5, ".png"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->createBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v5

    iput-object v5, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->closeBitmap:Landroid/graphics/Bitmap;

    .line 262
    :cond_1
    iget-object v5, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->inTabBitmap:Landroid/graphics/Bitmap;

    if-nez v5, :cond_2

    .line 263
    const-string v5, ".png"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->createBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v5

    iput-object v5, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->inTabBitmap:Landroid/graphics/Bitmap;

    .line 264
    :cond_2
    iget-object v5, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->outTabBitmap:Landroid/graphics/Bitmap;

    if-nez v5, :cond_3

    .line 265
    const-string v5, ".png"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->createBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v5

    iput-object v5, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->outTabBitmap:Landroid/graphics/Bitmap;

    .line 267
    :cond_3
    return-void

    .line 238
    :pswitch_0
    const-string v5, "_In"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 239
    const-string v5, "_Out"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 242
    :pswitch_1
    const-string v5, "_In_Left"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 243
    const-string v5, "_Out_Left"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 246
    :pswitch_2
    const-string v5, "_CeilingIn"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 247
    const-string v5, "_CeilingOut"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 250
    :pswitch_3
    const-string v5, "_GroundIn"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 251
    const-string v5, "_GroundOut"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 236
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_3
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private setBannerData([Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;Lcom/com2us/module/newsbanner2/NewsBannerNetwork$Setting;)V
    .locals 1
    .param p1, "bannerDataArr"    # [Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;
    .param p2, "setting"    # Lcom/com2us/module/newsbanner2/NewsBannerNetwork$Setting;

    .prologue
    .line 516
    const/4 v0, 0x0

    iput v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerIndex:I

    .line 517
    iput-object p1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerDataArr:[Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;

    .line 518
    iput-object p2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->setting:Lcom/com2us/module/newsbanner2/NewsBannerNetwork$Setting;

    .line 520
    iget v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerIndex:I

    invoke-direct {p0, v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->changeBanner(I)V

    .line 522
    return-void
.end method

.method private startAnimation(I)V
    .locals 1
    .param p1, "animation"    # I

    .prologue
    .line 405
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->startAnimation(ILcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;)V

    .line 406
    return-void
.end method

.method private startAnimation(ILcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;)V
    .locals 3
    .param p1, "animation"    # I
    .param p2, "listener"    # Lcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;

    .prologue
    .line 410
    iget v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->animationType:I

    if-eq v0, p1, :cond_2

    iget v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->animationType:I

    add-int/2addr v0, p1

    if-eqz v0, :cond_2

    .line 411
    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    const/4 v0, -0x2

    if-ne p1, v0, :cond_1

    .line 412
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerShowTime:J

    .line 413
    const-string v0, "AUTO_SHOW_TIME"

    iget-wide v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerShowTime:J

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/module/newsbanner2/NewsBannerProperties;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 414
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/com2us/module/newsbanner2/NewsBannerProperties;->storeProperties(Landroid/content/Context;)V

    .line 416
    :cond_1
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->activity:Landroid/app/Activity;

    new-instance v1, Lcom/com2us/module/newsbanner2/NewsBannerUI$9;

    invoke-direct {v1, p0, p1, p2}, Lcom/com2us/module/newsbanner2/NewsBannerUI$9;-><init>(Lcom/com2us/module/newsbanner2/NewsBannerUI;ILcom/com2us/module/newsbanner2/NewsBannerAnimation$BannerAnimationListener;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 426
    iput p1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->animationType:I

    .line 430
    :cond_2
    return-void
.end method

.method private startRollingThread(Z)V
    .locals 2
    .param p1, "bannerShown"    # Z

    .prologue
    .line 728
    iget-boolean v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->enableUI:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->rollingThread:Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerDataArr:[Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerDataArr:[Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;

    array-length v0, v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_1

    .line 729
    new-instance v0, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;

    invoke-direct {v0, p0}, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;-><init>(Lcom/com2us/module/newsbanner2/NewsBannerUI;)V

    iput-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->rollingThread:Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;

    .line 730
    if-nez p1, :cond_0

    .line 731
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->rollingThread:Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;

    invoke-virtual {v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->pause()V

    .line 732
    :cond_0
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->rollingThread:Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;

    invoke-virtual {v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->start()V

    .line 735
    :cond_1
    return-void
.end method


# virtual methods
.method public closeTab()V
    .locals 2

    .prologue
    .line 569
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->isBannerShown:Z

    .line 570
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->rollingThread:Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;

    if-eqz v0, :cond_0

    .line 571
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->rollingThread:Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;

    invoke-virtual {v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->pause()V

    .line 572
    :cond_0
    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->startAnimation(I)V

    .line 573
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->newsBanner:Lcom/com2us/module/newsbanner2/NewsBanner;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/com2us/module/newsbanner2/NewsBanner;->runNewsBannerCallback(I)V

    .line 574
    return-void
.end method

.method public createUI(IIILcom/com2us/module/newsbanner2/NewsBannerCallBack;)V
    .locals 8
    .param p1, "orientation"    # I
    .param p2, "bannerPosition"    # I
    .param p3, "offset"    # I
    .param p4, "cb"    # Lcom/com2us/module/newsbanner2/NewsBannerCallBack;

    .prologue
    const/4 v7, 0x1

    const/4 v6, 0x0

    const/4 v5, -0x2

    .line 138
    iput p2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerPosition:I

    .line 139
    iput p3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerOffset:I

    .line 140
    iput p1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->orientation:I

    .line 142
    iput p3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerOffsetClone:I

    .line 144
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->mainLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 146
    invoke-direct {p0, p2}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->loadBitmap(I)V

    .line 148
    new-instance v1, Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->tabLayout:Landroid/widget/FrameLayout;

    .line 149
    new-instance v1, Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerLayout:Landroid/widget/FrameLayout;

    .line 151
    new-instance v1, Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->tabView:Landroid/widget/ImageView;

    .line 153
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->tabView:Landroid/widget/ImageView;

    new-instance v2, Lcom/com2us/module/newsbanner2/NewsBannerUI$2;

    invoke-direct {v2, p0}, Lcom/com2us/module/newsbanner2/NewsBannerUI$2;-><init>(Lcom/com2us/module/newsbanner2/NewsBannerUI;)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 161
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->tabView:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->outTabBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 163
    new-instance v1, Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->closeView:Landroid/widget/ImageView;

    .line 164
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->closeView:Landroid/widget/ImageView;

    new-instance v2, Lcom/com2us/module/newsbanner2/NewsBannerUI$3;

    invoke-direct {v2, p0}, Lcom/com2us/module/newsbanner2/NewsBannerUI$3;-><init>(Lcom/com2us/module/newsbanner2/NewsBannerUI;)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 172
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->closeView:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->closeBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 174
    new-instance v1, Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerView:Landroid/widget/ImageView;

    .line 175
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerView:Landroid/widget/ImageView;

    new-instance v2, Lcom/com2us/module/newsbanner2/NewsBannerUI$4;

    invoke-direct {v2, p0}, Lcom/com2us/module/newsbanner2/NewsBannerUI$4;-><init>(Lcom/com2us/module/newsbanner2/NewsBannerUI;)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 182
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerView:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 184
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerLayout:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerView:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 185
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerLayout:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->closeView:Landroid/widget/ImageView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, 0x5

    invoke-direct {v3, v5, v5, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 187
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    const/16 v2, 0x11

    invoke-direct {v0, v1, v5, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 189
    .local v0, "tabLayoutParam":Landroid/widget/FrameLayout$LayoutParams;
    packed-switch p2, :pswitch_data_0

    .line 223
    :goto_0
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->tabLayout:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->tabView:Landroid/widget/ImageView;

    iget-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->tabViewParam:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 225
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->mainLayout:Landroid/widget/LinearLayout;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 227
    return-void

    .line 192
    :pswitch_0
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->mainLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 193
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->mainParam:Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x33

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 195
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->mainLayout:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 196
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->mainLayout:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->tabLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 200
    :pswitch_1
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->mainLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 201
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->mainParam:Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x35

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 203
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->mainLayout:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->tabLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 204
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->mainLayout:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 208
    :pswitch_2
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->mainLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 209
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->mainParam:Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x31

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 211
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->mainLayout:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 212
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->mainLayout:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->tabLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 216
    :pswitch_3
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->mainLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 217
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->mainParam:Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x51

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 219
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->mainLayout:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->tabLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 220
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->mainLayout:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 189
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_3
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public destroy()V
    .locals 2

    .prologue
    .line 271
    invoke-virtual {p0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->hide()V

    .line 272
    invoke-virtual {p0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->suspend()V

    .line 274
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->activity:Landroid/app/Activity;

    new-instance v1, Lcom/com2us/module/newsbanner2/NewsBannerUI$5;

    invoke-direct {v1, p0}, Lcom/com2us/module/newsbanner2/NewsBannerUI$5;-><init>(Lcom/com2us/module/newsbanner2/NewsBannerUI;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 282
    return-void
.end method

.method public destroyCloseBannerThread()V
    .locals 1

    .prologue
    .line 605
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->closeBannerThread:Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;

    if-eqz v0, :cond_0

    .line 606
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->closeBannerThread:Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;

    invoke-virtual {v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;->interrupt()V

    .line 607
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->closeBannerThread:Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;

    .line 609
    :cond_0
    return-void
.end method

.method public hide()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 321
    iput-boolean v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->isShowRequested:Z

    .line 323
    iget-boolean v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->enableUI:Z

    if-nez v0, :cond_1

    .line 346
    :cond_0
    :goto_0
    return-void

    .line 324
    :cond_1
    invoke-virtual {p0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->destroyCloseBannerThread()V

    .line 326
    iput-boolean v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->enableUI:Z

    .line 327
    iput-boolean v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->isNewBanner:Z

    .line 328
    const/16 v0, -0x9

    iput v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->animationType:I

    .line 330
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 332
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->activity:Landroid/app/Activity;

    new-instance v1, Lcom/com2us/module/newsbanner2/NewsBannerUI$6;

    invoke-direct {v1, p0}, Lcom/com2us/module/newsbanner2/NewsBannerUI$6;-><init>(Lcom/com2us/module/newsbanner2/NewsBannerUI;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method public initialize()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 125
    invoke-virtual {p0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->suspend()V

    .line 126
    iput-boolean v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->isShowRequested:Z

    .line 127
    iput v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->enalbeUIOnSuspend:I

    .line 128
    const/16 v0, -0x9

    iput v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->animationType:I

    .line 129
    iput v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerIndex:I

    .line 130
    iput-boolean v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->enableUI:Z

    .line 131
    iput-boolean v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->isNewBanner:Z

    .line 133
    invoke-direct {p0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->destroyBitmap()V

    .line 134
    return-void
.end method

.method public isExistBannerData()Z
    .locals 1

    .prologue
    .line 511
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerData:Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public onBannerClicked()V
    .locals 8

    .prologue
    const/4 v3, 0x2

    const/4 v7, 0x1

    .line 748
    invoke-virtual {p0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->destroyCloseBannerThread()V

    .line 750
    iget-object v4, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerData:Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;

    iget-object v1, v4, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;->linkUrl:Ljava/lang/String;

    .line 751
    .local v1, "linkUrl":Ljava/lang/String;
    iget-object v4, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->logger:Lcom/com2us/module/util/Logger;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "[NewsBannerUI][onBannerClicked]"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerData:Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;

    iget-object v6, v6, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;->linkUrl:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/com2us/module/util/Logger;->v(Ljava/lang/String;)V

    .line 755
    if-eqz v1, :cond_2

    iget-object v4, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerData:Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;

    iget-object v4, v4, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;->linkUrl:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_2

    .line 758
    const/16 v4, 0xc

    invoke-static {v4}, Lcom/com2us/module/newsbanner2/NewsBannerData;->getProperty(I)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_3

    .line 759
    iget-object v4, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerData:Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;

    iget v4, v4, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;->reward:I

    if-eq v4, v7, :cond_0

    .line 760
    iget-object v4, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerData:Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;

    iget v4, v4, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;->reward:I

    if-ne v4, v3, :cond_3

    .line 762
    :cond_0
    iget-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->cpi:Lcom/com2us/module/newsbanner2/NewsBannerNetwork$CPI;

    if-eqz v3, :cond_2

    .line 764
    iget-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->rollingThread:Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;

    if-eqz v3, :cond_1

    .line 765
    iget-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->rollingThread:Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;

    invoke-virtual {v3}, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->pause()V

    .line 767
    :cond_1
    new-instance v0, Lcom/com2us/module/newsbanner2/NewsBannerDialog;

    iget-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->activity:Landroid/app/Activity;

    invoke-direct {v0, v3, v1}, Lcom/com2us/module/newsbanner2/NewsBannerDialog;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 768
    .local v0, "dialog":Lcom/com2us/module/newsbanner2/NewsBannerDialog;
    iget-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->cpi:Lcom/com2us/module/newsbanner2/NewsBannerNetwork$CPI;

    iget-object v3, v3, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$CPI;->msg:Ljava/lang/String;

    iget-object v4, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->cpi:Lcom/com2us/module/newsbanner2/NewsBannerNetwork$CPI;

    iget-object v4, v4, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$CPI;->msg_ok:Ljava/lang/String;

    iget-object v5, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->cpi:Lcom/com2us/module/newsbanner2/NewsBannerNetwork$CPI;

    iget-object v5, v5, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$CPI;->msg_cancel:Ljava/lang/String;

    new-instance v6, Lcom/com2us/module/newsbanner2/NewsBannerUI$13;

    invoke-direct {v6, p0, v1}, Lcom/com2us/module/newsbanner2/NewsBannerUI$13;-><init>(Lcom/com2us/module/newsbanner2/NewsBannerUI;Ljava/lang/String;)V

    invoke-virtual {v0, v3, v4, v5, v6}, Lcom/com2us/module/newsbanner2/NewsBannerDialog;->setText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V

    .line 802
    invoke-virtual {v0}, Lcom/com2us/module/newsbanner2/NewsBannerDialog;->show()V

    .line 826
    .end local v0    # "dialog":Lcom/com2us/module/newsbanner2/NewsBannerDialog;
    :cond_2
    :goto_0
    return-void

    .line 808
    :cond_3
    const-string v4, "web"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 810
    iget-object v4, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->rollingThread:Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;

    if-eqz v4, :cond_4

    .line 811
    iget-object v4, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->rollingThread:Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;

    invoke-virtual {v4}, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->pause()V

    .line 812
    :cond_4
    invoke-direct {p0, v1}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->createWebViewDialog(Ljava/lang/String;)V

    .line 820
    :goto_1
    iget-object v4, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->newsBanner:Lcom/com2us/module/newsbanner2/NewsBanner;

    iget-object v5, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerData:Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;

    iget v5, v5, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;->reward:I

    if-ne v5, v7, :cond_5

    const/4 v3, 0x3

    .line 821
    :cond_5
    iget-object v5, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerData:Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;

    iget v5, v5, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;->pid:I

    .line 820
    invoke-virtual {v4, v3, v5}, Lcom/com2us/module/newsbanner2/NewsBanner;->requestToServer(II)V

    goto :goto_0

    .line 816
    :cond_6
    new-instance v2, Landroid/content/Intent;

    const-string v4, "android.intent.action.VIEW"

    iget-object v5, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerData:Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;

    iget-object v5, v5, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;->linkUrl:Ljava/lang/String;

    invoke-static {v5}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    invoke-direct {v2, v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 817
    .local v2, "marketIntent":Landroid/content/Intent;
    iget-object v4, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->activity:Landroid/app/Activity;

    invoke-virtual {v4, v2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_1
.end method

.method public onTabClicked()V
    .locals 1

    .prologue
    .line 550
    invoke-virtual {p0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->destroyCloseBannerThread()V

    .line 552
    iget-boolean v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->isBannerShown:Z

    if-nez v0, :cond_0

    .line 553
    invoke-virtual {p0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->openTab()V

    .line 558
    :goto_0
    return-void

    .line 556
    :cond_0
    invoke-virtual {p0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->closeTab()V

    goto :goto_0
.end method

.method public openTab()V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 561
    iput-boolean v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->isBannerShown:Z

    .line 562
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->rollingThread:Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;

    if-eqz v0, :cond_0

    .line 563
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->rollingThread:Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;

    invoke-virtual {v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI$BannerRollingThread;->resume()V

    .line 564
    :cond_0
    const/4 v0, -0x2

    invoke-direct {p0, v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->startAnimation(I)V

    .line 565
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->newsBanner:Lcom/com2us/module/newsbanner2/NewsBanner;

    invoke-virtual {v0, v2}, Lcom/com2us/module/newsbanner2/NewsBanner;->runNewsBannerCallback(I)V

    .line 566
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->newsBanner:Lcom/com2us/module/newsbanner2/NewsBanner;

    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerData:Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;

    iget v1, v1, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;->pid:I

    invoke-virtual {v0, v2, v1}, Lcom/com2us/module/newsbanner2/NewsBanner;->requestToServer(II)V

    .line 567
    return-void
.end method

.method public responseBannerInfo([Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;Lcom/com2us/module/newsbanner2/NewsBannerNetwork$Setting;Lcom/com2us/module/newsbanner2/NewsBannerNetwork$CPI;)V
    .locals 7
    .param p1, "bannerDataArr"    # [Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;
    .param p2, "setting"    # Lcom/com2us/module/newsbanner2/NewsBannerNetwork$Setting;
    .param p3, "cpi"    # Lcom/com2us/module/newsbanner2/NewsBannerNetwork$CPI;

    .prologue
    const/4 v6, 0x1

    const/4 v2, 0x0

    .line 653
    iput-object p3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->cpi:Lcom/com2us/module/newsbanner2/NewsBannerNetwork$CPI;

    .line 654
    invoke-direct {p0, p1, p2}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->setBannerData([Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;Lcom/com2us/module/newsbanner2/NewsBannerNetwork$Setting;)V

    .line 655
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerBitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    .line 656
    array-length v3, p1

    move v1, v2

    :goto_0
    if-lt v1, v3, :cond_1

    .line 663
    :goto_1
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->logger:Lcom/com2us/module/util/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "[NewsBannerUI][responseBannerInfo]enalbeUIOnSuspend="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->enalbeUIOnSuspend:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",isShowRequested="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v4, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->isShowRequested:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    .line 664
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->newsBanner:Lcom/com2us/module/newsbanner2/NewsBanner;

    invoke-virtual {v1, v2}, Lcom/com2us/module/newsbanner2/NewsBanner;->runNewsBannerCallback(I)V

    .line 665
    iget v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->enalbeUIOnSuspend:I

    if-nez v1, :cond_3

    .line 666
    iget-boolean v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->isShowRequested:Z

    if-eqz v1, :cond_0

    .line 667
    invoke-virtual {p0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->show()V

    .line 677
    :cond_0
    :goto_2
    return-void

    .line 656
    :cond_1
    aget-object v0, p1, v1

    .line 657
    .local v0, "data":Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;
    iget-object v4, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->activity:Landroid/app/Activity;

    iget v5, v0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;->pid:I

    invoke-static {v4, v5}, Lcom/com2us/module/newsbanner2/NewsBannerImage;->isExistPID(Landroid/content/Context;I)Z

    move-result v4

    if-nez v4, :cond_2

    .line 658
    iput-boolean v6, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->isNewBanner:Z

    .line 659
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->logger:Lcom/com2us/module/util/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "[NewsBannerUI][responseBannerInfo]isNewBanner="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v4, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->isNewBanner:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    goto :goto_1

    .line 656
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 669
    .end local v0    # "data":Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;
    :cond_3
    iget v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->enalbeUIOnSuspend:I

    if-ne v1, v6, :cond_0

    .line 670
    invoke-virtual {p0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->show()V

    goto :goto_2
.end method

.method public responseReward(II)V
    .locals 2
    .param p1, "result"    # I
    .param p2, "reward"    # I

    .prologue
    .line 1006
    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    .line 1007
    iget v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->enalbeUIOnSuspend:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 1008
    invoke-virtual {p0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->show()V

    .line 1010
    :cond_0
    return-void
.end method

.method public resume(Z)V
    .locals 2
    .param p1, "isRequestBannerInfo"    # Z

    .prologue
    .line 692
    if-nez p1, :cond_0

    iget v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->enalbeUIOnSuspend:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 693
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->activity:Landroid/app/Activity;

    new-instance v1, Lcom/com2us/module/newsbanner2/NewsBannerUI$11;

    invoke-direct {v1, p0}, Lcom/com2us/module/newsbanner2/NewsBannerUI$11;-><init>(Lcom/com2us/module/newsbanner2/NewsBannerUI;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 704
    :cond_0
    iget-boolean v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->isBannerShown:Z

    invoke-direct {p0, v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->startRollingThread(Z)V

    .line 706
    return-void
.end method

.method public setNewsBannerBitmap(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "pid"    # I
    .param p3, "verticalImgUrl"    # Ljava/lang/String;
    .param p4, "horizonalImgUrl"    # Ljava/lang/String;
    .param p5, "verticalImgHash"    # Ljava/lang/String;
    .param p6, "horizonalImgHash"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/com2us/module/newsbanner2/ImageDataException;,
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 436
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->logger:Lcom/com2us/module/util/Logger;

    const-string v2, "[NewsBannerUI][setNewsBannerBitmap] has been called"

    invoke-virtual {v1, v2}, Lcom/com2us/module/util/Logger;->v(Ljava/lang/String;)V

    .line 437
    iget v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->orientation:I

    packed-switch v1, :pswitch_data_0

    .line 473
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "wrong orientation"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 441
    :pswitch_0
    const/4 v1, 0x0

    :try_start_0
    invoke-static {p1, p2, v1, p3, p5}, Lcom/com2us/module/newsbanner2/NewsBannerImage;->get(Landroid/content/Context;IZLjava/lang/String;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerBitmap:Landroid/graphics/Bitmap;
    :try_end_0
    .catch Lcom/com2us/module/newsbanner2/ImageDataException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 475
    :goto_0
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerBitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    .line 476
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->activity:Landroid/app/Activity;

    new-instance v2, Lcom/com2us/module/newsbanner2/NewsBannerUI$10;

    invoke-direct {v2, p0}, Lcom/com2us/module/newsbanner2/NewsBannerUI$10;-><init>(Lcom/com2us/module/newsbanner2/NewsBannerUI;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 508
    :cond_0
    return-void

    .line 443
    :catch_0
    move-exception v0

    .line 447
    .local v0, "e":Lcom/com2us/module/newsbanner2/ImageDataException;
    throw v0

    .line 448
    .end local v0    # "e":Lcom/com2us/module/newsbanner2/ImageDataException;
    :catch_1
    move-exception v0

    .line 452
    .local v0, "e":Ljava/io/IOException;
    throw v0

    .line 458
    .end local v0    # "e":Ljava/io/IOException;
    :pswitch_1
    const/4 v1, 0x1

    :try_start_1
    invoke-static {p1, p2, v1, p4, p6}, Lcom/com2us/module/newsbanner2/NewsBannerImage;->get(Landroid/content/Context;IZLjava/lang/String;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerBitmap:Landroid/graphics/Bitmap;
    :try_end_1
    .catch Lcom/com2us/module/newsbanner2/ImageDataException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3

    goto :goto_0

    .line 459
    :catch_2
    move-exception v0

    .line 463
    .local v0, "e":Lcom/com2us/module/newsbanner2/ImageDataException;
    throw v0

    .line 464
    .end local v0    # "e":Lcom/com2us/module/newsbanner2/ImageDataException;
    :catch_3
    move-exception v0

    .line 468
    .local v0, "e":Ljava/io/IOException;
    throw v0

    .line 437
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method public show()V
    .locals 8

    .prologue
    const/4 v4, 0x1

    .line 352
    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->logger:Lcom/com2us/module/util/Logger;

    const-string v3, "[NewsBannerUI][show]has been called"

    invoke-virtual {v2, v3}, Lcom/com2us/module/util/Logger;->v(Ljava/lang/String;)V

    .line 353
    iput-boolean v4, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->isShowRequested:Z

    .line 354
    iget-boolean v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->enableUI:Z

    if-eqz v2, :cond_0

    .line 400
    :goto_0
    return-void

    .line 356
    :cond_0
    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerBitmap:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_2

    .line 357
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 358
    .local v0, "curTime":J
    iput-boolean v4, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->enableUI:Z

    .line 359
    iget-boolean v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->isNewBanner:Z

    if-nez v2, :cond_1

    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->setting:Lcom/com2us/module/newsbanner2/NewsBannerNetwork$Setting;

    if-eqz v2, :cond_3

    iget-wide v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->bannerShowTime:J

    sub-long v2, v0, v2

    iget-object v4, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->setting:Lcom/com2us/module/newsbanner2/NewsBannerNetwork$Setting;

    iget v4, v4, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$Setting;->autoShowPeriod:I

    int-to-long v4, v4

    const-wide/16 v6, 0x3e8

    mul-long/2addr v4, v6

    cmp-long v2, v2, v4

    if-lez v2, :cond_3

    .line 360
    :cond_1
    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->logger:Lcom/com2us/module/util/Logger;

    const-string v3, "[NewsBannerUI][show]has been called : OPEN_BANNER_ANIMATION"

    invoke-virtual {v2, v3}, Lcom/com2us/module/util/Logger;->v(Ljava/lang/String;)V

    .line 361
    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->activity:Landroid/app/Activity;

    new-instance v3, Lcom/com2us/module/newsbanner2/NewsBannerUI$7;

    invoke-direct {v3, p0}, Lcom/com2us/module/newsbanner2/NewsBannerUI$7;-><init>(Lcom/com2us/module/newsbanner2/NewsBannerUI;)V

    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 398
    .end local v0    # "curTime":J
    :cond_2
    :goto_1
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->isNewBanner:Z

    goto :goto_0

    .line 380
    .restart local v0    # "curTime":J
    :cond_3
    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->logger:Lcom/com2us/module/util/Logger;

    const-string v3, "[NewsBannerUI][show]has been called : OPEN_TAB_ANIMATION"

    invoke-virtual {v2, v3}, Lcom/com2us/module/util/Logger;->v(Ljava/lang/String;)V

    .line 381
    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->activity:Landroid/app/Activity;

    new-instance v3, Lcom/com2us/module/newsbanner2/NewsBannerUI$8;

    invoke-direct {v3, p0}, Lcom/com2us/module/newsbanner2/NewsBannerUI$8;-><init>(Lcom/com2us/module/newsbanner2/NewsBannerUI;)V

    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_1
.end method

.method public startCloseBannerThread()V
    .locals 1

    .prologue
    .line 598
    invoke-virtual {p0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->destroyCloseBannerThread()V

    .line 599
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->closeBannerThread:Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;

    if-nez v0, :cond_0

    .line 600
    new-instance v0, Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;

    invoke-direct {v0, p0}, Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;-><init>(Lcom/com2us/module/newsbanner2/NewsBannerUI;)V

    iput-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->closeBannerThread:Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;

    .line 601
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->closeBannerThread:Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;

    invoke-virtual {v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI$CloseBannerThread;->start()V

    .line 603
    :cond_0
    return-void
.end method

.method public suspend()V
    .locals 2

    .prologue
    .line 710
    invoke-direct {p0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->destroyRollingThread()V

    .line 711
    invoke-virtual {p0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->destroyCloseBannerThread()V

    .line 712
    iget-boolean v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->enableUI:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    iput v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->enalbeUIOnSuspend:I

    .line 714
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI;->activity:Landroid/app/Activity;

    new-instance v1, Lcom/com2us/module/newsbanner2/NewsBannerUI$12;

    invoke-direct {v1, p0}, Lcom/com2us/module/newsbanner2/NewsBannerUI$12;-><init>(Lcom/com2us/module/newsbanner2/NewsBannerUI;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 723
    return-void

    .line 712
    :cond_0
    const/4 v0, -0x1

    goto :goto_0
.end method
