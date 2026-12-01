Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138836;
	b=4Ln0H3wCdXOPINdOCy2xrvVZLD9tj7b10UUBS5YfV+F73PMKm4w1c6Ml6k7Pw8C1XeUU
	 1hdP49r5DMFa/vmY/E/4oxBDz5E8OjtIXmaHjxi8GaYjgftLv5U8TEC/niDsAGAmFtum5
	 s2DjYkXPqAYsU8wN/SVxZBFwO0iWnOD7c1eVEPRHr5GdwsENhWl5uKO0iwNK3eaf7EcEA
	 GoyhEM29BD1sqX+Aeq5abHBXN+voSfHqSuoJqLZeRa7+8e7z4Vo3T2mQKCvrEZFY5bssD
	 8tFrVXB4K9/VCZQcBkXGMQfj8xgl0Y2DZlPMHXeITZiFX4j70og2oxPqLtu6nCTSrpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138836;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=2gc65WUI+J4GPwBDVsuMYrj1XeBzX/tkXQGnRTQqJqM=;
	b=FthsWguRP2Mrryjx9xw5On1ln6asKXwPQXWkxGfc2LM6uNHrLsYU5ao3nH9JaLKEPFes
	 NkFYabBzfQ7OA4Kx8bc+oAiySRA7hPHSeaNnk9XU9W0rXQ56qR0Hr9udCpbDJu13KUVE8
	 yrL8ydnX5qg93QCBCV96yMGjYkInE9OCkmxLcKj+DwMMmUkh6rCyAtNtIeicH60LGufDj
	 c8a71H+cfUdNff7y8C0jHFSpA891sbg5WKTUgphuIFcm94880L3MvLm64371zxh8aaqgT
	 LAqJQy6exGE8WPFKFTxsWNXBwtbZZxKRdxScQKgtrw0dRQQaWUesTXJEznsyvbuTQzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EKxeWwpd;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CDB1606A330;
	Tue,  1 Dec 2026 15:27:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CDB1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EKxeWwpd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=2g
	c65WUI+J4GPwBDVsuMYrj1XeBzX/tkXQGnRTQqJqM=; b=EKxeWwpdgCXtrRfd/w
	f0o56q847VL9fo/Pfp7I8k0SUAjMerRTNYb4mv7VyzRYnYnHDoCdMLDVduA18avm
	5kJ1ThR6k0Pgn4gdXYByzRb+VIBxsw8TuAA/2NlMEOMM7654D+1VkAhYIV1n7NWA
	PdVgCkc3dlSqoohKXwgrcO3w4=
Received: from Ubuntu26.04LTS (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD310w65w5rvGObMQ--.18896S2;
	Tue, 01 Dec 2026 23:26:50 +0800 (CST)
From: Jiaqi Shi <shijiaqi_develop@163.com>
To: linux-media@vger.kernel.org,
	imx@lists.linux.dev,
	linux-staging@lists.linux.dev
Cc: slongerbeam@gmail.com,
	p.zabel@pengutronix.de,
	mchehab@kernel.org,
	gregkh@linuxfoundation.org,
	Frank.Li@nxp.com,
	kernel@pengutronix.de,
	festevam@gmail.com,
	Jiaqi Shi <shijiaqi_develop@163.com>
Subject: [PATCH v8 0/2] media: imx: staging cleanup and remove frame interval monitor
Date: Tue,  1 Dec 2026 23:26:45 +0800
Message-ID: <20261201152647.847238-1-shijiaqi_develop@163.com>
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
X-CM-TRANSID:_____wD310w65w5rvGObMQ--.18896S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAF4rZw45Ww13CFWDWr47XFb_yoW5XryDpF
	4fK3sxA348JrsxZrnrJ3W7JF98Z3WrCFZ7K3srX34rWFyrZasrJr18ta48tr98JryfZ3y3
	ZF1YgrWUWayjyFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piX_-PUUUUU=
X-CM-SenderInfo: xvklyxpdtlsvxhyhz0rs6rljoofrz/xtbC7xtmuWsO5zsJTwAA3U

Changes in v8:
- Rebase onto the linux-media media-committers next branch. v7 was
  generated against Linus' master, which has diverged from the media
  tree (e.g. devm_kzalloc_obj vs devm_kzalloc), so the CI could not
  apply it. The patches now apply cleanly on top of media-committers
  next.
- Follow-up on the FIM removal: with FIM and the CSI core ops gone, the
  CSI subdev no longer registers any control or event, so drop the empty
  ctrl_hdlr, its init/free, and V4L2_SUBDEV_FL_HAS_EVENTS.

Patch 1 removes legacy control inheritance and source-dependent format
handling from the capture video nodes. legacy_api is intentionally left
enabled: the remaining legacy-only ioctls (STD, frame-interval) are
outside the TODO scope, and the MC path does not yet implement
g_selection or SOURCE_CHANGE, so switching would silently drop them.

Patch 2 removes the i.MX-private frame interval monitor, as the media
maintainer did not want it exported to v4l2-core and considers it
dubious; it is disabled by default, undocumented for real use, and has
no standard equivalent.

Validation:
- builds on media-committers next; applies cleanly with git am
- checkpatch.pl --strict is clean
- i.MX register-level and hardware DMA paths remain untested

Jiaqi Shi (2):
  media: imx: remove legacy video node control and format handling
  media: imx: remove frame interval monitor

 Documentation/admin-guide/media/imx.rst       |  31 +-
 .../userspace-api/media/drivers/imx-uapi.rst  | 125 -----
 .../userspace-api/media/drivers/index.rst     |   1 -
 MAINTAINERS                                   |   2 -
 drivers/staging/media/imx/Makefile            |   2 +-
 drivers/staging/media/imx/TODO                |  13 -
 drivers/staging/media/imx/imx-ic-prp.c        |   1 -
 drivers/staging/media/imx/imx-ic-prpencvf.c   |  11 +-
 drivers/staging/media/imx/imx-media-capture.c | 418 ++++++-----------
 drivers/staging/media/imx/imx-media-csi.c     |  84 +---
 .../staging/media/imx/imx-media-dev-common.c  | 113 +----
 drivers/staging/media/imx/imx-media-dev.c     |   1 -
 drivers/staging/media/imx/imx-media-fim.c     | 430 ------------------
 drivers/staging/media/imx/imx-media-utils.c   |   9 +-
 drivers/staging/media/imx/imx-media-vdic.c    |   1 -
 drivers/staging/media/imx/imx-media.h         |  21 +-
 include/linux/imx-media.h                     |  25 -
 include/media/imx.h                           |  11 -
 18 files changed, 182 insertions(+), 1117 deletions(-)
 delete mode 100644 Documentation/userspace-api/media/drivers/imx-uapi.rst
 delete mode 100644 drivers/staging/media/imx/TODO
 delete mode 100644 drivers/staging/media/imx/imx-media-fim.c
 delete mode 100644 include/linux/imx-media.h
 delete mode 100644 include/media/imx.h

-- 
2.53.0

