Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455686;
	b=32bRXkEAgLNGgSF1E/4EX3nyXfLQBEx+fikC3XF0iGP9w2lozkhatu2YCDAWClNVy4UC
	 hbGfVmT17RMbWpycMVPY3qT0EN5LiNo1pQTdATSM5fbmeGDcEHmrhxHOx791gf4EFCfGS
	 3OWdaq9DWfGXAd3Pss/J+PRprgkNcQyYDVO7/F792exXXU6e4awBId7YSAa7oH2DyiRFi
	 EK7EOVfvUIC4+3BIi1jl5BKDZugphbXB3b1jUpUnWVUQ84bYLdbpbFQlzjJre6/pTf9ux
	 Xh6XUcmBat4PhhFSLYIbYUjFKONX/NynDfLP61cm1P5c+tdZ472vs6TXBO+zpTzujDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zWQ3aL/0J0vHnj3gokVpDK13PcFLkY6i6bVeZaglveM=;
	b=0hXsi/xwaJ29EO9Ge+jPFpE9xpSvyS1vKOFxfqsNC1Iu3Fhb/ceCBezxsyx3cFyALI1L
	 MPn8nLp21PMpTNc1X9gZm72BX5Dq0lKXYk2KqI6E7Fq/ZFNn3rm3aAHFgYW2XLrUv0VGh
	 LN71MiNWNgmW1QcrtLTpk8HMkFgIJZ+uAGTi2oTTJgNgz8B1qnqwi3ymkiyUzu441idW5
	 loEZ2XjUZmx/04unCVPePR4JQrmKuGBrj4z0+1NOAxSf7oUlqsIX5n4ufuJzv5CbpgoRr
	 h20fToZR3IcGtx95s4RQxXRFk4rmTizE439z7N4hkTA+MmDsB9NMJskTtGMeInXs5Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lLkQzMUU;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E140606A32F
	for <linux-staging@lists.linux.dev>; Sat,  5 Dec 2026 07:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E140606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lLkQzMUU
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3874cf36e63so2384570eec.0
        for <linux-staging@lists.linux.dev>; Fri, 04 Dec 2026 23:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455684; x=1797060484; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zWQ3aL/0J0vHnj3gokVpDK13PcFLkY6i6bVeZaglveM=;
        b=lLkQzMUUywCTYUclC6VOhMxudwcjGIhkujCu0I9G3SG9ef4o5jCS8wezuF1c4U1NW4
         9ium5MZNq0vm2Td9y7+icDpH6A7pnzgCpDwZpbTBegzOEQXPjgihjhjReYndan1DG8va
         tx+IZcuhEmaBeXOQrXEJ61eS3Vlj6D5q1JnWPXR+qHr/bG8H4lqR/1ccLB5+d9tNU5dc
         yatJN1kR4nmVq/WwV+3Y+FncJ59UiIAOWTxe4aLy6uIjset3HlEPQRtc2ESlgRjw84EU
         7frj2rKJiuh/xHFZgb0sAuO+7+2+IHBQC3b+b8+mibdAAJmZwoQ8UT3nI4ZfnSuzek4l
         b8/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455684; x=1797060484;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zWQ3aL/0J0vHnj3gokVpDK13PcFLkY6i6bVeZaglveM=;
        b=XkcdkIa95+9p7n9kDlslGr2lgDX+4Dc4sYqFKj+JCur+tiK4szSmex9PN+ZrQFYAiI
         QMyIIbzPyDGUqVlMYZlCwEEts+1q1cuueYuI3f9+JsImZrnprb3rlU35dANNF7HKRoHZ
         Vbt1bOK7LvUMhtII0rxk2lcD8KdMr/qztOklq5kzHFAUFE+/KayRV14LTbwdpRZaess8
         O0KnOsUExqexyO3Ng5QUtPG83l0pCVeFEbvKsTXTpOdcQHJn9wWscANpZ9D5PzgV8qYE
         rZXOeB2Y7upYLhvWzXy0KTkkAGy5EA3UinpGVJ49LTWezzOJ/r434SOx+ojgpIjFj058
         0vIg==
X-Forwarded-Encrypted: i=1; AL+hErHzAwC6Ihn8mGPIlGRndyxYwR1PZTJxvfVgPF8qKHRdXHuNAxwFYDDCzwFVFcWUTq2Cqn6/46L/8iSoyymD@lists.linux.dev
X-Gm-Message-State: APuU4Z+DvhiFH6ZEK76BCkxO6Xb9dU21ZYzW/Kez3EiEoRy74ahG4EW3
	0BdMrb2TOxtNpwQUE2fK5s44o7iVHxPRSWWnLpBs+zVc8x+JFJ1l+pKy
