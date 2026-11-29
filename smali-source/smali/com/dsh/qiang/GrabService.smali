.class public Lcom/dsh/qiang/GrabService;
.super Landroid/accessibilityservice/AccessibilityService;
.source "GrabService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/dsh/qiang/GrabService$Cand;
    }
.end annotation


# static fields
.field public static volatile INSTANCE:Lcom/dsh/qiang/GrabService; = null

.field public static final LOGS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final MONEY:Ljava/util/regex/Pattern;

.field public static final ORDERS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final WECHAT:Ljava/lang/String; = "com.tencent.mm"

.field public static volatile count:I

.field public static volatile lastAction:Ljava/lang/String;

.field public static volatile pendingData:Landroid/content/Intent;

.field public static volatile pendingResultCode:I

.field public static volatile skipped:I


# instance fields
.field private final blindTask:Ljava/lang/Runnable;

.field private capH:I

.field private final capTask:Ljava/lang/Runnable;

.field private capW:I

.field private volatile capturing:Z

.field private confirmUntil:J

.field private volatile curActivity:Ljava/lang/String;

.field private lastAutoDump:J

.field private lastCapTry:J

.field private lastEmptyLog:J

.field private lastInWx:Z

.field private volatile lastMpTime:J

.field private lastPublicLog:J

.field private lastRefreshDone:J

.field private lastScan:J

.field private lastSkipLog:J

.field private mp:Landroid/media/projection/MediaProjection;

.field private mpm:Landroid/media/projection/MediaProjectionManager;

.field private reader:Landroid/media/ImageReader;

.field private final recentKeys:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final refreshTask:Ljava/lang/Runnable;

.field private volatile refreshing:Z

.field private final ui:Landroid/os/Handler;

.field private vd:Landroid/hardware/display/VirtualDisplay;

.field private verifyAt:J

.field private verifyText:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 33
    const/4 v0, 0x0

    sput v0, Lcom/dsh/qiang/GrabService;->count:I

    .line 34
    sput v0, Lcom/dsh/qiang/GrabService;->skipped:I

    .line 35
    const-string v0, "-"

    sput-object v0, Lcom/dsh/qiang/GrabService;->lastAction:Ljava/lang/String;

    .line 37
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/dsh/qiang/GrabService;->LOGS:Ljava/util/List;

    .line 38
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/dsh/qiang/GrabService;->ORDERS:Ljava/util/List;

    .line 41
    const-string v0, "[\u00a5\uffe5]\\s*(\\d+(?:\\.\\d+)?)|(\\d+(?:\\.\\d+)?)\\s*\u5143"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/dsh/qiang/GrabService;->MONEY:Ljava/util/regex/Pattern;

    .line 78
    const/4 v0, -0x1

    sput v0, Lcom/dsh/qiang/GrabService;->pendingResultCode:I

    .line 79
    const/4 v0, 0x0

    sput-object v0, Lcom/dsh/qiang/GrabService;->pendingData:Landroid/content/Intent;

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .line 30
    invoke-direct {p0}, Landroid/accessibilityservice/AccessibilityService;-><init>()V

    .line 43
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/dsh/qiang/GrabService;->ui:Landroid/os/Handler;

    .line 44
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/dsh/qiang/GrabService;->recentKeys:Ljava/util/LinkedList;

    .line 45
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/dsh/qiang/GrabService;->lastScan:J

    .line 46
    iput-wide v0, p0, Lcom/dsh/qiang/GrabService;->lastRefreshDone:J

    .line 47
    iput-wide v0, p0, Lcom/dsh/qiang/GrabService;->lastEmptyLog:J

    .line 48
    iput-wide v0, p0, Lcom/dsh/qiang/GrabService;->lastPublicLog:J

    .line 49
    iput-wide v0, p0, Lcom/dsh/qiang/GrabService;->lastAutoDump:J

    .line 50
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/dsh/qiang/GrabService;->lastInWx:Z

    .line 51
    const-string v3, ""

    iput-object v3, p0, Lcom/dsh/qiang/GrabService;->curActivity:Ljava/lang/String;

    .line 52
    iput-wide v0, p0, Lcom/dsh/qiang/GrabService;->lastMpTime:J

    .line 53
    iput-wide v0, p0, Lcom/dsh/qiang/GrabService;->lastSkipLog:J

    .line 54
    iput-wide v0, p0, Lcom/dsh/qiang/GrabService;->confirmUntil:J

    .line 55
    iput-wide v0, p0, Lcom/dsh/qiang/GrabService;->verifyAt:J

    .line 56
    iput-object v3, p0, Lcom/dsh/qiang/GrabService;->verifyText:Ljava/lang/String;

    .line 57
    iput-boolean v2, p0, Lcom/dsh/qiang/GrabService;->refreshing:Z

    .line 74
    iput-boolean v2, p0, Lcom/dsh/qiang/GrabService;->capturing:Z

    .line 75
    iput v2, p0, Lcom/dsh/qiang/GrabService;->capW:I

    iput v2, p0, Lcom/dsh/qiang/GrabService;->capH:I

    .line 76
    iput-wide v0, p0, Lcom/dsh/qiang/GrabService;->lastCapTry:J

    .line 277
    new-instance v0, Lcom/dsh/qiang/GrabService$1;

    invoke-direct {v0, p0}, Lcom/dsh/qiang/GrabService$1;-><init>(Lcom/dsh/qiang/GrabService;)V

    iput-object v0, p0, Lcom/dsh/qiang/GrabService;->capTask:Ljava/lang/Runnable;

    .line 320
    new-instance v0, Lcom/dsh/qiang/GrabService$2;

    invoke-direct {v0, p0}, Lcom/dsh/qiang/GrabService$2;-><init>(Lcom/dsh/qiang/GrabService;)V

    iput-object v0, p0, Lcom/dsh/qiang/GrabService;->blindTask:Ljava/lang/Runnable;

    .line 354
    new-instance v0, Lcom/dsh/qiang/GrabService$3;

    invoke-direct {v0, p0}, Lcom/dsh/qiang/GrabService$3;-><init>(Lcom/dsh/qiang/GrabService;)V

    iput-object v0, p0, Lcom/dsh/qiang/GrabService;->refreshTask:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/dsh/qiang/GrabService;)Z
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->inMiniProgram()Z

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lcom/dsh/qiang/GrabService;)Z
    .locals 0

    .line 30
    iget-boolean p0, p0, Lcom/dsh/qiang/GrabService;->lastInWx:Z

    return p0
.end method

.method static synthetic access$1000(Lcom/dsh/qiang/GrabService;)Landroid/os/Handler;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/dsh/qiang/GrabService;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$102(Lcom/dsh/qiang/GrabService;Z)Z
    .locals 0

    .line 30
    iput-boolean p1, p0, Lcom/dsh/qiang/GrabService;->lastInWx:Z

    return p1
.end method

