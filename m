Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798742257;
	b=QlTIH1egHko6tSh6vZrDlEgPJ5uzrCFjoA00b4JvlWdUSqjeW+x7V5XPtVoSW5Nb2Xyw
	 PtP57HJcxHMWtXhUZhTLzfTx+SELbPI9vS+npapDny1K3uduklKvS/0HJ44MjdkBpfhss
	 jrmPn45auoaclmYnYjbwRk3drzmI/QQyo0BAStte0hzCj0sW3YB0GG4ADYL+GAaNvRG4T
	 Z3NL0etmJE3N4ThKI/I1RSMLMVvOeE3IbcwLaoy/wpsPMXmSz4FJLJ6Tbugb8PR49EdzV
	 GjrxzqDNaY6wHOX/jjs9bAzW1vIwJJVl50xbJX93WK0iZQIbjDSBFPJ36fT1Lll2k/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=dKmCOUse67m7uTy39qdfahxIVAgiF8J1JeEvPPlyOBc=;
	b=uZTT36+iAcY7gGDjK4vJBSaO/Q3wTuvO5r7EWeoaExiB0sxbLbL17GFlqqCcUuzlhbn7
	 NC3vwazZNGj+4goP8BTXruN5pS6UdWq8VUtD4NsZWlemVg0rB42ILM+vfAW1AwoLhdmbO
	 LJKavlTjHioOyOacJGUrlAEifAQU91xYtThb0SlbC5PH8vUKjlEanO1s2k93rQOYrlJel
	 FBGohDdfYy76v+wA4qMpqNj7kzBjV914uGN0kE9jFfAWPqgyGGsNvFtZAaV/gwt9dQ732
	 ZUku2ZH9Zw2jQX4ITNqZLRZlffbkBIqvrtc100BdSeerw9BuUT8Ew2SK5dhsrUyTkvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qEPl86Qi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E53606A31F
	for <linux-staging@lists.linux.dev>; Thu, 31 Dec 2026 18:37:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8E53606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qEPl86Qi
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38ac3ce644dso1183175eec.3
        for <linux-staging@lists.linux.dev>; Thu, 31 Dec 2026 10:37:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798742256; cv=none;
        d=google.com; s=arc-20260327;
        b=g6bYBC9dBKmlPM5OzOHus512AjYf9SCFVd/dMV1cexNWzNA5iKqFR21+7h8/OJq9sN
         ePg9BzFbOCUkzyvjdaYZvtwK3o7CZ4pXfBjUQq8ZPh8jDqMTaeKaBMB+fXOi5QVD0Nvb
         NhxX8uMEHE6XIOXUWuvVo7c+5egpzyppv1ZS0o2DDo/pW0j+tYXeC4FfXe3uZ4E2L0+g
         p9M0z01Ahx4qV4bhr0xSTFBpeNVIHixWNdHhgvXZ4h8om1SDoe6OQ9hgFez5cti9lTXv
         v3HuTWXuB8ZSAbAZ4frcEBPU0ORmHwcR0PSmImWFghypbWYrR6uFbjp6jYodaK05XPSD
         Ms6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=dKmCOUse67m7uTy39qdfahxIVAgiF8J1JeEvPPlyOBc=;
        fh=GVly4OI1eylbR9VnC4mOyxvcQbiQruWLv0/lOeT0Zw8=;
        b=WZi1UxB9OfOrLPVPHvuWRLyr1Do7ecKmR5vyBAzrvQRNco4Ut3ecW4s5BUc0OThlVk
         hkQBDmez0rSeDS6s5Zd0M59BuwsgqCTliFBOwtis6jLhqp8TpQJG9ZadSmeUmuFJ2rwB
         F67D5SNGqQI/XapRJGxi7M1TIP0xNBQQQZgcaGy5UmCtga7MXG9plnaKD71G/BE2AoZs
         RFLnuIO3Uo7CfLJi3YaQMc/7095GGa2rtwpCeavcHIJyOTTPA9PZk3bhDhrNCtkVIKNe
         nxdGrA7jwE9LdChkjL+8BfWE0z6U/EbspxF1tv14pJNzu3aHq2kBU56YDtqeYQcwIVmL
         xLBQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798742256; x=1799347056; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dKmCOUse67m7uTy39qdfahxIVAgiF8J1JeEvPPlyOBc=;
        b=qEPl86QicP1k7hX33sCZLVD1UHdh6C0NpZ+opAKeCmsEUxP5hoFioFJCyO18dSftLQ
         iJPEStz6vIXtq4D6qAAaeMRDBiqOpcCpY3bDvnGD5SLPsx97aJj9GIg1ofREytvP4cKl
         6muAbUH5SYToAjLWSo1JpgVtvcyWxrdMQOz+pTzgR9e1OEonbck2ynLAhosmcoYzEgWX
         U5YYWeXCF9XGPN+nuIX5j85mbilgrHsCBfjxc4YwMktjRAZfigFXsmyT5mzBcPDUWRqJ
         uAZrdRNZSPrTVKx62wniKEiz889dZzy1GE0Y6X6k0O23Xlf/4VIVhn0WKS7KPT1D1TKt
         bxTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798742256; x=1799347056;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dKmCOUse67m7uTy39qdfahxIVAgiF8J1JeEvPPlyOBc=;
        b=OnfTSsvqF8ObafHlrRNSnPUzDDXbKxLo9wh0t8r8Owg+4NR0de7wGwHyiDB3/sY4cQ
         qCBV5TiiwK2tTiTfAHs+gddtcrmV5ldCE8xXl6qLOXTK8YFVwNKjq2n4YtRMicG0JiHY
         V6kFfaKapMOPg/3gCLicIH7aEVdooKFr0szS1Qw2KESYwlYBK77OzAg3i8+Oiirc93BF
         +gM+ynuy722zXGiS20sklKhgjplZWR4zZI/9zGfIRq5eTCsihN2upfFGHpz+/GbUX/pg
         duXV8KKYMmWKhUKwAS3rBzO7EoIGVwfUrzghEdzyz6AZA3Df+R5KFaEnY4+jCV8MAPsM
         4vhA==
