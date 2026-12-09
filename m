Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819377;
	b=iCwg80CsQLB8kC3NuEbPe6TM+jMAlbageqX8uZJPQSJPba890t/Eia9FqJhDqE2DbAA3
	 yMYYdFFKUvdRJGCw0Mrr2+HCf1cm8THp/8DB8k59nLHY1UCC+vqxNrpqeCa03phfm/8J9
	 6HijH5oeECuPPdC53BTLEmkvOSB9JWnbyjrlIRWYsnzL6yWbar6/+3aF5bYG25iaL/NV2
	 wE1EmYUs5GOkAu8GJE/IUl0YKfK5ViTmmd7qFvMZDVa5Rzz22lRMDzTJPD1ZO8i5BG2z2
	 F/HsnwDkUoO4G8O/m4PKwp9b1oLrRt4AJfdt4JslzjXu4A0qPFf0YQhX7H6D07qPJ6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f1fA66vXdbXaSQGieaXeCQgdbe7Es8xtCVqnLMyTAK0=;
	b=vIWrDMrxfPiEDRGy8stGuh+P/9mvYjg99UkphI+I8PCFRkNHkh/Jb2AiH3o9nl6kLLm7
	 ODEVldIFFPIhBIijPEwEHeUGoK/ha5RUUfHi06X4MhE3xuhqfXlRrIp835sXD9AwjiEC/
	 haOP8JPdu4zJeUa45l9YQKGSIYusIGA3CfWjdp+rtmJdUKK2xgkBgmIdP6D/ZtbX3MQNU
	 P/cSgf4z4rhNyULWPIN+U251O4mHBJMzmEyY7GfuTpUxXgJHTXODl1/lhi1Qm8gS/OPCp
	 VBEaWeU59ZcMdz8ky0qega4c/uAjICP0gQKV2Hlqfw84GEIUnZ/76y21bGMw1Aqv2Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AkByTWqa;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E1EB606A338
	for <linux-staging@lists.linux.dev>; Wed,  9 Dec 2026 12:29:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E1EB606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AkByTWqa
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-385c497bf94so1774044eec.1
        for <linux-staging@lists.linux.dev>; Wed, 09 Dec 2026 04:29:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796819376; x=1797424176; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f1fA66vXdbXaSQGieaXeCQgdbe7Es8xtCVqnLMyTAK0=;
        b=AkByTWqaHARhEFSNPN26b3UeWrmUkmp0uC1OL3DFlFBjKlfmOGkCuv3qcSDkUQMbkY
         0ix+qYz77RBWOrZpcxfRt/06h/5TnhxrKQIZ7UCWaoQocITD+GjjxMGR73umcDEq2W8V
         MAThw1jHbjYcrdxJJlcpDCy6mkEA/Pfo3cPmMLRP+8Ny9uVPlrwq1+SJH1LIFlOHsC+x
         SztKk6IY3A8Kob96AEIz1ZXQHH3qdW453tFITJqnpX+slO1/cnlO9ovZ8WYH87AOpowN
         upD0oA2SREPG0IyrYYEL2rMM1hTzw5CxgfWhjzs7ZRLW5/pr5i1Ged/D8nskllZJR4ob
         +2Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819376; x=1797424176;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f1fA66vXdbXaSQGieaXeCQgdbe7Es8xtCVqnLMyTAK0=;
        b=sZOuwXwhzLs2ap2BWDhg8je0AWEd6cWpftrOSqV+AThprEGcG6P2zcpyISRrBzUN0H
         /rwCGFfXEoyOgCqYFbEoX2AMIgJyy2AgMDeGnxvjYAigP6YlUK4PpdRo5Cx03r3r40dl
         f59R/qTFV3QYuXPAMWu/UuMueRR5y2sUkjbP3aUyPXx4S7jVAK676ADLcogdi+9xHmV6
         UFIQvaX9OT6aWFct1FZvGVcVOsXXLuUyxEqK2uZ2eV8UeZK0Y8kyVZpYIozqhboXXPCt
         TZtghmdDEbgzU+Ljd21+TSaFxToXEYM3lDERNjV+i1hmMSU5aOlSQwDsexNnYfX8a7LM
         mSCg==
X-Forwarded-Encrypted: i=1; AL+hErF+ldCWaSKceUO5zEH1oCQt1JU4ZKzeXF6AICgG9Ffuiq4ygod6sfiknIg2qsS10S+pgwvykt4dijhbDSur@lists.linux.dev
X-Gm-Message-State: AB4q+uEyMugale56UaFyzExrZLQIt94Dv27zF9PwbxxJ7oXYgWXNK1iQ
	H85uGLf+DTub9XDOexFy37kkZUU2NhaHr0288my0RUqLUVC8juGQkQWJ
