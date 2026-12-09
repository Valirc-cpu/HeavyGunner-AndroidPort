.class public Lcom/com2us/module/newsbanner2/NewsBanner;
.super Lcom/com2us/module/AppStateAdapter;
.source "NewsBanner.java"

# interfaces
.implements Lcom/com2us/module/Modulable;
.implements Lcom/com2us/module/newsbanner2/NewsBannerNetwork$NetworkListener;
.implements Lcom/com2us/module/newsbanner2/NewsBannerHeader;


# static fields
.field public static final BANNER_POSITION_CEILING_CENTER:I = 0x1

.field public static final BANNER_POSITION_GROUND_CENTER:I = 0x2

.field public static final BANNER_POSITION_TOP_LEFT:I = 0x4

.field public static final BANNER_POSITION_TOP_RIGHT:I = 0x3

.field protected static final POST_NEWSBANNER_CLOSE:I = 0x2

.field protected static final POST_NEWSBANNER_CPI_SUCCESS:I = 0x3e8

.field protected static final POST_NEWSBANNER_FAIL_BACKOFFICE:I = -0x3

.field protected static final POST_NEWSBANNER_FAIL_CONNECT_ERROR:I = -0x2

.field protected static final POST_NEWSBANNER_FAIL_HTTP_ERROR:I = -0x1

.field protected static final POST_NEWSBANNER_FAIL_IMAGE_DATA:I = -0x6

.field protected static final POST_NEWSBANNER_FAIL_NO_BANNER:I = -0x4

.field protected static final POST_NEWSBANNER_FAIL_NO_HUBUID:I = -0x5

.field protected static final POST_NEWSBANNER_OPEN:I = 0x1

.field protected static final POST_NEWSBANNER_SUCCESS_READY:I


# instance fields
.field private activity:Landroid/app/Activity;

.field private appIdForIdentity:Ljava/lang/String;

.field private bannerNetwork:Lcom/com2us/module/newsbanner2/NewsBannerNetwork;

.field private bannerOffset:I

.field private bannerPosition:I

.field private bannerUI:Lcom/com2us/module/newsbanner2/NewsBannerUI;

.field private hubUID:Ljava/lang/String;

.field private isCreatedUI:Z

.field isExistCPIBannerForNetworkGame:Z

.field private isRequestReward:Z

.field private isShownUI:Z

.field private isSuspended:Z

.field private jniNewsBannerCPICallback:I

.field private jniNewsBannerCallback:I

.field private logger:Lcom/com2us/module/util/Logger;

.field private newsBannerCallback:Lcom/com2us/module/newsbanner2/NewsBannerCallBack;

