Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260004;
	b=oXUMq4ICS7kqCy4873J0+d8+qy2mhwVPqssbX/DfAsP7pn6PLPrw+AwQJzGlj6lm63G7
	 4oRTPVhWpAfDwxAFj1KAOFICBTC4biQQdf8H5mJn46quzZP96V/j4vEMaJ5+YWk0cUZPb
	 MY+88wt1pKNWqz8XTNI5f2zYrpDYLAJ5lHiHFhpWi3so3gKKcYPRKNfaJWLX7jlebFlqu
	 p6K3QO7EBfm5MtYEpPMcrLtsVJfNsgjljlRqvwuBIYYBAbRLXonkGMnhRjlhUla80CUGJ
	 fX8gtzYVFyU6s/Hpz+xbSCluaHoAd9MIMe9t+5uBAkzJkbolJDk2YraC5g7HQuvxFbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mEhrZ9JArDpeDE7pW4RZSGQZNXPVwcp7a9wVLYL5BnQ=;
	b=Vz9VZoCFUmlNMZ0xQm2MCLuBl9+Vs44NJ4OwBeEYBwjqn7qPQ5a0Hbm1RRmSn4Z9Mijp
	 kSIC/yoSzGDkTV9zq3MLDLJSpLEuRnHnVUvcylivXriti04174oxcdeeoIR06/TdXCpjk
	 hA9tAalDC8vRe7ZOy2w31kM/K7LG12EIVJG/BI+OE1BkfNeT57uw2jzwQTmNMmAXe0fjX
	 p5XSv7srInzwPbZ0FUmAYqisKwC2kb1Yga45+R6sKabRv5EJmHj85Jsg4ER7DAYzqr1tB
	 IDaEqEpOlSJQn+JF3KfJ1gmyEsK8dvb32Wet8i4mnhhn/dVYdEHBWhRbkQbQRCpZyaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a61LkInY;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5CD4606A31D
	for <linux-staging@lists.linux.dev>; Mon, 14 Dec 2026 14:53:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5CD4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a61LkInY
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f0414c1062so20000845ad.2
        for <linux-staging@lists.linux.dev>; Mon, 14 Dec 2026 06:53:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797260003; x=1797864803; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mEhrZ9JArDpeDE7pW4RZSGQZNXPVwcp7a9wVLYL5BnQ=;
        b=a61LkInYps8RkgjyKaFBcGcc7K13Nn1Xj4KxvzqsVuXoCYtLUXjRYACNPW/mc2U3Bb
         NAe8PtMjgdIY9seEw9hxov89WHo1U7mpqoI05cIWLKo7k8QLAgBVQp37nouhMeSeOVlW
         2aMSaEny2yp1MIDujf3MutKCsF/JrX/Q680oHHrbRGTYtB6IF0yLLi2cePpu1tLNT1Dj
         aw2MEiMaqH2B/r/OyNzhDMLBs5hD7ddjeQ+5JDeG2fSzMRbMVsLXaTvbnosCK6BNkCsT
         lPlUGSqswqzNMy3Mx/Rk8EvtLL5E13FXMqeoBhiTzHpLaekKU3gqv5Bgb0RzijUTiO8K
         GaBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260003; x=1797864803;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mEhrZ9JArDpeDE7pW4RZSGQZNXPVwcp7a9wVLYL5BnQ=;
        b=0n2MMzK5QHPJ7JalFxfqNoYgsjGFZuXP0z6WIXsyET01/eMeveb7W8aVmLVtfpc77D
         NCIK1TCpnawGnt7hvE7YLH6IqI5YFCzk03mtrXFtuYq88MQ/Qsmx/qSDUsXqqWeUakP5
         220OVDguyjodNNEfLqzppGiPPxovTqzbuL8Vb6Qq6eVZtCPg4QuQ/chBA1BWDO7zIQUv
         seUBUo9MDC9OqUeVnm9HYzqQmxcau7/Nkw9vfJiTxGRWCpoutYeR5KJU+W5nll15TRMw
         N5/JthzitUMmsOpUpxNFdcmFvQYOwEmD4qgtQSWy5iC3NRmvu/n6IDxDLyX5a1RJlclM
         Xdkw==
