.class public Lcom/com2us/arm/CArmCreator;
.super Ljava/lang/Object;
.source "CArmCreator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/arm/CArmCreator$EArmType;,
        Lcom/com2us/arm/CArmCreator$IArmCallback;
    }
.end annotation


# static fields
.field private static synthetic $SWITCH_TABLE$com$com2us$arm$CArmCreator$EArmType:[I


# instance fields
.field private mArm:Lcom/com2us/arm/CArmBase;


# direct methods
.method static synthetic $SWITCH_TABLE$com$com2us$arm$CArmCreator$EArmType()[I
    .locals 3

    .prologue
    .line 5
    sget-object v0, Lcom/com2us/arm/CArmCreator;->$SWITCH_TABLE$com$com2us$arm$CArmCreator$EArmType:[I

    if-eqz v0, :cond_0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {}, Lcom/com2us/arm/CArmCreator$EArmType;->values()[Lcom/com2us/arm/CArmCreator$EArmType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_0
    sget-object v1, Lcom/com2us/arm/CArmCreator$EArmType;->Google:Lcom/com2us/arm/CArmCreator$EArmType;

    invoke-virtual {v1}, Lcom/com2us/arm/CArmCreator$EArmType;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_3

    :goto_1
    :try_start_1
    sget-object v1, Lcom/com2us/arm/CArmCreator$EArmType;->KT:Lcom/com2us/arm/CArmCreator$EArmType;

    invoke-virtual {v1}, Lcom/com2us/arm/CArmCreator$EArmType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_2

    :goto_2
    :try_start_2
    sget-object v1, Lcom/com2us/arm/CArmCreator$EArmType;->LGU:Lcom/com2us/arm/CArmCreator$EArmType;

    invoke-virtual {v1}, Lcom/com2us/arm/CArmCreator$EArmType;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_1

    :goto_3
    :try_start_3
    sget-object v1, Lcom/com2us/arm/CArmCreator$EArmType;->SKT:Lcom/com2us/arm/CArmCreator$EArmType;

    invoke-virtual {v1}, Lcom/com2us/arm/CArmCreator$EArmType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_0

    :goto_4
    sput-object v0, Lcom/com2us/arm/CArmCreator;->$SWITCH_TABLE$com$com2us$arm$CArmCreator$EArmType:[I

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_4

    :catch_1
    move-exception v1

    goto :goto_3

    :catch_2
    move-exception v1

    goto :goto_2

    :catch_3
    move-exception v1

    goto :goto_1
.end method

.method public constructor <init>(Landroid/app/Activity;Lcom/com2us/arm/CArmCreator$IArmCallback;Ljava/lang/String;I)V
    .locals 1
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "armCallback"    # Lcom/com2us/arm/CArmCreator$IArmCallback;
    .param p3, "armId"    # Ljava/lang/String;
    .param p4, "armType"    # I

    .prologue
    .line 19
    invoke-static {}, Lcom/com2us/arm/CArmCreator$EArmType;->values()[Lcom/com2us/arm/CArmCreator$EArmType;

    move-result-object v0

    aget-object v0, v0, p4

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/com2us/arm/CArmCreator;-><init>(Landroid/app/Activity;Lcom/com2us/arm/CArmCreator$IArmCallback;Ljava/lang/String;Lcom/com2us/arm/CArmCreator$EArmType;)V

    .line 20
    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Lcom/com2us/arm/CArmCreator$IArmCallback;Ljava/lang/String;Lcom/com2us/arm/CArmCreator$EArmType;)V
    .locals 2
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "armCallback"    # Lcom/com2us/arm/CArmCreator$IArmCallback;
    .param p3, "armId"    # Ljava/lang/String;
    .param p4, "armType"    # Lcom/com2us/arm/CArmCreator$EArmType;

    .prologue
    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/com2us/arm/CArmCreator;->mArm:Lcom/com2us/arm/CArmBase;

    .line 24
    invoke-static {}, Lcom/com2us/arm/CArmCreator;->$SWITCH_TABLE$com$com2us$arm$CArmCreator$EArmType()[I

    move-result-object v0

    invoke-virtual {p4}, Lcom/com2us/arm/CArmCreator$EArmType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 39
    :goto_0
    return-void

    .line 27
    :pswitch_0
    new-instance v0, Lcom/com2us/arm/CArmSKT;

    invoke-direct {v0, p1, p2, p3}, Lcom/com2us/arm/CArmSKT;-><init>(Landroid/app/Activity;Lcom/com2us/arm/CArmCreator$IArmCallback;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/com2us/arm/CArmCreator;->mArm:Lcom/com2us/arm/CArmBase;

    goto :goto_0

    .line 30
    :pswitch_1
    new-instance v0, Lcom/com2us/arm/CArmKT;

    invoke-direct {v0, p1, p2}, Lcom/com2us/arm/CArmKT;-><init>(Landroid/app/Activity;Lcom/com2us/arm/CArmCreator$IArmCallback;)V

    iput-object v0, p0, Lcom/com2us/arm/CArmCreator;->mArm:Lcom/com2us/arm/CArmBase;

    goto :goto_0

    .line 33
    :pswitch_2
    new-instance v0, Lcom/com2us/arm/CArmLGU;

    invoke-direct {v0, p1, p2, p3}, Lcom/com2us/arm/CArmLGU;-><init>(Landroid/app/Activity;Lcom/com2us/arm/CArmCreator$IArmCallback;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/com2us/arm/CArmCreator;->mArm:Lcom/com2us/arm/CArmBase;

    goto :goto_0

    .line 36
    :pswitch_3
    new-instance v0, Lcom/com2us/arm/CLvlGoogle;

    invoke-direct {v0, p1, p2, p3}, Lcom/com2us/arm/CLvlGoogle;-><init>(Landroid/app/Activity;Lcom/com2us/arm/CArmCreator$IArmCallback;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/com2us/arm/CArmCreator;->mArm:Lcom/com2us/arm/CArmBase;

    goto :goto_0

    .line 24
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method


# virtual methods
.method public excute()V
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lcom/com2us/arm/CArmCreator;->mArm:Lcom/com2us/arm/CArmBase;

    invoke-virtual {v0}, Lcom/com2us/arm/CArmBase;->excute()V

    .line 49
    return-void
.end method

.method public getVersion()I
    .locals 1

    .prologue
    .line 43
    iget-object v0, p0, Lcom/com2us/arm/CArmCreator;->mArm:Lcom/com2us/arm/CArmBase;

    invoke-virtual {v0}, Lcom/com2us/arm/CArmBase;->getVersion()I

    move-result v0

    return v0
.end method

.method public release()V
    .locals 1

    .prologue
    .line 53
    iget-object v0, p0, Lcom/com2us/arm/CArmCreator;->mArm:Lcom/com2us/arm/CArmBase;

    invoke-virtual {v0}, Lcom/com2us/arm/CArmBase;->release()V

    .line 54
    return-void
.end method
