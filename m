Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756829;
	b=MGJZ4fp+C9KuNmXkBtR8xg7lIH9NE03XoKqf7o0FFP4fIijqmWchIkUMpJwpe88K7GsF
	 rbGCMoJix8nVsxFehxK58GgnB/sb61KgKgUVsZ1af4KMsVT1PBf8H7kDTDMNGvSIHEb8H
	 GZnHFJDiLwfgtVSNZ0Zgx5vZp7GTJ2i5bSxAwFRGD/w5nTIb+RgnbU+o8pcYrtFQcUQce
	 N95g+sVt8piNyXlCIj+LG2X09WFQiyXFEgLThNu7+VYSYXhidgi+nVA8YSIDSJ5ppvT1/
	 Eth26O+LgumkT2+f6zEr/zoNYhmHzLJpp+rYRGmsD71D/qFczwEIsCNL+cwuMOVoxGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0UamCacUWILtBmaTGkFJtQ4UXdbe74M4oXOMNyfg3UI=;
	b=Mduu58qSrvfUCk0LwolI+U5YmWqEzqvtFEo3TiZ2J89maRbhz4Knop3hsJAf8sBQ8sGt
	 OHtAus6jOzder7F49HPO73xtS7YzVj2bsdYp+JBzoF6G90EVVehQJbNNWTtna5ZGhBOqC
	 iBZlFIJfZAV+6Yz5DwGIn2NMC+pTOdF7r+aeFBquN2/4VHuwI103GhBlBZA8muGL8Io2M
	 sEbbd7VeMFN3SVH0cn6o6QDyaYHHMWNmlztIQLQNS4R7Dcr3VpWBc0wUYPhXe2kiCib0/
	 IA/a59DGxxmzqSwIHaIq4ZAn8l5rjJj1HLwda9vxD//FSPjHQBIKd3L4imuPltbMltg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kdzyz8XA;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 605B9606A336
	for <linux-staging@lists.linux.dev>; Tue,  8 Dec 2026 19:07:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 605B9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kdzyz8XA
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5198302d38so11517266b.0
        for <linux-staging@lists.linux.dev>; Tue, 08 Dec 2026 11:07:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756828; x=1797361628; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0UamCacUWILtBmaTGkFJtQ4UXdbe74M4oXOMNyfg3UI=;
        b=Kdzyz8XAPmIXA+bl4Kl2rTcTFc2NX/GfGhpbVsfnodohOQZG2PVZ/agZbLUOsf9F+1
         aof/KCCP/HRHTqrlxqud8/EG3nbiYL7lzM8xyNz81jvVHbEFtfaAjDW+Wz97dtdsdrvB
         BH7lOiZwgd26vL5/kAKY8chbOikOjRM6tUocs2A9QhoJgpUJ5GDFfSr6mNmSMR1kTQH0
         YyWvBq444VaLlqRiguOoBtiVv2/3GV+6uV/lekyHplN3EPF7X4/wxGtJJlDTqzJ+rpbf
         Z8fvV5bylFXOUriePpYB3I2dHEfHcEXvzXU439wHkjHuzGeK7vih1uPGDyWL28y1JQyn
         jtUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756828; x=1797361628;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0UamCacUWILtBmaTGkFJtQ4UXdbe74M4oXOMNyfg3UI=;
        b=hGIKqtR381ItFNvaDfHL+DzbMjManTJwWaOmM9EiliQ/lgX5EN0nycgVFbd+avfV8s
         OkUpm4Q1Qp9Sm95nfTnYy6Vy59mxQ6WHzAyeyMmyRTDe71nqqdKlQx/ypPivM2DC22iF
         MiHlro6afiJKo+HenFAS+/u9cxE/1h3nzBfEItni8okeQc5Ox4Uk/dsKA7XKNGJgAhZu
         yla2AuuWn/oPZuBP6hyqaBXPkwWgDjXbG4Ra1/ZMQYMPeEBKrVSXshy3xThBvir6iNMa
         OaORYcOQ+rSv4Xc01ZKDfqC27pJNR19cz/tsx9pi9eiLJAtcG963AwJ2oVXW+bosfOBy
         54hQ==
