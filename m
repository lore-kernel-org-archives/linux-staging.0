Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419527;
	b=txDYfonDPhIRQVaLxDzUsMUdTxOMBfkebioJFy29b3nN1uZ1lNZyeJAyq8AI3wZZyu60
	 bcrfi4RrTz+oVUVyXqTvgF4XOTPdglagCVQFPmqgdLXTFgQesvaTPmuPrrovIuwU6M6ZA
	 Jk6zVeWDqjkvLxbnXL7Wh69HLnAIudvxkZgLOZEsWfqVO9Vb+isvMj8g4Qjyg1IRfn1VV
	 bk//t5chCZG9FK0MokYV6D+9w8dW7vO3WfoZ74WK7j3/5AIYQwIJPKsT7pCvmZFektpjp
	 eluNnxOnEWMdh3cCW2JO1ySnyQRHHARBYgfc+7INmyFdXERZ+q7Bwq5eL4PFixmgRQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kD43h2IHLS88TnTg/Jh5aMwzxzSW5dLf2YeVlylDKL8=;
	b=zKBE7/CQ/vaBExErz4MYZ7k0xcYewbtda+QhydhmR92QmxS94Z6O4UpItfo4i/xvEyUy
	 kqYRdGyZHjGBuYKDM5iXQi9if0NvyT8g2xkpO/+lq4KhqtRjEPS1Np6Vi95RgYHxX2Bxl
	 5rAAlkUY+2rhzvhlT5Fm0VBsPwKO3C/gvEZmYosybKL0/B1Zg9ado4+MyuFL+r2kF6WTW
	 cMfi1QI9WrPs2GyVyIbqRpTGwR3PlHGpYyRoUN4zEino6TZFRoX5oAcHFnmQhtm9daLCa
	 OQowktLTBOYHh6lXMiCkD71AALRs4GnOB+3fhRCoJ4W/EG4FFRVAsy3McF/DFRMUbSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZC0vigZz;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5948E606A31F
	for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 11:12:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5948E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZC0vigZz
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso1004439a12.2
        for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 03:12:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797419526; x=1798024326; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kD43h2IHLS88TnTg/Jh5aMwzxzSW5dLf2YeVlylDKL8=;
        b=ZC0vigZznwX/cpWZvlwqlEYFP4c2jpHQtLPUKHsX5AJrzh8q0Z/vM0fCTPIYDeXa/7
         A8jMGbSoFuY3TSwuJOKiqSPQ7QSbihHE57ElyGss7yFdnSdJS4KAQwifxeYv6IDBfcom
         IOCGGZqW52si8o6CQ9CPjQUifN1CqrgN/y8WDkeDW6EkL0HT8mXRwNrvNLR1eyui2cZN
         dpN0Sq23X2zoRsns1aRDgzL0mrfCZSiYExpmxSlok45hbV96R0Gk5SfahXZIcaKk60Yl
         Kq/M6NThpMmlzIVs68+FKpBC+db5Zj3VJP9if0ka2m7F9L4H64ueZc3KS6QZkoLwaJ0R
         XIXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419526; x=1798024326;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kD43h2IHLS88TnTg/Jh5aMwzxzSW5dLf2YeVlylDKL8=;
        b=aFB71jG7iweOgMtpEFPApfV4j7NxGdth1jos5ST6dfe9ZW+Rvj7OhywpdXYopW4tRF
         pu/IWe21vjx5Z4MVNlGkenpY2HzAdJsifsMWWdX/tED34xI8iij3y/MRv7bduhEDehE0
         Rju4m7NovKrZrN8P36F2hVZMLu51UDSH0PKtH53fjhk+CwnwUtT3sF+S7flgw4PHZ40r
         6AmGIptreR8vqx9Xbbw+6OWJAYqls88IFeHn1KqP82c6noq21Rvk7URBXMaheHBXVpYe
         Ou6rQuJ4PTZnp4gJup4yetss80rFDaKTYj7YCl1CB5hV9gV+5u09ABTGX2a+5Thpz0+z
         0Kdg==