X-Forwarded-Encrypted: i=1; AL+hErE5oMMIyig8FogKCRiiEFquV3OhGFnqtqEE/wlmN1453VgtsB0DavwNLP43qbXo/feAbJfPRlLi7DOPT5H0@lists.linux.dev
X-Gm-Message-State: AB4q+uED4zcm9QtfQnKv50n/KWmjJOnyMRCedYbVOL6WUlymwnYUcWKO
	5VtQ/pQ/6PDYc5g/VdUv8cOuUnba9ka3sLa3/xWc6guF8G1ov9+dFW9L
X-Gm-Gg: AZFdTZdXnr/3Y3Xu03Qh2Id5KsQEG/pNYlocHcJH8Hi8U7iVDl1NI7ONP5RLYCeGZ4f
	B2T5rRiSCNb1eKvgW0/EoOCneKK03eUVwccxOaCA8qCGLSVO5DzWRkDjHOgJZo3XYkdz10CvwbK
	4tKwFf0gBC48pknQxCILt2KyRThYoErNnOt8Eh8gNJyjTnY1G9kUTdj6iRiOOOR48BU1C2V3EBO
	XWr1tDWHZmGyXGBdyIrVzydgrrMMRP6O4FqOZcmbj+29VB3DsLwl+de3Q28YAkm/l6nWJCrd5m7
	YZ4qfD88T+fhHUCF2sgAIW0YzIktFQgukau8T5N28gRHDvcNuj/TcySVqVW4YEoVaDreLtx/fYS
	PffByIQloaY7CajENkpVpLj6am6vcIU0VCg2DZg0mHmAtc78RQHCtIgLIbRbtZRcHhdohGomTcJ
	x/7VVIcjtco3GUqOzy28SnfkLPbZQIjq2wEaAMaffJJi7Ss/c3IW62910ozjWxDAusNRP6PKlmL
	zsCNG97KtVHybaN3mFZByXc84ihLkcO7pbJBWsJiR65xBChYsg/KC9LMy4Fe4XgQTkM4FlamPcq
	XpMgPrur/RNLbZ1WCCBBdX2Tg72zK/mTerV1aoqFNme5Sx0yjtqWy+2LZMy/6qWvmnVQexMbctc
	uF+zkgYdzw+B++zPOwA==
X-Received: by 2002:a17:903:2acb:b0:2df:3b0c:a6a5 with SMTP id d9443c01a7336-2f49f389169mr50221955ad.9.1797260002899;
        Mon, 14 Dec 2026 06:53:22 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:b6e3:8617:d4dc:874d:91e2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71e28sm47389805ad.53.2026.12.14.06.53.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:22 -0800 (PST)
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
Subject: [PATCH v4 2/8] staging: iio: impedance-analyzer: ad5933: reject frequency code overflow
Date: Mon, 14 Dec 2026 20:22:50 +0530
Message-ID: <20261214145256.196744-3-punnaysharma805@gmail.com>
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

The frequency code is masked to the lowest 24 bits when it is written
to the start and increment registers, but we don't check that
freq * 2^27 / (MCLK / 4) fits. With a slow external MCLK the chip then
runs at a different frequency from the one written.

Add defines for the 27 bits of frequency resolution and the 24-bit
register width. Move the conversion into ad5933_freq_to_code() and use
it in ad5933_store_frequency(), which now returns -EINVAL when the code
doesn't fit. The 10 kHz start and 200 Hz increment defaults in
ad5933_setup() can overflow the same way, so fall back to the highest
frequency that fits for those.

