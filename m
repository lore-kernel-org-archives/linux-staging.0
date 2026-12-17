Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797514458;
	b=ECKkqO+hGqx4pseN5jYG/t0F5e5xWwN4GVCPLUV8sY0EPoHJKzX2tnDKgdbbVYv3Inbk
	 QQftRhK3C3Pv3nLTNHr6MZ4txzBNTXtyxCbkuBw520G66yNyljupO4HuyJHcg7+ipDO4F
	 9EfwTqIX0BUkfQS/4d9YxXI6vKT97bDB/fjEEvOqwDBwwfmvfaVMJjbxDPRMSCkpnHvbN
	 052dTQ9EDYvPT9xRltCEaDlpTQSF8SrPScdMycqAMk1AJC3PiL+z2y+hwnqyHcHgr962T
	 +/5ML3+v/xhqvgi8sWcHG998rsdB6FT+7xE4C4V0TaJ1rUAihsRbf6teFgjERdGf6ow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514458;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MPIW6xGlQQcHB23ORJqkigAR9gRIiNSNyXeGyU1hxPU=;
	b=nCX4waq55sBeti2krj6fA09qaEdeJ+wD4t85y7Zf+fs6Ttz/YHM84eQp7lUTZ2zQX5Xc
	 Y7XY0VRNUHKU4zAZBwefSUHbZ39kLsLXzCOzt3ya+a9DRtD4loIuBMDIk27M1V2Kw88Lx
	 SG/yTHZ1ZUo3r37jaWoz2inBpyE2VboNCny39P2V6bDJcIlOX7egIhIlJmizPvbUBrbKd
	 hEerGQ2SllR+UJSzIsQedTqEjcI//j2Uul/oAadBFII83wE/xCYfExEEjlNt82Ep77N/5
	 Hon7DaCRXSbFfVoXFoQVHqANRlLitszyzXo7fyxNISOjmmp0sfTG3THgdy7l4tXiY+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jqq6tMIm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08F4D606A31D;
	Thu, 17 Dec 2026 13:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jqq6tMIm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797514457;
	b=uSrHDke8bi51wMB+RwoaCAtr5e6t7xIkSAk9/9oGTTvVjULh23d69ZamXcHgty5ysuau
	 36ejcKBfpQCD653d8BveZ9mLAkJmWzYXoosmLf9XtPmKDTZMeQx4pWsPjnpfgxshmKnVN
	 qYACDT4ftKEVp88McNFG4z9JHsEhGKlDQfhWJ0wFNnnCHm4MFED8p6cuZTLdm04HgXzkd
	 JIaS7oTU4xxsGX45mhsOowpvQjfZpoJ3oWIksrQGbwLmkPhj7Ioyu5qJVWFss+d24vENt
	 CyGV3+UA5Js7x2lghmtJqGDmCFGrrcCAKZut5Xk0li+Qrs1U8/j4roszRV5E0bu+ekw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514457;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MPIW6xGlQQcHB23ORJqkigAR9gRIiNSNyXeGyU1hxPU=;
	b=wSG50vNxt9QEc8vZPvd4ycod9Ptav6jKZXxJ150hGPra1OL8eXUeSnapB8sDUSWW5DcE
	 wLjgGi/gBbc9+FACp8uDv/d71clxpnJMnoa18Hqir4h7Ekc/qZwo1O8jVpKsj8gtuuTQx
	 YRky/PM3sM3PAmE/jUV9EwMraJEpbfhRdbrWWVFAFMQpfWd2DL/G/XQSP2WeNThocHKNq
	 VJOtiOufgLU2l07Mc4rBSjlBTtprLHL89oJDnFRwLaJIcZTbJGTsGw9govCkzfqwm7x4c
	 Qbm/jTJNzoFBW9lAmNaPCN7IJL0bjejH9282rlY0ZRrn2hTrXM6xt/1Ymj2ERreJBNQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0DC8F1F00936;
	Thu, 17 Dec 2026 13:34:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514457;
	bh=MPIW6xGlQQcHB23ORJqkigAR9gRIiNSNyXeGyU1hxPU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Jqq6tMImYShiwshHeeqdfjAMGCU9TcZqVX0F7/D2VaArzK0kLyGoCG/x1sxjTNjRx
	 siS6rq8p0/eHglms1as0AhoGWV4KR2GQ1XAXKbG/F0+lNVcAqgh0s8j9B1bDKQ8MKW
	 N4aOrJD1FfVoWipPqeaEigKVyOLYfP9Mi1lX66I8mdSZVEzU/vxMj5AOWFKks3LAiB
	 vQSV91ecV60mXUZwWQO7fiCOGr9DzQHXV6rvEJ2bs/icz+AOSX+BukIaQ2SAQQXEK5
	 gjGwNCJdx9Y0/Mo0ZIBLKhUAVQccYbYYRFVDmmqSTCbsxnTtUBzss9T6Urz0621wFG
	 b8Zoh2xeeyirQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8418D54CA5;
	Thu, 17 Dec 2026 13:34:16 +0000 (UTC)
