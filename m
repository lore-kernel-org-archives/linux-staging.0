Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419515;
	b=KHB0tjkVvHsuyRUPCRCrg5pAJJlqQjO6lGYKDJHOqkGHmI17phDTCm+ZETBV3/blmOBE
	 9u7qH9oODvLNxhOTOU6LbBY1zVVcS8uU/VorZ5reW/MUMX54I2XnKT1jH3L2T6HrBAFyq
	 IT7PnDzM4Xu6jQOXW/rQ8aw1f5s1kb5waQrLYFSm8LOoAvYt0qyzCHT8z1myXT4hxZekl
	 MFP9OD7dhhLCmuu8bFROz2pn3MlmRqRqLtKh237dTJ85Qf0GZ1p1A1gcX75rSCP1tCBWw
	 uAZf0n06IvV5yRO94Za6RfkWUkPvxhzCHskenT+7b7Tznv1Cn5Pc5/35TJkqTnJNwRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OevjW7NyAm5IvNYUdG/WSyLBNA30L1Dk6X4ao19uKt0=;
	b=FFBmNmMOT7Y3JBTatq2LFcWWFm0LhvTVBG2Ftj7Jl0xdAQzA7qCvKPGeP1irKAww7whL
	 AUms8qHBP5XOBhMgQxQqgf/dcu6BuamdqmrdTxJmCAV7ZANY+WlfFwHfveySXaTPzqyiP
	 vN1VOZVETvUBhlCYjnsfjQzzKz+GYuF5HZyypsMt7jghiGgbNu9AVt/+RNgiQtDdDBOn0
	 ctirygFoXSJI17LYzXjI/Pu20bLvckqoo4TeUcBDGwm3pa7clhcdxATaDjDIzzOC3OyIT
	 gLsamSfgGUtTv+mqCFf/gtR7jSRAWDPSKmY2juirQrwrOlOTADTJ+gf79Bcl4cnL1Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kFNYdbAD;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3560B606A324
	for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 11:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3560B606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kFNYdbAD
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so849689a12.1
        for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 03:11:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797419514; x=1798024314; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OevjW7NyAm5IvNYUdG/WSyLBNA30L1Dk6X4ao19uKt0=;
        b=kFNYdbADaLzyOVpDaCWbtwIw7RfUKDSOyORpLJjd44WXD06I70au6cXTLKkUkteO48
         bJkXEWYRqZBGkc5vZjRpIcqXlGJRfCiIj1SNBjDZBIzeFZGnMMCFEpdKF+OjVL9GrwTP
         WzrVwj5iW/mn+wnBthQH0zoZzLrluWMyxB6iTVB1G1n7o/YrhGV8zy94B+8SheU+M+wp
         pY4xRRTw+r5dlfbR+b+kRPjLEn8AKQGEK2zbT0oc8KVSgO3KWWnu5qygYSy/ghwVRM7b
         p73QSAB3krrorJbPy9R+QqIY9dDxHS6eIT3Wv/mT6mq+vItRFvdUP1ZZHL0JXsVzTcHJ
         VuAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419514; x=1798024314;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OevjW7NyAm5IvNYUdG/WSyLBNA30L1Dk6X4ao19uKt0=;
        b=2CZmC44M3icYFscAOmt+pJrYGV3qwogPJ/Ur9P+1zP0WcNj+2+EhUglWlmTKa/kGJl
         nG8099Iot9IL6Dy4eipcuRwxVxaWsEBpQlTQblI6LbPOfHwX8zPmvWFPkX+X1hs9Nak4
         V9AriTj1tjgRcEJzcfTKXN97AonMxHQBSOozt3yxJesg+5BI4NbxiAcD6elKKICJlyna
         POhJaZVlCDrqFekdTqRX94SiN2bTl4i6eCHqyRuia9kFr8FN/IAIb1PpFvBcuY4TN82V
         N87A0GQetPdra2dYBWlohxilBL5k8Oe+bRc9yqCN9Mo7+dbHEXEvCV/5Y5qU7iQcD3Ej
         b0hQ==
