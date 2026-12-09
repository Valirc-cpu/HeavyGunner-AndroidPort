.class public abstract Lcom/com2us/wrapper/WrapperActivity;
.super Landroid/app/Activity;
.source "WrapperActivity.java"


# static fields
.field public static final Dialog_type_License:C = '\u0010'

.field public static final Dialog_type_download_error:C = '\u0016'

.field public static final Dialog_type_sdcard_error:C = '\u0012'

.field public static final Dialog_type_sdcard_notice:C = '\u0011'

.field public static final Dialog_type_wifi_not_active:C = '\u0014'

.field public static final Dialog_type_wifi_notice:C = '\u0013'

.field public static final Dialog_type_wifi_re_check:C = '\u0015'

.field public static FOCUS_CHANGED:Z

.field public static isGoingtostartActivity:Z

.field protected static resMsg:Ljava/lang/String;


# instance fields
.field protected ArmID:Ljava/lang/String;

.field protected ArmType:I

.field protected IsMultiTouch:Z

.field protected final MAX_NUM_OF_EDITTEXT:I

.field public TextEncodingType:Ljava/lang/String;

.field protected accelerometer_sensor:Landroid/hardware/Sensor;

.field protected audioManager:Landroid/media/AudioManager;

.field protected g_BackColor:[I

.field protected g_Hint:[Ljava/lang/String;

.field protected g_Text:[Ljava/lang/String;

.field protected g_TextColor:[I

.field protected g_TextSize:[I

.field protected g_TextWatcher:[Landroid/text/TextWatcher;

.field protected g_capitalizeType:[I

.field protected g_checkflag:[Z

.field protected g_editText:[Landroid/widget/EditText;

.field protected g_focusededitText:Landroid/widget/EditText;

.field protected g_frameData:[[I

.field protected g_frameLayout:[Landroid/widget/FrameLayout;

.field protected g_isFocus:[Z

.field protected g_isSecure:[Z

.field protected g_isSingleLine:[Z

.field protected g_justSecureChanged:Z

.field protected g_justkeyboardChanged:Z

.field protected g_keyboardType:[I

.field protected g_returnKeyType:[I

.field protected g_userInputCB:[I

.field protected gyroManager:Lcom/com2us/wrapper/GyroManager;

.field public isExitAppIfCracked:Z

.field protected mModuleManager:Lcom/com2us/module/ModuleManager;

.field protected previousMediaVolInGame:I

.field protected previousMediaVolOutOfGame:I

.field protected sensorManager:Landroid/hardware/SensorManager;

.field protected soundManager:Lcom/com2us/wrapper/SoundManager;

.field protected wrapperData:Lcom/com2us/wrapper/WrapperData;

.field protected wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

.field protected wrapperJinterface:Lcom/com2us/wrapper/WrapperJinterface;

.field protected wrapperNotice:Lcom/com2us/wrapper/module/Notice;

.field protected wrapperProtection:Lcom/com2us/wrapper/WrapperProtection;

.field protected wrapperRenderer:Lcom/com2us/wrapper/WrapperRenderer;

.field protected wrapperUserDefined:Lcom/com2us/wrapper/WrapperUserDefined;

.field protected wrapperView:Landroid/opengl/GLSurfaceView;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 36
    const/4 v0, 0x0

    sput-object v0, Lcom/com2us/wrapper/WrapperActivity;->resMsg:Ljava/lang/String;

    .line 63
    sput-boolean v1, Lcom/com2us/wrapper/WrapperActivity;->isGoingtostartActivity:Z

    .line 64
    sput-boolean v1, Lcom/com2us/wrapper/WrapperActivity;->FOCUS_CHANGED:Z

    .line 19
    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x0

    const/16 v1, 0x20

    .line 19
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 20
    iput-object v2, p0, Lcom/com2us/wrapper/WrapperActivity;->sensorManager:Landroid/hardware/SensorManager;

    .line 21
    iput-object v2, p0, Lcom/com2us/wrapper/WrapperActivity;->accelerometer_sensor:Landroid/hardware/Sensor;

    .line 24
    iput-object v2, p0, Lcom/com2us/wrapper/WrapperActivity;->gyroManager:Lcom/com2us/wrapper/GyroManager;

    .line 26
    invoke-static {}, Lcom/com2us/wrapper/SoundManager;->getInstance()Lcom/com2us/wrapper/SoundManager;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperActivity;->soundManager:Lcom/com2us/wrapper/SoundManager;

    .line 27
    invoke-static {}, Lcom/com2us/wrapper/WrapperData;->getInstance()Lcom/com2us/wrapper/WrapperData;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperActivity;->wrapperData:Lcom/com2us/wrapper/WrapperData;

    .line 28
    invoke-static {}, Lcom/com2us/wrapper/WrapperUserDefined;->getInstance()Lcom/com2us/wrapper/WrapperUserDefined;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperActivity;->wrapperUserDefined:Lcom/com2us/wrapper/WrapperUserDefined;

    .line 29
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->getInstance()Lcom/com2us/wrapper/WrapperJinterface;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperActivity;->wrapperJinterface:Lcom/com2us/wrapper/WrapperJinterface;

    .line 30
    iput-object v2, p0, Lcom/com2us/wrapper/WrapperActivity;->audioManager:Landroid/media/AudioManager;

    .line 31
    invoke-static {}, Lcom/com2us/wrapper/WrapperEventHandler;->getInstance()Lcom/com2us/wrapper/WrapperEventHandler;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperActivity;->wrapperEventHandler:Lcom/com2us/wrapper/WrapperEventHandler;

    .line 32
    iput-object v2, p0, Lcom/com2us/wrapper/WrapperActivity;->wrapperNotice:Lcom/com2us/wrapper/module/Notice;

    .line 33
    iput-object v2, p0, Lcom/com2us/wrapper/WrapperActivity;->wrapperProtection:Lcom/com2us/wrapper/WrapperProtection;

    .line 34
    invoke-static {}, Lcom/com2us/module/ModuleManager;->getInstance()Lcom/com2us/module/ModuleManager;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperActivity;->mModuleManager:Lcom/com2us/module/ModuleManager;

    .line 41
    iput v1, p0, Lcom/com2us/wrapper/WrapperActivity;->MAX_NUM_OF_EDITTEXT:I

    .line 42
    iput-object v2, p0, Lcom/com2us/wrapper/WrapperActivity;->g_focusededitText:Landroid/widget/EditText;

    .line 43
    new-array v0, v1, [Landroid/widget/EditText;

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperActivity;->g_editText:[Landroid/widget/EditText;

    .line 44
    new-array v0, v1, [Landroid/text/TextWatcher;

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperActivity;->g_TextWatcher:[Landroid/text/TextWatcher;

    .line 45
    new-array v0, v1, [Ljava/lang/String;

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperActivity;->g_Text:[Ljava/lang/String;

    .line 46
    new-array v0, v1, [Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperActivity;->g_frameLayout:[Landroid/widget/FrameLayout;

    .line 47
    new-array v0, v1, [Z

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperActivity;->g_checkflag:[Z

    .line 48
    new-array v0, v1, [[I

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperActivity;->g_frameData:[[I

    .line 49
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperActivity;->g_TextSize:[I

    .line 50
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperActivity;->g_BackColor:[I

    .line 51
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperActivity;->g_TextColor:[I

    .line 52
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperActivity;->g_keyboardType:[I

    .line 53
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperActivity;->g_capitalizeType:[I

    .line 54
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperActivity;->g_userInputCB:[I

    .line 55
    new-array v0, v1, [Z

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperActivity;->g_isSecure:[Z

    .line 56
    new-array v0, v1, [Z

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperActivity;->g_isFocus:[Z

    .line 57
    iput-boolean v3, p0, Lcom/com2us/wrapper/WrapperActivity;->g_justSecureChanged:Z

    .line 58
    iput-boolean v3, p0, Lcom/com2us/wrapper/WrapperActivity;->g_justkeyboardChanged:Z

    .line 59
    new-array v0, v1, [Ljava/lang/String;

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperActivity;->g_Hint:[Ljava/lang/String;

    .line 60
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperActivity;->g_returnKeyType:[I

    .line 61
    new-array v0, v1, [Z

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperActivity;->g_isSingleLine:[Z

    .line 71
    const/4 v0, -0x1

    iput v0, p0, Lcom/com2us/wrapper/WrapperActivity;->ArmType:I

    .line 77
    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperActivity;->ArmID:Ljava/lang/String;

    .line 80
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/com2us/wrapper/WrapperActivity;->IsMultiTouch:Z

    .line 83
    const-string v0, "UTF-8"

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperActivity;->TextEncodingType:Ljava/lang/String;

    .line 88
    iput-boolean v3, p0, Lcom/com2us/wrapper/WrapperActivity;->isExitAppIfCracked:Z

    .line 19
    return-void
.end method


# virtual methods
.method public abstract InitializeExitButton()V
.end method

.method public abstract InitializeProgressStatus(Ljava/lang/String;)V
.end method

.method public abstract ProgressBarStatus(II)V
.end method

.method public abstract UicCreateTextInput(IIIIII)I
.end method

.method public abstract UicDestroyTextInput(I)I
.end method

.method public abstract UicGetTextInputProperty_BACK_COLOR(I)I
.end method

.method public abstract UicGetTextInputProperty_FOCUS(I)I
.end method

.method public abstract UicGetTextInputProperty_FRAME(I)[I
.end method

.method public abstract UicGetTextInputProperty_KEYBOARD_CAPITALIZATION(I)I
.end method

.method public abstract UicGetTextInputProperty_KEYBOARD_TYPE(I)I
.end method

.method public abstract UicGetTextInputProperty_PLACEHOLDER(I)Ljava/lang/Object;
.end method

.method public abstract UicGetTextInputProperty_RETURN_KEY_TYPE(I)I
.end method

.method public abstract UicGetTextInputProperty_SECURE(I)I
.end method

.method public abstract UicGetTextInputProperty_TEXT(I)Ljava/lang/Object;
.end method

.method public abstract UicGetTextInputProperty_TEXT_ALIGNMENT_HORIZONTAL(I)I
.end method

.method public abstract UicGetTextInputProperty_TEXT_ALIGNMENT_VERTICAL(I)I
.end method

.method public abstract UicGetTextInputProperty_TEXT_COLOR(I)I
.end method

.method public abstract UicGetTextInputProperty_TEXT_LENGTH(I)I
.end method

.method public abstract UicGetTextInputProperty_TEXT_SIZE(I)I
.end method

.method public abstract UicSetTextInputProperty_BACK_COLOR(II)I
.end method

.method public abstract UicSetTextInputProperty_FOCUS(IZ)I
.end method

.method public abstract UicSetTextInputProperty_FRAME(I[I)I
.end method

.method public abstract UicSetTextInputProperty_KEYBOARD_CAPITALIZATION(II)I
.end method

.method public abstract UicSetTextInputProperty_KEYBOARD_TYPE(II)I
.end method

.method public abstract UicSetTextInputProperty_PLACEHOLDER(ILjava/lang/String;)I
.end method

.method public abstract UicSetTextInputProperty_RETURN_KEY_TYPE(II)I
.end method

.method public abstract UicSetTextInputProperty_SECURE(IZ)I
.end method

.method public abstract UicSetTextInputProperty_TEXT(ILjava/lang/String;)I
.end method

.method public abstract UicSetTextInputProperty_TEXT_ALIGNMENT_HORIZONTAL(II)I
.end method

.method public abstract UicSetTextInputProperty_TEXT_ALIGNMENT_VERTICAL(II)I
.end method

.method public abstract UicSetTextInputProperty_TEXT_COLOR(II)I
.end method

.method public abstract UicSetTextInputProperty_TEXT_SIZE(II)I
.end method

.method public abstract dismissBackgroundImage()V
.end method

.method public getGyroManager()Lcom/com2us/wrapper/GyroManager;
    .locals 1

    .prologue
    .line 25
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperActivity;->gyroManager:Lcom/com2us/wrapper/GyroManager;

    return-object v0
.end method

.method public abstract initializeBackgroundImage()V
.end method

.method public abstract initializeDownloadView()V
.end method

.method public abstract setBackgroundImageProperty(I)V
.end method

.method public abstract setEditTextInputType(I)V
.end method

.method public abstract setSkinProperty(I)V
.end method

.method public abstract showDownloadView(Z)V
.end method

.method public abstract showInputControls(Z)V
.end method
