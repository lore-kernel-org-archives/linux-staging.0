Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798382311;
	b=uYatCf9v3ymLBJELxfeMjYnOcxHu/TaFzZos5Blfxx6vwObYKKFgAyNqp2AmWP7UyJG7
	 f4gnbR2ViXxrYPPpNMLez7/AHsST/I/ssYVHb08wnWWZveEeF9/QhTSIM/011J2PNxPjG
	 28/WxAAWWHbPrVHo9aJz2hahXqB0o0hD+Tqxwio8I+6V/ctdKzkPDT0u2ObyWWnXWlAjT
	 q5jjwA089CdbAqIR/I5pIB2yS7FGNsUvyyFJtoU3QIRlahXaN/2IPd4Q2KCSyQ86kOhtp
	 EjejMdGARWpzaHCBTWE6JOd/pDy86et1wKcadn/YU1GuEdpoeU99tVX9o+XIEk8A5uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798382311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Content-Language:To:From:
	 Subject:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DKZp8vTPMVM3FUkJz9ZZdCr3D2FXrpO03H0MxUKweFU=;
	b=LP4LZYP3TYJA8SNqmBkWQDx8rp6c78KPsk6fWhZL8NmcLH/3x1lkY8xB2OIyZe5ZRSVO
	 iUoiT9I0DNX5nrQfS/ElTan+ys/65hrGK3eoYd5zQHBSEUX16dD8CA8OUv1qJ155habgr
	 DyPyShex3atbWISr9tkD+u1khumWc0sJFA5pR/fYwAiU6egimj1mdMgn8PI6cTxpjvhB4
	 lVpn5/2Vo99QDGoYwe4/EVst2e0Vc8vQq4nwJjK74BEzOdOsUcKWiM023sQtf55PliygS
	 tcw38KHKtPCclabU0MbZl/kXJDq4s4mvAoapGs3fGCgzLlI0VOXQNcYuNjbLoUucdTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oyi48aFu;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A97A5606A31A
	for <linux-staging@lists.linux.dev>; Sun, 27 Dec 2026 14:38:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A97A5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oyi48aFu
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5235be7be9so537658966b.2
        for <linux-staging@lists.linux.dev>; Sun, 27 Dec 2026 06:38:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798382309; x=1798987109; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DKZp8vTPMVM3FUkJz9ZZdCr3D2FXrpO03H0MxUKweFU=;
        b=Oyi48aFuCAuTVPo+U6etVno2vC26Xb9v1j6ibvVA1Fsh4MzCCyTEYDtUXB6TnsKEeT
         K36ZmgZc5d1gopANGIBnOK53HgV3Plw6edcaHogz0dDx6L1wizw8aL3JxmHonSyg/FZr
         1a1jMK6+sBd6s7yrxyKE4rPUfWnllGU+BGAwQbODghe6OQz16FNsLNQzY3FIzTOrlicJ
         ZLhsKq2Yz4A2JVhUVrIMsEUJxMkhbynl+TWthFxUCnSM7mkp18v0iGqgqSJ/mCh22NNC
         2se3g/kzjOKoRhIUhF6xWFlTcgby04OcNX6v2kStnkqjSDgGa1x3fqrcn2uxC97Sh1h+
         mwWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798382309; x=1798987109;
        h=content-transfer-encoding:content-type:cc:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DKZp8vTPMVM3FUkJz9ZZdCr3D2FXrpO03H0MxUKweFU=;
        b=YgyYfR9ejkEPHdRUS/u1PBw7oAv9/ppEVqM8kU1OTlXtpg7D8nbHBdzGCBEj1CnWiW
         V2jhoLW1TqS2h7uRgb+KRaTQDeC1nVgi6jhJPcg/BZgh6+a0piZrR/2IXbEfg094ypw+
         RmxdhRXx9A5notHXlfTZ4j6WHIrD4UOL0yrtf3Xesr7qMxbEkIvHR6pOgtCFGkk4C9hf
         Tnx8dwSkKKthgszEYtix1V+h8lCUiiqfUnPwnMvSCFOkaHXmizEpPW0So8PjXNC/Mik0
         lYcrfIQfCSWVOLTPdKQ/jHB4yc4oyKboLGqpIhvz9wDXOe5LU73xWnUbsYnZHEsKliJX
         V+FQ==
X-Forwarded-Encrypted: i=1; AL+hErFumWtXaO5w7tVXnm9aph4ztHTYjYOfse4E5kL1lyZiTreGjSjnp+6XOshTCDPqUuniq+Hfm4xQiculbJ4+@lists.linux.dev
X-Gm-Message-State: AB4q+uHTAxF40xQnmsT85PPRQQvLFBQZBD9o3wDJRsaUBNUfZYvFGkYM
	x99pE3A4a4bAb783DSjdP83EYpSJ/pUKa4wvKuAJHXHoKQsJtMkVaf/sfNN3dqmvlvfwrSVV
