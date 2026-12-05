Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455675;
	b=tGYFDEkiYAKTLH8EhuB9db7Zw4jnqL5hVUJXXSjh0oVJDiNL8F8b0AZX83+l276aRg1z
	 PBqw5Y8lO0ndyYnrSSljCWegbYXoPENSW5BCIMYJOtP/PbwZfSwLHjhY+r8vGWQcmZ3ch
	 ooXCMOHvAEkFARiWfCE+P0q4pCyBA7H0YIIN5jf6oa/UQ8ZBc75nefAd5BRjmx50vMva5
	 bzFIrrloJ4APlKEQtaFe6eB0XFFsurWQ/a+0o52U2WiDzcX1TG6cHNIfXBXtX83kTIAdk
	 QHwzSIX2q+1YuAXk+wDkbWMIE4h7vpec3mfzKzgKDm9zcfX5GWz3d72WJiI3uXU8ydw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HWiqenbCog1FI68ZFYsC+5XUg7tEJPJIJnKjlbJmXp0=;
	b=ClufZIG4wJv4IU9YytqZKCxANCNwkoqjFRwbcbJLR3WJvEmWHbGTXaBE8UjThR1O1yxc
	 TLkESasGfHrDRsCwO46ff6UTsnxilGg9QmwqCjehIvqbqk5brFePqsWbCeQtvEF0QFLDF
	 jgtGB2xXdcWx/4ZocqAuV4xv/AISEuwwFEpQXSEGzqCnrYDg7FV28IXlouR5sgduyu40x
	 x84k+Hm9MGtkSxuzZdcRXZtpKiKGe/Bg7r9DlkQ276hFE4VDT1q3KnJlUPhZykNYNMEXF
	 uD7ZzgwjxQqX+Fqg+ADIzH5hm0vm3XyKIe793MpZNNp8UT5r2ZN8wstPdyT4vTo2I7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IZDYKtNb;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5990B606A322
	for <linux-staging@lists.linux.dev>; Sat,  5 Dec 2026 07:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5990B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IZDYKtNb
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38692f62b22so3486209eec.0
        for <linux-staging@lists.linux.dev>; Fri, 04 Dec 2026 23:27:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455674; x=1797060474; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HWiqenbCog1FI68ZFYsC+5XUg7tEJPJIJnKjlbJmXp0=;
        b=IZDYKtNbN5fVbDgNLkL5q0NTnCW3rSZI+YA/mfIsHE3ohXoeoBLFKDUyiLsf8ahBo3
         xbj0rRSw2tCiOtSHDoVlO1BTyfJ+XJS2A5jmxv70WhnUUs8ULAOOKkH1jmgYaH2FNl9U
         wLB+PUcmYY/HTCTaA23Q6TgQ+pEdqThPaeycaJ52pINKg/EFExcGPyEtjxT7jax9x5hN
         OS7NmDWYOcqyez2PSd3rJF4kvYAmLnlTp1MQ/EfGOVQy0cZlPRrBt/D8VUZOrVJxwkhw
         ezAiYzEVKkj420Z8mmCMZBIr3yoUGVMK4Yec+O4xW4MUn6q5ZsHCjZdAAn43CvGX4OZ7
         4pNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455674; x=1797060474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HWiqenbCog1FI68ZFYsC+5XUg7tEJPJIJnKjlbJmXp0=;
        b=mB1DwXz/G/mP5oncBDyDolVGd8K6BMl1SfpSNqEEtSYk/9Qz5wwK/FAJiHWfV6uWwe
         EIBrZMX0LYDZDAUl1wmG5EdSkJdR477tuLDHg8HqWnson8T4tZn8NXg/WTy+C94x9Y9b
         +zDBb9OgvaZhPG04ybfKtcJn0PcHcIuySdfuZA+kvg9VNdOgvpLB2fflmAnptmNwwrl9
         q5WoeBoiTgdF09DjLaLnrj7WkIzFGdfwLUQzKT5JdohvOZ9m0zbCwh3tdPr0hYMeDOAm
         a3Id/sJ6TZP3yu78f3GW1qFwX8HXKQO+rOo8lbhxRj/wJe/YfO0u/9nX2kMRZFeVIQWF
         SY1g==
X-Forwarded-Encrypted: i=1; AL+hErGYWNRfVSnl63wFwXNh4ywSapeJ8fLL4ouauleht2iD4ApkyRR6xrfx8sL9B7L9LeuqHUYhiPPiprBIFL7n@lists.linux.dev
X-Gm-Message-State: AB4q+uFn2GG8XxbvgKWPO7Qk/sHJvboYVpyC+TLnj7vNEgsFG9PqGwmv
	IP8FWwaKFh1gYww/5Yi15PAbbJj/ssGGQB3RXa4D0aMY7V8I+OTJygbd
