Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260013;
	b=ulAiEg7k3Uf/4POywgoOjxqIWLRmrLTSMVE7/Kf6ti6jruVXqjMVGIRqFoboPd09/jTs
	 DCFc5U3wY7cTzf4USKyCV7Wmad7CcEaor7WeuTq5MqqSIApVotScDpSB/hfaRp8Jdow4N
	 1RiuqRBVzEfLGc0dyZ7Ar1DjT7bhFYaEzBzbLFvflPv4yB0Rm9w/dFKIebBF1qb4Y7nKd
	 7Ir7GJGM+NWsahi9dpJ/EkOLS+bw7QWgS2FdvUkpQh013DRIeKbSO+anHD647f0ikMaXI
	 JpInDsQnsL2Nz0FYQ0OHThkBeVuqii9sWE3I0qRPCDdp4nNnp5JL9v+1AfshnXcpgww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8TtX3mgLQe1Wxc1BkxKTRouHtQCf+NKcdtqtBoWcGUY=;
	b=0JgAUczYU3Ze5Awa7N0klEbCqnMpC15rYvGFgwmBUKiXQn57RumY7q0mOx1kRM7+tUwX
	 cAoJftNtDP74PppZPlSul9VcYvjy27bP1jo98YehVVF+hgx9KaLO2HUQBeMvm6xseI+Nd
	 TusPw5f8d5AkakZBnnCc1gojuHBghb4It2GrkoLgCuFORGvYmceSPQsPTYIVKlOllTS28
	 AFYlLLOXqCiKcAubvk4kr6ConaGD69ZaZeOTySG6G0++z2357JzE+DD2djOaCHN3239qy
	 o+AqnnpgpF3jqYHjU1AST+PToAGgCj+yKBfcaBM4K1Z6wOG6Da8fWEQybv18YkyC5zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LWWfLvSg;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2823A606A32D
	for <linux-staging@lists.linux.dev>; Mon, 14 Dec 2026 14:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2823A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LWWfLvSg
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f49f3fe7fbso10594185ad.2
        for <linux-staging@lists.linux.dev>; Mon, 14 Dec 2026 06:53:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797260012; x=1797864812; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8TtX3mgLQe1Wxc1BkxKTRouHtQCf+NKcdtqtBoWcGUY=;
        b=LWWfLvSgiqyLddxTMtmkPvI9PbfM/1maGtbgS4DUVvswo1cm7ZEC7nVTJqSvGiVjgd
         VnWEampta1gnsnIW4knyiF3Gj3TvodLqDrCtGyVOM94MK+7rbCDkeS0LFRbJGkeNdy9F
         VVjPzY1/jEdPwuX6JNixEGFn38goWl5zAbbRI+LOYzjT72XGQljNVW6a+BeR0fsTPlx9
         Esxe8VgHZ6S1v3mKaVAJ8K5U08xIQd7jJ3K8qKcM0OYqXqYNPfe0jaN4nQKc1oBArE3p
         ZxJAM8RSGkFKxpod38GHtWhKjYx2+msnffhZIkoNXVGv2n252pFG8a4tSeOP9KORiivs
         hRgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260012; x=1797864812;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8TtX3mgLQe1Wxc1BkxKTRouHtQCf+NKcdtqtBoWcGUY=;
        b=aU+Iv56HOS+Np8OlQJvD4SChRzfFps3x9zq3boBBO+T65cbucosSxTgajVvFq/8ihH
         diS/dWseT/JvBNzDVW+Sr8qq53zHW7NJgjgH9lkT/+bZ9OnUX4dwYS1H7FZoY/1zO66A
         et2wcfraFVVT1yLSP0qoU4kIVe4czj9YqoXvxvuJB2Zv5RK9oKkb+J2xhB61a5HymAUb
         7guwECElYzpMYtfA8PdwVnZ/chfecLwfUW2LkwFgdwRzf9VLmIRAnJmPZbeMbml51N7+
         9EmC1TL16uXaF2gs9UOYNLLKPlOwdUEAqbonFa0U9Ud1EKUv4CAePm+C/uFJofKICZO/
         5AgA==
