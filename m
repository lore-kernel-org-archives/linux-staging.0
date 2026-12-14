Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260009;
	b=nW++sA8SgvG28VCC2g1LnsMwcHzmNWyfbxZZSbzBifF83WQjKOW6NIzkKp51gA4bs6yS
	 Yqv7C747xj4V4pcnS/Fu4jf+dJquVH+sUNfnaCSygf1gioBe7u22cixxmpVigS07Xfe2m
	 lQmEWlFsp6RWTRhtB4Jp/KIS2GYPmut3kVVYoTn3TUWQ6LaUpXrhwGJ/PL1fws4LpS7xU
	 K2yvx9ZQRswNwe8tX6oGe+Fxj+jCf+TS65WZINqI+Xe82sYwrlCDHeauKRTKB5waiMm0Z
	 bQlfBxQm+R1zD23GGTR63piuRoo8a1xaKw01bCNtDTXf01MpSLx2QPVEc5HOC/LnL/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wWlvn95d2vxhluyh85d6jkKPwJDtPt5tc0y98a9d0PU=;
	b=iFmX/uwLMXKc1U4bkGX+XRwSVT2fVeK+9gbVJsn0NiBYb0JS/NuMfdrnEzyW+Z0M+tDK
	 r81Dp0H2sQjkvdD4q1ip1/AnH8ytK/0BaEIDKw2eKwwF5TgH2dleG1TpaFHBQxrrymLFU
	 WMnrNi9SqRYB6Qg3fObII1GdPMtd4qs2uSTJSgK0k13fyz1E/0nyC7nIQrNs2nrY9Q+zX
	 IW9ggVXJyHYWMFhDoSfunrbB7qGQIjcBf7TS63Mn1X+yTsrvAVifJSRPGULY5SqOakb3y
	 H530ra01aDkb8yxTV5a4SJUmeR3oJVd8QanpnnQ8kv/DIPk9a9As2lO91UpduoqOXSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lBbj7xPQ;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E32606A327
	for <linux-staging@lists.linux.dev>; Mon, 14 Dec 2026 14:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50E32606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lBbj7xPQ
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f04bea9a93so31463485ad.3
        for <linux-staging@lists.linux.dev>; Mon, 14 Dec 2026 06:53:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797260008; x=1797864808; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wWlvn95d2vxhluyh85d6jkKPwJDtPt5tc0y98a9d0PU=;
        b=lBbj7xPQqYQCzmPNJPp4zbOohekMW81gzODgxRzZhjOhgjdkGrgMgeIt+6UzQucd3I
         YnxtLDfD2xddNAtSkXW5gkhWcwRWenurAu5OBfGpI4KhHZt+VkQxFMD2t5hm1cVBEHiU
         Bf/X3F0IPUd7E3utL9Sr9O1nJjnnxLugBghOM0lF4H+M5TVIjGrA6tAuKWMXncGaL5oB
         AYPUj7zWoMP7GhzRUoaDDZINCK/kqTW1BQf3a5MgJ7N/5XWM/iXnLUxSveppJg0wzsak
         GiWKvJCgO6mzO/dkmZlH3llg8WcyHPBYld5DcT95IUDPIwJ5rmiVxwk8maH4JklR/j1G
         RLpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260008; x=1797864808;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wWlvn95d2vxhluyh85d6jkKPwJDtPt5tc0y98a9d0PU=;
        b=h6Sym9y8SJu4KMt1fdk9tF5seuBafxrzE+ugNjUU39Gbq93GoLm6GmJd6KOTSsLsVS
         aYGZEOSsz0sBCEoEy797xqFVtukpwAdorszP+V9Fn7t30gW50oULzBj793jtcAGQHR0V
         F51xXvbf2vPRTBh7xm3YvwGma4EmFCr66BMpxGtwXBuhp/3wQffrAtoYXHaaFG6U/7Kr
         NpKXDa8NM7u6YZLt3WGpLoNwC/aMQR0XyW4g9V9ZHFYQT5HZYy7fYjqMTGO+azeox1y7
         JYaZOmVeRZLCjeGf0waTbvOY7ErtVpaZn6uYLDg1HHNAG3GzV7bqL1OcFocXyMhPmeAZ
         XaGg==
X-Forwarded-Encrypted: i=1; AL+hErEYuo2oPpJKknQbD/lNOzeiu+pCMkQA6xmir+bK4SCfHmywIHazG/VgAK5UfAh2E5uej9AXJzEePiVr0UVz@lists.linux.dev
X-Gm-Message-State: AB4q+uFr2J+omh+P5anXkQojv6U3+uM1J81st+q9YxZ8jRFXgAoigWn+
	bdC+6V/f2+fRECAfWQcEFf4HUaKKUPkT7m1+E8OuswBRyBULTqtSUcMO