X-Gm-Gg: AZFdTZdnbGQ92B+geFZqfhOksM/SddBUc5w+X3t5GTxPM9JJdVmryql2Q2QMOqWm5jB
	WmKSJSY9prfJLs1QI64dslcnAkylIm7FXa6kXQsxfEDtw3tx5FquPUD8eUmlIUtxltmM94HUtSj
	Ec1Cl8DSj1TcqTy12NgNmWWhriFxpyqPY80rNNTEhZZO/LokPk5aMIHlvJGE9OfpswLoEOJ/lID
	bPe0iwwH28pHJWxYGt5AbI1YjwB9juX/xdbIuDew6AngMswG07ksZp8iy/MUZD6n1zSCkq6CuX3
	5P5iGoyq1GP5k1OYhgMGJXs6V9FjPtg47Q4nrg6iI2OUIieZpGrrnNqYJxUEQB/WzeI3/V2qUbi
	IOUqvKP3RU/b8MYwQsLw186Sv8q6n9ArtqE7lUcmfEBCqO9T2elTlOFTHTfrQC61TTVWvW3j8gF
	U3/vKnBM0el31adQkOze90psEMIjDDLGMa1UowS+c/r+JjZlh+46ayL+JovnFmeAq+nGzYzHK7z
	SGV0BgKBSqsQG3TZ3Mu8Pnt1E1dPFGataUDH2lKSscpn1rnuromdxDSqJlYOYwcAXexnwV1QmGm
	W6Uz+WkMKnR7NzwJV/VB3GriSzEk6NTEmFxxYZ/+h39FHlb/6y9qEIn7qKxZAOy7U13TSDc=
X-Received: by 2002:a05:7301:9e48:b0:386:98bf:c6c1 with SMTP id 5a478bee46e88-387521d242dmr6417293eec.26.1796455674493;
        Fri, 04 Dec 2026 23:27:54 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:64e2:d6f4:d375:17b2:cd0e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm17698956eec.0.2026.12.04.23.27.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 23:27:54 -0800 (PST)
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
Subject: [PATCH v2 2/7] staging: iio: impedance-analyzer: ad5933: reject frequency code overflow
Date: Sat,  5 Dec 2026 12:57:22 +0530
Message-ID: <20261205072727.72026-3-punnaysharma805@gmail.com>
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

With a 500 kHz external MCLK, writing 30000 to
out_altvoltage0_frequency_start succeeds, but the chip starts at about
14375 Hz and the attribute reads back 14374.
out_altvoltage0_frequency_increment has the same problem.

The start and increment registers are 24 bits. ad5933_set_freq() turns
the frequency into a code, freq * 2^27 / (MCLK / 4), and writes only
the low 24 bits, so a bigger code just loses its top bits.
ad5933_store_frequency() only checks the fixed 100 kHz limit, and with
an MCLK of 3.2 MHz or less 100 kHz already overflows. The datasheet
suggests a 500 kHz MCLK for measurements between 100 Hz and 1 kHz.

Move the conversion into ad5933_freq_to_code() and use it in both
ad5933_set_freq() and ad5933_store_frequency(), so the check and the
value sent to the chip use the same math. Return -EINVAL from
ad5933_store_frequency() when the code doesn't fit in 24 bits.

Leave the 10 kHz probe default as it is. It also overflows when MCLK
is 320 kHz or less, but failing probe there would break boards that
work today.

Fixes: f94aa354d676 ("iio: impedance-analyzer: New driver for AD5933/4 Impedance Converter, Network Analyzer")
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    v2: use >= BIT_ULL(24). Fix the example frequency in the message (about
    14375 Hz, not 14374), and say that the 10 kHz probe default also
    overflows at 320 kHz or less.
    
    Tested in a virtme-ng VM with i2c-stub and a fake 500 kHz "mclk" clock.
    I have no AD5933 hardware, so this does not check the real output
    frequency.
    
    Before: a write of 30000 to frequency_start returns 0 and reads back
    14374. A write of 15625 returns 0 and reads back 0.
    
    After: both writes fail with -EINVAL, and the register keeps its old
    value. 15624 still works and reads back 15623. frequency_increment
    behaves the same. With the internal clock, 100000 works and 100001
    fails, before and after.

 drivers/staging/iio/impedance-analyzer/ad5933.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index bd85cb37ca4b..f675b52eecc4 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -187,6 +187,11 @@ static int ad5933_wait_busy(struct ad5933_state *st, unsigned char event)
 	return -EAGAIN;
 }
 
+static u64 ad5933_freq_to_code(struct ad5933_state *st, unsigned long freq)
+{
+	return div64_ul(BIT_ULL(27) * freq, st->mclk_hz / 4);
+}
+
 static int ad5933_set_freq(struct ad5933_state *st,
 			   unsigned int reg, unsigned long freq)
 {
@@ -196,7 +201,7 @@ static int ad5933_set_freq(struct ad5933_state *st,
 		u8 d8[4];
 	} dat;
 
-	freqreg = div64_ul(BIT_ULL(27) * freq, st->mclk_hz / 4);
+	freqreg = ad5933_freq_to_code(st, freq);
 
 	switch (reg) {
 	case AD5933_REG_FREQ_START:
@@ -307,6 +312,9 @@ static ssize_t ad5933_store_frequency(struct device *dev,
 	if (val > AD5933_MAX_OUTPUT_FREQ_Hz)
 		return -EINVAL;
 
+	if (ad5933_freq_to_code(st, val) >= BIT_ULL(24))
+		return -EINVAL;
+
 	if (!iio_device_claim_direct(indio_dev))
 		return -EBUSY;
 
-- 
2.56.1