X-Gm-Gg: AZFdTZcONSCHtlJkthwIm4ENdXrLaxT6B338h9n3njJwQ48zZiKN8Z5ltE1NLY18P5Y
	tUVYV1qr8Lh3ZmaJNz53V7iiAbSRs2b2Vz+tUPOcggEyPj5U00XzBuIbWGpUSZUeHpwUedXlsYe
	W6RbarRkDnVaJ0RoXDWZZIn7E7vjsD6a1tzFAm1tUJfNnEbEPKlUEQfoI5JobU2IhEb/FvZK4qi
	mlX8cJ+j7RD+X4Wwi9DA+sWq03SH0zjl9fKgOcZs6uDuSYIOhKV+CRKklTKvAKxhfOzUZoU0LfA
	Sgm+EjWjAJF6/yrkxygBEKMOqBEHoTJgDLlg9VKWPYPywwtq9pTO+p5IGaulEDkXmCMALF2D7go
	ohoMnjFsIdYkoYQj/wTgAebbk0KQd70gAtuJ27ILz77zbGVX9P0YGa7HH6tm9tHI6ILcDUGm36o
	ZUzRsptM6r7Tl/TKcLV81dPN2ScdVH/4pMjpxTK5yMPfaEOYWsqfA/uKihI8WlzuePW25KI389f
	qRfUgUI3xgfzTdMkzizWggbOaWVUmNGONuwwnMXMm8zLKKRf2Ufw/8er14lrG4TkUptgF7R6+/F
	3Qw6zAOgRI7CnWxkppjMn9Crqofy0O8D9vyGMcIip02mNVnC/B03EXeZGj2Hukz8nqMqQSRQB+v
	1LG3lCANHvDdAwSEAwQn1
X-Received: by 2002:a17:907:3e1d:b0:c59:8999:e7b1 with SMTP id a640c23a62f3a-c59ea5fe8admr1032956766b.5.1798382309001;
        Sun, 27 Dec 2026 06:38:29 -0800 (PST)
Received: from [192.168.1.119] (189-117-107-89.kamensktel.ru. [89.107.117.189])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm686405966b.81.2026.12.27.06.38.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 06:38:27 -0800 (PST)
Message-ID: <3ad46f6b-d1ee-4d90-b361-cf775cad6861@gmail.com>
Date: Sun, 27 Dec 2026 19:38:25 +0500
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: ru
To: David Lin <dtwlin@gmail.com>, Johan Hovold <johan@kernel.org>,
 Alex Elder <elder@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
From: Nikita Rusakov <nrusakov079@gmail.com>
Subject: [PATCH] staging: greybus: uart: convert tty_minors IDR to XArray
Cc: greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

IDR is deprecated in favor of XArray. Convert the tty_minors table from
DEFINE_IDR() to DEFINE_XARRAY_ALLOC() and replace idr_find(),
idr_alloc(), idr_remove(), and idr_destroy() with xa_load(), xa_alloc(),
xa_erase(), and xa_destroy().

Keep table_lock around the lookup/allocation/erasure paths to preserve
existing synchronization with gb_tty->disconnected and tty_port_get().

Use XA_LIMIT(0, GB_NUM_MINORS - 1) to match the previous exclusive upper
bound of idr_alloc(), and map -EBUSY from xa_alloc() back to -ENOSPC so
gb_uart_probe() continues to log "no more free minor numbers" and
return -ENODEV when all minors are in use.

Signed-off-by: Nikita Rusakov <nrusakov079@gmail.com>
---
 drivers/staging/greybus/uart.c | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/drivers/staging/greybus/uart.c b/drivers/staging/greybus/uart.c
index b7fa4bef2e..e5b1247115 100644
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
@@ -358,13 +358,16 @@ static struct gb_tty *get_gb_by_minor(unsigned int minor)
 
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
+	if (ret < 0)
+		return ret == -EBUSY ? -ENOSPC : ret;
+	gb_tty->minor = minor;
 	return minor;
 }
 
@@ -374,7 +377,7 @@ static void release_minor(struct gb_tty *gb_tty)
 
 	gb_tty->minor = 0;	/* Maybe should use an invalid value instead */
 	mutex_lock(&table_lock);
-	idr_remove(&tty_minors, minor);
+	xa_erase(&tty_minors, minor);
 	mutex_unlock(&table_lock);
 }
 
@@ -990,7 +993,7 @@ static void gb_tty_exit(void)
 {
 	tty_unregister_driver(gb_tty_driver);
 	tty_driver_kref_put(gb_tty_driver);
-	idr_destroy(&tty_minors);
+	xa_destroy(&tty_minors);
 }
 
 static const struct gbphy_device_id gb_uart_id_table[] = {
-- 
2.39.2 (Apple Git-143)

