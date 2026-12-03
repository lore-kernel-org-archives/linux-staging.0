Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309242;
	b=UQdfcw9ZwA5A8485nudYlfYyZfWAO/5dKZdRHrLK3TXyOlSI7W54MRXgb9YFVar+BbUV
	 T4nXsK9jNOI2c/cL0hwmMTvSysWIElk7E6vRkDmb/IZzbTXhRc37z1tQ63f7muvqdDK1e
	 ZWhI1U3DCzVmj5O5n0o2QXn5xAy6bYYyv+iCKzT3AhoFf9U8jjnV6/0AvIuW5TenbbZJK
	 w4YO6xVMKzicqW62SxbasN3xL5OCkCM72QP7OhCmO78YvzeYd4kruOPJOa0DUDPnpeDiM
	 kFNoefzlx12tHAN3QD7JQ+lYalJAbUkysC645jAXwXTulvAAH9QsI05+b5/Ig2Ysvcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tbrvvShPFWkUbOxLf2XrQWk/z/B4DNzkcxd0twer7mg=;
	b=sNqEZXh7tldzOkArH/HDtm2Yt1ZFO3wDI4VeWruHigN5tmUyJXPCCPjEm3MExQlrQgvq
	 LzJ0UfYi3W7Dzwo53kk9jAS1ZRpDVEbZw6QtJQ2Wvj5BaBpuu2UDBbPSPuWS/WiRnS3E1
	 AGyenrIi40C+AVQCgzPcnAMKzVEoCFQHdiTOj4Mf8vGBs/JI4WoJ69aQtyENJQu4qC/ap
	 Yc+Ml9FOy6pSngDlTg8h5YiZbxr02/Y5A1N/qdoEKAXwOOTUCjtU/XSPCTplz8yTQdtjN
	 JE/Pk1x/C9XJzL8yMJb/j+v26ioWAd1wDKxv+rxLWcJWbLRlQ0uxdjdGmm+HFYU7b8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NCZn0YpT;
	arc=none smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DFEE606A32C
	for <linux-staging@lists.linux.dev>; Thu,  3 Dec 2026 14:47:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DFEE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NCZn0YpT
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3ae2fb3fe2fso132514691fa.2
        for <linux-staging@lists.linux.dev>; Thu, 03 Dec 2026 06:47:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796309240; x=1796914040; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tbrvvShPFWkUbOxLf2XrQWk/z/B4DNzkcxd0twer7mg=;
        b=NCZn0YpTbuNFO6lOIqMU47UFQErnCaMiiWnCPHzf0DrBtoFnSlJdxvUmunX/z8gAJP
         LMD3s7bz0Va2bvxb02K04Srq9c8yCs4ptQWp+tP1QL2kwNqCobiMSN//p6RiU+nvpg0p
         /a5ElZmuz8Z5urePi53rWeEUo6dTCi4bNB4UuuAO/BVwNVUB92TbU/hpwUZBJ7IgBzYA
         dPUuRx/VzuZqttLJAdEjzOkqHz68XJD0ryeDaQn3AVwlK3OGQuvOwUAEC2WyJYerbAuR
         0jv0yPNnweHv7zpSlvZsObP+No0lRevoc/Oy645Z9UZpK2lJxE3dXKP8gDaFTeRoS6Ep
         HWyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309240; x=1796914040;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tbrvvShPFWkUbOxLf2XrQWk/z/B4DNzkcxd0twer7mg=;
        b=sjoBWGIYiGB6jQ8hhgxX9zfV0bPuQVsfsn1GIXuAxgIbhnxcwHqpXr4rBIwFC9GDoB
         TZdCTF79VZsnuNfC3dHqCQ+KwCqWDEJFcwoxUsroCoK0N5OvRNEUz1j3emI5u6MEI2g6
         7CIYsbPK01Ta2I917XuyBhQZnt2NMMGoeGty4TUUmBpIoIUq8fQSTtUB7xRyPDZLlCeE
         j4UmBS/7C9rw6omvVgBFAmeFBPLFZ4dPAvHya1Nn7NUaiGA7P9+QfVgXS/3d4A9OJlNh
         RaRxHbPPBtSqwEO2NkcyJL3RRNxZljTHAnScr0ltGeSOJtg2flAyRFxDFttdvjxLgegq
         HOrw==
X-Forwarded-Encrypted: i=1; AL+hErEprGGGwwTUc80RSAQEJj/WzKtUslVtr6etqaw3doMxNzNmSJ/7YmwLZlw+3eiMYhCqCNwOSlTsF3e6ctKz@lists.linux.dev
X-Gm-Message-State: APuU4Z/uT0dHhMsO/iirPenFhltB7LkCsWqI4icIHSGTmDzTyfyoSUdQ
	KVBJWHWcTDIg28NMZT7lPBkks11a+eZUU1Uq4vkG2rscN6dlQlIx8wfE/FsUIH+zfOM=
