Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825649;
	b=qYv6NFnflE9nRs/8e2ni884D6yCr6sDLZolJ2o1flJz22gEM31HZVIC36uWVVBcDhW10
	 0w7Xdy76tTcuW5hmPtfOw48lvDJbTMs1U4m9bD3Hxz3f6PKcoSBUvPHXnC7HnbWuIDQmV
	 UZSesLP83lwUno90HH73RWRLJV0Xjsy2HgbZsCFMycrc2cFYPm+RRJobAXgVUta3IKZfW
	 3Urph5Gj1kxivqQtGLBRrwQEnhvg+O1mOwA+rdxIG0eMSp3a7OptjDk7ZEefUrU75ieZK
	 IGBR2hyO8LFzYgRQBvf7BHtuKuXoy8QbqXka1a35E2ROTId6IwyrE6MCiLUUgaqNStQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tubK8ZqBQSKLenYmAvePjOLvod5n38SYLFKgeOyi/0k=;
	b=ls4KKVAllYviWwPk5qxjgnTQbqh99un3eDh14OGVtXX3R5+wB9LVlxW+UU/yBPftWlaw
	 Zgoe0pOE8toViOJGxmVvU2vm5jou8WdVAuLZIHftyu/MfBXbRJhT0yxqVj6KzD13S6yiH
	 oA+e//rv/ZKwxHHwq5okxsUUGGRndKiu15F0oSau9sU5NKsKNgKpCKKVuTg4PA3VM+9EF
	 kJhgxN+WC7OwxzIcWiqvRQB3j8eICs5rPPmP5bXxcIfQngCLyF7ndl9puTq7Stt4ejrjl
	 5pRN/sU80QI4uPUVN3jaO9cKIP+30Tp2QKsCPJ6YUgEiX4pToHvZ91Aodjg1JYjeDOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iz53HEOm;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53ED0606A684
	for <linux-staging@lists.linux.dev>; Fri,  1 Jan 2027 17:47:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53ED0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iz53HEOm
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so59296995e9.1
        for <linux-staging@lists.linux.dev>; Fri, 01 Jan 2027 09:47:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825648; x=1799430448; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tubK8ZqBQSKLenYmAvePjOLvod5n38SYLFKgeOyi/0k=;
        b=Iz53HEOmraLuiyX5k2S8+C1mu/wIUetP38rOT/EsCVWtrLBD0Pw8Oy467UN8V7dgh4
         f1gY1uvG/5KcZf47MCUxR4kEtFqm4VmEfqgUJtykWxpOsXaRKuD0BBME/SpQZUBktxUM
         jr5eIPvwicAuED5krs1zVqNT0VOxKrsZkllTQUdGpgNRiOzNFbXeAPDW83Tk58+dNO+T
         aGCrfVBRGsmOIOFp7QTJgTY9g5rl9ptYGamfmaXcKQIVK4/Dm+TFB2WI1OMsnuV/Qp5a
         myx4o1BOTTis7ELNDlGkwpph+If+a+KFINUU/DIZQxFIIn5O3LVsBVV4Eb5FJ7pzuo/E
         cA8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825648; x=1799430448;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tubK8ZqBQSKLenYmAvePjOLvod5n38SYLFKgeOyi/0k=;
        b=qihiZ3cULeE9zmOg9K/qURg3txeQUiqEi5LnxGFBEHQdTJrZRp61itmOtVFDVmzySf
         Ik/Nd8MuEFmMv1tPJ2/4J43z6LECLItjJ2Ti3ZR+t77MhE/C34fgVAP68qCT8UJzoRMJ
         UPq4BbTIXymz0ELAAnmHMpIyiR20qgkvpgRHEaSxat1oavJw0u3023CjqxeHQBXMHJmg
         NJWFEjFeFLs140OujpBzdHeuuNhAIUHHB9VLoERyYE6gKYG1/qMtP3S1fPjQCqvaq534
         vPHJUILuL+mCX4OJKfCtEYIp5z6Gc1TnPwFKUQngBEod00p7kIQUWwM903K96PDbBaix
         OB1w==
X-Forwarded-Encrypted: i=1; AL+hErFrJe/G3/FAiqxaJr+naAgmoHZeEtBBuRnBkhK/EA2JKXmMKq5LmFixMo9L0p6Bw8Ij7itqIAMjTjM8Wbcu@lists.linux.dev
X-Gm-Message-State: AB4q+uEohK86eGm5jSigGsCrgEln8SxLkX1lG4FaBpTk3EipmBI+kMW0
	oeutdPJ6LhBYxNb/bNISPlYTPVnrEkXfocdyWkCroqIQ9dFw+8p/Tib5