.field private viewEx:Lcom/com2us/module/view/SurfaceViewWrapper;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 1
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    const/4 v0, 0x0

    .line 70
    invoke-direct {p0}, Lcom/com2us/module/AppStateAdapter;-><init>()V

    .line 25
    iput v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->jniNewsBannerCallback:I

    .line 27
    iput v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->jniNewsBannerCPICallback:I

    .line 47
    iput-boolean v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->isSuspended:Z

    .line 48
    iput-boolean v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->isCreatedUI:Z

    .line 49
    iput-boolean v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->isShownUI:Z

    .line 236
    iput-boolean v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->isRequestReward:Z

    .line 414
    iput-boolean v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->isExistCPIBannerForNetworkGame:Z

    .line 71
    iput-object p1, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->activity:Landroid/app/Activity;

    .line 72
    const-string v0, "NewsBanner2"

    invoke-static {v0}, Lcom/com2us/module/util/LoggerGroup;->createLogger(Ljava/lang/String;)Lcom/com2us/module/util/Logger;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->logger:Lcom/com2us/module/util/Logger;

    .line 73
    invoke-static {p1}, Lcom/com2us/module/newsbanner2/NewsBannerData;->create(Landroid/app/Activity;)V

    .line 74
    invoke-static {p1}, Lcom/com2us/module/newsbanner2/NewsBannerProperties;->loadProperties(Landroid/content/Context;)V

    .line 76
    new-instance v0, Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-direct {v0, p0, p1}, Lcom/com2us/module/newsbanner2/NewsBannerUI;-><init>(Lcom/com2us/module/newsbanner2/NewsBanner;Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->bannerUI:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    .line 77
    new-instance v0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;

    invoke-direct {v0, p0, p0, p1}, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;-><init>(Lcom/com2us/module/newsbanner2/NewsBanner;Lcom/com2us/module/newsbanner2/NewsBannerNetwork$NetworkListener;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->bannerNetwork:Lcom/com2us/module/newsbanner2/NewsBannerNetwork;

    .line 79
    sget-boolean v0, Lcom/com2us/module/newsbanner2/Constants$Network;->HUB_LOGIN:Z

    if-eqz v0, :cond_0

    .line 80
    const-string v0, "HUB_TMP_UID"

    invoke-static {v0}, Lcom/com2us/module/newsbanner2/NewsBannerData;->setHubId(Ljava/lang/String;)V

    .line 84
    :cond_0
    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Lcom/com2us/module/view/SurfaceViewWrapper;)V
    .locals 0
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "view"    # Lcom/com2us/module/view/SurfaceViewWrapper;

    .prologue
    .line 87
    invoke-direct {p0, p1}, Lcom/com2us/module/newsbanner2/NewsBanner;-><init>(Landroid/app/Activity;)V

    .line 88
    iput-object p2, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->viewEx:Lcom/com2us/module/view/SurfaceViewWrapper;

    .line 89
    invoke-direct {p0}, Lcom/com2us/module/newsbanner2/NewsBanner;->newsBannerCInit()V

    .line 90
    return-void
.end method

.method static synthetic access$0(Lcom/com2us/module/newsbanner2/NewsBanner;)I
    .locals 1

    .prologue
    .line 27
    iget v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->jniNewsBannerCPICallback:I

    return v0
.end method

.method static synthetic access$1(Lcom/com2us/module/newsbanner2/NewsBanner;III)V
    .locals 0

    .prologue
    .line 59
    invoke-direct {p0, p1, p2, p3}, Lcom/com2us/module/newsbanner2/NewsBanner;->newsBannerCPICallback(III)V

    return-void
.end method

.method static synthetic access$2(Lcom/com2us/module/newsbanner2/NewsBanner;)I
    .locals 1

    .prologue
    .line 25
    iget v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->jniNewsBannerCallback:I

    return v0
.end method

.method static synthetic access$3(Lcom/com2us/module/newsbanner2/NewsBanner;II)V
    .locals 0

    .prologue
    .line 58
    invoke-direct {p0, p1, p2}, Lcom/com2us/module/newsbanner2/NewsBanner;->newsBannerCallback(II)V

    return-void
.end method

.method static synthetic access$4(Lcom/com2us/module/newsbanner2/NewsBanner;)Lcom/com2us/module/newsbanner2/NewsBannerUI;
    .locals 1

    .prologue
    .line 66
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->bannerUI:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    return-object v0
.end method

.method static synthetic access$5(Lcom/com2us/module/newsbanner2/NewsBanner;)Z
    .locals 1

    .prologue
    .line 317
    invoke-direct {p0}, Lcom/com2us/module/newsbanner2/NewsBanner;->requestReward()Z

    move-result v0

    return v0
.end method

.method private native newsBannerCInit()V
.end method

.method private native newsBannerCPICallback(III)V
.end method

.method private native newsBannerCallback(II)V
.end method

.method private newsBannerSetHubUID(J)V
    .locals 3
    .param p1, "hubUID"    # J

    .prologue
    .line 350
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->logger:Lcom/com2us/module/util/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[NewsBanner][newsBannerSetHubUID]hubUID="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    .line 352
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/com2us/module/newsbanner2/NewsBanner;->newsBannerSetHubUID(Ljava/lang/String;)V

    .line 353
    return-void
.end method

.method private requestReward()Z
    .locals 8

    .prologue
    .line 318
    iget-object v6, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->bannerNetwork:Lcom/com2us/module/newsbanner2/NewsBannerNetwork;

    invoke-virtual {v6}, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->getClickedBannerPidList()Ljava/util/ArrayList;

    move-result-object v3

    .line 319
    .local v3, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const/4 v2, 0x0

    .line 320
    .local v2, "isRequested":Z
    const/4 v0, 0x0

    .line 321
    .local v0, "count":I
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-lez v6, :cond_0

    .line 323
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_1

    .line 336
    :cond_0
    return v2

    .line 323
    :cond_1
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 325
    .local v4, "pid":Ljava/lang/String;
    :try_start_0
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 326
    .local v5, "pid_int":I
    const/4 v7, 0x4

    invoke-virtual {p0, v7, v5}, Lcom/com2us/module/newsbanner2/NewsBanner;->requestToServer(II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 328
    if-nez v0, :cond_2

    const/4 v2, 0x1

    .line 329
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 330
    .end local v5    # "pid_int":I
    :catch_0
    move-exception v1

    .line 331
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method


# virtual methods
.method public destroy()V
    .locals 1

    .prologue
    .line 379
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->bannerUI:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-virtual {v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->destroy()V

    .line 380
    return-void
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 357
    const-string v0, "NewsBanner2"

    return-object v0
.end method

.method public getPermission()[Ljava/lang/String;
    .locals 1

    .prologue
    .line 384
    sget-object v0, Lcom/com2us/module/newsbanner2/Constants;->PERMISSION:[Ljava/lang/String;

    return-object v0
.end method

.method public getVersion()Ljava/lang/String;
    .locals 1

    .prologue
    .line 362
    sget-object v0, Lcom/com2us/module/newsbanner2/Constants;->Version:Ljava/lang/String;

    return-object v0
.end method

.method public newsBannerDestroy()V
    .locals 2

    .prologue
    .line 341
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->logger:Lcom/com2us/module/util/Logger;

    const-string v1, "[NewsBanner][newsBannerDestroy] has been called!"

    invoke-virtual {v0, v1}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    .line 342
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->bannerUI:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-virtual {v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->destroy()V

    .line 343
    return-void
.end method

.method public newsBannerHide()V
    .locals 2

    .prologue
    .line 224
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->logger:Lcom/com2us/module/util/Logger;

    const-string v1, "[NewsBanner][newsBannerHide] has been called!"

    invoke-virtual {v0, v1}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    .line 226
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->bannerUI:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-virtual {v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->hide()V

    .line 228
    return-void
.end method

.method public newsBannerInit(IIII)V
    .locals 1
    .param p1, "orientation"    # I
    .param p2, "position"    # I
    .param p3, "offsetVal"    # I
    .param p4, "cb"    # I

    .prologue
    .line 170
    iput p4, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->jniNewsBannerCallback:I

    .line 172
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/com2us/module/newsbanner2/NewsBanner;->newsBannerInit(IIILcom/com2us/module/newsbanner2/NewsBannerCallBack;)V

    .line 173
    return-void
.end method

.method public newsBannerInit(IIILcom/com2us/module/newsbanner2/NewsBannerCallBack;)V
    .locals 9
    .param p1, "orientation"    # I
    .param p2, "position"    # I
    .param p3, "offsetVal"    # I
    .param p4, "cb"    # Lcom/com2us/module/newsbanner2/NewsBannerCallBack;

    .prologue
    const/4 v8, 0x1

    const/4 v7, 0x0

    .line 177
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->logger:Lcom/com2us/module/util/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[NesBanner][newsBannerInit]orientation="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",position="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",offsetVal="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    .line 178
    iput-object p4, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->newsBannerCallback:Lcom/com2us/module/newsbanner2/NewsBannerCallBack;

    .line 180
    iput p2, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->bannerPosition:I

    .line 181
    iget v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->bannerPosition:I

    if-eq v0, v8, :cond_0

    .line 182
    iget v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->bannerPosition:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 183
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Only BANNER_POSITION_CEILING_CENTER, BANNER_POSITION_GROUND_CENTER Positions are Supported"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 185
    :cond_0
    iput p3, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->bannerOffset:I

    .line 187
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->bannerUI:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-virtual {v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->initialize()V

    .line 188
    iget-object v6, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->activity:Landroid/app/Activity;

    new-instance v0, Lcom/com2us/module/newsbanner2/NewsBanner$3;

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/com2us/module/newsbanner2/NewsBanner$3;-><init>(Lcom/com2us/module/newsbanner2/NewsBanner;IIILcom/com2us/module/newsbanner2/NewsBannerCallBack;)V

    invoke-virtual {v6, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 201
    iput-boolean v7, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->isSuspended:Z

    .line 202
    iput-boolean v8, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->isCreatedUI:Z

    .line 203
    iput-boolean v7, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->isShownUI:Z

    .line 204
    return-void
.end method

.method public newsBannerResume()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 239
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->logger:Lcom/com2us/module/util/Logger;

    const-string v2, "[NewsBanner][newsBannerResume] has been called! "

    invoke-virtual {v1, v2}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    .line 242
    const/4 v0, 0x0

    .line 243
    .local v0, "isRequestBannerInfo":Z
    iget-boolean v1, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->isSuspended:Z

    if-eqz v1, :cond_2

    .line 245
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->bannerUI:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-virtual {v1}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->isExistBannerData()Z

    move-result v1

    if-nez v1, :cond_3

    .line 247
    const/4 v0, 0x1

    .line 248
    invoke-virtual {p0, v3, v3}, Lcom/com2us/module/newsbanner2/NewsBanner;->requestToServer(II)V

    .line 307
    :cond_0
    :goto_0
    if-eqz v0, :cond_1

    .line 309
    invoke-virtual {p0}, Lcom/com2us/module/newsbanner2/NewsBanner;->newsBannerHide()V

    .line 311
    :cond_1
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->bannerUI:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-virtual {v1, v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->resume(Z)V

    .line 315
    :cond_2
    iput-boolean v3, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->isSuspended:Z

    .line 316
    return-void

    .line 293
    :cond_3
    invoke-direct {p0}, Lcom/com2us/module/newsbanner2/NewsBanner;->requestReward()Z

    move-result v1

    if-nez v1, :cond_4

    .line 294
    iget-boolean v1, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->isExistCPIBannerForNetworkGame:Z

    if-eqz v1, :cond_0

    .line 295
    const/4 v0, 0x1

    .line 297
    invoke-virtual {p0, v3, v3}, Lcom/com2us/module/newsbanner2/NewsBanner;->requestToServer(II)V

    goto :goto_0

    .line 302
    :cond_4
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->isRequestReward:Z

    .line 303
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public newsBannerRotate(I)V
    .locals 4
    .param p1, "orientation"    # I

    .prologue
    .line 217
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->logger:Lcom/com2us/module/util/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[NewsBanner][newsBannerRotate] has been called! : orientation="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    .line 218
    iget-boolean v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->isCreatedUI:Z

    if-nez v0, :cond_0

    .line 221
    :goto_0
    return-void

    .line 219
    :cond_0
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->bannerUI:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-virtual {v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->destroy()V

    .line 220
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->bannerUI:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    iget v1, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->bannerPosition:I

    iget v2, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->bannerOffset:I

    iget-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->newsBannerCallback:Lcom/com2us/module/newsbanner2/NewsBannerCallBack;

    invoke-virtual {v0, p1, v1, v2, v3}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->createUI(IIILcom/com2us/module/newsbanner2/NewsBannerCallBack;)V

    goto :goto_0
.end method

.method newsBannerSetCPICallvack(I)V
    .locals 0
    .param p1, "cb"    # I

    .prologue
    .line 93
    iput p1, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->jniNewsBannerCPICallback:I

    .line 94
    return-void
.end method

.method public newsBannerSetHubUID(Ljava/lang/String;)V
    .locals 0
    .param p1, "hubUID"    # Ljava/lang/String;

    .prologue
    .line 347
    invoke-static {p1}, Lcom/com2us/module/newsbanner2/NewsBannerData;->setHubId(Ljava/lang/String;)V

    .line 348
    return-void
.end method

.method public newsBannerShow()V
    .locals 2

    .prologue
    .line 208
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->logger:Lcom/com2us/module/util/Logger;

    const-string v1, "[NewsBanner][newsBannerShow] has been called!"

    invoke-virtual {v0, v1}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    .line 211
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->bannerUI:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-virtual {v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->show()V

    .line 213
    return-void
.end method

.method public newsBannerSuspend()V
    .locals 2

    .prologue
    .line 231
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->logger:Lcom/com2us/module/util/Logger;

    const-string v1, "[NewsBanner][newsBannerSuspend] has been called!"

    invoke-virtual {v0, v1}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    .line 232
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->bannerUI:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-virtual {v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->suspend()V

    .line 233
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->isSuspended:Z

    .line 234
    return-void
.end method

.method requestToServer(II)V
    .locals 1
    .param p1, "type"    # I
    .param p2, "pid"    # I

    .prologue
    .line 388
    if-nez p1, :cond_0

    .line 389
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->isExistCPIBannerForNetworkGame:Z

    .line 391
    :cond_0
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->bannerNetwork:Lcom/com2us/module/newsbanner2/NewsBannerNetwork;

    invoke-virtual {v0, p1, p2}, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->request(II)V

    .line 392
    return-void
.end method

.method public responseBannerInfo([Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;Lcom/com2us/module/newsbanner2/NewsBannerNetwork$Setting;Lcom/com2us/module/newsbanner2/NewsBannerNetwork$CPI;)V
    .locals 5
    .param p1, "bannerDataArr"    # [Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;
    .param p2, "setting"    # Lcom/com2us/module/newsbanner2/NewsBannerNetwork$Setting;
    .param p3, "cpi"    # Lcom/com2us/module/newsbanner2/NewsBannerNetwork$CPI;

    .prologue
    .line 417
    if-eqz p1, :cond_0

    .line 418
    array-length v2, p1

    const/4 v1, 0x0

    :goto_0
    if-lt v1, v2, :cond_1

    .line 427
    :cond_0
    :goto_1
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->bannerUI:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-virtual {v1, p1, p2, p3}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->responseBannerInfo([Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;Lcom/com2us/module/newsbanner2/NewsBannerNetwork$Setting;Lcom/com2us/module/newsbanner2/NewsBannerNetwork$CPI;)V

    .line 428
    return-void

    .line 418
    :cond_1
    aget-object v0, p1, v1

    .line 420
    .local v0, "data":Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;
    iget v3, v0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$BannerData;->reward:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_2

    .line 421
    iget-object v1, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->logger:Lcom/com2us/module/util/Logger;

    const-string v2, "[NewsBanner][responseBannerInfo]isExistCPIBanner"

    invoke-virtual {v1, v2}, Lcom/com2us/module/util/Logger;->v(Ljava/lang/String;)V

    .line 422
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->isExistCPIBannerForNetworkGame:Z

    goto :goto_1

    .line 418
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public responseReward(II)V
    .locals 2
    .param p1, "result"    # I
    .param p2, "reward"    # I

    .prologue
    const/4 v1, 0x0

    .line 398
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 399
    const/16 v0, 0x3e8

    invoke-virtual {p0, v0, p2}, Lcom/com2us/module/newsbanner2/NewsBanner;->runNewsBannerCallback(II)V

    .line 401
    iget-boolean v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->isRequestReward:Z

    if-eqz v0, :cond_0

    .line 402
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->bannerUI:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-virtual {v0}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->hide()V

    .line 404
    invoke-virtual {p0, v1, v1}, Lcom/com2us/module/newsbanner2/NewsBanner;->requestToServer(II)V

    .line 405
    iput-boolean v1, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->isRequestReward:Z

    .line 412
    :cond_0
    :goto_0
    return-void

    .line 410
    :cond_1
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->bannerUI:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-virtual {v0, p1, p2}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->responseReward(II)V

    goto :goto_0
.end method

.method runNewsBannerCallback(I)V
    .locals 2
    .param p1, "type"    # I

    .prologue
    .line 97
    const/16 v0, 0x3e8

    if-ne p1, v0, :cond_0

    .line 98
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "[NewsBanner][runNewsBannerCallback]"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 99
    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/com2us/module/newsbanner2/NewsBanner;->runNewsBannerCallback(II)V

    .line 100
    return-void
.end method

.method runNewsBannerCallback(II)V
    .locals 3
    .param p1, "type"    # I
    .param p2, "reward"    # I

    .prologue
    .line 103
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->logger:Lcom/com2us/module/util/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[NesBanner][runNewsBannerCallback]has been called : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/com2us/module/util/Logger;->v(Ljava/lang/String;)V

    .line 104
    iget v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->jniNewsBannerCallback:I

    if-eqz v0, :cond_2

    .line 105
    const/16 v0, 0x3e8

    if-ne p1, v0, :cond_1

    .line 106
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->viewEx:Lcom/com2us/module/view/SurfaceViewWrapper;

    new-instance v1, Lcom/com2us/module/newsbanner2/NewsBanner$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/com2us/module/newsbanner2/NewsBanner$1;-><init>(Lcom/com2us/module/newsbanner2/NewsBanner;II)V

    invoke-virtual {v0, v1}, Lcom/com2us/module/view/SurfaceViewWrapper;->queueEvent(Ljava/lang/Runnable;)V

    .line 168
    :cond_0
    :goto_0
    return-void

    .line 117
    :cond_1
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->logger:Lcom/com2us/module/util/Logger;

    const-string v1, "[NesBanner][runNewsBannerCallback]has been called : jniNewsBannerCallback"

    invoke-virtual {v0, v1}, Lcom/com2us/module/util/Logger;->v(Ljava/lang/String;)V

    .line 118
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->viewEx:Lcom/com2us/module/view/SurfaceViewWrapper;

    new-instance v1, Lcom/com2us/module/newsbanner2/NewsBanner$2;

    invoke-direct {v1, p0, p1}, Lcom/com2us/module/newsbanner2/NewsBanner$2;-><init>(Lcom/com2us/module/newsbanner2/NewsBanner;I)V

    invoke-virtual {v0, v1}, Lcom/com2us/module/view/SurfaceViewWrapper;->queueEvent(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 128
    :cond_2
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->newsBannerCallback:Lcom/com2us/module/newsbanner2/NewsBannerCallBack;

    if-eqz v0, :cond_0

    .line 129
    sparse-switch p1, :sswitch_data_0

    goto :goto_0

    .line 164
    :sswitch_0
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->newsBannerCallback:Lcom/com2us/module/newsbanner2/NewsBannerCallBack;

    invoke-interface {v0}, Lcom/com2us/module/newsbanner2/NewsBannerCallBack;->POST_NEWSBANNER_FAIL_IMAGE_DATA()V

    goto :goto_0

    .line 131
    :sswitch_1
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->newsBannerCallback:Lcom/com2us/module/newsbanner2/NewsBannerCallBack;

    invoke-interface {v0}, Lcom/com2us/module/newsbanner2/NewsBannerCallBack;->POST_NEWSBANNER_SUCCESS_READY()V

    goto :goto_0

    .line 134
    :sswitch_2
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->newsBannerCallback:Lcom/com2us/module/newsbanner2/NewsBannerCallBack;

    invoke-interface {v0}, Lcom/com2us/module/newsbanner2/NewsBannerCallBack;->POST_NEWSBANNER_FAIL_HTTP_ERROR()V

    goto :goto_0

    .line 137
    :sswitch_3
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->newsBannerCallback:Lcom/com2us/module/newsbanner2/NewsBannerCallBack;

    invoke-interface {v0}, Lcom/com2us/module/newsbanner2/NewsBannerCallBack;->POST_NEWSBANNER_FAIL_CONNECT_ERROR()V

    goto :goto_0

    .line 140
    :sswitch_4
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->newsBannerCallback:Lcom/com2us/module/newsbanner2/NewsBannerCallBack;

    invoke-interface {v0}, Lcom/com2us/module/newsbanner2/NewsBannerCallBack;->POST_NEWSBANNER_FAIL_BACKOFFICE()V

    goto :goto_0

    .line 143
    :sswitch_5
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->newsBannerCallback:Lcom/com2us/module/newsbanner2/NewsBannerCallBack;

    invoke-interface {v0}, Lcom/com2us/module/newsbanner2/NewsBannerCallBack;->POST_NEWSBANNER_FAIL_NO_BANNER()V

    goto :goto_0

    .line 146
    :sswitch_6
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->newsBannerCallback:Lcom/com2us/module/newsbanner2/NewsBannerCallBack;

    invoke-interface {v0}, Lcom/com2us/module/newsbanner2/NewsBannerCallBack;->POST_NEWSBANNER_OPEN()V

    goto :goto_0

    .line 149
    :sswitch_7
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->newsBannerCallback:Lcom/com2us/module/newsbanner2/NewsBannerCallBack;

    invoke-interface {v0}, Lcom/com2us/module/newsbanner2/NewsBannerCallBack;->POST_NEWSBANNER_CLOSE()V

    goto :goto_0

    .line 152
    :sswitch_8
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->newsBannerCallback:Lcom/com2us/module/newsbanner2/NewsBannerCallBack;

    invoke-interface {v0}, Lcom/com2us/module/newsbanner2/NewsBannerCallBack;->POST_NEWSBANNER_FAIL_NO_HUBUID()V

    goto :goto_0

    .line 161
    :sswitch_9
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->newsBannerCallback:Lcom/com2us/module/newsbanner2/NewsBannerCallBack;

    invoke-interface {v0, p2}, Lcom/com2us/module/newsbanner2/NewsBannerCallBack;->POST_NEWSBANNER_SUCCESS_CPI(I)V

    goto :goto_0

    .line 129
    nop

    :sswitch_data_0
    .sparse-switch
        -0x6 -> :sswitch_0
        -0x5 -> :sswitch_8
        -0x4 -> :sswitch_5
        -0x3 -> :sswitch_4
        -0x2 -> :sswitch_3
        -0x1 -> :sswitch_2
        0x0 -> :sswitch_1
        0x1 -> :sswitch_6
        0x2 -> :sswitch_7
        0x3e8 -> :sswitch_9
    .end sparse-switch
.end method

.method public setAppIdForIdentity(Ljava/lang/String;)V
    .locals 0
    .param p1, "appid"    # Ljava/lang/String;

    .prologue
    .line 373
    iput-object p1, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->appIdForIdentity:Ljava/lang/String;

    .line 374
    invoke-static {p1}, Lcom/com2us/module/newsbanner2/NewsBannerData;->setAppid(Ljava/lang/String;)V

    .line 375
    return-void
.end method

.method public setLogged(Z)V
    .locals 3
    .param p1, "b"    # Z

    .prologue
    .line 367
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->logger:Lcom/com2us/module/util/Logger;

    invoke-virtual {v0, p1}, Lcom/com2us/module/util/Logger;->setLogged(Z)V

    .line 368
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner;->logger:Lcom/com2us/module/util/Logger;

    const-string v1, "NewsBanner2"

    const-string v2, "Enable Logging"

    invoke-virtual {v0, v1, v2}, Lcom/com2us/module/util/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 369
    return-void
.end method
