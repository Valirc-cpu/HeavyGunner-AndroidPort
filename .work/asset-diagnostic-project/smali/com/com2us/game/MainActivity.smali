.class public Lcom/com2us/game/MainActivity;
.super Lcom/com2us/wrapper/WrapperActivity;
.source "MainActivity.java"


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "NewApi"
    }
.end annotation


# static fields
.field private static final __APP_PACKAGE_SIZE:F = 1.91f

.field private static final __APP_SND_SIZE:F = 1.24f

.field public static activity:Lcom/com2us/game/MainActivity;

.field public static customPackageName:Ljava/lang/String;

.field public static flurryKey:Ljava/lang/String;

.field public static isKor:Z

.field public static mainactivity:Lcom/com2us/game/MainActivity;

.field public static moreGamesURL:Ljava/lang/String;

.field static test:I


# instance fields
.field private ClicktoFinish:Landroid/content/DialogInterface$OnClickListener;

.field protected DialogKeyListener:Landroid/content/DialogInterface$OnKeyListener;

.field private connectivityManager:Landroid/net/ConnectivityManager;

.field public enablePushNotification:Z

.field public isUsingHubTestServer:Z

.field public isUsingNoticeTestServer:Z

.field public isUsingPushTestServer:Z

.field private push:Lcom/com2us/module/push/Push;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 184
    const-string v0, "game"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 190
    sput-object v1, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    .line 195
    const/4 v0, 0x1

    sput-boolean v0, Lcom/com2us/game/MainActivity;->isKor:Z

    .line 196
    sput-object v1, Lcom/com2us/game/MainActivity;->moreGamesURL:Ljava/lang/String;

    .line 197
    sput-object v1, Lcom/com2us/game/MainActivity;->customPackageName:Ljava/lang/String;

    .line 198
    sput-object v1, Lcom/com2us/game/MainActivity;->flurryKey:Ljava/lang/String;

    .line 199
    sput-object v1, Lcom/com2us/game/MainActivity;->activity:Lcom/com2us/game/MainActivity;

    .line 1873
    const/4 v0, 0x0

    sput v0, Lcom/com2us/game/MainActivity;->test:I

    .line 105
    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 105
    invoke-direct {p0}, Lcom/com2us/wrapper/WrapperActivity;-><init>()V

    .line 170
    iput-object v2, p0, Lcom/com2us/game/MainActivity;->connectivityManager:Landroid/net/ConnectivityManager;

    .line 172
    new-instance v0, Lcom/com2us/game/MainActivity$1;

    invoke-direct {v0, p0}, Lcom/com2us/game/MainActivity$1;-><init>(Lcom/com2us/game/MainActivity;)V

    iput-object v0, p0, Lcom/com2us/game/MainActivity;->DialogKeyListener:Landroid/content/DialogInterface$OnKeyListener;

    .line 177
    new-instance v0, Lcom/com2us/game/MainActivity$2;

    invoke-direct {v0, p0}, Lcom/com2us/game/MainActivity$2;-><init>(Lcom/com2us/game/MainActivity;)V

    iput-object v0, p0, Lcom/com2us/game/MainActivity;->ClicktoFinish:Landroid/content/DialogInterface$OnClickListener;

    .line 200
    iput-boolean v1, p0, Lcom/com2us/game/MainActivity;->isUsingNoticeTestServer:Z

    .line 201
    iput-boolean v1, p0, Lcom/com2us/game/MainActivity;->isUsingHubTestServer:Z

    .line 207
    iput-object v2, p0, Lcom/com2us/game/MainActivity;->push:Lcom/com2us/module/push/Push;

    .line 208
    iput-boolean v1, p0, Lcom/com2us/game/MainActivity;->enablePushNotification:Z

    .line 209
    iput-boolean v1, p0, Lcom/com2us/game/MainActivity;->isUsingPushTestServer:Z

    .line 105
    return-void
.end method

