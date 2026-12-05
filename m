Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455690;
	b=uJaZKUCfOyNq7lOuNe3vecYi9Pg2hHwKpTUfbmwJGeJ7H8Wgkyx7a0pZq0uamUA+Q9Mz
	 yUUkE5iIo/viPelaC5rrYO/RzfULNukoBSLo9GpFAjJDJQcHPy2VaiH1UqobWW5olTUBO
	 EhGC86wI3DVaDjV4G5Ok9CKNnqSnVjs3+GFZnVbelrVfphTK1I1uSvOR2h+FcWeiQrF4/
	 bV4juo8YIoaXEXfhqUXP25l6rSheBSoSc0/mFLeLJ2aM7WmJ8ZBL7hzqVRHM7B1GYwXYx
	 4RDeXdF0aG3skij3ToxsCyP9Dee6/2DjTLKA08xGYwUOb5bqXuWp1bF+R2MylKntFYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=61oMZ4gM+MXEJKRgVJ3CTPE18+KywuUuAcUWYpP6hOI=;
	b=UB44uBgJvnFYfJwx/4077UBe/Tw1saY2+6whxJ7JCKJfqi0sKhRaoHN/FBBHCoscKRLr
	 Fc5VhMb9ClDkiz9+E62rp60wmiObLwRBJhS5jGN7cVy7KV47oC/HGQRYkSuXnX6Z0FD9N
	 kSg9hKNc51PlZutTvHUiPOS7Ex9VSKjA5I0lAYzSRlOqTwZyxxv//wXR75iecQuqZ8v/o
	 shy4cOikN2fCBpzsSgD6YUqnFxH/Uf5ZbQgCw3u3yaPsVnD9b13rlnNv7BpS4deT1q1sY
	 BwI1YRp0xI2ZPX7OBFuc41kICtdcUMvwoXSKG9Z1FlgOF3G/N7oeYCQWvk+vqzXp43w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=StUMTyNI;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E4CA606A33C
	for <linux-staging@lists.linux.dev>; Sat,  5 Dec 2026 07:28:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E4CA606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=StUMTyNI
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3282db206d3so68861eec.0
        for <linux-staging@lists.linux.dev>; Fri, 04 Dec 2026 23:28:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455689; x=1797060489; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=61oMZ4gM+MXEJKRgVJ3CTPE18+KywuUuAcUWYpP6hOI=;
        b=StUMTyNIwz9b6NBCb4Nx959eQIWXqhPF+vdu383tiMNdUxXsNT2U7zR/wL8cT1W+ye
         ywLMf2YYjGEDGMvKJTziSA3UPqbl/CV13RtOAiuxmIy5kkJ/5hAluWUrh/Z6LDy8naJX
         JtAboYkwhLmMPLjpJ4b64XV9TasUfJp1s1bAThEvsEBlP3jXs7bapTKAOGzRqEGDhlQ3
         S9xLJG4MhA/2/nVSg3ILkMiwYHbdLMtAVzB0sOtXXWKXjBRgCbXRWM1pYDwSCNrwLHMJ
         F8/vFncgTb5WF/bgfV6i3HdyBtWAEyrSVovDQjbwHHke5ja4kaaYkEkhhx3Yzd0Cj5Ey
         bpOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455689; x=1797060489;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=61oMZ4gM+MXEJKRgVJ3CTPE18+KywuUuAcUWYpP6hOI=;
        b=nhOJIjN4EWxWjbha3hRs4yBG7ILcN/5e1dkWW8sV3niAwxkZXePsxOsghEXVR7zXyc
         wiwvr1CT4pKkXGcWcRbRilGCctdmXlvO2XhYkVBhHpRrelsRGUU+HsHUE+GGJ366eLlf
         qlTDtoaiwADdTLKcILcDSVLZSRFB8V1K//JbO4uV/HfvZkuN16VpbCN+CM1Pdex0t2bc
         l8p/hVDyTccPN5WGVgpHoq48sKl4Zrp2ABgQ5QYhHmjBD4ty8HQkj1u8y4zQ2qKZlNXB
         0uGxFiEB0HDY2BVnghsnyuNT5Ix30zUY48cuCrSrezWNcF6KZ28GpiKv5MheZyorrNnh
         DEHg==
X-Forwarded-Encrypted: i=1; AL+hErF1y09Djjeurt5ZXgAjQ1ial6OybFKHkaMCECEETE5Ily4MqhG7kPciYf0+Mnhx3pBiDuQ0SAhE5q3xIm8X@lists.linux.dev
X-Gm-Message-State: AB4q+uF++xEdqcMNCEcDcV+ErR5wKAXWHGjk3249KEl7H+Xcf/2eYlGf
	K2ABMl13TFLSuBf3OYytGBzikYIpdEiFIjtS0t+jHjN6vlC7pUH/SsuE
