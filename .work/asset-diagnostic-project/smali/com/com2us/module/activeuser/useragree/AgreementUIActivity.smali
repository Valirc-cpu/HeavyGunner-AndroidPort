.class public Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;
.super Landroid/app/Activity;
.source "AgreementUIActivity.java"


# static fields
.field public static final PRIVACY_AGREEMENT:I = 0x1

.field public static final SERVICE:I = 0x0

.field public static final SMS_AGREEMENT:I = 0x2

.field public static final UITYPE_PRIVACY:I = 0x2

.field public static final UITYPE_PRIVACY_SMS:I = 0x4

.field public static final UITYPE_SERVICE:I = 0x1

.field public static final UITYPE_SERVICE_PRIVACY:I = 0x3

.field public static final UITYPE_SERVICE_PRIVACY_SMS:I = 0x6


# instance fields
.field private DP:F

.field private final FILL_PARAMS:Landroid/widget/LinearLayout$LayoutParams;

.field private final FILL_WRAP_PARAMS:Landroid/widget/LinearLayout$LayoutParams;

.field private LINK_DETAIL_COLOR:I

.field private MESSSAGE_COLOR:I

.field private final NORMAL_TEXT_SIZE:I

.field private final SELECT_BOX_TEXT_SIZE:I

.field private SMS_AGREEMENT_RADIO_BUTTON_ID:I

.field private SMS_DISAGREEMENT_RADIO_BUTTON_ID:I

.field private final TITLE_COLOR:I

.field private final TITLE_TEXT_SIZE:I

.field private final WRAP_PARAMS:Landroid/widget/LinearLayout$LayoutParams;

.field agreementText:Ljava/lang/String;

.field private buttonBitmap:Landroid/graphics/Bitmap;

.field private checkButtonCount:I

.field private checkedMarkCount:I

.field private closeBitmap:Landroid/graphics/Bitmap;

.field confirmText:Ljava/lang/String;

.field destroyParentActivity:Z

.field detailText:Ljava/lang/String;

.field dialog:Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;

.field disagreementText:Ljava/lang/String;

.field private fontDP:F

.field gameMessage:Ljava/lang/String;

.field gameTitle:Ljava/lang/String;

.field private logoBitmap:Landroid/graphics/Bitmap;

.field mainLayout:Landroid/widget/LinearLayout;

.field privacyMessage:Ljava/lang/String;

.field privacyTitle:Ljava/lang/String;

.field private privacyUrl:Ljava/lang/String;

.field private selectedSMSRadioButtonID:I

.field private serviceUrl:Ljava/lang/String;

.field smsMessage:Ljava/lang/String;

.field smsTitle:Ljava/lang/String;

.field private smsUrl:Ljava/lang/String;

