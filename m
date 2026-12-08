Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756841;
	b=SnrmBuSl1OObQl6DmV5ktCo2D1tEfZJlciHzOufDAj6xTrosFYlWwZlj5i7eJ/1dtwLS
	 R5LSWk5oPIl8y/Fmlc5atkwqHE12Uk+GE0nw6DyBwSA92MNfnNNHuo5L9b4B8/Uu2vHcI
	 M50cirbxjS++4D8GzxGAzEdN7uSNqSGiPYtOYZ/w34SqPbl19pHlnb2LDWXoT0qraVWYc
	 A1oqF/KS5qz6Y9LCzsTaz5cCFU4nLhF0ry8Pl4H1S7RcU9OsGHvWpAx+LRRisTRZJDY+V
	 4TCZQGTg+/dwY+Yk4ZiE9kMiNk1LMDYb7Sl+4p16bGaIheHUuEpuCXAB3te6BRPqLOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XmM3zxZRdkKk3Y9hn7wZ5D/I/i1ox4pySuyj3dcq/l8=;
	b=rDSbJOOlDNWGs0TEh4p+azF8n93dWF9zvAiGMJpBD6FuddRCWBtoaHu9TITdPhM/U8z4
	 EKLCYFYKdpoAEPm9Fpksci60FQOW2Vaxk4x71at9fMj4qcXR2kbA8Ee60Uz4bw4OJ1Xbp
	 vJfsvXG/hbbU5MiX+lyhWqF1vCpuz/sMJIqgB1TqaM2rhoA60R3Qu52C5rsGU2rB/j4+B
	 MT97FCK2rqrofRAOvDutwWFKcwfxNZhv78GBds6jvUu9N9//YbyocmPIpnoPiRmT9by5r
	 RisrGTBJmWv4p6SgZoX3njp52iS+OCgn5w75GVdn+v4xB6i4NzcgUfeh8znh0TkZ+lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XeQ4mjAU;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E1760A2613
	for <linux-staging@lists.linux.dev>; Tue,  8 Dec 2026 19:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41E1760A2613
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XeQ4mjAU
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c526cd606f0so7015466b.3
        for <linux-staging@lists.linux.dev>; Tue, 08 Dec 2026 11:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756840; x=1797361640; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XmM3zxZRdkKk3Y9hn7wZ5D/I/i1ox4pySuyj3dcq/l8=;
        b=XeQ4mjAUK5TREqEBzLSm1j52XuH3dlja2tU2DkQV9C5aV1/VFjMz/dMgjyKgfRXhMe
         8ZdZIpbMArQI9jxWVwVIqORFXwD8KZ7Fs9HSqL2jFB8yfWFhKe4dl8lquOOIOkKvBHCH
         nrufJbmkzEwLOlq82f1fOmNTg1xAU4PvADBgwTmp+r+41cnbAt9gL6/S2wF7bLxbV8pW
         usOEC2SZ9ScwifI1Opk0Ldrs7sbOq4YFHWgHUX5QqDhrbL8mywC2cUEAguTiYYAp9CmB
         Jof/FqYqVrstXAhWHaXkk7I9/X6N/XPnTFYQ35Dtm9w7be7XUh5oeRLYRkJ3Rriv811K
         ldFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756840; x=1797361640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XmM3zxZRdkKk3Y9hn7wZ5D/I/i1ox4pySuyj3dcq/l8=;
        b=qsZzEQKXCCJTmpM4OfIfaPdTRalMGCJi11jtjo0NexFyWR/H3t6/Kqv9PXpceKrs39
         VQpYmMF6OvuVSxzlrSbRzsx+1W0/XikLn+CmNWt1SeTMw8T9z7nr3JnttpDJz3qrqVTC
         PalQPyT0C8GALhuaXKgLbgyMGGkhvMRRjQpNmYBxw4KdZKUETnGZNyBoDU9MT4004TVl
         QZMhpid4uWLiS6WOIidVMkC8SlTTI/2AFYSKsYbcZyBbG68c7TE9WD5pmhB2IkF2EpuD
         6QhvZfamfkAmfwQvrIQ1ti5t16SaWDrSxVM8ogqHp4+0TGFRwkLt80CeaxxSht2sJt3N
         D1Vw==
X-Forwarded-Encrypted: i=1; AL+hErHdP5RvmkokWmwXgFhkqHGq+We0zReJkrsjLAmMhtSK5bLYJjiDLOMZJXiBF2IIWpUK4F+ZIGNU4fx39vPJ@lists.linux.dev
X-Gm-Message-State: APuU4Z/LDENpTe5tFvUXzcE5aTJ6YmPJdh3IGWh9jf4ohaAAiBFLD7iZ
	DdQ3PPCcLt1oyfmRwpSDFi2GCxstqvp1Muljz/Ik0tmK3lkHoSVrBRMj
