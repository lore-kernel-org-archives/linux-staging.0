Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455680;
	b=w02boKwK8gvDqwpuzLlXUegB3qna5tMxHOtP4DUpabIat0k5ZyukxGwXejo/nFnotEt6
	 BeploPduDajXRQWQnnNses0VWbu+U2NGGAukWMB4EWG8vaP9J9Sv/XSZTbGH7gncwQkjj
	 ksetp6DMGGAyajrpnlApHG2eFYpOw9DTNB//HZPcMD3+kFdsr7roJ/s+X6hhRzbRJYals
	 lHO3TaJYYwFUb6lct4P9sUEo87YTom5+aCoACPJJAGHIHnihabe9+VKYFHDlsm2Oume6B
	 XI3Y9I8IO4qT9qcCu+/dgH01Q7R2SbuQ8LwRmiXDpgbwXua3j39jbZd1PfFywBJQV4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lipkxiypaKYqy+3YNnjUrpGCn+w1+2ny7Jr0mXzsUBQ=;
	b=MIrVyqgfUFE24vSvuUM9OzBngPjVNn+TbBPbqE27ROWt694Gw6eORSlLHnbcxvFJQr0J
	 Hc9RPCSRLP97YTv0uAVLOmQxoPuhEkOlHmu77ioJXmh/gJyOFvEwxfM4TWHQdYVfrURRF
	 swY14Y6M/gTcJWweA67OsY0G/JwO44gNlydN2/8DMLLdFcqmOK7ovhyjZ6wrfBR/49NNC
	 5IQhf3sGWJxiEgbeZjjcg0y8zpShTi5wv0dATSVtlV1q4q1eewJQzxXPafaaVTct407F0
	 cRdY/k/0IaG/sb4+If5RizT8YsKGXxub2SwEhb8hQtmQu54eivyjHkP+VzDaotJQxtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jnUdOKc/";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 433D0606A330
	for <linux-staging@lists.linux.dev>; Sat,  5 Dec 2026 07:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 433D0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jnUdOKc/
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386c71feeeaso2170678eec.0
        for <linux-staging@lists.linux.dev>; Fri, 04 Dec 2026 23:28:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455679; x=1797060479; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lipkxiypaKYqy+3YNnjUrpGCn+w1+2ny7Jr0mXzsUBQ=;
        b=jnUdOKc/Smik8QHIO1awBGillEsHqj23647kCXXbHMCJsLcCnEnnsCtkAORFFIq4Tn
         8GviyzVJKmxMfkB1tJpdG94/FDiV0GDSn5hS64JWX0dp8zG4a/KOgNJF2HzY6Q+b7ieM
         H4ASRNdJ/aJALfosgvPWmnM9gbn4c47IG1I6zuKf5K6rUz4Iy1fPMGhi/MPGxEuxbiF/
         1O499azObPLk+s455TQBowB0tUI86eWBRsZhDDTuxq6jwl6FvuMwjs48ZTAJe6qoqj8l
         C/hd5hjNu+zh4bZSIUw35rba2TwDRe7se9XY3xHNOtjsO/tAq7htj0V/iVvlS92hI/Nb
         Hclw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455679; x=1797060479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lipkxiypaKYqy+3YNnjUrpGCn+w1+2ny7Jr0mXzsUBQ=;
        b=qBufuykPY5l/fu0C9qSbYdLVlN8hrHUSY6cGsjv3YhxqEBrQkXGUI+3ujtCTz5v+he
         vVl0yy51zeLU5tMLQFE7K9rOXmKvW8ukEtz/7qy7d2ASS9Ih5jxgOLxsJg1ob0aCKgud
         htl+JwOyFlKsL9WL2peRGhMx0j6BIeMx86cgIqJWZX/KmyKkbavvGDI4bYanQ94v7bl3
         nHRrWKFq+SpwFtIrQN6knwWWbTLAfxgWYCSABbz8OCRVW+mHefzjIeLKf8vC/lYisYK4
         bgQRbyFZUngs2x9qH2YwRZL05bN82RrRQ9Y7Sx3zuGn91DnWSn9J4pLF/zpgzRBNC3iX
         N4eg==