.field subLayout:[Landroid/widget/LinearLayout;

.field private toast:Landroid/widget/Toast;

.field toastErrMsg:Ljava/lang/String;

.field private uiType:I


# direct methods
.method public constructor <init>()V
    .locals 6

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    const/4 v3, 0x0

    const/4 v2, -0x2

    const/4 v1, -0x1

    .line 50
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 62
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->FILL_PARAMS:Landroid/widget/LinearLayout$LayoutParams;

    .line 63
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->FILL_WRAP_PARAMS:Landroid/widget/LinearLayout$LayoutParams;

    .line 64
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->WRAP_PARAMS:Landroid/widget/LinearLayout$LayoutParams;

    .line 68
    iput v3, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->checkButtonCount:I

    .line 69
    iput v3, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->checkedMarkCount:I

    .line 78
    const/4 v0, 0x6

    iput v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->uiType:I

    .line 90
    const/16 v0, 0x20

    iput v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->TITLE_TEXT_SIZE:I

    .line 91
    const/16 v0, 0x1c

    iput v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->NORMAL_TEXT_SIZE:I

    .line 92
    const/16 v0, 0x19

    iput v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->SELECT_BOX_TEXT_SIZE:I

    .line 95
    iput v1, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->TITLE_COLOR:I

    .line 96
    iput v1, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->MESSSAGE_COLOR:I

    .line 97
    const v0, -0xa8520a

    iput v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->LINK_DETAIL_COLOR:I

    .line 99
    iput-object v4, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->closeBitmap:Landroid/graphics/Bitmap;

    .line 100
    iput-object v4, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->logoBitmap:Landroid/graphics/Bitmap;

    .line 101
    iput-object v4, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->buttonBitmap:Landroid/graphics/Bitmap;

    .line 102
    iput-boolean v5, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->destroyParentActivity:Z

    .line 104
    iput v3, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->selectedSMSRadioButtonID:I

    .line 105
    iput v5, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->SMS_AGREEMENT_RADIO_BUTTON_ID:I

    .line 106
    const/4 v0, 0x2

    iput v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->SMS_DISAGREEMENT_RADIO_BUTTON_ID:I

    .line 138
    const-string v0, "http://m.member.com2us.com/ko/policy/policy1.c2s"

    iput-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->privacyUrl:Ljava/lang/String;

    .line 147
    const-string v0, "http://m.member.com2us.com/ko/policy/policy2.c2s"

    iput-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->serviceUrl:Ljava/lang/String;

    .line 154
    const-string v0, "http://m.member.com2us.com/ko/policy/policy3.c2s"

    iput-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->smsUrl:Ljava/lang/String;

    .line 50
    return-void
.end method

.method private DP(I)I
    .locals 2
    .param p1, "num"    # I

    .prologue
    .line 215
    int-to-float v0, p1

    iget v1, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->DP:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method static synthetic access$0(Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;)I
    .locals 1

    .prologue
    .line 104
    iget v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->selectedSMSRadioButtonID:I

    return v0
.end method

.method static synthetic access$1(Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;)I
    .locals 1

    .prologue
    .line 69
    iget v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->checkedMarkCount:I

    return v0
.end method

.method static synthetic access$2(Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;I)V
    .locals 0

    .prologue
    .line 69
    iput p1, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->checkedMarkCount:I

    return-void
.end method

.method static synthetic access$3(Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;I)V
    .locals 0

    .prologue
    .line 104
    iput p1, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->selectedSMSRadioButtonID:I

    return-void
.end method

.method static synthetic access$4(Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 610
    invoke-direct {p0, p1, p2, p3}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->showDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$5(Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;)I
    .locals 1

    .prologue
    .line 68
    iget v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->checkButtonCount:I

    return v0
.end method

.method static synthetic access$6(Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;)I
    .locals 1

    .prologue
    .line 105
    iget v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->SMS_AGREEMENT_RADIO_BUTTON_ID:I

    return v0
.end method

.method static synthetic access$7(Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;)I
    .locals 1

    .prologue
    .line 106
    iget v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->SMS_DISAGREEMENT_RADIO_BUTTON_ID:I

    return v0
.end method

.method static synthetic access$8(Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;)Landroid/widget/Toast;
    .locals 1

    .prologue
    .line 108
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->toast:Landroid/widget/Toast;

    return-object v0
.end method

.method private createLogo()Landroid/view/ViewGroup;
    .locals 3

    .prologue
    .line 494
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 495
    .local v1, "layout":Landroid/widget/LinearLayout;
    iget-object v2, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->FILL_WRAP_PARAMS:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 497
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 498
    .local v0, "imageView":Landroid/widget/ImageView;
    iget-object v2, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->logoBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 499
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 501
    return-object v1
.end method

.method private createOkButton(Ljava/lang/String;)Landroid/view/ViewGroup;
    .locals 8
    .param p1, "text"    # Ljava/lang/String;

    .prologue
    const/16 v7, 0xa

    const/4 v6, -0x1

    .line 528
    new-instance v2, Landroid/widget/RelativeLayout;

    invoke-direct {v2, p0}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 529
    .local v2, "layout":Landroid/widget/RelativeLayout;
    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v4, 0x32

    invoke-direct {p0, v4}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->DP(I)I

    move-result v4

    invoke-direct {v3, v6, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 533
    .local v3, "params":Landroid/widget/RelativeLayout$LayoutParams;
    invoke-virtual {v2, v3}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 535
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 536
    .local v0, "btn":Landroid/widget/Button;
    new-instance v4, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v5, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->buttonBitmap:Landroid/graphics/Bitmap;

    invoke-direct {v4, v5}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 537
    new-instance v4, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity$4;

    invoke-direct {v4, p0}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity$4;-><init>(Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;)V

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 574
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v4, 0x2c

    invoke-direct {p0, v4}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->DP(I)I

    move-result v4

    invoke-direct {v1, v6, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 575
    .local v1, "btnParams":Landroid/widget/RelativeLayout$LayoutParams;
    invoke-direct {p0, v7}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->DP(I)I

    move-result v4

    iput v4, v1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 576
    invoke-direct {p0, v7}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->DP(I)I

    move-result v4

    iput v4, v1, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    .line 577
    const/16 v4, 0xd

    invoke-virtual {v1, v4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 578
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 579
    const/high16 v4, 0x41a00000    # 20.0f

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setTextSize(F)V

    .line 580
    invoke-virtual {v0, v6}, Landroid/widget/Button;->setTextColor(I)V

    .line 581
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 583
    invoke-virtual {v2, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 584
    return-object v2
.end method

.method private createUI(I)Landroid/view/ViewGroup;
    .locals 10
    .param p1, "uiType"    # I

    .prologue
    const/4 v0, -0x1

    const/4 v4, 0x0

    .line 220
    invoke-direct {p0}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->loadBitmaps()V

    .line 222
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 224
    .local v8, "mainLayout":Landroid/widget/LinearLayout;
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 226
    .local v9, "mainParams":Landroid/widget/LinearLayout$LayoutParams;
    const/16 v0, 0x50

    invoke-direct {p0, v0}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->DP(I)I

    move-result v0

    iput v0, v9, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 227
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 228
    const/4 v0, 0x1

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 230
    invoke-direct {p0}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->createLogo()Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 234
    packed-switch p1, :pswitch_data_0

    .line 257
    :goto_0
    :pswitch_0
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->confirmText:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->createOkButton(Ljava/lang/String;)Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 258
    return-object v8

    .line 236
    :pswitch_1
    iget-object v1, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->gameTitle:Ljava/lang/String;

    iget-object v2, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->gameMessage:Ljava/lang/String;

    iget-object v3, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->agreementText:Ljava/lang/String;

    iget-object v6, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->confirmText:Ljava/lang/String;

    iget-object v7, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->serviceUrl:Ljava/lang/String;

    move-object v0, p0

    move-object v5, v4

    invoke-direct/range {v0 .. v7}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->createUserAgreeUI(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 239
    :pswitch_2
    iget-object v1, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->privacyTitle:Ljava/lang/String;

    iget-object v2, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->privacyMessage:Ljava/lang/String;

    iget-object v3, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->agreementText:Ljava/lang/String;

    iget-object v6, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->confirmText:Ljava/lang/String;

    iget-object v7, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->privacyUrl:Ljava/lang/String;

    move-object v0, p0

    move-object v5, v4

    invoke-direct/range {v0 .. v7}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->createUserAgreeUI(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 242
    :pswitch_3
    iget-object v1, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->gameTitle:Ljava/lang/String;

    iget-object v2, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->gameMessage:Ljava/lang/String;

    iget-object v3, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->agreementText:Ljava/lang/String;

    iget-object v5, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->detailText:Ljava/lang/String;

    iget-object v6, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->confirmText:Ljava/lang/String;

    iget-object v7, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->serviceUrl:Ljava/lang/String;

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->createUserAgreeUI(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 243
    iget-object v1, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->privacyTitle:Ljava/lang/String;

    iget-object v2, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->privacyMessage:Ljava/lang/String;

    iget-object v3, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->agreementText:Ljava/lang/String;

    iget-object v5, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->detailText:Ljava/lang/String;

    iget-object v6, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->confirmText:Ljava/lang/String;

    iget-object v7, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->privacyUrl:Ljava/lang/String;

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->createUserAgreeUI(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 246
    :pswitch_4
    iget-object v1, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->privacyTitle:Ljava/lang/String;

    iget-object v2, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->privacyMessage:Ljava/lang/String;

    iget-object v3, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->agreementText:Ljava/lang/String;

    iget-object v5, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->detailText:Ljava/lang/String;

    iget-object v6, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->confirmText:Ljava/lang/String;

    iget-object v7, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->privacyUrl:Ljava/lang/String;

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->createUserAgreeUI(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 247
    iget-object v1, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->smsTitle:Ljava/lang/String;

    iget-object v2, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->smsMessage:Ljava/lang/String;

    iget-object v3, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->agreementText:Ljava/lang/String;

    iget-object v4, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->disagreementText:Ljava/lang/String;

    iget-object v5, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->detailText:Ljava/lang/String;

    iget-object v6, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->confirmText:Ljava/lang/String;

    iget-object v7, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->smsUrl:Ljava/lang/String;

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->createUserAgreeUI(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_0

    .line 251
    :pswitch_5
    iget-object v1, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->gameTitle:Ljava/lang/String;

    iget-object v2, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->gameMessage:Ljava/lang/String;

    iget-object v3, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->agreementText:Ljava/lang/String;

    iget-object v5, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->detailText:Ljava/lang/String;

    iget-object v6, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->confirmText:Ljava/lang/String;

    iget-object v7, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->serviceUrl:Ljava/lang/String;

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->createUserAgreeUI(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 252
    iget-object v1, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->privacyTitle:Ljava/lang/String;

    iget-object v2, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->privacyMessage:Ljava/lang/String;

    iget-object v3, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->agreementText:Ljava/lang/String;

    iget-object v5, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->detailText:Ljava/lang/String;

    iget-object v6, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->confirmText:Ljava/lang/String;

    iget-object v7, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->privacyUrl:Ljava/lang/String;

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->createUserAgreeUI(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 253
    iget-object v1, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->smsTitle:Ljava/lang/String;

    iget-object v2, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->smsMessage:Ljava/lang/String;

    iget-object v3, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->agreementText:Ljava/lang/String;

    iget-object v4, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->disagreementText:Ljava/lang/String;

    iget-object v5, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->detailText:Ljava/lang/String;

    iget-object v6, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->confirmText:Ljava/lang/String;

    iget-object v7, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->smsUrl:Ljava/lang/String;

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->createUserAgreeUI(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_0

    .line 234
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_0
        :pswitch_5
    .end packed-switch
.end method

.method private createUserAgreeUI(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/ViewGroup;
    .locals 34
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "message"    # Ljava/lang/String;
    .param p3, "agreementStr"    # Ljava/lang/String;
    .param p4, "disagreementStr"    # Ljava/lang/String;
    .param p5, "detailStr"    # Ljava/lang/String;
    .param p6, "confirmText"    # Ljava/lang/String;
    .param p7, "url"    # Ljava/lang/String;

    .prologue
    .line 264
    new-instance v14, Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    invoke-direct {v14, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 265
    .local v14, "layout":Landroid/widget/LinearLayout;
    new-instance v21, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v31, -0x1

    const/16 v32, -0x1

    const/high16 v33, 0x3f800000    # 1.0f

    move-object/from16 v0, v21

    move/from16 v1, v31

    move/from16 v2, v32

    move/from16 v3, v33

    invoke-direct {v0, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 266
    .local v21, "params":Landroid/widget/LinearLayout$LayoutParams;
    const/16 v31, 0xa

    move/from16 v0, v31

    move-object/from16 v1, v21

    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 267
    const/16 v31, 0xa

    move/from16 v0, v31

    move-object/from16 v1, v21

    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 268
    move-object/from16 v0, v21

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 269
    const/16 v31, 0x1

    move/from16 v0, v31

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 272
    new-instance v26, Landroid/widget/RelativeLayout;

    move-object/from16 v0, v26

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 273
    .local v26, "titleLayout":Landroid/widget/RelativeLayout;
    new-instance v27, Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v31, -0x1

    const/16 v32, -0x2

    move-object/from16 v0, v27

    move/from16 v1, v31

    move/from16 v2, v32

    invoke-direct {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 274
    .local v27, "titleParams":Landroid/widget/RelativeLayout$LayoutParams;
    const/16 v31, 0xa

    move-object/from16 v0, v27

    move/from16 v1, v31

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 275
    move-object/from16 v0, v26

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 277
    new-instance v28, Landroid/widget/LinearLayout;

    move-object/from16 v0, v28

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 278
    .local v28, "titleSubLayout":Landroid/widget/LinearLayout;
    new-instance v29, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v31, -0x1

    const/16 v32, -0x2

    move-object/from16 v0, v29

    move/from16 v1, v31

    move/from16 v2, v32

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 279
    .local v29, "titleSubParams":Landroid/widget/LinearLayout$LayoutParams;
    invoke-virtual/range {v28 .. v29}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 280
    const/16 v31, 0x0

    move-object/from16 v0, v28

    move/from16 v1, v31

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 281
    move-object/from16 v0, v26

    move-object/from16 v1, v28

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 283
    new-instance v30, Landroid/widget/TextView;

    move-object/from16 v0, v30

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 284
    .local v30, "titleTV":Landroid/widget/TextView;
    const/16 v31, -0x1

    invoke-virtual/range {v30 .. v31}, Landroid/widget/TextView;->setTextColor(I)V

    .line 285
    const/high16 v31, 0x42000000    # 32.0f

    move-object/from16 v0, p0

    move/from16 v1, v31

    invoke-direct {v0, v1}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->fontSize(F)F

    move-result v31

    invoke-virtual/range {v30 .. v31}, Landroid/widget/TextView;->setTextSize(F)V

    .line 286
    move-object/from16 v0, v30

    move-object/from16 v1, p1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 287
    move-object/from16 v0, v28

    move-object/from16 v1, v30

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 309
    new-instance v17, Landroid/widget/LinearLayout;

    move-object/from16 v0, v17

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 310
    .local v17, "messageLayout":Landroid/widget/LinearLayout;
    new-instance v18, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v31, -0x1

    const/16 v32, -0x1

    move-object/from16 v0, v18

    move/from16 v1, v31

    move/from16 v2, v32

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 311
    .local v18, "messageParams":Landroid/widget/LinearLayout$LayoutParams;
    const/16 v31, 0x26

    move-object/from16 v0, p0

    move/from16 v1, v31

    invoke-direct {v0, v1}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->DP(I)I

    move-result v31

    move/from16 v0, v31

    move-object/from16 v1, v18

    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 312
    invoke-virtual/range {v17 .. v18}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 313
    move-object/from16 v0, v17

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 315
    new-instance v24, Landroid/widget/ScrollView;

    move-object/from16 v0, v24

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 316
    .local v24, "scrollView":Landroid/widget/ScrollView;
    new-instance v23, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v31, -0x1

    const/16 v32, -0x2

    move-object/from16 v0, v23

    move/from16 v1, v31

    move/from16 v2, v32

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 317
    .local v23, "scrollParams":Landroid/widget/LinearLayout$LayoutParams;
    move-object/from16 v0, v24

    move-object/from16 v1, v23

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 318
    move-object/from16 v0, v17

    move-object/from16 v1, v24

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 320
    new-instance v19, Landroid/widget/TextView;

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 321
    .local v19, "messageTV":Landroid/widget/TextView;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->FILL_WRAP_PARAMS:Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v31, v0

    move-object/from16 v0, v19

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 322
    move-object/from16 v0, p0

    iget v0, v0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->MESSSAGE_COLOR:I

    move/from16 v31, v0

    move-object/from16 v0, v19

    move/from16 v1, v31

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 323
    move-object/from16 v0, v19

    move-object/from16 v1, p2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 328
    const/high16 v31, 0x41e00000    # 28.0f

    move-object/from16 v0, p0

    move/from16 v1, v31

    invoke-direct {v0, v1}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->fontSize(F)F

    move-result v31

    move-object/from16 v0, v19

    move/from16 v1, v31

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 331
    new-instance v25, Landroid/graphics/drawable/ShapeDrawable;

    invoke-direct/range {v25 .. v25}, Landroid/graphics/drawable/ShapeDrawable;-><init>()V

    .line 332
    .local v25, "shapeDrawable":Landroid/graphics/drawable/ShapeDrawable;
    invoke-virtual/range {v25 .. v25}, Landroid/graphics/drawable/ShapeDrawable;->getPaint()Landroid/graphics/Paint;

    move-result-object v20

    .line 333
    .local v20, "paint":Landroid/graphics/Paint;
    sget-object v31, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    move-object/from16 v0, v20

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 334
    const/high16 v31, 0x40000000    # 2.0f

    move-object/from16 v0, v20

    move/from16 v1, v31

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 335
    const v31, -0x777778

    move-object/from16 v0, v20

    move/from16 v1, v31

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 336
    move-object/from16 v0, v19

    move-object/from16 v1, v25

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 338
    move-object/from16 v0, v24

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 341
    new-instance v8, Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 343
    .local v8, "checkLayout":Landroid/widget/LinearLayout;
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v31, -0x1

    const/16 v32, 0x24

    move-object/from16 v0, p0

    move/from16 v1, v32

    invoke-direct {v0, v1}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->DP(I)I

    move-result v32

    move/from16 v0, v31

    move/from16 v1, v32

    invoke-direct {v9, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 344
    .local v9, "checkParams":Landroid/widget/LinearLayout$LayoutParams;
    const/16 v31, -0x24

    move-object/from16 v0, p0

    move/from16 v1, v31

    invoke-direct {v0, v1}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->DP(I)I

    move-result v31

    move/from16 v0, v31

    iput v0, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 345
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 346
    const/16 v31, 0x0

    move/from16 v0, v31

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 347
    invoke-virtual {v14, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 349
    if-eqz p3, :cond_2

    if-eqz p4, :cond_2

    .line 352
    new-instance v22, Landroid/widget/RadioGroup;

    move-object/from16 v0, v22

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Landroid/widget/RadioGroup;-><init>(Landroid/content/Context;)V

    .line 353
    .local v22, "radioGroup":Landroid/widget/RadioGroup;
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v31, -0x2

    const/16 v32, -0x2

    const/high16 v33, 0x3f800000    # 1.0f

    move/from16 v0, v31

    move/from16 v1, v32

    move/from16 v2, v33

    invoke-direct {v7, v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 354
    .local v7, "cbParams":Landroid/widget/LinearLayout$LayoutParams;
    move-object/from16 v0, v22

    invoke-virtual {v0, v7}, Landroid/widget/RadioGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 355
    const/16 v31, 0x0

    move-object/from16 v0, v22

    move/from16 v1, v31

    invoke-virtual {v0, v1}, Landroid/widget/RadioGroup;->setOrientation(I)V

    .line 356
    move-object/from16 v0, v22

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 358
    new-instance v6, Landroid/widget/RadioButton;

    move-object/from16 v0, p0

    invoke-direct {v6, v0}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    .line 359
    .local v6, "agreementRBtn":Landroid/widget/RadioButton;
    move-object/from16 v0, p0

    iget v0, v0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->SMS_AGREEMENT_RADIO_BUTTON_ID:I

    move/from16 v31, v0

    move/from16 v0, v31

    invoke-virtual {v6, v0}, Landroid/widget/RadioButton;->setId(I)V

    .line 360
    new-instance v31, Landroid/widget/RadioGroup$LayoutParams;

    const/16 v32, -0x2

    const/16 v33, -0x2

    invoke-direct/range {v31 .. v33}, Landroid/widget/RadioGroup$LayoutParams;-><init>(II)V

    move-object/from16 v0, v31

    invoke-virtual {v6, v0}, Landroid/widget/RadioButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 362
    const/high16 v31, 0x41c80000    # 25.0f

    move-object/from16 v0, p0

    move/from16 v1, v31

    invoke-direct {v0, v1}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->fontSize(F)F

    move-result v31

    move/from16 v0, v31

    invoke-virtual {v6, v0}, Landroid/widget/RadioButton;->setTextSize(F)V

    .line 363
    move-object/from16 v0, p3

    invoke-virtual {v6, v0}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    .line 365
    move-object/from16 v0, v22

    invoke-virtual {v0, v6}, Landroid/widget/RadioGroup;->addView(Landroid/view/View;)V

    .line 367
    new-instance v13, Landroid/widget/RadioButton;

    move-object/from16 v0, p0

    invoke-direct {v13, v0}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    .line 368
    .local v13, "disagreementRBtn":Landroid/widget/RadioButton;
    move-object/from16 v0, p0

    iget v0, v0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->SMS_DISAGREEMENT_RADIO_BUTTON_ID:I

    move/from16 v31, v0

    move/from16 v0, v31

    invoke-virtual {v13, v0}, Landroid/widget/RadioButton;->setId(I)V

    .line 369
    new-instance v31, Landroid/widget/RadioGroup$LayoutParams;

    const/16 v32, -0x2

    const/16 v33, -0x2

    invoke-direct/range {v31 .. v33}, Landroid/widget/RadioGroup$LayoutParams;-><init>(II)V

    move-object/from16 v0, v31

    invoke-virtual {v13, v0}, Landroid/widget/RadioButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 371
    const/high16 v31, 0x41c80000    # 25.0f

    move-object/from16 v0, p0

    move/from16 v1, v31

    invoke-direct {v0, v1}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->fontSize(F)F

    move-result v31

    move/from16 v0, v31

    invoke-virtual {v13, v0}, Landroid/widget/RadioButton;->setTextSize(F)V

    .line 372
    move-object/from16 v0, p4

    invoke-virtual {v13, v0}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    .line 375
    move-object/from16 v0, v22

    invoke-virtual {v0, v13}, Landroid/widget/RadioGroup;->addView(Landroid/view/View;)V

    .line 377
    new-instance v31, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity$1;

    move-object/from16 v0, v31

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity$1;-><init>(Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;)V

    move-object/from16 v0, v22

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    .line 392
    move-object/from16 v0, p0

    iget v0, v0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->checkButtonCount:I

    move/from16 v31, v0

    add-int/lit8 v31, v31, 0x1

    move/from16 v0, v31

    move-object/from16 v1, p0

    iput v0, v1, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->checkButtonCount:I

    .line 451
    .end local v6    # "agreementRBtn":Landroid/widget/RadioButton;
    .end local v7    # "cbParams":Landroid/widget/LinearLayout$LayoutParams;
    .end local v13    # "disagreementRBtn":Landroid/widget/RadioButton;
    .end local v22    # "radioGroup":Landroid/widget/RadioGroup;
    :cond_0
    :goto_0
    if-eqz p5, :cond_1

    .line 453
    new-instance v11, Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 454
    .local v11, "detailLayout":Landroid/widget/LinearLayout;
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v31, -0x2

    const/16 v32, -0x2

    move/from16 v0, v31

    move/from16 v1, v32

    invoke-direct {v15, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 455
    .local v15, "lparams":Landroid/widget/LinearLayout$LayoutParams;
    invoke-virtual {v11, v15}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 457
    new-instance v16, Landroid/widget/TextView;

    move-object/from16 v0, v16

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 458
    .local v16, "markTV":Landroid/widget/TextView;
    move-object/from16 v0, p0

    iget v0, v0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->LINK_DETAIL_COLOR:I

    move/from16 v31, v0

    move-object/from16 v0, v16

    move/from16 v1, v31

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 459
    const-string v31, ">"

    move-object/from16 v0, v16

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 460
    const/high16 v31, 0x41c80000    # 25.0f

    move-object/from16 v0, p0

    move/from16 v1, v31

    invoke-direct {v0, v1}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->fontSize(F)F

    move-result v31

    move-object/from16 v0, v16

    move/from16 v1, v31

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 463
    new-instance v12, Landroid/widget/TextView;

    move-object/from16 v0, p0

    invoke-direct {v12, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 464
    .local v12, "detailTV":Landroid/widget/TextView;
    move-object/from16 v0, p0

    iget v0, v0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->LINK_DETAIL_COLOR:I

    move/from16 v31, v0

    move/from16 v0, v31

    invoke-virtual {v12, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 466
    new-instance v31, Ljava/lang/StringBuilder;

    const-string v32, "<u>"

    invoke-direct/range {v31 .. v32}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v31

    move-object/from16 v1, p5

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v31

    const-string v32, "</u>"

    invoke-virtual/range {v31 .. v32}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v31

    invoke-virtual/range {v31 .. v31}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v31

    invoke-static/range {v31 .. v31}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v31

    move-object/from16 v0, v31

    invoke-virtual {v12, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 467
    const/high16 v31, 0x41c80000    # 25.0f

    move-object/from16 v0, p0

    move/from16 v1, v31

    invoke-direct {v0, v1}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->fontSize(F)F

    move-result v31

    move/from16 v0, v31

    invoke-virtual {v12, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 469
    const/16 v31, 0x1

    move/from16 v0, v31

    invoke-virtual {v12, v0}, Landroid/widget/TextView;->setClickable(Z)V

    .line 470
    new-instance v31, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity$3;

    move-object/from16 v0, v31

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p7

    move-object/from16 v4, p6

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity$3;-><init>(Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v0, v31

    invoke-virtual {v12, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 477
    const/16 v31, 0x5

    move/from16 v0, v31

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 479
    move-object/from16 v0, v16

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 480
    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 482
    invoke-virtual {v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 486
    .end local v11    # "detailLayout":Landroid/widget/LinearLayout;
    .end local v12    # "detailTV":Landroid/widget/TextView;
    .end local v15    # "lparams":Landroid/widget/LinearLayout$LayoutParams;
    .end local v16    # "markTV":Landroid/widget/TextView;
    :cond_1
    return-object v14

    .line 395
    :cond_2
    if-eqz p3, :cond_0

    .line 397
    new-instance v10, Landroid/widget/LinearLayout;

    move-object/from16 v0, p0

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 398
    .local v10, "checkSubLayout":Landroid/widget/LinearLayout;
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v31, -0x2

    const/16 v32, -0x2

    const/high16 v33, 0x3f800000    # 1.0f

    move/from16 v0, v31

    move/from16 v1, v32

    move/from16 v2, v33

    invoke-direct {v7, v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 399
    .restart local v7    # "cbParams":Landroid/widget/LinearLayout$LayoutParams;
    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 400
    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 402
    new-instance v5, Landroid/widget/CheckBox;

    move-object/from16 v0, p0

    invoke-direct {v5, v0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 403
    .local v5, "agreementCheckBox":Landroid/widget/CheckBox;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->WRAP_PARAMS:Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v31, v0

    move-object/from16 v0, v31

    invoke-virtual {v5, v0}, Landroid/widget/CheckBox;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 404
    move-object/from16 v0, p3

    invoke-virtual {v5, v0}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 406
    const/high16 v31, 0x41c80000    # 25.0f

    move-object/from16 v0, p0

    move/from16 v1, v31

    invoke-direct {v0, v1}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->fontSize(F)F

    move-result v31

    move/from16 v0, v31

    invoke-virtual {v5, v0}, Landroid/widget/CheckBox;->setTextSize(F)V

    .line 409
    new-instance v31, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity$2;

    move-object/from16 v0, v31

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity$2;-><init>(Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;)V

    move-object/from16 v0, v31

    invoke-virtual {v5, v0}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 420
    invoke-virtual {v10, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 422
    move-object/from16 v0, p0

    iget v0, v0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->checkButtonCount:I

    move/from16 v31, v0

    add-int/lit8 v31, v31, 0x1

    move/from16 v0, v31

    move-object/from16 v1, p0

    iput v0, v1, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->checkButtonCount:I

    goto/16 :goto_0
.end method

.method private fontSize(F)F
    .locals 1
    .param p1, "size"    # F

    .prologue
    .line 211
    iget v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->fontDP:F

    div-float v0, p1, v0

    return v0
.end method

.method private loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 3
    .param p1, "filePath"    # Ljava/lang/String;

    .prologue
    .line 513
    const/4 v0, 0x0

    .line 515
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    :try_start_0
    invoke-virtual {p0}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    invoke-static {v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 523
    :goto_0
    return-object v0

    .line 516
    :catch_0
    move-exception v1

    .line 518
    .local v1, "e1":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .line 519
    if-eqz v0, :cond_0

    .line 520
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 521
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private loadBitmaps()V
    .locals 1

    .prologue
    .line 504
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->logoBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    .line 505
    const-string v0, "common/ActiveUserImage/activeuser_logo.png"

    invoke-direct {p0, v0}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->logoBitmap:Landroid/graphics/Bitmap;

    .line 506
    :cond_0
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->buttonBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_1

    .line 507
    const-string v0, "common/ActiveUserImage/activeuser_confirm_button.png"

    invoke-direct {p0, v0}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->buttonBitmap:Landroid/graphics/Bitmap;

    .line 508
    :cond_1
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->closeBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_2

    .line 509
    const-string v0, "common/ActiveUserImage/activeuser_close_button.png"

    invoke-direct {p0, v0}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->closeBitmap:Landroid/graphics/Bitmap;

    .line 510
    :cond_2
    return-void
.end method

.method private showDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "url"    # Ljava/lang/String;
    .param p3, "btnStr"    # Ljava/lang/String;

    .prologue
    .line 611
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->dialog:Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->dialog:Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;

    invoke-virtual {v0}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 618
    :goto_0
    return-void

    .line 613
    :cond_0
    new-instance v0, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;

    invoke-direct {v0, p0}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->dialog:Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;

    .line 614
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->dialog:Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;

    invoke-virtual {v0, p1}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 615
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->dialog:Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;

    invoke-virtual {v0, p2}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->setUrl(Ljava/lang/String;)V

    .line 616
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->dialog:Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;

    iget-object v1, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->logoBitmap:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->closeBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1, v2}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->setBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V

    .line 617
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->dialog:Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;

    invoke-virtual {v0}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->show()V

    goto :goto_0
.end method


# virtual methods
.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1
    .param p1, "paramConfiguration"    # Landroid/content/res/Configuration;

    .prologue
    .line 622
    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 623
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->dialog:Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;

    if-eqz v0, :cond_0

    .line 624
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->dialog:Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;

    invoke-virtual {v0}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->dismiss()V

    .line 626
    :cond_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 6
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/16 v5, 0x1f4

    const/high16 v4, 0x3fc00000    # 1.5f

    .line 176
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 180
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 181
    .local v0, "displayMetrics":Landroid/util/DisplayMetrics;
    invoke-virtual {p0}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v3

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 183
    iget v1, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 184
    .local v1, "height":I
    iget v2, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 186
    .local v2, "width":I
    iget v3, v0, Landroid/util/DisplayMetrics;->density:F

    iput v3, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->DP:F

    .line 187
    iget v3, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->DP:F

    iput v3, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->fontDP:F

    .line 189
    if-ge v1, v5, :cond_1

    if-ge v2, v5, :cond_1

    .line 190
    const v3, 0x3fd9999a    # 1.7f

    iput v3, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->fontDP:F

    .line 200
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->setAllText()V

    .line 202
    iget-object v3, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->toastErrMsg:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-static {p0, v3, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    iput-object v3, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->toast:Landroid/widget/Toast;

    .line 204
    invoke-virtual {p0}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    const-string v4, "uitype"

    const/4 v5, -0x1

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    iput v3, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->uiType:I

    .line 206
    const/4 v3, 0x4

    invoke-virtual {p0, v3}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->setRequestedOrientation(I)V

    .line 207
    iget v3, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->uiType:I

    invoke-direct {p0, v3}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->createUI(I)Landroid/view/ViewGroup;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->setContentView(Landroid/view/View;)V

    .line 208
    return-void

    .line 192
    :cond_1
    iget v3, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->fontDP:F

    cmpl-float v3, v3, v4

    if-lez v3, :cond_0

    .line 193
    iput v4, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->fontDP:F

    goto :goto_0
.end method

.method public onDestroy()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 590
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 592
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->logoBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 593
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->logoBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 594
    :cond_0
    iput-object v1, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->logoBitmap:Landroid/graphics/Bitmap;

    .line 596
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->buttonBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    .line 597
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->buttonBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 598
    :cond_1
    iput-object v1, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->buttonBitmap:Landroid/graphics/Bitmap;

    .line 600
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->closeBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    .line 601
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->closeBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 602
    :cond_2
    iput-object v1, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->closeBitmap:Landroid/graphics/Bitmap;

    .line 604
    iget-boolean v0, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->destroyParentActivity:Z

    if-eqz v0, :cond_3

    .line 605
    invoke-static {}, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->getInstance()Lcom/com2us/module/activeuser/useragree/UserAgreeManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    .line 607
    :cond_3
    return-void
.end method

.method public setAllText()V
    .locals 5

    .prologue
    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 159
    invoke-static {}, Lcom/com2us/module/activeuser/useragree/TermsManager;->getInstance()Lcom/com2us/module/activeuser/useragree/TermsManager;

    move-result-object v0

    .line 161
    .local v0, "tm":Lcom/com2us/module/activeuser/useragree/TermsManager;
    invoke-virtual {v0}, Lcom/com2us/module/activeuser/useragree/TermsManager;->getData()[[Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, v2

    aget-object v1, v1, v2

    iput-object v1, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->gameTitle:Ljava/lang/String;

    .line 162
    invoke-virtual {v0}, Lcom/com2us/module/activeuser/useragree/TermsManager;->getData()[[Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, v2

    aget-object v1, v1, v3

    iput-object v1, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->gameMessage:Ljava/lang/String;

    .line 163
    invoke-virtual {v0}, Lcom/com2us/module/activeuser/useragree/TermsManager;->getData()[[Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, v3

    aget-object v1, v1, v2

    iput-object v1, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->privacyTitle:Ljava/lang/String;

    .line 164
    invoke-virtual {v0}, Lcom/com2us/module/activeuser/useragree/TermsManager;->getData()[[Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, v3

    aget-object v1, v1, v3

    iput-object v1, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->privacyMessage:Ljava/lang/String;

    .line 165
    invoke-virtual {v0}, Lcom/com2us/module/activeuser/useragree/TermsManager;->getData()[[Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, v4

    aget-object v1, v1, v2

    iput-object v1, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->smsTitle:Ljava/lang/String;

    .line 166
    invoke-virtual {v0}, Lcom/com2us/module/activeuser/useragree/TermsManager;->getData()[[Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, v4

    aget-object v1, v1, v3

    iput-object v1, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->smsMessage:Ljava/lang/String;

    .line 167
    invoke-virtual {v0}, Lcom/com2us/module/activeuser/useragree/TermsManager;->getDetailText()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->detailText:Ljava/lang/String;

    .line 168
    invoke-virtual {v0}, Lcom/com2us/module/activeuser/useragree/TermsManager;->getErrmsg()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->toastErrMsg:Ljava/lang/String;

    .line 169
    invoke-virtual {v0}, Lcom/com2us/module/activeuser/useragree/TermsManager;->getAgreementText()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->agreementText:Ljava/lang/String;

    .line 170
    invoke-virtual {v0}, Lcom/com2us/module/activeuser/useragree/TermsManager;->getDisagreementText()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->disagreementText:Ljava/lang/String;

    .line 171
    invoke-virtual {v0}, Lcom/com2us/module/activeuser/useragree/TermsManager;->getConfirmText()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/com2us/module/activeuser/useragree/AgreementUIActivity;->confirmText:Ljava/lang/String;

    .line 172
    return-void
.end method
