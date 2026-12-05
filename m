Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455701;
	b=FmhWxMu2+goFODzYYXZvwZb9zi/udpTzHQYXy8QVMnIBxiCNKzUwIH+l9la2U90JgXn9
	 NlOYUID5G3uXeKuFKplbajFEd91bCkykn3szjqS08cI36kGvsFAEcDTJwwhm3YJVEGCOV
	 sCa687xliczw8C7iqCeALslfI9vAsiYbbqj1Zzzef/CPh2b31HXVTMQY4MylrN/2vpdfj
	 egspdonCbJ4GdgDom7U3ZoLYd9R578vdzs3ZGgw76kKFZvs3LRNC/5QWaoI1G+hSr8n47
	 Xrb/k9RiwUK2S5KxmPGTzVaPc0uj/s07YfFesgYlkss7E78XfMkqiuUeWo2UXAjK6cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5n9+v6j4/cnJLiAmRReb3TYynX3CkInUOqIeMUIVNfY=;
	b=hQBsqfImdHq2IdCLLuwoYDLSaPZjJzZCOaUqxKBHi2JQtueA116x+TqsIRyN7vnwlqpL
	 nRtFpl31dcYglkdQtOg9bRvBgyRzawFTQ0BuIdtmnmDwwNVypBVEsGgSs1vQpw5W2pQBb
	 V3FJ1mQi3C/IzJO0YTR6Y62hVQincnfcw5xz4Gpf8rXj18xbR50Pzs6MbFlFAiB7E5djf
	 qwiDwxTCGVWkoib/g9bTSxdeYNVLNJx0QKT+J4g0515ajPGhQ4yujwsh9c7/CyXlLep4i
	 ZbO+/OGwQ5jiwWorCfJh87kvCrva1nwaFJ4RvIIvZgC6bB2woNyOlTkWhKLK1+EouQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FgtghgAS;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F182F606A33C
	for <linux-staging@lists.linux.dev>; Sat,  5 Dec 2026 07:28:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F182F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FgtghgAS
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso3820554eec.0
        for <linux-staging@lists.linux.dev>; Fri, 04 Dec 2026 23:28:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455699; x=1797060499; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5n9+v6j4/cnJLiAmRReb3TYynX3CkInUOqIeMUIVNfY=;
        b=FgtghgASpO6ZkoiXIPJ81kSTeaYqziIyW69TfRJG/TAn7towwgZjU8/xa/Wyaqatrz
         QXlXEqRUiQucNRLfvgbww65thOQ98BjhyvJ9/cD6KLVtV77xg25cc2QMnJuXtgZIuHba
         tIYtPiYVdRD0j79dTXpdtt/UpVdl6h9j3rXpf5Erem6RfDo7oU1Ga99/DpQX2vZ9gbUC
         lAA0boY5g4d8IXYH+MGr7eIpucwBG/7Si3HGx1UVF7ThOSL0ssMuuIuPywE/9tmCFlrT
         n0Hjy+Rj27J9fN1rI9r7kIAsNnv8sMOqpMrpdUY9zfa9OTAsm3OlBzX7fTdO0OO5baqj
         njVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455699; x=1797060499;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5n9+v6j4/cnJLiAmRReb3TYynX3CkInUOqIeMUIVNfY=;
        b=h9lIOQsfYcbdPMLfELHr7rKIGh1mH20Vamajd21ih4D90v4TejhHzFn94TO9lJRNe1
         5+YMlUTR8VEpf+z14aYTPXLWmsR+mb8jbSN+bltdtjZlCmBOEObcBLBSyr15WEKom1Pa
         qIIkn/mq1G9F+pKQXkZOjg+GlHp1rAMGbWezb9Yhc9JybVgKlKUBFb2Wp/mck0E5lTKY
         +JTwNZ6exvLd/mGn3YfKnNtN1SJr8qsyL2MpmCdBjXJDiuHP2aCFnDWGTML7fCb5Mi91
         OsHqaFyGFd3HkW8BJPXPZYpP9yngDW45QRa8Jukzged6Dfkm6V3eBeCLWr3OIsXJ1bAV
         ezCA==
