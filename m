Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413516;
	b=VE57GCnWI4vX47V5txji5mm8FPqlKoDRJNWRIdxvorVpMzhJs5T/W/EDLk6j4VLW0kmR
	 VQo/XSXhriYmNRlUnM/SNZL+oWwPp+HKvnl1abDh6qvhRp18Qz1ldzOIHX+d9g2YKeakZ
	 QJGi8EFacKuYMQ7amAJpL/9WdQzbzyZLrdMnrCyrjCHYqHF4i8csG3xlGcu/54200lbw8
	 gk20uyKiW6zGaQZsYcdp7lXV95YQqi0wu8YMrLFfr15ih4W/7lrDdQdYjKsfJ2EG2qOI5
	 s/lwBTvnK2uk72nt5io6++sdAf9xLLVt+3kB1uJzU3P/qJpuMGZEHsRHGdY16G/3gCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vHImcLyYXuzGT7B6XS8HKLQ+64q7rx+5JUdPKhhBxpE=;
	b=Rkk2qwCwmLq9xC9B1jZciCBB6UnXJJMwoapPbORjMMBCC5t2J5x1cZ18TpM/P9sG6R6d
	 XLxXvWXLZluO8k3Xji1jWYJ6Aw/fPTO4y+EwmOOPt0lT0SjA9jomuelGMD0CaQlS4rR8d
	 KvvLVoYdtB7z8Ri3Xg6fj4ZAAkCLPQBXYMwPAubgy+UT8YTyYEmwpusUJuRgHy/cjbh/1
	 WOG9Rma5rh4Q3iBayfksAtpFDApIpxtyXVwa9ZnL/n/LQE3fEBYTQiFW5RgMIKU/Zjw6r
	 sjqrSemJVdPderYfvwHSMr0M9cA+rLmTwHDq9sa04+RPYGxm5BR1acenDPRZdEDE9sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NfLxSy0/";
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 466C7606A32E
	for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 09:31:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 466C7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NfLxSy0/
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5272b99fabso251114266b.2
        for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 01:31:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413515; x=1798018315; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vHImcLyYXuzGT7B6XS8HKLQ+64q7rx+5JUdPKhhBxpE=;
        b=NfLxSy0/jMN5gSV8Ydw6l1GFi6W5ko05N9ElRO+n2hXOksdgfel9Jx+q6HqybZXhoH
         aWCa2GysH0MKz2qWxhL9NTM7mdkEts0jsHnnIJ/if0fD6xRotfA9Ct8a/Vlc/5FhoxC6
         GBf82pVcSZufKk7hDl+EFPoLjHGsp3IiJ0UNZlRIj9E1nPCg7eeryAZapl6HAUYvzffd
         yp2nwasLNmWpt52VCdc3gk62SL2wb6K5/wV6wMtgHRnT1bPz7mxAN23AotUOsJpbDtdE
         GpzJmmGHLe/PvrjqYECQFZqIKqQuN8MtsCtqjiaaeUQCcZU7NZ/RwfKkV9LaZiUwrstW
         INhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413515; x=1798018315;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vHImcLyYXuzGT7B6XS8HKLQ+64q7rx+5JUdPKhhBxpE=;
        b=CdzKFlIhLGjH/ojdTg7XuhMJ7c/AGvGoWtyPdRDVn79wEoJSVyHdWXOghjHrD73IsD
         Td8w1iAHz54VqFHrEJ+eXb8SBxWE2i3vj6ZvYnY/JZ8r5mb5uqC/bNfQKMSZc81nxMb/
         TeNoWSjWbfn4udKLKwE7kBxS1uKA/cI6++FVucU7mRFKMfGZJ1TdUa6u9xA2HTzSMmvi
         RbB2CIOB9IJkdPVEFEDZwiJ8IQ5mPwhDB0KES0F0c+uxCrew5qRy9UgQ+zJ552W0jQsO
         yNn7MP/jgTfefseKNTkUmwO+Fh9kbcIA9zpWji2jy6fcDllp93sgyLOM05zhjRILhnsL
         nSJw==
X-Forwarded-Encrypted: i=1; AL+hErH9RCcn4RSu9gB16lhbp6l/UJu9c9/4WG7ISKs5peU1yzWeThroeDnAWHUBmCwa+JbhwVzg+Wxxglrx5bDQ@lists.linux.dev
X-Gm-Message-State: AB4q+uHrH+1Gj8Ph8pBh3RWK9xQsW2oAmDiv5FqaBV02gd8TBpTC8q3y
	xDOnc+esu0HwPbRae6WFh8yytA5XGCFc24oTu5sT26By53ldeL/m56tW