X-Gm-Gg: AZFdTZeWwar4CluVechNfw1fjQZqFOaV33At6dtDxp7TEcJo91d4Miy3ylgECURnkZM
	M0oBmN9uHOWr+LRA1x21vrp//vundU0Ld+xBmt4B3wB2JK8rFbOdw32LPVRXuz5Cuv9qoSI4uSD
	qWu7h5On7T/0+430UIXAwzqoX+Bb2DZpaDJnDFGfaDLs4PCsQL09GSbL49AU8bxtxc2PGpzvSYY
	cu40/oSz/pDvYMJREHSzTzPJy3yJfPnUyHghB3/48Sw/fJDJ+cxOUReTg5eKeMQaBDbhVR9my/3
	SZsqfKtoKeiwaV2bZ7OHBOTZudpPrlMyMjxVrwxLhsLk58wkDedSSTPatnum/y6x8QA82GneZZi
	VS6X49KIGJlzMZZlhvHNg4IfDfn433q9Rr03zSkz27evJwjgiRhdfXbdCWuobzc7ty8kK8pnFHE
	8PL3fA3Rs9mrk7DTi6UuKXr08ntuUlb+Z63zGkwyCx9TijS9cInvtGuV6cEj0j7/GoUx7kRla1o
	/XZ8wjb6YzlwVx4r2+oHjHM2dZ7alEGfIhI9Az7D1uP4Tfi39g8zQbnmiPRJV5Dc0oxb6NSmajO
	+u62iRGv52EsdlbfBVnP+1ypLZ1kyaWa7sSLzZC5qceUYNyscxCg5mWHsKfdzTS1JsHrot4=
X-Received: by 2002:a05:7300:fb8a:b0:36c:b7b4:407e with SMTP id 5a478bee46e88-387521455e9mr5610692eec.22.1796455684381;
        Fri, 04 Dec 2026 23:28:04 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:64e2:d6f4:d375:17b2:cd0e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm17698956eec.0.2026.12.04.23.27.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 23:28:04 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-iio@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux@analog.com,
	Marcelo Schmitt <marcelo.schmitt1@gmail.com>,
	Punnay Sharma <punnaysharma805@gmail.com>
Subject: [PATCH v2 4/7] staging: iio: impedance-analyzer: ad5933: group cached settings in a struct
Date: Sat,  5 Dec 2026 12:57:24 +0530
Message-ID: <20261205072727.72026-5-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205072727.72026-1-punnaysharma805@gmail.com>
References: <20261205072727.72026-1-punnaysharma805@gmail.com>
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

ad5933_store() changes ctrl_hb, settling_cycles and freq_points before
it writes the new value to the chip. To undo that when the write
fails, the next patch has to save all three and put them back.

Move them into a new struct ad5933_settings, so that is one struct
copy. No functional change.

