Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990782;
	b=uAguz8/7DE0S8fVSfla4MCks4Pgq8eT06TTU3lW3dHFeI4/ClBmjYRy4bozbi10BGSVh
	 HdqWN+DSH7qOBtB8JMNcZtKUiZy/fH8K25Cradse/9sbj41t7t8IxyAZxRaQApg4e5oca
	 JHeTdVppmjxgAn3v59fZW+mlt4liIdiDmCZV7JrsXGE0hx/tLyU4V/mEragH1PWPDucDT
	 0fiw83jNnSAa8Ko6UbZQUQ5NacyNohl+uSSDF0n/bF8Vr2VIzwVzwZDSAzF0719748SSw
	 56tjtBY7zq2+8QHt6+GW+sf3qRbsoLDxH3qmL8Vz5zSgVJkGdun57qjBmXSZyThlJ4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bw6HP1OgsTGvHJj91OyxS/6bWtO4DNkCLVqmhsh0izI=;
	b=B+EekvYy9/rZwyPX3lxjQWr78CqTHi6Q8KpM23whhshbY1DE1w0fJui1dx+1nul0JQlM
	 6Fj1HUc3JXBfW/ROTl2v4yv6BW4u34YSQLIcNhQtCiRkTFh6ubYo9gw+owQn8tMW0Vh/Q
	 sA4p2PxlpSlFbTw4bUrrqTa63EPTT3aUsTxaYj6TpANuoxo2I8WoFOygpvgNFCeVhW/+m
	 Ft+TJVU/PO4TlAXiHWt7ldIKN2LEUTndI/E530vpbOYTJV4BScNmdwa8d5JGwn84rD9Ce
	 OfhKnbdEcLuSsLgQeQ3GQrjYFUnPp8dia3KhG20JibSs1MT8r17c+PGrAXr8LR9YhyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A0uxSmZa;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABBC2606A334
	for <linux-staging@lists.linux.dev>; Fri, 11 Dec 2026 12:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABBC2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A0uxSmZa
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b894d9a075so827691a12.2
        for <linux-staging@lists.linux.dev>; Fri, 11 Dec 2026 04:06:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796990780; x=1797595580; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bw6HP1OgsTGvHJj91OyxS/6bWtO4DNkCLVqmhsh0izI=;
        b=A0uxSmZadsiEhH6XtVnnKXvXipxu5Hk8L4ftKenln91GyuCe+Iz6oRFKJxcA2JNcff
         Fst0s70JlwZCNj5KGKBEx1eQbYyvHnPV1PTwNye87hcmef4pciZf/7O1ry1rbNF9iV4f
         6k+n8+R42cM5BQrhiVooiFRPU8gDOtsrsWEMZx0wdtQ6ew38etxseUqZIUsQlg8Mo5am
         /V29ZvAQ3hRx9EbVi8+4PfZfwrcOoPl/bCBB4F8MHVDfPe1mCD2FEw46Fr6W8FhRIdld
         M05NfQ/TXMNKFsUD6AZNkAht3wRo94eaNWY0rtOlJNwVCdQzuNGr9JuEfghMiV5EMq5G
         Cl0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990780; x=1797595580;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bw6HP1OgsTGvHJj91OyxS/6bWtO4DNkCLVqmhsh0izI=;
        b=rxbn1XWpMArmj3grV+cT4aRFlntXhkd0YUXNc+a/c/zVA/VYIUkQuYhI8TLPhMCMPC
         hsmOvLMF2qhtdsIFvhinF4bRlIDUgeiOoalJ6HM4qXN+BysyCNzf+t/AvzS8/9fz9qVH
         VpsPSYVWVYNevex0HyRIZWM0QYinHugS/cQ2FECYt3MHXxiRgAU6NZy+xD298irgzfwV
         vZtpN9UXloTTrFCIl2lwjOttNbWhnMj3rOXbFeTgLnKBCF3ejUmk5kMTCEn33bBBvhGS
         snWSPJ/S1uezs9LBCFWtIOJbydEAWVeUcEOwjNxfBP6plwX6zjtz5TqBR3fGV+VIeCP9
         g9yw==
