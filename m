Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796231961;
	b=W8HhoV/lMRbtv1N65iCECO0Jj2f6K1dCXSOHif5XQ6xAcLANX0TzWnm4squBFsMnpsWM
	 q8ZRjzDIk4/hJJvo1MQNAie1OIn3zSMDwpulM7P7IYQnF7nT6bzKDT59HaWA5z60qX8SB
	 obthV7QNNgnnKir7nVCeQf3zdlxq0u9Rn1KAfz/+PW5bHuoXEv4DGWs+SGiTKqbVqq9/5
	 gTQKbYingbkCVDmsOQt9HbwvSlFHGJOYDM99GOSL/K67dFBjOrXSrKasT+ty12jq2sRff
	 a88lrJYwaxBRZK+qq8BTYcZ9ZQUCmZuXXhwKdhnD10Od8Gs2Cp+aDgm3iISYhfU0Piw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231961;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=axiORFZGuNPz+AXD5ecPmpOPeHCFrrTCx0hnDZrFNl4=;
	b=sLMjeBHyz8lsqaetuaJgubU9b8sw4kVcX9jQbBGb80iRv1lLVWockE390K0mjACJATHg
	 QNBuhoTtjTmkAqewL6vhsbb3x7wpcyjnj3LGnpSmm+Rj+agchI+QKkVBjof8gaUqo40vA
	 vLazod9Bu3mKJJusg76hkwDG2JVtviHEMkfvpvRog3+/+v2IBU5bEQya8ch327anh2J8Z
	 NYsYdDv1DepAXHo6K2QrgaeWmuXJKfFzAyEeq1/bfF1vn2yrr9aLiNTY9OVfBYI0C5Lds
	 j8xxCTI4L6ExovJnVMOw5unHGgFV6Bv1OCM/KAxWvTkbuQ9u6NP4Ql2yJmiI9WQ8NQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mng3O4eh;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03442606A31A;
	Wed,  2 Dec 2026 17:19:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03442606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mng3O4eh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ax
	iORFZGuNPz+AXD5ecPmpOPeHCFrrTCx0hnDZrFNl4=; b=mng3O4ehd9e0zwe/mm
	thiohxq6s37OYbWwEtxuXNUa3egJjxyDKzjfVWvftdtf3FmDhMvkrd8EZse6b4mu
	pOl4dfr3BDv3rdM2LRUKdYFhy/odF3X1FOUNqtUNI6s0x1/IkRTBwVvrS6MatY3k
	7XK3RJdrKwplFDM4w01QiMg7Y=
Received: from Ubuntu26.04LTS (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wCnhBDjUhBrjnKcLw--.61858S2;
	Thu, 03 Dec 2026 01:18:28 +0800 (CST)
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
Subject: [PATCH v9 0/3] media: imx: staging cleanup
Date: Thu,  3 Dec 2026 01:18:24 +0800
Message-ID: <20261202171827.867089-1-shijiaqi_develop@163.com>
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
X-CM-TRANSID:_____wCnhBDjUhBrjnKcLw--.61858S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KFWfWryUGr4UXFW5Zry5Jwb_yoW8uryDpF
	WrK3sIy348JFsxurnrJ3W2yF98Z3WfCa97K3srX34rWFyrZasrXr18ta40yr9xJryfA3y3
	ZF15WrW7WF4jyFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRbdbUUUUUU=
X-CM-SenderInfo: xvklyxpdtlsvxhyhz0rs6rljoofrz/xtbCzgSsAGsQUuRKqgAA3L

Changes in v9:
- Split the previous cleanup into three smaller patches as requested by
  Frank: control inheritance removal, format handling rework, and FIM
  removal.
- imx_media_capture_device_remove() removal is a consequence of dropping
  the per-video-device control handler, not a separate bug fix; the
  original error paths had no leak.

The result is identical to v8 apart from the commit split.

Validation:
- builds on media-committers next; applies cleanly with git am
- checkpatch.pl --strict is clean
- i.MX register-level and hardware DMA paths remain untested

Jiaqi Shi (3):
  media: imx: remove subdev control inheritance to capture video nodes
  media: imx: drop legacy capture format handling and validate formats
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

