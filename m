Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413519;
	b=bFYJQqhtOBGaAqIwxhjLMVcNEexVK8t1kkIuZt+hktLTxyE+g/GqA4EjpqJ4Uwo0etps
	 Pt0ZJ7BnVT0D+nA+mQP15gJf65B3v8lsKPeu9Gq5+xSUbW992GqjWQtqAg9zh2NzBra5M
	 JhHVdV2BRGsq6rzW/lUZqgHu+AUH8SKFeR5Xljf5FI3evJ2A3YnTQbdeytlF5AM01NLLE
	 7y1txHP/03edwtTHnxqp3V6IqFi75iX1ZLokbxUwjDUPJTt4tA0WFNim2AAGhi9RYxmMc
	 FmDJjMSGHBmW3vXtiurmjLYjrh8iYAxuBDl9nzv3GQOuFWRlIIqe39tWEDzHUCBe5wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nNb59jGja0SoDPdIQIhbeTD+8uwtJccuwbuxNxP+7GY=;
	b=ov/tjlQCprxU5VZNgs0oxDktawziXkFIE7LyijxOgHDn5QMv+V49R26HVMZ02llqNkpJ
	 boejudb5EETFGKUd1K7M+N89t/X5lxUumNC0UQFmfxmZ1DXSELpoDx9/YgjyNspzb7KWX
	 4QJsvKfDMF+4Kdg4Wu0j/FywCChVacp1gtuv63D8t0w9zjUl4aKTdct0qonuni24RAw8O
	 06PQLID3WTAkMiuB1PAGN6Q97jLLc7jakDGsd80NdYCvZBES74/J2SAGGuGtZtwvD83y6
	 rPTPE0gslYrOeIbnT0Vr52+otrHk3wIqJCX9aI4/jQaHpSmI98JoM51ZnfNxiDez+TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRWST4lF;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2452606A326
	for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 09:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2452606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRWST4lF
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c567aacc198so56176366b.3
        for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 01:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413517; x=1798018317; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nNb59jGja0SoDPdIQIhbeTD+8uwtJccuwbuxNxP+7GY=;
        b=SRWST4lFKNtPzHCdxn0l2Ns5ywlKQ/qYXwLHcr/+m21QZSTTOHlLENG5+uD6sT0Z9V
         d4khsDwv60GLxXWlqzmDUQMfb29uXr3P5ai0FIzGwoqZbI3er4dTw83RcF6Cu7ZGA/c/
         QOgS9jhsTA0vk8VEudfl84/tlf5fo6KICDkWZkZNESktjeI5ApmVqvHzjuXCpEIHEFzt
         Ff1QdKQo6ple8BI6M46uNoppWZXiL6pOzSesaUJFw1inwI+cnV7AUeWXrEYj4sAV3h1+
         PV5vHGRe6Vz3s+xWFTLbZW8XW4z5e/ruYXUs15VrLiApx6R41fobv+kk+DFavSvVjQFa
         kCaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413517; x=1798018317;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nNb59jGja0SoDPdIQIhbeTD+8uwtJccuwbuxNxP+7GY=;
        b=Bq78D7A5qR4dqQPp4jR7AfhlnhOsECHNm7nByy2zHKz7htPGfnqdeRH2XyolKXClPv
         SUzsITw7yPFQFHqOtWRZ5Ti93jheM0toGcQMjKIlnaPXZl5sWh6Htg9um+4yGpXbUvHC
         rkcfsSHlcMJRSChZ1HcJd/uXMRW6kgXosZXD3cV+lyScaEr7hkIEhjWUJDl+UjYJTpL7
         LJXZK/lRJEUIZdR99IWSuwL8/1YjIy8aQplkVFt/jC/dfc25EU9XgLCE/cn9mitfhQMv
         LkIs5G6HZkvNoN1ekWGYx19LdIWe0vij5Mdrw9PFq+hG6WwsWMRU09KtwpkN5PdA0EIl
         Ic6A==
X-Forwarded-Encrypted: i=1; AL+hErFj0f5FzG8rDFwt3R5Pq7NTRGe3WDEcEU/1TioiNqpup4fphrpZZYuR+UQe5r3qbur4uKRAxJgjCtUW87N/@lists.linux.dev
X-Gm-Message-State: AB4q+uFjxQ1dI8e8Rg9/yb/OudzA8kxhvrvmhnw6m62Ekhv6OZE4X3Fg
	J1h/0g3hAGNPZzivzwVZToqz/ixrN+Xtm076/z5sWwv1lBskfuUQqYcy