X-Forwarded-Encrypted: i=1; AL+hErH0JWxrZyhdVkpOBa5BicnheH580dCEUpiAnvC4HlmnDni0An9paoZv4/7A31x2JcH8G09bzFybhdvQZx8h@lists.linux.dev
X-Gm-Message-State: AB4q+uGLpglZWu/0Ptlq/2KF/uIEtn1ELIFNAMDJRKHCe0K89otrWtDp
	ZGJ3hI2T3ux5wVlCOI3A0mu3kAWActBbYcZCdeSm86Lb0jOhOF+0BfP1RQMoCIsJGyz3USWaZeo
	s8ejr2kNUtS/iMxJ24+n84VQSlf6F0g4=
X-Gm-Gg: AZFdTZeX02SCdgoIi7xjRKaPwnju93UZnn5m9qjARspby1D6c0K9DaJIAgP4OKjWXll
	9i2f2/aJI3BQNH1yJVvCwhx6A2gB0GwDydXjQDMpTKf7oIDmxdl+qcTe3HIDDcihxfmNE4Q7iBG
	54q5DXWI1WMmKMlwSJsGZa8gAF0xMo6D5MhXPZoOB+8lj40hpD6wytypMnhs+OsE0FIwUFSYMAa
	Q9sWt4QurdlcQDc8LS9z6rN+m2hdt1RsW5yTL+XQ2U5QlCVpKWZJ5v8V276Dn2wWGP6iwS6VVUU
	WKryH3VlWK80zhO7Jzys8EehC4MCXvfqUhQpxugdzKnULd6nDIugxeOLH2hMriOlQG5oE+SfUDu
	pGOS/QJm+Ql6nDu4ACNu5si2F2orHfb4a5uIBQE8smOu1UXc23GTNW5LhgQ0QYSLyAeJUAzBsfM
	ewOU2s3AzyOVRmxA==
X-Received: by 2002:a05:701a:6991:10b0:1c3:86f5:e134 with SMTP id
 a92af1059eb24-1c9b8c2a000mr39003943c88.1.1798742255574; Thu, 31 Dec 2026
 10:37:35 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 31 Dec 2026 12:37:34 -0600
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Subhadip Sarkar <sarkarsubhadip604@gmail.com>
Date: Thu, 31 Dec 2026 12:37:34 -0600
X-Gm-Features: Aa3M54pN9aWnHOL-oszA0XnmChs1NGWB7JuV4Sl4QSK7C4QSd57G4eHeHUhF30Y
Message-ID: <CABDBFJq6ZOGo+kk9JxbqVQmaT8HCakNC0Oab0QTTdDrcAprryw@mail.gmail.com>
Subject: [PATCH] staging: greybus: bootrom: fix teardown order in gb_bootrom_probe()
To: vireshk@kernel.org, johan@kernel.org, elder@kernel.org, 
	gregkh@linuxfoundation.org
Cc: greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

From: Subhadip Sarkar <subhadip@subhobhai943.xyz>

In gb_bootrom_probe(), if sending GB_BOOTROM_TYPE_AP_READY fails,
gb_bootrom_cancel_timeout() is called before gb_connection_disable().
Because the Greybus connection is still enabled, an incoming bootrom
request (firmware size, get firmware, or ready to boot) can race and
re-arm bootrom->dwork via gb_bootrom_set_timeout() right after
cancel_delayed_work_sync() returns, causing a use-after-free when
gb_bootrom_timedout() runs after kfree(bootrom).

In addition, if a firmware size request already loaded bootrom->fw
between gb_connection_enable() and the failed AP_READY request, the
error path never releases it, leaking the firmware allocation.

Disable the connection first, then cancel the timeout work and call
free_firmware(bootrom), matching the teardown order already used in
gb_bootrom_disconnect().

Signed-off-by: Subhadip Sarkar <subhadip@subhobhai943.xyz>
---
Compile-tested with gcc (W=1) and verified with checkpatch.pl --strict
(0 errors, 0 warnings, 0 checks). Not hardware-tested (no Greybus
device available).

 drivers/staging/greybus/bootrom.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/greybus/bootrom.c
b/drivers/staging/greybus/bootrom.c
index 7d896cff5..5d57d82bf 100644
--- a/drivers/staging/greybus/bootrom.c
+++ b/drivers/staging/greybus/bootrom.c
@@ -466,17 +466,17 @@ static int gb_bootrom_probe(struct gb_bundle *bundle,
 	if (ret) {
 		dev_err(&connection->bundle->dev,
 			"failed to send AP READY: %d\n", ret);
-		goto err_cancel_timeout;
+		goto err_connection_disable;
 	}

 	dev_dbg(&bundle->dev, "AP_READY sent\n");

 	return 0;

-err_cancel_timeout:
-	gb_bootrom_cancel_timeout(bootrom);
 err_connection_disable:
 	gb_connection_disable(connection);
+	gb_bootrom_cancel_timeout(bootrom);
+	free_firmware(bootrom);
 err_connection_destroy:
 	gb_connection_destroy(connection);
 err_free_bootrom:
-- 
2.56.1