X-Gm-Gg: AZFdTZfwtRAWnzu+hg7POiUqvY4gs2PueW7SYtq58t0TPeZvitYFZDPDGkuJ4ClE3Ln
	bUbZK1Ap57XBkm82pYWB1NYRN0+yibK+MTk84cY8SUEf+oGaU7MSX1ITDdXU4l1l9y/KWnOCSbi
	davr1NZ0jNSf1PlaT2EG3d8ByztKSAzszajAgc4lMb8X5m1RpiO/SqOCNqa0RwJUAJ09qgT8KR+
	uy5QohkP6IwRKIRAMFvZ3PBY1VTs9MQTe+wBQEHJ0Rg41/yEija2HsvE2wJdPJFl4zdMdTJxGXw
	tn4NUuni6oGNiQc1NWlN4ZdrTzm42A6XC7xyKRFgHgwXLhzkJRxxtX3gXOGYYE6BN5HoUzulUlW
	OoFxPPbxk6hnex4vrmcx/UVJ70QhfJp3Sh9nPLsKbMepOp8/SmdxL0QuLUEZ5VBL1OTqpS4nNfL
	EhEehvOrcwnZhbzVc1PcTXJ0/z08uvtE/m287861dsQsOQI/etgdHnYbqMHB2M1aVaFawAmbM/F
	F6DFjSl04PSLAwto1mmTptpf9Bz075nScPbkTl/f63487D2eUHsadG/0VVB1gtg1nCJPuZ15E9e
	pCtbgNfMpUd90PfGNDnJ0fB4iOXZ5peQBA==
X-Received: by 2002:a05:6512:6681:10b0:5c1:57c1:3a49 with SMTP id 2adb3069b0e04-5c1bc7c4509mr9007121e87.20.1796309239687;
        Thu, 03 Dec 2026 06:47:19 -0800 (PST)
Received: from archlinux ([188.190.72.66])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae805575aasm109106891fa.33.2026.12.03.06.47.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:47:19 -0800 (PST)
From: Andrii Hatsuk <andrii2014hatsuk@gmail.com>
To: gregkh@linuxfoundation.org,
	johan@kernel.org,
	elder@kernel.org,
	dtwlin@gmail.com
Cc: greybus-dev@lists.linaro.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andrii Hatsuk <andrii2014hatsuk@gmail.com>
Subject: [PATCH] staging: greybus: uart: convert tty_minors IDR to XArray
Date: Thu,  3 Dec 2026 16:46:53 +0200
Message-ID: <20261203144653.27577-1-andrii2014hatsuk@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

IDR is deprecated in favor of XArray.
Convert the tty_minors IDR in greybus uart driver to use
DEFINE_XARRAY_ALLOC() and the corresponding xa_* helpers,
as reported by checkpatch.pl.

Signed-off-by: Andrii Hatsuk <andrii2014hatsuk@gmail.com>
---
 drivers/staging/greybus/uart.c | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/drivers/staging/greybus/uart.c b/drivers/staging/greybus/uart.c
index e1b73db6a..b50b826b4 100644
--- a/drivers/staging/greybus/uart.c
+++ b/drivers/staging/greybus/uart.c
@@ -22,7 +22,7 @@
 #include <linux/serial.h>
 #include <linux/tty_driver.h>
 #include <linux/tty_flip.h>
-#include <linux/idr.h>
+#include <linux/xarray.h>
 #include <linux/fs.h>
 #include <linux/kdev_t.h>
 #include <linux/kfifo.h>
@@ -66,7 +66,7 @@ struct gb_tty {
 };
 
 static struct tty_driver *gb_tty_driver;
-static DEFINE_IDR(tty_minors);
+static DEFINE_XARRAY_ALLOC(tty_minors);
 static DEFINE_MUTEX(table_lock);
 
 static int gb_uart_receive_data_handler(struct gb_operation *op)
@@ -341,7 +341,7 @@ static struct gb_tty *get_gb_by_minor(unsigned int minor)
 	struct gb_tty *gb_tty;
 
 	mutex_lock(&table_lock);
-	gb_tty = idr_find(&tty_minors, minor);
+	gb_tty = xa_load(&tty_minors, minor);
 	if (gb_tty) {
 		mutex_lock(&gb_tty->mutex);
 		if (gb_tty->disconnected) {
@@ -358,13 +358,17 @@ static struct gb_tty *get_gb_by_minor(unsigned int minor)
 
 static int alloc_minor(struct gb_tty *gb_tty)
 {
-	int minor;
+	u32 minor;
+	int ret;
 
 	mutex_lock(&table_lock);
-	minor = idr_alloc(&tty_minors, gb_tty, 0, GB_NUM_MINORS, GFP_KERNEL);
+	ret = xa_alloc(&tty_minors, &minor, gb_tty,
+		       XA_LIMIT(0, GB_NUM_MINORS - 1), GFP_KERNEL);
 	mutex_unlock(&table_lock);
-	if (minor >= 0)
-		gb_tty->minor = minor;
+	if (ret)
+		return ret;
+
+	gb_tty->minor = minor;
 	return minor;
 }
 
@@ -374,7 +378,7 @@ static void release_minor(struct gb_tty *gb_tty)
 
 	gb_tty->minor = 0;	/* Maybe should use an invalid value instead */
 	mutex_lock(&table_lock);
-	idr_remove(&tty_minors, minor);
+	xa_erase(&tty_minors, minor);
 	mutex_unlock(&table_lock);
 }
 
@@ -991,7 +995,7 @@ static void gb_tty_exit(void)
 {
 	tty_unregister_driver(gb_tty_driver);
 	tty_driver_kref_put(gb_tty_driver);
-	idr_destroy(&tty_minors);
+	xa_destroy(&tty_minors);
 }
 
 static const struct gbphy_device_id gb_uart_id_table[] = {
-- 
2.56.1