X-Gm-Gg: AZFdTZcaSBejRUvDiIIUHzD0SQELHoBZIvj7SIf6koO5887VjxSy9v19NqezyW7cj2n
	2b6xPmvKQQ3JbPSRh5lAUdvcggMycOlITtP+skiZ8J/4OUINtxhdeIESEWUwflz1zEdQK0Ux7j8
	qW2P5IEVOTOXzuS9bbycvUm5zf9OJBhd/NbKPIDBUiCoPalLd1hKwTCIv0N73P5SZs/izxuDcuR
	c7htw4CHTiNCf2u01Esi62Euz8bTiZTSgZlMFzHASasO3i056g4LzCm9pzNbL8kwOYhLcu6QEAR
	gc/jdBYxFEfQO4zPU/CznqODTwTfuldsN5uctffIzq+u787PDPiAbc0h5ZlXeMTeyniRg660kOT
	pjFdy9F4TCbVUtFnP1I3Ocs2COiY0eyICE0J55rMKaOns3K2oNnuqYdsqNojUMvLdEZRhHcghwL
	g5H+D2w1zc8h+VCTmdK6mzAVobUqPEe6jV3ukAG6SyCaTb0/Z/R9/5y3F9eE+zt+14njflwmFuB
	fRi4mRQ7DVwCHl9IDSI+Fr/fgRVYlZ4W1AMC78ht4HbG38p7tQehyw2jn8Goe9/nsrWuIloVGn5
	2P2JekdYf266k6BiUMOKP7l8EXzPO9koDjoTZRZkZykHbacuo+c39obEOuG3d828DCqRbx0Ihkz
	oVQ813YuqfHo51vM5G6wc
X-Received: by 2002:a05:600c:840f:b0:4bd:ca48:ad9c with SMTP id 5b1f17b1804b1-4bdcf85bademr530177785e9.1.1798825647467;
        Fri, 01 Jan 2027 09:47:27 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:27 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Cc: neil.armstrong@linaro.org,
	mchehab@kernel.org,
	gregkh@linuxfoundation.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	nicolas.dufresne@collabora.com,
	doruk@0sec.ai,
	linux.amoon@gmail.com,
	christianshewitt@gmail.com,
	linux-amlogic@lists.infradead.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	sancelot88@gmail.com
Subject: [PATCH 00/10] media: meson: vdec: vp9: fix hidden frames, stalls and lost pictures
Date: Fri,  1 Jan 2027 18:46:49 +0100
Message-ID: <20270101174659.883-1-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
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

Hi,

This series fixes VP9 decoding on an X96 Mini (Amlogic S905W, GXL). Streams
with hidden frames are decoded wrong, freeze the player, or stall the decoder.
Patches 1 and 3 are not only for VP9: patch 1 avoids a freeze of the whole
board, patch 3 a stall at the start of a video.

It applies on top of two patches that are already on the list:
- "vp9: fix NULL dereference of prev_frame"
  https://lore.kernel.org/linux-media/20261231162520.4873-1-sancelot88@gmail.com/
- Doruk Tan Ozturk's "fix use-after-free of in-use frames in
  codec_vp9_rm_noshow_frame()" v2. Patch 4 fixes the stall I reported with it.
  https://lore.kernel.org/linux-media/20260627063905.79363-1-doruk@0sec.ai/

Patch 10 works around the firmware, and also answers my mail of January 1st:
the lost pictures came right after show_existing_frame packets. I do not know
why the firmware misses the header that follows them.

Tests: I built the meson-vdec driver of f69035c81d74 with this series and the
two patches above for a 6.12.122 kernel, and ran it on the box. It was only
compiled, not run, on a mainline kernel. Decoded with ffmpeg and
*_v4l2m2m, every picture compared with the software decoder:

- VP9 720p, 600 pictures, 279 show_existing_frame: 14 runs of 14 bit-exact;
- VP9 1080p, VP9 with hidden frames, VP9 cut so that it starts without a key
  frame, H.264 1080p: bit-exact;
- H.264 then VP9: 12 times without a freeze. Without patch 1, the board froze
  both times that VP9 came right after H.264.

Without patch 10, the same fixes in my 6.12 driver, which has other local
patches, gave 5 wrong runs of 6 on the first clip.

Not tested: resolution changes inside a stream, 10-bit, other SoCs, and this
exact series in a player.

Known limits:
- a frame that was already output is not shown a second time: a clip made of
  repeated frames gives 200 pictures of 208;
- a show_existing_frame inside a larger packet still goes to the firmware;
- at the end of the stream, a pause of more than 50 ms while the decoder waits
  for a CAPTURE buffer is taken for the end.

The analysis, the patches and this text were made with an AI assistant
(Claude Code).

Stéphane

Stéphane ANCELOT (10):
  media: meson: vdec: do not clear the isolation of the HEVC core
  media: meson: vdec: vp9: do not deadlock when the buffers already fit
  media: meson: vdec: resume if the CAPTURE buffers already fit
  media: meson: vdec: vp9: give back every unused hidden frame
  media: meson: vdec: vp9: handle show_existing_frame
  media: meson: vdec: vp9: do not loop over the buffers in use
  media: meson: vdec: vp9: wait for a CAPTURE buffer
  media: meson: vdec: vp9: wait for a key frame
  media: meson: vdec: vp9: decode the last picture completely
  media: meson: vdec: vp9: show existing frames without the firmware

 drivers/staging/media/meson/vdec/codec_vp9.c  | 226 ++++++++++++++----
 drivers/staging/media/meson/vdec/esparser.c   |  40 +++-
 drivers/staging/media/meson/vdec/vdec.c       |  29 ++-
 drivers/staging/media/meson/vdec/vdec.h       |  10 +-
 drivers/staging/media/meson/vdec/vdec_1.c     |   7 +-
 .../staging/media/meson/vdec/vdec_helpers.c   |  41 +++-
 .../staging/media/meson/vdec/vdec_helpers.h   |  19 +-
 7 files changed, 307 insertions(+), 65 deletions(-)


base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
prerequisite-patch-id: 5a1177092667d9457e7941dba453af207a6d02e2
prerequisite-patch-id: f2293d2fe360dda8f22634971878b8f457579eea
-- 
2.43.0