X-Forwarded-Encrypted: i=1; AL+hErHCOoQmHvP5LvetlOVlUGsAaAVr63zFyWE+dMKs9rEvxMOO22i+auS/V+1hbgJHWsowGQ34AjkrCg86ZuBc@lists.linux.dev
X-Gm-Message-State: AB4q+uFKFlO37Rg2W0UDW2XMhHnKq5rPSTYR2izBA6bMdjp9BaepjkR8
	ns46ZECQ9eq8U9vJLxBC3cmC8fr8F/217bF2RMimdmTk2T4Sa3mcOt5PjuDseQ==
X-Gm-Gg: AZFdTZdFP+bq6VQRCHku6Y/Oe4/n1yhUlkow6UTPB9GAyh5WDBMo9qIKVta7TzNrQQV
	05svmRP3MD2Pp/qNBiYqqPwgOt7s6eUJ6xpMJ0YSk/DH8BPijdmCsLaJy20/q/kZfDmaDNrdHO+
	5mmZ/gLX2XKf8mttTyrV7Pb9SLTQUE4jDDtzHFB3283X74ZQpNgH/8KdnqvD7gBubpXOpmMAimb
	tD7AJLL3GiEGdAY/dXF9D2ldkqSoBtGFAUoqBRDTdEaaueqofhB561iylu9R9s+5gmvm3wyKtbu
	QWwaV754MghPZdhg44bEYs7+8b6tqVOK6v+FRNgB+td/WO/+5+OPmxxvWXY9AtpogdaQNLgpf+L
	LwDstO/Q1CKYmRu8XXZ3KIXBNa5ao/Lv9STdAa/ZfNoUgDhrBAqi4s9JEM4MntnuADqSJUOykLW
	M6GTiKXQM/tDfOgZroFBconzDh4ZETMAdYxwwxZgE6BRDzkIVpQExmtLcNA2bhRUpem0Fua2nn5
	LAf40/o9T3S3Lg3sSdmVP4IaWk3EgtDQWspnUnud4iBXpmC+sVF6ugZrgB7aY+Ol4HFnjWEMKi0
	n3Ezvt3f1vSQD9Nt31PcGOEadcIhyiAahaRcfVm87AaKly0iVRhqv7ytCDkmboqmcmgq/FZz3gZ
	egvu21V/BzX3m9yoH
X-Received: by 2002:a05:7300:e9d6:10b0:387:5d44:942c with SMTP id 5a478bee46e88-3875d449641mr2547088eec.16.1796455699073;
        Fri, 04 Dec 2026 23:28:19 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:64e2:d6f4:d375:17b2:cd0e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm17698956eec.0.2026.12.04.23.28.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 23:28:18 -0800 (PST)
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
Subject: [PATCH v2 7/7] staging: iio: impedance-analyzer: ad5933: use masks for settling cycles
Date: Sat,  5 Dec 2026 12:57:27 +0530
Message-ID: <20261205072727.72026-8-punnaysharma805@gmail.com>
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

ad5933_store() builds the settling cycles register with a shift by 9
and plain numbers like 511 and 1022. Table 13 of the datasheet
(Rev. F) splits the register into two fields. D8 to D0 hold the number
of cycles. D10 and D9 pick the multiplier, where 00 is the default, 01
is x2, 11 is x4 and 10 is reserved.

Describe the register in a comment above the defines, add a mask for
each field and defines for the x2 and x4 values, and build the register
with FIELD_PREP(). Take the limits from FIELD_MAX() of the cycles mask.
The datasheet only gives 511 and 2044 (511 * 4) as numbers, 1022 is
just 511 * 2. No functional change.