Fixes: f94aa354d676 ("iio: impedance-analyzer: New driver for AD5933/4 Impedance Converter, Network Analyzer")
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    v4: add AD5933_FREQ_BITS and AD5933_FREQ_REG_BITS and use them instead
    of BIT_ULL(27) and BIT_ULL(24). ad5933_freq_to_code() and
    ad5933_fit_freq() now take the frequency as unsigned int, as it is
    never above 100 kHz. The two ad5933_set_freq() calls in ad5933_setup()
    stay on one line each, a bit over 80 columns. All three were Andy's
    comments.
    
    Tested in a virtme-ng VM with i2c-stub and a fake external "mclk"
    clock. I have no AD5933 hardware, so this does not check the real
    output frequency.
    
    500 kHz MCLK. Before: a write of 30000 to frequency_start returns 0 and
    reads back 14374. A write of 15625 returns 0 and reads back 0. After:
    both writes fail with -EINVAL, and the register keeps its old value.
    15624 still works and reads back 15623. frequency_increment behaves the
    same. With the internal clock, 100000 works and 100001 fails, before
    and after.
    
    Probe defaults. The start default overflows with an MCLK of about
    320 kHz or less, the increment default with about 6.4 kHz or less.
    - 320 kHz. Before: start reads back 0 (code 0x000000). After: start is
      9999 Hz (code 0xFFF972) and reads back 9998, as the readback rounds
      down. The increment code is unchanged (0x051EB8).
    - 6.4 kHz. Before: start and increment both read back 0. After: both
      are 199 Hz (code 0xFEB851) and read back 198.
    - Internal clock and 500 kHz: the same codes as before (0x04E217 and
      0x001900 with the internal clock).
    
    I also wrote every value from 0 to 100001 to frequency_start and
    frequency_increment, with the internal clock and with an MCLK of 500,
    320 and 6.4 kHz. Each value up to 100 kHz whose code fits is accepted,
    and the register holds that code. Every other value fails with -EINVAL
    and the register keeps its old value.
    
    In userspace, I checked the fallback for every MCLK up to 16.776 MHz.
    It is always the highest frequency whose code is below 2^24, and it is
    only used at about 320 kHz or less (start) and 6.4 kHz or less
    (increment).

 .../staging/iio/impedance-analyzer/ad5933.c   | 34 +++++++++++++++++--
 1 file changed, 31 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index bd85cb37ca4b..fdf331b34c71 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -74,6 +74,13 @@
 #define AD5933_MAX_OUTPUT_FREQ_Hz	100000
 #define AD5933_MAX_RETRIES		100
 
+/*
+ * The DDS has 27 bits of frequency resolution, but the start frequency and
+ * frequency increment registers are only 24 bits wide.
+ */
+#define AD5933_FREQ_BITS		27
+#define AD5933_FREQ_REG_BITS		24
+
 #define AD5933_OUT_RANGE		1
 #define AD5933_OUT_RANGE_AVAIL		2
 #define AD5933_OUT_SETTLING_CYCLES	3
@@ -187,6 +194,24 @@ static int ad5933_wait_busy(struct ad5933_state *st, unsigned char event)
 	return -EAGAIN;
 }
 
+static u64 ad5933_freq_to_code(struct ad5933_state *st, unsigned int freq)
+{
+	return div64_ul(BIT_ULL(AD5933_FREQ_BITS) * freq, st->mclk_hz / 4);
+}
+
+/*
+ * The probe defaults can be too high for a slow external MCLK. Use the
+ * highest frequency that fits in 24 bits instead.
+ */
+static unsigned int ad5933_fit_freq(struct ad5933_state *st, unsigned int freq)
+{
+	if (ad5933_freq_to_code(st, freq) < BIT_ULL(AD5933_FREQ_REG_BITS))
+		return freq;
+
+	return ((BIT_ULL(AD5933_FREQ_REG_BITS) - 1) * (st->mclk_hz / 4)) >>
+	       AD5933_FREQ_BITS;
+}
+
 static int ad5933_set_freq(struct ad5933_state *st,
 			   unsigned int reg, unsigned long freq)
 {
@@ -196,7 +221,7 @@ static int ad5933_set_freq(struct ad5933_state *st,
 		u8 d8[4];
 	} dat;
 
-	freqreg = div64_ul(BIT_ULL(27) * freq, st->mclk_hz / 4);
+	freqreg = ad5933_freq_to_code(st, freq);
 
 	switch (reg) {
 	case AD5933_REG_FREQ_START:
@@ -222,11 +247,11 @@ static int ad5933_setup(struct ad5933_state *st)
 	if (ret < 0)
 		return ret;
 
-	ret = ad5933_set_freq(st, AD5933_REG_FREQ_START, 10000);
+	ret = ad5933_set_freq(st, AD5933_REG_FREQ_START, ad5933_fit_freq(st, 10000));
 	if (ret < 0)
 		return ret;
 
-	ret = ad5933_set_freq(st, AD5933_REG_FREQ_INC, 200);
+	ret = ad5933_set_freq(st, AD5933_REG_FREQ_INC, ad5933_fit_freq(st, 200));
 	if (ret < 0)
 		return ret;
 
@@ -307,6 +332,9 @@ static ssize_t ad5933_store_frequency(struct device *dev,
 	if (val > AD5933_MAX_OUTPUT_FREQ_Hz)
 		return -EINVAL;
 
+	if (ad5933_freq_to_code(st, val) >= BIT_ULL(AD5933_FREQ_REG_BITS))
+		return -EINVAL;
+
 	if (!iio_device_claim_direct(indio_dev))
 		return -EBUSY;
 
-- 
2.56.1