X-Forwarded-Encrypted: i=1; AL+hErEOum6k2P5Wo0c4fuBD6XgHjXIZAvXtPGjIEmUtu/IK6vlxkg/mqd/IGyq6AcGaU1pK84QRzVn1y9n9P96D@lists.linux.dev
X-Gm-Message-State: AB4q+uEG3AZn55ibKyU3gj5X4Vy/2bI+Pa8zLpsrLee+peeMPv6hN7dQ
	3ZfFRdyjx/6NL3VlqIASAGtkqkiAe4ClvhlspZ9MtRqv9g6TIc+UZYUa
X-Gm-Gg: AZFdTZdj+M/dGYHAHwIgY0Pi6JQ7ZrDk84Y1aC1dS0ri3r+tPtzqXkwEbtgIdQM3wfm
	1c1rw5/C7hpF4QTft063An9djpBOw56VteV9M/GF/5OgwB89q6KB6qx22zSi4rf2iYVl6WRKcoI
	C+6SFsnARNGaSWBFjHPf29tGgwlqr3RRaNJ12YJoP+34yyK0+SJxF+cqKKhE+amRg7y15XdK/64
	vWqCYZIerXtMqv2L7DNkz80NtV2q4QjXEeziBnZN1x3uafsVPHq173VwN16RHVfklpakv/PAqfr
	IWbvnx2a/rZA3ZYtdk55dgyRblq3wDajsMxkAtCoCM5fXBd9j4ZbKVdVoKtaN68pW6beJ1/cdhv
	5LRqwrAiAxw1k6OY65/H22A66n4ffYkTCP1ea7RetpLInxhbBU/cxAL1SprkATlQDdUCw7/D5q+
	fUseZuu7NupLpLbBwR31MEHmS/cWxMBHL1czS1WBXpxeb+LMMm8AmoeYDy0MHX8UT39j4JJn3cK
	PjUHcaaP3Se63/iEz941Y01NDuNlP2ZDfzgcasth+UFbNRrSyqconMNoAiOd8bByBVF56GDUyms
	3l+j6Gm8YjpiWbxFGko32/gtT3DjYtnfu+UFDwSqkQb3gUJuUUsmzOM3Fx8t6RALm0OlngVIXah
	K25AHhFR+SgwiFh8vrSoeFWA8BOtCpLs=
X-Received: by 2002:a17:907:d27:b0:c2e:2252:6ddb with SMTP id a640c23a62f3a-c559644a38fmr34982366b.10.1796756827626;
        Tue, 08 Dec 2026 11:07:07 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:06 -0800 (PST)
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
Subject: [PATCH v3 00/16] tegra-video: Convert to media-centric pipe
Date: Tue,  8 Dec 2026 21:06:29 +0200
Message-ID: <20261208190645.69219-1-clamor95@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A minimal set of changes required to convert video-centric pipe into
media-centric. I know that moving to /media should be last commit,
but it may be beneficial to keep this history in the /media subsystem,
instead of leaving it in staging.

All changes were tested on:

LG Optimus Vu (P895) Tegra30 device:
 - MT9M114 front sensor with complex topology and irregular pad mapping
 - IMX111 rear sensor which has simple pixel array and a single pad

ASUS Transformer TF701T Tegra114 device:
 - same MT9M114 front sensor
 - OV5693 rear sensor which has simple pixel array and a single pad

Nvidia Tegra Note 7 (P1988) Tegra114 device:
 - OV5693 rear sensor

They all work and produce images.

---
Changes in v2:

- added VIDEO_V4L2_SUBDEV_API selection
- fixed video device and tpg channels remaining if
  v4l2_device_register_subdev_nodes() fails
- restore vidioc_enum_input(), vidioc_g_input(), vidioc_s_input()
- dropping bitmap entirely was switched to using it to sync
  VI and CSI/VIP bridge formats
- tegra_channel_update_gangports() moved from
  tegra_channel_set_subdev_active_fmt() into tegra_channel_init()
- switch to defining v4l2_frmsize_stepwise as part of VI SoC
  instead of filling it via vi_fmt_align()
