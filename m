Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990780;
	b=XiJF5a2bfGg5vqbh01vf+/GR/CmC2+/t6Lk+w20zWTNXyPdYpo6Zbl6qkwXyUmPxg5iK
	 bUliBbRRxTnU8hM7Q5lMwl08DqzymnB+3mH8VBb20jljLGrlU2AsjArlEBq029sITekJr
	 ZjGO0d9XfSpu2f2CI36QSJvPU460AOUsfkTBN0ZQsOTM5gwmszi7+3G48L41nop4q1q0X
	 f23x5P4kEik5wlD309wjpX+EnSoZjsk5FWiPfzf4/XpOPqnWZhMvyc4Q1anrlVIaPC9r2
	 UQcmSiD+xa01vW4tt3pEs95aDNfaaT7M04+ZThpkMi/ffw3EUsbKDzqy9euxX3GC+cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gIQgLhfZoRvYVxuQFJDjYrXvK4z6YcJEghZTjvJ+xrM=;
	b=Pbo688AFKCXUN+PsrkLNsPiXsimgeTFCuO4w4471YPaIrDs+rrUPJ8q+GAUR1ku3jZ6H
	 +yo+r/DgXbJfv3d1N4OYVptWbXwCUSnhM98YW2FNZCgI4MzmMyydtL0uLGaqT7+w8XaYn
	 DN3zzcvux9twJDUucC3vzVAogGroeCUXCC3OAXay5C9RjNuIOPATI7TowYt+DAPzn3xcm
	 TC0aRCwpVkwrzSPBNadKju4VN6E68zzSlrke9tgKs//f/IUvO+wpQAOXRUyrWNlMrmwC0
	 YQxuz+Nx+wCYcuM/nIsFvGE/zqKNl/GIIL6lxDEUjGkuyMe2ZOeD17cLwTfzQ4qlqhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dtECiuko;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3CDE606A325
	for <linux-staging@lists.linux.dev>; Fri, 11 Dec 2026 12:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3CDE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dtECiuko
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so1150683a12.2
        for <linux-staging@lists.linux.dev>; Fri, 11 Dec 2026 04:06:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796990778; x=1797595578; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gIQgLhfZoRvYVxuQFJDjYrXvK4z6YcJEghZTjvJ+xrM=;
        b=dtECiukoN/wdJqrLiUOeWuXMYWpYcYN6xF8V4H83yRrAY19s0a1bowlC76dZwzbMQX
         aWA2G/J7xteGFOkwDwBKIUdgLUv4S7OztSeNIva1Xu/XLDf4xkOi/gXsGYwljZFTxeHn
         kkPutZ4XWhsAhVGMF0k/+TEQ76v97r77p8NwVgLHgVcIg34uC99K7KNNVYscYS69xGMO
         78pasBdRgJIRYjWqupalEV51NoekS+MSkD00fsc+3Pn9aBDfxIn0HRjp62F6obVJTsnn
         V6vVBtTEpMRhk0gbzjI9rQgHTUXxyfLWFY6hztsaKwZ5pJlowfZ0Lvrw1PirptBuWdDb
         DqJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990778; x=1797595578;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gIQgLhfZoRvYVxuQFJDjYrXvK4z6YcJEghZTjvJ+xrM=;
        b=ubkZ+T7JRpiH9KnTP9WSIrrStWKHwj7CReGYAd0EesVxHibdFHLHe8S5R0y4jcEBUo
         5W867LW5xN3Dlsei21o/nrXNIH+U/z8c2Ne5p7JI9h9rqlvD7m3myIV/RhoA84GdTU7t
         iJ1R6aj5wu+nXm1GII/4Ws7fOdw/gxJ19lpbRl6DD542YYNr7dWLmBB9jEp5mgEhTWAY
         dqsChoT3/r33vLdFTxS9N/mGA/0Rt1GA0QQrL4VyTI7sQBRYwqs0GC+mt3Vsh2r64ZqI
         AX/ncxfGJh6CSZ1hV5tr5INkr+2ZHFR9uCUAMWY7EPG/sbF2jtk6BikyKCA5h+IcVyrt
         +Wrg==
X-Forwarded-Encrypted: i=1; AL+hErGsxjGm3Ny385H1yMi5q2A5Y/BcmvR1QJOQCD6Nj6Io1vGODaE+KhBqFo1ZMS/WA+OkJ2IY8B/AR4vq0Cn+@lists.linux.dev
X-Gm-Message-State: AB4q+uHz6gKEMgXy0KXlx+JTyvXCmXD5rbuLCirhDFM/b5V1Set0FxU/
	xlGjhq33wN2g+qCA7bjpSsM5atp1zfrfjZgi+1FrGXt7Bnkg3/2lsso2
X-Gm-Gg: AZFdTZeJmD6AvcX+pBhqdD/ilUWOJHSOWjE4byG6haSA4iQ6xcKsKaGKdsLbcD+5KHL
	m0azg2npGYiS9r2EZXaYYIkXQuUQx94fMGFgPas/CMGQjZFKoChfNvAJMOShTi++LprkZ2DBuFL
	NrfCvgktFoyLEQLzKygqDakWmFih2eUN+O0eapjxwi7hbstfX5zZEYRie1gyAhtb6zCmFPFg1WV
	aaaXiKUwNIG54vDGLCqd8YulVq8vt81lId2wi6t5CPMYiAHns5Em79LEu8h5Zdqn20+qRjC3tK5
	8DAsbGnuHCGMzA8YxW6rfyDHoG4m4bZBx5RQbvJBDxUi2T+h0YAZTIKGcJyRhZAgaCLry67v3Zh
	r2Pil/28MJmyy6Pk/UQfheY+cs9HLKl6zc5YKaZPPmRtR+n0EkMANMgk74ctsXS+IGQFZMpPBq6
	zi+4bozXZP2Pm6EieBk1QpQe/9gAt/v/WGI/05OgHxkA4Jfz7t33+c5ivC6cbVm9ZsSDNm07FeI
	gCO4sLyU0IskLgqxr0VDRrc4zGgecTxs7Xq/9s3tKNN5OG0CWPiRF9M3MmnYBiLqfQn2TC+INGs
	hRj4jOP14mjGqjE5VpMx9udrRBr3Y2wZlIO9I8RlnSxFxpEqtz7rrmMRNWC1Dr3QfP2eySpK46D
	/7wxbuABceQ==
X-Received: by 2002:aa7:d34b:0:b0:6bb:2049:ca80 with SMTP id 4fb4d7f45d1cf-6c16be0ab11mr1027295a12.25.1796990778178;
        Fri, 11 Dec 2026 04:06:18 -0800 (PST)
Received: from xeon ([188.163.112.48])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c16046a9d3sm634140a12.15.2026.12.11.04.06.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:06:17 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Hao-Qun Huang <alvinhuang0603@gmail.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-tegra@vger.kernel.org
Subject: [PATCH v1 0/2] staging: media: tegra-video: vi: fixes before moving to /media
Date: Fri, 11 Dec 2026 14:05:46 +0200
Message-ID: <20261211120548.152463-1-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Sashiko reported possible preexisting issues in my patchset that
converts Tegra Video from video-centric to media-centric. This
patchset fixes them before migration to media subsystem.

Svyatoslav Ryhel (2):
  staging: media: tegra-video: vi: Run channel_queue_setup() when
    *nplanes is non-zero
  staging: media: tegra-video: vi: Reject HFLIP/VFLIP changes while
    queue is busy

 drivers/staging/media/tegra-video/vi.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

-- 
2.53.0