X-Gm-Gg: AZFdTZdvLurss1IJAocuGbZNg6+5CYZxF9JgETLh4FQ3MaAcQDNWovCOcZc0JzuBqS2
	bFNe9ayvWfpkOYzBJacz1xdEk5GuaXVvfBwLFUPLtq+KWXN5k8FYmcFcJDK2pgWTEj1D0tszoQu
	h74pejchIFgw6SP5ZSb6+3BerqeZmyTM0ohu1rSVl615PSHZV8IRtzwQF0Lk58350q05+ZB9WpN
	HvsolSnO/T5DuGpoesiSKHMewly44qCAEihYL0pkEX3sCFrVHiKdPBfkZapitMUbimHCmZJ+Hxq
	wZzZyL0y1pHN5uycRW1akUXl5eo4F9a3qj3Yzfa8HqrL49NsfDkPcSbLwRVWGg4LC4lERLvpXEJ
	Yo9jZpB8vhNGm4FDbzNZY4ajjUy887hLBbKuPRmjsOc80KHHPBVLWCMpOM0Tg1ooBX65GZGqcLf
	KtDI+WJ+v6bljGKLgzUnjqqJnMulAyTbczccXpRh5HrH4MPx+fkI0ARXJIdBZ0Lu9PLEIaWGdQm
	JQ+BUV4Thtu9q/bz0DSt+j6oanrupS3HMMdEnwEGn2wYSDF8tFJhkiZ/WKdDZPcB3R6bg//ywmP
	1QFx5XoqKuuf8W+ItRIKPhK86GTrUq/YFyZSGVllYzTlyugMExfMJDe1EfbcRkAk8oxHySw=
X-Received: by 2002:a05:7301:a08:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-389bc521176mr2561776eec.14.1796819375442;
        Wed, 09 Dec 2026 04:29:35 -0800 (PST)
Received: from localhost ([2401:4900:1c6f:9276:7ac0:1dad:83db:ca84])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becad15fsm8806498eec.2.2026.12.09.04.29.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:29:35 -0800 (PST)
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
Subject: [PATCH v3 4/6] staging: iio: impedance-analyzer: ad5933: keep old values on failed writes
Date: Wed,  9 Dec 2026 17:58:59 +0530
Message-ID: <20261209122901.168754-5-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209122901.168754-1-punnaysharma805@gmail.com>
References: <20261209122901.168754-1-punnaysharma805@gmail.com>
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

ad5933_store() updates the driver's copy of a setting before writing it
to the chip, and keeps it if the write fails. The attribute then reads
back a value the chip never got. For the output range and PGA gain,
ad5933_cmd() also sends the failed bits in ctrl_hb with every later
command, so the next buffer enable applies them anyway.

Work out the new value in a local and only store it once the write has
succeeded. Use IIO_DEV_ACQUIRE_DIRECT_MODE() and guard() for the mutex
at the same time, so the error paths can return directly.