X-Gm-Gg: AZFdTZfAzn23SUl1TV3YWiuroee9ynztOYZM0NZ6HD7Sl7url3Uy2kZE0pnA0NIakRd
	550X0wRNp4Cee34wLbtjHJX+OIaRJ/ozltTV8dKPdn5nUJapEX3Arp44KjcZgt5u08fe7TN+4gM
	Duk8s9RPYNL6XoEhYvCKkzRXK/xzD0aj0m48a8VhyplUaL1FwwYYYpw3MLFw9uwSibdbVXqnhhm
	UGMKA4nb2Fpf1RQp9rnmIDFRlz9pnBTajTGNxrdJl0vmyD0MrTFzGadRVev+h0QuLdjJ2NuHezS
	rHoXxRSECmp6TyAYQ90TyvJgcLjojbYX+AGD2N/cHaiQXPI7NdJzMwdOImmi/c9RgeXubaaqVP6
	TM6CbEy/dc0wFaoKc3Ks/mJfjJY5fBIkjDDL5wpihLdhcuHkASmk/WTiqcJmXnE6wraAhpVr16c
	mgwlBtkcqkKQhVp7dA1tN+ChOslXBneEY4AMf+OQG7dKw0qFhYPY9MDYcmaC7l3pm49azPQeW60
	qHnURxQdFkYLuOQbA+TfbE9mxtcdjcvMCdOR1hOg7azA7qitSKcnAWx9/b+Ti/Dfiyvtg8oJVCn
	//aFM8CVaP0TiU5SN1gIgYUSMF9pPwhQHKQxx72Gr1gpruu4Bp84z+sfh/cPD17mYuHL2pLiX0b
	b8bjRCFUq8t/ZXqZb/+CGppw/VlG+8pM=
X-Received: by 2002:a17:907:86aa:b0:c51:37ec:380f with SMTP id a640c23a62f3a-c566e0417a3mr186881866b.0.1797413516902;
        Wed, 16 Dec 2026 01:31:56 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae31csm63761366b.12.2026.12.16.01.31.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:31:56 -0800 (PST)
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
Subject: [PATCH v2 3/3] staging: media: tegra-video: vi: Reject HFLIP/VFLIP changes while queue is busy
Date: Wed, 16 Dec 2026 11:31:33 +0200
Message-ID: <20261216093133.148097-4-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216093133.148097-1-clamor95@gmail.com>
References: <20261216093133.148097-1-clamor95@gmail.com>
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

In vi_s_ctrl(), V4L2_CID_HFLIP and V4L2_CID_VFLIP update chan->hflip and
chan->vflip unconditionally without checking whether the vb2 queue is
already busy.

On Tegra20 and Tegra30, buffer start offsets and U/V plane offsets are
derived from the active flip configuration during queue setup. If
userspace allocates buffers with flipping disabled (start_offset = 0) and
subsequently enables horizontal or vertical flip before starting
streaming, the VI/CSI hardware programs reverse DMA scan direction while
buffer DMA addresses still point to the base offset, causing the VI engine
to write backward outside the allocated buffer.

Return -EBUSY from vi_s_ctrl() when V4L2_CID_HFLIP or V4L2_CID_VFLIP is
modified while vb2_is_busy(&chan->queue) is true.

Fixes: eeb036ab9ca9 ("staging: media: tegra-video: add H/V flip controls")
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/staging/media/tegra-video/vi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/staging/media/tegra-video/vi.c b/drivers/staging/media/tegra-video/vi.c
index d6dd6830e493f..7e091dd421202 100644
--- a/drivers/staging/media/tegra-video/vi.c
+++ b/drivers/staging/media/tegra-video/vi.c
@@ -917,9 +917,13 @@ static int vi_s_ctrl(struct v4l2_ctrl *ctrl)
 		chan->syncpt_timeout_retry = ctrl->val;
 		break;
 	case V4L2_CID_HFLIP:
+		if (vb2_is_busy(&chan->queue))
+			return -EBUSY;
 		chan->hflip = ctrl->val;
 		break;
 	case V4L2_CID_VFLIP:
+		if (vb2_is_busy(&chan->queue))
+			return -EBUSY;
 		chan->vflip = ctrl->val;
 		break;
 	default:
-- 
2.53.0