X-Forwarded-Encrypted: i=1; AL+hErHCgfoWicALDbic4JF2MDpjZTSAba+g92FwMvl4jSpSnXnmhdtvOOpqHfTJ6OteVGtAuENo7gZFX1HfFJex@lists.linux.dev
X-Gm-Message-State: AB4q+uEsRRdarWx79oJ/paEzoqRVMLZ4WqWXsnyyhB+rwGVK//VIzy4B
	LSz4zjjMo3CvnLbtnEFI/G9V7wSytSdq4NXMc9o2oCAGb/FQtj0VAy0u
X-Gm-Gg: AZFdTZch4/iUftH0ry33st0+5V446PNoUFf3D6RAYA5pA+4nzHQAZiyQZi1iqirkmb6
	78OYjcrsKkgagIN8PuX3T/PkmW24JzU9MXVOzYNUM7gXA6edGkP2VVvF4N2IKgZ6sOJFN4m9hWq
	Mc5EHVWJ8kQ+iLMe8zr/tp9gBhRm3V9HNQeJOzKIXXm+CuZiIFEtKhjhIGREwsC0HtlsbuPI4G9
	Wi7td+lJ8LmoVNXODynXs0wdvmLr3Q7hNb7kEEJKHNN06B246c/JE38ylahJy7oD7hjeu0EvpN5
	lU6sgD99cLFCIsd7l22lDqAD6qeDISUf7Mcjs8hsW2W0GK1zBn9pZbN7uff6tyAr05x+MExbi3Z
	iPysq7zDlx6JRQukiRnZp1H9OCk8TO4HfNFMAkVydQ389JJapVgSnIbO8b6Sqkf+OynKEHDu4nU
	5MZW5Utp01z9g5cAvrLGqUue6Z7/z/TA2kVTMdMuFVbkRfG8QYHRkGzqtp/DCX9CzzdoTAluR5F
	nQfuDfQP9P1WJsgMkRx8JZd5BNLOLroZiVyfJjvxZixdNug/pEN6jLDvLNnr1S4bvWommagzSYl
	4LbyqRqaADkXFLKskJutrrkqCaOZ89AfPyT/0Q73ygeAkPJsAlb6TXZUlJykVVlmyakQyKeYUY2
	OBFbjcJnIq3RQf+FQadDYjQ4QdkaMCmqTzFeGr3z3
X-Received: by 2002:a05:6a20:3d05:b0:427:132a:5d38 with SMTP id adf61e73a8af0-428313cbac5mr2048661637.65.1797419514555;
        Wed, 16 Dec 2026 03:11:54 -0800 (PST)
Received: from fedora (ec2-13-214-30-162.ap-southeast-1.compute.amazonaws.com. [13.214.30.162])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8b2f9sm2441963a12.23.2026.12.16.03.11.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:11:54 -0800 (PST)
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
Subject: [PATCH v1 1/2] staging: iio: adt7316: fix adt7316_set_int_mask() mask and error handling
Date: Wed, 16 Dec 2026 19:11:21 +0800
Message-ID: <20261216111122.166865-2-dylanliu050903@protonmail.com>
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

Fix four bugs in adt7316_set_int_mask():

1. Define ADT7316_TEMP_AIN_INT_MASK as ADT7316_TEMP_INT_MASK |
   ADT7516_AIN_INT_MASK so AIN2-AIN4 bits (0xE0) on ADT75xx are not
   stripped when computing INT_MASK1 or ignored in the mask check.
2. Allow valid combined masks up to (ADT7316_TEMP_AIN_INT_MASK |
   ADT7316_VDD_INT_MASK) instead of rejecting any value above
   ADT7316_VDD_INT_MASK (0x100), so VDD and temp/AIN interrupts can be
   enabled together as initialized in adt7316_probe().
3. Always compute and write the inverted INT_MASK1 register value even
   when (data & ADT7316_TEMP_AIN_INT_MASK) is zero, avoiding writing the
   stale INT_MASK2 value into INT_MASK1.