Link: https://lore.kernel.org/linux-iio/20250418163743.4f9379a1@jic23-huawei/
Suggested-by: Jonathan Cameron <jic23@kernel.org>
Suggested-by: Marcelo Schmitt <marcelo.schmitt1@gmail.com>
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    New in v2. The comment above the defines adds the register layout from
    the datasheet. The masks, the defines and FIELD_PREP() are what Jonathan
    and Marcelo asked for in April 2025.
    
    clang builds the same code before and after (objdump -dr of ad5933.o).
    gcc does not, because it compares the value as unsigned now. In a
    virtme-ng VM with i2c-stub, I wrote every value from 0 to 65535 to
    settling_cycles and freq_points. The readback and the registers
    are the same before and after.
    
    FIELD_MAX() is in a local variable because sparse fails with "too long
    token expansion" when it is inside clamp().

 .../staging/iio/impedance-analyzer/ad5933.c   | 26 +++++++++++++++----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index 00ac5cdddab3..65bb44c98ad6 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -5,6 +5,7 @@
  * Copyright 2011 Analog Devices Inc.
  */
 
+#include <linux/bitfield.h>
 #include <linux/bits.h>
 #include <linux/cleanup.h>
 #include <linux/clk.h>
@@ -59,6 +60,18 @@
 #define AD5933_CTRL_INT_SYSCLK		(0x0 << 3)
 #define AD5933_CTRL_EXT_SYSCLK		(0x1 << 3)
 
+/*
+ * AD5933_REG_SETTLING_CYCLES Bits
+ * D15 to D11: don't care
+ * D10 to D9:  multiplier, 00 default, 01 x2, 10 reserved, 11 x4
+ * D8 to D0:   number of settling time cycles
+ * The maximum is 511 * 4 = 2044 cycles, or 511 * 2 = 1022 with x2.
+ */
+#define AD5933_SETTLING_CYCLES_MSK	GENMASK(8, 0)
+#define AD5933_SETTLING_MUL_MSK		GENMASK(10, 9)
+#define AD5933_SETTLING_MUL_2X		0x1
+#define AD5933_SETTLING_MUL_4X		0x3
+
 /* AD5933_REG_STATUS Bits */
 #define AD5933_STAT_TEMP_VALID		(0x1 << 0)
 #define AD5933_STAT_DATA_VALID		(0x1 << 1)
@@ -377,6 +390,7 @@ static ssize_t ad5933_store(struct device *dev,
 			    const char *buf,
 			    size_t len)
 {
+	const unsigned int max_cycles = FIELD_MAX(AD5933_SETTLING_CYCLES_MSK);
 	struct iio_dev *indio_dev = dev_to_iio_dev(dev);
 	struct ad5933_state *st = iio_priv(indio_dev);
 	struct iio_dev_attr *this_attr = to_iio_dev_attr(attr);
@@ -420,15 +434,17 @@ static ssize_t ad5933_store(struct device *dev,
 		ret = ad5933_cmd(st, 0);
 		break;
 	case AD5933_OUT_SETTLING_CYCLES:
-		val = clamp(val, 0, 0x7FC);
+		val = clamp(val, 0, max_cycles * 4);
 
 		/* 2x, 4x handling, see datasheet */
-		if (val > 1022) {
+		if (val > max_cycles * 2) {
 			st->settings.settling_cycles = round_down(val, 4);
-			val = (val >> 2) | (3 << 9);
-		} else if (val > 511) {
+			val = FIELD_PREP(AD5933_SETTLING_MUL_MSK, AD5933_SETTLING_MUL_4X) |
+			      FIELD_PREP(AD5933_SETTLING_CYCLES_MSK, val >> 2);
+		} else if (val > max_cycles) {
 			st->settings.settling_cycles = round_down(val, 2);
-			val = (val >> 1) | BIT(9);
+			val = FIELD_PREP(AD5933_SETTLING_MUL_MSK, AD5933_SETTLING_MUL_2X) |
+			      FIELD_PREP(AD5933_SETTLING_CYCLES_MSK, val >> 1);
 		} else {
 			st->settings.settling_cycles = val;
 		}
-- 
2.56.1