X-Gm-Gg: AZFdTZcRq1uFwPo+lB4elEskd02pu9eXijk8Y1JNQNpqafFWRVBT7+r4br+8vcHgVGL
	h78QuBN3+nH16cdIBRDW0cuQPrevtaGC4W0ToFdij9GmbFAaD0WQm4H2uURPRwiBTtDj4Yhaur/
	/0tlxnxg6jmN+VVZdKj5UD5aszcbT0DUoL65bWeGzO6zdtJzWJrAtglq4edx7JkP0TB3VUxx5uK
	3z0IQFF9gsgxmzJm74IJsdZNepj4FHcZLOExhYmSgTid9ASy6O0jq1OuBXsGMDiMIxoPkXJ1FaU
	V5BQoipTpjxMd7e33a0FXJj8onNI9t9iWx8BIaLpm+kmMk+3tvtiDrYPYQbbMAVzqNiyZQCvfkQ
	KznmqDVM5++DSlV8TsKk5y31SPyMxLbdfyxT6UNTeGT3uwD9QIjTdj3z7qqNcSWd6O7Z7OkWRKA
	7Rhn38cFcAvNnpsq+YvIyuHXywYze90ZhHB5dNx0cjfMsCe6mNMhiWElhsmh+2M3r3vcH7R59oQ
	lu52xKpfyhb/qWv/ChLspEEcGil9H/O5O3IIPHzIg57iZJQ4vLFr5EYHaSM/LZFvkOiv6RbvNTR
	gjIjipk6UQ30jwx5CAGgOzXh5uy9hLz6kO8Vla0G9Y9BkVUKCmCCCPmpa2xJYKvcpv3vPP1H4fP
	k1bkc8OaTtWWakkpAv84gjdcjPThg8Nc=
X-Received: by 2002:a17:907:9281:b0:c55:f4e3:8485 with SMTP id a640c23a62f3a-c566e4400f8mr169263966b.24.1797413514299;
        Wed, 16 Dec 2026 01:31:54 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae31csm63761366b.12.2026.12.16.01.31.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:31:53 -0800 (PST)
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
Subject: [PATCH v2 1/3] staging: media: tegra-video: vi: Run channel_queue_setup() when *nplanes is non-zero
Date: Wed, 16 Dec 2026 11:31:31 +0200
Message-ID: <20261216093133.148097-2-clamor95@gmail.com>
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

In tegra_channel_queue_setup(), when *nplanes is non-zero (such as during
VIDIOC_CREATE_BUFS), the function validates sizes[0] against
chan->format.sizeimage and returns early before invoking
chan->vi->ops->channel_queue_setup(chan).

Skipping channel_queue_setup() leaves SoC-specific queue state such as
start_offset and chroma plane offsets uninitialized or stale for newly
added buffers.

Call chan->vi->ops->channel_queue_setup(chan) on the *nplanes != 0 path
once buffer size validation succeeds.

Fixes: b4e2572267a1 ("staging: media: tegra-video: add hooks for planar YUV and H/V flip")
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/staging/media/tegra-video/vi.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/media/tegra-video/vi.c b/drivers/staging/media/tegra-video/vi.c
index fa6114f4b9c8b..7bf17ed5a91a1 100644
--- a/drivers/staging/media/tegra-video/vi.c
+++ b/drivers/staging/media/tegra-video/vi.c
@@ -112,8 +112,16 @@ static int tegra_channel_queue_setup(struct vb2_queue *vq,
 {
 	struct tegra_vi_channel *chan = vb2_get_drv_priv(vq);
 
-	if (*nplanes)
-		return sizes[0] < chan->format.sizeimage ? -EINVAL : 0;
+	if (*nplanes) {
+		if (sizes[0] < chan->format.sizeimage)
+			return -EINVAL;
+
+		if (chan->vi->ops->channel_queue_setup &&
+		    !vb2_is_streaming(vq))
+			chan->vi->ops->channel_queue_setup(chan);
+
+		return 0;
+	}
 
 	*nplanes = 1;
 	sizes[0] = chan->format.sizeimage;
-- 
2.53.0

