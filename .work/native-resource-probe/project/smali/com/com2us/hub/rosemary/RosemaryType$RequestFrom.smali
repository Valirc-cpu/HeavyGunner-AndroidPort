.class public final enum Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/rosemary/RosemaryType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RequestFrom"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum AddressBook:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

.field public static final enum Facebook:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

.field public static final enum GameRequest:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

.field public static final enum Google:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

.field public static final enum HubDefault:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

.field public static final enum HubRelationship:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

.field public static final enum HubSearch:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

.field public static final enum Invite:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

.field public static final enum Twitter:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

.field private static final synthetic a:[Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;


# instance fields
.field private final a:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    const/4 v8, 0x4

    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    const-string v1, "HubDefault"

    const-string v2, ""

    invoke-direct {v0, v1, v4, v2}, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;->HubDefault:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    const-string v1, "HubSearch"

    const-string v2, "hubsearch"

    invoke-direct {v0, v1, v5, v2}, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;->HubSearch:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    const-string v1, "HubRelationship"

    const-string v2, "hubrelationship"

    invoke-direct {v0, v1, v6, v2}, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;->HubRelationship:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    const-string v1, "Facebook"

    const-string v2, "facebook"

    invoke-direct {v0, v1, v7, v2}, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;->Facebook:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    const-string v1, "Twitter"

    const-string v2, "twitter"

    invoke-direct {v0, v1, v8, v2}, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;->Twitter:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    const-string v1, "AddressBook"

    const/4 v2, 0x5

    const-string v3, "addressbook"

    invoke-direct {v0, v1, v2, v3}, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;->AddressBook:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    const-string v1, "Google"

    const/4 v2, 0x6

    const-string v3, "google"

    invoke-direct {v0, v1, v2, v3}, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;->Google:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    const-string v1, "Invite"

    const/4 v2, 0x7

    const-string v3, "invite"

    invoke-direct {v0, v1, v2, v3}, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;->Invite:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    const-string v1, "GameRequest"

    const/16 v2, 0x8

    const-string v3, "gamerequest"

    invoke-direct {v0, v1, v2, v3}, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;->GameRequest:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    const/16 v0, 0x9

    new-array v0, v0, [Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    sget-object v1, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;->HubDefault:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    aput-object v1, v0, v4

    sget-object v1, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;->HubSearch:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    aput-object v1, v0, v5

    sget-object v1, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;->HubRelationship:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    aput-object v1, v0, v6

    sget-object v1, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;->Facebook:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    aput-object v1, v0, v7

    sget-object v1, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;->Twitter:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    aput-object v1, v0, v8

    const/4 v1, 0x5

    sget-object v2, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;->AddressBook:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;->Google:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;->Invite:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    sget-object v2, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;->GameRequest:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    aput-object v2, v0, v1

    sput-object v0, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;->a:[Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;->a:Ljava/lang/String;

    return-void
.end method

.method public static getEnum(Ljava/lang/String;)Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;
    .locals 5

    invoke-static {}, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;->values()[Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    move-result-object v2

    array-length v3, v2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-lt v1, v3, :cond_1

    sget-object v0, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;->HubDefault:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    :cond_0
    return-object v0

    :cond_1
    aget-object v0, v2, v1

    invoke-virtual {v0}, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;->getCode()Ljava/lang/String;

    move-result-object v4

    if-eq v4, p0, :cond_0

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;
    .locals 1

    const-class v0, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    return-object v0
.end method

.method public static values()[Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;
    .locals 4

    const/4 v3, 0x0

    sget-object v0, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;->a:[Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    array-length v1, v0

    new-array v2, v1, [Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public getCode()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;->a:Ljava/lang/String;

    return-object v0
.end method
