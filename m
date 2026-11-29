Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795929117;
	b=0XVpzHJrN4Y4JxBWZVzDz/AOyHsKcC+HnNjXepeRpDyOHNjYk+Ldx+lTjXmH6ybA0y/w
	 WdhutPq/rimC+FV5K9hZdyqyBMgmnjdSbfxAC27TFJUryeiHUa/5JcIxZC2pxMSXtyLCo
	 Tqu8guYReKQ0uNZxLlLg7FOwn1c7G+4xXkCPQPeOrdS/QrL3PyrYCKBH8fQVO9QnDZOo1
	 9J4vqA8PrgBYztmcso9WnCvTbGfFk7nrpROlhgR4tdysbzNhOR24mRjeiwgym3hPpg/x/
	 uSPZGeu84AfO17d3uGJjFdSjZDYTCKhRTKHy9QWuZJc9H6XEruKLDdTMHdyQZBdraog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795929117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=P1BxXwDWfbprygrPSaKsBLlEtILAYBXE3O+0NX9rF4Y=;
	b=Vg1HqTPW4EpPqiJ4h+pYngBzl5NQdI53P/h9aIz9QtBD6KFrq2NEGl2tZO/PYuGH7tip
	 FYr/JRJouaZkj5+eQlZXQnVbbf8LcIVisEklOfAnwvff/UJ5o3UyioWfSjbBQWOFXYTRH
	 3U9Rna282sONPooEm9ra3euXRCsDgApBDz+WEarNRcKr61OLRK6T7bcQpUa0D5YVFsRK9
	 1LQV9zuOXJ2KzEa0GVP2GO8cXKJdnqc3nM8DLJOldnsu9mDNoce8UgItMlB0Phe+ckWJ6
	 10npWCE0DYYWjF+OeTa97LlTUH5QyDsJnynVi9ppRYkoDSleBDvB67QorUwPfGo0VCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KubfW/tu";
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B05AB606A325
	for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 05:11:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B05AB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KubfW/tu
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f07a960666so70256935ad.1
        for <linux-staging@lists.linux.dev>; Sat, 28 Nov 2026 21:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795929116; x=1796533916; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P1BxXwDWfbprygrPSaKsBLlEtILAYBXE3O+0NX9rF4Y=;
        b=KubfW/tuymBzhPUGw0ptq5I86Cg12CAtA83KLtaVI6EjeMmMl656+Ci65UzBGNyd6G
         QscDYZnvVRV35IeVwaZ931K+jBXGKds0S4CpclwNioYFx5WAxUeaN2qcuvsOrLGmm1MA
         O4RIMPH7mXnmyFxn7h7dEaqh3D5Y7UeKXp4NfWN4ZziF1n5ZRKZID2y8xZ9Wo1ytwsNw
         iNjYdJn70zS/GAu25OH0l5PleadypUz1W+Cp3U/sgyO06WJfpGhh+pv9sn4N0t9g65B/
         k7ukZv3oPB7noTyI01tZPZeLGCpN/5svkUMGKmRrBj0AplKw7ijSpKNWQy+BbHieSPng
         wzEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795929116; x=1796533916;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P1BxXwDWfbprygrPSaKsBLlEtILAYBXE3O+0NX9rF4Y=;
        b=rH9BO/nS7aEAaKJ35mq2F4EXd+mojn9+kZRcfjRoEecv3L5qed+T7ui2hZiMtSpgi8
         4gLy+EbBOtNeQW/E9SdnaTnrULcwsN7JvlYC/fiGwMMQyqCyRnHHgB3IFos2sdhY5Izd
         CgB5YsXbb790nYZ7nzWpjg1hb4Nplf3DX91k0BE7248egoghbkNy7P6sWJ+bxgQFk1Yu
         sDaahhg8GzIRNP8Qt1Dup0uV/zNQ7jMNj/JzkBMUov9SLhdtwQI7rXXxB9IuzppLOrKa
         aewOufU8yJPZeIeTtl8oPqSR7X0oMQh6bC4knDcaOgcIuFhly+umAV/AM+k4KJJFzy7N
         2izQ==
X-Forwarded-Encrypted: i=1; AL+hErEc5cPyfuVBuGp6+Ty/af7WoDBZGyJ6g8uhmancvezce65USUZubJa+H0HU6nWuG+EcW3QxBi5GVhb5dZIv@lists.linux.dev
X-Gm-Message-State: APuU4Z8/+VHmwVXJdYDE4FZalMtZ8qJ4s4Ka6X4kLQhljHPmQ7nvpCNK
	ZiJcMbBfrCN+8MTcspZmDMKxZtl2ccWV4Tdt6gNXLJoaSQ+6+eo6I7OE
