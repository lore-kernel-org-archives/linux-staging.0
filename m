Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796415882;
	b=wtf+1pZygtMCpj6UimtdgEe7Cf5WU3qT3opLSDUP3+Y88lr8CPeULdFLMqVf/spEouUa
	 bVTwSqnQRyeHHkAZmIvs0x942sCPlaHI3n6pUS48sPH7QiAhXI7okb0lXEUXvi9qhbTCt
	 NawVlnx/mRaY2NHUbM/uRqa2wlmbP10gQ15EMpAHoHQJ/5DXsSedBVVBhc50ZexrkYZGS
	 guiANSK2eVvA/bLh735aSwllsjIhJLdmjM+eSFDMpKp8bBEiE+FuvmGVJmfmZWHeu/ms6
	 uV+4pMdgJauKJ10i+GiJTMudIe+ZWKoG9J1Z0B8Glo59z0dL5x806VaFoFiGmNbQEow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796415882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MtDp4fiTnmCzsOm1YwRlbscvL5SFzY1P/9XIrJTmyFU=;
	b=3PKADRnchxLfAE3WNdNvQ4GN7JVb3KHfXr4ZyHCmWu2bzsbzm0Mk3Zo9TjK6yHdJ2kI+
	 GjMRLB+0pC4hWUerO5kvqbpJ4eqgz6jH+9IQJPTXDkdZ4rmCDJbh6adnpy9LwBWQtSOoj
	 JbarXtQz0jj1gSN9CuNyaXJWP6ZSdNcG0G/lxVpt5ahPpPWbcROL3SwFd88cGXMP+ssqm
	 4Rhuc0Sp2XuseyMhExPsYo2TsYQASq1xV3qiltH8Jp6YTGRcJ+4l89LOuBt6xGNm89HUP
	 FImFrr/t9gKJFcYEQrPOEo3HkN4GnEjLi08Xvqsi9cykZp5iKZlmAWAcfFfCoAIr++A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GwKWymd5;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B88606A32C
	for <linux-staging@lists.linux.dev>; Fri,  4 Dec 2026 20:24:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11B88606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GwKWymd5
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38431138772so1971082eec.1
        for <linux-staging@lists.linux.dev>; Fri, 04 Dec 2026 12:24:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796415881; x=1797020681; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MtDp4fiTnmCzsOm1YwRlbscvL5SFzY1P/9XIrJTmyFU=;
        b=GwKWymd518IVL5rkHeVMT+bxH7iMGwKKOsyscj8zXm75IgMA/U+QPDF91g3lp+m1Px
         POFdEq615tMWGnzhxguVRi+w3c8qf5+xGpb7mWwjHkPefiGNy+7kkIVJeXELxTDEkkgV
         9e3GDIuN8jKBSiRfmAkP3DlMSjVFcqwOh7ENI6vYhKaGiZTtgQBMP8s1szJxYzTmiU2I
         mLerhnJYlBGQxeKW1GWCC0Lk7O9LjOE5qSiWXsX/s2SyJ8hdVoP96oYHm0DOH+7TTVwM
         x/27Sdt2Uca3QmjzCld0uxi92NnlHvgpHSuvRfLLbL9ycD3U+rqyIS79SG7KO7kT22Jb
         XkPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796415881; x=1797020681;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MtDp4fiTnmCzsOm1YwRlbscvL5SFzY1P/9XIrJTmyFU=;
        b=ZbpO34Pv1xDxDxS6I/BEmbMVnvH2cS40OZIwYUAkSGMPqq3ex76fM+293b5rnBXByG
         Q5HGuv+FYqj3/ryISZfCyXJ4fco6EQKKQh3RjJFu5MlTxT5SMyukOQjWXroFwRobTl0B
         /kvj3b172HFrYlCpNEGYOD2SlqtWHVh098aSR/8Ee7H1KEgN1TDrW5z2QgCNNbHo/kbc
         37cBKdH5jBSDkWhbVEFh21ycCxs9VI22kl4NGsB/AVVbF5HCCMqC/bkiDMw+gnLC8n0B
         zHPIwUUTuGRa+2pDWHUiDB+11jznabGY2LTcXNQKJ77//f1Tpsuka6IFFvbSwJ4/dSFN
         2+Dg==
X-Forwarded-Encrypted: i=1; AL+hErHFYewaL9JZWiTVdoUBb1nmy1XMLaI1srxfDrsr7V8noIFelnQVBCpDJKWaWOqSlU/HNeC3gxhaBPuF8qOQ@lists.linux.dev
X-Gm-Message-State: APuU4Z81m49p4UovDfBrZj8hj2u27zGSDIB0C5y89YRJPoJMCPOEXmyA
	Pz90kZaqhaWSi/FqZFpPIvM5mLctM20H5GilXRenllCJl/YWRHQh7pgJDXxywF+u