X-Forwarded-Encrypted: i=1; AL+hErE+wzrvX/3HfumXeI9iHhrKL/VQZV8VlELp4HNjxLzPnUEvnKNnsgKv0g6U1S3aeAu3c/FhP1h8Fu2lr4Af@lists.linux.dev
X-Gm-Message-State: AB4q+uHEZCZTr9NNyz+3NDUx9QgBoaF7R0E2M+sKAkn2w43lSRGSbgRH
	cI+7tJsIDf+moxEh5sDqBmaR32ZpM9Z2UCucwHn0TTJT9Ze5LnjKQBze
X-Gm-Gg: AZFdTZdqwbsUDZwkLqB4WxltSY+7N5/rg2lkk0/g4HNFnw+XjUNq3eHQilSRn7c5km6
	kLy1qKlXfxVNJycTcyOapHVNROroJonoD3CDiDBalQ5bCwnDvgqklOuXv0Abg1CFXpIRK3z76he
	0Cvj14uW6d5r6cjnBC09/iUKLCoYzcwj5Q3iTc3M7eMdJ4YcCb38mKTyFE/+hDO5bkm/C5Ta7zJ
	ikUCsrv5f6Eu7giNuQ5BsOp4gtMWRxwHPjVxoYC7INnGE9faiMhzBoi+rBv90PggGDk7cEkhd/7
	TdqM63MtY72lz7lJtmkfj/AihvaBd7ICggy8HxyrF3f87LBOjzHgudIc7z2ck2iibRJu+Krhx/E
	Ig2dg4UhDKpqYxt+waBx4efDD7JLp0a94iYSn+KhCJu3Mff4uSNVRwOgZmB+HZTlroyaetE2TLJ
	TUFRCCmBEtzcx1mCpw+/XPnSDLZiPST57TMxChLC5FJvtcdcR00A3krLeCRx664FZ4gnWjNIrt5
	/e10x74kPtXWblAmO8hdBwCVf4yxzzG9ZS2/xL7+CMHWFTPxnN68SEPN/bcq03WLXAWNdJhqogC
	SdtOoJB5zQ6hpHzDjaT/cfGhpU5W4D1jNFRUzfbS9oAqvBkUrcJgghe4K9oEfUfrEt4LF3wwj72
	JaP1EQ5PtV0ZBzVXo
X-Received: by 2002:a17:902:f791:b0:2ed:cb6b:8b96 with SMTP id d9443c01a7336-2f49f59a53bmr55426815ad.23.1797260012419;
        Mon, 14 Dec 2026 06:53:32 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:b6e3:8617:d4dc:874d:91e2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71e28sm47389805ad.53.2026.12.14.06.53.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:32 -0800 (PST)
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
Subject: [PATCH v4 4/8] staging: iio: impedance-analyzer: ad5933: keep old values on failed writes
Date: Mon, 14 Dec 2026 20:22:52 +0530
Message-ID: <20261214145256.196744-5-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214145256.196744-1-punnaysharma805@gmail.com>
References: <20261214145256.196744-1-punnaysharma805@gmail.com>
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
    v4: no change. Andy pointed out that this gets smaller if the settling
    cycles math is reworked first. I kept the fixes first instead. Patches
    1 to 4 have Fixes: tags and patch 1 is Cc: stable, so they must apply
    without the cleanups. Andy wrote the same in an si1133 review in April:
    "Also note, fixes should go first in the series."
    https://lore.kernel.org/linux-iio/afJbshe8SURhqKqA@ashevche-desk.local/
    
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
index 048898a6fa2f..b58acae62042 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -397,8 +397,9 @@ static ssize_t ad5933_store(struct device *dev,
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
@@ -407,67 +408,83 @@ static ssize_t ad5933_store(struct device *dev,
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