X-Gm-Gg: AZFdTZcHWL7YF69qMzuGqf1A41+u70QXndQvXxt7Ry41fAdeIcSpUD9sdyYfvwyM3o4
	FBAPE0jq1f9rLT/IPQ59Ez8JnVuUtHtPVngPxLmaCFLubcH9Ts8O6lKXllERW6ZMa6Vha4H1WJ5
	auj9gy29J6qOCjTuYf1QAdXBl7DlI3lh6Qz7FqDMILqhoSE85VUiU0o2o5oLyqMDa0hkhujZLwS
	4SnsBuTURfcf/5dEbPWW/ViAQLfaRWO849jpeOFVZgT3xSuBZs1KmQZlevreiH6rM/0k5QwkzR9
	UlGIGe9cgvg1SrfZHFLnlgkmH7jkcDF1SKxWzd8MAphljZdRKVbKaURrijI4fy4CpRh0wW9KIyf
	OGvtRRD7URvviqMKkQP1pRCLRwUNA+d3If9MMKIrsoXGctOcNpSnaLcAC0xPmAGtU1ztBLQ1vtb
	nXSQfit0baQA2ekotWf+XZzJkDgEWIJ3KWdzrAql1Q5L6ivrWt+/PedP9tT9J1ZwsZdVFZTzn3v
	eb1xN8524GLmj0u8ZYWutpViTfvzz1DiKZ/sH1hu4AK8Qirtc+eGakitabek0TiM0fuPOsqiLxZ
	wdYw4o8+pW9xo2o/Pm6JA18egd5qgl7qaVlCzDdLfb0uAjclHyVf+hrjApwDPA==
X-Received: by 2002:a17:902:da83:b0:2ef:e5b9:5841 with SMTP id d9443c01a7336-2f050c1d8cemr299905505ad.35.1795929115954;
        Sat, 28 Nov 2026 21:11:55 -0800 (PST)
Received: from [21.0.7.175] ([47.57.232.232])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08164dacbsm113944425ad.68.2026.11.28.21.11.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:11:55 -0800 (PST)
From: Vaskar Kafle <vaskkaphle@gmail.com>
To: Rui Miguel Silva <rmfrfs@gmail.com>, Johan Hovold <johan@kernel.org>,
 Alex Elder <elder@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: [PATCH] staging: greybus: light: use sysfs_emit() in show callbacks
Date: Sun, 29 Nov 2026 05:11:52 -0000
Message-ID: <179592911275.2222.17091269596651467903@gmail.com>
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The sysfs show() callbacks in the greybus lights driver format their
output into the page buffer with sprintf(). Use sysfs_emit() instead,
which is the preferred helper for sysfs show() callbacks as it checks
the buffer bounds.

This aligns the lights driver with the other greybus staging drivers
(gbphy.c, loopback.c, audio_manager_module.c) that already use
sysfs_emit(). No functional change intended.

Signed-off-by: Vaskar Kafle <vaskkaphle@gmail.com>
---
 drivers/staging/greybus/light.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/greybus/light.c b/drivers/staging/greybus/light.c
index cab02b5d..2689f9a7 100644
--- a/drivers/staging/greybus/light.c
+++ b/drivers/staging/greybus/light.c
@@ -173,7 +173,7 @@ static ssize_t fade_##__dir##_show(struct device *dev,			\
 	struct led_classdev *cdev =3D dev_get_drvdata(dev);		\
 	struct gb_channel *channel =3D get_channel_from_cdev(cdev);	\
 									\
-	return sprintf(buf, "%u\n", channel->fade_##__dir);		\
+	return sysfs_emit(buf, "%u\n", channel->fade_##__dir);		\
 }									\
 									\
 static ssize_t fade_##__dir##_store(struct device *dev,			\
@@ -220,7 +220,7 @@ static ssize_t color_show(struct device *dev, struct devi=
ce_attribute *attr,
 	struct led_classdev *cdev =3D dev_get_drvdata(dev);
 	struct gb_channel *channel =3D get_channel_from_cdev(cdev);
=20
-	return sprintf(buf, "0x%08x\n", channel->color);
+	return sysfs_emit(buf, "0x%08x\n", channel->color);
 }
=20
 static ssize_t color_store(struct device *dev, struct device_attribute *attr,
--=20
2.47.3

