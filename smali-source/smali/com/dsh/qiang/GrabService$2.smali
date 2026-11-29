.class Lcom/dsh/qiang/GrabService$2;
.super Ljava/lang/Object;
.source "GrabService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dsh/qiang/GrabService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dsh/qiang/GrabService;


# direct methods
.method constructor <init>(Lcom/dsh/qiang/GrabService;)V
    .locals 0

    .line 320
    iput-object p1, p0, Lcom/dsh/qiang/GrabService$2;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 324
    const-string v0, ","

    const-string v1, "\u5b9a\u70b9\u70b9\u51fb #"

    :try_start_0
    iget-object v2, p0, Lcom/dsh/qiang/GrabService$2;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-static {v2}, Lcom/dsh/qiang/GrabService;->access$300(Lcom/dsh/qiang/GrabService;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "on"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/dsh/qiang/GrabService$2;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-static {v2}, Lcom/dsh/qiang/GrabService;->access$300(Lcom/dsh/qiang/GrabService;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "blind_on"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 325
    iget-object v2, p0, Lcom/dsh/qiang/GrabService$2;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-virtual {v2}, Lcom/dsh/qiang/GrabService;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 326
    nop

    .line 328
    const/4 v3, 0x1

    if-nez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    :try_start_1
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v2

    .line 329
    :goto_0
    if-eqz v2, :cond_1

    const-string v5, "com.tencent.mm"

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v2, :cond_1

    move v2, v3

    goto :goto_1

    :cond_1
    move v2, v4

    .line 331
    :goto_1
    goto :goto_2

    .line 330
    :catchall_0
    move-exception v2

    move v2, v4

    .line 332
    :goto_2
    if-eqz v2, :cond_2

    :try_start_2
    sget v2, Lcom/dsh/qiang/GrabService;->count:I

    iget-object v5, p0, Lcom/dsh/qiang/GrabService$2;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-static {v5}, Lcom/dsh/qiang/GrabService;->access$500(Lcom/dsh/qiang/GrabService;)I

    move-result v5

    if-ge v2, v5, :cond_2

    iget-object v2, p0, Lcom/dsh/qiang/GrabService$2;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-static {v2}, Lcom/dsh/qiang/GrabService;->access$600(Lcom/dsh/qiang/GrabService;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 333
    iget-object v2, p0, Lcom/dsh/qiang/GrabService$2;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-static {v2}, Lcom/dsh/qiang/GrabService;->access$300(Lcom/dsh/qiang/GrabService;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v5, "blind_x"

    const/16 v6, 0x3b7

    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 334
    iget-object v5, p0, Lcom/dsh/qiang/GrabService$2;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-static {v5}, Lcom/dsh/qiang/GrabService;->access$300(Lcom/dsh/qiang/GrabService;)Landroid/content/SharedPreferences;

    move-result-object v5

    const-string v6, "blind_y"

    const/16 v7, 0x312

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    .line 335
    iget-object v6, p0, Lcom/dsh/qiang/GrabService$2;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-static {v6, v2, v5}, Lcom/dsh/qiang/GrabService;->access$1100(Lcom/dsh/qiang/GrabService;II)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 336
    sget v6, Lcom/dsh/qiang/GrabService;->count:I

    add-int/2addr v6, v3

    sput v6, Lcom/dsh/qiang/GrabService;->count:I

    .line 337
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget v6, Lcom/dsh/qiang/GrabService;->count:I

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " ("

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, ")"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/dsh/qiang/GrabService;->lastAction:Ljava/lang/String;

    .line 338
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v3, Lcom/dsh/qiang/GrabService;->count:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " @"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/dsh/qiang/GrabService;->pushLog(Ljava/lang/String;)V

    .line 339
    iget-object v0, p0, Lcom/dsh/qiang/GrabService$2;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-static {v0}, Lcom/dsh/qiang/GrabService;->access$800(Lcom/dsh/qiang/GrabService;)V

    .line 340
    sget v0, Lcom/dsh/qiang/GrabService;->count:I

    iget-object v1, p0, Lcom/dsh/qiang/GrabService$2;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-static {v1}, Lcom/dsh/qiang/GrabService;->access$500(Lcom/dsh/qiang/GrabService;)I

    move-result v1

    if-lt v0, v1, :cond_2

    .line 341
    iget-object v0, p0, Lcom/dsh/qiang/GrabService$2;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-static {v0, v4}, Lcom/dsh/qiang/GrabService;->access$900(Lcom/dsh/qiang/GrabService;Z)V

    .line 342
    const-string v0, "\u5df2\u8fbe\u4e0a\u9650\uff0c\u81ea\u52a8\u505c\u6b62"

    invoke-static {v0}, Lcom/dsh/qiang/GrabService;->pushLog(Ljava/lang/String;)V

    .line 343
    iget-object v0, p0, Lcom/dsh/qiang/GrabService$2;->this$0:Lcom/dsh/qiang/GrabService;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u5230 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/dsh/qiang/GrabService$2;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-static {v2}, Lcom/dsh/qiang/GrabService;->access$500(Lcom/dsh/qiang/GrabService;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u5355\u4e0a\u9650"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/dsh/qiang/GrabService;->access$1200(Lcom/dsh/qiang/GrabService;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 349
    :cond_2
    goto :goto_3

    .line 348
    :catchall_1
    move-exception v0

    .line 350
    :goto_3
    iget-object v0, p0, Lcom/dsh/qiang/GrabService$2;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-static {v0}, Lcom/dsh/qiang/GrabService;->access$1000(Lcom/dsh/qiang/GrabService;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/dsh/qiang/GrabService$2;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-static {v1}, Lcom/dsh/qiang/GrabService;->access$300(Lcom/dsh/qiang/GrabService;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "blind_ms"

    const/16 v3, 0x4b0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    const/16 v2, 0x190

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 351
    return-void
.end method