X-Forwarded-Encrypted: i=1; AL+hErGcUyZ3yXDnxxmvDqPQVXTXPwXaW1e0OoRGGzUfns2kFA/b4bg1zlKW+wbVBLd/xB51Jy0HR0rWAEgbPhk0@lists.linux.dev
X-Gm-Message-State: AB4q+uHbJyF4bvw2D1WFINiNMXI7rrtpZR7N9lQdaZ0DscyCtyE3ck2G
	VtuHKPqFD+Duq67WajM6voeNEwJyVCXCh57tYb/80ktJFLEqtNvNONGd
X-Gm-Gg: AZFdTZe8YEWplt11tPUMC8kNQJXidY2wnWFXNNeNEgK8p2B5JNpWhX8P9Vwp8d4yLvv
	UTEiK9+4zwEGmb75O5RWOMflkXozxvaSSuohqP/AqSB3Xoy1+fNE5giq7KA8PlikYjBXuSgLUtj
	QplvOHK8h6+8QZtUolOrQKXDTiScujNDpLWI0N4g6E4AgZxTmw7rS+GYgGJxaceEIPrgNLqoSyj
	VIZrIvr18Fp6+ZMGjas2sgXImPnRWv0mVCvklNf/g9lEdi1ekQwToTYPHkXUCyRfbGuu4oVeggT
	kt1OVly0ER6YlKiH1QGCGbysEjTscId5Pz5fFmI0UR7j5Mxx2NmEakCg2vdv3RwdCNUgxL7Tjg5
	Ua+XwzAruMBcdAGKtFKV3Yclp5Ey2/JsevrYV5LFEA75JYzveqMo2C5v8Lj2MKgyHrD24juQlBc
	g75m0FtuZCmQENk1mwseTVJjr+SaZ+TGEbMpULIIvJdDXJqi71soPSOLUkA7z4qs10FAb/x8sWw
	LnFvCWwz/wlFs3UuCRcnFTe7R60TAONCn7tC/h0jcGs7J+NP6uecsfbje7HN9YmfFbe9E0Z0J6k
	yaNhFSzEzUWAU7bFgDXTu5tUT+5JAfGmELa/YiHqKxT/PjZtBvNePXgWYktnYQRI9kXJiyU=
X-Received: by 2002:a05:693c:2113:b0:386:a193:9afa with SMTP id 5a478bee46e88-387521540f3mr4099077eec.11.1796455679321;
        Fri, 04 Dec 2026 23:27:59 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:64e2:d6f4:d375:17b2:cd0e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm17698956eec.0.2026.12.04.23.27.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 23:27:58 -0800 (PST)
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
Subject: [PATCH v2 3/7] staging: iio: impedance-analyzer: ad5933: fix settling cycles readback
Date: Sat,  5 Dec 2026 12:57:23 +0530
Message-ID: <20261205072727.72026-4-punnaysharma805@gmail.com>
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

Writing 1023 to out_altvoltage0_settling_cycles reads back 1023, but
the chip uses 1020. The cycle count in the register is 9 bits, so the
driver programs 255 with the x4 multiplier. Odd values from 513 to
1021 read back 1 too high. Values from 1023 to 2044 that are not a
multiple of 4 read back up to 3 too high.

ad5933_store() saves the value in st->settling_cycles before it
divides it by 2 or 4 for the register. ad5933_show() then returns the
saved value, not the count the chip uses. The ABI says the attribute
is the number of cycles before the ADC starts a conversion.

The 511 and 1022 limits follow from the register layout in Table 13 of
the datasheet. The count is 9 bits, so it holds up to 511, and 1022
(511 * 2) is the most the x2 multiplier gives before the driver
switches to x4.

Save the value rounded down to a multiple of 2 or 4, which is the
count the chip uses.

Fixes: f94aa354d676 ("iio: impedance-analyzer: New driver for AD5933/4 Impedance Converter, Network Analyzer")
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    v2: say in the message where 511 and 1022 come from. The code is
    unchanged. The casts and the plain numbers are handled in patches 6 and
    7, after the fixes.
    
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

 drivers/staging/iio/impedance-analyzer/ad5933.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index f675b52eecc4..f92dbcaaf034 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -414,13 +414,17 @@ static ssize_t ad5933_store(struct device *dev,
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