Fixes: f94aa354d676 ("iio: impedance-analyzer: New driver for AD5933/4 Impedance Converter, Network Analyzer")
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    v3: reworked as Jonathan suggested. The new value is kept in a local
    and stored only after the write succeeds, so nothing is saved and
    restored. Direct mode uses IIO_DEV_ACQUIRE_DIRECT_MODE(), the lock uses
    guard(mutex), and errors are returned directly. v2 patch 4 (group
    cached settings in a struct) is dropped, as this no longer needs it.
    The note about a failed second byte moved from the commit message to
    here.
    
    Tested in a virtme-ng VM with a throwaway copy of i2c-stub that makes
    the next write fail with -EIO. The copy is test code only. I have no
    AD5933 hardware, so this does not show a real bus error.
    
    Before: echo 198 > out_altvoltage0_raw fails with -EIO but reads back
    198. echo 1 > in_voltage0_scale fails but reads back 1. After a buffer
    enable and disable, 0x80 is 0xa3, so the chip got both failed settings.
    A failed settling_cycles write of 1023 reads back 1020, but 0x8A/0x8B
    still hold 100. A failed freq_points write of 200 reads back 200,
    but 0x88/0x89 still hold 100.
    
    After: each failed write reads back the old value, and 0x80 stays 0xa0.
    The same writes without a failure give the same results as before. I
    also wrote every value from 0 to 65535 to settling_cycles and
    freq_points. The return codes, readback and register bytes are the
    same as with patch 3.
    
    I also wrote each attribute 10 times with the buffer enabled (all
    -EBUSY), then invalid values (all -EINVAL), then valid values, which
    all worked. So direct mode and the lock are released on every path.
    The base tree gives the same results. No lockdep or KASAN reports.
    
    smatch prints one warning for this patch, from the helper itself:
    include/linux/iio/iio.h:792 "passing zero to 'ERR_PTR'". ad7768.c,
    which already uses IIO_DEV_ACQUIRE_DIRECT_MODE(), gets the same line.
    
    Not covered: a write that fails halfway. settling_cycles and
    freq_points are two bytes each, and ad5933_i2c_write() sends them one
    byte at a time. If only the second byte fails, the chip keeps the new
    first byte until the next good write to that attribute. The driver did
    the same before. With byte 2 failing, settling_cycles 100 -> 1023
    leaves 0x0664 in 0x8A/0x8B (400 cycles), and points 100 -> 511 leaves
    0x0164 (356) in 0x88/0x89. Both attributes read back 100. The registers
    are the same on the base tree, but the attributes read back 1023 and
    511 there.

 .../staging/iio/impedance-analyzer/ad5933.c   | 73 ++++++++++++-------
 1 file changed, 45 insertions(+), 28 deletions(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index 829e3be8c86d..94c5fff77949 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -391,8 +391,9 @@ static ssize_t ad5933_store(struct device *dev,
 	struct iio_dev *indio_dev = dev_to_iio_dev(dev);
 	struct ad5933_state *st = iio_priv(indio_dev);
 	struct iio_dev_attr *this_attr = to_iio_dev_attr(attr);
-	u16 val;
-	int i, ret = 0;
+	unsigned char ctrl_hb;
+	u16 val, cycles;
+	int i, ret;
 	__be16 dat;
 
 	if (this_attr->address != AD5933_IN_PGA_GAIN) {
@@ -401,67 +402,83 @@ static ssize_t ad5933_store(struct device *dev,
 			return ret;
 	}
 
-	if (!iio_device_claim_direct(indio_dev))
+	IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
+	if (IIO_DEV_ACQUIRE_FAILED(claim))
 		return -EBUSY;
 
-	mutex_lock(&st->lock);
+	guard(mutex)(&st->lock);
+
 	switch ((u32)this_attr->address) {
 	case AD5933_OUT_RANGE:
-		ret = -EINVAL;
 		for (i = 0; i < 4; i++)
-			if (val == st->range_avail[i]) {
-				st->ctrl_hb &= ~AD5933_CTRL_RANGE(0x3);
-				st->ctrl_hb |= AD5933_CTRL_RANGE(i);
-				ret = ad5933_cmd(st, 0);
+			if (val == st->range_avail[i])
 				break;
-			}
+		if (i == 4)
+			return -EINVAL;
+
+		ctrl_hb = st->ctrl_hb & ~AD5933_CTRL_RANGE(0x3);
+		ctrl_hb |= AD5933_CTRL_RANGE(i);
+		ret = ad5933_i2c_write(st->client, AD5933_REG_CONTROL_HB, 1,
+				       &ctrl_hb);
+		if (ret)
+			return ret;
+
+		st->ctrl_hb = ctrl_hb;
 		break;
 	case AD5933_IN_PGA_GAIN:
-		if (sysfs_streq(buf, "1")) {
-			st->ctrl_hb |= AD5933_CTRL_PGA_GAIN_1;
-		} else if (sysfs_streq(buf, "0.2")) {
-			st->ctrl_hb &= ~AD5933_CTRL_PGA_GAIN_1;
-		} else {
-			ret = -EINVAL;
-			break;
-		}
-		ret = ad5933_cmd(st, 0);
+		if (sysfs_streq(buf, "1"))
+			ctrl_hb = st->ctrl_hb | AD5933_CTRL_PGA_GAIN_1;
+		else if (sysfs_streq(buf, "0.2"))
+			ctrl_hb = st->ctrl_hb & ~AD5933_CTRL_PGA_GAIN_1;
+		else
+			return -EINVAL;
+
+		ret = ad5933_i2c_write(st->client, AD5933_REG_CONTROL_HB, 1,
+				       &ctrl_hb);
+		if (ret)
+			return ret;
+
+		st->ctrl_hb = ctrl_hb;
 		break;
 	case AD5933_OUT_SETTLING_CYCLES:
 		val = clamp(val, (u16)0, (u16)0x7FC);
 
 		/* 2x, 4x handling, see datasheet */
 		if (val > 1022) {
-			st->settling_cycles = round_down(val, 4);
+			cycles = round_down(val, 4);
 			val = (val >> 2) | (3 << 9);
 		} else if (val > 511) {
-			st->settling_cycles = round_down(val, 2);
+			cycles = round_down(val, 2);
 			val = (val >> 1) | BIT(9);
 		} else {
-			st->settling_cycles = val;
+			cycles = val;
 		}
 
 		dat = cpu_to_be16(val);
 		ret = ad5933_i2c_write(st->client,
 				       AD5933_REG_SETTLING_CYCLES,
 				       2, (u8 *)&dat);
+		if (ret)
+			return ret;
+
+		st->settling_cycles = cycles;
 		break;
 	case AD5933_FREQ_POINTS:
 		val = clamp(val, (u16)0, (u16)511);
-		st->freq_points = val;
 
 		dat = cpu_to_be16(val);
 		ret = ad5933_i2c_write(st->client, AD5933_REG_INC_NUM, 2,
 				       (u8 *)&dat);
+		if (ret)
+			return ret;
+
+		st->freq_points = val;
 		break;
 	default:
-		ret = -EINVAL;
+		return -EINVAL;
 	}
 
-	mutex_unlock(&st->lock);
-
-	iio_device_release_direct(indio_dev);
-	return ret ? ret : len;
+	return len;
 }
 
 static IIO_DEVICE_ATTR(out_altvoltage0_raw, 0644,
-- 
2.56.1