.method static synthetic access$1100(Lcom/dsh/qiang/GrabService;II)Z
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2}, Lcom/dsh/qiang/GrabService;->tap(II)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1200(Lcom/dsh/qiang/GrabService;Ljava/lang/String;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Lcom/dsh/qiang/GrabService;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1300(Lcom/dsh/qiang/GrabService;)J
    .locals 2

    .line 30
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->refreshInterval()J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic access$1400(Lcom/dsh/qiang/GrabService;)J
    .locals 2

    .line 30
    iget-wide v0, p0, Lcom/dsh/qiang/GrabService;->lastRefreshDone:J

    return-wide v0
.end method

.method static synthetic access$1500(Lcom/dsh/qiang/GrabService;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->pullToRefresh()V

    return-void
.end method

.method static synthetic access$1702(Lcom/dsh/qiang/GrabService;Z)Z
    .locals 0

    .line 30
    iput-boolean p1, p0, Lcom/dsh/qiang/GrabService;->refreshing:Z

    return p1
.end method

.method static synthetic access$200(Lcom/dsh/qiang/GrabService;)Ljava/lang/String;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/dsh/qiang/GrabService;->curActivity:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$300(Lcom/dsh/qiang/GrabService;)Landroid/content/SharedPreferences;
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->prefs()Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Lcom/dsh/qiang/GrabService;)Z
    .locals 0

    .line 30
    iget-boolean p0, p0, Lcom/dsh/qiang/GrabService;->capturing:Z

    return p0
.end method

.method static synthetic access$500(Lcom/dsh/qiang/GrabService;)I
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->limit()I

    move-result p0

    return p0
.end method

.method static synthetic access$600(Lcom/dsh/qiang/GrabService;)Z
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->inTimeWindow()Z

    move-result p0

    return p0
.end method

.method static synthetic access$700(Lcom/dsh/qiang/GrabService;)Z
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->captureAndClick()Z

    move-result p0

    return p0
.end method

.method static synthetic access$800(Lcom/dsh/qiang/GrabService;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->alert()V

    return-void
.end method

.method static synthetic access$900(Lcom/dsh/qiang/GrabService;Z)V
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Lcom/dsh/qiang/GrabService;->setOn(Z)V

    return-void
.end method

.method private addWords(Ljava/util/List;Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 890
    if-nez p2, :cond_0

    return-void

    .line 891
    :cond_0
    const-string v0, "[,\uff0c\u3001;\uff1b\\s]+"

    invoke-virtual {p2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    array-length v0, p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p2, v1

    .line 892
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 893
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_1

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 891
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 895
    :cond_2
    return-void
.end method

.method private alert()V
    .locals 4

    .line 1044
    :try_start_0
    const-string v0, "vibrator"

    invoke-virtual {p0, v0}, Lcom/dsh/qiang/GrabService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Vibrator;

    .line 1045
    if-eqz v0, :cond_0

    .line 1046
    nop

    .line 1047
    const-wide/16 v1, 0xfa

    const/4 v3, -0x1

    invoke-static {v1, v2, v3}, Landroid/os/VibrationEffect;->createOneShot(JI)Landroid/os/VibrationEffect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1054
    :cond_0
    goto :goto_0

    .line 1053
    :catchall_0
    move-exception v0

    .line 1056
    :goto_0
    :try_start_1
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "sound_on"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1057
    nop

    .line 1058
    const/4 v0, 0x2

    invoke-static {v0}, Landroid/media/RingtoneManager;->getDefaultUri(I)Landroid/net/Uri;

    move-result-object v0

    .line 1057
    invoke-static {p0, v0}, Landroid/media/RingtoneManager;->getRingtone(Landroid/content/Context;Landroid/net/Uri;)Landroid/media/Ringtone;

    move-result-object v0

    .line 1060
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/media/Ringtone;->play()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1063
    :cond_1
    goto :goto_1

    .line 1062
    :catchall_1
    move-exception v0

    .line 1064
    :goto_1
    return-void
.end method

.method private applyServiceInfo()V
    .locals 3

    .line 389
    :try_start_0
    invoke-virtual {p0}, Lcom/dsh/qiang/GrabService;->getServiceInfo()Landroid/accessibilityservice/AccessibilityServiceInfo;

    move-result-object v0

    .line 390
    if-nez v0, :cond_0

    new-instance v0, Landroid/accessibilityservice/AccessibilityServiceInfo;

    invoke-direct {v0}, Landroid/accessibilityservice/AccessibilityServiceInfo;-><init>()V

    .line 391
    :cond_0
    const/16 v1, 0x1821

    iput v1, v0, Landroid/accessibilityservice/AccessibilityServiceInfo;->eventTypes:I

    .line 395
    const/16 v1, 0x10

    iput v1, v0, Landroid/accessibilityservice/AccessibilityServiceInfo;->feedbackType:I

    .line 396
    const/16 v1, 0x52

    iput v1, v0, Landroid/accessibilityservice/AccessibilityServiceInfo;->flags:I

    .line 399
    const-wide/16 v1, 0x32

    iput-wide v1, v0, Landroid/accessibilityservice/AccessibilityServiceInfo;->notificationTimeout:J

    .line 400
    invoke-virtual {p0, v0}, Lcom/dsh/qiang/GrabService;->setServiceInfo(Landroid/accessibilityservice/AccessibilityServiceInfo;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 402
    goto :goto_0

    .line 401
    :catchall_0
    move-exception v0

    .line 403
    :goto_0
    return-void
.end method

.method private autoDump(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .locals 14

    .line 578
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 579
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v1

    .line 580
    const-string v2, "\u81ea\u52a8\u6293\u53d6 \u754c\u9762="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-nez v1, :cond_0

    const-string v1, "?"

    goto :goto_0

    :cond_0
    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 581
    invoke-virtual {p0}, Lcom/dsh/qiang/GrabService;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 582
    const-string v3, "\u5c4f\u5e55="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0x78

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\n\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 584
    const-string v1, "=== \u6240\u6709\u53ef\u70b9\u51fb\u533a\u57df ===\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 585
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    .line 586
    invoke-virtual {v1, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 587
    const/4 v3, 0x0

    move v5, v3

    move v6, v5

    move v7, v6

    .line 588
    :goto_1
    invoke-virtual {v1}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_7

    const/16 v8, 0x384

    if-ge v5, v8, :cond_7

    .line 589
    add-int/lit8 v5, v5, 0x1

    .line 590
    invoke-virtual {v1}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 591
    if-nez v8, :cond_1

    goto :goto_1

    .line 592
    :cond_1
    invoke-direct {p0, v8}, Lcom/dsh/qiang/GrabService;->textOf(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v9

    .line 593
    if-eqz v9, :cond_2

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-lez v10, :cond_2

    add-int/lit8 v7, v7, 0x1

    .line 594
    :cond_2
    invoke-virtual {v8}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v10

    if-eqz v10, :cond_4

    .line 595
    invoke-direct {p0, v8}, Lcom/dsh/qiang/GrabService;->bounds(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/graphics/Rect;

    move-result-object v10

    .line 596
    add-int/lit8 v6, v6, 0x1

    .line 597
    const-string v11, "\u53ef\u70b9 #"

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "  ["

    .line 598
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget v12, v10, Landroid/graphics/Rect;->left:I

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const/16 v12, 0x2c

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v11

    iget v12, v10, Landroid/graphics/Rect;->top:I

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    .line 599
    const/16 v12, 0x20

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v11

    iget v12, v10, Landroid/graphics/Rect;->right:I

    iget v13, v10, Landroid/graphics/Rect;->left:I

    sub-int/2addr v12, v13

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v11

    iget v12, v10, Landroid/graphics/Rect;->bottom:I

    iget v10, v10, Landroid/graphics/Rect;->top:I

    sub-int/2addr v12, v10

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const/16 v11, 0x5d

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "  "

    .line 600
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v8}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object v10

    .line 601
    if-eqz v9, :cond_3

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "  text=\""

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, "\""

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_2

    :cond_3
    const-string v9, "  (\u65e0\u6587\u5b57)"

    :goto_2
    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 602
    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 604
    :cond_4
    invoke-virtual {v8}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v9

    .line 605
    move v10, v3

    :goto_3
    if-ge v10, v9, :cond_6

    .line 606
    invoke-virtual {v8, v10}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v11

    .line 607
    if-eqz v11, :cond_5

    invoke-virtual {v1, v11}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 605
    :cond_5
    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    .line 609
    :cond_6
    goto/16 :goto_1

    .line 610
    :cond_7
    const-string v1, "\n\u53ef\u70b9\u5171 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u4e2a\uff0c\u6709\u6587\u5b57\u8282\u70b9 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u4e2a\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 611
    const-string v1, "\n=== \u63a7\u4ef6\u6811 ===\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 612
    invoke-direct {p0, p1, v3, v0}, Lcom/dsh/qiang/GrabService;->dumpNode(Landroid/view/accessibility/AccessibilityNodeInfo;ILjava/lang/StringBuilder;)V

    .line 613
    const-string p1, "auto_wechat"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u81ea\u52a8\u8bb0\u5f55"

    invoke-direct {p0, p1, v0, v1}, Lcom/dsh/qiang/GrabService;->saveTxt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 615
    goto :goto_4

    .line 614
    :catchall_0
    move-exception p1

    .line 616
    :goto_4
    return-void
.end method

.method private bounds(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/graphics/Rect;
    .locals 1

    .line 1016
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 1017
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 1018
    return-object v0
.end method

.method private captureAndClick()Z
    .locals 21

    .line 158
    move-object/from16 v1, p0

    const-string v0, ","

    iget-boolean v2, v1, Lcom/dsh/qiang/GrabService;->capturing:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_13

    iget-object v2, v1, Lcom/dsh/qiang/GrabService;->reader:Landroid/media/ImageReader;

    if-nez v2, :cond_0

    move v2, v3

    goto/16 :goto_b

    .line 159
    :cond_0
    nop

    .line 161
    :try_start_0
    invoke-virtual {v2}, Landroid/media/ImageReader;->acquireLatestImage()Landroid/media/Image;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    .line 162
    if-nez v2, :cond_2

    .line 210
    if-eqz v2, :cond_1

    :try_start_1
    invoke-virtual {v2}, Landroid/media/Image;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 162
    :cond_1
    :goto_0
    return v3

    .line 163
    :cond_2
    :try_start_2
    invoke-virtual {v2}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v4

    aget-object v4, v4, v3

    .line 164
    invoke-virtual {v4}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v5

    .line 165
    invoke-virtual {v4}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v6

    .line 166
    invoke-virtual {v4}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v4

    .line 167
    invoke-virtual {v2}, Landroid/media/Image;->getWidth()I

    move-result v7

    iget v8, v1, Lcom/dsh/qiang/GrabService;->capW:I

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 168
    invoke-virtual {v2}, Landroid/media/Image;->getHeight()I

    move-result v8

    iget v9, v1, Lcom/dsh/qiang/GrabService;->capH:I

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 171
    nop

    .line 172
    div-int/lit8 v9, v7, 0x2

    .line 173
    nop

    .line 174
    nop

    .line 175
    const/4 v10, -0x1

    const v11, 0x7fffffff

    move v14, v3

    move v15, v14

    move v12, v11

    move v13, v12

    move v11, v10

    :goto_1
    if-ge v14, v8, :cond_9

    .line 176
    mul-int v16, v14, v6

    .line 177
    move v3, v9

    :goto_2
    if-ge v3, v7, :cond_8

    .line 178
    mul-int v17, v3, v4

    move/from16 v18, v4

    add-int v4, v16, v17

    .line 179
    move/from16 v17, v6

    add-int/lit8 v6, v4, 0x3

    move/from16 v19, v7

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v7

    if-lt v6, v7, :cond_3

    move-object/from16 v20, v5

    goto :goto_3

    .line 180
    :cond_3
    invoke-virtual {v5, v4}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v6

    and-int/lit16 v6, v6, 0xff

    .line 181
    add-int/lit8 v7, v4, 0x1

    invoke-virtual {v5, v7}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v7

    and-int/lit16 v7, v7, 0xff

    .line 182
    add-int/lit8 v4, v4, 0x2

    invoke-virtual {v5, v4}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    and-int/lit16 v4, v4, 0xff

    .line 183
    move-object/from16 v20, v5

    const/16 v5, 0xc8

    if-le v4, v5, :cond_7

    const/16 v4, 0x5f

    if-le v7, v4, :cond_7

    const/16 v5, 0xa5

    if-ge v7, v5, :cond_7

    const/16 v5, 0x1e

    if-le v6, v5, :cond_7

    if-ge v6, v4, :cond_7

    .line 184
    add-int/lit8 v15, v15, 0x1

    .line 185
    if-ge v3, v12, :cond_4

    move v12, v3

    .line 186
    :cond_4
    if-le v3, v10, :cond_5

    move v10, v3

    .line 187
    :cond_5
    if-ge v14, v13, :cond_6

    move v13, v14

    .line 188
    :cond_6
    if-le v14, v11, :cond_7

    move v11, v14

    .line 177
    :cond_7
    :goto_3
    add-int/lit8 v3, v3, 0x4

    move/from16 v6, v17

    move/from16 v4, v18

    move/from16 v7, v19

    move-object/from16 v5, v20

    goto :goto_2

    .line 175
    :cond_8
    move/from16 v18, v4

    move-object/from16 v20, v5

    move/from16 v17, v6

    move/from16 v19, v7

    add-int/lit8 v14, v14, 0x4

    const/4 v3, 0x0

    goto :goto_1

    .line 192
    :cond_9
    const/16 v3, 0xc8

    if-ge v15, v3, :cond_b

    .line 210
    if-eqz v2, :cond_a

    :try_start_3
    invoke-virtual {v2}, Landroid/media/Image;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    .line 192
    :cond_a
    :goto_4
    const/4 v2, 0x0

    return v2

    .line 193
    :cond_b
    sub-int v3, v10, v12

    sub-int v4, v11, v13

    .line 195
    const/16 v5, 0x118

    if-lt v3, v5, :cond_10

    const/16 v5, 0x3E8

    if-gt v3, v5, :cond_10

    const/16 v5, 0x32

    if-lt v4, v5, :cond_10

    const/16 v5, 0xf0

    if-le v4, v5, :cond_c

    goto/16 :goto_7

    .line 199
    :cond_c
    int-to-double v5, v15

    :try_start_4
    div-int/lit8 v7, v3, 0x4

    add-int/lit8 v7, v7, 0x1

    div-int/lit8 v8, v4, 0x4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    add-int/lit8 v8, v8, 0x1

    mul-int/2addr v7, v8

    int-to-double v7, v7

    div-double/2addr v5, v7

    .line 200
    const-wide/high16 v7, 0x3fe0000000000000L    # 0.5

    cmpg-double v7, v5, v7

    if-gez v7, :cond_e

    .line 210
    if-eqz v2, :cond_d

    :try_start_5
    invoke-virtual {v2}, Landroid/media/Image;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_5

    :catchall_2
    move-exception v0

    .line 200
    :cond_d
    :goto_5
    const/4 v2, 0x0

    return v2

    .line 202
    :cond_e
    add-int/2addr v10, v12

    :try_start_6
    div-int/lit8 v10, v10, 0x2

    .line 203
    add-int/2addr v11, v13

    div-int/lit8 v11, v11, 0x2

    .line 204
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u622a\u5c4f\u627e\u5230\u6309\u94ae ["

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, "x"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u586b\u5145"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-wide/high16 v7, 0x4059000000000000L    # 100.0

    mul-double/2addr v5, v7

    double-to-int v4, v5

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "%] \u70b9("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ")"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/dsh/qiang/GrabService;->pushLog(Ljava/lang/String;)V

    .line 206
    invoke-direct {v1, v10, v11}, Lcom/dsh/qiang/GrabService;->tap(II)Z

    move-result v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    .line 210
    if-eqz v2, :cond_f

    :try_start_7
    invoke-virtual {v2}, Landroid/media/Image;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_6

    :catchall_3
    move-exception v0

    .line 206
    :cond_f
    :goto_6
    return v3

    .line 196
    :cond_10
    :goto_7
    nop

    .line 210
    if-eqz v2, :cond_11

    :try_start_8
    invoke-virtual {v2}, Landroid/media/Image;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    goto :goto_8

    :catchall_4
    move-exception v0

    .line 196
    :cond_11
    :goto_8
    const/4 v2, 0x0

    return v2

    .line 207
    :catchall_5
    move-exception v0

    goto :goto_9

    :catchall_6
    move-exception v0

    const/4 v2, 0x0

    .line 208
    :goto_9
    nop

    .line 210
    if-eqz v2, :cond_12

    :try_start_9
    invoke-virtual {v2}, Landroid/media/Image;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_7

    goto :goto_a

    :catchall_7
    move-exception v0

    .line 208
    :cond_12
    :goto_a
    const/4 v2, 0x0

    return v2

    .line 158
    :cond_13
    move v2, v3

    :goto_b
    return v2
.end method

.method private checkPendingVerify(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .locals 6

    .line 730
    iget-wide v0, p0, Lcom/dsh/qiang/GrabService;->verifyAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_0

    return-void

    .line 731
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v4, p0, Lcom/dsh/qiang/GrabService;->verifyAt:J

    cmp-long v0, v0, v4

    if-gez v0, :cond_1

    return-void

    .line 732
    :cond_1
    iput-wide v2, p0, Lcom/dsh/qiang/GrabService;->verifyAt:J

    .line 734
    iget-object v0, p0, Lcom/dsh/qiang/GrabService;->verifyText:Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Lcom/dsh/qiang/GrabService;->containsText(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Z

    move-result p1

    .line 735
    if-eqz p1, :cond_2

    .line 736
    sget p1, Lcom/dsh/qiang/GrabService;->count:I

    add-int/lit8 p1, p1, -0x1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    sput p1, Lcom/dsh/qiang/GrabService;->count:I

    .line 737
    const-string p1, "\u26a0 \u62a2\u5355\u53ef\u80fd\u6ca1\u6210\u529f\uff1a\u6309\u94ae\u8fd8\u5728\uff0c\u5df2\u628a\u8ba1\u6570\u9000\u56de"

    invoke-static {p1}, Lcom/dsh/qiang/GrabService;->pushLog(Ljava/lang/String;)V

    .line 738
    const-string p1, "\u53ef\u80fd\u5931\u8d25\uff0c\u5df2\u9000\u56de\u8ba1\u6570"

    sput-object p1, Lcom/dsh/qiang/GrabService;->lastAction:Ljava/lang/String;

    goto :goto_0

    .line 740
    :cond_2
    const-string p1, "\u2713 \u62a2\u5355\u6210\u529f\uff08\u6309\u94ae\u5df2\u6d88\u5931\uff09"

    invoke-static {p1}, Lcom/dsh/qiang/GrabService;->pushLog(Ljava/lang/String;)V

    .line 742
    :goto_0
    return-void
.end method

.method private clickConfirm(Landroid/view/accessibility/AccessibilityNodeInfo;)Z
    .locals 11

    .line 768
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "confirm_on"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 769
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 770
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->prefs()Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "confirm_kw"

    const-string v5, "\u786e\u8ba4,\u786e\u5b9a,\u7acb\u5373\u63a5\u5355,\u63d0\u4ea4,\u597d\u7684"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v0, v3}, Lcom/dsh/qiang/GrabService;->addWords(Ljava/util/List;Ljava/lang/String;)V

    .line 771
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    return v1

    .line 773
    :cond_1
    new-instance v3, Ljava/util/LinkedList;

    invoke-direct {v3}, Ljava/util/LinkedList;-><init>()V

    .line 774
    invoke-virtual {v3, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 775
    move p1, v1

    .line 776
    :goto_0
    invoke-virtual {v3}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_a

    const/16 v4, 0x12c

    if-ge p1, v4, :cond_a

    .line 777
    add-int/lit8 p1, p1, 0x1

    .line 778
    invoke-virtual {v3}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 779
    if-nez v4, :cond_2

    goto :goto_0

    .line 780
    :cond_2
    invoke-direct {p0, v4}, Lcom/dsh/qiang/GrabService;->textOf(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v5

    .line 781
    if-eqz v5, :cond_7

    .line 782
    const-string v6, "[\\s\\u3000]"

    const-string v7, ""

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 783
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_7

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 784
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_6

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 785
    nop

    .line 786
    move v8, v1

    move-object v7, v4

    .line 787
    :goto_2
    if-eqz v7, :cond_3

    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v9

    if-nez v9, :cond_3

    add-int/lit8 v9, v8, 0x1

    const/4 v10, 0x5

    if-ge v8, v10, :cond_3

    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->getParent()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v7

    move v8, v9

    goto :goto_2

    .line 788
    :cond_3
    if-eqz v7, :cond_4

    const/16 v8, 0x10

    invoke-virtual {v7, v8}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result v7

    if-eqz v7, :cond_4

    move v7, v2

    goto :goto_3

    :cond_4
    move v7, v1

    .line 789
    :goto_3
    if-nez v7, :cond_5

    .line 790
    invoke-direct {p0, v4}, Lcom/dsh/qiang/GrabService;->bounds(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/graphics/Rect;

    move-result-object v7

    .line 791
    invoke-virtual {v7}, Landroid/graphics/Rect;->centerX()I

    move-result v8

    invoke-virtual {v7}, Landroid/graphics/Rect;->centerY()I

    move-result v7

    invoke-direct {p0, v8, v7}, Lcom/dsh/qiang/GrabService;->tap(II)Z

    move-result v7

    .line 793
    :cond_5
    if-eqz v7, :cond_6

    return v2

    .line 795
    :cond_6
    goto :goto_1

    .line 797
    :cond_7
    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v5

    .line 798
    move v6, v1

    :goto_4
    if-ge v6, v5, :cond_9

    .line 799
    invoke-virtual {v4, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v7

    .line 800
    if-eqz v7, :cond_8

    invoke-virtual {v3, v7}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 798
    :cond_8
    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    .line 802
    :cond_9
    goto/16 :goto_0

    .line 803
    :cond_a
    return v1
.end method

.method private clickableNear(Landroid/view/accessibility/AccessibilityNodeInfo;I)Z
    .locals 3

    .line 667
    nop

    .line 668
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p2, :cond_1

    if-eqz p1, :cond_1

    .line 669
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p1, 0x1

    return p1

    .line 670
    :cond_0
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getParent()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    .line 668
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 672
    :cond_1
    return v0
.end method

.method private collect(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            ")",
            "Ljava/util/List<",
            "Lcom/dsh/qiang/GrabService$Cand;",
            ">;"
        }
    .end annotation

    .line 530
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 533
    :try_start_0
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v1

    .line 534
    if-eqz v1, :cond_0

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.dsh.qiang"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    return-object v0

    .line 536
    :cond_0
    goto :goto_0

    .line 535
    :catchall_0
    move-exception v1

    .line 538
    :goto_0
    invoke-direct {p0, p1}, Lcom/dsh/qiang/GrabService;->findWebView(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    .line 539
    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    move-object p1, v1

    .line 541
    :goto_1
    nop

    .line 542
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->keywords()Ljava/util/List;

    move-result-object v1

    .line 543
    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    .line 544
    invoke-virtual {v2, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 545
    const/4 p1, 0x0

    move v3, p1

    .line 546
    :goto_2
    invoke-virtual {v2}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_7

    const/16 v4, 0x258

    if-ge v3, v4, :cond_7

    .line 547
    add-int/lit8 v3, v3, 0x1

    .line 548
    invoke-virtual {v2}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 549
    if-nez v4, :cond_2

    goto :goto_2

    .line 550
    :cond_2
    invoke-direct {p0, v4}, Lcom/dsh/qiang/GrabService;->textOf(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v5

    .line 551
    if-eqz v5, :cond_4

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_4

    .line 552
    const-string v6, "[\\s\\u3000]"

    const-string v7, ""

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 553
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_3
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 554
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_3

    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 555
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v8

    const/16 v9, 0x8

    if-gt v8, v9, :cond_3

    .line 556
    new-instance v6, Lcom/dsh/qiang/GrabService$Cand;

    const/4 v7, 0x0

    invoke-direct {v6, v7}, Lcom/dsh/qiang/GrabService$Cand;-><init>(Lcom/dsh/qiang/GrabService$1;)V

    .line 557
    iput-object v4, v6, Lcom/dsh/qiang/GrabService$Cand;->node:Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 558
    iput-object v5, v6, Lcom/dsh/qiang/GrabService$Cand;->text:Ljava/lang/String;

    .line 559
    invoke-direct {p0, v4}, Lcom/dsh/qiang/GrabService;->bounds(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/graphics/Rect;

    move-result-object v5

    iput-object v5, v6, Lcom/dsh/qiang/GrabService$Cand;->rect:Landroid/graphics/Rect;

    .line 560
    invoke-direct {p0, v4}, Lcom/dsh/qiang/GrabService;->extractAmount(Landroid/view/accessibility/AccessibilityNodeInfo;)D

    move-result-wide v7

    iput-wide v7, v6, Lcom/dsh/qiang/GrabService$Cand;->amount:D

    .line 561
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 562
    goto :goto_4

    .line 564
    :cond_3
    goto :goto_3

    .line 566
    :cond_4
    :goto_4
    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v5

    .line 567
    move v6, p1

    :goto_5
    if-ge v6, v5, :cond_6

    .line 568
    invoke-virtual {v4, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v7

    .line 569
    if-eqz v7, :cond_5

    invoke-virtual {v2, v7}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 567
    :cond_5
    add-int/lit8 v6, v6, 0x1

    goto :goto_5

    .line 571
    :cond_6
    goto :goto_2

    .line 572
    :cond_7
    return-object v0
.end method

.method private containsText(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Z
    .locals 8

    .line 745
    const/4 v0, 0x0

    if-eqz p2, :cond_6

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    .line 746
    :cond_0
    const-string v1, "[\\s\\u3000]"

    const-string v2, ""

    invoke-virtual {p2, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 747
    new-instance v3, Ljava/util/LinkedList;

    invoke-direct {v3}, Ljava/util/LinkedList;-><init>()V

    .line 748
    invoke-virtual {v3, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 749
    move p1, v0

    .line 750
    :goto_0
    invoke-virtual {v3}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_5

    const/16 v4, 0x258

    if-ge p1, v4, :cond_5

    .line 751
    add-int/lit8 p1, p1, 0x1

    .line 752
    invoke-virtual {v3}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 753
    if-nez v4, :cond_1

    goto :goto_0

    .line 754
    :cond_1
    invoke-direct {p0, v4}, Lcom/dsh/qiang/GrabService;->textOf(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v5

    .line 755
    if-eqz v5, :cond_2

    invoke-virtual {v5, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    const/4 p1, 0x1

    return p1

    .line 756
    :cond_2
    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v5

    .line 757
    move v6, v0

    :goto_1
    if-ge v6, v5, :cond_4

    .line 758
    invoke-virtual {v4, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v7

    .line 759
    if-eqz v7, :cond_3

    invoke-virtual {v3, v7}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 757
    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 761
    :cond_4
    goto :goto_0

    .line 762
    :cond_5
    return v0

    .line 745
    :cond_6
    :goto_2
    return v0
.end method

.method private doClick(Lcom/dsh/qiang/GrabService$Cand;)V
    .locals 7

    .line 699
    iget-object v0, p1, Lcom/dsh/qiang/GrabService$Cand;->text:Ljava/lang/String;

    iget-object v1, p1, Lcom/dsh/qiang/GrabService$Cand;->rect:Landroid/graphics/Rect;

    invoke-direct {p0, v0, v1}, Lcom/dsh/qiang/GrabService;->record(Ljava/lang/String;Landroid/graphics/Rect;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 701
    :cond_0
    iget-object v0, p1, Lcom/dsh/qiang/GrabService$Cand;->rect:Landroid/graphics/Rect;

    .line 702
    iget-object v1, p1, Lcom/dsh/qiang/GrabService$Cand;->node:Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 703
    const/4 v2, 0x0

    move v3, v2

    .line 704
    :goto_0
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v4

    if-nez v4, :cond_1

    add-int/lit8 v4, v3, 0x1

    const/4 v5, 0x6

    if-ge v3, v5, :cond_1

    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getParent()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    move v3, v4

    goto :goto_0

    .line 705
    :cond_1
    nop

    .line 706
    if-eqz v1, :cond_2

    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result v1

    goto :goto_1

    :cond_2
    move v1, v2

    .line 707
    :goto_1
    if-nez v1, :cond_3

    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->centerY()I

    move-result v3

    invoke-direct {p0, v1, v3}, Lcom/dsh/qiang/GrabService;->tap(II)Z

    move-result v1

    .line 708
    :cond_3
    if-nez v1, :cond_4

    return-void

    .line 710
    :cond_4
    sget v1, Lcom/dsh/qiang/GrabService;->count:I

    const/4 v3, 0x1

    add-int/2addr v1, v3

    sput v1, Lcom/dsh/qiang/GrabService;->count:I

    .line 711
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u62a2\u5355 #"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v4, Lcom/dsh/qiang/GrabService;->count:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "\uff08"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v4, p1, Lcom/dsh/qiang/GrabService$Cand;->amount:D

    invoke-direct {p0, v4, v5}, Lcom/dsh/qiang/GrabService;->fmt(D)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "\uff09"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/dsh/qiang/GrabService;->lastAction:Ljava/lang/String;

    .line 712
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u70b9\u4e0b\u62a2\u5355 #"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v4, Lcom/dsh/qiang/GrabService;->count:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "  "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v5, p1, Lcom/dsh/qiang/GrabService$Cand;->amount:D

    invoke-direct {p0, v5, v6}, Lcom/dsh/qiang/GrabService;->fmt(D)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, p1, Lcom/dsh/qiang/GrabService$Cand;->text:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/dsh/qiang/GrabService;->pushLog(Ljava/lang/String;)V

    .line 713
    iget-object v1, p1, Lcom/dsh/qiang/GrabService$Cand;->text:Ljava/lang/String;

    iget-wide v4, p1, Lcom/dsh/qiang/GrabService$Cand;->amount:D

    invoke-direct {p0, v1, v0, v4, v5}, Lcom/dsh/qiang/GrabService;->pushOrder(Ljava/lang/String;Landroid/graphics/Rect;D)V

    .line 714
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->alert()V

    .line 716
    iget-object p1, p1, Lcom/dsh/qiang/GrabService$Cand;->text:Ljava/lang/String;

    iput-object p1, p0, Lcom/dsh/qiang/GrabService;->verifyText:Ljava/lang/String;

    .line 717
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v4, 0x5dc

    add-long/2addr v0, v4

    iput-wide v0, p0, Lcom/dsh/qiang/GrabService;->verifyAt:J

    .line 718
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->prefs()Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "confirm_on"

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 719
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v3, 0x9c4

    add-long/2addr v0, v3

    iput-wide v0, p0, Lcom/dsh/qiang/GrabService;->confirmUntil:J

    .line 721
    :cond_5
    sget p1, Lcom/dsh/qiang/GrabService;->count:I

    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->limit()I

    move-result v0

    if-lt p1, v0, :cond_6

    .line 722
    invoke-direct {p0, v2}, Lcom/dsh/qiang/GrabService;->setOn(Z)V

    .line 723
    const-string p1, "\u5df2\u8fbe\u4e0a\u9650\uff0c\u81ea\u52a8\u505c\u6b62"

    invoke-static {p1}, Lcom/dsh/qiang/GrabService;->pushLog(Ljava/lang/String;)V

    .line 724
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u5df2\u62a2\u6ee1 "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->limit()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u5355\uff0c\u5df2\u505c\u6b62"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/dsh/qiang/GrabService;->toast(Ljava/lang/String;)V

    .line 726
    :cond_6
    return-void
.end method

.method private dumpNode(Landroid/view/accessibility/AccessibilityNodeInfo;ILjava/lang/StringBuilder;)V
    .locals 5

    .line 1244
    const/16 v0, 0x28

    if-le p2, v0, :cond_0

    return-void

    .line 1245
    :cond_0
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p2, :cond_1

    const-string v2, "  "

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1246
    :cond_1
    invoke-direct {p0, p1}, Lcom/dsh/qiang/GrabService;->bounds(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/graphics/Rect;

    move-result-object v1

    .line 1247
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "  ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v1, Landroid/graphics/Rect;->left:I

    .line 1248
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x2c

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, v1, Landroid/graphics/Rect;->top:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, v1, Landroid/graphics/Rect;->right:I

    .line 1249
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x5d

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1250
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, " clickable"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1251
    :cond_2
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    .line 1252
    const/16 v2, 0x22

    if-eqz v1, :cond_3

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-lez v3, :cond_3

    const-string v3, " text=\""

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1253
    :cond_3
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v1

    .line 1254
    if-eqz v1, :cond_4

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-lez v3, :cond_4

    const-string v3, " desc=\""

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1255
    :cond_4
    const/16 v1, 0xa

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1256
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v1

    .line 1257
    nop

    :goto_1
    if-ge v0, v1, :cond_6

    .line 1258
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    .line 1259
    if-eqz v2, :cond_5

    add-int/lit8 v3, p2, 0x1

    invoke-direct {p0, v2, v3, p3}, Lcom/dsh/qiang/GrabService;->dumpNode(Landroid/view/accessibility/AccessibilityNodeInfo;ILjava/lang/StringBuilder;)V

    .line 1257
    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 1261
    :cond_6
    return-void
.end method

.method private ensureForeground()V
    .locals 5

    .line 85
    nop

    .line 86
    :try_start_0
    const-string v0, "notification"

    .line 87
    invoke-virtual {p0, v0}, Lcom/dsh/qiang/GrabService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 88
    const-string v1, "qcap"

    if-eqz v0, :cond_0

    .line 89
    :try_start_1
    new-instance v2, Landroid/app/NotificationChannel;

    const-string v3, "\u622a\u5c4f\u8bc6\u522b"

    const/4 v4, 0x2

    invoke-direct {v2, v1, v3, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 91
    invoke-virtual {v0, v2}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 94
    :cond_0
    new-instance v0, Landroid/app/Notification$Builder;

    invoke-direct {v0, p0, v1}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const-string v1, "\u62a2\u5355\u52a9\u624b\u6b63\u5728\u8bc6\u522b\u8ba2\u5355"

    .line 95
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    const-string v1, "\u622a\u5c4f\u8bc6\u522b\u8fd0\u884c\u4e2d"

    .line 96
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 97
    const v1, 0x1080037

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 98
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 99
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    .line 100
    const/16 v1, 0x51

    invoke-virtual {p0, v1, v0}, Lcom/dsh/qiang/GrabService;->startForeground(ILandroid/app/Notification;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 102
    goto :goto_0

    .line 101
    :catchall_0
    move-exception v0

    .line 103
    :goto_0
    return-void
.end method

.method private ensurePublicFile(Ljava/lang/String;)Landroid/net/Uri;
    .locals 9

    .line 1127
    sget-object v6, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    .line 1128
    :try_start_0
    invoke-virtual {p0}, Lcom/dsh/qiang/GrabService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "_id"

    const/4 v7, 0x0

    aput-object v3, v2, v7

    const-string v3, "_display_name=? AND relative_path=?"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/String;

    aput-object p1, v4, v7

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v8, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, "/qiang/"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v1

    const/4 v5, 0x0

    move-object v1, v6

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1134
    if-eqz v0, :cond_2

    :try_start_1
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1135
    invoke-interface {v0, v7}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    invoke-static {v6, v1, v2}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1137
    if-eqz v0, :cond_0

    :try_start_2
    invoke-interface {v0}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 1135
    :cond_0
    return-object v1

    .line 1128
    :catchall_0
    move-exception v1

    if-eqz v0, :cond_1

    :try_start_3
    invoke-interface {v0}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw v1

    .line 1137
    :cond_2
    if-eqz v0, :cond_3

    invoke-interface {v0}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 1138
    :cond_3
    goto :goto_1

    .line 1137
    :catchall_2
    move-exception v0

    .line 1140
    :goto_1
    :try_start_5
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 1141
    const-string v1, "_display_name"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1142
    const-string p1, "mime_type"

    const-string v1, "text/plain"

    invoke-virtual {v0, p1, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1143
    const-string p1, "relative_path"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/qiang"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1145
    invoke-virtual {p0}, Lcom/dsh/qiang/GrabService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p1, v6, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    return-object p1

    .line 1146
    :catchall_3
    move-exception p1

    .line 1147
    const/4 p1, 0x0

    return-object p1
.end method

.method private excludedReason(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;
    .locals 8

    .line 898
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->excludes()Ljava/util/List;

    move-result-object v0

    .line 899
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return-object v2

    .line 900
    :cond_0
    nop

    .line 901
    const/4 v1, 0x0

    move v3, v1

    :goto_0
    const/4 v4, 0x5

    if-ge v3, v4, :cond_5

    .line 902
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getParent()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    .line 903
    if-nez p1, :cond_1

    goto :goto_2

    .line 904
    :cond_1
    nop

    .line 905
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v5, 0x258

    invoke-direct {p0, p1, v1, v4, v5}, Lcom/dsh/qiang/GrabService;->flatText(Landroid/view/accessibility/AccessibilityNodeInfo;ILjava/lang/StringBuilder;I)Ljava/lang/String;

    move-result-object v4

    .line 906
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    if-lt v6, v5, :cond_2

    goto :goto_2

    .line 907
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 908
    invoke-virtual {v4, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_3

    return-object v6

    .line 909
    :cond_3
    goto :goto_1

    .line 901
    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 911
    :cond_5
    :goto_2
    return-object v2
.end method

.method private excludes()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 882
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 883
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "exclude_loc"

    const-string v3, "\u9001\u4e0a\u697c,\u9001\u5230\u5bbf\u820d,\u9001\u5230\u5bdd\u5ba4,\u9001\u8fdb\u697c,\u4e0a\u95e8,\u9001\u5230\u95e8\u53e3"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/dsh/qiang/GrabService;->addWords(Ljava/util/List;Ljava/lang/String;)V

    .line 884
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "exclude_item"

    const-string v3, "\u6876\u88c5\u6c34,\u77ff\u6cc9\u6c34,\u5927\u4ef6,\u884c\u674e,\u5feb\u9012\u67dc"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/dsh/qiang/GrabService;->addWords(Ljava/util/List;Ljava/lang/String;)V

    .line 885
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "exclude_other"

    const-string v3, "\u67e5\u5bdd,\u4ee3\u5bdd,\u8bb2\u5ea7"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/dsh/qiang/GrabService;->addWords(Ljava/util/List;Ljava/lang/String;)V

    .line 886
    return-object v0
.end method

.method private extractAmount(Landroid/view/accessibility/AccessibilityNodeInfo;)D
    .locals 9

    .line 677
    nop

    .line 678
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x5

    const-wide/16 v3, 0x0

    if-ge v1, v2, :cond_5

    .line 679
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getParent()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    .line 680
    if-nez p1, :cond_0

    goto :goto_4

    .line 681
    :cond_0
    nop

    .line 682
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v5, 0x190

    invoke-direct {p0, p1, v0, v2, v5}, Lcom/dsh/qiang/GrabService;->flatText(Landroid/view/accessibility/AccessibilityNodeInfo;ILjava/lang/StringBuilder;I)Ljava/lang/String;

    move-result-object v2

    .line 683
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    if-lt v6, v5, :cond_1

    goto :goto_4

    .line 684
    :cond_1
    sget-object v5, Lcom/dsh/qiang/GrabService;->MONEY:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 685
    move-wide v5, v3

    .line 686
    :goto_1
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v7

    if-eqz v7, :cond_3

    .line 687
    const/4 v7, 0x1

    invoke-virtual {v2, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_2

    goto :goto_2

    :cond_2
    const/4 v7, 0x2

    :goto_2
    invoke-virtual {v2, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    .line 689
    :try_start_0
    invoke-static {v7}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v7

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 691
    goto :goto_3

    .line 690
    :catchall_0
    move-exception v7

    .line 692
    :goto_3
    goto :goto_1

    .line 693
    :cond_3
    cmpl-double v2, v5, v3

    if-lez v2, :cond_4

    return-wide v5

    .line 678
    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 695
    :cond_5
    :goto_4
    return-wide v3
.end method

.method private findWebView(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 6

    .line 646
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 647
    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 648
    const/4 p1, 0x0

    move v1, p1

    .line 649
    :goto_0
    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6

    const/16 v2, 0xc8

    if-ge v1, v2, :cond_6

    .line 650
    add-int/lit8 v1, v1, 0x1

    .line 651
    invoke-virtual {v0}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 652
    if-nez v2, :cond_0

    goto :goto_0

    .line 653
    :cond_0
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    move-result-object v3

    if-nez v3, :cond_1

    const-string v3, ""

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .line 654
    :goto_1
    const-string v4, "WebView"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_5

    const-string v4, "X5"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_5

    const-string v4, "xweb"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_5

    .line 655
    const-string v4, "XWeb"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_3

    .line 656
    :cond_2
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v3

    .line 657
    move v4, p1

    :goto_2
    if-ge v4, v3, :cond_4

    .line 658
    invoke-virtual {v2, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v5

    .line 659
    if-eqz v5, :cond_3

    invoke-virtual {v0, v5}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 657
    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 661
    :cond_4
    goto :goto_0

    .line 655
    :cond_5
    :goto_3
    return-object v2

    .line 662
    :cond_6
    const/4 p1, 0x0

    return-object p1
.end method

.method private flatText(Landroid/view/accessibility/AccessibilityNodeInfo;ILjava/lang/StringBuilder;I)Ljava/lang/String;
    .locals 4

    .line 915
    if-eqz p1, :cond_4

    const/16 v0, 0xc

    if-gt p2, v0, :cond_4

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-le v0, p4, :cond_0

    goto :goto_1

    .line 916
    :cond_0
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 917
    const/16 v1, 0x20

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-lez v2, :cond_1

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 918
    :cond_1
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    .line 919
    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-lez v2, :cond_2

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 920
    :cond_2
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v0

    .line 921
    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-gt v2, p4, :cond_3

    .line 922
    invoke-virtual {p1, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    add-int/lit8 v3, p2, 0x1

    invoke-direct {p0, v2, v3, p3, p4}, Lcom/dsh/qiang/GrabService;->flatText(Landroid/view/accessibility/AccessibilityNodeInfo;ILjava/lang/StringBuilder;I)Ljava/lang/String;

    .line 921
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 924
    :cond_3
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 915
    :cond_4
    :goto_1
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private fmt(D)Ljava/lang/String;
    .locals 2

    .line 1022
    const-wide/16 v0, 0x0

    cmpl-double v0, p1, v0

    if-lez v0, :cond_0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "\u00a5%.2f"

    invoke-static {v0, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, "\u00a5?"

    :goto_0
    return-object p1
.end method

.method private inMiniProgram()Z
    .locals 6

    .line 862
    iget-object v0, p0, Lcom/dsh/qiang/GrabService;->curActivity:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 863
    const-string v1, "appbrand"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_1

    const-string v1, "webview"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "xweb"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 864
    const-string v1, "appbrandui"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v2

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v3

    .line 865
    :goto_1
    if-eqz v0, :cond_2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/dsh/qiang/GrabService;->lastMpTime:J

    .line 867
    :cond_2
    if-nez v0, :cond_3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v4, p0, Lcom/dsh/qiang/GrabService;->lastMpTime:J

    sub-long/2addr v0, v4

    const-wide/16 v4, 0x4e20

    cmp-long v0, v0, v4

    if-gez v0, :cond_4

    :cond_3
    move v2, v3

    :cond_4
    return v2
.end method

.method private inTimeWindow()Z
    .locals 6

    .line 871
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "time_from"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 872
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v3, "time_to"

    const/16 v4, 0x18

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 873
    const/4 v3, 0x1

    if-ne v0, v1, :cond_0

    return v3

    .line 874
    :cond_0
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v4

    const/16 v5, 0xb

    invoke-virtual {v4, v5}, Ljava/util/Calendar;->get(I)I

    move-result v4

    .line 875
    if-ge v0, v1, :cond_2

    if-lt v4, v0, :cond_1

    if-ge v4, v1, :cond_1

    move v2, v3

    :cond_1
    return v2

    .line 876
    :cond_2
    if-ge v4, v0, :cond_3

    if-ge v4, v1, :cond_4

    :cond_3
    move v2, v3

    :cond_4
    return v2
.end method

.method private inWechat(Landroid/view/accessibility/AccessibilityNodeInfo;)Z
    .locals 2

    .line 853
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object p1

    .line 854
    if-eqz p1, :cond_0

    const-string v1, "com.tencent.mm"

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    .line 855
    :catchall_0
    move-exception p1

    .line 856
    return v0
.end method

.method private keywords()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1002
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1003
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "kw"

    const-string v3, "\u62a2\u5355,\u63a5\u5355,\u7acb\u5373\u62a2,\u53bb\u62a2,\u7acb\u5373\u63a5\u5355"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/dsh/qiang/GrabService;->addWords(Ljava/util/List;Ljava/lang/String;)V

    .line 1004
    return-object v0
.end method

.method private limit()I
    .locals 3

    .line 1030
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "limit"

    const/4 v2, 0x5

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method private pauseVirtualDisplay()V
    .locals 1

    .line 141
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dsh/qiang/GrabService;->capturing:Z

    .line 142
    :try_start_0
    iget-object v0, p0, Lcom/dsh/qiang/GrabService;->vd:Landroid/hardware/display/VirtualDisplay;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/hardware/display/VirtualDisplay;->release()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 143
    :cond_0
    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/dsh/qiang/GrabService;->reader:Landroid/media/ImageReader;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/media/ImageReader;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    .line 144
    :cond_1
    :goto_1
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dsh/qiang/GrabService;->vd:Landroid/hardware/display/VirtualDisplay;

    .line 145
    iput-object v0, p0, Lcom/dsh/qiang/GrabService;->reader:Landroid/media/ImageReader;

    .line 146
    return-void
.end method

.method private prefs()Landroid/content/SharedPreferences;
    .locals 2

    .line 1026
    const-string v0, "qiang"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/dsh/qiang/GrabService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private pullToRefresh()V
    .locals 9

    .line 935
    :try_start_0
    invoke-virtual {p0}, Lcom/dsh/qiang/GrabService;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 936
    if-nez v0, :cond_0

    return-void

    .line 937
    :cond_0
    invoke-direct {p0, v0}, Lcom/dsh/qiang/GrabService;->inWechat(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 938
    :cond_1
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->inTimeWindow()Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    .line 940
    :cond_2
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->inMiniProgram()Z

    move-result v0

    if-nez v0, :cond_4

    .line 941
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 942
    iget-wide v2, p0, Lcom/dsh/qiang/GrabService;->lastSkipLog:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x3a98

    cmp-long v2, v2, v4

    if-lez v2, :cond_3

    .line 943
    iput-wide v0, p0, Lcom/dsh/qiang/GrabService;->lastSkipLog:J

    .line 944
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6682\u4e0d\u5237\u65b0\uff1a\u5f53\u524d\u4e0d\u662f\u5c0f\u7a0b\u5e8f\u9875  \u7c7b\u540d="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/dsh/qiang/GrabService;->curActivity:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/dsh/qiang/GrabService;->pushLog(Ljava/lang/String;)V

    .line 946
    :cond_3
    return-void

    .line 949
    :cond_4
    invoke-virtual {p0}, Lcom/dsh/qiang/GrabService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 950
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    div-int/lit8 v1, v1, 0x2

    .line 951
    iget v2, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v2, v2

    const v3, 0x3eae147b    # 0.34f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    .line 952
    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v0, v0

    const v3, 0x3f3d70a4    # 0.74f

    mul-float/2addr v0, v3

    float-to-int v0, v0

    .line 953
    new-instance v4, Landroid/graphics/Path;

    invoke-direct {v4}, Landroid/graphics/Path;-><init>()V

    .line 954
    int-to-float v1, v1

    int-to-float v2, v2

    invoke-virtual {v4, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 955
    int-to-float v0, v0

    invoke-virtual {v4, v1, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 956
    new-instance v0, Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x12c

    move-object v3, v0

    invoke-direct/range {v3 .. v8}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJ)V

    .line 958
    new-instance v1, Landroid/accessibilityservice/GestureDescription$Builder;

    invoke-direct {v1}, Landroid/accessibilityservice/GestureDescription$Builder;-><init>()V

    invoke-virtual {v1, v0}, Landroid/accessibilityservice/GestureDescription$Builder;->addStroke(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/accessibilityservice/GestureDescription$Builder;->build()Landroid/accessibilityservice/GestureDescription;

    move-result-object v0

    .line 959
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/dsh/qiang/GrabService;->refreshing:Z

    .line 960
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/dsh/qiang/GrabService;->lastRefreshDone:J

    .line 961
    new-instance v1, Lcom/dsh/qiang/GrabService$5;

    invoke-direct {v1, p0}, Lcom/dsh/qiang/GrabService$5;-><init>(Lcom/dsh/qiang/GrabService;)V

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lcom/dsh/qiang/GrabService;->dispatchGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 973
    goto :goto_0

    .line 972
    :catchall_0
    move-exception v0

    .line 974
    :goto_0
    return-void
.end method

.method public static pushLog(Ljava/lang/String;)V
    .locals 4

    .line 1077
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "HH:mm:ss"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1078
    sget-object v0, Lcom/dsh/qiang/GrabService;->LOGS:Ljava/util/List;

    monitor-enter v0

    .line 1079
    :try_start_0
    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1080
    :goto_0
    sget-object v1, Lcom/dsh/qiang/GrabService;->LOGS:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0x28

    if-le v2, v3, :cond_0

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_0

    .line 1081
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1082
    sget-object v0, Lcom/dsh/qiang/GrabService;->INSTANCE:Lcom/dsh/qiang/GrabService;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/dsh/qiang/GrabService;->INSTANCE:Lcom/dsh/qiang/GrabService;

    invoke-direct {v0, p0}, Lcom/dsh/qiang/GrabService;->writeFile(Ljava/lang/String;)V

    .line 1083
    :cond_1
    return-void

    .line 1081
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private pushOrder(Ljava/lang/String;Landroid/graphics/Rect;D)V
    .locals 4

    .line 1067
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "HH:mm:ss"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  #"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/dsh/qiang/GrabService;->count:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1068
    invoke-direct {p0, p3, p4}, Lcom/dsh/qiang/GrabService;->fmt(D)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p4, "  "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "  (\u4f4d\u7f6e "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p3, p2, Landroid/graphics/Rect;->left:I

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, ","

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p2, Landroid/graphics/Rect;->top:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ")"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1070
    sget-object p2, Lcom/dsh/qiang/GrabService;->ORDERS:Ljava/util/List;

    monitor-enter p2

    .line 1071
    :try_start_0
    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1072
    :goto_0
    sget-object p1, Lcom/dsh/qiang/GrabService;->ORDERS:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p3

    const/16 p4, 0x1e

    if-le p3, p4, :cond_0

    const/4 p3, 0x0

    invoke-interface {p1, p3}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_0

    .line 1073
    :cond_0
    monitor-exit p2

    .line 1074
    return-void

    .line 1073
    :catchall_0
    move-exception p1

    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private record(Ljava/lang/String;Landroid/graphics/Rect;)Z
    .locals 1

    .line 992
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "@"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, p2, Landroid/graphics/Rect;->left:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p2, Landroid/graphics/Rect;->top:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 993
    iget-object p2, p0, Lcom/dsh/qiang/GrabService;->recentKeys:Ljava/util/LinkedList;

    monitor-enter p2

    .line 994
    :try_start_0
    iget-object v0, p0, Lcom/dsh/qiang/GrabService;->recentKeys:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    monitor-exit p2

    const/4 p1, 0x0

    return p1

    .line 995
    :cond_0
    iget-object v0, p0, Lcom/dsh/qiang/GrabService;->recentKeys:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 996
    iget-object p1, p0, Lcom/dsh/qiang/GrabService;->recentKeys:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->size()I

    move-result p1

    const/16 v0, 0x28

    if-le p1, v0, :cond_1

    iget-object p1, p0, Lcom/dsh/qiang/GrabService;->recentKeys:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    .line 997
    :cond_1
    monitor-exit p2

    .line 998
    const/4 p1, 0x1

    return p1

    .line 997
    :catchall_0
    move-exception p1

    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private refreshInterval()J
    .locals 3

    .line 930
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "refresh_ms"

    const/16 v2, 0x5dc

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method

.method private sample(Landroid/view/accessibility/AccessibilityNodeInfo;I)Ljava/lang/String;
    .locals 8

    .line 620
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 621
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    .line 622
    invoke-virtual {v1, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 623
    const/4 p1, 0x0

    move v2, p1

    move v3, v2

    .line 624
    :goto_0
    invoke-virtual {v1}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_5

    const/16 v4, 0x190

    if-ge v2, v4, :cond_5

    if-ge v3, p2, :cond_5

    .line 625
    add-int/lit8 v2, v2, 0x1

    .line 626
    invoke-virtual {v1}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 627
    if-nez v4, :cond_0

    goto :goto_0

    .line 628
    :cond_0
    invoke-direct {p0, v4}, Lcom/dsh/qiang/GrabService;->textOf(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v5

    .line 629
    if-eqz v5, :cond_2

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_2

    .line 630
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    const-string v6, "\n"

    const-string v7, " "

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    .line 631
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0xe

    if-le v6, v7, :cond_1

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\u2026"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 632
    :cond_1
    const/16 v6, 0x300c

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v6, 0x300d

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 633
    add-int/lit8 v3, v3, 0x1

    .line 635
    :cond_2
    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v5

    .line 636
    move v6, p1

    :goto_1
    if-ge v6, v5, :cond_4

    .line 637
    invoke-virtual {v4, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v7

    .line 638
    if-eqz v7, :cond_3

    invoke-virtual {v1, v7}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 636
    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 640
    :cond_4
    goto :goto_0

    .line 641
    :cond_5
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-nez p1, :cond_6

    const-string p1, "(\u8bfb\u4e0d\u5230\u4efb\u4f55\u6587\u5b57)"

    goto :goto_2

    :cond_6
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_2
    return-object p1
.end method

.method private saveTxt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 1208
    const-string v0, ".txt"

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    .line 1209
    const-string v1, ""

    .line 1211
    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {p0, v2}, Lcom/dsh/qiang/GrabService;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    .line 1212
    if-eqz v2, :cond_0

    .line 1213
    new-instance v3, Ljava/io/FileOutputStream;

    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v2, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-direct {v3, v4, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1214
    :try_start_1
    invoke-virtual {v3, p2}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1215
    :try_start_2
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 1216
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\u79c1\u6709\u76ee\u5f55 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    .line 1213
    :catchall_0
    move-exception v2

    :try_start_3
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v3

    :try_start_4
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 1219
    :cond_0
    :goto_1
    goto :goto_2

    .line 1218
    :catchall_2
    move-exception v2

    .line 1221
    :goto_2
    :try_start_5
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 1222
    const-string v3, "_display_name"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v4, "_"

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    new-instance v4, Ljava/text/SimpleDateFormat;

    const-string v5, "HHmmss"

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v4, v5, v6}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v5, Ljava/util/Date;

    invoke-direct {v5}, Ljava/util/Date;-><init>()V

    .line 1223
    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1222
    invoke-virtual {v2, v3, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1224
    const-string p1, "mime_type"

    const-string v0, "text/plain"

    invoke-virtual {v2, p1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1225
    const-string p1, "relative_path"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "/qiang"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, p1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1227
    invoke-virtual {p0}, Lcom/dsh/qiang/GrabService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    sget-object v0, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {p1, v0, v2}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p1

    .line 1229
    if-eqz p1, :cond_3

    .line 1230
    invoke-virtual {p0}, Lcom/dsh/qiang/GrabService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 1231
    if-eqz p1, :cond_2

    .line 1232
    :try_start_6
    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write([B)V

    .line 1233
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "Download/qiang "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    move-object v1, p2

    goto :goto_4

    .line 1230
    :catchall_3
    move-exception p2

    if-eqz p1, :cond_1

    :try_start_7
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    goto :goto_3

    :catchall_4
    move-exception p1

    :try_start_8
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_3
    throw p2

    .line 1235
    :cond_2
    :goto_4
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    .line 1238
    :cond_3
    goto :goto_5

    .line 1237
    :catchall_5
    move-exception p1

    .line 1239
    :goto_5
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\u5df2\u5bfc\u51fa"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/dsh/qiang/GrabService;->lastAction:Ljava/lang/String;

    .line 1240
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\u5df2\u5bfc\u51fa\uff08"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_4

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    goto :goto_6

    :cond_4
    const-string p2, "\u5931\u8d25"

    :goto_6
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\uff09"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/dsh/qiang/GrabService;->pushLog(Ljava/lang/String;)V

    .line 1241
    return-void
.end method

.method private scan(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .locals 10

    .line 441
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "blind_on"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 442
    :cond_0
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cap_on"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 444
    :cond_1
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "only_wechat"

    const/4 v3, 0x1

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct {p0, p1}, Lcom/dsh/qiang/GrabService;->inWechat(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    .line 446
    :cond_2
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->inTimeWindow()Z

    move-result v0

    if-nez v0, :cond_3

    return-void

    .line 449
    :cond_3
    iget-wide v0, p0, Lcom/dsh/qiang/GrabService;->confirmUntil:J

    const-wide/16 v4, 0x0

    cmp-long v0, v0, v4

    if-lez v0, :cond_6

    .line 450
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v6, p0, Lcom/dsh/qiang/GrabService;->confirmUntil:J

    cmp-long v0, v0, v6

    if-lez v0, :cond_4

    .line 451
    iput-wide v4, p0, Lcom/dsh/qiang/GrabService;->confirmUntil:J

    goto :goto_0

    .line 452
    :cond_4
    invoke-direct {p0, p1}, Lcom/dsh/qiang/GrabService;->clickConfirm(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 453
    iput-wide v4, p0, Lcom/dsh/qiang/GrabService;->confirmUntil:J

    .line 454
    const-string p1, "\u5df2\u70b9\u786e\u8ba4\uff0c\u63a5\u5355\u5b8c\u6210"

    invoke-static {p1}, Lcom/dsh/qiang/GrabService;->pushLog(Ljava/lang/String;)V

    .line 455
    const-string p1, "\u63a5\u5355\u6210\u529f"

    invoke-direct {p0, p1}, Lcom/dsh/qiang/GrabService;->toast(Ljava/lang/String;)V

    .line 456
    return-void

    .line 458
    :cond_5
    return-void

    .line 463
    :cond_6
    :goto_0
    invoke-direct {p0, p1}, Lcom/dsh/qiang/GrabService;->checkPendingVerify(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 465
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "dry"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 466
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->limit()I

    move-result v1

    .line 467
    if-nez v0, :cond_7

    sget v4, Lcom/dsh/qiang/GrabService;->count:I

    if-lt v4, v1, :cond_7

    .line 468
    invoke-direct {p0, v2}, Lcom/dsh/qiang/GrabService;->setOn(Z)V

    .line 469
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u8ba1\u6570\u5df2\u6ee1\uff08"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget v0, Lcom/dsh/qiang/GrabService;->count:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\uff09\uff0c\u4e0d\u4f1a\u62a2\u3002\u70b9\u300c\u4ea4\u5b8c\u5355\u4e86\uff0c\u91cd\u65b0\u8ba1\u6570\u300d\u540e\u518d\u5f00"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/dsh/qiang/GrabService;->pushLog(Ljava/lang/String;)V

    .line 470
    const-string p1, "\u8ba1\u6570\u6ee1\u4e86\uff0c\u5148\u70b9\u300c\u91cd\u65b0\u8ba1\u6570\u300d"

    invoke-direct {p0, p1}, Lcom/dsh/qiang/GrabService;->toast(Ljava/lang/String;)V

    .line 471
    return-void

    .line 474
    :cond_7
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 475
    iget-wide v6, p0, Lcom/dsh/qiang/GrabService;->lastAutoDump:J

    sub-long v6, v4, v6

    const-wide/16 v8, 0x7530

    cmp-long v1, v6, v8

    if-lez v1, :cond_8

    invoke-direct {p0, p1}, Lcom/dsh/qiang/GrabService;->inWechat(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 476
    iput-wide v4, p0, Lcom/dsh/qiang/GrabService;->lastAutoDump:J

    .line 477
    invoke-direct {p0, p1}, Lcom/dsh/qiang/GrabService;->autoDump(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 480
    :cond_8
    invoke-direct {p0, p1}, Lcom/dsh/qiang/GrabService;->collect(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/util/List;

    move-result-object v1

    .line 481
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 482
    iget-wide v6, p0, Lcom/dsh/qiang/GrabService;->lastEmptyLog:J

    sub-long v6, v4, v6

    const-wide/16 v8, 0x1388

    cmp-long v6, v6, v8

    if-lez v6, :cond_b

    .line 483
    iput-wide v4, p0, Lcom/dsh/qiang/GrabService;->lastEmptyLog:J

    .line 484
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object p1

    .line 485
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u9875\u9762["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-nez p1, :cond_9

    const-string p1, "?"

    goto :goto_1

    :cond_9
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_1
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v4, "] \u7c7b\u540d="

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v4, p0, Lcom/dsh/qiang/GrabService;->curActivity:Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v4, " \u5c0f\u7a0b\u5e8f\u9875="

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 486
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->inMiniProgram()Z

    move-result v4

    if-eqz v4, :cond_a

    const-string v4, "\u662f"

    goto :goto_2

    :cond_a
    const-string v4, "\u5426"

    :goto_2
    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 485
    invoke-static {p1}, Lcom/dsh/qiang/GrabService;->pushLog(Ljava/lang/String;)V

    .line 488
    :cond_b
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_c

    return-void

    .line 491
    :cond_c
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 492
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/dsh/qiang/GrabService$Cand;

    .line 493
    iget-object v5, v4, Lcom/dsh/qiang/GrabService$Cand;->node:Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-direct {p0, v5}, Lcom/dsh/qiang/GrabService;->excludedReason(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v5

    .line 494
    if-nez v5, :cond_d

    .line 495
    invoke-interface {p1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 496
    :cond_d
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "ex"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v4, Lcom/dsh/qiang/GrabService$Cand;->text:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iget-object v4, v4, Lcom/dsh/qiang/GrabService$Cand;->rect:Landroid/graphics/Rect;

    invoke-direct {p0, v6, v4}, Lcom/dsh/qiang/GrabService;->record(Ljava/lang/String;Landroid/graphics/Rect;)Z

    move-result v4

    if-eqz v4, :cond_e

    .line 497
    sget v4, Lcom/dsh/qiang/GrabService;->skipped:I

    add-int/2addr v4, v3

    sput v4, Lcom/dsh/qiang/GrabService;->skipped:I

    .line 498
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u5df2\u8df3\u8fc7\uff1a"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/dsh/qiang/GrabService;->lastAction:Ljava/lang/String;

    .line 499
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u8df3\u8fc7\u4e00\u5355\uff08"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\uff09"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/dsh/qiang/GrabService;->pushLog(Ljava/lang/String;)V

    .line 501
    :cond_e
    :goto_4
    goto :goto_3

    .line 502
    :cond_f
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_10

    return-void

    .line 505
    :cond_10
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v4, "by_amount"

    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 506
    new-instance v1, Lcom/dsh/qiang/GrabService$4;

    invoke-direct {v1, p0}, Lcom/dsh/qiang/GrabService$4;-><init>(Lcom/dsh/qiang/GrabService;)V

    invoke-static {p1, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 514
    :cond_11
    if-eqz v0, :cond_14

    .line 515
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dsh/qiang/GrabService$Cand;

    .line 516
    iget-object v1, v0, Lcom/dsh/qiang/GrabService$Cand;->text:Ljava/lang/String;

    iget-object v2, v0, Lcom/dsh/qiang/GrabService$Cand;->rect:Landroid/graphics/Rect;

    invoke-direct {p0, v1, v2}, Lcom/dsh/qiang/GrabService;->record(Ljava/lang/String;Landroid/graphics/Rect;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 517
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u547d\u4e2d\u5019\u9009\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v0, Lcom/dsh/qiang/GrabService$Cand;->text:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/dsh/qiang/GrabService;->lastAction:Ljava/lang/String;

    .line 518
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u8bd5\u8fd0\u884c\u547d\u4e2d "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, v0, Lcom/dsh/qiang/GrabService$Cand;->amount:D

    invoke-direct {p0, v2, v3}, Lcom/dsh/qiang/GrabService;->fmt(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v0, v0, Lcom/dsh/qiang/GrabService$Cand;->text:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/dsh/qiang/GrabService;->pushLog(Ljava/lang/String;)V

    .line 520
    :cond_12
    goto :goto_5

    .line 521
    :cond_13
    return-void

    .line 524
    :cond_14
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u8ba4\u51fa "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u4e2a\u53ef\u62a2\uff0c\u6b63\u5728\u70b9\u7b2c\u4e00\u4e2a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/dsh/qiang/GrabService;->pushLog(Ljava/lang/String;)V

    .line 525
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/dsh/qiang/GrabService$Cand;

    invoke-direct {p0, p1}, Lcom/dsh/qiang/GrabService;->doClick(Lcom/dsh/qiang/GrabService$Cand;)V

    .line 526
    return-void
.end method

.method private setOn(Z)V
    .locals 2

    .line 1034
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "on"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1035
    return-void
.end method

.method private startVirtualDisplay()V
    .locals 14

    .line 124
    :try_start_0
    iget-object v0, p0, Lcom/dsh/qiang/GrabService;->mp:Landroid/media/projection/MediaProjection;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/dsh/qiang/GrabService;->capturing:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 125
    :cond_0
    invoke-virtual {p0}, Lcom/dsh/qiang/GrabService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 126
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iput v1, p0, Lcom/dsh/qiang/GrabService;->capW:I

    .line 127
    iget v1, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    iput v1, p0, Lcom/dsh/qiang/GrabService;->capH:I

    .line 128
    iget v2, p0, Lcom/dsh/qiang/GrabService;->capW:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    invoke-static {v2, v1, v4, v3}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object v1

    iput-object v1, p0, Lcom/dsh/qiang/GrabService;->reader:Landroid/media/ImageReader;

    .line 130
    iget-object v5, p0, Lcom/dsh/qiang/GrabService;->mp:Landroid/media/projection/MediaProjection;

    const-string v6, "qcap"

    iget v7, p0, Lcom/dsh/qiang/GrabService;->capW:I

    iget v8, p0, Lcom/dsh/qiang/GrabService;->capH:I

    iget v9, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    const/16 v10, 0x10

    iget-object v0, p0, Lcom/dsh/qiang/GrabService;->reader:Landroid/media/ImageReader;

    .line 132
    invoke-virtual {v0}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v11

    const/4 v12, 0x0

    const/4 v13, 0x0

    .line 130
    invoke-virtual/range {v5 .. v13}, Landroid/media/projection/MediaProjection;->createVirtualDisplay(Ljava/lang/String;IIIILandroid/view/Surface;Landroid/hardware/display/VirtualDisplay$Callback;Landroid/os/Handler;)Landroid/hardware/display/VirtualDisplay;

    move-result-object v0

    iput-object v0, p0, Lcom/dsh/qiang/GrabService;->vd:Landroid/hardware/display/VirtualDisplay;

    .line 133
    iput-boolean v4, p0, Lcom/dsh/qiang/GrabService;->capturing:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 136
    goto :goto_1

    .line 124
    :cond_1
    :goto_0
    return-void

    .line 134
    :catchall_0
    move-exception v0

    .line 135
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6062\u590d\u5f55\u5c4f\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/dsh/qiang/GrabService;->pushLog(Ljava/lang/String;)V

    .line 137
    :goto_1
    return-void
.end method

.method private tap(II)Z
    .locals 6

    .line 978
    :try_start_0
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 979
    int-to-float p1, p1

    int-to-float p2, p2

    invoke-virtual {v1, p1, p2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 980
    new-instance p1, Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x19

    move-object v0, p1

    invoke-direct/range {v0 .. v5}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJ)V

    .line 982
    new-instance p2, Landroid/accessibilityservice/GestureDescription$Builder;

    invoke-direct {p2}, Landroid/accessibilityservice/GestureDescription$Builder;-><init>()V

    invoke-virtual {p2, p1}, Landroid/accessibilityservice/GestureDescription$Builder;->addStroke(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/accessibilityservice/GestureDescription$Builder;->build()Landroid/accessibilityservice/GestureDescription;

    move-result-object p1

    .line 983
    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2, p2}, Lcom/dsh/qiang/GrabService;->dispatchGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 984
    :catchall_0
    move-exception p1

    .line 985
    const/4 p1, 0x0

    return p1
.end method

.method private textOf(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;
    .locals 2

    .line 1008
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 1009
    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1010
    :cond_0
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p1

    .line 1011
    if-eqz p1, :cond_1

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1012
    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private toast(Ljava/lang/String;)V
    .locals 2

    .line 1038
    iget-object v0, p0, Lcom/dsh/qiang/GrabService;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/dsh/qiang/GrabService$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/dsh/qiang/GrabService$$ExternalSyntheticLambda0;-><init>(Lcom/dsh/qiang/GrabService;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1039
    return-void
.end method

.method private writeFile(Ljava/lang/String;)V
    .locals 6

    .line 1087
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0, v0}, Lcom/dsh/qiang/GrabService;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 1088
    if-eqz v0, :cond_0

    .line 1089
    new-instance v1, Ljava/io/FileOutputStream;

    new-instance v2, Ljava/io/File;

    const-string v3, "grab.log"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-direct {v1, v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1090
    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1091
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    .line 1089
    :catchall_0
    move-exception p1

    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 1094
    :cond_0
    :goto_1
    goto :goto_2

    .line 1093
    :catchall_2
    move-exception p1

    .line 1096
    :goto_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 1097
    iget-wide v2, p0, Lcom/dsh/qiang/GrabService;->lastPublicLog:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x3e8

    cmp-long p1, v2, v4

    if-gez p1, :cond_1

    return-void

    .line 1098
    :cond_1
    iput-wide v0, p0, Lcom/dsh/qiang/GrabService;->lastPublicLog:J

    .line 1100
    :try_start_5
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1101
    const-string v0, "\u8bbe\u5907: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 1102
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  Android "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    .line 1103
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1104
    const-string v0, "\u65e0\u969c\u788d: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lcom/dsh/qiang/GrabService;->INSTANCE:Lcom/dsh/qiang/GrabService;

    if-eqz v2, :cond_2

    const-string v2, "\u5df2\u8fde\u63a5"

    goto :goto_3

    :cond_2
    const-string v2, "\u672a\u8fde\u63a5"

    :goto_3
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "  \u8fd0\u884c: "

    .line 1105
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "on"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_3

    const-string v2, "\u662f"

    goto :goto_4

    :cond_3
    const-string v2, "\u5426"

    :goto_4
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "  \u8bd5\u8fd0\u884c: "

    .line 1106
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "dry"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_4

    const-string v2, "\u662f"

    goto :goto_5

    :cond_4
    const-string v2, "\u5426"

    :goto_5
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1107
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1108
    const-string v0, "\u8ba1\u6570: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v2, Lcom/dsh/qiang/GrabService;->count:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v2, 0x2f

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->limit()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "  \u8df3\u8fc7: "

    .line 1109
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v2, Lcom/dsh/qiang/GrabService;->skipped:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1110
    const-string v0, "\u5173\u952e\u8bcd: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "kw"

    const-string v4, ""

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1111
    const-string v0, "----------------------------------------\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1112
    sget-object v0, Lcom/dsh/qiang/GrabService;->LOGS:Ljava/util/List;

    monitor-enter v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    .line 1113
    :try_start_6
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_6

    .line 1114
    :cond_5
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    .line 1115
    :try_start_7
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 1116
    const-string v0, "grab_log.txt"

    invoke-direct {p0, v0}, Lcom/dsh/qiang/GrabService;->ensurePublicFile(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 1117
    if-eqz v0, :cond_8

    .line 1118
    invoke-virtual {p0}, Lcom/dsh/qiang/GrabService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "wt"

    invoke-virtual {v1, v0, v2}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    .line 1119
    if-eqz v0, :cond_7

    :try_start_8
    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write([B)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_8

    .line 1118
    :catchall_3
    move-exception p1

    if-eqz v0, :cond_6

    :try_start_9
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    goto :goto_7

    :catchall_4
    move-exception v0

    :try_start_a
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_7
    throw p1

    .line 1120
    :cond_7
    :goto_8
    if-eqz v0, :cond_8

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    .line 1123
    :cond_8
    goto :goto_9

    .line 1114
    :catchall_5
    move-exception p1

    :try_start_b
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    :try_start_c
    throw p1
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    .line 1122
    :catchall_6
    move-exception p1

    .line 1124
    :goto_9
    return-void
.end method


# virtual methods
.method public captureTest()Ljava/lang/String;
    .locals 21

    .line 216
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/dsh/qiang/GrabService;->mp:Landroid/media/projection/MediaProjection;

    if-nez v0, :cond_0

    .line 217
    const-string v0, "\u8fd8\u6ca1\u6388\u6743\u5f55\u5c4f\u3002\u5148\u70b9\u300c\u2460 \u6388\u6743\u5f55\u5c4f\u300d\u3002"

    return-object v0

    .line 219
    :cond_0
    iget-boolean v0, v1, Lcom/dsh/qiang/GrabService;->capturing:Z

    if-eqz v0, :cond_13

    iget-object v0, v1, Lcom/dsh/qiang/GrabService;->reader:Landroid/media/ImageReader;

    if-nez v0, :cond_1

    goto/16 :goto_b

    .line 222
    :cond_1
    nop

    .line 224
    :try_start_0
    invoke-virtual {v0}, Landroid/media/ImageReader;->acquireLatestImage()Landroid/media/Image;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 225
    if-nez v2, :cond_3

    :try_start_1
    const-string v3, "\u622a\u4e0d\u5230\u753b\u9762\uff08\u53ef\u80fd\u521a\u542f\u52a8\uff0c\u518d\u70b9\u4e00\u6b21\uff09"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 272
    if-eqz v2, :cond_2

    :try_start_2
    invoke-virtual {v2}, Landroid/media/Image;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 225
    :cond_2
    :goto_0
    return-object v3

    .line 226
    :cond_3
    :try_start_3
    invoke-virtual {v2}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v0

    const/4 v3, 0x0

    aget-object v0, v0, v3

    .line 227
    invoke-virtual {v0}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 228
    invoke-virtual {v0}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v5

    .line 229
    invoke-virtual {v0}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v0

    .line 230
    invoke-virtual {v2}, Landroid/media/Image;->getWidth()I

    move-result v6

    iget v7, v1, Lcom/dsh/qiang/GrabService;->capW:I

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 231
    invoke-virtual {v2}, Landroid/media/Image;->getHeight()I

    move-result v7

    iget v8, v1, Lcom/dsh/qiang/GrabService;->capH:I

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 233
    nop

    .line 234
    nop

    .line 235
    nop

    .line 236
    const-wide/16 v9, 0x0

    move v11, v3

    move v12, v11

    move v13, v12

    move v15, v13

    const/16 v14, 0xff

    :goto_1
    if-ge v11, v7, :cond_b

    .line 237
    mul-int v17, v11, v5

    .line 238
    const/4 v8, 0x0

    :goto_2
    if-ge v8, v6, :cond_a

    .line 239
    mul-int v18, v8, v0

    move/from16 v19, v0

    add-int v0, v17, v18

    .line 240
    add-int/lit8 v1, v0, 0x3

    move/from16 v18, v5

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v5

    if-lt v1, v5, :cond_4

    move/from16 v16, v6

    move/from16 v20, v7

    goto :goto_3

    .line 241
    :cond_4
    invoke-virtual {v4, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v1

    const/16 v5, 0xff

    and-int/2addr v1, v5

    .line 242
    add-int/lit8 v5, v0, 0x1

    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v5

    move/from16 v20, v7

    const/16 v7, 0xff

    and-int/2addr v5, v7

    .line 243
    add-int/lit8 v0, v0, 0x2

    invoke-virtual {v4, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    and-int/2addr v0, v7

    .line 244
    add-int/lit8 v12, v12, 0x1

    .line 245
    add-int v16, v1, v5

    add-int v16, v16, v0

    div-int/lit8 v7, v16, 0x3

    .line 246
    move/from16 v16, v6

    int-to-long v6, v7

    add-long/2addr v9, v6

    .line 247
    const/16 v6, 0x14

    if-gt v1, v6, :cond_5

    if-gt v5, v6, :cond_5

    if-le v0, v6, :cond_6

    :cond_5
    add-int/lit8 v13, v13, 0x1

    .line 248
    :cond_6
    if-ge v1, v14, :cond_7

    move v14, v1

    .line 249
    :cond_7
    if-le v1, v15, :cond_8

    move v15, v1

    .line 250
    :cond_8
    const/16 v6, 0xc8

    if-le v0, v6, :cond_9

    const/16 v0, 0x5f

    if-le v5, v0, :cond_9

    const/16 v6, 0xa5

    if-ge v5, v6, :cond_9

    const/16 v5, 0x1e

    if-le v1, v5, :cond_9

    if-ge v1, v0, :cond_9

    add-int/lit8 v3, v3, 0x1

    .line 238
    :cond_9
    :goto_3
    add-int/lit8 v8, v8, 0x8

    move-object/from16 v1, p0

    move/from16 v6, v16

    move/from16 v5, v18

    move/from16 v0, v19

    move/from16 v7, v20

    goto :goto_2

    .line 236
    :cond_a
    move/from16 v19, v0

    move/from16 v18, v5

    move/from16 v16, v6

    move/from16 v20, v7

    add-int/lit8 v11, v11, 0x8

    move-object/from16 v1, p0

    goto :goto_1

    .line 253
    :cond_b
    move/from16 v16, v6

    move/from16 v20, v7

    if-nez v12, :cond_d

    const-string v1, "\u622a\u4e0d\u5230\u753b\u9762\uff08\u753b\u9762\u4e3a\u7a7a\uff09"
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 272
    if-eqz v2, :cond_c

    :try_start_4
    invoke-virtual {v2}, Landroid/media/Image;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    .line 253
    :cond_c
    :goto_4
    return-object v1

    .line 254
    :cond_d
    mul-int/lit8 v13, v13, 0x64

    :try_start_5
    div-int/2addr v13, v12

    .line 255
    int-to-long v0, v12

    div-long/2addr v9, v0

    long-to-int v0, v9

    .line 257
    const/4 v1, 0x5

    if-ge v13, v1, :cond_e

    const-string v1, "\u26a0 \u57fa\u672c\u5168\u9ed1 \u2014\u2014 \u5fae\u4fe1\u53ef\u80fd\u5c4f\u853d\u4e86\u5f55\u5c4f"

    goto :goto_5

    .line 258
    :cond_e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u2713 \u80fd\u770b\u6e05\u5c4f\u5e55\uff08\u6e05\u6670\u5ea6 "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "%\uff09"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 260
    :goto_5
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 261
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v5, 0xa

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 262
    const-string v1, "\u753b\u9762 "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v6, v16

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v6, 0x78

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v6, v20

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 263
    const-string v1, "\u5e73\u5747\u4eae\u5ea6 "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff08\u6570\u5b57\u5927\u5c31\u6b63\u5e38\uff09\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 264
    const-string v0, "\u84dd\u8272\u6309\u94ae "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u4e2a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 265
    const/16 v1, 0xc8

    if-le v3, v1, :cond_f

    const-string v1, "\uff08\u591f\uff0c\u80fd\u8ba4\u51fa\u6309\u94ae\uff09"

    goto :goto_6

    :cond_f
    const-string v1, "\uff08\u6b63\u5e38\uff0c\u5f53\u524d\u9875\u9762\u6ca1\u6709\u6309\u94ae\uff09"

    :goto_6
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 266
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 267
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u622a\u5c4f\u81ea\u68c0\uff1a"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\n"

    const-string v4, " | "

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/dsh/qiang/GrabService;->pushLog(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 268
    nop

    .line 272
    if-eqz v2, :cond_10

    :try_start_6
    invoke-virtual {v2}, Landroid/media/Image;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_7

    :catchall_2
    move-exception v0

    .line 268
    :cond_10
    :goto_7
    return-object v1

    .line 269
    :catchall_3
    move-exception v0

    goto :goto_8

    :catchall_4
    move-exception v0

    const/4 v2, 0x0

    .line 270
    :goto_8
    :try_start_7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u622a\u5c4f\u51fa\u9519\uff1a"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    .line 272
    if-eqz v2, :cond_11

    :try_start_8
    invoke-virtual {v2}, Landroid/media/Image;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    goto :goto_9

    :catchall_5
    move-exception v0

    .line 270
    :cond_11
    :goto_9
    return-object v1

    .line 272
    :catchall_6
    move-exception v0

    move-object v1, v0

    if-eqz v2, :cond_12

    :try_start_9
    invoke-virtual {v2}, Landroid/media/Image;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_7

    goto :goto_a

    :catchall_7
    move-exception v0

    .line 273
    :cond_12
    :goto_a
    throw v1

    .line 220
    :cond_13
    :goto_b
    const-string v0, "\u5f55\u5c4f\u5904\u4e8e\u6682\u505c\u72b6\u6001\uff08\u4e0d\u5728\u5fae\u4fe1\u91cc\uff09\u3002\u5207\u5230\u5fae\u4fe1\u518d\u70b9\u4e00\u6b21\u3002"

    return-object v0
.end method

.method public diagnose()Ljava/lang/String;
    .locals 8

    .line 810
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 811
    const-string v1, "\u65e0\u969c\u788d\u670d\u52a1\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/dsh/qiang/GrabService;->INSTANCE:Lcom/dsh/qiang/GrabService;

    if-eqz v2, :cond_0

    const-string v2, "\u5df2\u8fde\u63a5 \u2713"

    goto :goto_0

    :cond_0
    const-string v2, "\u672a\u8fde\u63a5 \u2717"

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 813
    invoke-virtual {p0}, Lcom/dsh/qiang/GrabService;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    .line 814
    if-nez v1, :cond_1

    .line 815
    const-string v1, "\u5f53\u524d\u754c\u9762\uff1a\u8bfb\u4e0d\u5230 \u2717\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 816
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 818
    :cond_1
    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v3

    .line 819
    if-nez v3, :cond_2

    const-string v3, "?"

    goto :goto_1

    :cond_2
    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .line 820
    :goto_1
    const-string v4, "\u5f53\u524d\u754c\u9762\uff1a"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 821
    const-string v4, "com.tencent.mm"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 822
    const-string v1, "\n\u26a0 \u73b0\u5728\u4e0d\u5728\u5fae\u4fe1\u91cc\u3002\u8bf7\u6253\u5f00\u5fae\u4fe1 \u2192 \u4eca\u65e5\u6821\u679c \u2192 \u4e92\u52a9\u9875\uff0c\u518d\u70b9\u4e00\u6b21\u8bca\u65ad\u3002"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 823
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 826
    :cond_3
    const-string v3, "\u5728\u65f6\u95f4\u8303\u56f4\u5185\uff1a"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->inTimeWindow()Z

    move-result v4

    if-eqz v4, :cond_4

    const-string v4, "\u662f"

    goto :goto_2

    :cond_4
    const-string v4, "\u5426\uff08\u5f53\u524d\u4e0d\u5728\u8bbe\u5b9a\u65f6\u6bb5\uff09"

    :goto_2
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 828
    invoke-direct {p0, v1}, Lcom/dsh/qiang/GrabService;->collect(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/util/List;

    move-result-object v1

    .line 829
    const-string v3, "\u5c4f\u5e55\u4e0a\u300c"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->prefs()Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v5, "kw"

    const-string v6, "\u62a2\u5355"

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 830
    const-string v4, "\u300d\u7c7b\u6309\u94ae\uff1a"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u4e2a\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 831
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_7

    .line 832
    nop

    .line 833
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v3, 0x0

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/dsh/qiang/GrabService$Cand;

    .line 834
    add-int/lit8 v5, v3, 0x1

    const/4 v6, 0x3

    if-lt v3, v6, :cond_5

    goto :goto_4

    .line 835
    :cond_5
    const-string v3, "  \u00b7 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v6, v4, Lcom/dsh/qiang/GrabService$Cand;->amount:D

    invoke-direct {p0, v6, v7}, Lcom/dsh/qiang/GrabService;->fmt(D)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "  "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v4, Lcom/dsh/qiang/GrabService$Cand;->text:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 836
    move v3, v5

    goto :goto_3

    .line 837
    :cond_6
    :goto_4
    const-string v1, "\n\u7ed3\u8bba\uff1a\u8bfb\u5f97\u5230\u6309\u94ae\uff0c\u53ef\u4ee5\u7528 \u2713"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 838
    goto :goto_5

    .line 839
    :cond_7
    const-string v1, "\n\u7ed3\u8bba\uff1a\u8bfb\u4e0d\u5230\u6309\u94ae \u2717\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 840
    const-string v1, "\u53ef\u80fd\u539f\u56e0\uff1a\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 841
    const-string v1, "1. \u4e0d\u5728\u4e92\u52a9\u9875\uff08\u5148\u5728\u5fae\u4fe1\u91cc\u6253\u5f00\u4e92\u52a9\u9875\uff09\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 842
    const-string v1, "2. \u6309\u94ae\u6587\u5b57\u4e0d\u662f\u300c"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u300d\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 843
    const-string v1, "3. \u5c0f\u7a0b\u5e8f\u4e0d\u5411\u7cfb\u7edf\u66b4\u9732\u63a7\u4ef6\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 844
    const-string v1, "\u5efa\u8bae\u70b9\u300c\u628a\u770b\u5230\u7684\u753b\u9762\u5bfc\u51fa\u6765\u300d\u53d1\u7ed9\u6211\u3002"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 846
    :goto_5
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public dumpTexts()V
    .locals 14

    .line 1163
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1164
    invoke-virtual {p0}, Lcom/dsh/qiang/GrabService;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    .line 1165
    if-nez v1, :cond_0

    .line 1166
    const-string v1, "root=null\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1167
    const-string v1, "\u8bb0\u5f55\u6587\u5b57\uff1a\u8bfb\u4e0d\u5230\u754c\u9762"

    invoke-static {v1}, Lcom/dsh/qiang/GrabService;->pushLog(Ljava/lang/String;)V

    goto/16 :goto_4

    .line 1169
    :cond_0
    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v2

    .line 1170
    const-string v3, "\u754c\u9762: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-nez v2, :cond_1

    const-string v2, "?"

    goto :goto_0

    :cond_1
    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1171
    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    .line 1172
    invoke-virtual {v2, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 1173
    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    .line 1174
    :goto_1
    invoke-virtual {v2}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v6

    const/16 v7, 0xa

    const/16 v8, 0x2c

    const-string v9, ""

    if-nez v6, :cond_7

    const/16 v6, 0x320

    if-ge v4, v6, :cond_7

    const/16 v6, 0x78

    if-ge v5, v6, :cond_7

    .line 1175
    add-int/lit8 v4, v4, 0x1

    .line 1176
    invoke-virtual {v2}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 1177
    if-nez v6, :cond_2

    goto :goto_1

    .line 1178
    :cond_2
    invoke-direct {p0, v6}, Lcom/dsh/qiang/GrabService;->textOf(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v10

    .line 1179
    if-eqz v10, :cond_4

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    if-lez v11, :cond_4

    .line 1180
    invoke-direct {p0, v6}, Lcom/dsh/qiang/GrabService;->bounds(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/graphics/Rect;

    move-result-object v11

    .line 1181
    const/16 v12, 0x5b

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v12

    iget v13, v11, Landroid/graphics/Rect;->left:I

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v11, v11, Landroid/graphics/Rect;->top:I

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v11, "] "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 1182
    invoke-virtual {v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v11

    if-eqz v11, :cond_3

    const-string v9, "*\u53ef\u70b9* "

    :cond_3
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 1183
    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1184
    add-int/lit8 v5, v5, 0x1

    .line 1186
    :cond_4
    invoke-virtual {v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v7

    .line 1187
    move v8, v3

    :goto_2
    if-ge v8, v7, :cond_6

    .line 1188
    invoke-virtual {v6, v8}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v9

    .line 1189
    if-eqz v9, :cond_5

    invoke-virtual {v2, v9}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 1187
    :cond_5
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 1191
    :cond_6
    goto :goto_1

    .line 1192
    :cond_7
    const-string v2, "\n\uff08\u5171 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u6761\u6587\u5b57\uff09\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1194
    invoke-direct {p0, v1}, Lcom/dsh/qiang/GrabService;->collect(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/util/List;

    move-result-object v1

    .line 1195
    const-string v2, "\u5339\u914d\u5173\u952e\u8bcd\u300c"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->prefs()Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "kw"

    invoke-interface {v3, v4, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1196
    const-string v3, "\u300d\u7684\u5019\u9009: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u4e2a\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1197
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/dsh/qiang/GrabService$Cand;

    .line 1198
    const-string v4, "  \u5019\u9009 "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v6, v3, Lcom/dsh/qiang/GrabService$Cand;->text:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " @"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v6, v3, Lcom/dsh/qiang/GrabService$Cand;->rect:Landroid/graphics/Rect;

    iget v6, v6, Landroid/graphics/Rect;->left:I

    .line 1199
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v3, v3, Lcom/dsh/qiang/GrabService$Cand;->rect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1200
    goto :goto_3

    .line 1201
    :cond_8
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u8bb0\u5f55\u6587\u5b57\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u6761\uff0c\u5019\u9009 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u4e2a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/dsh/qiang/GrabService;->pushLog(Ljava/lang/String;)V

    .line 1203
    :goto_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u5c4f\u5e55\u6587\u5b57"

    const-string v2, "screen_text"

    invoke-direct {p0, v2, v0, v1}, Lcom/dsh/qiang/GrabService;->saveTxt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1204
    return-void
.end method

.method public dumpToFile()V
    .locals 3

    .line 1154
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1155
    invoke-virtual {p0}, Lcom/dsh/qiang/GrabService;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    .line 1156
    if-nez v1, :cond_0

    const-string v1, "root=null\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1157
    :cond_0
    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/dsh/qiang/GrabService;->dumpNode(Landroid/view/accessibility/AccessibilityNodeInfo;ILjava/lang/StringBuilder;)V

    .line 1158
    :goto_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u754c\u9762\u7ed3\u6784"

    const-string v2, "ui"

    invoke-direct {p0, v2, v0, v1}, Lcom/dsh/qiang/GrabService;->saveTxt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1159
    return-void
.end method

.method synthetic lambda$toast$0$com-dsh-qiang-GrabService(Ljava/lang/String;)V
    .locals 2

    .line 1038
    invoke-virtual {p0}, Lcom/dsh/qiang/GrabService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public onAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 6

    .line 418
    :try_start_0
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v0

    const/16 v1, 0x20

    if-ne v0, v1, :cond_0

    .line 419
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getClassName()Ljava/lang/CharSequence;

    move-result-object p1

    .line 420
    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_0

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android."

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    iput-object p1, p0, Lcom/dsh/qiang/GrabService;->curActivity:Ljava/lang/String;

    .line 422
    :cond_0
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->prefs()Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "on"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_1

    return-void

    .line 423
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 424
    iget-wide v2, p0, Lcom/dsh/qiang/GrabService;->lastScan:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x19

    cmp-long p1, v2, v4

    if-gez p1, :cond_2

    return-void

    .line 425
    :cond_2
    iput-wide v0, p0, Lcom/dsh/qiang/GrabService;->lastScan:J

    .line 426
    invoke-virtual {p0}, Lcom/dsh/qiang/GrabService;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    .line 427
    if-nez p1, :cond_3

    return-void

    .line 428
    :cond_3
    invoke-direct {p0, p1}, Lcom/dsh/qiang/GrabService;->scan(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 430
    goto :goto_0

    .line 429
    :catchall_0
    move-exception p1

    .line 431
    :goto_0
    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 407
    iget-object v0, p0, Lcom/dsh/qiang/GrabService;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/dsh/qiang/GrabService;->refreshTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 408
    iget-object v0, p0, Lcom/dsh/qiang/GrabService;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/dsh/qiang/GrabService;->blindTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 409
    iget-object v0, p0, Lcom/dsh/qiang/GrabService;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/dsh/qiang/GrabService;->capTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 410
    invoke-virtual {p0}, Lcom/dsh/qiang/GrabService;->stopCapture()V

    .line 411
    const/4 v0, 0x0

    sput-object v0, Lcom/dsh/qiang/GrabService;->INSTANCE:Lcom/dsh/qiang/GrabService;

    .line 412
    invoke-super {p0}, Landroid/accessibilityservice/AccessibilityService;->onDestroy()V

    .line 413
    return-void
.end method

.method public onInterrupt()V
    .locals 0

    .line 435
    return-void
.end method

.method protected onServiceConnected()V
    .locals 4

    .line 370
    invoke-super {p0}, Landroid/accessibilityservice/AccessibilityService;->onServiceConnected()V

    .line 371
    sput-object p0, Lcom/dsh/qiang/GrabService;->INSTANCE:Lcom/dsh/qiang/GrabService;

    .line 372
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->applyServiceInfo()V

    .line 373
    iget-object v0, p0, Lcom/dsh/qiang/GrabService;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/dsh/qiang/GrabService;->refreshTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 374
    iget-object v0, p0, Lcom/dsh/qiang/GrabService;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/dsh/qiang/GrabService;->refreshTask:Ljava/lang/Runnable;

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 375
    iget-object v0, p0, Lcom/dsh/qiang/GrabService;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/dsh/qiang/GrabService;->blindTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 376
    iget-object v0, p0, Lcom/dsh/qiang/GrabService;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/dsh/qiang/GrabService;->blindTask:Ljava/lang/Runnable;

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 377
    iget-object v0, p0, Lcom/dsh/qiang/GrabService;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/dsh/qiang/GrabService;->capTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 378
    iget-object v0, p0, Lcom/dsh/qiang/GrabService;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/dsh/qiang/GrabService;->capTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 379
    sget v0, Lcom/dsh/qiang/GrabService;->pendingResultCode:I

    if-ltz v0, :cond_0

    sget-object v0, Lcom/dsh/qiang/GrabService;->pendingData:Landroid/content/Intent;

    if-eqz v0, :cond_0

    .line 380
    sget v0, Lcom/dsh/qiang/GrabService;->pendingResultCode:I

    sget-object v1, Lcom/dsh/qiang/GrabService;->pendingData:Landroid/content/Intent;

    invoke-virtual {p0, v0, v1}, Lcom/dsh/qiang/GrabService;->startCapture(ILandroid/content/Intent;)V

    .line 381
    const/4 v0, -0x1

    sput v0, Lcom/dsh/qiang/GrabService;->pendingResultCode:I

    .line 382
    const/4 v0, 0x0

    sput-object v0, Lcom/dsh/qiang/GrabService;->pendingData:Landroid/content/Intent;

    .line 384
    :cond_0
    const-string v0, "\u670d\u52a1\u5df2\u8fde\u63a5"

    invoke-static {v0}, Lcom/dsh/qiang/GrabService;->pushLog(Ljava/lang/String;)V

    .line 385
    return-void
.end method

.method public startCapture(ILandroid/content/Intent;)V
    .locals 1

    .line 107
    :try_start_0
    iget-boolean v0, p0, Lcom/dsh/qiang/GrabService;->capturing:Z

    if-eqz v0, :cond_0

    return-void

    .line 108
    :cond_0
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->ensureForeground()V

    .line 109
    const-string v0, "media_projection"

    invoke-virtual {p0, v0}, Lcom/dsh/qiang/GrabService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/projection/MediaProjectionManager;

    iput-object v0, p0, Lcom/dsh/qiang/GrabService;->mpm:Landroid/media/projection/MediaProjectionManager;

    .line 110
    invoke-virtual {v0, p1, p2}, Landroid/media/projection/MediaProjectionManager;->getMediaProjection(ILandroid/content/Intent;)Landroid/media/projection/MediaProjection;

    move-result-object p1

    iput-object p1, p0, Lcom/dsh/qiang/GrabService;->mp:Landroid/media/projection/MediaProjection;

    .line 111
    if-nez p1, :cond_1

    .line 112
    const-string p1, "\u5f55\u5c4f\uff1a\u6388\u6743\u5931\u8d25"

    invoke-static {p1}, Lcom/dsh/qiang/GrabService;->pushLog(Ljava/lang/String;)V

    .line 113
    return-void

    .line 115
    :cond_1
    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->startVirtualDisplay()V

    invoke-direct {p0}, Lcom/dsh/qiang/GrabService;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string p1, "cap_on"

    const/4 p2, 0x1

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 116
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u5f55\u5c4f\u5df2\u5c31\u7eea "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/dsh/qiang/GrabService;->capW:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "x"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/dsh/qiang/GrabService;->capH:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/dsh/qiang/GrabService;->pushLog(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 119
    goto :goto_0

    .line 117
    :catchall_0
    move-exception p1

    .line 118
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u5f55\u5c4f\u542f\u52a8\u5931\u8d25\uff1a"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/dsh/qiang/GrabService;->pushLog(Ljava/lang/String;)V

    .line 120
    :goto_0
    return-void
.end method

.method public stopCapture()V
    .locals 1

    .line 149
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dsh/qiang/GrabService;->capturing:Z

    .line 150
    :try_start_0
    iget-object v0, p0, Lcom/dsh/qiang/GrabService;->vd:Landroid/hardware/display/VirtualDisplay;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/hardware/display/VirtualDisplay;->release()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 151
    :cond_0
    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/dsh/qiang/GrabService;->reader:Landroid/media/ImageReader;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/media/ImageReader;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    .line 152
    :cond_1
    :goto_1
    :try_start_2
    iget-object v0, p0, Lcom/dsh/qiang/GrabService;->mp:Landroid/media/projection/MediaProjection;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/media/projection/MediaProjection;->stop()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v0

    .line 153
    :cond_2
    :goto_2
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dsh/qiang/GrabService;->vd:Landroid/hardware/display/VirtualDisplay;

    iput-object v0, p0, Lcom/dsh/qiang/GrabService;->reader:Landroid/media/ImageReader;

    iput-object v0, p0, Lcom/dsh/qiang/GrabService;->mp:Landroid/media/projection/MediaProjection;

    .line 154
    return-void
.end method
