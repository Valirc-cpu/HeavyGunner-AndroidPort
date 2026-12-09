.class public Lcom/com2us/wrapper/module/Notice;
.super Ljava/lang/Object;
.source "Notice.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/wrapper/module/Notice$Banner;,
        Lcom/com2us/wrapper/module/Notice$NoticeView;,
        Lcom/com2us/wrapper/module/Notice$PropertyUtil;
    }
.end annotation


# static fields
.field private static final ACTION:I = 0x1

.field private static CLOSEBUTTON:Ljava/lang/String; = null

.field private static GAME_ORIGINAL_HEIGHT:I = 0x0

.field private static GAME_ORIGINAL_WIDTH:I = 0x0

.field private static final HORIZONTAL:I = 0x1

.field private static ISCONNECTED:I = 0x0

.field private static ISOPENED:I = 0x0

.field private static final LOCATION_BOTTOM:I = 0x1

.field private static final LOCATION_BOTTOMLEFT:I = 0x3

.field private static final LOCATION_CEILINGCENTER:I = 0x5

.field private static final LOCATION_CEILINGLEFT:I = 0x6

.field private static final LOCATION_CEILINGRIGHT:I = 0x4

.field private static final LOCATION_GROUNDCENTER:I = 0x8

.field private static final LOCATION_GROUNDLEFT:I = 0x9

.field private static final LOCATION_GROUNDRIGHT:I = 0x7

.field private static final LOCATION_TOP:I = 0x0

.field private static final LOCATION_TOPLEFT:I = 0x2

.field private static final LOG:Z = false

.field private static final LOG_TAG:Ljava/lang/String; = "Notice"

.field private static NEWSBUTTON_IN:Ljava/lang/String; = null

.field private static NEWSBUTTON_OUT:Ljava/lang/String; = null

.field private static NOTICE_URL:Ljava/lang/String; = null

.field private static final OPEN:I = 0x2

.field private static final ORIENTATION_0:I = 0x0

.field private static final ORIENTATION_180:I = 0x2

.field private static final ORIENTATION_270:I = 0x4

.field private static final ORIENTATION_90:I = 0x1

.field private static final ORIENTATION_PAD:I = 0x5

.field private static final PAD:I = 0x2

.field private static final POST_NOTICE_FAIL_ACTION_SEND:I = -0x4

.field private static final POST_NOTICE_FAIL_BACKOFFICE:I = -0x3

.field private static final POST_NOTICE_FAIL_CONNECT_ERROR:I = -0x2

.field private static final POST_NOTICE_FAIL_HTTP_ERROR:I = -0x1

.field private static final POST_NOTICE_SUCCESS_ACTION:I = 0x1

.field private static final POST_NOTICE_SUCCESS_READY:I = 0x0

.field private static final POST_NOTICE_SUCCESS_RELOAD:I = 0x2

.field private static final POST_NOTICE_SUCCESS_REWARD:I = 0x3

.field private static final REQUEST:I = 0x0

.field private static TestAppID:Ljava/lang/String; = null

.field public static final VERSION:I = 0x99

.field private static final VERTICAL:I

.field private static activity:Landroid/app/Activity;

.field private static banner:[Lcom/com2us/wrapper/module/Notice$Banner;

.field private static bannerImg:Landroid/graphics/Bitmap;

.field private static bannerLayoutHeight:I

.field private static bannerLayoutWidth:I

.field private static bannerLocation:I

.field private static bannerNum:I

.field private static bid:I

.field private static bottomMargin:I

.field private static count:I

.field private static daily:I

.field private static delay:I

.field private static density:F

.field private static deviceState:I

.field private static glView:Landroid/opengl/GLSurfaceView;

.field private static initialResult:Z

.field private static isUseTestServer:Z

.field private static leftMargin:I

.field private static newsButtonHeight:I

.field private static newsButtonWidth:I

.field private static offsetBottom:I

.field private static offsetLeft:I

.field private static offsetRight:I

.field private static offsetTop:I

.field private static pid:I

.field private static propertiesThread:Ljava/lang/Thread;

.field private static propertyUtil:Lcom/com2us/wrapper/module/Notice$PropertyUtil;

.field private static reward:I

.field private static rewardThread:Ljava/lang/Thread;

.field private static rewardlimit:J

.field private static rightMargin:I

.field private static rollingDelay:I

.field private static screenHeight:I

.field private static screenWidth:I

.field private static sendThread:Ljava/lang/Thread;

.field private static topMargin:I

.field private static usePublic:Z


# instance fields
.field private bannerLayout:Landroid/widget/FrameLayout;

.field private closeButton:Lcom/com2us/wrapper/module/Notice$NoticeView;

.field private isAnimation:Z

.field private isBannerCreated:Z

.field private isBannerVisible:Z

.field private mHandler:Landroid/os/Handler;

.field private newsButton:Lcom/com2us/wrapper/module/Notice$NoticeView;

.field private newsLayout:Landroid/widget/FrameLayout;

.field private noticeBanner:Lcom/com2us/wrapper/module/Notice$NoticeView;

.field private noticeBar:Landroid/widget/LinearLayout;

.field private rHandler:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x0

    .line 169
    sput v2, Lcom/com2us/wrapper/module/Notice;->deviceState:I

    .line 182
    sput v2, Lcom/com2us/wrapper/module/Notice;->bannerLocation:I

    .line 193
    sput-boolean v2, Lcom/com2us/wrapper/module/Notice;->initialResult:Z

    .line 195
    sput v2, Lcom/com2us/wrapper/module/Notice;->offsetTop:I

    .line 196
    sput v2, Lcom/com2us/wrapper/module/Notice;->offsetBottom:I

    .line 197
    sput v2, Lcom/com2us/wrapper/module/Notice;->offsetLeft:I

    .line 198
    sput v2, Lcom/com2us/wrapper/module/Notice;->offsetRight:I

    .line 200
    sput v2, Lcom/com2us/wrapper/module/Notice;->leftMargin:I

    .line 201
    sput v2, Lcom/com2us/wrapper/module/Notice;->topMargin:I

    .line 202
    sput v2, Lcom/com2us/wrapper/module/Notice;->rightMargin:I

    .line 203
    sput v2, Lcom/com2us/wrapper/module/Notice;->bottomMargin:I

    .line 205
    const/4 v0, 0x1

    sput v0, Lcom/com2us/wrapper/module/Notice;->ISOPENED:I

    .line 206
    sput v2, Lcom/com2us/wrapper/module/Notice;->ISCONNECTED:I

    .line 208
    sput v2, Lcom/com2us/wrapper/module/Notice;->count:I

    .line 209
    const/16 v0, 0xa

    sput v0, Lcom/com2us/wrapper/module/Notice;->delay:I

    .line 210
    sput v2, Lcom/com2us/wrapper/module/Notice;->daily:I

    .line 211
    const-wide/32 v0, 0x5265c00

    sput-wide v0, Lcom/com2us/wrapper/module/Notice;->rewardlimit:J

    .line 212
    sput-object v3, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    .line 214
    sput v2, Lcom/com2us/wrapper/module/Notice;->pid:I

    .line 215
    sput v2, Lcom/com2us/wrapper/module/Notice;->bid:I

    .line 216
    const-string v0, ""

    sput-object v0, Lcom/com2us/wrapper/module/Notice;->NOTICE_URL:Ljava/lang/String;

    .line 217
    sput-object v3, Lcom/com2us/wrapper/module/Notice;->bannerImg:Landroid/graphics/Bitmap;

    .line 218
    sput v2, Lcom/com2us/wrapper/module/Notice;->reward:I

    .line 220
    const/4 v0, 0x7

    sput v0, Lcom/com2us/wrapper/module/Notice;->rollingDelay:I

    .line 221
    sput v2, Lcom/com2us/wrapper/module/Notice;->bannerNum:I

    .line 225
    const-string v0, "imgNotice_News_In.png"

    sput-object v0, Lcom/com2us/wrapper/module/Notice;->NEWSBUTTON_IN:Ljava/lang/String;

    .line 226
    const-string v0, "imgNotice_News_Out.png"

    sput-object v0, Lcom/com2us/wrapper/module/Notice;->NEWSBUTTON_OUT:Ljava/lang/String;

    .line 227
    const-string v0, "imgNotice_Close.png"

    sput-object v0, Lcom/com2us/wrapper/module/Notice;->CLOSEBUTTON:Ljava/lang/String;

    .line 229
    const-string v0, "com.com2us.mi.test"

    sput-object v0, Lcom/com2us/wrapper/module/Notice;->TestAppID:Ljava/lang/String;

    .line 231
    sput-object v3, Lcom/com2us/wrapper/module/Notice;->activity:Landroid/app/Activity;

    .line 232
    sput-object v3, Lcom/com2us/wrapper/module/Notice;->glView:Landroid/opengl/GLSurfaceView;

    .line 237
    sput-boolean v2, Lcom/com2us/wrapper/module/Notice;->isUseTestServer:Z

    .line 244
    sput-object v3, Lcom/com2us/wrapper/module/Notice;->propertyUtil:Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    .line 250
    sput v2, Lcom/com2us/wrapper/module/Notice;->screenWidth:I

    .line 251
    sput v2, Lcom/com2us/wrapper/module/Notice;->screenHeight:I

    .line 252
    const/4 v0, 0x0

    sput v0, Lcom/com2us/wrapper/module/Notice;->density:F

    .line 256
    sput v2, Lcom/com2us/wrapper/module/Notice;->newsButtonWidth:I

    .line 257
    sput v2, Lcom/com2us/wrapper/module/Notice;->newsButtonHeight:I

    .line 258
    sput v2, Lcom/com2us/wrapper/module/Notice;->bannerLayoutWidth:I

    .line 259
    sput v2, Lcom/com2us/wrapper/module/Notice;->bannerLayoutHeight:I

    .line 262
    sput-boolean v2, Lcom/com2us/wrapper/module/Notice;->usePublic:Z

    .line 263
    sput v2, Lcom/com2us/wrapper/module/Notice;->GAME_ORIGINAL_WIDTH:I

    .line 264
    sput v2, Lcom/com2us/wrapper/module/Notice;->GAME_ORIGINAL_HEIGHT:I

    .line 146
    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Landroid/opengl/GLSurfaceView;)V
    .locals 2
    .param p1, "_activity"    # Landroid/app/Activity;
    .param p2, "_glView"    # Landroid/opengl/GLSurfaceView;

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x0

    .line 314
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 234
    iput-boolean v1, p0, Lcom/com2us/wrapper/module/Notice;->isBannerCreated:Z

    .line 235
    iput-boolean v1, p0, Lcom/com2us/wrapper/module/Notice;->isBannerVisible:Z

    .line 236
    iput-boolean v1, p0, Lcom/com2us/wrapper/module/Notice;->isAnimation:Z

    .line 239
    iput-object v0, p0, Lcom/com2us/wrapper/module/Notice;->newsButton:Lcom/com2us/wrapper/module/Notice$NoticeView;

    .line 241
    iput-object v0, p0, Lcom/com2us/wrapper/module/Notice;->noticeBanner:Lcom/com2us/wrapper/module/Notice$NoticeView;

    .line 242
    iput-object v0, p0, Lcom/com2us/wrapper/module/Notice;->closeButton:Lcom/com2us/wrapper/module/Notice$NoticeView;

    .line 246
    iput-object v0, p0, Lcom/com2us/wrapper/module/Notice;->noticeBar:Landroid/widget/LinearLayout;

    .line 247
    iput-object v0, p0, Lcom/com2us/wrapper/module/Notice;->bannerLayout:Landroid/widget/FrameLayout;

    .line 248
    iput-object v0, p0, Lcom/com2us/wrapper/module/Notice;->newsLayout:Landroid/widget/FrameLayout;

    .line 271
    new-instance v0, Lcom/com2us/wrapper/module/Notice$1;

    invoke-direct {v0, p0}, Lcom/com2us/wrapper/module/Notice$1;-><init>(Lcom/com2us/wrapper/module/Notice;)V

    iput-object v0, p0, Lcom/com2us/wrapper/module/Notice;->mHandler:Landroid/os/Handler;

    .line 289
    new-instance v0, Lcom/com2us/wrapper/module/Notice$2;

    invoke-direct {v0, p0}, Lcom/com2us/wrapper/module/Notice$2;-><init>(Lcom/com2us/wrapper/module/Notice;)V

    iput-object v0, p0, Lcom/com2us/wrapper/module/Notice;->rHandler:Landroid/os/Handler;

    .line 315
    sput-object p1, Lcom/com2us/wrapper/module/Notice;->activity:Landroid/app/Activity;

    .line 316
    sput-object p2, Lcom/com2us/wrapper/module/Notice;->glView:Landroid/opengl/GLSurfaceView;

    .line 318
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Notice Module Version : v"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/com2us/wrapper/module/Notice;->getVersion()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 328
    return-void
.end method

.method private static GetUDID()Ljava/lang/Object;
    .locals 4

    .prologue
    .line 2137
    const/4 v0, 0x0

    .line 2138
    .local v0, "UDID":Ljava/lang/String;
    sget-object v2, Lcom/com2us/wrapper/module/Notice;->activity:Landroid/app/Activity;

    const-string v3, "phone"

    invoke-virtual {v2, v3}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/TelephonyManager;

    .line 2139
    .local v1, "telephonyManager":Landroid/telephony/TelephonyManager;
    if-eqz v0, :cond_0

    const-string v2, "NULLERROR"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2140
    :cond_0
    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    .line 2141
    if-nez v0, :cond_1

    .line 2142
    const-string v0, "NULLERROR"

    .line 2144
    :cond_1
    return-object v0
.end method

.method private static LogI(Ljava/lang/String;)V
    .locals 0
    .param p0, "msg"    # Ljava/lang/String;

    .prologue
    .line 2236
    return-void
.end method

.method static synthetic access$0(Lcom/com2us/wrapper/module/Notice;)Z
    .locals 1

    .prologue
    .line 235
    iget-boolean v0, p0, Lcom/com2us/wrapper/module/Notice;->isBannerVisible:Z

    return v0
.end method

.method static synthetic access$1(Lcom/com2us/wrapper/module/Notice;)Z
    .locals 1

    .prologue
    .line 236
    iget-boolean v0, p0, Lcom/com2us/wrapper/module/Notice;->isAnimation:Z

    return v0
.end method

.method static synthetic access$10(Ljava/lang/Thread;)V
    .locals 0

    .prologue
    .line 266
    sput-object p0, Lcom/com2us/wrapper/module/Notice;->sendThread:Ljava/lang/Thread;

    return-void
.end method

.method static synthetic access$11()Ljava/lang/Thread;
    .locals 1

    .prologue
    .line 266
    sget-object v0, Lcom/com2us/wrapper/module/Notice;->sendThread:Ljava/lang/Thread;

    return-object v0
.end method

.method static synthetic access$12(Lcom/com2us/wrapper/module/Notice;)Landroid/os/Handler;
    .locals 1

    .prologue
    .line 289
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice;->rHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$13()I
    .locals 1

    .prologue
    .line 220
    sget v0, Lcom/com2us/wrapper/module/Notice;->rollingDelay:I

    return v0
.end method

.method static synthetic access$14()Landroid/app/Activity;
    .locals 1

    .prologue
    .line 231
    sget-object v0, Lcom/com2us/wrapper/module/Notice;->activity:Landroid/app/Activity;

    return-object v0
.end method