From: =?utf-8?q?Jessica_H=C3=B6ck_via_B4_Relay?= <devnull+thedirtypanda001.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 14:33:57 +0100
Subject: [PATCH] media: av7110: rename enum av7110_osd_palette_type values
 to UPPER_SNAKE_CASE
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-kernel-fix-av7110-osd-palette-enum-v1-1-2d84a92cbbd8@gmail.com>
X-B4-Tracking: v=1; b=H4sIAMTkI2sC/yXNwQrCMBCE4Vcpe3ahm0Mqvop4WJupRmtasmkRS
 t/dqMcPhn82MuQIo1OzUcYaLU6pQg4N9XdNN3AM1eRa58VJx0/khJGH+GZdO5GWJws864hSwEj
 Li0XhHQY5BvVUQ3NGnf9Ozpe/bbk+0Jdvmfb9A77XSt6GAAAA
X-Change-ID: 20261217-kernel-fix-av7110-osd-palette-enum-1ae62ef18da6
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-media@vger.kernel.org, linux-staging@lists.linux.dev, 
 =?utf-8?q?Jessica_H=C3=B6ck?= <thedirtypanda001@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797514454; l=2421;
 i=thedirtypanda001@gmail.com; h=from:subject:message-id;
 bh=M049MlOzVX3Z3XwmM5+80fZpOFWySzqPYTuNTkGOlzE=;
 b=befOC4e0N+iD3Lq9E8B60iW8AkHaQuD/QWaMVdrxFkYi26eij8tdTZrs+fSSy5uL95Vd3KD40
 acgIKdgTtlCDbWiI9LSANHldl1vUeMDuXpkYxPnqlWx0F7Y1UDSuTcZ
X-Developer-Key: i=thedirtypanda001@gmail.com; a=ed25519;
 pk=r3RWSQDcZ1ZPSZzOZaryoWMxxfJPBDViV6zfaRNeO6Q=
X-Endpoint-Received: by B4 Relay for thedirtypanda001@gmail.com/default
 with auth_id=1840
X-Original-From: =?utf-8?q?Jessica_H=C3=B6ck?= <thedirtypanda001@gmail.com>
Reply-To: thedirtypanda001@gmail.com
Content-Transfer-Encoding: 8bit

From: Jessica Höck <thedirtypanda001@gmail.com>

Rename the values of enum av7110_osd_palette_type (NoPalet, Pal1Bit,
Pal2Bit, Pal4Bit, Pal8Bit) to AV7110_OSD_PAL_* to follow the kernel
coding style and avoid CamelCase warnings reported by checkpatch.pl.

Signed-off-by: Jessica Höck <thedirtypanda001@gmail.com>
---
 drivers/staging/media/av7110/av7110_hw.c | 11 ++++++++---
 drivers/staging/media/av7110/av7110_hw.h | 10 +++++-----
 2 files changed, 13 insertions(+), 8 deletions(-)

diff --git a/drivers/staging/media/av7110/av7110_hw.c b/drivers/staging/media/av7110/av7110_hw.c
index b0bd7666d48b..af308fe2fe41 100644
--- a/drivers/staging/media/av7110/av7110_hw.c
+++ b/drivers/staging/media/av7110/av7110_hw.c
@@ -769,9 +769,14 @@ static inline int CreateOSDWindow(struct av7110 *av7110, u8 windownr,
 			     windownr, disptype, width, height);
 }
 
-static enum av7110_osd_palette_type bpp2pal[8] = {
-	Pal1Bit, Pal2Bit, 0, Pal4Bit, 0, 0, 0, Pal8Bit
-};
+static enum av7110_osd_palette_type bpp2pal[8] = { AV7110_OSD_PAL_1BIT,
+						   AV7110_OSD_PAL_2BIT,
+						   0,
+						   AV7110_OSD_PAL_4BIT,
+						   0,
+						   0,
+						   0,
+						   AV7110_OSD_PAL_8BIT };
 
 static osd_raw_window_t bpp2bit[8] = {
 	OSD_BITMAP1, OSD_BITMAP2, 0, OSD_BITMAP4, 0, 0, 0, OSD_BITMAP8
diff --git a/drivers/staging/media/av7110/av7110_hw.h b/drivers/staging/media/av7110/av7110_hw.h
index 3afe474da871..808a2125f3b8 100644
--- a/drivers/staging/media/av7110/av7110_hw.h
+++ b/drivers/staging/media/av7110/av7110_hw.h
@@ -30,11 +30,11 @@ enum av7110_type_rec_play_format {
 };
 
 enum av7110_osd_palette_type {
-	NoPalet =  0,	   /* No palette */
-	Pal1Bit =  2,	   /* 2 colors for 1 Bit Palette    */
-	Pal2Bit =  4,	   /* 4 colors for 2 bit palette    */
-	Pal4Bit =  16,	   /* 16 colors for 4 bit palette   */
-	Pal8Bit =  256	   /* 256 colors for 16 bit palette */
+	AV7110_OSD_PAL_NONE =  0,	   /* No palette */
+	AV7110_OSD_PAL_1BIT =  2,	   /* 2 colors for 1 Bit Palette    */
+	AV7110_OSD_PAL_2BIT =  4,	   /* 4 colors for 2 bit palette    */
+	AV7110_OSD_PAL_4BIT =  16,	   /* 16 colors for 4 bit palette   */
+	AV7110_OSD_PAL_8BIT =  256	   /* 256 colors for 16 bit palette */
 };
 
 /* switch defines */

---
base-commit: 75ac49dbd67ae4054bc6e9ec7174b1fa9f0372b2
change-id: 20261217-kernel-fix-av7110-osd-palette-enum-1ae62ef18da6

Best regards,
--  
Jessica Höck <thedirtypanda001@gmail.com>


