Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413515;
	b=mT8vgkh//Su4LAHu+vsGfx5wuM7QIfWLHvUfOrUzL15tz4nAKfunlQqupQQDj6D8hDAB
	 qkudXwxiuL6acVaJY33HLQIwlSXZ12bhRla2MLsNTq7K4VXC+LvXDgNh4TPv9Maa3/i5l
	 8UyD0jRDYQO0feE2wTZr7XoMQXaM79ZLh+gZmoE1/E08AcWnIJBKcPHa+pWz2g9LRE2PK
	 p4ps1RWK8vDPsFp9W4Mn2u0cI9w5oop7nUQ/3EhTmf8Rq3VhtU7ukyGyhR9I/PZtxry/p
	 2T3a/MQLTgFYHpPO4Kt8luc0SkVR+5E9zoVJyiD/V7BKDyyj+Sk3Y6iInvWoDFHrOVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tIdhQeaUPgust8ePVLF/8Fn3hJDpBcDBBFBcgrJYWPQ=;
	b=Dw5QRl46K1sj5CN3VTM0o0HwPjQ+1Zncu1/JA9nTFRgbxH2nhd4jC1lERy4SymL/x+3m
	 uUyAuol4D6VUgA/cDvGtKnmtMWys9RmVpxMhC45K2j2SeF34kliwoAKoq0aGS7vwYXJ1k
	 E3wk0U1cy1K+MtdbOJaushvqHoCpzN3rX6c2m7/SD8knPsgMsvJIJfhdWNDYpt8BuirGJ
	 eyYtjRublnblquKy9pw47WNOOrYfUVLkER0/ielSw3c0EcRptPfcOIH3/k4pW9ldl8Blf
	 fz3Q4ll64OwV7LqdREW7dJDXHydsYqIxHJVQJANbMq5wy96AIiKAjodAcCXrRQLPVgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a38gh88l;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA90606A322
	for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 09:31:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAA90606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a38gh88l
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5198302d38so287666266b.0
        for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 01:31:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413513; x=1798018313; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tIdhQeaUPgust8ePVLF/8Fn3hJDpBcDBBFBcgrJYWPQ=;
        b=a38gh88lfL9qvOKDI4juIuZxJEmVoe6cQtZD3R2HTisPF2rOQF3sq0wYgHZpEJjvxo
         NI93Ko/8IFy5ogr/dtiH7lY4MB0SZl6ua69Il00kS5lTlZdNE528v68gzDTTVs19Dqmp
         xtzK3ow5oHPAuiaieETN4U2aOBp3NSRZQtwgxNCYVhM/DFoXVK1LK2DPe7kLGkNUenPr
         wL3rPW1rUjVqwhnHRy7mGTMj4vt6bpKZNnyy484fCWBywExyBstGacSjW01kkDlS8whY
         Y5YWeCvDXUSjTfuLuNJepIlpwGk5YXTMyzNn8p0JYorDq8ee8lxv2hPigXQMxHCRxUHQ
         zXlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413513; x=1798018313;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tIdhQeaUPgust8ePVLF/8Fn3hJDpBcDBBFBcgrJYWPQ=;
        b=pjPquV4wIgyuDgo9dFmhia7sCYHZZBewp/i8bomaATK7tvuXeT/++Bw0+6m6cBWsKC
         5ke1fGJJFQvkSUPdJ0wKKtYKbIRYTp7Kt847YduXpPRP5oTWLqHh6doT7tPsxe6+xaZ1
         jviTbVC0pUmF9AOIlgABEv7yQLThT5kf/KPEJuTtCmmH+NDywkXVIcEZLwNReBfJzDmu
         Wot8R4HdYy0q93G/Ngpc5sjbyAKNsrWGTEFA7dRgSZ4IQ6fKELT4uXg0V1hnjhphf9FK
         cl2c422W7z79HNn6HOBqO7qm8XOjpVtbqNluB2A2T33aUPqo1qDTITmoX21a4fli6yXc
         LcQA==
X-Forwarded-Encrypted: i=1; AL+hErEHuTuVkDmH7lQ1mvdxXQcMihbIr6jifp4eygsLX3R8lY3h1whvTvATdMNYjmZ07Tbdfuva2Yi173TEs8cE@lists.linux.dev
X-Gm-Message-State: AB4q+uH0yGAu9pWEHObp50+AV2D4R91MFxwCtRzK3C8Hw1YzgqZWNruk
	Zl7y4ZBTCL4znO5UIuo1LuYZr6FY6R8Pq2Wb5viGX5YqnAhxgCmS1xwf
X-Gm-Gg: AZFdTZfYBeE8Ccqv+WvBNYrUtoNCDlHX6K+t1Sv0zmyWGxENn5JLKcD/XkTdoHlI/Ik
	e00VkbDCmYMiEjzTxyEe0hcmV67oNVr+G0UBVZrMHHY+SCv2jfH4i0vLEwA3DbTzWDdwggh/L4X
	yyp4uRCilM36caQ/tJ4NBvDNroQmqDaae96U39t6grm6rlUBVmzZYS79fD/LljBTzSdFzne7lhL
	1LDS09IWxabTWoYia+QQ0oA3a0PvxTz6Qs/ru+ozgJJBxo8jgD1mt5S9/ukxKs38n4UOucE+0Et
	HXC5Gg8GvShaxAPwOqBqj1ju4H2OuivFwdypKKj0BYs969yLtxAbiz0DmiWkHgjvDFypb6DVhOT
	36l2RvEl/cXNKQAuKlBUc4Vav/qdiW4Rcfwb5LK6QpCjqCPeVZuqtW7KQ73M+5BaXRHNf819Hb2
	caxsrwv7kwtfkef12rtJADG1VHddAdLrj04Axj6Yc7ssXfFsG9tzQUDSNIpkNO4QSJ2bbkxHIj9
	L2DZTf7cvytpwGYjfbwcxOssQUiI2QtHmwNeGuWztPJ1hCEgHcvLnqhlfdAIdadJcm9zYPwqYlt
	V/So+kUPvq531dWJwNx3J/Zscwp+aaM3fYtCHSDD6BUPGDWnsuruOj5wQiRtRZiinN1sag+OH1l
	1Bvi+JskSEKlc6/smxH13EM1GoVTpUQA=
X-Received: by 2002:a17:907:fdc1:b0:c55:f3a0:42f6 with SMTP id a640c23a62f3a-c566e4656a0mr187677466b.18.1797413513027;
        Wed, 16 Dec 2026 01:31:53 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae31csm63761366b.12.2026.12.16.01.31.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:31:52 -0800 (PST)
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
Subject: [PATCH v2 0/3] staging: media: tegra-video: vi: fixes before moving to /media
Date: Wed, 16 Dec 2026 11:31:30 +0200
Message-ID: <20261216093133.148097-1-clamor95@gmail.com>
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

---
Changes in v2:
- added Fixes: tags
- added vb2_is_streaming() check into tegra_channel_queue_setup()
- added commit, fixing tegra_channel_setup_ctrl_handler() calls
- removed video_register_device() comment
---

Svyatoslav Ryhel (3):
  staging: media: tegra-video: vi: Run channel_queue_setup() when
    *nplanes is non-zero
  staging: media: tegra-video: vi: Setup controls before registering
    video device
  staging: media: tegra-video: vi: Reject HFLIP/VFLIP changes while
    queue is busy

 drivers/staging/media/tegra-video/vi.c | 49 +++++++++++++-------------
 1 file changed, 25 insertions(+), 24 deletions(-)

-- 
2.53.0