4. Check and return -EIO if either INT_MASK2 or INT_MASK1 bus write
   fails, and update chip->int_mask per register with the active-high
   logical mask instead of overwriting it with the inverted INT_MASK1
   register value.

Compile-tested only with make W=1 C=1 drivers/staging/iio/addac/adt7316.o.

Fixes: 35f6b6b86ede ("staging: iio: new ADT7316/7/8 and ADT7516/7/9 driver")
Signed-off-by: nihil-sum <dylanliu050903@protonmail.com>
---
 drivers/staging/iio/addac/adt7316.c | 36 ++++++++++++++++-------------
 1 file changed, 20 insertions(+), 16 deletions(-)

diff --git a/drivers/staging/iio/addac/adt7316.c b/drivers/staging/iio/addac/adt7316.c
index 20f6052cc7fb..86aeae66f5af 100644
--- a/drivers/staging/iio/addac/adt7316.c
+++ b/drivers/staging/iio/addac/adt7316.c
@@ -207,7 +207,7 @@ struct adt7316_chip_info {
 #define ADT7316_TEMP_INT_MASK		0x1F
 #define ADT7516_AIN_INT_MASK		0xE0
 #define ADT7316_TEMP_AIN_INT_MASK	\
-	(ADT7316_TEMP_INT_MASK)
+	(ADT7316_TEMP_INT_MASK | ADT7516_AIN_INT_MASK)
 
 static ssize_t adt7316_show_enabled(struct device *dev,
 				    struct device_attribute *attr,
@@ -1846,12 +1846,12 @@ static ssize_t adt7316_set_int_mask(struct device *dev,
 {
 	struct iio_dev *dev_info = dev_to_iio_dev(dev);
 	struct adt7316_chip_info *chip = iio_priv(dev_info);
-	u16 data;
+	u16 data, mask1_bits;
 	int ret;
 	u8 mask;
 
 	ret = kstrtou16(buf, 16, &data);
-	if (ret || data >= ADT7316_VDD_INT_MASK + 1)
+	if (ret || data > (ADT7316_TEMP_AIN_INT_MASK | ADT7316_VDD_INT_MASK))
 		return -EINVAL;
 
 	if (data & ADT7316_VDD_INT_MASK)
@@ -1860,22 +1860,26 @@ static ssize_t adt7316_set_int_mask(struct device *dev,
 		mask = ADT7316_INT_MASK2_VDD;	/* disable vdd int */
 
 	ret = chip->bus.write(chip->bus.client, ADT7316_INT_MASK2, mask);
-	if (!ret) {
-		chip->int_mask &= ~ADT7316_VDD_INT_MASK;
-		chip->int_mask |= data & ADT7316_VDD_INT_MASK;
-	}
+	if (ret)
+		return -EIO;
+
+	chip->int_mask &= ~ADT7316_VDD_INT_MASK;
+	chip->int_mask |= data & ADT7316_VDD_INT_MASK;
+
+	if ((chip->id & ID_FAMILY_MASK) == ID_ADT73XX)
+		mask1_bits = ADT7316_TEMP_INT_MASK;
+	else
+		mask1_bits = ADT7316_TEMP_AIN_INT_MASK;
+
+	/* mask in reg is opposite, set 1 to disable */
+	mask = (~data) & mask1_bits;
 
-	if (data & ADT7316_TEMP_AIN_INT_MASK) {
-		if ((chip->id & ID_FAMILY_MASK) == ID_ADT73XX)
-			/* mask in reg is opposite, set 1 to disable */
-			mask = (~data) & ADT7316_TEMP_INT_MASK;
-		else
-			/* mask in reg is opposite, set 1 to disable */
-			mask = (~data) & ADT7316_TEMP_AIN_INT_MASK;
-	}
 	ret = chip->bus.write(chip->bus.client, ADT7316_INT_MASK1, mask);
+	if (ret)
+		return -EIO;
 
-	chip->int_mask = mask;
+	chip->int_mask &= ~mask1_bits;
+	chip->int_mask |= data & mask1_bits;
 
 	return len;
 }
-- 
2.56.1