Suggested-by: Andy Shevchenko <andy@kernel.org>
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    New in v2. Patch 5 needs it.
    
    The members move inside struct ad5933_state, so the object code
    changes. To check that nothing else does, I put the old members in the
    new order by hand and compared objdump -dr of ad5933.o. It is the same
    with gcc and clang on x86_64, and with gcc on i386.
    
    In a virtme-ng VM with i2c-stub, I wrote every value from 0 to 65535 to
    settling_cycles and freq_points. The readback and the registers are
    the same before and after.

 .../staging/iio/impedance-analyzer/ad5933.c   | 44 ++++++++++---------
 1 file changed, 24 insertions(+), 20 deletions(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index f92dbcaaf034..6c6b087e3e26 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -84,18 +84,22 @@
 #define AD5933_POLL_TIME_ms		10
 #define AD5933_INIT_EXCITATION_TIME_ms	100
 
+struct ad5933_settings {
+	unsigned char			ctrl_hb;
+	unsigned short			settling_cycles;
+	unsigned short			freq_points;
+};
+
 struct ad5933_state {
 	struct i2c_client		*client;
 	struct clk			*mclk;
 	struct delayed_work		work;
 	struct mutex			lock; /* Protect sensor state */
 	unsigned long			mclk_hz;
-	unsigned char			ctrl_hb;
+	struct ad5933_settings		settings;
 	unsigned char			ctrl_lb;
 	unsigned int			range_avail[4];
 	unsigned short			vref_mv;
-	unsigned short			settling_cycles;
-	unsigned short			freq_points;
 	unsigned int			freq_start;
 	unsigned int			freq_inc;
 	unsigned int			state;
@@ -155,7 +159,7 @@ static int ad5933_i2c_read(struct i2c_client *client, u8 reg, u8 len, u8 *data)
 
 static int ad5933_cmd(struct ad5933_state *st, unsigned char cmd)
 {
-	unsigned char dat = st->ctrl_hb | cmd;
+	unsigned char dat = st->settings.ctrl_hb | cmd;
 
 	return ad5933_i2c_write(st->client,
 			AD5933_REG_CONTROL_HB, 1, &dat);
@@ -235,8 +239,8 @@ static int ad5933_setup(struct ad5933_state *st)
 	if (ret < 0)
 		return ret;
 
-	st->settling_cycles = 10;
-	dat = cpu_to_be16(st->settling_cycles);
+	st->settings.settling_cycles = 10;
+	dat = cpu_to_be16(st->settings.settling_cycles);
 
 	ret = ad5933_i2c_write(st->client,
 			       AD5933_REG_SETTLING_CYCLES,
@@ -244,8 +248,8 @@ static int ad5933_setup(struct ad5933_state *st)
 	if (ret < 0)
 		return ret;
 
-	st->freq_points = 100;
-	dat = cpu_to_be16(st->freq_points);
+	st->settings.freq_points = 100;
+	dat = cpu_to_be16(st->settings.freq_points);
 
 	return ad5933_i2c_write(st->client, AD5933_REG_INC_NUM, 2, (u8 *)&dat);
 }
@@ -348,21 +352,21 @@ static ssize_t ad5933_show(struct device *dev,
 
 	switch ((u32)this_attr->address) {
 	case AD5933_OUT_RANGE:
-		val = (st->ctrl_hb >> 1) & 0x03;
+		val = (st->settings.ctrl_hb >> 1) & 0x03;
 		return sysfs_emit(buf, "%u\n", st->range_avail[val]);
 	case AD5933_OUT_RANGE_AVAIL:
 		return sysfs_emit(buf, "%u %u %u %u\n",
 				  st->range_avail[0], st->range_avail[3],
 				  st->range_avail[2], st->range_avail[1]);
 	case AD5933_OUT_SETTLING_CYCLES:
-		return sysfs_emit(buf, "%d\n", st->settling_cycles);
+		return sysfs_emit(buf, "%d\n", st->settings.settling_cycles);
 	case AD5933_IN_PGA_GAIN:
-		val = st->ctrl_hb & AD5933_CTRL_PGA_GAIN_1;
+		val = st->settings.ctrl_hb & AD5933_CTRL_PGA_GAIN_1;
 		return sysfs_emit(buf, "%s\n", val ? "1" : "0.2");
 	case AD5933_IN_PGA_GAIN_AVAIL:
 		return sysfs_emit(buf, "1 0.2\n");
 	case AD5933_FREQ_POINTS:
-		return sysfs_emit(buf, "%d\n", st->freq_points);
+		return sysfs_emit(buf, "%d\n", st->settings.freq_points);
 	default:
 		return -EINVAL;
 	}
@@ -395,17 +399,17 @@ static ssize_t ad5933_store(struct device *dev,
 		ret = -EINVAL;
 		for (i = 0; i < 4; i++)
 			if (val == st->range_avail[i]) {
-				st->ctrl_hb &= ~AD5933_CTRL_RANGE(0x3);
-				st->ctrl_hb |= AD5933_CTRL_RANGE(i);
+				st->settings.ctrl_hb &= ~AD5933_CTRL_RANGE(0x3);
+				st->settings.ctrl_hb |= AD5933_CTRL_RANGE(i);
 				ret = ad5933_cmd(st, 0);
 				break;
 			}
 		break;
 	case AD5933_IN_PGA_GAIN:
 		if (sysfs_streq(buf, "1")) {
-			st->ctrl_hb |= AD5933_CTRL_PGA_GAIN_1;
+			st->settings.ctrl_hb |= AD5933_CTRL_PGA_GAIN_1;
 		} else if (sysfs_streq(buf, "0.2")) {
-			st->ctrl_hb &= ~AD5933_CTRL_PGA_GAIN_1;
+			st->settings.ctrl_hb &= ~AD5933_CTRL_PGA_GAIN_1;
 		} else {
 			ret = -EINVAL;
 			break;
@@ -417,13 +421,13 @@ static ssize_t ad5933_store(struct device *dev,
 
 		/* 2x, 4x handling, see datasheet */
 		if (val > 1022) {
-			st->settling_cycles = round_down(val, 4);
+			st->settings.settling_cycles = round_down(val, 4);
 			val = (val >> 2) | (3 << 9);
 		} else if (val > 511) {
-			st->settling_cycles = round_down(val, 2);
+			st->settings.settling_cycles = round_down(val, 2);
 			val = (val >> 1) | BIT(9);
 		} else {
-			st->settling_cycles = val;
+			st->settings.settling_cycles = val;
 		}
 
 		dat = cpu_to_be16(val);
@@ -433,7 +437,7 @@ static ssize_t ad5933_store(struct device *dev,
 		break;
 	case AD5933_FREQ_POINTS:
 		val = clamp(val, (u16)0, (u16)511);
-		st->freq_points = val;
+		st->settings.freq_points = val;
 
 		dat = cpu_to_be16(val);
 		ret = ad5933_i2c_write(st->client, AD5933_REG_INC_NUM, 2,
-- 
2.56.1