- restored and fixed tegra_get_format_by_fourcc() logic, it
  matched only first instance of pixelformat, though it may not be
  supported
- updated tegra_channel_enum_framesizes() to use v4l2_frmsize_stepwise
  from VI SoC
- upgraded __tegra_channel_try_format() to accept and fill
  tegra_video_format struct
- changed to tegra_channel_enum_format() dropped
- updated tegra_channel_link_validate() logic to use active format from
  tegra_vi_channel struct
- in tegra_v4l2_dev_notify() use parsing of media tree to get video
  device instead of blindly v4l2_get_subdev_hostdata() from subdev
- in tegra_channel_get_remote_csi_subdev() added tegra_csi_tpg_ops check
- updated tegra_csi_enum_bus_code() and tegra_vip_enum_bus_code() logic

Changes in v3:
- tegra_channel_update_gangports() moved after channel_host1x_syncpt_init()
- added a fallback to the first supported format in case if default fails
- fixed returning error and deffering if
  media_entity_remote_source_pad_unique() fails
- added check if tegra_vi_channel is available in CSI and VI
- added v4l2_subdev_init_finalize() and v4l2_subdev_cleanup() to VIP
  since now it has pad ops 
- adjusted commit titles
---

Jonas Schwöbel (1):
  media: tegra-video: vi: Match fourcc against channel format bitmap

Svyatoslav Ryhel (15):
  staging: media: tegra-video: Move driver to media/platform/nvidia
  media: tegra-video: vi: Drop controls consolidation into VI device
  media: tegra-video: vi: Expose all sub-devices in the pipeline
  media: tegra-video: vi: Drop subdevice passthrough ioctls
  media: tegra-video: vi: Build bitmap of formats compatible with
    CSI/VIP instead of source
  media: tegra-video: Expose SoC stepwise frame size limits
  media: tegra-video: vi: Fallback to first supported format in
    try_format
  media: tegra-video: vi: Report stepwise frame sizes instead of
    querying subdev
  media: tegra-video: vi: Configure capture format locally without
    subdev calls
  media: tegra-video: vi: Implement link_validate for video entity
  media: tegra-video: video: Resolve video device via media graph on
    notifications
  media: tegra-video: Remove remote source subdev helper
  media: tegra-video: csi: Scope pad and state ops to TPG mode
  media: tegra-video: csi: Add pad and media operations for own CSI
    channels
  media: tegra-video: vip: Add pad and media operations for VIP

 MAINTAINERS                                   |   2 +-
 drivers/media/platform/nvidia/Kconfig         |   2 +
 drivers/media/platform/nvidia/Makefile        |   1 +
 .../platform/nvidia}/tegra-video/Kconfig      |   1 +
 .../platform/nvidia}/tegra-video/Makefile     |   0
 .../platform/nvidia}/tegra-video/csi.c        | 309 +++++++---
 .../platform/nvidia}/tegra-video/csi.h        |   0
 .../platform/nvidia}/tegra-video/tegra20.c    |  10 +
 .../platform/nvidia}/tegra-video/tegra210.c   |  10 +
 .../platform/nvidia}/tegra-video/vi.c         | 562 ++++--------------
 .../platform/nvidia}/tegra-video/vi.h         |   4 +-
 .../platform/nvidia}/tegra-video/video.c      |  74 ++-
 .../platform/nvidia}/tegra-video/video.h      |   0
 .../platform/nvidia}/tegra-video/vip.c        | 106 +++-
 .../platform/nvidia}/tegra-video/vip.h        |   0
 drivers/staging/media/Kconfig                 |   2 -
 drivers/staging/media/Makefile                |   1 -
 drivers/staging/media/tegra-video/TODO        |   5 -
 18 files changed, 529 insertions(+), 560 deletions(-)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/Kconfig (94%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/Makefile (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/csi.c (75%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/csi.h (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/tegra20.c (99%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/tegra210.c (99%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vi.c (74%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vi.h (99%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/video.c (78%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/video.h (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vip.c (70%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vip.h (100%)
 delete mode 100644 drivers/staging/media/tegra-video/TODO

-- 
2.53.0