.method private GetAvailableIndexOfEditText()I
    .locals 2

    .prologue
    .line 1867
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    const/16 v1, 0x20

    if-lt v0, v1, :cond_1

    .line 1870
    const/4 v0, -0x1

    .end local v0    # "i":I
    :cond_0
    return v0

    .line 1868
    .restart local v0    # "i":I
    :cond_1
    iget-object v1, p0, Lcom/com2us/game/MainActivity;->g_checkflag:[Z

    aget-boolean v1, v1, v0

    if-eqz v1, :cond_0

    .line 1867
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private InitializeSecurityModule()V
    .locals 0

    .prologue
    .line 574
    return-void
.end method

.method private UserInputOver(Landroid/widget/EditText;Ljava/lang/String;)V
    .locals 1
    .param p1, "editField"    # Landroid/widget/EditText;
    .param p2, "str"    # Ljava/lang/String;

    .prologue
    .line 1739
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1740
    sput-object p2, Lcom/com2us/wrapper/WrapperJinterface;->userInputString:Ljava/lang/String;

    .line 1741
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->wrapperJinterface:Lcom/com2us/wrapper/WrapperJinterface;

    invoke-virtual {v0}, Lcom/com2us/wrapper/WrapperJinterface;->callNativeDefaultUserInput()V

    .line 1742
    return-void
.end method

.method static synthetic access$0(Lcom/com2us/game/MainActivity;)Landroid/media/AudioManager;
    .locals 1

    .prologue
    .line 105
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->audioManager:Landroid/media/AudioManager;

    return-object v0
.end method

.method static synthetic access$1(Lcom/com2us/game/MainActivity;I)V
    .locals 0

    .prologue
    .line 105
    iput p1, p0, Lcom/com2us/game/MainActivity;->previousMediaVolInGame:I

    return-void
.end method

.method static synthetic access$10(Lcom/com2us/game/MainActivity;)[Z
    .locals 1

    .prologue
    .line 105
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_isFocus:[Z

    return-object v0
.end method

.method static synthetic access$11(Lcom/com2us/game/MainActivity;Landroid/widget/EditText;)V
    .locals 0

    .prologue
    .line 105
    iput-object p1, p0, Lcom/com2us/game/MainActivity;->g_focusededitText:Landroid/widget/EditText;

    return-void
.end method

.method static synthetic access$12(Lcom/com2us/game/MainActivity;)[I
    .locals 1

    .prologue
    .line 105
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_userInputCB:[I

    return-object v0
.end method

.method static synthetic access$13(Lcom/com2us/game/MainActivity;)Z
    .locals 1

    .prologue
    .line 105
    iget-boolean v0, p0, Lcom/com2us/game/MainActivity;->g_justSecureChanged:Z

    return v0
.end method

.method static synthetic access$14(Lcom/com2us/game/MainActivity;)Z
    .locals 1

    .prologue
    .line 105
    iget-boolean v0, p0, Lcom/com2us/game/MainActivity;->g_justkeyboardChanged:Z

    return v0
.end method

.method static synthetic access$15(Lcom/com2us/game/MainActivity;)[Ljava/lang/String;
    .locals 1

    .prologue
    .line 105
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_Text:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;
    .locals 1

    .prologue
    .line 105
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_editText:[Landroid/widget/EditText;

    return-object v0
.end method

.method static synthetic access$17(Lcom/com2us/game/MainActivity;Z)V
    .locals 0

    .prologue
    .line 105
    iput-boolean p1, p0, Lcom/com2us/game/MainActivity;->g_justSecureChanged:Z

    return-void
.end method

.method static synthetic access$18(Lcom/com2us/game/MainActivity;Z)V
    .locals 0

    .prologue
    .line 105
    iput-boolean p1, p0, Lcom/com2us/game/MainActivity;->g_justkeyboardChanged:Z

    return-void
.end method

.method static synthetic access$19(Lcom/com2us/game/MainActivity;)[[I
    .locals 1

    .prologue
    .line 105
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_frameData:[[I

    return-object v0
.end method

.method static synthetic access$2(Lcom/com2us/game/MainActivity;)I
    .locals 1

    .prologue
    .line 105
    iget v0, p0, Lcom/com2us/game/MainActivity;->previousMediaVolOutOfGame:I

    return v0
.end method

.method static synthetic access$20(Lcom/com2us/game/MainActivity;)[Landroid/widget/FrameLayout;
    .locals 1

    .prologue
    .line 105
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_frameLayout:[Landroid/widget/FrameLayout;

    return-object v0
.end method

.method static synthetic access$21(Lcom/com2us/game/MainActivity;Landroid/view/View;I)V
    .locals 0

    .prologue
    .line 1726
    invoke-direct {p0, p1, p2}, Lcom/com2us/game/MainActivity;->setControlWidthbyPixel(Landroid/view/View;I)V

    return-void
.end method

.method static synthetic access$22(Lcom/com2us/game/MainActivity;Landroid/view/View;I)V
    .locals 0

    .prologue
    .line 1732
    invoke-direct {p0, p1, p2}, Lcom/com2us/game/MainActivity;->setControlHeightbyPixel(Landroid/view/View;I)V

    return-void
.end method

.method static synthetic access$23(Lcom/com2us/game/MainActivity;Landroid/widget/EditText;I)V
    .locals 0

    .prologue
    .line 1814
    invoke-direct {p0, p1, p2}, Lcom/com2us/game/MainActivity;->setEditTextTextChangedListener(Landroid/widget/EditText;I)V

    return-void
.end method

.method static synthetic access$24(Lcom/com2us/game/MainActivity;Landroid/widget/EditText;I)V
    .locals 0

    .prologue
    .line 1797
    invoke-direct {p0, p1, p2}, Lcom/com2us/game/MainActivity;->setEditTextFocusChangedListener(Landroid/widget/EditText;I)V

    return-void
.end method

.method static synthetic access$25(Lcom/com2us/game/MainActivity;Landroid/widget/EditText;I)V
    .locals 0

    .prologue
    .line 1844
    invoke-direct {p0, p1, p2}, Lcom/com2us/game/MainActivity;->setEditTextEditorActionListener(Landroid/widget/EditText;I)V

    return-void
.end method

.method static synthetic access$26(Lcom/com2us/game/MainActivity;)[Landroid/text/TextWatcher;
    .locals 1

    .prologue
    .line 105
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_TextWatcher:[Landroid/text/TextWatcher;

    return-object v0
.end method

.method static synthetic access$27(Lcom/com2us/game/MainActivity;)Landroid/opengl/GLSurfaceView;
    .locals 1

    .prologue
    .line 105
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->wrapperView:Landroid/opengl/GLSurfaceView;

    return-object v0
.end method

.method static synthetic access$28(Lcom/com2us/game/MainActivity;)[I
    .locals 1

    .prologue
    .line 105
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_TextColor:[I

    return-object v0
.end method

.method static synthetic access$29(Lcom/com2us/game/MainActivity;)[I
    .locals 1

    .prologue
    .line 105
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_BackColor:[I

    return-object v0
.end method

.method static synthetic access$3(Lcom/com2us/game/MainActivity;)Landroid/hardware/SensorManager;
    .locals 1

    .prologue
    .line 105
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->sensorManager:Landroid/hardware/SensorManager;

    return-object v0
.end method

.method static synthetic access$30(Lcom/com2us/game/MainActivity;)[I
    .locals 1

    .prologue
    .line 105
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_keyboardType:[I

    return-object v0
.end method

.method static synthetic access$31(Lcom/com2us/game/MainActivity;)[I
    .locals 1

    .prologue
    .line 105
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_capitalizeType:[I

    return-object v0
.end method

.method static synthetic access$32(Lcom/com2us/game/MainActivity;)[Ljava/lang/String;
    .locals 1

    .prologue
    .line 105
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_Hint:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$4(Lcom/com2us/game/MainActivity;)Lcom/com2us/wrapper/GyroManager;
    .locals 1

    .prologue
    .line 105
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->gyroManager:Lcom/com2us/wrapper/GyroManager;

    return-object v0
.end method

.method static synthetic access$5(Lcom/com2us/game/MainActivity;I)V
    .locals 0

    .prologue
    .line 105
    iput p1, p0, Lcom/com2us/game/MainActivity;->previousMediaVolOutOfGame:I

    return-void
.end method

.method static synthetic access$6(Lcom/com2us/game/MainActivity;)I
    .locals 1

    .prologue
    .line 105
    iget v0, p0, Lcom/com2us/game/MainActivity;->previousMediaVolInGame:I

    return v0
.end method

.method static synthetic access$7(Lcom/com2us/game/MainActivity;)Landroid/hardware/Sensor;
    .locals 1

    .prologue
    .line 105
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->accelerometer_sensor:Landroid/hardware/Sensor;

    return-object v0
.end method

.method static synthetic access$8(Lcom/com2us/game/MainActivity;)Lcom/com2us/wrapper/WrapperJinterface;
    .locals 1

    .prologue
    .line 105
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->wrapperJinterface:Lcom/com2us/wrapper/WrapperJinterface;

    return-object v0
.end method

.method static synthetic access$9(Lcom/com2us/game/MainActivity;Landroid/widget/EditText;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 1738
    invoke-direct {p0, p1, p2}, Lcom/com2us/game/MainActivity;->UserInputOver(Landroid/widget/EditText;Ljava/lang/String;)V

    return-void
.end method

.method public static getCustomPackageName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 2555
    sget-object v0, Lcom/com2us/game/MainActivity;->customPackageName:Ljava/lang/String;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/com2us/game/MainActivity;->customPackageName:Ljava/lang/String;

    :goto_0
    return-object v0

    :cond_0
    sget-object v0, Lcom/com2us/game/MainActivity;->activity:Lcom/com2us/game/MainActivity;

    .line 2556
    invoke-virtual {v0}, Lcom/com2us/game/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public static getFlurryKey()Ljava/lang/String;
    .locals 1

    .prologue
    .line 2560
    sget-object v0, Lcom/com2us/game/MainActivity;->flurryKey:Ljava/lang/String;

    return-object v0
.end method

.method public static getMoreGamesURL()Ljava/lang/String;
    .locals 1

    .prologue
    .line 2564
    sget-object v0, Lcom/com2us/game/MainActivity;->moreGamesURL:Ljava/lang/String;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/com2us/game/MainActivity;->moreGamesURL:Ljava/lang/String;

    :goto_0
    return-object v0

    :cond_0
    const-string v0, "http://www.com2us.com/"

    goto :goto_0
.end method

.method private removeFileRecursive(Ljava/lang/String;)V
    .locals 5
    .param p1, "path"    # Ljava/lang/String;

    .prologue
    .line 624
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 625
    .local v2, "thisfile":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 626
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 627
    invoke-virtual {v2}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    .line 628
    .local v0, "childfiles":[Ljava/lang/String;
    if-eqz v0, :cond_0

    .line 629
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v3, v0

    if-lt v1, v3, :cond_2

    .line 632
    .end local v0    # "childfiles":[Ljava/lang/String;
    .end local v1    # "i":I
    :cond_0
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 634
    :cond_1
    return-void

    .line 630
    .restart local v0    # "childfiles":[Ljava/lang/String;
    .restart local v1    # "i":I
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v4, v0, v1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/com2us/game/MainActivity;->removeFileRecursive(Ljava/lang/String;)V

    .line 629
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method private setButtonOnClickListener()V
    .locals 3

    .prologue
    .line 1765
    const v2, 0x7f0b00cc

    invoke-virtual {p0, v2}, Lcom/com2us/game/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 1766
    .local v1, "enterButton":Landroid/widget/Button;
    new-instance v2, Lcom/com2us/game/MainActivity$17;

    invoke-direct {v2, p0}, Lcom/com2us/game/MainActivity$17;-><init>(Lcom/com2us/game/MainActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1772
    const v2, 0x7f0b00cb

    invoke-virtual {p0, v2}, Lcom/com2us/game/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1773
    .local v0, "cancelButton":Landroid/widget/Button;
    new-instance v2, Lcom/com2us/game/MainActivity$18;

    invoke-direct {v2, p0}, Lcom/com2us/game/MainActivity$18;-><init>(Lcom/com2us/game/MainActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1780
    return-void
.end method

.method private setControlHeightbyPercent(Landroid/view/View;D)V
    .locals 6
    .param p1, "view"    # Landroid/view/View;
    .param p2, "percent"    # D

    .prologue
    .line 1720
    invoke-virtual {p0}, Lcom/com2us/game/MainActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 1721
    .local v0, "disp":Landroid/view/Display;
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 1722
    .local v1, "lp":Landroid/view/ViewGroup$LayoutParams;
    invoke-virtual {v0}, Landroid/view/Display;->getHeight()I

    move-result v2

    int-to-double v2, v2

    mul-double/2addr v2, p2

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    div-double/2addr v2, v4

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    add-double/2addr v2, v4

    double-to-int v2, v2

    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1723
    invoke-virtual {p1, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1724
    return-void
.end method

.method private setControlHeightbyPixel(Landroid/view/View;I)V
    .locals 1
    .param p1, "view"    # Landroid/view/View;
    .param p2, "height"    # I

    .prologue
    .line 1733
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 1734
    .local v0, "lp":Landroid/view/ViewGroup$LayoutParams;
    iput p2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1735
    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1736
    return-void
.end method

.method private setControlWidthbyPercent(Landroid/view/View;D)V
    .locals 6
    .param p1, "view"    # Landroid/view/View;
    .param p2, "percent"    # D

    .prologue
    .line 1713
    invoke-virtual {p0}, Lcom/com2us/game/MainActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 1714
    .local v0, "disp":Landroid/view/Display;
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 1715
    .local v1, "lp":Landroid/view/ViewGroup$LayoutParams;
    invoke-virtual {v0}, Landroid/view/Display;->getWidth()I

    move-result v2

    int-to-double v2, v2

    mul-double/2addr v2, p2

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    div-double/2addr v2, v4

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    add-double/2addr v2, v4

    double-to-int v2, v2

    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 1716
    invoke-virtual {p1, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1717
    return-void
.end method

.method private setControlWidthbyPixel(Landroid/view/View;I)V
    .locals 1
    .param p1, "view"    # Landroid/view/View;
    .param p2, "width"    # I

    .prologue
    .line 1727
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 1728
    .local v0, "lp":Landroid/view/ViewGroup$LayoutParams;
    iput p2, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 1729
    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1730
    return-void
.end method

.method private setDefaultEditTextTextChangedListener(Landroid/widget/EditText;)V
    .locals 1
    .param p1, "edit"    # Landroid/widget/EditText;

    .prologue
    .line 1783
    new-instance v0, Lcom/com2us/game/MainActivity$19;

    invoke-direct {v0, p0}, Lcom/com2us/game/MainActivity$19;-><init>(Lcom/com2us/game/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 1795
    return-void
.end method

.method private setEditTextEditorActionListener(Landroid/widget/EditText;I)V
    .locals 1
    .param p1, "edit"    # Landroid/widget/EditText;
    .param p2, "index"    # I

    .prologue
    .line 1845
    new-instance v0, Lcom/com2us/game/MainActivity$22;

    invoke-direct {v0, p0, p2}, Lcom/com2us/game/MainActivity$22;-><init>(Lcom/com2us/game/MainActivity;I)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 1864
    return-void
.end method

.method private setEditTextFocusChangedListener(Landroid/widget/EditText;I)V
    .locals 1
    .param p1, "edit"    # Landroid/widget/EditText;
    .param p2, "index"    # I

    .prologue
    .line 1799
    new-instance v0, Lcom/com2us/game/MainActivity$20;

    invoke-direct {v0, p0, p2}, Lcom/com2us/game/MainActivity$20;-><init>(Lcom/com2us/game/MainActivity;I)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 1812
    return-void
.end method

.method private setEditTextOnKeyListener(Landroid/widget/EditText;)V
    .locals 1
    .param p1, "edit"    # Landroid/widget/EditText;

    .prologue
    .line 1745
    new-instance v0, Lcom/com2us/game/MainActivity$16;

    invoke-direct {v0, p0}, Lcom/com2us/game/MainActivity$16;-><init>(Lcom/com2us/game/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 1762
    return-void
.end method

.method private setEditTextTextChangedListener(Landroid/widget/EditText;I)V
    .locals 2
    .param p1, "edit"    # Landroid/widget/EditText;
    .param p2, "index"    # I

    .prologue
    .line 1815
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_TextWatcher:[Landroid/text/TextWatcher;

    new-instance v1, Lcom/com2us/game/MainActivity$21;

    invoke-direct {v1, p0, p2}, Lcom/com2us/game/MainActivity$21;-><init>(Lcom/com2us/game/MainActivity;I)V

    aput-object v1, v0, p2

    .line 1841
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_TextWatcher:[Landroid/text/TextWatcher;

    aget-object v0, v0, p2

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 1842
    return-void
.end method


# virtual methods
.method public InitializeExitButton()V
    .locals 5

    .prologue
    .line 1625
    const v3, 0x7f0b00d5

    invoke-virtual {p0, v3}, Lcom/com2us/game/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1627
    .local v0, "exit_btn":Landroid/widget/Button;
    invoke-virtual {v0}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 1626
    check-cast v1, Landroid/widget/RelativeLayout$LayoutParams;

    .line 1629
    .local v1, "rlp":Landroid/widget/RelativeLayout$LayoutParams;
    sget-object v3, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    .line 1630
    const v4, 0x7f0b00cd

    invoke-virtual {v3, v4}, Lcom/com2us/game/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 1631
    .local v2, "skin_top":Landroid/view/View;
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v3

    const/16 v4, 0x8

    if-ne v3, v4, :cond_0

    .line 1632
    const/16 v3, 0xa

    invoke-virtual {v1, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 1636
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1637
    return-void

    .line 1634
    :cond_0
    const/4 v3, 0x3

    invoke-virtual {v2}, Landroid/view/View;->getId()I

    move-result v4

    invoke-virtual {v1, v3, v4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    goto :goto_0
.end method

.method public InitializeProgressStatus(Ljava/lang/String;)V
    .locals 6
    .param p1, "text"    # Ljava/lang/String;

    .prologue
    .line 686
    const v4, 0x7f0b00d4

    invoke-virtual {p0, v4}, Lcom/com2us/game/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 687
    .local v0, "progress_text":Landroid/widget/TextView;
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 688
    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-virtual {p0, v4, v5}, Lcom/com2us/game/MainActivity;->ProgressBarStatus(II)V

    .line 690
    const v4, 0x7f0b00d2

    invoke-virtual {p0, v4}, Lcom/com2us/game/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    .line 692
    .local v1, "progresslayout":Landroid/widget/RelativeLayout;
    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    .line 691
    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    .line 694
    .local v2, "rlp":Landroid/widget/RelativeLayout$LayoutParams;
    sget-object v4, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    .line 695
    const v5, 0x7f0b00ce

    invoke-virtual {v4, v5}, Lcom/com2us/game/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 696
    .local v3, "skin_bottom":Landroid/view/View;
    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v4

    const/16 v5, 0x8

    if-ne v4, v5, :cond_0

    .line 697
    const/16 v4, 0xc

    invoke-virtual {v2, v4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 701
    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 702
    return-void

    .line 699
    :cond_0
    const/4 v4, 0x2

    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result v5

    invoke-virtual {v2, v4, v5}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    goto :goto_0
.end method

.method public NetBillClose(I)V
    .locals 0
    .param p1, "platform"    # I

    .prologue
    .line 1540
    packed-switch p1, :pswitch_data_0

    .line 1552
    :pswitch_0
    return-void

    .line 1540
    :pswitch_data_0
    .packed-switch 0x28
        :pswitch_0
    .end packed-switch
.end method

.method public NetBillConnect(I)V
    .locals 0
    .param p1, "platform"    # I

    .prologue
    .line 1405
    packed-switch p1, :pswitch_data_0

    .line 1418
    :pswitch_0
    return-void

    .line 1405
    :pswitch_data_0
    .packed-switch 0x28
        :pswitch_0
    .end packed-switch
.end method

.method public NetBillSocketClose(I)V
    .locals 0
    .param p1, "platform"    # I

    .prologue
    .line 1518
    packed-switch p1, :pswitch_data_0

    .line 1537
    :pswitch_0
    return-void

    .line 1518
    :pswitch_data_0
    .packed-switch 0x28
        :pswitch_0
    .end packed-switch
.end method

.method public NetBillSocketConnect(Ljava/lang/String;IZI)V
    .locals 0
    .param p1, "addr"    # Ljava/lang/String;
    .param p2, "port"    # I
    .param p3, "_mode"    # Z
    .param p4, "platform"    # I

    .prologue
    .line 1422
    packed-switch p4, :pswitch_data_0

    .line 1450
    :pswitch_0
    return-void

    .line 1422
    :pswitch_data_0
    .packed-switch 0x28
        :pswitch_0
    .end packed-switch
.end method

.method public NetBillSocketRead([BII)V
    .locals 0
    .param p1, "buf"    # [B
    .param p2, "len"    # I
    .param p3, "platform"    # I

    .prologue
    .line 1487
    packed-switch p3, :pswitch_data_0

    .line 1515
    :pswitch_0
    return-void

    .line 1487
    :pswitch_data_0
    .packed-switch 0x28
        :pswitch_0
    .end packed-switch
.end method

.method public NetBillSocketWrite([BII)V
    .locals 0
    .param p1, "buf"    # [B
    .param p2, "len"    # I
    .param p3, "platform"    # I

    .prologue
    .line 1453
    packed-switch p3, :pswitch_data_0

    .line 1484
    :pswitch_0
    return-void

    .line 1453
    :pswitch_data_0
    .packed-switch 0x28
        :pswitch_0
    .end packed-switch
.end method

.method public ProgressBarStatus(II)V
    .locals 5
    .param p1, "cur"    # I
    .param p2, "total"    # I

    .prologue
    .line 681
    const v1, 0x7f0b00d3

    invoke-virtual {p0, v1}, Lcom/com2us/game/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    .line 682
    .local v0, "progress":Landroid/widget/ProgressBar;
    const-wide/high16 v1, 0x4059000000000000L    # 100.0

    int-to-double v3, p1

    mul-double/2addr v1, v3

    int-to-double v3, p2

    div-double/2addr v1, v3

    double-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 683
    return-void
.end method

.method public UicCreateTextInput(IIIIII)I
    .locals 9
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "w"    # I
    .param p4, "h"    # I
    .param p5, "type"    # I
    .param p6, "cb"    # I

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 1877
    invoke-direct {p0}, Lcom/com2us/game/MainActivity;->GetAvailableIndexOfEditText()I

    move-result v2

    .line 1878
    .local v2, "index":I
    iget-object v7, p0, Lcom/com2us/game/MainActivity;->g_checkflag:[Z

    aput-boolean v0, v7, v2

    .line 1879
    iget-object v7, p0, Lcom/com2us/game/MainActivity;->g_Text:[Ljava/lang/String;

    const-string v8, ""

    aput-object v8, v7, v2

    .line 1880
    iget-object v7, p0, Lcom/com2us/game/MainActivity;->g_Hint:[Ljava/lang/String;

    const-string v8, ""

    aput-object v8, v7, v2

    .line 1881
    move v3, p1

    .line 1882
    .local v3, "fx":I
    move v4, p2

    .line 1883
    .local v4, "fy":I
    move v5, p3

    .line 1884
    .local v5, "fw":I
    move v6, p4

    .line 1885
    .local v6, "fh":I
    iget-object v7, p0, Lcom/com2us/game/MainActivity;->g_BackColor:[I

    const/4 v8, -0x1

    aput v8, v7, v2

    .line 1886
    iget-object v7, p0, Lcom/com2us/game/MainActivity;->g_TextColor:[I

    const/high16 v8, -0x1000000

    aput v8, v7, v2

    .line 1887
    iget-object v7, p0, Lcom/com2us/game/MainActivity;->g_keyboardType:[I

    aput v1, v7, v2

    .line 1888
    iget-object v7, p0, Lcom/com2us/game/MainActivity;->g_capitalizeType:[I

    aput v1, v7, v2

    .line 1889
    iget-object v7, p0, Lcom/com2us/game/MainActivity;->g_returnKeyType:[I

    aput v0, v7, v2

    .line 1891
    iget-object v7, p0, Lcom/com2us/game/MainActivity;->g_isSingleLine:[Z

    if-nez p5, :cond_0

    :goto_0
    aput-boolean v0, v7, v2

    .line 1895
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_TextSize:[I

    const/16 v1, 0xd

    aput v1, v0, v2

    .line 1896
    new-instance v0, Lcom/com2us/game/MainActivity$23;

    move-object v1, p0

    move v7, p5

    move v8, p6

    invoke-direct/range {v0 .. v8}, Lcom/com2us/game/MainActivity$23;-><init>(Lcom/com2us/game/MainActivity;IIIIIII)V

    invoke-virtual {p0, v0}, Lcom/com2us/game/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1939
    return v2

    :cond_0
    move v0, v1

    .line 1891
    goto :goto_0
.end method

.method public UicDestroyTextInput(I)I
    .locals 2
    .param p1, "handle"    # I

    .prologue
    const/4 v0, 0x0

    .line 1943
    iget-object v1, p0, Lcom/com2us/game/MainActivity;->g_checkflag:[Z

    aget-boolean v1, v1, p1

    if-nez v1, :cond_0

    .line 1944
    const/4 v0, -0x1

    .line 1970
    :goto_0
    return v0

    .line 1946
    :cond_0
    iget-object v1, p0, Lcom/com2us/game/MainActivity;->g_checkflag:[Z

    aput-boolean v0, v1, p1

    .line 1948
    new-instance v1, Lcom/com2us/game/MainActivity$24;

    invoke-direct {v1, p0, p1}, Lcom/com2us/game/MainActivity$24;-><init>(Lcom/com2us/game/MainActivity;I)V

    invoke-virtual {p0, v1}, Lcom/com2us/game/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method public UicGetTextInputProperty_BACK_COLOR(I)I
    .locals 1
    .param p1, "handle"    # I

    .prologue
    .line 2420
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_checkflag:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_0

    .line 2421
    const/4 v0, -0x1

    .line 2422
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_BackColor:[I

    aget v0, v0, p1

    goto :goto_0
.end method

.method public UicGetTextInputProperty_FOCUS(I)I
    .locals 1
    .param p1, "handle"    # I

    .prologue
    .line 2449
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_checkflag:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_0

    .line 2450
    const/4 v0, -0x1

    .line 2452
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_isFocus:[Z

    aget-boolean v0, v0, p1

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public UicGetTextInputProperty_FRAME(I)[I
    .locals 1
    .param p1, "handle"    # I

    .prologue
    .line 2408
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_checkflag:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_0

    .line 2409
    const/4 v0, 0x0

    .line 2410
    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_frameData:[[I

    aget-object v0, v0, p1

    goto :goto_0
.end method

.method public UicGetTextInputProperty_KEYBOARD_CAPITALIZATION(I)I
    .locals 1
    .param p1, "handle"    # I

    .prologue
    .line 2436
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_checkflag:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_0

    .line 2437
    const/4 v0, -0x1

    .line 2438
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_capitalizeType:[I

    aget v0, v0, p1

    goto :goto_0
.end method

.method public UicGetTextInputProperty_KEYBOARD_TYPE(I)I
    .locals 1
    .param p1, "handle"    # I

    .prologue
    .line 2426
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_checkflag:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_0

    .line 2427
    const/4 v0, -0x1

    .line 2432
    :goto_0
    return v0

    .line 2429
    :cond_0
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_isSecure:[Z

    aget-boolean v0, v0, p1

    if-eqz v0, :cond_1

    .line 2430
    const/4 v0, 0x4

    goto :goto_0

    .line 2432
    :cond_1
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_keyboardType:[I

    aget v0, v0, p1

    goto :goto_0
.end method

.method public UicGetTextInputProperty_PLACEHOLDER(I)Ljava/lang/Object;
    .locals 1
    .param p1, "handle"    # I

    .prologue
    .line 2467
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_checkflag:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_0

    .line 2468
    const/4 v0, 0x0

    .line 2469
    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_Hint:[Ljava/lang/String;

    aget-object v0, v0, p1

    goto :goto_0
.end method

.method public UicGetTextInputProperty_RETURN_KEY_TYPE(I)I
    .locals 1
    .param p1, "handle"    # I

    .prologue
    .line 2474
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_checkflag:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_0

    .line 2475
    const/4 v0, -0x1

    .line 2477
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_returnKeyType:[I

    aget v0, v0, p1

    goto :goto_0
.end method

.method public UicGetTextInputProperty_SECURE(I)I
    .locals 1
    .param p1, "handle"    # I

    .prologue
    .line 2442
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_checkflag:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_0

    .line 2443
    const/4 v0, -0x1

    .line 2445
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_isSecure:[Z

    aget-boolean v0, v0, p1

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public UicGetTextInputProperty_TEXT(I)Ljava/lang/Object;
    .locals 1
    .param p1, "handle"    # I

    .prologue
    .line 2366
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_checkflag:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_0

    .line 2367
    const/4 v0, 0x0

    .line 2368
    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_Text:[Ljava/lang/String;

    aget-object v0, v0, p1

    goto :goto_0
.end method

.method public UicGetTextInputProperty_TEXT_ALIGNMENT_HORIZONTAL(I)I
    .locals 2
    .param p1, "handle"    # I

    .prologue
    const/4 v0, -0x1

    .line 2378
    iget-object v1, p0, Lcom/com2us/game/MainActivity;->g_checkflag:[Z

    aget-boolean v1, v1, p1

    if-nez v1, :cond_0

    .line 2389
    :goto_0
    return v0

    .line 2380
    :cond_0
    iget-object v1, p0, Lcom/com2us/game/MainActivity;->g_editText:[Landroid/widget/EditText;

    aget-object v1, v1, p1

    invoke-virtual {v1}, Landroid/widget/EditText;->getGravity()I

    move-result v1

    and-int/lit8 v1, v1, 0x7

    packed-switch v1, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    .line 2383
    :pswitch_1
    const/4 v0, 0x2

    goto :goto_0

    .line 2385
    :pswitch_2
    const/4 v0, 0x3

    goto :goto_0

    .line 2387
    :pswitch_3
    const/4 v0, 0x4

    goto :goto_0

    .line 2380
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
        :pswitch_2
        :pswitch_0
        :pswitch_3
    .end packed-switch
.end method

.method public UicGetTextInputProperty_TEXT_ALIGNMENT_VERTICAL(I)I
    .locals 2
    .param p1, "handle"    # I

    .prologue
    const/4 v0, -0x1

    .line 2393
    iget-object v1, p0, Lcom/com2us/game/MainActivity;->g_checkflag:[Z

    aget-boolean v1, v1, p1

    if-nez v1, :cond_0

    .line 2404
    :goto_0
    return v0

    .line 2395
    :cond_0
    iget-object v1, p0, Lcom/com2us/game/MainActivity;->g_editText:[Landroid/widget/EditText;

    aget-object v1, v1, p1

    invoke-virtual {v1}, Landroid/widget/EditText;->getGravity()I

    move-result v1

    and-int/lit8 v1, v1, 0x70

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    .line 2402
    :sswitch_0
    const/4 v0, 0x2

    goto :goto_0

    .line 2398
    :sswitch_1
    const/4 v0, 0x0

    goto :goto_0

    .line 2400
    :sswitch_2
    const/4 v0, 0x1

    goto :goto_0

    .line 2395
    :sswitch_data_0
    .sparse-switch
        0x10 -> :sswitch_0
        0x30 -> :sswitch_1
        0x50 -> :sswitch_2
    .end sparse-switch
.end method

.method public UicGetTextInputProperty_TEXT_COLOR(I)I
    .locals 1
    .param p1, "handle"    # I

    .prologue
    .line 2414
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_checkflag:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_0

    .line 2415
    const/4 v0, -0x1

    .line 2416
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_TextColor:[I

    aget v0, v0, p1

    goto :goto_0
.end method

.method public UicGetTextInputProperty_TEXT_LENGTH(I)I
    .locals 1
    .param p1, "handle"    # I

    .prologue
    .line 2372
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_checkflag:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_0

    .line 2373
    const/4 v0, -0x1

    .line 2374
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_Text:[Ljava/lang/String;

    aget-object v0, v0, p1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    goto :goto_0
.end method

.method public UicGetTextInputProperty_TEXT_SIZE(I)I
    .locals 1
    .param p1, "handle"    # I

    .prologue
    .line 2460
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_checkflag:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_0

    .line 2461
    const/4 v0, -0x1

    .line 2462
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_TextSize:[I

    aget v0, v0, p1

    goto :goto_0
.end method

.method public UicSetTextInputProperty_BACK_COLOR(II)I
    .locals 1
    .param p1, "handle"    # I
    .param p2, "color"    # I

    .prologue
    .line 2079
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_checkflag:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_0

    .line 2080
    const/4 v0, -0x1

    .line 2087
    :goto_0
    return v0

    .line 2081
    :cond_0
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_BackColor:[I

    aput p2, v0, p1

    .line 2082
    new-instance v0, Lcom/com2us/game/MainActivity$30;

    invoke-direct {v0, p0, p1}, Lcom/com2us/game/MainActivity$30;-><init>(Lcom/com2us/game/MainActivity;I)V

    invoke-virtual {p0, v0}, Lcom/com2us/game/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2087
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public UicSetTextInputProperty_FOCUS(IZ)I
    .locals 1
    .param p1, "handle"    # I
    .param p2, "isFocused"    # Z

    .prologue
    .line 2262
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_checkflag:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_0

    .line 2263
    const/4 v0, -0x1

    .line 2289
    :goto_0
    return v0

    .line 2265
    :cond_0
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_isFocus:[Z

    aput-boolean p2, v0, p1

    .line 2267
    new-instance v0, Lcom/com2us/game/MainActivity$34;

    invoke-direct {v0, p0, p2, p1}, Lcom/com2us/game/MainActivity$34;-><init>(Lcom/com2us/game/MainActivity;ZI)V

    invoke-virtual {p0, v0}, Lcom/com2us/game/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2289
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public UicSetTextInputProperty_FRAME(I[I)I
    .locals 3
    .param p1, "handle"    # I
    .param p2, "frame"    # [I

    .prologue
    const/4 v1, 0x0

    .line 2042
    iget-object v2, p0, Lcom/com2us/game/MainActivity;->g_checkflag:[Z

    aget-boolean v2, v2, p1

    if-nez v2, :cond_0

    .line 2043
    const/4 v1, -0x1

    .line 2063
    :goto_0
    return v1

    .line 2045
    :cond_0
    array-length v2, p2

    new-array v0, v2, [I

    .line 2046
    .local v0, "fFrame":[I
    array-length v2, p2

    invoke-static {p2, v1, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2048
    new-instance v2, Lcom/com2us/game/MainActivity$28;

    invoke-direct {v2, p0, p1, v0}, Lcom/com2us/game/MainActivity$28;-><init>(Lcom/com2us/game/MainActivity;I[I)V

    invoke-virtual {p0, v2}, Lcom/com2us/game/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method public UicSetTextInputProperty_KEYBOARD_CAPITALIZATION(II)I
    .locals 1
    .param p1, "handle"    # I
    .param p2, "type"    # I

    .prologue
    .line 2181
    if-ltz p2, :cond_0

    const/4 v0, 0x1

    if-le p2, v0, :cond_1

    .line 2182
    :cond_0
    const/16 v0, -0x10

    .line 2211
    :goto_0
    return v0

    .line 2184
    :cond_1
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_checkflag:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_2

    .line 2185
    const/4 v0, -0x1

    goto :goto_0

    .line 2187
    :cond_2
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_capitalizeType:[I

    aput p2, v0, p1

    .line 2189
    new-instance v0, Lcom/com2us/game/MainActivity$32;

    invoke-direct {v0, p0, p1}, Lcom/com2us/game/MainActivity$32;-><init>(Lcom/com2us/game/MainActivity;I)V

    invoke-virtual {p0, v0}, Lcom/com2us/game/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2211
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public UicSetTextInputProperty_KEYBOARD_TYPE(II)I
    .locals 3
    .param p1, "handle"    # I
    .param p2, "type"    # I

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 2091
    iget-object v2, p0, Lcom/com2us/game/MainActivity;->g_checkflag:[Z

    aget-boolean v2, v2, p1

    if-eqz v2, :cond_0

    if-ltz p2, :cond_0

    const/4 v2, 0x3

    if-le p2, v2, :cond_1

    .line 2092
    :cond_0
    const/4 v1, -0x1

    .line 2175
    :goto_0
    return v1

    .line 2094
    :cond_1
    invoke-virtual {p0, p1}, Lcom/com2us/game/MainActivity;->UicGetTextInputProperty_SECURE(I)I

    move-result v2

    if-ne v2, v0, :cond_2

    .line 2097
    .local v0, "isSecure":Z
    :goto_1
    if-eqz v0, :cond_3

    if-eqz p2, :cond_3

    .line 2098
    const/16 v1, -0x10

    goto :goto_0

    .end local v0    # "isSecure":Z
    :cond_2
    move v0, v1

    .line 2095
    goto :goto_1

    .line 2101
    .restart local v0    # "isSecure":Z
    :cond_3
    iget-object v2, p0, Lcom/com2us/game/MainActivity;->g_keyboardType:[I

    aput p2, v2, p1

    .line 2102
    new-instance v2, Lcom/com2us/game/MainActivity$31;

    invoke-direct {v2, p0, p1}, Lcom/com2us/game/MainActivity$31;-><init>(Lcom/com2us/game/MainActivity;I)V

    invoke-virtual {p0, v2}, Lcom/com2us/game/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method public UicSetTextInputProperty_PLACEHOLDER(ILjava/lang/String;)I
    .locals 1
    .param p1, "handle"    # I
    .param p2, "str"    # Ljava/lang/String;

    .prologue
    .line 2310
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_checkflag:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_0

    .line 2311
    const/4 v0, -0x1

    .line 2321
    :goto_0
    return v0

    .line 2313
    :cond_0
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_Hint:[Ljava/lang/String;

    aput-object p2, v0, p1

    .line 2315
    new-instance v0, Lcom/com2us/game/MainActivity$36;

    invoke-direct {v0, p0, p1}, Lcom/com2us/game/MainActivity$36;-><init>(Lcom/com2us/game/MainActivity;I)V

    invoke-virtual {p0, v0}, Lcom/com2us/game/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2321
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public UicSetTextInputProperty_RETURN_KEY_TYPE(II)I
    .locals 2
    .param p1, "handle"    # I
    .param p2, "type"    # I

    .prologue
    .line 2327
    iget-object v1, p0, Lcom/com2us/game/MainActivity;->g_checkflag:[Z

    aget-boolean v1, v1, p1

    if-nez v1, :cond_0

    .line 2328
    const/4 v1, -0x1

    .line 2359
    :goto_0
    return v1

    .line 2330
    :cond_0
    move v0, p2

    .line 2331
    .local v0, "fType":I
    iget-object v1, p0, Lcom/com2us/game/MainActivity;->g_returnKeyType:[I

    aput v0, v1, p1

    .line 2333
    new-instance v1, Lcom/com2us/game/MainActivity$37;

    invoke-direct {v1, p0, v0, p1}, Lcom/com2us/game/MainActivity$37;-><init>(Lcom/com2us/game/MainActivity;II)V

    invoke-virtual {p0, v1}, Lcom/com2us/game/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2359
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public UicSetTextInputProperty_SECURE(IZ)I
    .locals 1
    .param p1, "handle"    # I
    .param p2, "isPassword"    # Z

    .prologue
    .line 2216
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_checkflag:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_0

    .line 2217
    const/4 v0, -0x1

    .line 2257
    :goto_0
    return v0

    .line 2220
    :cond_0
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_isSingleLine:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_1

    .line 2221
    const/16 v0, -0x10

    goto :goto_0

    .line 2223
    :cond_1
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_isSecure:[Z

    aput-boolean p2, v0, p1

    .line 2225
    new-instance v0, Lcom/com2us/game/MainActivity$33;

    invoke-direct {v0, p0, p1, p2}, Lcom/com2us/game/MainActivity$33;-><init>(Lcom/com2us/game/MainActivity;IZ)V

    invoke-virtual {p0, v0}, Lcom/com2us/game/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2257
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public UicSetTextInputProperty_TEXT(ILjava/lang/String;)I
    .locals 1
    .param p1, "handle"    # I
    .param p2, "str"    # Ljava/lang/String;

    .prologue
    .line 1975
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_checkflag:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_0

    .line 1976
    const/4 v0, -0x1

    .line 1984
    :goto_0
    return v0

    .line 1978
    :cond_0
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_Text:[Ljava/lang/String;

    aput-object p2, v0, p1

    .line 1979
    new-instance v0, Lcom/com2us/game/MainActivity$25;

    invoke-direct {v0, p0, p1}, Lcom/com2us/game/MainActivity$25;-><init>(Lcom/com2us/game/MainActivity;I)V

    invoke-virtual {p0, v0}, Lcom/com2us/game/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1984
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public UicSetTextInputProperty_TEXT_ALIGNMENT_HORIZONTAL(II)I
    .locals 1
    .param p1, "handle"    # I
    .param p2, "align"    # I

    .prologue
    .line 1989
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_checkflag:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_0

    .line 1990
    const/4 v0, -0x1

    .line 2011
    :goto_0
    return v0

    .line 1991
    :cond_0
    new-instance v0, Lcom/com2us/game/MainActivity$26;

    invoke-direct {v0, p0, p1, p2}, Lcom/com2us/game/MainActivity$26;-><init>(Lcom/com2us/game/MainActivity;II)V

    invoke-virtual {p0, v0}, Lcom/com2us/game/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2011
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public UicSetTextInputProperty_TEXT_ALIGNMENT_VERTICAL(II)I
    .locals 1
    .param p1, "handle"    # I
    .param p2, "align"    # I

    .prologue
    .line 2016
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_checkflag:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_0

    .line 2017
    const/4 v0, -0x1

    .line 2038
    :goto_0
    return v0

    .line 2018
    :cond_0
    new-instance v0, Lcom/com2us/game/MainActivity$27;

    invoke-direct {v0, p0, p1, p2}, Lcom/com2us/game/MainActivity$27;-><init>(Lcom/com2us/game/MainActivity;II)V

    invoke-virtual {p0, v0}, Lcom/com2us/game/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2038
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public UicSetTextInputProperty_TEXT_COLOR(II)I
    .locals 1
    .param p1, "handle"    # I
    .param p2, "color"    # I

    .prologue
    .line 2067
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_checkflag:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_0

    .line 2068
    const/4 v0, -0x1

    .line 2075
    :goto_0
    return v0

    .line 2069
    :cond_0
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_TextColor:[I

    aput p2, v0, p1

    .line 2070
    new-instance v0, Lcom/com2us/game/MainActivity$29;

    invoke-direct {v0, p0, p1}, Lcom/com2us/game/MainActivity$29;-><init>(Lcom/com2us/game/MainActivity;I)V

    invoke-virtual {p0, v0}, Lcom/com2us/game/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2075
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public UicSetTextInputProperty_TEXT_SIZE(II)I
    .locals 1
    .param p1, "handle"    # I
    .param p2, "size"    # I

    .prologue
    .line 2294
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_checkflag:[Z

    aget-boolean v0, v0, p1

    if-nez v0, :cond_0

    .line 2295
    const/4 v0, -0x1

    .line 2305
    :goto_0
    return v0

    .line 2297
    :cond_0
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->g_TextSize:[I

    aput p2, v0, p1

    .line 2299
    new-instance v0, Lcom/com2us/game/MainActivity$35;

    invoke-direct {v0, p0, p1, p2}, Lcom/com2us/game/MainActivity$35;-><init>(Lcom/com2us/game/MainActivity;II)V

    invoke-virtual {p0, v0}, Lcom/com2us/game/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2305
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public dismissBackgroundImage()V
    .locals 2

    .prologue
    .line 676
    const v1, 0x7f0b00d1

    invoke-virtual {p0, v1}, Lcom/com2us/game/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 677
    .local v0, "imageView":Landroid/widget/ImageView;
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 678
    return-void
.end method

.method public initializeBackgroundImage()V
    .locals 8

    .prologue
    .line 654
    const-string v3, "MainBackgroundImage"

    .line 655
    .local v3, "imagefilename":Ljava/lang/String;
    const v5, 0x7f0b00d1

    invoke-virtual {p0, v5}, Lcom/com2us/game/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 658
    .local v2, "imageView":Landroid/widget/ImageView;
    :try_start_0
    iget-object v5, p0, Lcom/com2us/game/MainActivity;->wrapperData:Lcom/com2us/wrapper/WrapperData;

    invoke-virtual {v5}, Lcom/com2us/wrapper/WrapperData;->getAssetManager()Landroid/content/res/AssetManager;

    move-result-object v5

    const-string v7, "common/game_res/Logo.png.jpg"

    invoke-virtual {v5, v7}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/AssetFileDescriptor;->close()V

    const-string v7, "HGAssetProbe"

    const-string v6, "AssetManager.openFd Logo OK"

    invoke-static {v7, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    .line 659
    new-instance v6, Ljava/lang/StringBuilder;

    sget-object v7, Lcom/com2us/wrapper/WrapperData;->GAME_ASSETS_PATH:Ljava/lang/String;

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 660
    sget-object v7, Lcom/com2us/wrapper/WrapperData;->RES_NAME_APPEND:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 659
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 658
    invoke-virtual {v5, v6}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v4

    .line 661
    .local v4, "is":Ljava/io/InputStream;
    invoke-static {v4}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 662
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 668
    new-instance v5, Lcom/com2us/game/MainActivity$3;

    invoke-direct {v5, p0, v2}, Lcom/com2us/game/MainActivity$3;-><init>(Lcom/com2us/game/MainActivity;Landroid/widget/ImageView;)V

    invoke-virtual {p0, v5}, Lcom/com2us/game/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 673
    .end local v0    # "bitmap":Landroid/graphics/Bitmap;
    .end local v4    # "is":Ljava/io/InputStream;
    :goto_0
    return-void

    .line 663
    :catch_0
    move-exception v1

    .line 664
    .local v1, "e":Ljava/lang/Exception;
    const-string v7, "HGAssetProbe"

    const-string v6, "AssetManager.openFd Logo failed"

    invoke-static {v7, v6, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-result v6

    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method

.method public initializeDownloadView()V
    .locals 2

    .prologue
    .line 1652
    const v1, 0x7f0b00d5

    invoke-virtual {p0, v1}, Lcom/com2us/game/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1653
    .local v0, "ExitButton":Landroid/widget/Button;
    new-instance v1, Lcom/com2us/game/MainActivity$15;

    invoke-direct {v1, p0}, Lcom/com2us/game/MainActivity$15;-><init>(Lcom/com2us/game/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1658
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1
    .param p1, "requestCode"    # I
    .param p2, "resultCode"    # I
    .param p3, "data"    # Landroid/content/Intent;

    .prologue
    .line 2539
    invoke-super {p0, p1, p2, p3}, Lcom/com2us/wrapper/WrapperActivity;->onActivityResult(IILandroid/content/Intent;)V

    .line 2541
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->mModuleManager:Lcom/com2us/module/ModuleManager;

    invoke-virtual {v0, p1, p2, p3}, Lcom/com2us/module/ModuleManager;->onActivityResult(IILandroid/content/Intent;)V

    .line 2542
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 18
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 255
    invoke-super/range {p0 .. p1}, Lcom/com2us/wrapper/WrapperActivity;->onCreate(Landroid/os/Bundle;)V

    .line 256
    sput-object p0, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    .line 257
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/com2us/game/MainActivity;->wrapperData:Lcom/com2us/wrapper/WrapperData;

    invoke-virtual/range {p0 .. p0}, Lcom/com2us/game/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Lcom/com2us/wrapper/WrapperData;->setPackageName(Ljava/lang/String;)V

    :try_start_direct_asset_probe
    move-object/from16 v0, p0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v2, "common/game_res/Logo.png.jpg"

    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/AssetFileDescriptor;->close()V

    const-string v4, "HGDirectAssetProbe"

    const-string v5, "onCreate openFd Logo OK"

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-result v6
    :try_end_direct_asset_probe
    .catch Ljava/lang/Exception; {:try_start_direct_asset_probe .. :try_end_direct_asset_probe} :catch_direct_asset_probe

    goto :direct_asset_probe_done

    :catch_direct_asset_probe
    move-exception v1

    const-string v4, "HGDirectAssetProbe"

    const-string v5, "onCreate openFd Logo failed"

    invoke-static {v4, v5, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-result v6

    :direct_asset_probe_done

    :try_start_external_file_probe
    move-object/from16 v0, p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    const-string v3, "Logo.png"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :external_logo_missing

    invoke-virtual {v2}, Ljava/io/File;->canRead()Z

    move-result v6

    if-eqz v6, :external_logo_unreadable

    const-string v4, "HGExternalProbe"

    const-string v5, "app can read external Logo.png"

    goto :external_logo_log

    :external_logo_missing
    const-string v4, "HGExternalProbe"

    const-string v5, "external Logo.png missing"

    goto :external_logo_log

    :external_logo_unreadable
    const-string v4, "HGExternalProbe"

    const-string v5, "external Logo.png exists but unreadable"

    :external_logo_log
    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-result v6
    :try_end_external_file_probe
    .catch Ljava/lang/Exception; {:try_start_external_file_probe .. :try_end_external_file_probe} :catch_external_file_probe

    goto :external_file_probe_done

    :catch_external_file_probe
    move-exception v1

    const-string v4, "HGExternalProbe"

    const-string v5, "external files probe failed"

    invoke-static {v4, v5, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-result v6

    :external_file_probe_done
    .line 266
    const v14, 0x7f03003f

    move-object/from16 v0, p0

    invoke-virtual {v0, v14}, Lcom/com2us/game/MainActivity;->setContentView(I)V

    .line 267
    const v14, 0x7f0b00c6

    move-object/from16 v0, p0

    invoke-virtual {v0, v14}, Lcom/com2us/game/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v14

    check-cast v14, Landroid/opengl/GLSurfaceView;

    move-object/from16 v0, p0

    iput-object v14, v0, Lcom/com2us/game/MainActivity;->wrapperView:Landroid/opengl/GLSurfaceView;

    .line 271
    new-instance v14, Lcom/com2us/wrapper/WrapperRenderer;

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/com2us/game/MainActivity;->wrapperView:Landroid/opengl/GLSurfaceView;

    sget-object v16, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    invoke-direct/range {v14 .. v16}, Lcom/com2us/wrapper/WrapperRenderer;-><init>(Landroid/opengl/GLSurfaceView;Lcom/com2us/wrapper/WrapperActivity;)V

    move-object/from16 v0, p0

    iput-object v14, v0, Lcom/com2us/game/MainActivity;->wrapperRenderer:Lcom/com2us/wrapper/WrapperRenderer;

    .line 311
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/com2us/game/MainActivity;->mModuleManager:Lcom/com2us/module/ModuleManager;

    const/4 v15, 0x2

    invoke-virtual {v14, v15}, Lcom/com2us/module/ModuleManager;->setConfig(I)V

    .line 312
    const-string v14, "KDW"

    new-instance v15, Ljava/lang/StringBuilder;

    const-string v16, "getCustomPackageName() : "

    invoke-direct/range {v15 .. v16}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/com2us/game/MainActivity;->getCustomPackageName()Ljava/lang/String;

    move-result-object v16

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-static {v14, v15}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 313
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/com2us/game/MainActivity;->mModuleManager:Lcom/com2us/module/ModuleManager;

    invoke-static {}, Lcom/com2us/game/MainActivity;->getCustomPackageName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Lcom/com2us/module/ModuleManager;->setAppIdForIdentity(Ljava/lang/String;)V

    .line 317
    invoke-static/range {p0 .. p0}, Lcom/com2us/hub/activity/HubConstant;->HubInitializeJNI(Landroid/app/Activity;)V

    .line 318
    invoke-static {}, Lcom/com2us/game/MainActivity;->getCustomPackageName()Ljava/lang/String;

    move-result-object v14

    sput-object v14, Lcom/com2us/hub/activity/HubConstant;->APPID:Ljava/lang/String;

    .line 319
    move-object/from16 v0, p0

    iget-boolean v14, v0, Lcom/com2us/game/MainActivity;->isUsingHubTestServer:Z

    if-eqz v14, :cond_0

    .line 320
    invoke-static {}, Lcom/com2us/hub/activity/HubConstant;->HubUseTestServer()I

    .line 326
    :cond_0
    move-object/from16 v0, p0

    iget-boolean v14, v0, Lcom/com2us/game/MainActivity;->enablePushNotification:Z

    if-eqz v14, :cond_1

    .line 327
    new-instance v14, Lcom/com2us/module/push/Push;

    sget-object v15, Lcom/com2us/game/MainActivity;->activity:Lcom/com2us/game/MainActivity;

    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/com2us/game/MainActivity;->isUsingPushTestServer:Z

    move/from16 v16, v0

    const/16 v17, 0x0

    invoke-direct/range {v14 .. v17}, Lcom/com2us/module/push/Push;-><init>(Landroid/app/Activity;ZZ)V

    move-object/from16 v0, p0

    iput-object v14, v0, Lcom/com2us/game/MainActivity;->push:Lcom/com2us/module/push/Push;

    .line 345
    :cond_1
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/com2us/game/MainActivity;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    move-object/from16 v0, p0

    iget-boolean v15, v0, Lcom/com2us/game/MainActivity;->IsMultiTouch:Z

    invoke-virtual {v14, v15}, Lcom/com2us/wrapper/WrapperEventHandler;->initialize(Z)V

    .line 346
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/com2us/game/MainActivity;->wrapperJinterface:Lcom/com2us/wrapper/WrapperJinterface;

    .line 347
    sget-object v15, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/com2us/game/MainActivity;->wrapperView:Landroid/opengl/GLSurfaceView;

    move-object/from16 v16, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/com2us/game/MainActivity;->wrapperRenderer:Lcom/com2us/wrapper/WrapperRenderer;

    move-object/from16 v17, v0

    invoke-virtual/range {v14 .. v17}, Lcom/com2us/wrapper/WrapperJinterface;->initialize(Landroid/app/Activity;Landroid/opengl/GLSurfaceView;Lcom/com2us/wrapper/WrapperRenderer;)V

    .line 348
    new-instance v14, Lcom/com2us/wrapper/WrapperProtection;

    sget-object v15, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    invoke-direct {v14, v15}, Lcom/com2us/wrapper/WrapperProtection;-><init>(Landroid/app/Activity;)V

    move-object/from16 v0, p0

    iput-object v14, v0, Lcom/com2us/game/MainActivity;->wrapperProtection:Lcom/com2us/wrapper/WrapperProtection;

    .line 349
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/com2us/game/MainActivity;->wrapperUserDefined:Lcom/com2us/wrapper/WrapperUserDefined;

    sget-object v15, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    invoke-virtual {v14, v15}, Lcom/com2us/wrapper/WrapperUserDefined;->setActivity(Lcom/com2us/game/MainActivity;)V

    .line 357
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/com2us/game/MainActivity;->mModuleManager:Lcom/com2us/module/ModuleManager;

    move-object/from16 v0, p0

    iget-boolean v15, v0, Lcom/com2us/game/MainActivity;->isExitAppIfCracked:Z

    invoke-virtual {v14, v15}, Lcom/com2us/module/ModuleManager;->setExitAppIfCracked(Z)V

    .line 358
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/com2us/game/MainActivity;->mModuleManager:Lcom/com2us/module/ModuleManager;

    sget-object v15, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/com2us/game/MainActivity;->wrapperView:Landroid/opengl/GLSurfaceView;

    move-object/from16 v16, v0

    invoke-virtual/range {v14 .. v16}, Lcom/com2us/module/ModuleManager;->load(Landroid/app/Activity;Landroid/opengl/GLSurfaceView;)V

    .line 359
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/com2us/game/MainActivity;->mModuleManager:Lcom/com2us/module/ModuleManager;

    invoke-virtual {v14}, Lcom/com2us/module/ModuleManager;->onActivityCreated()V

    .line 372
    sget-object v14, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    invoke-static {v14}, Lcom/com2us/wrapper/WrapperStatistics;->setContext(Landroid/content/Context;)V

    .line 377
    invoke-virtual/range {p0 .. p0}, Lcom/com2us/game/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v11

    .line 378
    .local v11, "wd":Landroid/view/Window;
    const/16 v14, 0x80

    .line 379
    const/16 v15, 0x80

    .line 378
    invoke-virtual {v11, v14, v15}, Landroid/view/Window;->setFlags(II)V

    .line 387
    sget-object v14, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    .line 388
    const-string v15, "sensor"

    invoke-virtual {v14, v15}, Lcom/com2us/game/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/hardware/SensorManager;

    .line 387
    move-object/from16 v0, p0

    iput-object v14, v0, Lcom/com2us/game/MainActivity;->sensorManager:Landroid/hardware/SensorManager;

    .line 389
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/com2us/game/MainActivity;->sensorManager:Landroid/hardware/SensorManager;

    .line 390
    const/4 v15, 0x1

    invoke-virtual {v14, v15}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v14

    .line 389
    move-object/from16 v0, p0

    iput-object v14, v0, Lcom/com2us/game/MainActivity;->accelerometer_sensor:Landroid/hardware/Sensor;

    .line 393
    sget v14, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v15, 0x8

    if-lt v14, v15, :cond_3

    .line 394
    const-string v14, "window"

    move-object/from16 v0, p0

    invoke-virtual {v0, v14}, Lcom/com2us/game/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/view/WindowManager;

    .line 395
    .local v13, "windowManager":Landroid/view/WindowManager;
    invoke-interface {v13}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    .line 396
    .local v3, "display":Landroid/view/Display;
    new-instance v14, Lcom/com2us/wrapper/GyroManager;

    .line 397
    invoke-virtual/range {p0 .. p0}, Lcom/com2us/game/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v15

    invoke-virtual {v15}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v15

    iget v15, v15, Landroid/content/res/Configuration;->orientation:I

    .line 398
    invoke-virtual {v3}, Landroid/view/Display;->getRotation()I

    move-result v16

    invoke-direct/range {v14 .. v16}, Lcom/com2us/wrapper/GyroManager;-><init>(II)V

    .line 396
    move-object/from16 v0, p0

    iput-object v14, v0, Lcom/com2us/game/MainActivity;->gyroManager:Lcom/com2us/wrapper/GyroManager;

    .line 404
    .end local v3    # "display":Landroid/view/Display;
    .end local v13    # "windowManager":Landroid/view/WindowManager;
    :goto_0
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/com2us/game/MainActivity;->soundManager:Lcom/com2us/wrapper/SoundManager;

    sget-object v15, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    invoke-virtual {v14, v15}, Lcom/com2us/wrapper/SoundManager;->setActivity(Landroid/app/Activity;)V

    .line 407
    sget-object v14, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    .line 408
    const-string v15, "phone"

    invoke-virtual {v14, v15}, Lcom/com2us/game/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    .line 407
    check-cast v9, Landroid/telephony/TelephonyManager;

    .line 413
    .local v9, "telephonyManager":Landroid/telephony/TelephonyManager;
    sget-object v14, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    .line 414
    const-string v15, "vibrator"

    invoke-virtual {v14, v15}, Lcom/com2us/game/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    .line 413
    check-cast v10, Landroid/os/Vibrator;

    .line 419
    .local v10, "vibrator":Landroid/os/Vibrator;
    sget-object v14, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    .line 420
    const-string v15, "wifi"

    invoke-virtual {v14, v15}, Lcom/com2us/game/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    .line 419
    check-cast v12, Landroid/net/wifi/WifiManager;

    .line 421
    .local v12, "wifiManager":Landroid/net/wifi/WifiManager;
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/com2us/game/MainActivity;->wrapperJinterface:Lcom/com2us/wrapper/WrapperJinterface;

    invoke-virtual {v14, v12}, Lcom/com2us/wrapper/WrapperJinterface;->setWifiManager(Landroid/net/wifi/WifiManager;)V

    .line 424
    invoke-static {}, Lcom/com2us/game/MainActivity;->getCustomPackageName()Ljava/lang/String;

    move-result-object v14

    const-string v15, "amazon"

    invoke-virtual {v14, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_2

    .line 425
    sget-object v14, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    .line 426
    const-string v15, "audio"

    invoke-virtual {v14, v15}, Lcom/com2us/game/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/media/AudioManager;

    .line 425
    move-object/from16 v0, p0

    iput-object v14, v0, Lcom/com2us/game/MainActivity;->audioManager:Landroid/media/AudioManager;

    .line 427
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/com2us/game/MainActivity;->audioManager:Landroid/media/AudioManager;

    .line 428
    const/4 v15, 0x3

    invoke-virtual {v14, v15}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v14

    .line 427
    move-object/from16 v0, p0

    iput v14, v0, Lcom/com2us/game/MainActivity;->previousMediaVolInGame:I

    .line 430
    :cond_2
    sget-object v14, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    const/4 v15, 0x3

    invoke-virtual {v14, v15}, Lcom/com2us/game/MainActivity;->setVolumeControlStream(I)V

    .line 433
    sget-object v14, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    .line 434
    const-string v15, "connectivity"

    invoke-virtual {v14, v15}, Lcom/com2us/game/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/net/ConnectivityManager;

    .line 433
    move-object/from16 v0, p0

    iput-object v14, v0, Lcom/com2us/game/MainActivity;->connectivityManager:Landroid/net/ConnectivityManager;

    .line 452
    const v14, 0x7f0b00c8

    move-object/from16 v0, p0

    invoke-virtual {v0, v14}, Lcom/com2us/game/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/FrameLayout;

    .line 453
    .local v7, "layout":Landroid/widget/FrameLayout;
    const v14, 0x7f0b00ca

    move-object/from16 v0, p0

    invoke-virtual {v0, v14}, Lcom/com2us/game/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/EditText;

    .line 454
    .local v5, "editField":Landroid/widget/EditText;
    const v14, 0x7f0b00cc

    move-object/from16 v0, p0

    invoke-virtual {v0, v14}, Lcom/com2us/game/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/Button;

    .line 455
    .local v6, "enterButton":Landroid/widget/Button;
    const v14, 0x7f0b00cb

    move-object/from16 v0, p0

    invoke-virtual {v0, v14}, Lcom/com2us/game/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 456
    .local v2, "cancelButton":Landroid/widget/Button;
    const/high16 v14, -0x45000000    # -0.001953125f

    invoke-virtual {v7, v14}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 457
    const/4 v14, 0x0

    invoke-virtual {v5, v14}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 458
    const-wide/high16 v14, 0x4050000000000000L    # 64.0

    move-object/from16 v0, p0

    invoke-direct {v0, v5, v14, v15}, Lcom/com2us/game/MainActivity;->setControlWidthbyPercent(Landroid/view/View;D)V

    .line 459
    const-wide/high16 v14, 0x4040000000000000L    # 32.0

    move-object/from16 v0, p0

    invoke-direct {v0, v6, v14, v15}, Lcom/com2us/game/MainActivity;->setControlWidthbyPercent(Landroid/view/View;D)V

    .line 460
    const-wide/high16 v14, 0x4040000000000000L    # 32.0

    move-object/from16 v0, p0

    invoke-direct {v0, v2, v14, v15}, Lcom/com2us/game/MainActivity;->setControlWidthbyPercent(Landroid/view/View;D)V

    .line 461
    move-object/from16 v0, p0

    invoke-direct {v0, v5}, Lcom/com2us/game/MainActivity;->setEditTextOnKeyListener(Landroid/widget/EditText;)V

    .line 462
    move-object/from16 v0, p0

    invoke-direct {v0, v5}, Lcom/com2us/game/MainActivity;->setDefaultEditTextTextChangedListener(Landroid/widget/EditText;)V

    .line 463
    invoke-direct/range {p0 .. p0}, Lcom/com2us/game/MainActivity;->setButtonOnClickListener()V

    .line 465
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/com2us/game/MainActivity;->wrapperData:Lcom/com2us/wrapper/WrapperData;

    const/4 v15, 0x1

    invoke-virtual {v14, v15}, Lcom/com2us/wrapper/WrapperData;->setAppRunning(Z)V

    .line 468
    const/4 v1, 0x0

    .line 469
    .local v1, "appInfo":Landroid/content/pm/ApplicationInfo;
    sget-object v14, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    invoke-virtual {v14}, Lcom/com2us/game/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v8

    .line 472
    .local v8, "packManager":Landroid/content/pm/PackageManager;
    :try_start_0
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/com2us/game/MainActivity;->wrapperData:Lcom/com2us/wrapper/WrapperData;

    invoke-virtual {v14}, Lcom/com2us/wrapper/WrapperData;->getPackageName()Ljava/lang/String;

    move-result-object v14

    const/4 v15, 0x0

    .line 471
    invoke-virtual {v8, v14, v15}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    .line 473
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/com2us/game/MainActivity;->wrapperData:Lcom/com2us/wrapper/WrapperData;

    iget-object v15, v1, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-virtual {v14, v15}, Lcom/com2us/wrapper/WrapperData;->setApkFilePath(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 479
    :goto_1
    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "/data/data/"

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/com2us/game/MainActivity;->wrapperData:Lcom/com2us/wrapper/WrapperData;

    invoke-virtual {v15}, Lcom/com2us/wrapper/WrapperData;->getPackageName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    .line 480
    const-string v15, "/C2S_Res/"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 479
    move-object/from16 v0, p0

    invoke-direct {v0, v14}, Lcom/com2us/game/MainActivity;->removeFileRecursive(Ljava/lang/String;)V

    .line 481
    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "/sdcard/Android/data/"

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 482
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/com2us/game/MainActivity;->wrapperData:Lcom/com2us/wrapper/WrapperData;

    invoke-virtual {v15}, Lcom/com2us/wrapper/WrapperData;->getPackageName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, "/files/SE/"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 481
    move-object/from16 v0, p0

    invoke-direct {v0, v14}, Lcom/com2us/game/MainActivity;->removeFileRecursive(Ljava/lang/String;)V

    .line 483
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/com2us/game/MainActivity;->wrapperData:Lcom/com2us/wrapper/WrapperData;

    sget-object v15, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    invoke-virtual {v15}, Lcom/com2us/game/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v15

    invoke-virtual {v14, v15}, Lcom/com2us/wrapper/WrapperData;->setAssetManager(Landroid/content/res/AssetManager;)V

    .line 491
    invoke-direct/range {p0 .. p0}, Lcom/com2us/game/MainActivity;->InitializeSecurityModule()V

    .line 492
    return-void

    .line 400
    .end local v1    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .end local v2    # "cancelButton":Landroid/widget/Button;
    .end local v5    # "editField":Landroid/widget/EditText;
    .end local v6    # "enterButton":Landroid/widget/Button;
    .end local v7    # "layout":Landroid/widget/FrameLayout;
    .end local v8    # "packManager":Landroid/content/pm/PackageManager;
    .end local v9    # "telephonyManager":Landroid/telephony/TelephonyManager;
    .end local v10    # "vibrator":Landroid/os/Vibrator;
    .end local v12    # "wifiManager":Landroid/net/wifi/WifiManager;
    :cond_3
    new-instance v14, Lcom/com2us/wrapper/GyroManager;

    invoke-direct {v14}, Lcom/com2us/wrapper/GyroManager;-><init>()V

    move-object/from16 v0, p0

    iput-object v14, v0, Lcom/com2us/game/MainActivity;->gyroManager:Lcom/com2us/wrapper/GyroManager;

    goto/16 :goto_0

    .line 474
    .restart local v1    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .restart local v2    # "cancelButton":Landroid/widget/Button;
    .restart local v5    # "editField":Landroid/widget/EditText;
    .restart local v6    # "enterButton":Landroid/widget/Button;
    .restart local v7    # "layout":Landroid/widget/FrameLayout;
    .restart local v8    # "packManager":Landroid/content/pm/PackageManager;
    .restart local v9    # "telephonyManager":Landroid/telephony/TelephonyManager;
    .restart local v10    # "vibrator":Landroid/os/Vibrator;
    .restart local v12    # "wifiManager":Landroid/net/wifi/WifiManager;
    :catch_0
    move-exception v4

    .line 475
    .local v4, "e":Ljava/lang/Exception;
    invoke-virtual {v4}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1
.end method

.method protected onCreateDialog(I)Landroid/app/Dialog;
    .locals 10
    .param p1, "id"    # I

    .prologue
    const/high16 v8, 0x7f020000

    const/4 v9, 0x0

    .line 1135
    const/16 v6, 0x10

    if-ne p1, v6, :cond_0

    .line 1136
    const-string v0, "Install Guide\n\nPlease make sure your SD-Card is inserted before installing this game. More than 3.15 MB space is required to download the additional resources within your SD-Card.\n\n\n"

    .line 1139
    .local v0, "INSTALLGUIDE":Ljava/lang/String;
    const-string v2, "Recommendations\n\n"

    .line 1140
    .local v2, "RECOMMENDATIONS":Ljava/lang/String;
    const-string v3, "* Installing additional resources will not affect any data loss to the players with previous versions.\n"

    .line 1141
    .local v3, "RECOMMENDATIONS_1":Ljava/lang/String;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1142
    const-string v4, "* If this screen appears, even if you have successfully loaded the game after downloading the additional resources, check the status of your SD-Card and restart your application.\n"

    .line 1143
    .local v4, "RECOMMENDATIONS_2":Ljava/lang/String;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1144
    const-string v5, "* If your SD-Card does not hold any problem, this might have occurred due to the few possible malfunctions. Please re-install the additional resources.\n"

    .line 1145
    .local v5, "RECOMMENDATIONS_3":Ljava/lang/String;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1146
    const-string v1, "\n\nLicense Terms\n\nPlease read the below License Terms carefully and if you do not accept these terms, you shall not install and use this game software.\n\n1. LICENSE\n\nCom2uS grants you a non-exclusive, non-transferable, limited right and license to install and use the software.\nAny terms and the rights granted to you, the user, by Com2uS do not give you any title to or ownership of this game software and should not be construed as a sale or transfer of any intellectual property rights in or to this game software.\n\n"

    .line 1147
    .local v1, "LICENSETERMS_LICENSE":Ljava/lang/String;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, "2. RESTRICTIONS:\n\nYou shall not,\n1) Use, copy, transfer or distribute this game software or part of it;\n2) Modify, merge, translate, decompile or reverse engineer or create derivative works out of this game software;\n3) Rent, loan, charge or otherwise deal in this game software or any part or interest therein or under this License Terms;\n4) Use the software for any illegal or immoral purposes;\n5) Sell, license, distribute or otherwise transfer this software or and copies without the express consent of us.\n\nInstallation will be proceeded if you accept these License Terms."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1148
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    sput-object v6, Lcom/com2us/game/MainActivity;->resMsg:Ljava/lang/String;

    .line 1149
    new-instance v6, Landroid/app/AlertDialog$Builder;

    sget-object v7, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    invoke-direct {v6, v7}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1150
    invoke-virtual {v6, v8}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1151
    const-string v7, "License"

    invoke-virtual {v6, v7}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1152
    sget-object v7, Lcom/com2us/game/MainActivity;->resMsg:Ljava/lang/String;

    invoke-virtual {v6, v7}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1153
    const-string v7, "ACCEPT"

    .line 1154
    new-instance v8, Lcom/com2us/game/MainActivity$8;

    invoke-direct {v8, p0}, Lcom/com2us/game/MainActivity$8;-><init>(Lcom/com2us/game/MainActivity;)V

    .line 1153
    invoke-virtual {v6, v7, v8}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1159
    const-string v7, "Decline"

    iget-object v8, p0, Lcom/com2us/game/MainActivity;->ClicktoFinish:Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {v6, v7, v8}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1160
    iget-object v7, p0, Lcom/com2us/game/MainActivity;->DialogKeyListener:Landroid/content/DialogInterface$OnKeyListener;

    invoke-virtual {v6, v7}, Landroid/app/AlertDialog$Builder;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    invoke-virtual {v6, v9}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1161
    invoke-virtual {v6}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v6

    .line 1354
    .end local v0    # "INSTALLGUIDE":Ljava/lang/String;
    .end local v1    # "LICENSETERMS_LICENSE":Ljava/lang/String;
    .end local v2    # "RECOMMENDATIONS":Ljava/lang/String;
    .end local v3    # "RECOMMENDATIONS_1":Ljava/lang/String;
    .end local v4    # "RECOMMENDATIONS_2":Ljava/lang/String;
    .end local v5    # "RECOMMENDATIONS_3":Ljava/lang/String;
    :goto_0
    return-object v6

    .line 1162
    :cond_0
    const/16 v6, 0x11

    if-ne p1, v6, :cond_1

    .line 1163
    const-string v6, "Additional resources will be downloaded to your SD card.\nDo you agree?"

    sput-object v6, Lcom/com2us/game/MainActivity;->resMsg:Ljava/lang/String;

    .line 1164
    new-instance v6, Landroid/app/AlertDialog$Builder;

    sget-object v7, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    invoke-direct {v6, v7}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1165
    invoke-virtual {v6, v8}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1166
    const-string v7, "SD-Card Notice"

    invoke-virtual {v6, v7}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1167
    sget-object v7, Lcom/com2us/game/MainActivity;->resMsg:Ljava/lang/String;

    invoke-virtual {v6, v7}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1168
    const-string v7, "Agree"

    .line 1169
    new-instance v8, Lcom/com2us/game/MainActivity$9;

    invoke-direct {v8, p0}, Lcom/com2us/game/MainActivity$9;-><init>(Lcom/com2us/game/MainActivity;)V

    .line 1168
    invoke-virtual {v6, v7, v8}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1182
    const-string v7, "Disagree"

    iget-object v8, p0, Lcom/com2us/game/MainActivity;->ClicktoFinish:Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {v6, v7, v8}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1183
    iget-object v7, p0, Lcom/com2us/game/MainActivity;->DialogKeyListener:Landroid/content/DialogInterface$OnKeyListener;

    invoke-virtual {v6, v7}, Landroid/app/AlertDialog$Builder;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    invoke-virtual {v6, v9}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1184
    invoke-virtual {v6}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v6

    goto :goto_0

    .line 1185
    :cond_1
    const/16 v6, 0x12

    if-ne p1, v6, :cond_2

    .line 1186
    const-string v6, "Unwritable SD-card.\nYou need a writable SD-card."

    sput-object v6, Lcom/com2us/game/MainActivity;->resMsg:Ljava/lang/String;

    .line 1187
    new-instance v6, Landroid/app/AlertDialog$Builder;

    sget-object v7, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    invoke-direct {v6, v7}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1188
    invoke-virtual {v6, v8}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1189
    const-string v7, "SD-Card Error"

    invoke-virtual {v6, v7}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    sget-object v7, Lcom/com2us/game/MainActivity;->resMsg:Ljava/lang/String;

    invoke-virtual {v6, v7}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1190
    const-string v7, "ACCEPT"

    iget-object v8, p0, Lcom/com2us/game/MainActivity;->ClicktoFinish:Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {v6, v7, v8}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1191
    iget-object v7, p0, Lcom/com2us/game/MainActivity;->DialogKeyListener:Landroid/content/DialogInterface$OnKeyListener;

    invoke-virtual {v6, v7}, Landroid/app/AlertDialog$Builder;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    invoke-virtual {v6, v9}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1192
    invoke-virtual {v6}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v6

    goto :goto_0

    .line 1193
    :cond_2
    const/16 v6, 0x13

    if-ne p1, v6, :cond_3

    .line 1194
    const-string v6, "Wi-fi connection is available, now.\nDo you want to download the additional resources by using Wi-fi networks?"

    sput-object v6, Lcom/com2us/game/MainActivity;->resMsg:Ljava/lang/String;

    .line 1195
    new-instance v6, Landroid/app/AlertDialog$Builder;

    sget-object v7, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    invoke-direct {v6, v7}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1196
    invoke-virtual {v6, v8}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1197
    const-string v7, "Wi-fi Notice"

    invoke-virtual {v6, v7}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1198
    sget-object v7, Lcom/com2us/game/MainActivity;->resMsg:Ljava/lang/String;

    invoke-virtual {v6, v7}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1199
    const-string v7, "Agree"

    .line 1200
    new-instance v8, Lcom/com2us/game/MainActivity$10;

    invoke-direct {v8, p0}, Lcom/com2us/game/MainActivity$10;-><init>(Lcom/com2us/game/MainActivity;)V

    .line 1199
    invoke-virtual {v6, v7, v8}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1206
    const-string v7, "Disagree"

    iget-object v8, p0, Lcom/com2us/game/MainActivity;->ClicktoFinish:Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {v6, v7, v8}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1207
    iget-object v7, p0, Lcom/com2us/game/MainActivity;->DialogKeyListener:Landroid/content/DialogInterface$OnKeyListener;

    invoke-virtual {v6, v7}, Landroid/app/AlertDialog$Builder;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    invoke-virtual {v6, v9}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1208
    invoke-virtual {v6}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v6

    goto/16 :goto_0

    .line 1209
    :cond_3
    const/16 v6, 0x14

    if-ne p1, v6, :cond_4

    .line 1210
    const-string v6, "Currently, Wi-fi connection is not available. Use 3g Networks or go to the \'Settings\' to check your Wi-fi Networks."

    sput-object v6, Lcom/com2us/game/MainActivity;->resMsg:Ljava/lang/String;

    .line 1211
    new-instance v6, Landroid/app/AlertDialog$Builder;

    sget-object v7, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    invoke-direct {v6, v7}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1212
    invoke-virtual {v6, v8}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1213
    const-string v7, "Wi-fi Error"

    invoke-virtual {v6, v7}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1214
    sget-object v7, Lcom/com2us/game/MainActivity;->resMsg:Ljava/lang/String;

    invoke-virtual {v6, v7}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1215
    const-string v7, "Retry"

    .line 1216
    new-instance v8, Lcom/com2us/game/MainActivity$11;

    invoke-direct {v8, p0}, Lcom/com2us/game/MainActivity$11;-><init>(Lcom/com2us/game/MainActivity;)V

    .line 1215
    invoke-virtual {v6, v7, v8}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1225
    const-string v7, "Use 3G Network"

    .line 1226
    new-instance v8, Lcom/com2us/game/MainActivity$12;

    invoke-direct {v8, p0}, Lcom/com2us/game/MainActivity$12;-><init>(Lcom/com2us/game/MainActivity;)V

    .line 1225
    invoke-virtual {v6, v7, v8}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1232
    const-string v7, "Exit"

    iget-object v8, p0, Lcom/com2us/game/MainActivity;->ClicktoFinish:Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {v6, v7, v8}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1233
    iget-object v7, p0, Lcom/com2us/game/MainActivity;->DialogKeyListener:Landroid/content/DialogInterface$OnKeyListener;

    invoke-virtual {v6, v7}, Landroid/app/AlertDialog$Builder;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    invoke-virtual {v6, v9}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1234
    invoke-virtual {v6}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v6

    goto/16 :goto_0

    .line 1235
    :cond_4
    const/16 v6, 0x15

    if-ne p1, v6, :cond_5

    .line 1236
    const-string v6, "Still, unable to connect to Wi-fi networks. Would you like to use 3g networks to download it?"

    sput-object v6, Lcom/com2us/game/MainActivity;->resMsg:Ljava/lang/String;

    .line 1237
    new-instance v6, Landroid/app/AlertDialog$Builder;

    sget-object v7, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    invoke-direct {v6, v7}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1238
    invoke-virtual {v6, v8}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1239
    const-string v7, "Wi-fi recheck error"

    invoke-virtual {v6, v7}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1240
    sget-object v7, Lcom/com2us/game/MainActivity;->resMsg:Ljava/lang/String;

    invoke-virtual {v6, v7}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1241
    const-string v7, "Use 3G Network"

    .line 1242
    new-instance v8, Lcom/com2us/game/MainActivity$13;

    invoke-direct {v8, p0}, Lcom/com2us/game/MainActivity$13;-><init>(Lcom/com2us/game/MainActivity;)V

    .line 1241
    invoke-virtual {v6, v7, v8}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1248
    const-string v7, "Refuse"

    iget-object v8, p0, Lcom/com2us/game/MainActivity;->ClicktoFinish:Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {v6, v7, v8}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1249
    iget-object v7, p0, Lcom/com2us/game/MainActivity;->DialogKeyListener:Landroid/content/DialogInterface$OnKeyListener;

    invoke-virtual {v6, v7}, Landroid/app/AlertDialog$Builder;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    invoke-virtual {v6, v9}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1250
    invoke-virtual {v6}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v6

    goto/16 :goto_0

    .line 1251
    :cond_5
    const/16 v6, 0x16

    if-ne p1, v6, :cond_6

    .line 1252
    const-string v6, "Download failed. Please restart application."

    sput-object v6, Lcom/com2us/game/MainActivity;->resMsg:Ljava/lang/String;

    .line 1253
    new-instance v6, Landroid/app/AlertDialog$Builder;

    sget-object v7, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    invoke-direct {v6, v7}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1254
    invoke-virtual {v6, v8}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1255
    const-string v7, "Download error"

    invoke-virtual {v6, v7}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    sget-object v7, Lcom/com2us/game/MainActivity;->resMsg:Ljava/lang/String;

    invoke-virtual {v6, v7}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1256
    const-string v7, "ACCEPT"

    iget-object v8, p0, Lcom/com2us/game/MainActivity;->ClicktoFinish:Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {v6, v7, v8}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1257
    iget-object v7, p0, Lcom/com2us/game/MainActivity;->DialogKeyListener:Landroid/content/DialogInterface$OnKeyListener;

    invoke-virtual {v6, v7}, Landroid/app/AlertDialog$Builder;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    invoke-virtual {v6, v9}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 1258
    invoke-virtual {v6}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v6

    goto/16 :goto_0

    .line 1354
    :cond_6
    const/4 v6, 0x0

    goto/16 :goto_0
.end method

.method public onDestroy()V
    .locals 3

    .prologue
    .line 876
    invoke-super {p0}, Lcom/com2us/wrapper/WrapperActivity;->onDestroy()V

    .line 893
    iget-object v1, p0, Lcom/com2us/game/MainActivity;->mModuleManager:Lcom/com2us/module/ModuleManager;

    invoke-virtual {v1}, Lcom/com2us/module/ModuleManager;->onActivityDestroyed()V

    .line 894
    iget-object v1, p0, Lcom/com2us/game/MainActivity;->mModuleManager:Lcom/com2us/module/ModuleManager;

    invoke-virtual {v1}, Lcom/com2us/module/ModuleManager;->destroy()V

    .line 896
    iget-object v1, p0, Lcom/com2us/game/MainActivity;->soundManager:Lcom/com2us/wrapper/SoundManager;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/com2us/wrapper/SoundManager;->StopAll(Z)V

    .line 897
    new-instance v0, Lcom/com2us/game/MainActivity$7;

    invoke-direct {v0, p0}, Lcom/com2us/game/MainActivity$7;-><init>(Lcom/com2us/game/MainActivity;)V

    .line 907
    .local v0, "delayedThread":Ljava/lang/Thread;
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 908
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    .line 2508
    const/16 v0, 0x19

    if-eq p1, v0, :cond_0

    const/16 v0, 0x18

    if-eq p1, v0, :cond_0

    .line 2509
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-virtual {v0, p1}, Lcom/com2us/wrapper/WrapperEventHandler;->getKeyDown(I)V

    .line 2510
    :cond_0
    const/4 v0, 0x4

    if-ne p1, v0, :cond_1

    .line 2511
    const/4 v0, 0x1

    .line 2512
    :goto_0
    return v0

    :cond_1
    invoke-super {p0, p1, p2}, Lcom/com2us/wrapper/WrapperActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    goto :goto_0
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 1
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    .line 2517
    const/16 v0, 0x19

    if-eq p1, v0, :cond_0

    const/16 v0, 0x18

    if-eq p1, v0, :cond_0

    .line 2518
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-virtual {v0, p1}, Lcom/com2us/wrapper/WrapperEventHandler;->getKeyUp(I)V

    .line 2519
    :cond_0
    invoke-super {p0, p1, p2}, Lcom/com2us/wrapper/WrapperActivity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 1
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    .line 2546
    invoke-super {p0, p1}, Lcom/com2us/wrapper/WrapperActivity;->onNewIntent(Landroid/content/Intent;)V

    .line 2548
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->mModuleManager:Lcom/com2us/module/ModuleManager;

    invoke-virtual {v0, p1}, Lcom/com2us/module/ModuleManager;->onNewIntent(Landroid/content/Intent;)V

    .line 2549
    return-void
.end method

.method protected onPause()V
    .locals 5

    .prologue
    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 719
    invoke-super {p0}, Lcom/com2us/wrapper/WrapperActivity;->onPause()V

    .line 721
    iget-object v2, p0, Lcom/com2us/game/MainActivity;->mModuleManager:Lcom/com2us/module/ModuleManager;

    invoke-virtual {v2}, Lcom/com2us/module/ModuleManager;->onActivityPaused()V

    .line 723
    iget-object v2, p0, Lcom/com2us/game/MainActivity;->wrapperData:Lcom/com2us/wrapper/WrapperData;

    invoke-virtual {v2, v4}, Lcom/com2us/wrapper/WrapperData;->setAppRunning(Z)V

    .line 724
    iget-object v2, p0, Lcom/com2us/game/MainActivity;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-virtual {v2, v3}, Lcom/com2us/wrapper/WrapperEventHandler;->setHoldEvent(Z)V

    .line 725
    sput-boolean v3, Lcom/com2us/game/MainActivity;->isGoingtostartActivity:Z

    .line 727
    iget-object v2, p0, Lcom/com2us/game/MainActivity;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-virtual {v2}, Lcom/com2us/wrapper/WrapperEventHandler;->ResetPointCount()V

    .line 729
    sget-boolean v2, Lcom/com2us/wrapper/WrapperJinterface;->IsShowInputControls:Z

    if-nez v2, :cond_0

    .line 730
    iget-object v2, p0, Lcom/com2us/game/MainActivity;->g_focusededitText:Landroid/widget/EditText;

    if-eqz v2, :cond_1

    .line 731
    :cond_0
    sget-object v2, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    .line 732
    const-string v3, "input_method"

    invoke-virtual {v2, v3}, Lcom/com2us/game/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 731
    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 733
    .local v0, "IMM":Landroid/view/inputmethod/InputMethodManager;
    iget-object v2, p0, Lcom/com2us/game/MainActivity;->wrapperView:Landroid/opengl/GLSurfaceView;

    invoke-virtual {v2}, Landroid/opengl/GLSurfaceView;->getWindowToken()Landroid/os/IBinder;

    move-result-object v2

    invoke-virtual {v0, v2, v4}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 739
    .end local v0    # "IMM":Landroid/view/inputmethod/InputMethodManager;
    :cond_1
    new-instance v1, Lcom/com2us/game/MainActivity$4;

    invoke-direct {v1, p0}, Lcom/com2us/game/MainActivity$4;-><init>(Lcom/com2us/game/MainActivity;)V

    .line 753
    .local v1, "delayedThread":Ljava/lang/Thread;
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 755
    iget-object v2, p0, Lcom/com2us/game/MainActivity;->wrapperRenderer:Lcom/com2us/wrapper/WrapperRenderer;

    invoke-virtual {v2}, Lcom/com2us/wrapper/WrapperRenderer;->onPause()V

    .line 770
    return-void
.end method

.method protected onRestart()V
    .locals 1

    .prologue
    .line 870
    invoke-super {p0}, Lcom/com2us/wrapper/WrapperActivity;->onRestart()V

    .line 872
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->mModuleManager:Lcom/com2us/module/ModuleManager;

    invoke-virtual {v0}, Lcom/com2us/module/ModuleManager;->onActivityRestarted()V

    .line 873
    return-void
.end method

.method protected onResume()V
    .locals 7

    .prologue
    const/4 v5, 0x0

    .line 775
    invoke-super {p0}, Lcom/com2us/wrapper/WrapperActivity;->onResume()V

    .line 777
    iget-object v3, p0, Lcom/com2us/game/MainActivity;->mModuleManager:Lcom/com2us/module/ModuleManager;

    invoke-virtual {v3}, Lcom/com2us/module/ModuleManager;->onActivityResumed()V

    .line 779
    iget-object v3, p0, Lcom/com2us/game/MainActivity;->wrapperRenderer:Lcom/com2us/wrapper/WrapperRenderer;

    invoke-virtual {v3}, Lcom/com2us/wrapper/WrapperRenderer;->onResume()V

    .line 780
    iget-object v3, p0, Lcom/com2us/game/MainActivity;->wrapperData:Lcom/com2us/wrapper/WrapperData;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/com2us/wrapper/WrapperData;->setAppRunning(Z)V

    .line 782
    new-instance v0, Lcom/com2us/game/MainActivity$5;

    invoke-direct {v0, p0}, Lcom/com2us/game/MainActivity$5;-><init>(Lcom/com2us/game/MainActivity;)V

    .line 798
    .local v0, "delayedThread":Ljava/lang/Thread;
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 800
    iget-object v3, p0, Lcom/com2us/game/MainActivity;->gyroManager:Lcom/com2us/wrapper/GyroManager;

    invoke-virtual {v3}, Lcom/com2us/wrapper/GyroManager;->onResume()V

    .line 802
    iget-object v3, p0, Lcom/com2us/game/MainActivity;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-virtual {v3}, Lcom/com2us/wrapper/WrapperEventHandler;->ResetPointCount()V

    .line 804
    sget-boolean v3, Lcom/com2us/wrapper/WrapperJinterface;->IsShowInputControls:Z

    if-nez v3, :cond_0

    .line 805
    iget-object v3, p0, Lcom/com2us/game/MainActivity;->g_focusededitText:Landroid/widget/EditText;

    if-eqz v3, :cond_1

    .line 807
    :cond_0
    iget-object v3, p0, Lcom/com2us/game/MainActivity;->g_focusededitText:Landroid/widget/EditText;

    if-nez v3, :cond_3

    .line 808
    const v3, 0x7f0b00ca

    invoke-virtual {p0, v3}, Lcom/com2us/game/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    .line 812
    .local v1, "edit":Landroid/widget/EditText;
    :goto_0
    new-instance v2, Lcom/com2us/game/MainActivity$6;

    invoke-direct {v2, p0, v1}, Lcom/com2us/game/MainActivity$6;-><init>(Lcom/com2us/game/MainActivity;Landroid/widget/EditText;)V

    .line 824
    .local v2, "showSoftkeyboard":Ljava/lang/Thread;
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 827
    .end local v1    # "edit":Landroid/widget/EditText;
    .end local v2    # "showSoftkeyboard":Ljava/lang/Thread;
    :cond_1
    sput-boolean v5, Lcom/com2us/game/MainActivity;->isGoingtostartActivity:Z

    .line 828
    iget-object v3, p0, Lcom/com2us/game/MainActivity;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-virtual {v3, v5}, Lcom/com2us/wrapper/WrapperEventHandler;->setHoldEvent(Z)V

    .line 844
    iget-object v3, p0, Lcom/com2us/game/MainActivity;->wrapperProtection:Lcom/com2us/wrapper/WrapperProtection;

    invoke-virtual {v3}, Lcom/com2us/wrapper/WrapperProtection;->excute()Z

    move-result v3

    if-nez v3, :cond_2

    .line 845
    iget-boolean v3, p0, Lcom/com2us/game/MainActivity;->isExitAppIfCracked:Z

    if-eqz v3, :cond_2

    .line 846
    invoke-static {}, Lcom/com2us/wrapper/WrapperUtility;->IsCracked()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 848
    sget-object v3, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    .line 849
    const-string v4, "The device is rooted"

    .line 850
    invoke-virtual {p0}, Lcom/com2us/game/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    .line 851
    const v6, 0x7f090105

    .line 850
    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 847
    invoke-static {v3, v4, v5}, Lcom/com2us/wrapper/WrapperUtility;->ShowDialogBeforeExit(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 854
    :cond_2
    return-void

    .line 810
    :cond_3
    iget-object v1, p0, Lcom/com2us/game/MainActivity;->g_focusededitText:Landroid/widget/EditText;

    .restart local v1    # "edit":Landroid/widget/EditText;
    goto :goto_0
.end method

.method protected onStart()V
    .locals 2

    .prologue
    .line 706
    invoke-super {p0}, Lcom/com2us/wrapper/WrapperActivity;->onStart()V

    .line 708
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->mModuleManager:Lcom/com2us/module/ModuleManager;

    invoke-virtual {v0}, Lcom/com2us/module/ModuleManager;->onActivityStarted()V

    .line 712
    const-string v0, "KDW"

    const-string v1, "KDW:flurry start!!"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 713
    invoke-static {}, Lcom/com2us/game/MainActivity;->getFlurryKey()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/com2us/wrapper/WrapperStatistics;->FlurryStart(Ljava/lang/String;Z)V

    .line 714
    return-void
.end method

.method protected onStop()V
    .locals 2

    .prologue
    .line 858
    invoke-super {p0}, Lcom/com2us/wrapper/WrapperActivity;->onStop()V

    .line 860
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->mModuleManager:Lcom/com2us/module/ModuleManager;

    invoke-virtual {v0}, Lcom/com2us/module/ModuleManager;->onActivityStopped()V

    .line 864
    const-string v0, "KDW"

    const-string v1, "KDW:flurry end!!"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 865
    invoke-static {}, Lcom/com2us/wrapper/WrapperStatistics;->FlurryEnd()V

    .line 866
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 1
    .param p1, "hasFocus"    # Z

    .prologue
    .line 2523
    invoke-super {p0, p1}, Lcom/com2us/wrapper/WrapperActivity;->onWindowFocusChanged(Z)V

    .line 2525
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->mModuleManager:Lcom/com2us/module/ModuleManager;

    invoke-virtual {v0, p1}, Lcom/com2us/module/ModuleManager;->onWindowFocusChanged(Z)V

    .line 2527
    if-eqz p1, :cond_0

    .line 2528
    iget-object v0, p0, Lcom/com2us/game/MainActivity;->wrapperRenderer:Lcom/com2us/wrapper/WrapperRenderer;

    invoke-virtual {v0}, Lcom/com2us/wrapper/WrapperRenderer;->InappPurchase()V

    .line 2531
    :cond_0
    sget-boolean v0, Lcom/com2us/game/MainActivity;->FOCUS_CHANGED:Z

    if-nez v0, :cond_1

    .line 2532
    const/4 v0, 0x1

    sput-boolean v0, Lcom/com2us/game/MainActivity;->FOCUS_CHANGED:Z

    .line 2535
    :cond_1
    return-void
.end method

.method public runInAppPurchase(ILjava/lang/String;I)V
    .locals 1
    .param p1, "itemNumber"    # I
    .param p2, "itemID"    # Ljava/lang/String;
    .param p3, "byMarket"    # I

    .prologue
    .line 1571
    new-instance v0, Lcom/com2us/game/MainActivity$14;

    invoke-direct {v0, p0, p3}, Lcom/com2us/game/MainActivity$14;-><init>(Lcom/com2us/game/MainActivity;I)V

    invoke-virtual {p0, v0}, Lcom/com2us/game/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1595
    return-void
.end method

.method public setBackgroundImageProperty(I)V
    .locals 2
    .param p1, "ViewPortFlag"    # I

    .prologue
    .line 637
    const v1, 0x7f0b00d1

    invoke-virtual {p0, v1}, Lcom/com2us/game/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 638
    .local v0, "imageView":Landroid/widget/ImageView;
    packed-switch p1, :pswitch_data_0

    .line 651
    :goto_0
    return-void

    .line 640
    :pswitch_0
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_START:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    goto :goto_0

    .line 643
    :pswitch_1
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    goto :goto_0

    .line 646
    :pswitch_2
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_END:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    goto :goto_0

    .line 638
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public setEditTextInputType(I)V
    .locals 1
    .param p1, "type"    # I

    .prologue
    .line 2486
    new-instance v0, Lcom/com2us/game/MainActivity$38;

    invoke-direct {v0, p0, p1}, Lcom/com2us/game/MainActivity$38;-><init>(Lcom/com2us/game/MainActivity;I)V

    invoke-virtual {p0, v0}, Lcom/com2us/game/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2504
    return-void
.end method

.method public setSkinProperty(I)V
    .locals 17
    .param p1, "ViewPortFlag"    # I

    .prologue
    .line 1664
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->GetRealScreenHeight()I

    move-result v7

    .line 1665
    .local v7, "screen_height":I
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->GetScreenHeight()I

    move-result v1

    .line 1666
    .local v1, "game_height":I
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->GetRealScreenWidth()I

    move-result v8

    .line 1667
    .local v8, "screen_width":I
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->GetScreenWidth()I

    move-result v2

    .line 1668
    .local v2, "game_width":I
    sub-int v13, v7, v1

    int-to-double v13, v13

    .line 1669
    int-to-double v15, v7

    .line 1668
    div-double/2addr v13, v15

    .line 1669
    const-wide/high16 v15, 0x4059000000000000L    # 100.0

    .line 1668
    mul-double v3, v13, v15

    .line 1670
    .local v3, "rate_height":D
    sub-int v13, v8, v2

    int-to-double v13, v13

    int-to-double v15, v8

    div-double/2addr v13, v15

    .line 1671
    const-wide/high16 v15, 0x4059000000000000L    # 100.0

    .line 1670
    mul-double v5, v13, v15

    .line 1673
    .local v5, "rate_width":D
    const v13, 0x7f0b00cd

    move-object/from16 v0, p0

    invoke-virtual {v0, v13}, Lcom/com2us/game/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v12

    .line 1674
    .local v12, "skin_top":Landroid/view/View;
    const v13, 0x7f0b00ce

    move-object/from16 v0, p0

    invoke-virtual {v0, v13}, Lcom/com2us/game/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v9

    .line 1675
    .local v9, "skin_bottom":Landroid/view/View;
    if-eq v7, v1, :cond_0

    .line 1676
    packed-switch p1, :pswitch_data_0

    .line 1696
    :cond_0
    :goto_0
    const v13, 0x7f0b00cf

    move-object/from16 v0, p0

    invoke-virtual {v0, v13}, Lcom/com2us/game/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v10

    .line 1697
    .local v10, "skin_center_left":Landroid/view/View;
    const v13, 0x7f0b00d0

    move-object/from16 v0, p0

    invoke-virtual {v0, v13}, Lcom/com2us/game/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v11

    .line 1698
    .local v11, "skin_center_right":Landroid/view/View;
    if-eq v8, v2, :cond_1

    const/4 v13, 0x2

    move/from16 v0, p1

    if-eq v0, v13, :cond_2

    .line 1699
    :cond_1
    const/16 v13, 0x8

    invoke-virtual {v10, v13}, Landroid/view/View;->setVisibility(I)V

    .line 1700
    const/16 v13, 0x8

    invoke-virtual {v11, v13}, Landroid/view/View;->setVisibility(I)V

    .line 1708
    :goto_1
    return-void

    .line 1678
    .end local v10    # "skin_center_left":Landroid/view/View;
    .end local v11    # "skin_center_right":Landroid/view/View;
    :pswitch_0
    const/4 v13, 0x0

    invoke-virtual {v9, v13}, Landroid/view/View;->setVisibility(I)V

    .line 1679
    move-object/from16 v0, p0

    invoke-direct {v0, v9, v3, v4}, Lcom/com2us/game/MainActivity;->setControlHeightbyPercent(Landroid/view/View;D)V

    goto :goto_0

    .line 1682
    :pswitch_1
    const/4 v13, 0x0

    invoke-virtual {v12, v13}, Landroid/view/View;->setVisibility(I)V

    .line 1683
    const-wide/high16 v13, 0x4000000000000000L    # 2.0

    div-double v13, v3, v13

    move-object/from16 v0, p0

    invoke-direct {v0, v12, v13, v14}, Lcom/com2us/game/MainActivity;->setControlHeightbyPercent(Landroid/view/View;D)V

    .line 1684
    const/4 v13, 0x0

    invoke-virtual {v9, v13}, Landroid/view/View;->setVisibility(I)V

    .line 1685
    const-wide/high16 v13, 0x4000000000000000L    # 2.0

    div-double v13, v3, v13

    move-object/from16 v0, p0

    invoke-direct {v0, v9, v13, v14}, Lcom/com2us/game/MainActivity;->setControlHeightbyPercent(Landroid/view/View;D)V

    goto :goto_0

    .line 1688
    :pswitch_2
    const/4 v13, 0x0

    invoke-virtual {v12, v13}, Landroid/view/View;->setVisibility(I)V

    .line 1689
    move-object/from16 v0, p0

    invoke-direct {v0, v12, v3, v4}, Lcom/com2us/game/MainActivity;->setControlHeightbyPercent(Landroid/view/View;D)V

    goto :goto_0

    .line 1703
    .restart local v10    # "skin_center_left":Landroid/view/View;
    .restart local v11    # "skin_center_right":Landroid/view/View;
    :cond_2
    const/4 v13, 0x0

    invoke-virtual {v10, v13}, Landroid/view/View;->setVisibility(I)V

    .line 1704
    const/4 v13, 0x0

    invoke-virtual {v11, v13}, Landroid/view/View;->setVisibility(I)V

    .line 1705
    const-wide/high16 v13, 0x4000000000000000L    # 2.0

    div-double v13, v5, v13

    move-object/from16 v0, p0

    invoke-direct {v0, v10, v13, v14}, Lcom/com2us/game/MainActivity;->setControlWidthbyPercent(Landroid/view/View;D)V

    .line 1706
    const-wide/high16 v13, 0x4000000000000000L    # 2.0

    div-double v13, v5, v13

    move-object/from16 v0, p0

    invoke-direct {v0, v11, v13, v14}, Lcom/com2us/game/MainActivity;->setControlWidthbyPercent(Landroid/view/View;D)V

    goto :goto_1

    .line 1676
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public showDownloadView(Z)V
    .locals 5
    .param p1, "show"    # Z

    .prologue
    const/16 v4, 0x8

    const/4 v3, 0x0

    .line 1640
    const v2, 0x7f0b00d5

    invoke-virtual {p0, v2}, Lcom/com2us/game/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1641
    .local v0, "exit_btn":Landroid/widget/Button;
    const v2, 0x7f0b00d2

    invoke-virtual {p0, v2}, Lcom/com2us/game/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    .line 1642
    .local v1, "progresslayout":Landroid/widget/RelativeLayout;
    if-eqz p1, :cond_0

    .line 1643
    invoke-virtual {v0, v3}, Landroid/widget/Button;->setVisibility(I)V

    .line 1644
    invoke-virtual {v1, v3}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 1649
    :goto_0
    return-void

    .line 1646
    :cond_0
    invoke-virtual {v0, v4}, Landroid/widget/Button;->setVisibility(I)V

    .line 1647
    invoke-virtual {v1, v4}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    goto :goto_0
.end method

.method public showInputControls(Z)V
    .locals 6
    .param p1, "show"    # Z

    .prologue
    const/4 v4, 0x0

    .line 1598
    const v3, 0x7f0b00c8

    invoke-virtual {p0, v3}, Lcom/com2us/game/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout;

    .line 1599
    .local v2, "layout":Landroid/widget/FrameLayout;
    if-eqz p1, :cond_0

    move v3, v4

    :goto_0
    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 1600
    iget-object v3, p0, Lcom/com2us/game/MainActivity;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    invoke-virtual {v3, p1}, Lcom/com2us/wrapper/WrapperEventHandler;->setShowInputControls(Z)V

    .line 1601
    sget-object v3, Lcom/com2us/game/MainActivity;->mainactivity:Lcom/com2us/game/MainActivity;

    .line 1602
    const-string v5, "input_method"

    invoke-virtual {v3, v5}, Lcom/com2us/game/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 1601
    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 1603
    .local v0, "IMM":Landroid/view/inputmethod/InputMethodManager;
    if-nez p1, :cond_1

    .line 1605
    iget-object v3, p0, Lcom/com2us/game/MainActivity;->wrapperView:Landroid/opengl/GLSurfaceView;

    invoke-virtual {v3}, Landroid/opengl/GLSurfaceView;->getWindowToken()Landroid/os/IBinder;

    move-result-object v3

    invoke-virtual {v0, v3, v4}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 1608
    iget-object v3, p0, Lcom/com2us/game/MainActivity;->wrapperView:Landroid/opengl/GLSurfaceView;

    invoke-virtual {v3}, Landroid/opengl/GLSurfaceView;->requestFocus()Z

    .line 1621
    :goto_1
    return-void

    .line 1599
    .end local v0    # "IMM":Landroid/view/inputmethod/InputMethodManager;
    :cond_0
    const/16 v3, 0x8

    goto :goto_0

    .line 1610
    .restart local v0    # "IMM":Landroid/view/inputmethod/InputMethodManager;
    :cond_1
    const v3, 0x7f0b00ca

    invoke-virtual {p0, v3}, Lcom/com2us/game/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    .line 1612
    .local v1, "editField":Landroid/widget/EditText;
    sget-object v3, Lcom/com2us/wrapper/WrapperJinterface;->userInputStringOrigin:Ljava/lang/String;

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1613
    sget-object v3, Lcom/com2us/wrapper/WrapperJinterface;->userInputStringOrigin:Ljava/lang/String;

    .line 1614
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    .line 1613
    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setSelection(I)V

    .line 1616
    invoke-virtual {v1}, Landroid/widget/EditText;->requestFocus()Z

    .line 1619
    const/4 v3, 0x2

    invoke-virtual {v0, v1, v3}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    goto :goto_1
.end method