X-Gm-Gg: AZFdTZdEEPpsig6Vpo3YKYZ58YiuAnk4sqmE4bvC6MHT8G/XaHUcPepMfwvkPnCX/p0
	3RaOUj/nTqtteu7zxgVREvc3t2l9VCehJRZMh44kT2k4G4X337yTr7nofTlefO+vGBFmu0B3YPn
	X+AAW8Lc+4/IjdQONgJr+l522B8jq3f/UCxHQv8242RxO3Xxry6GMDzQEGL6bNCNYf8bu8x+v5I
	TltN+LHZOPIiNWIkrzmB9P3z+BqRugyS38w1TC2RNWy1LJwlDo1lav3KLBdmMACfaxsC7uwUNX7
	Ac6d7AKzvLTPR+0h7c/KI0GFhyl/zL4fskF5U4/NAhBN99lkPJPhuLJleemZgSZnpQ+wrCuxW1M
	JV3g6sX0CHaOWrXRPARzW57kg6C42h6LrFoOcg2ckje40PvzpIAxW8sqeSvjPYagQrfKhcyn3Aa
	ccvb2wsa1kUW/DsDx2kRUwbjL7p21V4aLQOVNRVYMfSb5TC3JTIlYBLvz+Et2N9rJKBS+FrAks3
	CPCb56fNMiZj+MJw3EJM6RxvR9E5gIt9n0AlkRBlUzhIS1vHfgPeNRjAH9/fP7xmaImCHa4XvyJ
	aez6J4+TSMsloVQIExNebg1JxzOEfPFISObNBu4zFsttMmccdBUYZx5atnafN7gCkT9tEbE=
X-Received: by 2002:a05:693c:26c9:b0:386:c990:c5a with SMTP id 5a478bee46e88-387521b159emr4295419eec.40.1796455689261;
        Fri, 04 Dec 2026 23:28:09 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:64e2:d6f4:d375:17b2:cd0e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm17698956eec.0.2026.12.04.23.28.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 23:28:08 -0800 (PST)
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
Subject: [PATCH v2 5/7] staging: iio: impedance-analyzer: ad5933: keep old values on failed writes
Date: Sat,  5 Dec 2026 12:57:25 +0530
Message-ID: <20261205072727.72026-6-punnaysharma805@gmail.com>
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

ad5933_store() updates the driver's copy of a setting before it writes
the setting to the chip. If the I2C write fails, userspace gets the
error, but the driver keeps the new value.

For out_altvoltage0_raw (output range) and in_voltage0_scale (PGA
gain), the new bits stay in ctrl_hb. ad5933_cmd() sends ctrl_hb with
every command, so the next buffer enable programs the failed setting
anyway. For example, if echo 198 > out_altvoltage0_raw fails, the next
sweep still runs with the 198 mV range. For
out_altvoltage0_settling_cycles and out_altvoltage0_frequency_points,
the attribute reads back a value that never reached the chip.

Save a copy of st->settings before the switch and put it back when the
write fails.

This doesn't cover a write that fails halfway. settling_cycles and
freq_points are two bytes each, and ad5933_i2c_write() sends them one
byte at a time. If only the second byte fails, the chip keeps the new
first byte until the next good write to that attribute. The driver did
the same before this change.

Fixes: f94aa354d676 ("iio: impedance-analyzer: New driver for AD5933/4 Impedance Converter, Network Analyzer")
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    v2: save and restore the settings as one struct, with the new
    declaration in reverse xmas tree order. Say what happens when only the
    second byte of a write fails. Depends on patch 4.
    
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
    The same writes without a failure give the same results as before.
    
    With byte 2 of the write failing, settling_cycles 100 -> 1023 leaves
    0x0664 in 0x8A/0x8B (400 cycles), and points 100 -> 511 leaves 0x0164
    (356) in 0x88/0x89. Both attributes read back 100. The registers are the
    same on the base tree, but the attributes read back 1023 and 511 there.

 drivers/staging/iio/impedance-analyzer/ad5933.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index 6c6b087e3e26..6c795e537942 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -380,6 +380,7 @@ static ssize_t ad5933_store(struct device *dev,
 	struct iio_dev *indio_dev = dev_to_iio_dev(dev);
 	struct ad5933_state *st = iio_priv(indio_dev);
 	struct iio_dev_attr *this_attr = to_iio_dev_attr(attr);
+	struct ad5933_settings old_settings;
 	u16 val;
 	int i, ret = 0;
 	__be16 dat;
@@ -394,6 +395,8 @@ static ssize_t ad5933_store(struct device *dev,
 		return -EBUSY;
 
 	mutex_lock(&st->lock);
+	old_settings = st->settings;
+
 	switch ((u32)this_attr->address) {
 	case AD5933_OUT_RANGE:
 		ret = -EINVAL;
@@ -447,6 +450,9 @@ static ssize_t ad5933_store(struct device *dev,
 		ret = -EINVAL;
 	}
 
+	if (ret)
+		st->settings = old_settings;
+
 	mutex_unlock(&st->lock);
 
 	iio_device_release_direct(indio_dev);
-- 
2.56.1