X-Forwarded-Encrypted: i=1; AL+hErEfhHbm+c4WnPt2hgIZ+1m/w14/z/AkSYtfiRsH+UuEo7SVSzOwdyOifqn+rhdTkAFV1VlXdRWQw0Pcodvx@lists.linux.dev
X-Gm-Message-State: AB4q+uFM3Uu78nqv4Cid9uRecGiE3A/PHcG5O8bhdrAb8TgXJfHG9p6c
	dj9ama4jy664lhfN8DhRTOJAISB3UTuHVkh6421pGumV5uem2Xx+wRzv
X-Gm-Gg: AZFdTZcWTQeW7ZyDp9AoauRLOWY5PTpXFREJDimxt2t6FYaEBy+zb6aHcM/YIUFAkve
	/roaUEzF9bhfEkwMdJyNDFuJzLEhx92ceA7Hi68sfZvxJwAcfmraw9KXIbUkQmruS4yuI//Pz9b
	rx92/VlIto4/iOcyqJvEUMhUPQSvOO+1cGpTqiFbkTuDk2RuZWqGmCNA6Jeh+0y0zY18pQPEulY
	lExIzuFF4FSpGHG/ZygCK0iAbmAZQUEX8wnIBJ7dV5c3FTB5JwkbVhPsEX8weEq0K2g5gCgpSsO
	dlH3Fk9DjAYQ2bxkwf+ewfs+KotnH/iD4Z+hU6d/XAauoCWqOWEzl4CNKthmvDrWbR5GPVHgNbn
	4wRtVv8fBfBa/HVp9GpVpeB8jUIBRKXQQZ/RuXCLkvsanJntSLOCCCBSTmeTPubpUPzwlqKkGkU
	hNPmB9NaVmfcsr1Aipvg6HqhXrfi19I7lrtYSHJQvIURpcl8jxT6B3xWdFk7CwSZUdOqmYa0R2N
	6xV31vaZqzAzb/qSJtFTzhaPJrhtgNwO5Ol4ISQANn1+VO/mdGbQq0++NcvxSjAIs8qgdm/4pVV
	ULyk0KqN6KM4fC3t/JrRwGjOEjurkAeHaePmjlbBktF2fMz/CvTXGilQRcYLs6/OvJeiWmu6VtZ
	453D+M/NUP5RpEgomObChwtb2v/OtiPGMuFnckfBoJx+R/3NXjQntaCawCC/T9g==
X-Received: by 2002:a05:6a21:6116:b0:3f8:99b4:bef7 with SMTP id adf61e73a8af0-4282dc24442mr2363181637.7.1797419525480;
        Wed, 16 Dec 2026 03:12:05 -0800 (PST)
Received: from fedora (ec2-13-214-30-162.ap-southeast-1.compute.amazonaws.com. [13.214.30.162])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8b2f9sm2441963a12.23.2026.12.16.03.12.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:12:04 -0800 (PST)
From: nihil-sum <pxyforeverlove1314@gmail.com>
X-Google-Original-From: nihil-sum <dylanliu050903@protonmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>
Cc: David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Mike Frysinger <vapier@gentoo.org>,
	Sonic Zhang <sonic.zhang@analog.com>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	linux-staging@lists.linux.dev,
	nihil-sum <dylanliu050903@protonmail.com>
Subject: [PATCH v1 2/2] staging: iio: adt7316: protect chip state and bus ops with mutex
Date: Wed, 16 Dec 2026 19:11:22 +0800
Message-ID: <20261216111122.166865-3-dylanliu050903@protonmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216111122.166865-1-dylanliu050903@protonmail.com>
References: <20261216111122.166865-1-dylanliu050903@protonmail.com>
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