.method static synthetic access$15(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 1

    .prologue
    .line 1834
    invoke-static {p0}, Lcom/com2us/wrapper/module/Notice;->setUpDefaultAdImage(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$16(Lcom/com2us/wrapper/module/Notice;)Lcom/com2us/wrapper/module/Notice$NoticeView;
    .locals 1

    .prologue
    .line 239
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice;->newsButton:Lcom/com2us/wrapper/module/Notice$NoticeView;

    return-object v0
.end method

.method static synthetic access$17(Lcom/com2us/wrapper/module/Notice;)Lcom/com2us/wrapper/module/Notice$NoticeView;
    .locals 1

    .prologue
    .line 242
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice;->closeButton:Lcom/com2us/wrapper/module/Notice$NoticeView;

    return-object v0
.end method

.method static synthetic access$18(Lcom/com2us/wrapper/module/Notice;)V
    .locals 0

    .prologue
    .line 1527
    invoke-direct {p0}, Lcom/com2us/wrapper/module/Notice;->animationIn()V

    return-void
.end method

.method static synthetic access$19(Lcom/com2us/wrapper/module/Notice;)Lcom/com2us/wrapper/module/Notice$NoticeView;
    .locals 1

    .prologue
    .line 241
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice;->noticeBanner:Lcom/com2us/wrapper/module/Notice$NoticeView;

    return-object v0
.end method

.method static synthetic access$2(Lcom/com2us/wrapper/module/Notice;Z)V
    .locals 0

    .prologue
    .line 235
    iput-boolean p1, p0, Lcom/com2us/wrapper/module/Notice;->isBannerVisible:Z

    return-void
.end method

.method static synthetic access$20(Lcom/com2us/wrapper/module/Notice;I)V
    .locals 0

    .prologue
    .line 1310
    invoke-direct {p0, p1}, Lcom/com2us/wrapper/module/Notice;->postNoticeCallBack(I)V

    return-void
.end method

.method static synthetic access$21()I
    .locals 1

    .prologue
    .line 218
    sget v0, Lcom/com2us/wrapper/module/Notice;->reward:I

    return v0
.end method

.method static synthetic access$22(Lcom/com2us/wrapper/module/Notice$PropertyUtil;)V
    .locals 0

    .prologue
    .line 244
    sput-object p0, Lcom/com2us/wrapper/module/Notice;->propertyUtil:Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    return-void
.end method

.method static synthetic access$23()Lcom/com2us/wrapper/module/Notice$PropertyUtil;
    .locals 1

    .prologue
    .line 244
    sget-object v0, Lcom/com2us/wrapper/module/Notice;->propertyUtil:Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    return-object v0
.end method

.method static synthetic access$24()Ljava/lang/String;
    .locals 1

    .prologue
    .line 216
    sget-object v0, Lcom/com2us/wrapper/module/Notice;->NOTICE_URL:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$25(Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 216
    sput-object p0, Lcom/com2us/wrapper/module/Notice;->NOTICE_URL:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$26(Lcom/com2us/wrapper/module/Notice;)V
    .locals 0

    .prologue
    .line 875
    invoke-direct {p0}, Lcom/com2us/wrapper/module/Notice;->create()V

    return-void
.end method

.method static synthetic access$27(Lcom/com2us/wrapper/module/Notice;)V
    .locals 0

    .prologue
    .line 554
    invoke-direct {p0}, Lcom/com2us/wrapper/module/Notice;->loadBannerState()V

    return-void
.end method

.method static synthetic access$28()Z
    .locals 1

    .prologue
    .line 193
    sget-boolean v0, Lcom/com2us/wrapper/module/Notice;->initialResult:Z

    return v0
.end method

.method static synthetic access$29(Lcom/com2us/wrapper/module/Notice;)V
    .locals 0

    .prologue
    .line 1249
    invoke-direct {p0}, Lcom/com2us/wrapper/module/Notice;->requestReward()V

    return-void
.end method

.method static synthetic access$3(Lcom/com2us/wrapper/module/Notice;)V
    .locals 0

    .prologue
    .line 546
    invoke-direct {p0}, Lcom/com2us/wrapper/module/Notice;->saveBannerState()V

    return-void
.end method

.method static synthetic access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;
    .locals 1

    .prologue
    .line 246
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice;->noticeBar:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method static synthetic access$31()Ljava/lang/String;
    .locals 1

    .prologue
    .line 226
    sget-object v0, Lcom/com2us/wrapper/module/Notice;->NEWSBUTTON_OUT:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$32(Lcom/com2us/wrapper/module/Notice;)Z
    .locals 1

    .prologue
    .line 234
    iget-boolean v0, p0, Lcom/com2us/wrapper/module/Notice;->isBannerCreated:Z

    return v0
.end method

.method static synthetic access$33()I
    .locals 1

    .prologue
    .line 197
    sget v0, Lcom/com2us/wrapper/module/Notice;->offsetLeft:I

    return v0
.end method

.method static synthetic access$34()I
    .locals 1

    .prologue
    .line 195
    sget v0, Lcom/com2us/wrapper/module/Notice;->offsetTop:I

    return v0
.end method

.method static synthetic access$35()I
    .locals 1

    .prologue
    .line 198
    sget v0, Lcom/com2us/wrapper/module/Notice;->offsetRight:I

    return v0
.end method

.method static synthetic access$36()I
    .locals 1

    .prologue
    .line 196
    sget v0, Lcom/com2us/wrapper/module/Notice;->offsetBottom:I

    return v0
.end method

.method static synthetic access$37()I
    .locals 1

    .prologue
    .line 182
    sget v0, Lcom/com2us/wrapper/module/Notice;->bannerLocation:I

    return v0
.end method

.method static synthetic access$38()I
    .locals 1

    .prologue
    .line 258
    sget v0, Lcom/com2us/wrapper/module/Notice;->bannerLayoutWidth:I

    return v0
.end method

.method static synthetic access$39()I
    .locals 1

    .prologue
    .line 256
    sget v0, Lcom/com2us/wrapper/module/Notice;->newsButtonWidth:I

    return v0
.end method

.method static synthetic access$4(Ljava/lang/Thread;)V
    .locals 0

    .prologue
    .line 267
    sput-object p0, Lcom/com2us/wrapper/module/Notice;->propertiesThread:Ljava/lang/Thread;

    return-void
.end method

.method static synthetic access$40()I
    .locals 1

    .prologue
    .line 259
    sget v0, Lcom/com2us/wrapper/module/Notice;->bannerLayoutHeight:I

    return v0
.end method

.method static synthetic access$41()I
    .locals 1

    .prologue
    .line 257
    sget v0, Lcom/com2us/wrapper/module/Notice;->newsButtonHeight:I

    return v0
.end method

.method static synthetic access$42(Lcom/com2us/wrapper/module/Notice;Z)V
    .locals 0

    .prologue
    .line 236
    iput-boolean p1, p0, Lcom/com2us/wrapper/module/Notice;->isAnimation:Z

    return-void
.end method

.method static synthetic access$43()I
    .locals 1

    .prologue
    .line 250
    sget v0, Lcom/com2us/wrapper/module/Notice;->screenWidth:I

    return v0
.end method

.method static synthetic access$44()I
    .locals 1

    .prologue
    .line 251
    sget v0, Lcom/com2us/wrapper/module/Notice;->screenHeight:I

    return v0
.end method

.method static synthetic access$45()I
    .locals 1

    .prologue
    .line 205
    sget v0, Lcom/com2us/wrapper/module/Notice;->ISOPENED:I

    return v0
.end method

.method static synthetic access$46(I)V
    .locals 0

    .prologue
    .line 205
    sput p0, Lcom/com2us/wrapper/module/Notice;->ISOPENED:I

    return-void
.end method

.method static synthetic access$47(Lcom/com2us/wrapper/module/Notice;)Landroid/os/Handler;
    .locals 1

    .prologue
    .line 271
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice;->mHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$48()I
    .locals 1

    .prologue
    .line 209
    sget v0, Lcom/com2us/wrapper/module/Notice;->delay:I

    return v0
.end method

.method static synthetic access$49(Lcom/com2us/wrapper/module/Notice;Landroid/widget/LinearLayout;)V
    .locals 0

    .prologue
    .line 246
    iput-object p1, p0, Lcom/com2us/wrapper/module/Notice;->noticeBar:Landroid/widget/LinearLayout;

    return-void
.end method

.method static synthetic access$5()Ljava/lang/Thread;
    .locals 1

    .prologue
    .line 267
    sget-object v0, Lcom/com2us/wrapper/module/Notice;->propertiesThread:Ljava/lang/Thread;

    return-object v0
.end method

.method static synthetic access$50(Lcom/com2us/wrapper/module/Notice;Landroid/widget/FrameLayout;)V
    .locals 0

    .prologue
    .line 247
    iput-object p1, p0, Lcom/com2us/wrapper/module/Notice;->bannerLayout:Landroid/widget/FrameLayout;

    return-void
.end method

.method static synthetic access$51(Lcom/com2us/wrapper/module/Notice;Landroid/widget/FrameLayout;)V
    .locals 0

    .prologue
    .line 248
    iput-object p1, p0, Lcom/com2us/wrapper/module/Notice;->newsLayout:Landroid/widget/FrameLayout;

    return-void
.end method

.method static synthetic access$52(Lcom/com2us/wrapper/module/Notice;Lcom/com2us/wrapper/module/Notice$NoticeView;)V
    .locals 0

    .prologue
    .line 239
    iput-object p1, p0, Lcom/com2us/wrapper/module/Notice;->newsButton:Lcom/com2us/wrapper/module/Notice$NoticeView;

    return-void
.end method

.method static synthetic access$53()Ljava/lang/String;
    .locals 1

    .prologue
    .line 227
    sget-object v0, Lcom/com2us/wrapper/module/Notice;->CLOSEBUTTON:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$54(Lcom/com2us/wrapper/module/Notice;Lcom/com2us/wrapper/module/Notice$NoticeView;)V
    .locals 0

    .prologue
    .line 242
    iput-object p1, p0, Lcom/com2us/wrapper/module/Notice;->closeButton:Lcom/com2us/wrapper/module/Notice$NoticeView;

    return-void
.end method

.method static synthetic access$55()Landroid/graphics/Bitmap;
    .locals 1

    .prologue
    .line 217
    sget-object v0, Lcom/com2us/wrapper/module/Notice;->bannerImg:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method static synthetic access$56(Lcom/com2us/wrapper/module/Notice;Lcom/com2us/wrapper/module/Notice$NoticeView;)V
    .locals 0

    .prologue
    .line 241
    iput-object p1, p0, Lcom/com2us/wrapper/module/Notice;->noticeBanner:Lcom/com2us/wrapper/module/Notice$NoticeView;

    return-void
.end method

.method static synthetic access$57(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/FrameLayout;
    .locals 1

    .prologue
    .line 247
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice;->bannerLayout:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method static synthetic access$58()I
    .locals 1

    .prologue
    .line 200
    sget v0, Lcom/com2us/wrapper/module/Notice;->leftMargin:I

    return v0
.end method

.method static synthetic access$59()I
    .locals 1

    .prologue
    .line 201
    sget v0, Lcom/com2us/wrapper/module/Notice;->topMargin:I

    return v0
.end method

.method static synthetic access$6(Lcom/com2us/wrapper/module/Notice;)V
    .locals 0

    .prologue
    .line 1436
    invoke-direct {p0}, Lcom/com2us/wrapper/module/Notice;->animationOut()V

    return-void
.end method

.method static synthetic access$60()I
    .locals 1

    .prologue
    .line 202
    sget v0, Lcom/com2us/wrapper/module/Notice;->rightMargin:I

    return v0
.end method

.method static synthetic access$61()I
    .locals 1

    .prologue
    .line 203
    sget v0, Lcom/com2us/wrapper/module/Notice;->bottomMargin:I

    return v0
.end method

.method static synthetic access$62(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/FrameLayout;
    .locals 1

    .prologue
    .line 248
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice;->newsLayout:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method static synthetic access$63(Lcom/com2us/wrapper/module/Notice;Z)V
    .locals 0

    .prologue
    .line 234
    iput-boolean p1, p0, Lcom/com2us/wrapper/module/Notice;->isBannerCreated:Z

    return-void
.end method

.method static synthetic access$64(I)V
    .locals 0

    .prologue
    .line 206
    sput p0, Lcom/com2us/wrapper/module/Notice;->ISCONNECTED:I

    return-void
.end method

.method static synthetic access$65()J
    .locals 2

    .prologue
    .line 211
    sget-wide v0, Lcom/com2us/wrapper/module/Notice;->rewardlimit:J

    return-wide v0
.end method

.method static synthetic access$66(Lcom/com2us/wrapper/module/Notice;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 2187
    invoke-direct {p0}, Lcom/com2us/wrapper/module/Notice;->strRewardDataBuilder()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$67()Z
    .locals 1

    .prologue
    .line 237
    sget-boolean v0, Lcom/com2us/wrapper/module/Notice;->isUseTestServer:Z

    return v0
.end method

.method static synthetic access$68(Lcom/com2us/wrapper/module/Notice;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 2204
    invoke-direct {p0, p1, p2}, Lcom/com2us/wrapper/module/Notice;->sendToRewardServer(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$69()Ljava/lang/String;
    .locals 1

    .prologue
    .line 225
    sget-object v0, Lcom/com2us/wrapper/module/Notice;->NEWSBUTTON_IN:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$7(Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 2235
    invoke-static {p0}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$8(Lcom/com2us/wrapper/module/Notice;)V
    .locals 0

    .prologue
    .line 1767
    invoke-direct {p0}, Lcom/com2us/wrapper/module/Notice;->imgChange()V

    return-void
.end method

.method static synthetic access$9(Lcom/com2us/wrapper/module/Notice;I)I
    .locals 1

    .prologue
    .line 1864
    invoke-direct {p0, p1}, Lcom/com2us/wrapper/module/Notice;->sendToServer(I)I

    move-result v0

    return v0
.end method

.method private declared-synchronized animationIn()V
    .locals 3

    .prologue
    .line 1528
    monitor-enter p0

    :try_start_0
    const-string v1, "animationIn"

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 1530
    sget-object v1, Lcom/com2us/wrapper/module/Notice;->activity:Landroid/app/Activity;

    new-instance v2, Lcom/com2us/wrapper/module/Notice$17;

    invoke-direct {v2, p0}, Lcom/com2us/wrapper/module/Notice$17;-><init>(Lcom/com2us/wrapper/module/Notice;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1621
    :try_start_1
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/com2us/wrapper/module/Notice$18;

    invoke-direct {v2, p0}, Lcom/com2us/wrapper/module/Notice$18;-><init>(Lcom/com2us/wrapper/module/Notice;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    sput-object v1, Lcom/com2us/wrapper/module/Notice;->sendThread:Ljava/lang/Thread;

    .line 1634
    sget-object v1, Lcom/com2us/wrapper/module/Notice;->sendThread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1639
    :goto_0
    monitor-exit p0

    return-void

    .line 1635
    :catch_0
    move-exception v0

    .line 1636
    .local v0, "e":Ljava/lang/Exception;
    :try_start_2
    const-string v1, "OPEN_VIEW Failed"

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 1637
    const/4 v1, -0x2

    invoke-direct {p0, v1}, Lcom/com2us/wrapper/module/Notice;->postNoticeCallBack(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 1528
    .end local v0    # "e":Ljava/lang/Exception;
    :catchall_0
    move-exception v1

    monitor-exit p0

    throw v1
.end method

.method private declared-synchronized animationOut()V
    .locals 2

    .prologue
    .line 1437
    monitor-enter p0

    :try_start_0
    const-string v0, "animationOut"

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 1439
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice;->rHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice;->rHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 1441
    :cond_0
    sget-object v0, Lcom/com2us/wrapper/module/Notice;->activity:Landroid/app/Activity;

    new-instance v1, Lcom/com2us/wrapper/module/Notice$16;

    invoke-direct {v1, p0}, Lcom/com2us/wrapper/module/Notice$16;-><init>(Lcom/com2us/wrapper/module/Notice;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1524
    monitor-exit p0

    return-void

    .line 1437
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized create()V
    .locals 2

    .prologue
    .line 877
    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/com2us/wrapper/module/Notice;->activity:Landroid/app/Activity;

    new-instance v1, Lcom/com2us/wrapper/module/Notice$8;

    invoke-direct {v1, p0}, Lcom/com2us/wrapper/module/Notice$8;-><init>(Lcom/com2us/wrapper/module/Notice;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1047
    monitor-exit p0

    return-void

    .line 877
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private static getDataFromUrl(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 9
    .param p0, "url"    # Ljava/lang/String;

    .prologue
    const/4 v1, 0x0

    .line 2150
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 2183
    :cond_0
    :goto_0
    return-object v1

    .line 2152
    :cond_1
    const/4 v1, 0x0

    .line 2154
    .local v1, "bitmap":Landroid/graphics/Bitmap;
    const/4 v4, 0x0

    .line 2155
    .local v4, "is":Ljava/io/InputStream;
    const/4 v2, 0x0

    .line 2158
    .local v2, "connection":Ljava/net/HttpURLConnection;
    :try_start_0
    new-instance v6, Ljava/net/URL;

    invoke-direct {v6, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 2159
    .local v6, "targeturl":Ljava/net/URL;
    invoke-virtual {v6}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v7

    move-object v0, v7

    check-cast v0, Ljava/net/HttpURLConnection;

    move-object v2, v0

    .line 2160
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v4

    .line 2162
    :try_start_1
    new-instance v5, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v5}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 2163
    .local v5, "options":Landroid/graphics/BitmapFactory$Options;
    const/4 v7, 0x1

    iput v7, v5, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 2164
    const/4 v7, 0x0

    invoke-static {v4, v7, v5}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 2165
    const/16 v7, 0xa0

    invoke-virtual {v1, v7}, Landroid/graphics/Bitmap;->setDensity(I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/net/MalformedURLException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2176
    .end local v5    # "options":Landroid/graphics/BitmapFactory$Options;
    :goto_1
    if-eqz v4, :cond_2

    .line 2178
    :try_start_2
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_6

    .line 2180
    :cond_2
    :goto_2
    if-eqz v2, :cond_0

    .line 2181
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_0

    .line 2167
    :catch_0
    move-exception v3

    .line 2168
    .local v3, "e":Ljava/lang/Exception;
    const/4 v1, 0x0

    goto :goto_1

    .line 2170
    .end local v3    # "e":Ljava/lang/Exception;
    .end local v6    # "targeturl":Ljava/net/URL;
    :catch_1
    move-exception v3

    .line 2171
    .local v3, "e":Ljava/net/MalformedURLException;
    const/4 v1, 0x0

    .line 2176
    if-eqz v4, :cond_3

    .line 2178
    :try_start_3
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    .line 2180
    :cond_3
    :goto_3
    if-eqz v2, :cond_0

    .line 2181
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_0

    .line 2172
    .end local v3    # "e":Ljava/net/MalformedURLException;
    :catch_2
    move-exception v3

    .line 2173
    .local v3, "e":Ljava/io/IOException;
    const/4 v1, 0x0

    .line 2176
    if-eqz v4, :cond_4

    .line 2178
    :try_start_4
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    .line 2180
    :cond_4
    :goto_4
    if-eqz v2, :cond_0

    .line 2181
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_0

    .line 2175
    .end local v3    # "e":Ljava/io/IOException;
    :catchall_0
    move-exception v7

    .line 2176
    if-eqz v4, :cond_5

    .line 2178
    :try_start_5
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_5

    .line 2180
    :cond_5
    :goto_5
    if-eqz v2, :cond_6

    .line 2181
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 2182
    :cond_6
    throw v7

    .line 2179
    .local v3, "e":Ljava/net/MalformedURLException;
    :catch_3
    move-exception v7

    goto :goto_3

    .local v3, "e":Ljava/io/IOException;
    :catch_4
    move-exception v7

    goto :goto_4

    .end local v3    # "e":Ljava/io/IOException;
    :catch_5
    move-exception v8

    goto :goto_5

    .restart local v6    # "targeturl":Ljava/net/URL;
    :catch_6
    move-exception v7

    goto :goto_2
.end method

.method private static getHash([BLjava/lang/String;)[B
    .locals 4
    .param p0, "data"    # [B
    .param p1, "algorithm"    # Ljava/lang/String;

    .prologue
    const/4 v3, 0x0

    .line 2111
    move-object v1, v3

    check-cast v1, [B

    .line 2113
    .local v1, "ret":[B
    :try_start_0
    invoke-static {p1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v2

    .line 2114
    .local v2, "verify":Ljava/security/MessageDigest;
    invoke-virtual {v2, p0}, Ljava/security/MessageDigest;->update([B)V

    .line 2115
    invoke-virtual {v2}, Ljava/security/MessageDigest;->digest()[B
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    move-object v3, v1

    .line 2121
    .end local v2    # "verify":Ljava/security/MessageDigest;
    :goto_0
    return-object v3

    .line 2116
    :catch_0
    move-exception v0

    .line 2117
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method

.method private static getHashHex([BLjava/lang/String;)Ljava/lang/String;
    .locals 8
    .param p0, "data"    # [B
    .param p1, "algorithm"    # Ljava/lang/String;

    .prologue
    .line 2127
    const-string v2, ""

    .line 2128
    .local v2, "ret":Ljava/lang/String;
    invoke-static {p0, p1}, Lcom/com2us/wrapper/module/Notice;->getHash([BLjava/lang/String;)[B

    move-result-object v0

    .line 2129
    .local v0, "hash":[B
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v3, v0

    if-lt v1, v3, :cond_0

    .line 2132
    return-object v2

    .line 2130
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "%02x"

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aget-byte v7, v0, v1

    invoke-static {v7}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v7

    aput-object v7, v5, v6

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2129
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method private declared-synchronized imgChange()V
    .locals 5

    .prologue
    const/4 v1, 0x0

    .line 1768
    monitor-enter p0

    :try_start_0
    const-string v2, "imgChange"

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 1769
    sget v2, Lcom/com2us/wrapper/module/Notice;->count:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_2

    .line 1771
    :try_start_1
    sget v2, Lcom/com2us/wrapper/module/Notice;->bannerNum:I

    sget-object v3, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    array-length v3, v3

    if-lt v2, v3, :cond_0

    const/4 v2, 0x0

    sput v2, Lcom/com2us/wrapper/module/Notice;->bannerNum:I

    .line 1773
    :cond_0
    sget-object v2, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    sget v3, Lcom/com2us/wrapper/module/Notice;->bannerNum:I

    aget-object v2, v2, v3

    iget v2, v2, Lcom/com2us/wrapper/module/Notice$Banner;->_pid:I

    sput v2, Lcom/com2us/wrapper/module/Notice;->pid:I

    .line 1774
    sget-object v2, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    sget v3, Lcom/com2us/wrapper/module/Notice;->bannerNum:I

    aget-object v2, v2, v3

    iget v2, v2, Lcom/com2us/wrapper/module/Notice$Banner;->_bid:I

    sput v2, Lcom/com2us/wrapper/module/Notice;->bid:I

    .line 1775
    sget-object v2, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    sget v3, Lcom/com2us/wrapper/module/Notice;->bannerNum:I

    aget-object v2, v2, v3

    iget-object v2, v2, Lcom/com2us/wrapper/module/Notice$Banner;->_downurl:Ljava/lang/String;

    sput-object v2, Lcom/com2us/wrapper/module/Notice;->NOTICE_URL:Ljava/lang/String;

    .line 1776
    sget-object v2, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    sget v3, Lcom/com2us/wrapper/module/Notice;->bannerNum:I

    aget-object v2, v2, v3

    iget v2, v2, Lcom/com2us/wrapper/module/Notice$Banner;->_reward:I

    sput v2, Lcom/com2us/wrapper/module/Notice;->reward:I

    .line 1777
    sget v2, Lcom/com2us/wrapper/module/Notice;->deviceState:I

    packed-switch v2, :pswitch_data_0

    .line 1807
    :goto_0
    iget-boolean v2, p0, Lcom/com2us/wrapper/module/Notice;->isBannerCreated:Z

    if-eqz v2, :cond_2

    .line 1808
    sget-object v2, Lcom/com2us/wrapper/module/Notice;->activity:Landroid/app/Activity;

    new-instance v3, Lcom/com2us/wrapper/module/Notice$19;

    invoke-direct {v3, p0}, Lcom/com2us/wrapper/module/Notice$19;-><init>(Lcom/com2us/wrapper/module/Notice;)V

    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1816
    sget v2, Lcom/com2us/wrapper/module/Notice;->bannerNum:I

    add-int/lit8 v2, v2, 0x1

    sput v2, Lcom/com2us/wrapper/module/Notice;->bannerNum:I

    sget v3, Lcom/com2us/wrapper/module/Notice;->count:I

    if-ge v2, v3, :cond_1

    sget v1, Lcom/com2us/wrapper/module/Notice;->bannerNum:I

    :cond_1
    sput v1, Lcom/com2us/wrapper/module/Notice;->bannerNum:I

    .line 1817
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/com2us/wrapper/module/Notice$20;

    invoke-direct {v2, p0}, Lcom/com2us/wrapper/module/Notice$20;-><init>(Lcom/com2us/wrapper/module/Notice;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    sput-object v1, Lcom/com2us/wrapper/module/Notice;->propertiesThread:Ljava/lang/Thread;

    .line 1823
    sget-object v1, Lcom/com2us/wrapper/module/Notice;->propertiesThread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 1824
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "bannerNum : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v2, Lcom/com2us/wrapper/module/Notice;->bannerNum:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1831
    :cond_2
    :goto_1
    monitor-exit p0

    return-void

    .line 1779
    :pswitch_0
    :try_start_2
    sget-object v2, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    sget v3, Lcom/com2us/wrapper/module/Notice;->bannerNum:I

    aget-object v2, v2, v3

    iget-object v2, v2, Lcom/com2us/wrapper/module/Notice$Banner;->_bannerImgVer:Landroid/graphics/Bitmap;

    if-nez v2, :cond_3

    .line 1780
    sget-object v2, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    sget v3, Lcom/com2us/wrapper/module/Notice;->bannerNum:I

    aget-object v2, v2, v3

    sget-object v3, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    sget v4, Lcom/com2us/wrapper/module/Notice;->bannerNum:I

    aget-object v3, v3, v4

    iget-object v3, v3, Lcom/com2us/wrapper/module/Notice$Banner;->_bannerImgVerUrl:Ljava/lang/String;

    invoke-static {v3}, Lcom/com2us/wrapper/module/Notice;->getDataFromUrl(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v3

    iput-object v3, v2, Lcom/com2us/wrapper/module/Notice$Banner;->_bannerImgVer:Landroid/graphics/Bitmap;

    .line 1781
    sget-object v2, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    sget v3, Lcom/com2us/wrapper/module/Notice;->bannerNum:I

    aget-object v2, v2, v3

    iget-object v2, v2, Lcom/com2us/wrapper/module/Notice$Banner;->_bannerImgVer:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_2

    .line 1783
    :cond_3
    sget-object v2, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    sget v3, Lcom/com2us/wrapper/module/Notice;->bannerNum:I

    aget-object v2, v2, v3

    iget-object v2, v2, Lcom/com2us/wrapper/module/Notice$Banner;->_bannerImgVer:Landroid/graphics/Bitmap;

    sput-object v2, Lcom/com2us/wrapper/module/Notice;->bannerImg:Landroid/graphics/Bitmap;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 1826
    :catch_0
    move-exception v0

    .line 1827
    .local v0, "e":Ljava/lang/Exception;
    :try_start_3
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 1828
    const-string v1, "imgChange Failed"

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    .line 1768
    .end local v0    # "e":Ljava/lang/Exception;
    :catchall_0
    move-exception v1

    monitor-exit p0

    throw v1

    .line 1787
    :pswitch_1
    :try_start_4
    sget-object v2, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    sget v3, Lcom/com2us/wrapper/module/Notice;->bannerNum:I

    aget-object v2, v2, v3

    iget-object v2, v2, Lcom/com2us/wrapper/module/Notice$Banner;->_bannerImgHor:Landroid/graphics/Bitmap;

    if-nez v2, :cond_4

    .line 1788
    sget-object v2, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    sget v3, Lcom/com2us/wrapper/module/Notice;->bannerNum:I

    aget-object v2, v2, v3

    sget-object v3, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    sget v4, Lcom/com2us/wrapper/module/Notice;->bannerNum:I

    aget-object v3, v3, v4

    iget-object v3, v3, Lcom/com2us/wrapper/module/Notice$Banner;->_bannerImgHorUrl:Ljava/lang/String;

    invoke-static {v3}, Lcom/com2us/wrapper/module/Notice;->getDataFromUrl(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v3

    iput-object v3, v2, Lcom/com2us/wrapper/module/Notice$Banner;->_bannerImgHor:Landroid/graphics/Bitmap;

    .line 1789
    sget-object v2, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    sget v3, Lcom/com2us/wrapper/module/Notice;->bannerNum:I

    aget-object v2, v2, v3

    iget-object v2, v2, Lcom/com2us/wrapper/module/Notice$Banner;->_bannerImgHor:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_2

    .line 1791
    :cond_4
    sget-object v2, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    sget v3, Lcom/com2us/wrapper/module/Notice;->bannerNum:I

    aget-object v2, v2, v3

    iget-object v2, v2, Lcom/com2us/wrapper/module/Notice$Banner;->_bannerImgHor:Landroid/graphics/Bitmap;

    sput-object v2, Lcom/com2us/wrapper/module/Notice;->bannerImg:Landroid/graphics/Bitmap;

    goto/16 :goto_0

    .line 1795
    :pswitch_2
    sget-object v2, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    sget v3, Lcom/com2us/wrapper/module/Notice;->bannerNum:I

    aget-object v2, v2, v3

    iget-object v2, v2, Lcom/com2us/wrapper/module/Notice$Banner;->_bannerImgPad:Landroid/graphics/Bitmap;

    if-nez v2, :cond_5

    .line 1796
    sget-object v2, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    sget v3, Lcom/com2us/wrapper/module/Notice;->bannerNum:I

    aget-object v2, v2, v3

    sget-object v3, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    sget v4, Lcom/com2us/wrapper/module/Notice;->bannerNum:I

    aget-object v3, v3, v4

    iget-object v3, v3, Lcom/com2us/wrapper/module/Notice$Banner;->_bannerImgPadUrl:Ljava/lang/String;

    invoke-static {v3}, Lcom/com2us/wrapper/module/Notice;->getDataFromUrl(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v3

    iput-object v3, v2, Lcom/com2us/wrapper/module/Notice$Banner;->_bannerImgPad:Landroid/graphics/Bitmap;

    .line 1797
    sget-object v2, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    sget v3, Lcom/com2us/wrapper/module/Notice;->bannerNum:I

    aget-object v2, v2, v3

    iget-object v2, v2, Lcom/com2us/wrapper/module/Notice$Banner;->_bannerImgPad:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_2

    .line 1799
    :cond_5
    sget-object v2, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    sget v3, Lcom/com2us/wrapper/module/Notice;->bannerNum:I

    aget-object v2, v2, v3

    iget-object v2, v2, Lcom/com2us/wrapper/module/Notice$Banner;->_bannerImgPad:Landroid/graphics/Bitmap;

    sput-object v2, Lcom/com2us/wrapper/module/Notice;->bannerImg:Landroid/graphics/Bitmap;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto/16 :goto_0

    .line 1777
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method private declared-synchronized loadBannerState()V
    .locals 5

    .prologue
    const/4 v1, 0x0

    .line 555
    monitor-enter p0

    :try_start_0
    new-instance v2, Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;-><init>(Lcom/com2us/wrapper/module/Notice$PropertyUtil;)V

    sput-object v2, Lcom/com2us/wrapper/module/Notice;->propertyUtil:Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    .line 556
    sget-object v2, Lcom/com2us/wrapper/module/Notice;->propertyUtil:Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    const-string v3, "bannerNum"

    invoke-virtual {v2, v3}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    const-string v2, ""

    sget-object v3, Lcom/com2us/wrapper/module/Notice;->propertyUtil:Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    const-string v4, "bannerNum"

    invoke-virtual {v3, v4}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v2

    if-eqz v2, :cond_0

    .line 558
    :try_start_1
    sget v2, Lcom/com2us/wrapper/module/Notice;->ISOPENED:I

    if-eqz v2, :cond_3

    sget-object v2, Lcom/com2us/wrapper/module/Notice;->propertyUtil:Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    const-string v3, "bannerNum"

    invoke-virtual {v2, v3}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    sput v2, Lcom/com2us/wrapper/module/Notice;->bannerNum:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 565
    :cond_0
    :goto_0
    :try_start_2
    sget-object v2, Lcom/com2us/wrapper/module/Notice;->propertyUtil:Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    const-string v3, "bannerState"

    invoke-virtual {v2, v3}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    const-string v2, ""

    sget-object v3, Lcom/com2us/wrapper/module/Notice;->propertyUtil:Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    const-string v4, "bannerState"

    invoke-virtual {v3, v4}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_1

    .line 566
    :cond_1
    sget-object v2, Lcom/com2us/wrapper/module/Notice;->propertyUtil:Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    const-string v3, "bannerState"

    invoke-virtual {v2, v3}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v2

    iput-boolean v2, p0, Lcom/com2us/wrapper/module/Notice;->isBannerVisible:Z

    .line 567
    sget v2, Lcom/com2us/wrapper/module/Notice;->ISOPENED:I

    if-eqz v2, :cond_2

    .line 568
    iget-boolean v2, p0, Lcom/com2us/wrapper/module/Notice;->isBannerVisible:Z

    if-eqz v2, :cond_4

    :goto_1
    sput v1, Lcom/com2us/wrapper/module/Notice;->ISOPENED:I

    .line 569
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "BannerNum : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v2, Lcom/com2us/wrapper/module/Notice;->bannerNum:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  ISOPENED : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/com2us/wrapper/module/Notice;->ISOPENED:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 570
    monitor-exit p0

    return-void

    .line 559
    :cond_3
    const/4 v2, 0x0

    :try_start_3
    sput v2, Lcom/com2us/wrapper/module/Notice;->bannerNum:I
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    .line 560
    :catch_0
    move-exception v0

    .line 561
    .local v0, "e":Ljava/lang/Exception;
    :try_start_4
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 562
    const/4 v2, 0x0

    sput v2, Lcom/com2us/wrapper/module/Notice;->bannerNum:I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_0

    .line 555
    .end local v0    # "e":Ljava/lang/Exception;
    :catchall_0
    move-exception v1

    monitor-exit p0

    throw v1

    .line 568
    :cond_4
    const/4 v1, 0x1

    goto :goto_1
.end method

.method private postNoticeCallBack(I)V
    .locals 2
    .param p1, "callBackType"    # I

    .prologue
    .line 1312
    sget-object v0, Lcom/com2us/wrapper/module/Notice;->glView:Landroid/opengl/GLSurfaceView;

    new-instance v1, Lcom/com2us/wrapper/module/Notice$15;

    invoke-direct {v1, p0, p1}, Lcom/com2us/wrapper/module/Notice$15;-><init>(Lcom/com2us/wrapper/module/Notice;I)V

    invoke-virtual {v0, v1}, Landroid/opengl/GLSurfaceView;->queueEvent(Ljava/lang/Runnable;)V

    .line 1319
    return-void
.end method

.method private declared-synchronized requestReward()V
    .locals 2

    .prologue
    .line 1251
    monitor-enter p0

    :try_start_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/com2us/wrapper/module/Notice$14;

    invoke-direct {v1, p0}, Lcom/com2us/wrapper/module/Notice$14;-><init>(Lcom/com2us/wrapper/module/Notice;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    sput-object v0, Lcom/com2us/wrapper/module/Notice;->rewardThread:Ljava/lang/Thread;

    .line 1306
    sget-object v0, Lcom/com2us/wrapper/module/Notice;->rewardThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1307
    monitor-exit p0

    return-void

    .line 1251
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized saveBannerState()V
    .locals 3

    .prologue
    .line 547
    monitor-enter p0

    :try_start_0
    new-instance v0, Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;-><init>(Lcom/com2us/wrapper/module/Notice$PropertyUtil;)V

    sput-object v0, Lcom/com2us/wrapper/module/Notice;->propertyUtil:Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    .line 548
    sget-object v1, Lcom/com2us/wrapper/module/Notice;->propertyUtil:Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    const-string v2, "bannerState"

    iget-boolean v0, p0, Lcom/com2us/wrapper/module/Notice;->isBannerVisible:Z

    if-eqz v0, :cond_0

    const-string v0, "true"

    :goto_0
    invoke-virtual {v1, v2, v0}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 549
    sget-object v0, Lcom/com2us/wrapper/module/Notice;->propertyUtil:Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    const-string v1, "bannerNum"

    sget v2, Lcom/com2us/wrapper/module/Notice;->bannerNum:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 550
    sget-object v0, Lcom/com2us/wrapper/module/Notice;->propertyUtil:Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->storeProperty(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 551
    monitor-exit p0

    return-void

    .line 548
    :cond_0
    :try_start_1
    const-string v0, "false"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 547
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private sendToRewardServer(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 10
    .param p1, "strPostData"    # Ljava/lang/String;
    .param p2, "postUrl"    # Ljava/lang/String;

    .prologue
    .line 2207
    :try_start_0
    new-instance v3, Lorg/apache/http/params/BasicHttpParams;

    invoke-direct {v3}, Lorg/apache/http/params/BasicHttpParams;-><init>()V

    .line 2208
    .local v3, "httpParameters":Lorg/apache/http/params/HttpParams;
    const/16 v8, 0x2710

    invoke-static {v3, v8}, Lorg/apache/http/params/HttpConnectionParams;->setConnectionTimeout(Lorg/apache/http/params/HttpParams;I)V

    .line 2209
    const/16 v8, 0x2710

    invoke-static {v3, v8}, Lorg/apache/http/params/HttpConnectionParams;->setSoTimeout(Lorg/apache/http/params/HttpParams;I)V

    .line 2211
    new-instance v0, Lorg/apache/http/impl/client/DefaultHttpClient;

    invoke-direct {v0, v3}, Lorg/apache/http/impl/client/DefaultHttpClient;-><init>(Lorg/apache/http/params/HttpParams;)V

    .line 2212
    .local v0, "client":Lorg/apache/http/client/HttpClient;
    new-instance v4, Lorg/apache/http/client/methods/HttpPost;

    invoke-direct {v4, p2}, Lorg/apache/http/client/methods/HttpPost;-><init>(Ljava/lang/String;)V

    .line 2213
    .local v4, "httpPost":Lorg/apache/http/client/methods/HttpPost;
    new-instance v2, Lorg/apache/http/entity/StringEntity;

    const-string v8, "UTF-8"

    invoke-direct {v2, p1, v8}, Lorg/apache/http/entity/StringEntity;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 2214
    .local v2, "entity":Lorg/apache/http/entity/StringEntity;
    const-string v8, "Content-type"

    const-string v9, "text/html"

    invoke-virtual {v4, v8, v9}, Lorg/apache/http/client/methods/HttpPost;->setHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 2215
    invoke-virtual {v4, v2}, Lorg/apache/http/client/methods/HttpPost;->setEntity(Lorg/apache/http/HttpEntity;)V

    .line 2217
    invoke-interface {v0, v4}, Lorg/apache/http/client/HttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;

    move-result-object v5

    .line 2218
    .local v5, "response":Lorg/apache/http/HttpResponse;
    invoke-interface {v5}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v6

    .line 2220
    .local v6, "responseEntity":Lorg/apache/http/HttpEntity;
    if-eqz v6, :cond_0

    .line 2222
    invoke-static {v6}, Lorg/apache/http/util/EntityUtils;->toString(Lorg/apache/http/HttpEntity;)Ljava/lang/String;

    move-result-object v7

    .line 2223
    .local v7, "returnValue":Ljava/lang/String;
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "sendToPost RESPONSE : "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 2229
    .end local v0    # "client":Lorg/apache/http/client/HttpClient;
    .end local v2    # "entity":Lorg/apache/http/entity/StringEntity;
    .end local v3    # "httpParameters":Lorg/apache/http/params/HttpParams;
    .end local v4    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    .end local v5    # "response":Lorg/apache/http/HttpResponse;
    .end local v6    # "responseEntity":Lorg/apache/http/HttpEntity;
    .end local v7    # "returnValue":Ljava/lang/String;
    :goto_0
    return-object v7

    .line 2226
    .restart local v0    # "client":Lorg/apache/http/client/HttpClient;
    .restart local v2    # "entity":Lorg/apache/http/entity/StringEntity;
    .restart local v3    # "httpParameters":Lorg/apache/http/params/HttpParams;
    .restart local v4    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    .restart local v5    # "response":Lorg/apache/http/HttpResponse;
    .restart local v6    # "responseEntity":Lorg/apache/http/HttpEntity;
    :cond_0
    const-string v7, "Wrong Return Value"

    goto :goto_0

    .line 2227
    .end local v0    # "client":Lorg/apache/http/client/HttpClient;
    .end local v2    # "entity":Lorg/apache/http/entity/StringEntity;
    .end local v3    # "httpParameters":Lorg/apache/http/params/HttpParams;
    .end local v4    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    .end local v5    # "response":Lorg/apache/http/HttpResponse;
    .end local v6    # "responseEntity":Lorg/apache/http/HttpEntity;
    :catch_0
    move-exception v1

    .line 2228
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 2229
    const-string v7, "Send to Server Failed"

    goto :goto_0
.end method

.method private declared-synchronized sendToServer(I)I
    .locals 25
    .param p1, "sendType"    # I

    .prologue
    .line 1866
    monitor-enter p0

    const/16 v16, 0x1

    .line 1868
    .local v16, "ret":I
    :try_start_0
    const-string v20, ""

    .line 1869
    .local v20, "verifyString":Ljava/lang/String;
    const-string v19, ""

    .line 1870
    .local v19, "verifyResultStr":Ljava/lang/String;
    const-string v15, ""

    .line 1871
    .local v15, "responseStr":Ljava/lang/String;
    const-string v2, ""

    .line 1872
    .local v2, "URL":Ljava/lang/String;
    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11}, Lorg/json/JSONObject;-><init>()V

    .line 1875
    .local v11, "jsonObject":Lorg/json/JSONObject;
    sget-object v21, Lcom/com2us/wrapper/module/Notice;->activity:Landroid/app/Activity;

    const-string v22, "connectivity"

    invoke-virtual/range {v21 .. v22}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/ConnectivityManager;

    .line 1876
    .local v4, "connectivityManager":Landroid/net/ConnectivityManager;
    invoke-virtual {v4}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v12

    .line 1877
    .local v12, "netInfo":Landroid/net/NetworkInfo;
    if-nez v12, :cond_0

    .line 1878
    const/16 v21, 0x0

    sput-boolean v21, Lcom/com2us/wrapper/module/Notice;->initialResult:Z

    .line 1879
    const/16 v21, -0x2

    move-object/from16 v0, p0

    move/from16 v1, v21

    invoke-direct {v0, v1}, Lcom/com2us/wrapper/module/Notice;->postNoticeCallBack(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1880
    const/16 v21, 0x1

    .line 2105
    :goto_0
    monitor-exit p0

    return v21

    .line 1881
    :cond_0
    :try_start_1
    invoke-virtual {v12}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v21

    if-nez v21, :cond_1

    .line 1882
    const/16 v21, 0x0

    sput-boolean v21, Lcom/com2us/wrapper/module/Notice;->initialResult:Z

    .line 1883
    const/16 v21, -0x2

    move-object/from16 v0, p0

    move/from16 v1, v21

    invoke-direct {v0, v1}, Lcom/com2us/wrapper/module/Notice;->postNoticeCallBack(I)V

    .line 1884
    const/16 v21, 0x1

    goto :goto_0

    .line 1886
    :cond_1
    const-string v21, "Network Active"

    invoke-static/range {v21 .. v21}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 1889
    sget v21, Lcom/com2us/wrapper/module/Notice;->ISCONNECTED:I

    const/16 v22, 0x1

    move/from16 v0, v21

    move/from16 v1, v22

    if-ne v0, v1, :cond_2

    if-nez p1, :cond_2

    .line 1890
    const/16 v21, 0x1

    goto :goto_0

    .line 1892
    :cond_2
    const/16 v21, 0x1

    sput v21, Lcom/com2us/wrapper/module/Notice;->ISCONNECTED:I

    .line 1895
    packed-switch p1, :pswitch_data_0

    .line 1971
    :goto_1
    invoke-virtual/range {v20 .. v20}, Ljava/lang/String;->getBytes()[B

    move-result-object v21

    const-string v22, "SHA-1"

    invoke-static/range {v21 .. v22}, Lcom/com2us/wrapper/module/Notice;->getHashHex([BLjava/lang/String;)Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result-object v19

    .line 1975
    :try_start_2
    new-instance v7, Lorg/apache/http/params/BasicHttpParams;

    invoke-direct {v7}, Lorg/apache/http/params/BasicHttpParams;-><init>()V

    .line 1976
    .local v7, "httpParameters":Lorg/apache/http/params/HttpParams;
    const/16 v21, 0x2710

    move/from16 v0, v21

    invoke-static {v7, v0}, Lorg/apache/http/params/HttpConnectionParams;->setConnectionTimeout(Lorg/apache/http/params/HttpParams;I)V

    .line 1977
    const/16 v21, 0x2710

    move/from16 v0, v21

    invoke-static {v7, v0}, Lorg/apache/http/params/HttpConnectionParams;->setSoTimeout(Lorg/apache/http/params/HttpParams;I)V

    .line 1979
    new-instance v6, Lorg/apache/http/entity/StringEntity;

    const-string v21, "UTF-8"

    move-object/from16 v0, v20

    move-object/from16 v1, v21

    invoke-direct {v6, v0, v1}, Lorg/apache/http/entity/StringEntity;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1981
    .local v6, "entity":Lorg/apache/http/entity/StringEntity;
    new-instance v3, Lorg/apache/http/impl/client/DefaultHttpClient;

    invoke-direct {v3, v7}, Lorg/apache/http/impl/client/DefaultHttpClient;-><init>(Lorg/apache/http/params/HttpParams;)V

    .line 1982
    .local v3, "client":Lorg/apache/http/client/HttpClient;
    new-instance v8, Lorg/apache/http/client/methods/HttpPost;

    invoke-direct {v8, v2}, Lorg/apache/http/client/methods/HttpPost;-><init>(Ljava/lang/String;)V

    .line 1983
    .local v8, "httpPost":Lorg/apache/http/client/methods/HttpPost;
    const-string v21, "Content-type"

    const-string v22, "text/html"

    move-object/from16 v0, v21

    move-object/from16 v1, v22

    invoke-virtual {v8, v0, v1}, Lorg/apache/http/client/methods/HttpPost;->setHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 1984
    const-string v21, "C2S_DATA_VERIFY"

    move-object/from16 v0, v21

    move-object/from16 v1, v19

    invoke-virtual {v8, v0, v1}, Lorg/apache/http/client/methods/HttpPost;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 1985
    new-instance v21, Ljava/lang/StringBuilder;

    const-string v22, "verifyResultStr : "

    invoke-direct/range {v21 .. v22}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v21

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 1986
    invoke-virtual {v8, v6}, Lorg/apache/http/client/methods/HttpPost;->setEntity(Lorg/apache/http/HttpEntity;)V

    .line 1988
    invoke-interface {v3, v8}, Lorg/apache/http/client/HttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;

    move-result-object v13

    .line 1990
    .local v13, "response":Lorg/apache/http/HttpResponse;
    invoke-interface {v13}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v14

    .line 1991
    .local v14, "responseEntity":Lorg/apache/http/HttpEntity;
    invoke-static {v14}, Lorg/apache/http/util/EntityUtils;->toString(Lorg/apache/http/HttpEntity;)Ljava/lang/String;

    move-result-object v15

    .line 1993
    packed-switch p1, :pswitch_data_1

    .line 2094
    :goto_2
    const/16 v21, 0x1

    sput-boolean v21, Lcom/com2us/wrapper/module/Notice;->initialResult:Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_4
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 2103
    .end local v3    # "client":Lorg/apache/http/client/HttpClient;
    .end local v6    # "entity":Lorg/apache/http/entity/StringEntity;
    .end local v7    # "httpParameters":Lorg/apache/http/params/HttpParams;
    .end local v8    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    .end local v13    # "response":Lorg/apache/http/HttpResponse;
    .end local v14    # "responseEntity":Lorg/apache/http/HttpEntity;
    :goto_3
    :try_start_3
    new-instance v21, Ljava/lang/StringBuilder;

    const-string v22, "responseStr : "

    invoke-direct/range {v21 .. v22}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v21

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 2104
    new-instance v21, Ljava/lang/StringBuilder;

    const-string v22, "requestToServer ret : "

    invoke-direct/range {v21 .. v22}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v21

    move/from16 v1, v16

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move/from16 v21, v16

    .line 2105
    goto/16 :goto_0

    .line 1898
    :pswitch_0
    :try_start_4
    sget-boolean v21, Lcom/com2us/wrapper/module/Notice;->isUseTestServer:Z

    if-eqz v21, :cond_3

    .line 1899
    const-string v2, "http://sdev.com2us.net/common/promotion/request.c2s"

    .line 1900
    const-string v21, "appid"

    sget-object v22, Lcom/com2us/wrapper/module/Notice;->TestAppID:Ljava/lang/String;

    move-object/from16 v0, v21

    move-object/from16 v1, v22

    invoke-virtual {v11, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1906
    :goto_4
    const-string v21, "udid"

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->GetUDID()Ljava/lang/Object;

    move-result-object v22

    move-object/from16 v0, v21

    move-object/from16 v1, v22

    invoke-virtual {v11, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1907
    const-string v21, "ver"

    const/16 v22, 0x4

    move-object/from16 v0, v21

    move/from16 v1, v22

    invoke-virtual {v11, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1909
    invoke-virtual {v11}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v20

    .line 1911
    new-instance v21, Ljava/lang/StringBuilder;

    const-string v22, "verifyString : "

    invoke-direct/range {v21 .. v22}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v21

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto/16 :goto_1

    .line 1912
    :catch_0
    move-exception v5

    .line 1913
    .local v5, "e":Ljava/lang/Exception;
    :try_start_5
    invoke-virtual {v5}, Ljava/lang/Exception;->printStackTrace()V

    .line 1914
    const-string v21, "create json data Failed"

    invoke-static/range {v21 .. v21}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 1915
    const/16 v21, 0x1

    goto/16 :goto_0

    .line 1902
    .end local v5    # "e":Ljava/lang/Exception;
    :cond_3
    :try_start_6
    const-string v2, "https://s.com2us.net/common/promotion/request.c2s"

    .line 1904
    const-string v21, "appid"

    sget-object v22, Lcom/com2us/wrapper/module/Notice;->activity:Landroid/app/Activity;

    invoke-virtual/range {v22 .. v22}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v22

    move-object/from16 v0, v21

    move-object/from16 v1, v22

    invoke-virtual {v11, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_4

    .line 1866
    .end local v2    # "URL":Ljava/lang/String;
    .end local v4    # "connectivityManager":Landroid/net/ConnectivityManager;
    .end local v11    # "jsonObject":Lorg/json/JSONObject;
    .end local v12    # "netInfo":Landroid/net/NetworkInfo;
    .end local v15    # "responseStr":Ljava/lang/String;
    .end local v19    # "verifyResultStr":Ljava/lang/String;
    .end local v20    # "verifyString":Ljava/lang/String;
    :catchall_0
    move-exception v21

    monitor-exit p0

    throw v21

    .line 1921
    .restart local v2    # "URL":Ljava/lang/String;
    .restart local v4    # "connectivityManager":Landroid/net/ConnectivityManager;
    .restart local v11    # "jsonObject":Lorg/json/JSONObject;
    .restart local v12    # "netInfo":Landroid/net/NetworkInfo;
    .restart local v15    # "responseStr":Ljava/lang/String;
    .restart local v19    # "verifyResultStr":Ljava/lang/String;
    .restart local v20    # "verifyString":Ljava/lang/String;
    :pswitch_1
    :try_start_7
    sget-boolean v21, Lcom/com2us/wrapper/module/Notice;->isUseTestServer:Z

    if-eqz v21, :cond_4

    .line 1922
    const-string v2, "http://sdev.com2us.net/common/promotion/action.c2s"

    .line 1923
    const-string v21, "appid"

    sget-object v22, Lcom/com2us/wrapper/module/Notice;->TestAppID:Ljava/lang/String;

    move-object/from16 v0, v21

    move-object/from16 v1, v22

    invoke-virtual {v11, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1928
    :goto_5
    const-string v21, "udid"

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->GetUDID()Ljava/lang/Object;

    move-result-object v22

    move-object/from16 v0, v21

    move-object/from16 v1, v22

    invoke-virtual {v11, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1929
    const-string v21, "pid"

    sget v22, Lcom/com2us/wrapper/module/Notice;->pid:I

    move-object/from16 v0, v21

    move/from16 v1, v22

    invoke-virtual {v11, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1930
    const-string v21, "bid"

    sget v22, Lcom/com2us/wrapper/module/Notice;->bid:I

    move-object/from16 v0, v21

    move/from16 v1, v22

    invoke-virtual {v11, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1931
    const-string v21, "type"

    sget v22, Lcom/com2us/wrapper/module/Notice;->ISOPENED:I

    move-object/from16 v0, v21

    move/from16 v1, v22

    invoke-virtual {v11, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1933
    invoke-virtual {v11}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v20

    .line 1935
    new-instance v21, Ljava/lang/StringBuilder;

    const-string v22, "verifyString : "

    invoke-direct/range {v21 .. v22}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v21

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    goto/16 :goto_1

    .line 1936
    :catch_1
    move-exception v5

    .line 1937
    .restart local v5    # "e":Ljava/lang/Exception;
    :try_start_8
    invoke-virtual {v5}, Ljava/lang/Exception;->printStackTrace()V

    .line 1938
    const-string v21, "create json data Failed"

    invoke-static/range {v21 .. v21}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 1939
    const/16 v21, 0x1

    goto/16 :goto_0

    .line 1925
    .end local v5    # "e":Ljava/lang/Exception;
    :cond_4
    :try_start_9
    const-string v2, "https://s.com2us.net/common/promotion/action.c2s"

    .line 1926
    const-string v21, "appid"

    sget-object v22, Lcom/com2us/wrapper/module/Notice;->activity:Landroid/app/Activity;

    invoke-virtual/range {v22 .. v22}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v22

    move-object/from16 v0, v21

    move-object/from16 v1, v22

    invoke-virtual {v11, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_1
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    goto :goto_5

    .line 1945
    :pswitch_2
    :try_start_a
    sget-boolean v21, Lcom/com2us/wrapper/module/Notice;->isUseTestServer:Z

    if-eqz v21, :cond_5

    .line 1946
    const-string v2, "http://sdev.com2us.net/common/promotion/open.c2s"

    .line 1947
    const-string v21, "appid"

    sget-object v22, Lcom/com2us/wrapper/module/Notice;->TestAppID:Ljava/lang/String;

    move-object/from16 v0, v21

    move-object/from16 v1, v22

    invoke-virtual {v11, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1952
    :goto_6
    const-string v21, "udid"

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->GetUDID()Ljava/lang/Object;

    move-result-object v22

    move-object/from16 v0, v21

    move-object/from16 v1, v22

    invoke-virtual {v11, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1953
    const-string v21, "pid"

    sget v22, Lcom/com2us/wrapper/module/Notice;->pid:I

    move-object/from16 v0, v21

    move/from16 v1, v22

    invoke-virtual {v11, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1954
    const-string v21, "bid"

    sget v22, Lcom/com2us/wrapper/module/Notice;->bid:I

    move-object/from16 v0, v21

    move/from16 v1, v22

    invoke-virtual {v11, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1956
    invoke-virtual {v11}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v20

    .line 1958
    new-instance v21, Ljava/lang/StringBuilder;

    const-string v22, "verifyString : "

    invoke-direct/range {v21 .. v22}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v21

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_2
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    goto/16 :goto_1

    .line 1959
    :catch_2
    move-exception v5

    .line 1960
    .restart local v5    # "e":Ljava/lang/Exception;
    :try_start_b
    invoke-virtual {v5}, Ljava/lang/Exception;->printStackTrace()V

    .line 1961
    const-string v21, "create json data Failed"

    invoke-static/range {v21 .. v21}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    .line 1962
    const/16 v21, 0x1

    goto/16 :goto_0

    .line 1949
    .end local v5    # "e":Ljava/lang/Exception;
    :cond_5
    :try_start_c
    const-string v2, "https://s.com2us.net/common/promotion/open.c2s"

    .line 1950
    const-string v21, "appid"

    sget-object v22, Lcom/com2us/wrapper/module/Notice;->activity:Landroid/app/Activity;

    invoke-virtual/range {v22 .. v22}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v22

    move-object/from16 v0, v21

    move-object/from16 v1, v22

    invoke-virtual {v11, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_2
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    goto :goto_6

    .line 1995
    .restart local v3    # "client":Lorg/apache/http/client/HttpClient;
    .restart local v6    # "entity":Lorg/apache/http/entity/StringEntity;
    .restart local v7    # "httpParameters":Lorg/apache/http/params/HttpParams;
    .restart local v8    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    .restart local v13    # "response":Lorg/apache/http/HttpResponse;
    .restart local v14    # "responseEntity":Lorg/apache/http/HttpEntity;
    :pswitch_3
    :try_start_d
    new-instance v18, Lorg/json/JSONObject;

    move-object/from16 v0, v18

    invoke-direct {v0, v15}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1996
    .local v18, "toBeParsed":Lorg/json/JSONObject;
    const-string v21, "count"

    move-object/from16 v0, v18

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v21

    sput v21, Lcom/com2us/wrapper/module/Notice;->count:I

    .line 1997
    sget v21, Lcom/com2us/wrapper/module/Notice;->count:I

    const/16 v22, 0xa

    move/from16 v0, v21

    move/from16 v1, v22

    if-le v0, v1, :cond_6

    const/16 v21, 0xa

    sput v21, Lcom/com2us/wrapper/module/Notice;->count:I

    .line 1998
    :cond_6
    new-instance v21, Ljava/lang/StringBuilder;

    const-string v22, "count : "

    invoke-direct/range {v21 .. v22}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v22, Lcom/com2us/wrapper/module/Notice;->count:I

    invoke-virtual/range {v21 .. v22}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 1999
    const-string v21, "delay"

    move-object/from16 v0, v18

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v21

    sput v21, Lcom/com2us/wrapper/module/Notice;->delay:I

    .line 2000
    new-instance v21, Ljava/lang/StringBuilder;

    const-string v22, "delay : "

    invoke-direct/range {v21 .. v22}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v22, Lcom/com2us/wrapper/module/Notice;->delay:I

    invoke-virtual/range {v21 .. v22}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 2001
    const-string v21, "daily"

    move-object/from16 v0, v18

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v21

    sput v21, Lcom/com2us/wrapper/module/Notice;->daily:I

    .line 2002
    new-instance v21, Ljava/lang/StringBuilder;

    const-string v22, "daily : "

    invoke-direct/range {v21 .. v22}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v22, Lcom/com2us/wrapper/module/Notice;->daily:I

    invoke-virtual/range {v21 .. v22}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 2003
    const-string v21, "reward_limit"

    move-object/from16 v0, v18

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v21

    const-wide/16 v23, 0x3e8

    mul-long v21, v21, v23

    sput-wide v21, Lcom/com2us/wrapper/module/Notice;->rewardlimit:J

    .line 2004
    new-instance v21, Ljava/lang/StringBuilder;

    const-string v22, "rewardlimit : "

    invoke-direct/range {v21 .. v22}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-wide v22, Lcom/com2us/wrapper/module/Notice;->rewardlimit:J

    invoke-virtual/range {v21 .. v23}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 2005
    const-string v21, "banner"

    move-object/from16 v0, v18

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    .line 2006
    .local v10, "jArray":Lorg/json/JSONArray;
    new-instance v21, Ljava/lang/StringBuilder;

    const-string v22, "jArray : "

    invoke-direct/range {v21 .. v22}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v21

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_4
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    .line 2010
    :try_start_e
    sget v21, Lcom/com2us/wrapper/module/Notice;->count:I

    move/from16 v0, v21

    new-array v0, v0, [Lcom/com2us/wrapper/module/Notice$Banner;

    move-object/from16 v21, v0

    sput-object v21, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    .line 2012
    const/16 v17, 0x0

    .line 2013
    .local v17, "sequence":I
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_7
    sget v21, Lcom/com2us/wrapper/module/Notice;->count:I

    move/from16 v0, v17

    move/from16 v1, v21

    if-lt v0, v1, :cond_7

    .line 2061
    invoke-direct/range {p0 .. p0}, Lcom/com2us/wrapper/module/Notice;->setISOPENED()V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_3
    .catchall {:try_start_e .. :try_end_e} :catchall_0

    goto/16 :goto_2

    .line 2062
    .end local v9    # "i":I
    .end local v17    # "sequence":I
    :catch_3
    move-exception v5

    .line 2063
    .restart local v5    # "e":Ljava/lang/Exception;
    :try_start_f
    invoke-virtual {v5}, Ljava/lang/Exception;->printStackTrace()V

    .line 2064
    const-string v21, "REQUEST To Server Failed"

    invoke-static/range {v21 .. v21}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 2065
    const/16 v21, 0x0

    sput-object v21, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_4
    .catchall {:try_start_f .. :try_end_f} :catchall_0

    goto/16 :goto_2

    .line 2095
    .end local v3    # "client":Lorg/apache/http/client/HttpClient;
    .end local v5    # "e":Ljava/lang/Exception;
    .end local v6    # "entity":Lorg/apache/http/entity/StringEntity;
    .end local v7    # "httpParameters":Lorg/apache/http/params/HttpParams;
    .end local v8    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    .end local v10    # "jArray":Lorg/json/JSONArray;
    .end local v13    # "response":Lorg/apache/http/HttpResponse;
    .end local v14    # "responseEntity":Lorg/apache/http/HttpEntity;
    .end local v18    # "toBeParsed":Lorg/json/JSONObject;
    :catch_4
    move-exception v5

    .line 2096
    .restart local v5    # "e":Ljava/lang/Exception;
    :try_start_10
    invoke-virtual {v5}, Ljava/lang/Exception;->printStackTrace()V

    .line 2097
    if-nez p1, :cond_d

    const-string v21, "REQUEST To Server Failed"

    invoke-static/range {v21 .. v21}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 2100
    :goto_8
    const/16 v21, -0x3

    move-object/from16 v0, p0

    move/from16 v1, v21

    invoke-direct {v0, v1}, Lcom/com2us/wrapper/module/Notice;->postNoticeCallBack(I)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_0

    goto/16 :goto_3

    .line 2014
    .end local v5    # "e":Ljava/lang/Exception;
    .restart local v3    # "client":Lorg/apache/http/client/HttpClient;
    .restart local v6    # "entity":Lorg/apache/http/entity/StringEntity;
    .restart local v7    # "httpParameters":Lorg/apache/http/params/HttpParams;
    .restart local v8    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    .restart local v9    # "i":I
    .restart local v10    # "jArray":Lorg/json/JSONArray;
    .restart local v13    # "response":Lorg/apache/http/HttpResponse;
    .restart local v14    # "responseEntity":Lorg/apache/http/HttpEntity;
    .restart local v17    # "sequence":I
    .restart local v18    # "toBeParsed":Lorg/json/JSONObject;
    :cond_7
    add-int/lit8 v21, v17, 0x1

    :try_start_11
    invoke-virtual {v10, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v22

    const-string v23, "priority"

    invoke-virtual/range {v22 .. v23}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v22

    move/from16 v0, v21

    move/from16 v1, v22

    if-ne v0, v1, :cond_8

    .line 2016
    sget-object v21, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    new-instance v22, Lcom/com2us/wrapper/module/Notice$Banner;

    move-object/from16 v0, v22

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Lcom/com2us/wrapper/module/Notice$Banner;-><init>(Lcom/com2us/wrapper/module/Notice;)V

    aput-object v22, v21, v17

    .line 2017
    sget-object v21, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    aget-object v21, v21, v17

    invoke-virtual {v10, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v22

    const-string v23, "pid"

    invoke-virtual/range {v22 .. v23}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v22

    move/from16 v0, v22

    move-object/from16 v1, v21

    iput v0, v1, Lcom/com2us/wrapper/module/Notice$Banner;->_pid:I

    .line 2018
    sget-object v21, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    aget-object v21, v21, v17

    invoke-virtual {v10, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v22

    const-string v23, "bid"

    invoke-virtual/range {v22 .. v23}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v22

    move/from16 v0, v22

    move-object/from16 v1, v21

    iput v0, v1, Lcom/com2us/wrapper/module/Notice$Banner;->_bid:I

    .line 2019
    sget-object v21, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    aget-object v21, v21, v17

    invoke-virtual {v10, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v22

    const-string v23, "imageurl_ver"

    invoke-virtual/range {v22 .. v23}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    move-object/from16 v0, v22

    move-object/from16 v1, v21

    iput-object v0, v1, Lcom/com2us/wrapper/module/Notice$Banner;->_bannerImgVerUrl:Ljava/lang/String;

    .line 2020
    sget-object v21, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    aget-object v21, v21, v17

    invoke-virtual {v10, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v22

    const-string v23, "imageurl_hor"

    invoke-virtual/range {v22 .. v23}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    move-object/from16 v0, v22

    move-object/from16 v1, v21

    iput-object v0, v1, Lcom/com2us/wrapper/module/Notice$Banner;->_bannerImgHorUrl:Ljava/lang/String;

    .line 2021
    sget-object v21, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    aget-object v21, v21, v17

    invoke-virtual {v10, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v22

    const-string v23, "imageurl_pad"

    invoke-virtual/range {v22 .. v23}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    move-object/from16 v0, v22

    move-object/from16 v1, v21

    iput-object v0, v1, Lcom/com2us/wrapper/module/Notice$Banner;->_bannerImgPadUrl:Ljava/lang/String;

    .line 2022
    sget-object v21, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    aget-object v21, v21, v17

    invoke-virtual {v10, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v22

    const-string v23, "priority"

    invoke-virtual/range {v22 .. v23}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v22

    move/from16 v0, v22

    move-object/from16 v1, v21

    iput v0, v1, Lcom/com2us/wrapper/module/Notice$Banner;->_priority:I

    .line 2023
    sget-object v21, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    aget-object v21, v21, v17

    invoke-virtual {v10, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v22

    const-string v23, "reward"

    invoke-virtual/range {v22 .. v23}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v22

    move/from16 v0, v22

    move-object/from16 v1, v21

    iput v0, v1, Lcom/com2us/wrapper/module/Notice$Banner;->_reward:I

    .line 2029
    sget v21, Lcom/com2us/wrapper/module/Notice;->deviceState:I

    packed-switch v21, :pswitch_data_2

    .line 2046
    :goto_9
    sget-object v21, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    aget-object v21, v21, v17

    move/from16 v0, v17

    invoke-virtual {v10, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v22

    const-string v23, "downurl"

    invoke-virtual/range {v22 .. v23}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    move-object/from16 v0, v22

    move-object/from16 v1, v21

    iput-object v0, v1, Lcom/com2us/wrapper/module/Notice$Banner;->_downurl:Ljava/lang/String;

    .line 2048
    new-instance v21, Ljava/lang/StringBuilder;

    const-string v22, "banner["

    invoke-direct/range {v21 .. v22}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v21

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v21

    const-string v22, "]._pid = "

    invoke-virtual/range {v21 .. v22}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    sget-object v22, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    aget-object v22, v22, v17

    move-object/from16 v0, v22

    iget v0, v0, Lcom/com2us/wrapper/module/Notice$Banner;->_pid:I

    move/from16 v22, v0

    invoke-virtual/range {v21 .. v22}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 2049
    new-instance v21, Ljava/lang/StringBuilder;

    const-string v22, "banner["

    invoke-direct/range {v21 .. v22}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v21

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v21

    const-string v22, "]._bid = "

    invoke-virtual/range {v21 .. v22}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    sget-object v22, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    aget-object v22, v22, v17

    move-object/from16 v0, v22

    iget v0, v0, Lcom/com2us/wrapper/module/Notice$Banner;->_bid:I

    move/from16 v22, v0

    invoke-virtual/range {v21 .. v22}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 2050
    new-instance v21, Ljava/lang/StringBuilder;

    const-string v22, "banner["

    invoke-direct/range {v21 .. v22}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v21

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v21

    const-string v22, "]._bannerImgVer= "

    invoke-virtual/range {v21 .. v22}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    sget-object v22, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    aget-object v22, v22, v17

    move-object/from16 v0, v22

    iget-object v0, v0, Lcom/com2us/wrapper/module/Notice$Banner;->_bannerImgVerUrl:Ljava/lang/String;

    move-object/from16 v22, v0

    invoke-virtual/range {v21 .. v22}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 2051
    new-instance v21, Ljava/lang/StringBuilder;

    const-string v22, "banner["

    invoke-direct/range {v21 .. v22}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v21

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v21

    const-string v22, "]._bannerImgHor= "

    invoke-virtual/range {v21 .. v22}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    sget-object v22, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    aget-object v22, v22, v17

    move-object/from16 v0, v22

    iget-object v0, v0, Lcom/com2us/wrapper/module/Notice$Banner;->_bannerImgHorUrl:Ljava/lang/String;

    move-object/from16 v22, v0

    invoke-virtual/range {v21 .. v22}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 2052
    new-instance v21, Ljava/lang/StringBuilder;

    const-string v22, "banner["

    invoke-direct/range {v21 .. v22}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v21

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v21

    const-string v22, "]._bannerImgPad= "

    invoke-virtual/range {v21 .. v22}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    sget-object v22, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    aget-object v22, v22, v17

    move-object/from16 v0, v22

    iget-object v0, v0, Lcom/com2us/wrapper/module/Notice$Banner;->_bannerImgPadUrl:Ljava/lang/String;

    move-object/from16 v22, v0

    invoke-virtual/range {v21 .. v22}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 2053
    new-instance v21, Ljava/lang/StringBuilder;

    const-string v22, "banner["

    invoke-direct/range {v21 .. v22}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v21

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v21

    const-string v22, "]._downurl = "

    invoke-virtual/range {v21 .. v22}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    sget-object v22, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    aget-object v22, v22, v17

    move-object/from16 v0, v22

    iget-object v0, v0, Lcom/com2us/wrapper/module/Notice$Banner;->_downurl:Ljava/lang/String;

    move-object/from16 v22, v0

    invoke-virtual/range {v21 .. v22}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 2054
    new-instance v21, Ljava/lang/StringBuilder;

    const-string v22, "banner["

    invoke-direct/range {v21 .. v22}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v21

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v21

    const-string v22, "]._priority = "

    invoke-virtual/range {v21 .. v22}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    sget-object v22, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    aget-object v22, v22, v17

    move-object/from16 v0, v22

    iget v0, v0, Lcom/com2us/wrapper/module/Notice$Banner;->_priority:I

    move/from16 v22, v0

    invoke-virtual/range {v21 .. v22}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 2055
    new-instance v21, Ljava/lang/StringBuilder;

    const-string v22, "banner["

    invoke-direct/range {v21 .. v22}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v21

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v21

    const-string v22, "]._reward = "

    invoke-virtual/range {v21 .. v22}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    sget-object v22, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    aget-object v22, v22, v17

    move-object/from16 v0, v22

    iget v0, v0, Lcom/com2us/wrapper/module/Notice$Banner;->_reward:I

    move/from16 v22, v0

    invoke-virtual/range {v21 .. v22}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 2057
    add-int/lit8 v17, v17, 0x1

    .line 2058
    const/4 v9, 0x0

    .line 2013
    :cond_8
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_7

    .line 2031
    :pswitch_4
    sget-object v21, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    aget-object v21, v21, v17

    invoke-virtual {v10, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v22

    const-string v23, "imageurl_ver"

    invoke-virtual/range {v22 .. v23}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    invoke-static/range {v22 .. v22}, Lcom/com2us/wrapper/module/Notice;->getDataFromUrl(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v22

    move-object/from16 v0, v22

    move-object/from16 v1, v21

    iput-object v0, v1, Lcom/com2us/wrapper/module/Notice$Banner;->_bannerImgVer:Landroid/graphics/Bitmap;

    goto/16 :goto_9

    .line 2035
    :pswitch_5
    sget-object v21, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    aget-object v21, v21, v17

    invoke-virtual {v10, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v22

    const-string v23, "imageurl_hor"

    invoke-virtual/range {v22 .. v23}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    invoke-static/range {v22 .. v22}, Lcom/com2us/wrapper/module/Notice;->getDataFromUrl(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v22

    move-object/from16 v0, v22

    move-object/from16 v1, v21

    iput-object v0, v1, Lcom/com2us/wrapper/module/Notice$Banner;->_bannerImgHor:Landroid/graphics/Bitmap;

    goto/16 :goto_9

    .line 2039
    :pswitch_6
    sget-object v21, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    aget-object v21, v21, v17

    invoke-virtual {v10, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v22

    const-string v23, "imageurl_pad"

    invoke-virtual/range {v22 .. v23}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    invoke-static/range {v22 .. v22}, Lcom/com2us/wrapper/module/Notice;->getDataFromUrl(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v22

    move-object/from16 v0, v22

    move-object/from16 v1, v21

    iput-object v0, v1, Lcom/com2us/wrapper/module/Notice$Banner;->_bannerImgPad:Landroid/graphics/Bitmap;
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_3
    .catchall {:try_start_11 .. :try_end_11} :catchall_0

    goto/16 :goto_9

    .line 2071
    .end local v9    # "i":I
    .end local v10    # "jArray":Lorg/json/JSONArray;
    .end local v17    # "sequence":I
    .end local v18    # "toBeParsed":Lorg/json/JSONObject;
    :pswitch_7
    const/16 v21, 0x0

    const/16 v22, 0x2

    :try_start_12
    move/from16 v0, v21

    move/from16 v1, v22

    invoke-virtual {v15, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v21

    const-string v22, "OK"

    invoke-virtual/range {v21 .. v22}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_9

    .line 2072
    const/16 v16, 0x0

    .line 2073
    new-instance v21, Ljava/lang/StringBuilder;

    const-string v22, "Send Action OK : "

    invoke-direct/range {v21 .. v22}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v21

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    goto/16 :goto_2

    .line 2075
    :cond_9
    const/16 v21, 0x0

    const/16 v22, 0x6

    move/from16 v0, v21

    move/from16 v1, v22

    invoke-virtual {v15, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v21

    const-string v22, "FAIL|1"

    invoke-virtual/range {v21 .. v22}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_a

    .line 2076
    const/16 v16, 0x1

    .line 2077
    new-instance v21, Ljava/lang/StringBuilder;

    const-string v22, "Send Action Failed 1 : "

    invoke-direct/range {v21 .. v22}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v21

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 2078
    const/16 v21, -0x1

    move-object/from16 v0, p0

    move/from16 v1, v21

    invoke-direct {v0, v1}, Lcom/com2us/wrapper/module/Notice;->postNoticeCallBack(I)V

    goto/16 :goto_2

    .line 2080
    :cond_a
    const/16 v21, 0x0

    const/16 v22, 0x6

    move/from16 v0, v21

    move/from16 v1, v22

    invoke-virtual {v15, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v21

    const-string v22, "FAIL|2"

    invoke-virtual/range {v21 .. v22}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-nez v21, :cond_b

    const/16 v21, 0x0

    const/16 v22, 0x6

    move/from16 v0, v21

    move/from16 v1, v22

    invoke-virtual {v15, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v21

    const-string v22, " FAIL|3"

    invoke-virtual/range {v21 .. v22}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_c

    .line 2081
    :cond_b
    const/16 v16, 0x2

    .line 2082
    new-instance v21, Ljava/lang/StringBuilder;

    const-string v22, "Send Action Failed 2 : "

    invoke-direct/range {v21 .. v22}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v21

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 2083
    const/16 v21, -0x1

    move-object/from16 v0, p0

    move/from16 v1, v21

    invoke-direct {v0, v1}, Lcom/com2us/wrapper/module/Notice;->postNoticeCallBack(I)V

    goto/16 :goto_2

    .line 2086
    :cond_c
    const/16 v16, 0x3

    .line 2087
    const/16 v21, -0x1

    move-object/from16 v0, p0

    move/from16 v1, v21

    invoke-direct {v0, v1}, Lcom/com2us/wrapper/module/Notice;->postNoticeCallBack(I)V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_4
    .catchall {:try_start_12 .. :try_end_12} :catchall_0

    goto/16 :goto_2

    .line 2098
    .end local v3    # "client":Lorg/apache/http/client/HttpClient;
    .end local v6    # "entity":Lorg/apache/http/entity/StringEntity;
    .end local v7    # "httpParameters":Lorg/apache/http/params/HttpParams;
    .end local v8    # "httpPost":Lorg/apache/http/client/methods/HttpPost;
    .end local v13    # "response":Lorg/apache/http/HttpResponse;
    .end local v14    # "responseEntity":Lorg/apache/http/HttpEntity;
    .restart local v5    # "e":Ljava/lang/Exception;
    :cond_d
    const/16 v21, 0x1

    move/from16 v0, p1

    move/from16 v1, v21

    if-ne v0, v1, :cond_e

    :try_start_13
    const-string v21, "ACTION To Server Failed"

    invoke-static/range {v21 .. v21}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    goto/16 :goto_8

    .line 2099
    :cond_e
    const-string v21, "Send To Server Failed"

    invoke-static/range {v21 .. v21}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_0

    goto/16 :goto_8

    .line 1895
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch

    .line 1993
    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_3
        :pswitch_7
        :pswitch_7
    .end packed-switch

    .line 2029
    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_4
        :pswitch_5
        :pswitch_6
    .end packed-switch
.end method

.method private declared-synchronized setISOPENED()V
    .locals 8

    .prologue
    .line 1323
    monitor-enter p0

    :try_start_0
    new-instance v4, Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;-><init>(Lcom/com2us/wrapper/module/Notice$PropertyUtil;)V

    sput-object v4, Lcom/com2us/wrapper/module/Notice;->propertyUtil:Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    .line 1325
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    sget v4, Lcom/com2us/wrapper/module/Notice;->count:I

    if-lt v0, v4, :cond_1

    .line 1345
    sget v4, Lcom/com2us/wrapper/module/Notice;->daily:I

    if-eqz v4, :cond_0

    .line 1346
    sget-object v4, Lcom/com2us/wrapper/module/Notice;->propertyUtil:Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    const-string v5, "date"

    invoke-virtual {v4, v5}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1347
    .local v2, "savedDate":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "savedDate : "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 1348
    if-nez v2, :cond_4

    .line 1349
    sget-object v4, Lcom/com2us/wrapper/module/Notice;->propertyUtil:Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    const-string v5, "date"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1350
    const/4 v4, 0x0

    sput v4, Lcom/com2us/wrapper/module/Notice;->ISOPENED:I

    .line 1351
    const-string v4, "Show New Daily"

    invoke-static {v4}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 1361
    .end local v2    # "savedDate":Ljava/lang/String;
    :cond_0
    :goto_1
    sget-object v4, Lcom/com2us/wrapper/module/Notice;->propertyUtil:Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->storeProperty(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1362
    monitor-exit p0

    return-void

    .line 1326
    :cond_1
    :try_start_1
    sget-object v4, Lcom/com2us/wrapper/module/Notice;->propertyUtil:Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    sget-object v5, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    aget-object v5, v5, v0

    iget v5, v5, Lcom/com2us/wrapper/module/Notice$Banner;->_pid:I

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1327
    .local v3, "savedPid":Ljava/lang/String;
    if-nez v3, :cond_2

    .line 1328
    sget-object v4, Lcom/com2us/wrapper/module/Notice;->propertyUtil:Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    sget-object v5, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    aget-object v5, v5, v0

    iget v5, v5, Lcom/com2us/wrapper/module/Notice$Banner;->_pid:I

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    aget-object v6, v6, v0

    iget v6, v6, Lcom/com2us/wrapper/module/Notice$Banner;->_pid:I

    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1329
    const/4 v4, 0x0

    sput v4, Lcom/com2us/wrapper/module/Notice;->ISOPENED:I

    .line 1333
    :cond_2
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "setISOPENED savedPid = "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", ISOPENED = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget v5, Lcom/com2us/wrapper/module/Notice;->ISOPENED:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 1335
    sget-object v4, Lcom/com2us/wrapper/module/Notice;->propertyUtil:Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    sget-object v5, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    aget-object v5, v5, v0

    iget v5, v5, Lcom/com2us/wrapper/module/Notice$Banner;->_bid:I

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1336
    .local v1, "savedBid":Ljava/lang/String;
    if-nez v1, :cond_3

    .line 1337
    sget-object v4, Lcom/com2us/wrapper/module/Notice;->propertyUtil:Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    sget-object v5, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    aget-object v5, v5, v0

    iget v5, v5, Lcom/com2us/wrapper/module/Notice$Banner;->_bid:I

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/com2us/wrapper/module/Notice;->banner:[Lcom/com2us/wrapper/module/Notice$Banner;

    aget-object v6, v6, v0

    iget v6, v6, Lcom/com2us/wrapper/module/Notice$Banner;->_bid:I

    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1338
    const/4 v4, 0x0

    sput v4, Lcom/com2us/wrapper/module/Notice;->ISOPENED:I

    .line 1342
    :cond_3
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "setISOPENED savedBid = "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", ISOPENED = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget v5, Lcom/com2us/wrapper/module/Notice;->ISOPENED:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 1325
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    .line 1352
    .end local v1    # "savedBid":Ljava/lang/String;
    .end local v3    # "savedPid":Ljava/lang/String;
    .restart local v2    # "savedDate":Ljava/lang/String;
    :cond_4
    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    invoke-static {v4, v5}, Landroid/text/format/DateUtils;->isToday(J)Z

    move-result v4

    if-nez v4, :cond_5

    .line 1353
    sget-object v4, Lcom/com2us/wrapper/module/Notice;->propertyUtil:Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    const-string v5, "date"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1354
    const/4 v4, 0x0

    sput v4, Lcom/com2us/wrapper/module/Notice;->ISOPENED:I

    .line 1355
    const-string v4, "Show New Daily"

    invoke-static {v4}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto/16 :goto_1

    .line 1323
    .end local v0    # "i":I
    .end local v2    # "savedDate":Ljava/lang/String;
    :catchall_0
    move-exception v4

    monitor-exit p0

    throw v4

    .line 1357
    .restart local v0    # "i":I
    .restart local v2    # "savedDate":Ljava/lang/String;
    :cond_5
    :try_start_2
    const-string v4, "Today"

    invoke-static {v4}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto/16 :goto_1
.end method

.method private static setUpDefaultAdImage(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 7
    .param p0, "fileName"    # Ljava/lang/String;

    .prologue
    .line 1836
    const/4 v2, 0x0

    .line 1838
    .local v2, "imgStream":Ljava/io/InputStream;
    :try_start_0
    sget-object v4, Lcom/com2us/wrapper/module/Notice;->activity:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "common/NoticeImage/"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v2

    .line 1843
    :goto_0
    const/4 v0, 0x0

    .line 1846
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    :try_start_1
    new-instance v3, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v3}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 1847
    .local v3, "options":Landroid/graphics/BitmapFactory$Options;
    const/4 v4, 0x1

    iput v4, v3, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 1848
    const/4 v4, 0x0

    invoke-static {v2, v4, v3}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1849
    const/16 v4, 0xa0

    invoke-virtual {v0, v4}, Landroid/graphics/Bitmap;->setDensity(I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 1856
    .end local v3    # "options":Landroid/graphics/BitmapFactory$Options;
    :goto_1
    :try_start_2
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    .line 1860
    :goto_2
    return-object v0

    .line 1839
    .end local v0    # "bitmap":Landroid/graphics/Bitmap;
    :catch_0
    move-exception v1

    .line 1840
    .local v1, "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    .line 1851
    .end local v1    # "e":Ljava/io/IOException;
    .restart local v0    # "bitmap":Landroid/graphics/Bitmap;
    :catch_1
    move-exception v1

    .line 1852
    .local v1, "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    goto :goto_1

    .line 1857
    .end local v1    # "e":Ljava/lang/Exception;
    :catch_2
    move-exception v1

    .line 1858
    .local v1, "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_2
.end method

.method private strRewardDataBuilder()Ljava/lang/String;
    .locals 5

    .prologue
    .line 2189
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 2192
    .local v1, "jsonObjectPostData":Lorg/json/JSONObject;
    :try_start_0
    const-string v3, "appid"

    sget-boolean v2, Lcom/com2us/wrapper/module/Notice;->isUseTestServer:Z

    if-eqz v2, :cond_0

    sget-object v2, Lcom/com2us/wrapper/module/Notice;->TestAppID:Ljava/lang/String;

    :goto_0
    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2193
    const-string v2, "udid"

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->GetUDID()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 2197
    :goto_1
    sget-object v2, Lcom/com2us/wrapper/module/Notice;->propertyUtil:Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    const-string v3, "logData"

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 2198
    sget-object v2, Lcom/com2us/wrapper/module/Notice;->propertyUtil:Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->storeProperty(Ljava/lang/String;)V

    .line 2199
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "jsonObjectPostData : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 2200
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 2192
    :cond_0
    :try_start_1
    sget-object v2, Lcom/com2us/wrapper/module/Notice;->activity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-result-object v2

    goto :goto_0

    .line 2194
    :catch_0
    move-exception v0

    .line 2195
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1
.end method


# virtual methods
.method public bannerState()Z
    .locals 1

    .prologue
    .line 1227
    iget-boolean v0, p0, Lcom/com2us/wrapper/module/Notice;->isBannerVisible:Z

    return v0
.end method

.method public declared-synchronized destroyNotice()V
    .locals 2

    .prologue
    .line 1051
    monitor-enter p0

    :try_start_0
    const-string v0, "Destroy"

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 1053
    sget-object v0, Lcom/com2us/wrapper/module/Notice;->activity:Landroid/app/Activity;

    new-instance v1, Lcom/com2us/wrapper/module/Notice$9;

    invoke-direct {v1, p0}, Lcom/com2us/wrapper/module/Notice$9;-><init>(Lcom/com2us/wrapper/module/Notice;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1082
    monitor-exit p0

    return-void

    .line 1051
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public getReward()I
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 1233
    const/4 v0, 0x0

    .line 1235
    .local v0, "amount":I
    new-instance v2, Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    invoke-direct {v2, v5}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;-><init>(Lcom/com2us/wrapper/module/Notice$PropertyUtil;)V

    sput-object v2, Lcom/com2us/wrapper/module/Notice;->propertyUtil:Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    .line 1237
    :try_start_0
    sget-object v2, Lcom/com2us/wrapper/module/Notice;->propertyUtil:Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    const-string v3, "amount"

    invoke-virtual {v2, v3}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    .line 1242
    :goto_0
    sget-object v2, Lcom/com2us/wrapper/module/Notice;->propertyUtil:Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    const-string v3, "amount"

    const-string v4, "0"

    invoke-virtual {v2, v3, v4}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1243
    sget-object v2, Lcom/com2us/wrapper/module/Notice;->propertyUtil:Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    invoke-virtual {v2, v5}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->storeProperty(Ljava/lang/String;)V

    .line 1245
    return v0

    .line 1238
    :catch_0
    move-exception v1

    .line 1239
    .local v1, "e":Ljava/lang/Exception;
    const/4 v0, 0x0

    .line 1240
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method

.method public getVersion()I
    .locals 1

    .prologue
    .line 332
    const/16 v0, 0x99

    return v0
.end method

.method public declared-synchronized hideNotice()V
    .locals 2

    .prologue
    .line 712
    monitor-enter p0

    :try_start_0
    const-string v0, "Hide Notice"

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 714
    sget-object v0, Lcom/com2us/wrapper/module/Notice;->activity:Landroid/app/Activity;

    new-instance v1, Lcom/com2us/wrapper/module/Notice$6;

    invoke-direct {v1, p0}, Lcom/com2us/wrapper/module/Notice$6;-><init>(Lcom/com2us/wrapper/module/Notice;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 724
    monitor-exit p0

    return-void

    .line 712
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public initializeNotice(III)V
    .locals 5
    .param p1, "orientation"    # I
    .param p2, "location"    # I
    .param p3, "offsetVal"    # I

    .prologue
    const/high16 v4, 0x3f000000    # 0.5f

    const/4 v3, 0x0

    .line 338
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 339
    .local v0, "displayMetrics":Landroid/util/DisplayMetrics;
    sget-object v1, Lcom/com2us/wrapper/module/Notice;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 340
    iget v1, v0, Landroid/util/DisplayMetrics;->density:F

    sput v1, Lcom/com2us/wrapper/module/Notice;->density:F

    .line 341
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    sput v1, Lcom/com2us/wrapper/module/Notice;->screenWidth:I

    .line 342
    iget v1, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    sput v1, Lcom/com2us/wrapper/module/Notice;->screenHeight:I

    .line 343
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Density : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v2, Lcom/com2us/wrapper/module/Notice;->density:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 349
    sput p2, Lcom/com2us/wrapper/module/Notice;->bannerLocation:I

    .line 350
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "bannerLocation = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v2, Lcom/com2us/wrapper/module/Notice;->bannerLocation:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 352
    sget v1, Lcom/com2us/wrapper/module/Notice;->bannerLocation:I

    packed-switch v1, :pswitch_data_0

    .line 371
    :goto_0
    sget v1, Lcom/com2us/wrapper/module/Notice;->bannerLocation:I

    packed-switch v1, :pswitch_data_1

    .line 417
    :cond_0
    :goto_1
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/com2us/wrapper/module/Notice$3;

    invoke-direct {v2, p0, p1}, Lcom/com2us/wrapper/module/Notice$3;-><init>(Lcom/com2us/wrapper/module/Notice;I)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    sput-object v1, Lcom/com2us/wrapper/module/Notice;->sendThread:Ljava/lang/Thread;

    .line 433
    sget-object v1, Lcom/com2us/wrapper/module/Notice;->sendThread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 434
    return-void

    .line 357
    :pswitch_0
    sget-boolean v1, Lcom/com2us/wrapper/module/Notice;->usePublic:Z

    if-eqz v1, :cond_1

    sget v1, Lcom/com2us/wrapper/module/Notice;->screenHeight:I

    mul-int/2addr v1, p3

    int-to-float v1, v1

    sget v2, Lcom/com2us/wrapper/module/Notice;->GAME_ORIGINAL_HEIGHT:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    add-float/2addr v1, v4

    float-to-int p3, v1

    .line 358
    :goto_2
    goto :goto_0

    .line 357
    :cond_1
    sget v1, Lcom/com2us/wrapper/module/Notice;->screenHeight:I

    mul-int/2addr v1, p3

    int-to-float v1, v1

    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->GetOriginSourceHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    add-float/2addr v1, v4

    float-to-int p3, v1

    goto :goto_2

    .line 365
    :pswitch_1
    sget-boolean v1, Lcom/com2us/wrapper/module/Notice;->usePublic:Z

    if-eqz v1, :cond_2

    sget v1, Lcom/com2us/wrapper/module/Notice;->screenWidth:I

    mul-int/2addr v1, p3

    int-to-float v1, v1

    sget v2, Lcom/com2us/wrapper/module/Notice;->GAME_ORIGINAL_WIDTH:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    add-float/2addr v1, v4

    float-to-int p3, v1

    .line 366
    :goto_3
    goto :goto_0

    .line 365
    :cond_2
    sget v1, Lcom/com2us/wrapper/module/Notice;->screenWidth:I

    mul-int/2addr v1, p3

    int-to-float v1, v1

    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->GetOriginSourceWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    add-float/2addr v1, v4

    float-to-int p3, v1

    goto :goto_3

    .line 374
    :pswitch_2
    sput p3, Lcom/com2us/wrapper/module/Notice;->offsetTop:I

    .line 375
    sput v3, Lcom/com2us/wrapper/module/Notice;->offsetBottom:I

    .line 376
    sput v3, Lcom/com2us/wrapper/module/Notice;->offsetLeft:I

    .line 377
    sput v3, Lcom/com2us/wrapper/module/Notice;->offsetRight:I

    goto :goto_1

    .line 381
    :pswitch_3
    sput v3, Lcom/com2us/wrapper/module/Notice;->offsetTop:I

    .line 382
    sput p3, Lcom/com2us/wrapper/module/Notice;->offsetBottom:I

    .line 383
    sput v3, Lcom/com2us/wrapper/module/Notice;->offsetLeft:I

    .line 384
    sput v3, Lcom/com2us/wrapper/module/Notice;->offsetRight:I

    goto :goto_1

    .line 388
    :pswitch_4
    sput v3, Lcom/com2us/wrapper/module/Notice;->offsetTop:I

    .line 389
    sput v3, Lcom/com2us/wrapper/module/Notice;->offsetBottom:I

    .line 390
    sput v3, Lcom/com2us/wrapper/module/Notice;->offsetLeft:I

    .line 391
    sput p3, Lcom/com2us/wrapper/module/Notice;->offsetRight:I

    goto :goto_1

    .line 395
    :pswitch_5
    sput v3, Lcom/com2us/wrapper/module/Notice;->offsetTop:I

    .line 396
    sput v3, Lcom/com2us/wrapper/module/Notice;->offsetBottom:I

    .line 397
    sput p3, Lcom/com2us/wrapper/module/Notice;->offsetLeft:I

    .line 398
    sput v3, Lcom/com2us/wrapper/module/Notice;->offsetRight:I

    goto :goto_1

    .line 402
    :pswitch_6
    sput v3, Lcom/com2us/wrapper/module/Notice;->offsetTop:I

    .line 403
    sput v3, Lcom/com2us/wrapper/module/Notice;->offsetBottom:I

    .line 404
    sput v3, Lcom/com2us/wrapper/module/Notice;->offsetLeft:I

    .line 405
    sput v3, Lcom/com2us/wrapper/module/Notice;->offsetRight:I

    .line 409
    if-lez p3, :cond_3

    sput p3, Lcom/com2us/wrapper/module/Notice;->leftMargin:I

    goto :goto_1

    .line 410
    :cond_3
    if-gez p3, :cond_0

    mul-int/lit8 v1, p3, -0x1

    sput v1, Lcom/com2us/wrapper/module/Notice;->rightMargin:I

    goto/16 :goto_1

    .line 352
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
    .end packed-switch

    .line 371
    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_2
        :pswitch_3
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_6
        :pswitch_5
    .end packed-switch
.end method

.method public initializeNoticeEx(IIIIII)V
    .locals 5
    .param p1, "orientation"    # I
    .param p2, "location"    # I
    .param p3, "offsetVal"    # I
    .param p4, "bannerOrientation"    # I
    .param p5, "bannerWidth"    # I
    .param p6, "bannerHeight"    # I

    .prologue
    const/high16 v4, 0x3f000000    # 0.5f

    const/4 v3, 0x0

    .line 439
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 440
    .local v0, "displayMetrics":Landroid/util/DisplayMetrics;
    sget-object v1, Lcom/com2us/wrapper/module/Notice;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 441
    iget v1, v0, Landroid/util/DisplayMetrics;->density:F

    sput v1, Lcom/com2us/wrapper/module/Notice;->density:F

    .line 442
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    sput v1, Lcom/com2us/wrapper/module/Notice;->screenWidth:I

    .line 443
    iget v1, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    sput v1, Lcom/com2us/wrapper/module/Notice;->screenHeight:I

    .line 444
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Density : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v2, Lcom/com2us/wrapper/module/Notice;->density:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 450
    sput p2, Lcom/com2us/wrapper/module/Notice;->bannerLocation:I

    .line 451
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "bannerLocation = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v2, Lcom/com2us/wrapper/module/Notice;->bannerLocation:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 453
    sget v1, Lcom/com2us/wrapper/module/Notice;->bannerLocation:I

    packed-switch v1, :pswitch_data_0

    .line 472
    :goto_0
    sget v1, Lcom/com2us/wrapper/module/Notice;->bannerLocation:I

    packed-switch v1, :pswitch_data_1

    .line 518
    :cond_0
    :goto_1
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/com2us/wrapper/module/Notice$4;

    invoke-direct {v2, p0, p4, p5, p6}, Lcom/com2us/wrapper/module/Notice$4;-><init>(Lcom/com2us/wrapper/module/Notice;III)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    sput-object v1, Lcom/com2us/wrapper/module/Notice;->sendThread:Ljava/lang/Thread;

    .line 534
    sget-object v1, Lcom/com2us/wrapper/module/Notice;->sendThread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 535
    return-void

    .line 458
    :pswitch_0
    sget-boolean v1, Lcom/com2us/wrapper/module/Notice;->usePublic:Z

    if-eqz v1, :cond_1

    sget v1, Lcom/com2us/wrapper/module/Notice;->screenHeight:I

    mul-int/2addr v1, p3

    int-to-float v1, v1

    sget v2, Lcom/com2us/wrapper/module/Notice;->GAME_ORIGINAL_HEIGHT:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    add-float/2addr v1, v4

    float-to-int p3, v1

    .line 459
    :goto_2
    goto :goto_0

    .line 458
    :cond_1
    sget v1, Lcom/com2us/wrapper/module/Notice;->screenHeight:I

    mul-int/2addr v1, p3

    int-to-float v1, v1

    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->GetOriginSourceHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    add-float/2addr v1, v4

    float-to-int p3, v1

    goto :goto_2

    .line 466
    :pswitch_1
    sget-boolean v1, Lcom/com2us/wrapper/module/Notice;->usePublic:Z

    if-eqz v1, :cond_2

    sget v1, Lcom/com2us/wrapper/module/Notice;->screenWidth:I

    mul-int/2addr v1, p3

    int-to-float v1, v1

    sget v2, Lcom/com2us/wrapper/module/Notice;->GAME_ORIGINAL_WIDTH:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    add-float/2addr v1, v4

    float-to-int p3, v1

    .line 467
    :goto_3
    goto :goto_0

    .line 466
    :cond_2
    sget v1, Lcom/com2us/wrapper/module/Notice;->screenWidth:I

    mul-int/2addr v1, p3

    int-to-float v1, v1

    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->GetOriginSourceWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    add-float/2addr v1, v4

    float-to-int p3, v1

    goto :goto_3

    .line 475
    :pswitch_2
    sput p3, Lcom/com2us/wrapper/module/Notice;->offsetTop:I

    .line 476
    sput v3, Lcom/com2us/wrapper/module/Notice;->offsetBottom:I

    .line 477
    sput v3, Lcom/com2us/wrapper/module/Notice;->offsetLeft:I

    .line 478
    sput v3, Lcom/com2us/wrapper/module/Notice;->offsetRight:I

    goto :goto_1

    .line 482
    :pswitch_3
    sput v3, Lcom/com2us/wrapper/module/Notice;->offsetTop:I

    .line 483
    sput p3, Lcom/com2us/wrapper/module/Notice;->offsetBottom:I

    .line 484
    sput v3, Lcom/com2us/wrapper/module/Notice;->offsetLeft:I

    .line 485
    sput v3, Lcom/com2us/wrapper/module/Notice;->offsetRight:I

    goto :goto_1

    .line 489
    :pswitch_4
    sput v3, Lcom/com2us/wrapper/module/Notice;->offsetTop:I

    .line 490
    sput v3, Lcom/com2us/wrapper/module/Notice;->offsetBottom:I

    .line 491
    sput v3, Lcom/com2us/wrapper/module/Notice;->offsetLeft:I

    .line 492
    sput p3, Lcom/com2us/wrapper/module/Notice;->offsetRight:I

    goto :goto_1

    .line 496
    :pswitch_5
    sput v3, Lcom/com2us/wrapper/module/Notice;->offsetTop:I

    .line 497
    sput v3, Lcom/com2us/wrapper/module/Notice;->offsetBottom:I

    .line 498
    sput p3, Lcom/com2us/wrapper/module/Notice;->offsetLeft:I

    .line 499
    sput v3, Lcom/com2us/wrapper/module/Notice;->offsetRight:I

    goto :goto_1

    .line 503
    :pswitch_6
    sput v3, Lcom/com2us/wrapper/module/Notice;->offsetTop:I

    .line 504
    sput v3, Lcom/com2us/wrapper/module/Notice;->offsetBottom:I

    .line 505
    sput v3, Lcom/com2us/wrapper/module/Notice;->offsetLeft:I

    .line 506
    sput v3, Lcom/com2us/wrapper/module/Notice;->offsetRight:I

    .line 510
    if-lez p3, :cond_3

    sput p3, Lcom/com2us/wrapper/module/Notice;->leftMargin:I

    goto :goto_1

    .line 511
    :cond_3
    if-gez p3, :cond_0

    mul-int/lit8 v1, p3, -0x1

    sput v1, Lcom/com2us/wrapper/module/Notice;->rightMargin:I

    goto/16 :goto_1

    .line 453
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
    .end packed-switch

    .line 472
    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_2
        :pswitch_3
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_6
        :pswitch_5
    .end packed-switch
.end method

.method public reset()V
    .locals 1

    .prologue
    .line 1157
    const/4 v0, 0x0

    sput v0, Lcom/com2us/wrapper/module/Notice;->ISOPENED:I

    .line 1167
    const-string v0, "Reset"

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 1168
    return-void
.end method

.method public resume()V
    .locals 5

    .prologue
    const/4 v3, 0x0

    .line 1189
    const-string v1, "Resume"

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 1191
    sget v1, Lcom/com2us/wrapper/module/Notice;->count:I

    if-nez v1, :cond_0

    .line 1193
    const/4 v1, 0x0

    :try_start_0
    sput v1, Lcom/com2us/wrapper/module/Notice;->ISCONNECTED:I

    .line 1194
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/com2us/wrapper/module/Notice$13;

    invoke-direct {v2, p0}, Lcom/com2us/wrapper/module/Notice$13;-><init>(Lcom/com2us/wrapper/module/Notice;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    sput-object v1, Lcom/com2us/wrapper/module/Notice;->sendThread:Ljava/lang/Thread;

    .line 1203
    sget-object v1, Lcom/com2us/wrapper/module/Notice;->sendThread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1209
    :goto_0
    const/4 v1, 0x2

    invoke-direct {p0, v1}, Lcom/com2us/wrapper/module/Notice;->postNoticeCallBack(I)V

    .line 1212
    :cond_0
    iget-object v1, p0, Lcom/com2us/wrapper/module/Notice;->rHandler:Landroid/os/Handler;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1213
    const-string v1, "Rolling Timer Start"

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 1215
    :try_start_1
    iget-object v1, p0, Lcom/com2us/wrapper/module/Notice;->rHandler:Landroid/os/Handler;

    const/4 v2, 0x0

    sget v3, Lcom/com2us/wrapper/module/Notice;->rollingDelay:I

    mul-int/lit16 v3, v3, 0x3e8

    int-to-long v3, v3

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 1222
    :cond_1
    :goto_1
    invoke-direct {p0}, Lcom/com2us/wrapper/module/Notice;->requestReward()V

    .line 1223
    return-void

    .line 1204
    :catch_0
    move-exception v0

    .line 1205
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 1206
    const-string v1, "requestToServer Failed"

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 1207
    const/4 v1, -0x2

    invoke-direct {p0, v1}, Lcom/com2us/wrapper/module/Notice;->postNoticeCallBack(I)V

    goto :goto_0

    .line 1216
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_1
    move-exception v0

    .line 1217
    .restart local v0    # "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 1218
    const-string v1, "Rolling Timer Error"

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    goto :goto_1
.end method

.method public setGameResolution(II)V
    .locals 1
    .param p1, "gameOriginalWidth"    # I
    .param p2, "gameOriginalHeight"    # I

    .prologue
    .line 540
    const/4 v0, 0x1

    sput-boolean v0, Lcom/com2us/wrapper/module/Notice;->usePublic:Z

    .line 541
    sput p1, Lcom/com2us/wrapper/module/Notice;->GAME_ORIGINAL_WIDTH:I

    .line 542
    sput p2, Lcom/com2us/wrapper/module/Notice;->GAME_ORIGINAL_HEIGHT:I

    .line 543
    return-void
.end method

.method public declared-synchronized setLotate(III)V
    .locals 6
    .param p1, "orientation"    # I
    .param p2, "bannerWidth"    # I
    .param p3, "bannerHeight"    # I

    .prologue
    const/high16 v5, 0x41200000    # 10.0f

    const/high16 v4, 0x3f000000    # 0.5f

    .line 729
    monitor-enter p0

    :try_start_0
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 730
    .local v0, "displayMetrics":Landroid/util/DisplayMetrics;
    sget-object v2, Lcom/com2us/wrapper/module/Notice;->activity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 731
    iget v2, v0, Landroid/util/DisplayMetrics;->density:F

    sput v2, Lcom/com2us/wrapper/module/Notice;->density:F

    .line 732
    iget v2, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    sput v2, Lcom/com2us/wrapper/module/Notice;->screenWidth:I

    .line 733
    iget v2, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    sput v2, Lcom/com2us/wrapper/module/Notice;->screenHeight:I

    .line 734
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Density : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v3, Lcom/com2us/wrapper/module/Notice;->density:F

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 736
    sget v2, Lcom/com2us/wrapper/module/Notice;->bannerLocation:I

    packed-switch v2, :pswitch_data_0

    .line 763
    :goto_0
    const-string v2, "imgNotice_Close.png"

    sput-object v2, Lcom/com2us/wrapper/module/Notice;->CLOSEBUTTON:Ljava/lang/String;

    .line 765
    const/high16 v2, 0x41f80000    # 31.0f

    sget v3, Lcom/com2us/wrapper/module/Notice;->density:F

    mul-float/2addr v2, v3

    add-float/2addr v2, v4

    float-to-int v2, v2

    sput v2, Lcom/com2us/wrapper/module/Notice;->newsButtonWidth:I

    .line 766
    const/high16 v2, 0x42a00000    # 80.0f

    sget v3, Lcom/com2us/wrapper/module/Notice;->density:F

    mul-float/2addr v2, v3

    add-float/2addr v2, v4

    float-to-int v2, v2

    sput v2, Lcom/com2us/wrapper/module/Notice;->newsButtonHeight:I

    .line 768
    if-nez p2, :cond_b

    if-nez p3, :cond_b

    .line 770
    const/4 v2, 0x5

    if-eq p1, v2, :cond_0

    sget v2, Lcom/com2us/wrapper/module/Notice;->screenHeight:I

    sget v3, Lcom/com2us/wrapper/module/Notice;->screenWidth:I

    if-le v2, v3, :cond_3

    :cond_0
    sget v2, Lcom/com2us/wrapper/module/Notice;->screenWidth:I

    const/16 v3, 0x2d0

    if-le v2, v3, :cond_4

    .line 772
    :cond_1
    if-eqz p2, :cond_5

    .line 773
    :goto_1
    if-eqz p3, :cond_6

    .line 775
    :goto_2
    const/4 v2, 0x2

    sput v2, Lcom/com2us/wrapper/module/Notice;->deviceState:I

    .line 776
    const-string v2, "deviceState = PAD"

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 803
    :goto_3
    int-to-float v2, p2

    sget v3, Lcom/com2us/wrapper/module/Notice;->density:F

    mul-float/2addr v2, v3

    add-float/2addr v2, v4

    float-to-int v2, v2

    sput v2, Lcom/com2us/wrapper/module/Notice;->bannerLayoutWidth:I

    .line 804
    int-to-float v2, p3

    sget v3, Lcom/com2us/wrapper/module/Notice;->density:F

    mul-float/2addr v2, v3

    add-float/2addr v2, v4

    float-to-int v2, v2

    sput v2, Lcom/com2us/wrapper/module/Notice;->bannerLayoutHeight:I

    .line 806
    sget v2, Lcom/com2us/wrapper/module/Notice;->bannerLayoutWidth:I

    sget v3, Lcom/com2us/wrapper/module/Notice;->newsButtonWidth:I

    add-int/2addr v2, v3

    sget v3, Lcom/com2us/wrapper/module/Notice;->screenWidth:I

    if-le v2, v3, :cond_2

    .line 807
    sget v2, Lcom/com2us/wrapper/module/Notice;->screenWidth:I

    mul-int/lit8 v2, v2, 0x9

    int-to-float v2, v2

    div-float/2addr v2, v5

    int-to-float v3, p2

    div-float/2addr v2, v3

    sput v2, Lcom/com2us/wrapper/module/Notice;->density:F

    .line 808
    int-to-float v2, p2

    sget v3, Lcom/com2us/wrapper/module/Notice;->density:F

    mul-float/2addr v2, v3

    add-float/2addr v2, v4

    float-to-int v2, v2

    sput v2, Lcom/com2us/wrapper/module/Notice;->bannerLayoutWidth:I

    .line 809
    int-to-float v2, p3

    sget v3, Lcom/com2us/wrapper/module/Notice;->density:F

    mul-float/2addr v2, v3

    add-float/2addr v2, v4

    float-to-int v2, v2

    sput v2, Lcom/com2us/wrapper/module/Notice;->bannerLayoutHeight:I

    .line 847
    :cond_2
    :goto_4
    iget-boolean v2, p0, Lcom/com2us/wrapper/module/Notice;->isBannerCreated:Z

    if-eqz v2, :cond_d

    .line 848
    sget-object v2, Lcom/com2us/wrapper/module/Notice;->activity:Landroid/app/Activity;

    new-instance v3, Lcom/com2us/wrapper/module/Notice$7;

    invoke-direct {v3, p0}, Lcom/com2us/wrapper/module/Notice$7;-><init>(Lcom/com2us/wrapper/module/Notice;)V

    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 872
    :goto_5
    monitor-exit p0

    return-void

    .line 739
    :pswitch_0
    :try_start_1
    const-string v2, "imgNotice_News_In.png"

    sput-object v2, Lcom/com2us/wrapper/module/Notice;->NEWSBUTTON_IN:Ljava/lang/String;

    .line 740
    const-string v2, "imgNotice_News_Out.png"

    sput-object v2, Lcom/com2us/wrapper/module/Notice;->NEWSBUTTON_OUT:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 729
    .end local v0    # "displayMetrics":Landroid/util/DisplayMetrics;
    :catchall_0
    move-exception v2

    monitor-exit p0

    throw v2

    .line 744
    .restart local v0    # "displayMetrics":Landroid/util/DisplayMetrics;
    :pswitch_1
    :try_start_2
    const-string v2, "imgNotice_News_In_Left.png"

    sput-object v2, Lcom/com2us/wrapper/module/Notice;->NEWSBUTTON_IN:Ljava/lang/String;

    .line 745
    const-string v2, "imgNotice_News_Out_Left.png"

    sput-object v2, Lcom/com2us/wrapper/module/Notice;->NEWSBUTTON_OUT:Ljava/lang/String;

    goto/16 :goto_0

    .line 750
    :pswitch_2
    const-string v2, "imgNotice_News_CeilingIn.png"

    sput-object v2, Lcom/com2us/wrapper/module/Notice;->NEWSBUTTON_IN:Ljava/lang/String;

    .line 751
    const-string v2, "imgNotice_News_CeilingOut.png"

    sput-object v2, Lcom/com2us/wrapper/module/Notice;->NEWSBUTTON_OUT:Ljava/lang/String;

    goto/16 :goto_0

    .line 756
    :pswitch_3
    const-string v2, "imgNotice_News_GroundIn.png"

    sput-object v2, Lcom/com2us/wrapper/module/Notice;->NEWSBUTTON_IN:Ljava/lang/String;

    .line 757
    const-string v2, "imgNotice_News_GroundOut.png"

    sput-object v2, Lcom/com2us/wrapper/module/Notice;->NEWSBUTTON_OUT:Ljava/lang/String;

    goto/16 :goto_0

    .line 770
    :cond_3
    sget v2, Lcom/com2us/wrapper/module/Notice;->screenHeight:I

    const/16 v3, 0x2d0

    if-gt v2, v3, :cond_1

    .line 779
    :cond_4
    packed-switch p1, :pswitch_data_1

    :pswitch_4
    goto :goto_3

    .line 783
    :pswitch_5
    if-eqz p2, :cond_7

    .line 784
    :goto_6
    if-eqz p3, :cond_8

    .line 786
    :goto_7
    const/4 v2, 0x0

    sput v2, Lcom/com2us/wrapper/module/Notice;->deviceState:I

    .line 787
    const-string v2, "deviceState = VERTICAL"

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    goto/16 :goto_3

    .line 772
    :cond_5
    const/16 p2, 0x1c2

    goto/16 :goto_1

    .line 773
    :cond_6
    const/16 p3, 0x96

    goto/16 :goto_2

    .line 783
    :cond_7
    const/16 p2, 0x12c

    goto :goto_6

    .line 784
    :cond_8
    const/16 p3, 0x64

    goto :goto_7

    .line 793
    :pswitch_6
    if-eqz p2, :cond_9

    .line 794
    :goto_8
    if-eqz p3, :cond_a

    .line 796
    :goto_9
    const/4 v2, 0x1

    sput v2, Lcom/com2us/wrapper/module/Notice;->deviceState:I

    .line 797
    const-string v2, "deviceState = HORIZONTAL"

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    goto/16 :goto_3

    .line 793
    :cond_9
    const/16 p2, 0x1c2

    goto :goto_8

    .line 794
    :cond_a
    const/16 p3, 0x64

    goto :goto_9

    .line 814
    :cond_b
    int-to-float v2, p2

    sget v3, Lcom/com2us/wrapper/module/Notice;->density:F

    mul-float/2addr v2, v3

    add-float/2addr v2, v4

    float-to-int v2, v2

    sput v2, Lcom/com2us/wrapper/module/Notice;->bannerLayoutWidth:I

    .line 815
    int-to-float v2, p3

    sget v3, Lcom/com2us/wrapper/module/Notice;->density:F

    mul-float/2addr v2, v3

    add-float/2addr v2, v4

    float-to-int v2, v2

    sput v2, Lcom/com2us/wrapper/module/Notice;->bannerLayoutHeight:I

    .line 817
    sget v2, Lcom/com2us/wrapper/module/Notice;->bannerLayoutWidth:I

    sget v3, Lcom/com2us/wrapper/module/Notice;->newsButtonWidth:I

    add-int/2addr v2, v3

    sget v3, Lcom/com2us/wrapper/module/Notice;->screenWidth:I

    if-le v2, v3, :cond_c

    .line 818
    sget v2, Lcom/com2us/wrapper/module/Notice;->screenWidth:I

    mul-int/lit8 v2, v2, 0x9

    int-to-float v2, v2

    div-float/2addr v2, v5

    int-to-float v3, p2

    div-float/2addr v2, v3

    sput v2, Lcom/com2us/wrapper/module/Notice;->density:F

    .line 819
    int-to-float v2, p2

    sget v3, Lcom/com2us/wrapper/module/Notice;->density:F

    mul-float/2addr v2, v3

    add-float/2addr v2, v4

    float-to-int v2, v2

    sput v2, Lcom/com2us/wrapper/module/Notice;->bannerLayoutWidth:I

    .line 820
    int-to-float v2, p3

    sget v3, Lcom/com2us/wrapper/module/Notice;->density:F

    mul-float/2addr v2, v3

    add-float/2addr v2, v4

    float-to-int v2, v2

    sput v2, Lcom/com2us/wrapper/module/Notice;->bannerLayoutHeight:I

    .line 823
    :cond_c
    packed-switch p1, :pswitch_data_2

    :pswitch_7
    goto/16 :goto_4

    .line 826
    :pswitch_8
    const/4 v2, 0x0

    sput v2, Lcom/com2us/wrapper/module/Notice;->deviceState:I

    .line 827
    const-string v2, "deviceState = VERTICAL"

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    goto/16 :goto_4

    .line 831
    :pswitch_9
    const/4 v2, 0x1

    sput v2, Lcom/com2us/wrapper/module/Notice;->deviceState:I

    .line 832
    const-string v2, "deviceState = HORIZONTAL"

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    goto/16 :goto_4

    .line 835
    :pswitch_a
    const/4 v2, 0x2

    sput v2, Lcom/com2us/wrapper/module/Notice;->deviceState:I

    .line 836
    const-string v2, "deviceState = PAD"

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto/16 :goto_4

    .line 862
    :cond_d
    const/4 v2, 0x0

    :try_start_3
    sput v2, Lcom/com2us/wrapper/module/Notice;->ISCONNECTED:I

    .line 863
    const/4 v2, 0x0

    invoke-direct {p0, v2}, Lcom/com2us/wrapper/module/Notice;->sendToServer(I)I
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto/16 :goto_5

    .line 865
    :catch_0
    move-exception v1

    .line 866
    .local v1, "e":Ljava/lang/Exception;
    :try_start_4
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 867
    const-string v2, "requestToServer Failed"

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 868
    const/4 v2, 0x0

    sput-boolean v2, Lcom/com2us/wrapper/module/Notice;->initialResult:Z

    .line 869
    const/4 v2, -0x2

    invoke-direct {p0, v2}, Lcom/com2us/wrapper/module/Notice;->postNoticeCallBack(I)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto/16 :goto_5

    .line 736
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_3
        :pswitch_3
        :pswitch_3
    .end packed-switch

    .line 779
    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_5
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_6
    .end packed-switch

    .line 823
    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_8
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_9
        :pswitch_a
    .end packed-switch
.end method

.method public declared-synchronized showNotice()V
    .locals 2

    .prologue
    .line 574
    monitor-enter p0

    :try_start_0
    const-string v0, "Show Notice"

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 576
    sget-boolean v0, Lcom/com2us/wrapper/module/Notice;->initialResult:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 708
    :goto_0
    monitor-exit p0

    return-void

    .line 578
    :cond_0
    :try_start_1
    sget v0, Lcom/com2us/wrapper/module/Notice;->count:I

    if-nez v0, :cond_1

    sget-object v0, Lcom/com2us/wrapper/module/Notice;->bannerImg:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    :cond_1
    iget-boolean v0, p0, Lcom/com2us/wrapper/module/Notice;->isBannerCreated:Z

    if-eqz v0, :cond_2

    sget-boolean v0, Lcom/com2us/wrapper/module/Notice;->initialResult:Z

    if-nez v0, :cond_3

    .line 579
    :cond_2
    const-string v0, "Banner Image is Nothing"

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 580
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "count : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v1, Lcom/com2us/wrapper/module/Notice;->count:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 581
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "bannerImg : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/com2us/wrapper/module/Notice;->bannerImg:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 582
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "isBannerCreated : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/com2us/wrapper/module/Notice;->isBannerCreated:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 583
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "initialResult : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean v1, Lcom/com2us/wrapper/module/Notice;->initialResult:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 574
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    .line 587
    :cond_3
    :try_start_2
    sget-object v0, Lcom/com2us/wrapper/module/Notice;->activity:Landroid/app/Activity;

    new-instance v1, Lcom/com2us/wrapper/module/Notice$5;

    invoke-direct {v1, p0}, Lcom/com2us/wrapper/module/Notice$5;-><init>(Lcom/com2us/wrapper/module/Notice;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0
.end method

.method public suspend()V
    .locals 2

    .prologue
    .line 1172
    const-string v0, "Suspend"

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 1174
    sget-object v0, Lcom/com2us/wrapper/module/Notice;->activity:Landroid/app/Activity;

    new-instance v1, Lcom/com2us/wrapper/module/Notice$12;

    invoke-direct {v1, p0}, Lcom/com2us/wrapper/module/Notice$12;-><init>(Lcom/com2us/wrapper/module/Notice;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1185
    return-void
.end method

.method public declared-synchronized useTestServer()V
    .locals 3

    .prologue
    .line 1086
    monitor-enter p0

    :try_start_0
    const-string v1, "Use Test Server"

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 1087
    sget-boolean v1, Lcom/com2us/wrapper/module/Notice;->isUseTestServer:Z

    if-nez v1, :cond_0

    .line 1088
    const/4 v1, 0x1

    sput-boolean v1, Lcom/com2us/wrapper/module/Notice;->isUseTestServer:Z

    .line 1089
    const/4 v1, 0x0

    sput v1, Lcom/com2us/wrapper/module/Notice;->ISCONNECTED:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1091
    :try_start_1
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/com2us/wrapper/module/Notice$10;

    invoke-direct {v2, p0}, Lcom/com2us/wrapper/module/Notice$10;-><init>(Lcom/com2us/wrapper/module/Notice;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    sput-object v1, Lcom/com2us/wrapper/module/Notice;->sendThread:Ljava/lang/Thread;

    .line 1103
    sget-object v1, Lcom/com2us/wrapper/module/Notice;->sendThread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1110
    :cond_0
    :goto_0
    monitor-exit p0

    return-void

    .line 1104
    :catch_0
    move-exception v0

    .line 1105
    .local v0, "e":Ljava/lang/Exception;
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 1106
    const-string v1, "requestToServer Failed"

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 1107
    const/4 v1, -0x2

    invoke-direct {p0, v1}, Lcom/com2us/wrapper/module/Notice;->postNoticeCallBack(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 1086
    .end local v0    # "e":Ljava/lang/Exception;
    :catchall_0
    move-exception v1

    monitor-exit p0

    throw v1
.end method

.method public declared-synchronized useTestServerEx(Ljava/lang/String;)V
    .locals 3
    .param p1, "strAppID"    # Ljava/lang/String;

    .prologue
    .line 1114
    monitor-enter p0

    :try_start_0
    const-string v1, "Use Test Server"

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 1115
    sget-boolean v1, Lcom/com2us/wrapper/module/Notice;->isUseTestServer:Z

    if-nez v1, :cond_0

    .line 1116
    const/4 v1, 0x1

    sput-boolean v1, Lcom/com2us/wrapper/module/Notice;->isUseTestServer:Z

    .line 1117
    const/4 v1, 0x0

    sput v1, Lcom/com2us/wrapper/module/Notice;->ISCONNECTED:I

    .line 1118
    sput-object p1, Lcom/com2us/wrapper/module/Notice;->TestAppID:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1120
    :try_start_1
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/com2us/wrapper/module/Notice$11;

    invoke-direct {v2, p0}, Lcom/com2us/wrapper/module/Notice$11;-><init>(Lcom/com2us/wrapper/module/Notice;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    sput-object v1, Lcom/com2us/wrapper/module/Notice;->sendThread:Ljava/lang/Thread;

    .line 1132
    sget-object v1, Lcom/com2us/wrapper/module/Notice;->sendThread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1139
    :cond_0
    :goto_0
    monitor-exit p0

    return-void

    .line 1133
    :catch_0
    move-exception v0

    .line 1134
    .local v0, "e":Ljava/lang/Exception;
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 1135
    const-string v1, "requestToServer Failed"

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->LogI(Ljava/lang/String;)V

    .line 1136
    const/4 v1, -0x2

    invoke-direct {p0, v1}, Lcom/com2us/wrapper/module/Notice;->postNoticeCallBack(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 1114
    .end local v0    # "e":Ljava/lang/Exception;
    :catchall_0
    move-exception v1

    monitor-exit p0

    throw v1
.end method