X-Gm-Gg: AZFdTZfWQOymoJm9OaPZcksK91/dsvqk2vXkgpl4AV/f8YAJDl+M7PQAGPh4RwHqKiM
	E+m6k1g2mYPs02pKNi8N8yW7FVIBvanarHwMUuQWLY5aBSAeKYE1xpTZd5T4acFTnSElT0XHLOv
	zYA6Qmd10PwmESinmeqvrgPI+J9VZ02W9VnoYLp95bz4dh7cmU/bch2UHTw0kUyG2Wuxtl2nqyu
	RAXYPalG3XtC4HIZmsPYjJnxQcUlN+1t9dAqgP/YFhY/+q88nUAKZcKhm3LkSImwK2Hz+hRvey8
	EZXYdMoClMVUoIlKNIlHVY6/BEFvZfFvJOA3SC8dkAHs+xlpTj0PnQehXx854R4RfLj8lhv0Oba
	PHHOUIuAv8hkuYc9OS+hPAnRiBX8A1GgdMBxItteuQxrimO01wTmhiuBoNl4bqmi7iw+0BT4qfe
	Y3m/ogbNUDLkcUbnoW+FVevt8n4Y0DKot/XL/37jNtSHg7lIUjtVBvzA9L6Nuvwv/p+8iD47isq
	LvOxSC8rf88DskUJJW0EH8BnFrGVFGyRb9Ty22dQ10Afk6lHOnkYW2K8IAjL8Yz4ulUCjmGg1hQ
	1YJ7mPp3M7TwFHc7HwmUVIpHJBygHFk/K05s2jKBmyA/Q8Ilf16h
X-Received: by 2002:a05:7023:e4b:10b0:1b5:5a81:d388 with SMTP id a92af1059eb24-1b5d706415amr2643414c88.4.1796415880967;
        Fri, 04 Dec 2026 12:24:40 -0800 (PST)
Received: from ubuntu ([2804:2728:23b3:7b01:d70d:b61c:7225:876b])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6455949sm9686028c88.9.2026.12.04.12.24.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:24:40 -0800 (PST)
From: =?UTF-8?q?Vin=C3=ADcius=20Bruno?= <vinibruno.dev@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Rui Miguel Silva <rmfrfs@gmail.com>,
	Johan Hovold <johan@kernel.org>,
	Alex Elder <elder@kernel.org>,
	greybus-dev@lists.linaro.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Vin=C3=ADcius=20Bruno?= <vinibruno.dev@gmail.com>
Subject: [PATCH] staging: greybus: light: use sysfs_emit() in show functions
Date: Fri,  4 Dec 2026 17:24:23 -0300
Message-ID: <20261204202423.92623-1-vinibruno.dev@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace sprintf() with sysfs_emit() in the sysfs show callbacks
for fade_in, fade_out, and color.

The sysfs_emit() function is the recommended way to format the output of
sysfs attributes, as documented in Documentation/filesystems/sysfs.rst.
It accounts for the PAGE_SIZE-sized buffer provided to show() callbacks
and prevents buffer overflows.

No functional changes are intended.

The commit message was drafted with the help of an AI assistant
(Claude) and reviewed by the author.

Signed-off-by: Vinícius Bruno <vinibruno.dev@gmail.com>
---
 drivers/staging/greybus/light.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/greybus/light.c b/drivers/staging/greybus/light.c
index cab02b5da867..2689f9a7524a 100644
--- a/drivers/staging/greybus/light.c
+++ b/drivers/staging/greybus/light.c
@@ -173,7 +173,7 @@ static ssize_t fade_##__dir##_show(struct device *dev,			\
 	struct led_classdev *cdev = dev_get_drvdata(dev);		\
 	struct gb_channel *channel = get_channel_from_cdev(cdev);	\
 									\
-	return sprintf(buf, "%u\n", channel->fade_##__dir);		\
+	return sysfs_emit(buf, "%u\n", channel->fade_##__dir);		\
 }									\
 									\
 static ssize_t fade_##__dir##_store(struct device *dev,			\
@@ -220,7 +220,7 @@ static ssize_t color_show(struct device *dev, struct device_attribute *attr,
 	struct led_classdev *cdev = dev_get_drvdata(dev);
 	struct gb_channel *channel = get_channel_from_cdev(cdev);
 
-	return sprintf(buf, "0x%08x\n", channel->color);
+	return sysfs_emit(buf, "0x%08x\n", channel->color);
 }
 
 static ssize_t color_store(struct device *dev, struct device_attribute *attr,
-- 
2.53.0