Add struct mutex lock to struct adt7316_chip_info (initialized via
devm_mutex_init() in adt7316_probe()) and guard all sysfs callbacks,
PM suspend/resume helpers (_adt7316_store_enabled()), and the threaded
IRQ handler (adt7316_event_handler()) using guard(mutex)(&chip->lock).

This prevents concurrent read-modify-write races on shadow registers
(config1, config2, config3, dac_config, ldac_config, int_mask), torn
multi-register LSB/MSB ADC and DAC accesses, and interleaved register
pointer transactions on the I2C/SPI bus.

adt7316_event_handler() runs as a threaded IRQ (primary handler is NULL)
and no code holding chip->lock waits on or disables the IRQ, so locking
in the threaded handler cannot deadlock.

Compile-tested only with make W=1 C=1 drivers/staging/iio/addac/adt7316.o.

Signed-off-by: nihil-sum <dylanliu050903@protonmail.com>
---
 drivers/staging/iio/addac/adt7316.c | 113 ++++++++++++++++++++++++++++
 1 file changed, 113 insertions(+)

diff --git a/drivers/staging/iio/addac/adt7316.c b/drivers/staging/iio/addac/adt7316.c
index 86aeae66f5af..4336af6f46ce 100644
--- a/drivers/staging/iio/addac/adt7316.c
+++ b/drivers/staging/iio/addac/adt7316.c
@@ -17,6 +17,8 @@
 #include <linux/i2c.h>
 #include <linux/rtc.h>
 #include <linux/module.h>
+#include <linux/cleanup.h>
+#include <linux/mutex.h>
 
 #include <linux/iio/iio.h>
 #include <linux/iio/events.h>