X-Gm-Gg: AZFdTZc5+kOIjGO+uKnBdsw3tN84HAc8dsLe/C7OsJMxGPxFv9qdnfSZA/rOtpPsljE
	Fo6J+BXKLGqDBJ5Bg82VKZEool56z3qLcMPDBfVfOVHGU132HimroHKWHtq7qoUNuP5fbPwP1xM
	jDE3f0j0mOnQ4h3hMBVxb1IltIZgLg3WrVVe7leDgoZOQEeWYx7q3s5LCVHtj0T3pwzGE3JMJfO
	JbHUZoIifgguu/ilReDON6kFoJKJkVZXWGkuOHIEYDVRsmrkGDQcsqK4MlYlPErCu/giaAIhnqr
	uNHNmOuMh9ORt7C4Ks0Ab0erAUSfzvuD5gHgp5yYzReHRudTCKsE7AX7BRpzEb4tO009P+h5D8A
	oPDuNK/78RYari2ANNWxvE+OuUl/a9yNQf1U6Iwhw72A9hjBQn2hs98ob//ajnKmOq/+mO5d+bQ
	RG2PMPzCBXwUsfrFBw719mFa9ZS6O+i2wwedk5OCpWjflnZkNeYT5jmdrx0XUyrcVPdXKj2xB/d
	UrrbcCbdmxgfRliLZCkcbI0f0R01YNAtpHrbeqPaitynX16Sa+n9/Lsn5ksdOLs2pkEgyTV/+oN
	KdYWrbewLkIMKwNYHkJrf7vwqP2oIII/QNQDfhV9pomaGPrCdIhzseJ9x5secrHhVokm4XL3Qfx
	zkT1PU5Cl43eX+0WlzRAyahCZrm6Aw+tAvg6dqw==
X-Received: by 2002:a17:903:94c:b0:2ef:df75:337b with SMTP id d9443c01a7336-2f4a9770f4cmr46531225ad.48.1797260007629;
        Mon, 14 Dec 2026 06:53:27 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:b6e3:8617:d4dc:874d:91e2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71e28sm47389805ad.53.2026.12.14.06.53.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:27 -0800 (PST)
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
Subject: [PATCH v4 3/8] staging: iio: impedance-analyzer: ad5933: fix settling cycles readback
Date: Mon, 14 Dec 2026 20:22:51 +0530
Message-ID: <20261214145256.196744-4-punnaysharma805@gmail.com>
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

Read back of settling cycles does not take into account the rounding
that occurs due to the register value having an integer multiplier.
Store the adjusted value so that readback reflects the actual hardware
state.

Fixes: f94aa354d676 ("iio: impedance-analyzer: New driver for AD5933/4 Impedance Converter, Network Analyzer")
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    v4: include <linux/math.h>, which round_down() comes from. The code is
    the same as in v3. Andy's other comments on this patch are in patch 5
    (drop the casts) and patch 8 (one calculation instead of three
    branches).
    
    Tested in a virtme-ng VM with i2c-stub. I have no AD5933 hardware, so
    this checks the register value with i2cget but not the real settling
    time.
    
    Before: 1023 reads back 1023, but 0x8A/0x8B hold 0x06FF, which is
    255 x 4 = 1020. A write of 513 reads back 513, but the chip uses 512.
    
    After: 1023 reads back 1020, and 513 reads back 512. 1022 and 2044 read
    back the same as before.
    
    I also wrote every value from 0 to 65535. Before, 1021 of them read
    back a count that does not match 0x8A/0x8B. After, all of them match.
    The values in 0x8A/0x8B are the same before and after.

 drivers/staging/iio/impedance-analyzer/ad5933.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index fdf331b34c71..048898a6fa2f 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -14,6 +14,7 @@
 #include <linux/i2c.h>
 #include <linux/interrupt.h>
 #include <linux/kernel.h>
+#include <linux/math.h>
 #include <linux/module.h>
 #include <linux/regulator/consumer.h>
 #include <linux/sysfs.h>
@@ -434,13 +435,17 @@ static ssize_t ad5933_store(struct device *dev,
 		break;
 	case AD5933_OUT_SETTLING_CYCLES:
 		val = clamp(val, (u16)0, (u16)0x7FC);
-		st->settling_cycles = val;
 
 		/* 2x, 4x handling, see datasheet */
-		if (val > 1022)
+		if (val > 1022) {
+			st->settling_cycles = round_down(val, 4);
 			val = (val >> 2) | (3 << 9);
-		else if (val > 511)
+		} else if (val > 511) {
+			st->settling_cycles = round_down(val, 2);
 			val = (val >> 1) | BIT(9);
+		} else {
+			st->settling_cycles = val;
+		}
 
 		dat = cpu_to_be16(val);
 		ret = ad5933_i2c_write(st->client,
-- 
2.56.1