X-Gm-Gg: AZFdTZfyWjEPQS+KE77wkwPAo5sLuyZzLxouJkz81w2lEF8vOPMg+wD2/UlY2Nffa5b
	ZQbZzpvJrfCimL7EWzZAVZ5sVfV4gXvZepkU0dzF9QwbWqab5VHEt6ZzzRnEkwjPX0Z2cmSdUon
	cFbpODePbSrY8xELJVs0hbxaIyUGEVmb4mgZiTwMqrUbDqOSgHIGJ4mQfySNUTbEejb9mVjEXUB
	nZuqVORipYCywqNz/gGhkKU/W14XT9rBwKLoXr6yrKwz66M9rBPVaUrIo/FM6xkQ5uSiKXwoOF5
	fbaeou95jkn8oiO7uFvE8BmO/xbKiB4Xf3OfqH2IOZNAsu7KETlLOJwSi6Vyw+7AggzR46VTEGB
	GSF2ne5LPq40V7rYNQ5s1kNqe9NgXIxkqEIg0n2POJud8LjaKzUxl32CJ9RmKmXvKfvODx0g4Sm
	gdSd+79kOG1GF4+1NSHw9xWjk6ua5lIKGGWy+LRHi153ADWk9O5ZM8n7AAD2lcYzo2ok7ORUKpr
	cxxcp9LKEJ5oX2kzEHT3jtC4f+QmxNWnQQboOLtxqR2on4VKPSTfHjXb1w9MKQDQtuYX/RrqVRO
	fZnxiG2QgEgqP5WwQ1wHnXyEZlvDf+oYpS/o3ua+OKpq4nUFZIXSZdsL/2S8JOX5J1iJG/cV0dP
	uK5CbddUzHA==
X-Received: by 2002:a17:906:d1c1:b0:c50:475d:980e with SMTP id a640c23a62f3a-c55965a3758mr25154766b.38.1796756839608;
        Tue, 08 Dec 2026 11:07:19 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:19 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Sowjanya Komatineni <skomatineni@nvidia.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Mikko Perttunen <mperttunen@nvidia.com>
Cc: linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: [PATCH v3 08/16] media: tegra-video: vi: Fallback to first supported format in try_format
Date: Tue,  8 Dec 2026 21:06:37 +0200
Message-ID: <20261208190645.69219-9-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208190645.69219-1-clamor95@gmail.com>
References: <20261208190645.69219-1-clamor95@gmail.com>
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

When __tegra_channel_try_format() does not find a matching format for the
requested pixelformat, it falls back to chan->format.pixelformat. If that
channel format is also unsupported, fmtinfo remains NULL and later
dereferences in the function can fail.

Check whether chan->format.pixelformat resolves to a valid format first.
If it does, keep it and its colorspace; otherwise, pick the first set bit
from tpg_fmts_bitmap (or fmts_bitmap when CONFIG_VIDEO_TEGRA_TPG is
disabled), set V4L2_COLORSPACE_SRGB, and resolve fmtinfo from that format
index, returning -EINVAL if no supported format bit is set.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index ec4729ff3159a..b8fd5e3633c41 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -409,13 +409,28 @@ static int __tegra_channel_try_format(struct tegra_vi_channel *chan,
 		return PTR_ERR(sd_state);
 	/*
 	 * Retrieve the format information and if requested format isn't
-	 * supported, keep the current format.
+	 * supported, keep the current format. If current format is not
+	 * supported either, fallback to the first supported format.
 	 */
 	fmtinfo = tegra_get_format_by_fourcc(chan, pix->pixelformat);
 	if (!fmtinfo) {
 		pix->pixelformat = chan->format.pixelformat;
 		pix->colorspace = chan->format.colorspace;
-		fmtinfo = tegra_get_format_by_fourcc(chan, pix->pixelformat);
+		fmtinfo = tegra_get_format_by_fourcc(chan, chan->format.pixelformat);
+		if (!fmtinfo) {
+			unsigned long *fmts_bitmap = chan->tpg_fmts_bitmap;
+			unsigned int index;
+
+			if (!IS_ENABLED(CONFIG_VIDEO_TEGRA_TPG))
+				fmts_bitmap = chan->fmts_bitmap;
+
+			index = find_first_bit(fmts_bitmap, MAX_FORMAT_NUM);
+			if (index >= MAX_FORMAT_NUM)
+				return -EINVAL;
+
+			pix->pixelformat = tegra_get_format_fourcc_by_idx(chan->vi, index);
+			fmtinfo = tegra_get_format_by_fourcc(chan, pix->pixelformat);
+		}
 	}
 
 	pix->field = V4L2_FIELD_NONE;
-- 
2.53.0