X-Forwarded-Encrypted: i=1; AL+hErHurE2VGrTkVYnh7r4J12IghO3iPM+te8qvFD15lfmdZe4Olm8LpkSEu37mk1TeOBzU0VLMzUerqfBCGlGO@lists.linux.dev
X-Gm-Message-State: AB4q+uFkjCvQHBqb7U7WOgfv9fJkgWik6DOqMSf2ro5XPXwAekSlq2Id
	RP4NyW1d9Uo5B2dBkpAWj8i35doQBZ9mclx/heLEXqXxCpIN0hS5+2d5
X-Gm-Gg: AZFdTZf1L6+E9JaVNxJRBabOpianZOFFRlbpQARo0IOM1fRrLKTfLjrxd7liK6oe3fG
	3igx6JwlyfLVpcFvsZjSNotpe3GmOnRNsPlyoVYwOrO51cSHeryuMtMUWSlKAoH1g22+d9ooLJD
	tqrMNcR+cNt7tVVr2qT3UQUHw2lZwA6fgZGwSh7CtDsm9hyXpEqAw/zdOo4ha8yA7kJXLqYK0NQ
	SaONRgzSJRJHlf1VyIdRCnigJ9cVqU+V1w6MiSq345fZn79+ev0e6FCYrBcd2k251ccY4xpe7AI
	TYRSw1oxNAoWRUTnNK5RRgiSqkYac/Fwf0izuwofgPZr/szz2kXmrlehUYsCKf+JWRjQHuqJici
	rmkJWor0QPR7hizIQXJGAmRxjZ2vcLnmdz4bvdh4aPNGfsCIuETmVV4qH7iVVIsvIgSZ3mEEiZO
	PtQfYB5odUXeEr37uG0R016ldjACpSFbmI7dHjGtVFLNnbQhfPBHmvPfXOFg/vYT556/9yzBjTC
	BIdfJR7/HXBviMhCEtBi5kJ4soEAxVeD833aA04nC46whdL9b6Uv/2DSTj+cxOpAwLSLe94IBOa
	d+jN1idwZpXsPR4Z+ZkgH/vn/K8OZdm7Hl/c42wTJQf3MUyXASlsqi2/wDEu5mLrrZWealVWlkT
	jFISVkhh7gw==
X-Received: by 2002:a05:6402:849:b0:6bb:6df:1fc1 with SMTP id 4fb4d7f45d1cf-6c16d74d41fmr1418016a12.24.1796990779799;
        Fri, 11 Dec 2026 04:06:19 -0800 (PST)
Received: from xeon ([188.163.112.48])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c16046a9d3sm634140a12.15.2026.12.11.04.06.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:06:19 -0800 (PST)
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
Subject: [PATCH v1 1/2] staging: media: tegra-video: vi: Run channel_queue_setup() when *nplanes is non-zero
Date: Fri, 11 Dec 2026 14:05:47 +0200
Message-ID: <20261211120548.152463-2-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211120548.152463-1-clamor95@gmail.com>
References: <20261211120548.152463-1-clamor95@gmail.com>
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

In tegra_channel_queue_setup(), when *nplanes is non-zero (such as during
VIDIOC_CREATE_BUFS), the function validates sizes[0] against
chan->format.sizeimage and returns early before invoking
chan->vi->ops->channel_queue_setup(chan).

Skipping channel_queue_setup() leaves SoC-specific queue state such as
start_offset and chroma plane offsets uninitialized or stale for newly
added buffers.

Call chan->vi->ops->channel_queue_setup(chan) on the *nplanes != 0 path
once buffer size validation succeeds.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/staging/media/tegra-video/vi.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/media/tegra-video/vi.c b/drivers/staging/media/tegra-video/vi.c
index fa6114f4b9c8b..12b61ef5b071c 100644
--- a/drivers/staging/media/tegra-video/vi.c
+++ b/drivers/staging/media/tegra-video/vi.c
@@ -112,8 +112,15 @@ static int tegra_channel_queue_setup(struct vb2_queue *vq,
 {
 	struct tegra_vi_channel *chan = vb2_get_drv_priv(vq);
 
-	if (*nplanes)
-		return sizes[0] < chan->format.sizeimage ? -EINVAL : 0;
+	if (*nplanes) {
+		if (sizes[0] < chan->format.sizeimage)
+			return -EINVAL;
+
+		if (chan->vi->ops->channel_queue_setup)
+			chan->vi->ops->channel_queue_setup(chan);
+
+		return 0;
+	}
 
 	*nplanes = 1;
 	sizes[0] = chan->format.sizeimage;
-- 
2.53.0