@@ -180,6 +182,7 @@
 struct adt7316_chip_info {
 	struct adt7316_bus	bus;
 	struct gpio_desc	*ldac_pin;
+	struct mutex		lock;		/* protects chip state and bus */
 	u16			int_mask;	/* 0x2f */
 	u8			config1;
 	u8			config2;
@@ -216,6 +219,8 @@ static ssize_t adt7316_show_enabled(struct device *dev,
 	struct iio_dev *dev_info = dev_to_iio_dev(dev);
 	struct adt7316_chip_info *chip = iio_priv(dev_info);
 
+	guard(mutex)(&chip->lock);
+
 	return sysfs_emit(buf, "%d\n", !!(chip->config1 & ADT7316_EN));
 }
 
@@ -225,6 +230,8 @@ static ssize_t _adt7316_store_enabled(struct adt7316_chip_info *chip,
 	u8 config1;
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	if (enable)
 		config1 = chip->config1 | ADT7316_EN;
 	else
@@ -274,6 +281,8 @@ static ssize_t adt7316_show_select_ex_temp(struct device *dev,
 	if ((chip->id & ID_FAMILY_MASK) != ID_ADT75XX)
 		return -EPERM;
 
+	guard(mutex)(&chip->lock);
+
 	return sysfs_emit(buf, "%d\n", !!(chip->config1 & ADT7516_SEL_EX_TEMP));
 }
 
@@ -290,6 +299,8 @@ static ssize_t adt7316_store_select_ex_temp(struct device *dev,
 	if ((chip->id & ID_FAMILY_MASK) != ID_ADT75XX)
 		return -EPERM;
 
+	guard(mutex)(&chip->lock);
+
 	config1 = chip->config1 & (~ADT7516_SEL_EX_TEMP);
 	if (buf[0] == '1')
 		config1 |= ADT7516_SEL_EX_TEMP;
@@ -315,6 +326,8 @@ static ssize_t adt7316_show_mode(struct device *dev,
 	struct iio_dev *dev_info = dev_to_iio_dev(dev);
 	struct adt7316_chip_info *chip = iio_priv(dev_info);
 
+	guard(mutex)(&chip->lock);
+
 	if (chip->config2 & ADT7316_AD_SINGLE_CH_MODE)
 		return sysfs_emit(buf, "single_channel\n");
 
@@ -331,6 +344,8 @@ static ssize_t adt7316_store_mode(struct device *dev,
 	u8 config2;
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	config2 = chip->config2 & (~ADT7316_AD_SINGLE_CH_MODE);
 	if (!memcmp(buf, "single_channel", 14))
 		config2 |= ADT7316_AD_SINGLE_CH_MODE;
@@ -365,6 +380,8 @@ static ssize_t adt7316_show_ad_channel(struct device *dev,
 	struct iio_dev *dev_info = dev_to_iio_dev(dev);
 	struct adt7316_chip_info *chip = iio_priv(dev_info);
 
+	guard(mutex)(&chip->lock);
+
 	if (!(chip->config2 & ADT7316_AD_SINGLE_CH_MODE))
 		return -EPERM;
 
@@ -407,6 +424,8 @@ static ssize_t adt7316_store_ad_channel(struct device *dev,
 	u8 data;
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	if (!(chip->config2 & ADT7316_AD_SINGLE_CH_MODE))
 		return -EPERM;
 
@@ -449,6 +468,8 @@ static ssize_t adt7316_show_all_ad_channels(struct device *dev,
 	struct iio_dev *dev_info = dev_to_iio_dev(dev);
 	struct adt7316_chip_info *chip = iio_priv(dev_info);
 
+	guard(mutex)(&chip->lock);
+
 	if (!(chip->config2 & ADT7316_AD_SINGLE_CH_MODE))
 		return -EPERM;
 
@@ -470,6 +491,8 @@ static ssize_t adt7316_show_disable_averaging(struct device *dev,
 	struct iio_dev *dev_info = dev_to_iio_dev(dev);
 	struct adt7316_chip_info *chip = iio_priv(dev_info);
 
+	guard(mutex)(&chip->lock);
+
 	return sysfs_emit(buf, "%d\n",
 		!!(chip->config2 & ADT7316_DISABLE_AVERAGING));
 }
@@ -484,6 +507,8 @@ static ssize_t adt7316_store_disable_averaging(struct device *dev,
 	u8 config2;
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	config2 = chip->config2 & (~ADT7316_DISABLE_AVERAGING);
 	if (buf[0] == '1')
 		config2 |= ADT7316_DISABLE_AVERAGING;
@@ -509,6 +534,8 @@ static ssize_t adt7316_show_enable_smbus_timeout(struct device *dev,
 	struct iio_dev *dev_info = dev_to_iio_dev(dev);
 	struct adt7316_chip_info *chip = iio_priv(dev_info);
 
+	guard(mutex)(&chip->lock);
+
 	return sysfs_emit(buf, "%d\n",
 		!!(chip->config2 & ADT7316_EN_SMBUS_TIMEOUT));
 }
@@ -523,6 +550,8 @@ static ssize_t adt7316_store_enable_smbus_timeout(struct device *dev,
 	u8 config2;
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	config2 = chip->config2 & (~ADT7316_EN_SMBUS_TIMEOUT);
 	if (buf[0] == '1')
 		config2 |= ADT7316_EN_SMBUS_TIMEOUT;
@@ -548,6 +577,8 @@ static ssize_t adt7316_show_powerdown(struct device *dev,
 	struct iio_dev *dev_info = dev_to_iio_dev(dev);
 	struct adt7316_chip_info *chip = iio_priv(dev_info);
 
+	guard(mutex)(&chip->lock);
+
 	return sysfs_emit(buf, "%d\n", !!(chip->config1 & ADT7316_PD));
 }
 
@@ -561,6 +592,8 @@ static ssize_t adt7316_store_powerdown(struct device *dev,
 	u8 config1;
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	config1 = chip->config1 & (~ADT7316_PD);
 	if (buf[0] == '1')
 		config1 |= ADT7316_PD;
@@ -586,6 +619,8 @@ static ssize_t adt7316_show_fast_ad_clock(struct device *dev,
 	struct iio_dev *dev_info = dev_to_iio_dev(dev);
 	struct adt7316_chip_info *chip = iio_priv(dev_info);
 
+	guard(mutex)(&chip->lock);
+
 	return sysfs_emit(buf, "%d\n", !!(chip->config3 & ADT7316_ADCLK_22_5));
 }
 
@@ -599,6 +634,8 @@ static ssize_t adt7316_store_fast_ad_clock(struct device *dev,
 	u8 config3;
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	config3 = chip->config3 & (~ADT7316_ADCLK_22_5);
 	if (buf[0] == '1')
 		config3 |= ADT7316_ADCLK_22_5;
@@ -624,6 +661,8 @@ static ssize_t adt7316_show_da_high_resolution(struct device *dev,
 	struct iio_dev *dev_info = dev_to_iio_dev(dev);
 	struct adt7316_chip_info *chip = iio_priv(dev_info);
 
+	guard(mutex)(&chip->lock);
+
 	if (chip->config3 & ADT7316_DA_HIGH_RESOLUTION) {
 		if (chip->id != ID_ADT7318 && chip->id != ID_ADT7519)
 			return sysfs_emit(buf, "1 (10 bits)\n");
@@ -645,6 +684,8 @@ static ssize_t adt7316_store_da_high_resolution(struct device *dev,
 	if (chip->id == ID_ADT7318 || chip->id == ID_ADT7519)
 		return -EPERM;
 
+	guard(mutex)(&chip->lock);
+
 	config3 = chip->config3 & (~ADT7316_DA_HIGH_RESOLUTION);
 	if (buf[0] == '1')
 		config3 |= ADT7316_DA_HIGH_RESOLUTION;
@@ -673,6 +714,8 @@ static ssize_t adt7316_show_AIN_internal_Vref(struct device *dev,
 	if ((chip->id & ID_FAMILY_MASK) != ID_ADT75XX)
 		return -EPERM;
 
+	guard(mutex)(&chip->lock);
+
 	return sysfs_emit(buf, "%d\n",
 		!!(chip->config3 & ADT7516_AIN_IN_VREF));
 }
@@ -690,6 +733,8 @@ static ssize_t adt7316_store_AIN_internal_Vref(struct device *dev,
 	if ((chip->id & ID_FAMILY_MASK) != ID_ADT75XX)
 		return -EPERM;
 
+	guard(mutex)(&chip->lock);
+
 	if (buf[0] != '1')
 		config3 = chip->config3 & (~ADT7516_AIN_IN_VREF);
 	else
@@ -716,6 +761,8 @@ static ssize_t adt7316_show_enable_prop_DACA(struct device *dev,
 	struct iio_dev *dev_info = dev_to_iio_dev(dev);
 	struct adt7316_chip_info *chip = iio_priv(dev_info);
 
+	guard(mutex)(&chip->lock);
+
 	return sysfs_emit(buf, "%d\n",
 		!!(chip->config3 & ADT7316_EN_IN_TEMP_PROP_DACA));
 }
@@ -730,6 +777,8 @@ static ssize_t adt7316_store_enable_prop_DACA(struct device *dev,
 	u8 config3;
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	config3 = chip->config3 & (~ADT7316_EN_IN_TEMP_PROP_DACA);
 	if (buf[0] == '1')
 		config3 |= ADT7316_EN_IN_TEMP_PROP_DACA;
@@ -755,6 +804,8 @@ static ssize_t adt7316_show_enable_prop_DACB(struct device *dev,
 	struct iio_dev *dev_info = dev_to_iio_dev(dev);
 	struct adt7316_chip_info *chip = iio_priv(dev_info);
 
+	guard(mutex)(&chip->lock);
+
 	return sysfs_emit(buf, "%d\n",
 		!!(chip->config3 & ADT7316_EN_EX_TEMP_PROP_DACB));
 }
@@ -769,6 +820,8 @@ static ssize_t adt7316_store_enable_prop_DACB(struct device *dev,
 	u8 config3;
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	config3 = chip->config3 & (~ADT7316_EN_EX_TEMP_PROP_DACB);
 	if (buf[0] == '1')
 		config3 |= ADT7316_EN_EX_TEMP_PROP_DACB;
@@ -794,6 +847,8 @@ static ssize_t adt7316_show_DAC_2Vref_ch_mask(struct device *dev,
 	struct iio_dev *dev_info = dev_to_iio_dev(dev);
 	struct adt7316_chip_info *chip = iio_priv(dev_info);
 
+	guard(mutex)(&chip->lock);
+
 	return sysfs_emit(buf, "0x%x\n",
 		chip->dac_config & ADT7316_DA_2VREF_CH_MASK);
 }
@@ -813,6 +868,8 @@ static ssize_t adt7316_store_DAC_2Vref_ch_mask(struct device *dev,
 	if (ret || data > ADT7316_DA_2VREF_CH_MASK)
 		return -EINVAL;
 
+	guard(mutex)(&chip->lock);
+
 	dac_config = chip->dac_config & (~ADT7316_DA_2VREF_CH_MASK);
 	dac_config |= data;
 
@@ -837,6 +894,8 @@ static ssize_t adt7316_show_DAC_update_mode(struct device *dev,
 	struct iio_dev *dev_info = dev_to_iio_dev(dev);
 	struct adt7316_chip_info *chip = iio_priv(dev_info);
 
+	guard(mutex)(&chip->lock);
+
 	if (!(chip->config3 & ADT7316_DA_EN_VIA_DAC_LDAC))
 		return sysfs_emit(buf, "manual\n");
 
@@ -866,6 +925,8 @@ static ssize_t adt7316_store_DAC_update_mode(struct device *dev,
 	u8 data;
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	if (!(chip->config3 & ADT7316_DA_EN_VIA_DAC_LDAC))
 		return -EPERM;
 
@@ -897,6 +958,8 @@ static ssize_t adt7316_show_all_DAC_update_modes(struct device *dev,
 	struct iio_dev *dev_info = dev_to_iio_dev(dev);
 	struct adt7316_chip_info *chip = iio_priv(dev_info);
 
+	guard(mutex)(&chip->lock);
+
 	if (chip->config3 & ADT7316_DA_EN_VIA_DAC_LDAC)
 		return sysfs_emit(buf, "0 - auto at any MSB DAC writing\n"
 				"1 - auto at MSB DAC AB and CD writing\n"
@@ -919,6 +982,8 @@ static ssize_t adt7316_store_update_DAC(struct device *dev,
 	u8 data;
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	if (chip->config3 & ADT7316_DA_EN_VIA_DAC_LDAC) {
 		if ((chip->dac_config & ADT7316_DA_EN_MODE_MASK) !=
 			ADT7316_DA_EN_MODE_LDAC)
@@ -955,6 +1020,8 @@ static ssize_t adt7316_show_DA_AB_Vref_bypass(struct device *dev,
 	struct iio_dev *dev_info = dev_to_iio_dev(dev);
 	struct adt7316_chip_info *chip = iio_priv(dev_info);
 
+	guard(mutex)(&chip->lock);
+
 	return sysfs_emit(buf, "%d\n",
 		!!(chip->dac_config & ADT7316_VREF_BYPASS_DAC_AB));
 }
@@ -969,6 +1036,8 @@ static ssize_t adt7316_store_DA_AB_Vref_bypass(struct device *dev,
 	u8 dac_config;
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	dac_config = chip->dac_config & (~ADT7316_VREF_BYPASS_DAC_AB);
 	if (buf[0] == '1')
 		dac_config |= ADT7316_VREF_BYPASS_DAC_AB;
@@ -994,6 +1063,8 @@ static ssize_t adt7316_show_DA_CD_Vref_bypass(struct device *dev,
 	struct iio_dev *dev_info = dev_to_iio_dev(dev);
 	struct adt7316_chip_info *chip = iio_priv(dev_info);
 
+	guard(mutex)(&chip->lock);
+
 	return sysfs_emit(buf, "%d\n",
 		!!(chip->dac_config & ADT7316_VREF_BYPASS_DAC_CD));
 }
@@ -1008,6 +1079,8 @@ static ssize_t adt7316_store_DA_CD_Vref_bypass(struct device *dev,
 	u8 dac_config;
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	dac_config = chip->dac_config & (~ADT7316_VREF_BYPASS_DAC_CD);
 	if (buf[0] == '1')
 		dac_config |= ADT7316_VREF_BYPASS_DAC_CD;
@@ -1033,6 +1106,8 @@ static ssize_t adt7316_show_DAC_internal_Vref(struct device *dev,
 	struct iio_dev *dev_info = dev_to_iio_dev(dev);
 	struct adt7316_chip_info *chip = iio_priv(dev_info);
 
+	guard(mutex)(&chip->lock);
+
 	if ((chip->id & ID_FAMILY_MASK) == ID_ADT75XX)
 		return sysfs_emit(buf, "0x%x\n",
 			(chip->ldac_config & ADT7516_DAC_IN_VREF_MASK) >>
@@ -1052,6 +1127,8 @@ static ssize_t adt7316_store_DAC_internal_Vref(struct device *dev,
 	u8 data;
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	if ((chip->id & ID_FAMILY_MASK) == ID_ADT75XX) {
 		ret = kstrtou8(buf, 16, &data);
 		if (ret || data > 3)
@@ -1095,6 +1172,8 @@ static ssize_t adt7316_show_ad(struct adt7316_chip_info *chip,
 	char sign = ' ';
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	if ((chip->config2 & ADT7316_AD_SINGLE_CH_MODE) &&
 	    channel != (chip->config2 & ADT7516_AD_SINGLE_CH_MASK))
 		return -EPERM;
@@ -1239,6 +1318,8 @@ static ssize_t adt7316_show_temp_offset(struct adt7316_chip_info *chip,
 	u8 val;
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	ret = chip->bus.read(chip->bus.client, offset_addr, &val);
 	if (ret)
 		return -EIO;
@@ -1268,6 +1349,8 @@ static ssize_t adt7316_store_temp_offset(struct adt7316_chip_info *chip,
 
 	val = (u8)data;
 
+	guard(mutex)(&chip->lock);
+
 	ret = chip->bus.write(chip->bus.client, offset_addr, val);
 	if (ret)
 		return -EIO;
@@ -1388,6 +1471,8 @@ static ssize_t adt7316_show_DAC(struct adt7316_chip_info *chip,
 	u8 msb, lsb, offset;
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	if (channel >= ADT7316_DA_MSB_DATA_REGS ||
 	    (channel == 0 &&
 	    (chip->config3 & ADT7316_EN_IN_TEMP_PROP_DACA)) ||
@@ -1425,6 +1510,8 @@ static ssize_t adt7316_store_DAC(struct adt7316_chip_info *chip,
 	u16 data;
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	if (channel >= ADT7316_DA_MSB_DATA_REGS ||
 	    (channel == 0 &&
 	    (chip->config3 & ADT7316_EN_IN_TEMP_PROP_DACA)) ||
@@ -1564,6 +1651,8 @@ static ssize_t adt7316_show_device_id(struct device *dev,
 	u8 id;
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	ret = chip->bus.read(chip->bus.client, ADT7316_DEVICE_ID, &id);
 	if (ret)
 		return -EIO;
@@ -1582,6 +1671,8 @@ static ssize_t adt7316_show_manufactorer_id(struct device *dev,
 	u8 id;
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	ret = chip->bus.read(chip->bus.client, ADT7316_MANUFACTURE_ID, &id);
 	if (ret)
 		return -EIO;
@@ -1601,6 +1692,8 @@ static ssize_t adt7316_show_device_rev(struct device *dev,
 	u8 rev;
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	ret = chip->bus.read(chip->bus.client, ADT7316_DEVICE_REV, &rev);
 	if (ret)
 		return -EIO;
@@ -1619,6 +1712,8 @@ static ssize_t adt7316_show_bus_type(struct device *dev,
 	u8 stat;
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	ret = chip->bus.read(chip->bus.client, ADT7316_SPI_LOCK_STAT, &stat);
 	if (ret)
 		return -EIO;
@@ -1726,6 +1821,8 @@ static irqreturn_t adt7316_event_handler(int irq, void *private)
 	int ret;
 	s64 time;
 
+	guard(mutex)(&chip->lock);
+
 	ret = chip->bus.read(chip->bus.client, ADT7316_INT_STAT1, &stat1);
 	if (!ret) {
 		if ((chip->id & ID_FAMILY_MASK) != ID_ADT75XX)
@@ -1833,6 +1930,8 @@ static ssize_t adt7316_show_int_mask(struct device *dev,
 	struct iio_dev *dev_info = dev_to_iio_dev(dev);
 	struct adt7316_chip_info *chip = iio_priv(dev_info);
 
+	guard(mutex)(&chip->lock);
+
 	return sysfs_emit(buf, "0x%x\n", chip->int_mask);
 }
 
@@ -1854,6 +1953,8 @@ static ssize_t adt7316_set_int_mask(struct device *dev,
 	if (ret || data > (ADT7316_TEMP_AIN_INT_MASK | ADT7316_VDD_INT_MASK))
 		return -EINVAL;
 
+	guard(mutex)(&chip->lock);
+
 	if (data & ADT7316_VDD_INT_MASK)
 		mask = 0;			/* enable vdd int */
 	else
@@ -1899,6 +2000,8 @@ static inline ssize_t adt7316_show_ad_bound(struct device *dev,
 	    this_attr->address > ADT7316_EX_TEMP_LOW)
 		return -EPERM;
 
+	guard(mutex)(&chip->lock);
+
 	ret = chip->bus.read(chip->bus.client, this_attr->address, &val);
 	if (ret)
 		return -EIO;
@@ -1934,6 +2037,8 @@ static inline ssize_t adt7316_set_ad_bound(struct device *dev,
 	if (ret)
 		return -EINVAL;
 
+	guard(mutex)(&chip->lock);
+
 	if ((chip->id & ID_FAMILY_MASK) == ID_ADT75XX &&
 	    (chip->config1 & ADT7516_SEL_AIN1_2_EX_TEMP_MASK) == 0) {
 		if (data > 255 || data < 0)
@@ -1962,6 +2067,8 @@ static ssize_t adt7316_show_int_enabled(struct device *dev,
 	struct iio_dev *dev_info = dev_to_iio_dev(dev);
 	struct adt7316_chip_info *chip = iio_priv(dev_info);
 
+	guard(mutex)(&chip->lock);
+
 	return sysfs_emit(buf, "%d\n", !!(chip->config1 & ADT7316_INT_EN));
 }
 
@@ -1975,6 +2082,8 @@ static ssize_t adt7316_set_int_enabled(struct device *dev,
 	u8 config1;
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	config1 = chip->config1 & (~ADT7316_INT_EN);
 	if (buf[0] == '1')
 		config1 |= ADT7316_INT_EN;
@@ -2130,6 +2239,10 @@ int adt7316_probe(struct device *dev, struct adt7316_bus *bus,
 
 	chip->bus = *bus;
 
+	ret = devm_mutex_init(dev, &chip->lock);
+	if (ret)
+		return ret;
+
 	if (name[4] == '3')
 		chip->id = ID_ADT7316 + (name[6] - '6');
 	else if (name[4] == '5')
-- 
2.56.1

