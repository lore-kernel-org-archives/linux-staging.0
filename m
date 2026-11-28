Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795904958;
	b=nOyLevqcbSL8DPEALucPr93Adk94g9zZgiS9NfAAwenLJbDs556LzinSR9Xo7PUhm/O/
	 TIONal3Yor889uW9ZpM2DP/3Y/aCnjmDcx8GTkIJjvTnSx7MOYapHyMUF06PTEb89mwXe
	 Me2T/FuhHhLfvLk8EAtNU71faWoI1E65d9VfqYs1XjuPJs4fZJwm8fP5mgEb8pR03kgEZ
	 hvrbul77zjV8hXtplsD3cXwXmtbg2Goz987Gx2tscLTnsqgw02TAtlccy9meSIdVQ6fCi
	 kM1ivEbqT+mMfw8oGadhs6vBh0cGRwOw9aTkGQctPgKBo2ActVLWNwpbBsoT8GZMbew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795904958;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=71nOhDxBTJWA84fDK68OabtNf7TOhbg6Sy53mdk5UCk=;
	b=3cJnufbOu6M2x3gnL6PUiZhfcMKp6aoF6i7q6yjwHj6Z80IIkCzab/daOKQLwOclZlJv
	 ulye5Xc6G8CofNxie3vz9x6zY798vhrj5Iy01ua4rdA1GrqTtgIbmjUNpDdBwCntgiQia
	 8FGWun9HzchzbWf0f+PdGMv+MmZNEfGEpdWHMHzzgklrUeMlsjVziJeHyxOk113ZtAuwd
	 +exHvD+oNTbKP2XX+HO9i2QM3sM502q2NBqlGfKGygRV238FGPIaliWdEkO7Lsu/Ngn8L
	 Kuetl9jGE6ZILL6B1OVNIVjq22cRl2DCMyx8IjVnMAAfeBNbhRttWryJTxG0y/1CxJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9Wq35a6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5892A606A323;
	Sat, 28 Nov 2026 22:29:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9Wq35a6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795904958;
	b=rmK7nv1ogw7ye+3reY2syNK6rNaHKWON//kNIfmqpJnnyJ6Z38796WSQqi3X8Qdfk+Dk
	 nq2m3vB4I2VybGAiNklhRAXMYAGWrc9T6DaLgFJ8TCYi0aJA27PThJPkJsVce+LMq5phY
	 KMy4oXFLMiU+AMtgvpitXBV5q5DTUwtAv7jyeQ9RA1dJE150o5J/vyq0kzGiqJ7Lj1YIM
	 1e8On/c9okodjY9XwVzZudYdWEQgldemtf8HgXKkERdb1uZcpf0Rv+f386ATVTPdbABxC
	 01XxeWG5bakIdHPHi0fUbkIOfL7IFs/Piprv6dlOtgcZ/CadgpN2iWfezIEirxw1o1A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795904958;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=71nOhDxBTJWA84fDK68OabtNf7TOhbg6Sy53mdk5UCk=;
	b=kphhJs8fP7vfjs7pXFXDaO1ucgB252QXVqj/JhIgRnoIA8H3QFSMc/r3UVzRsf1y7Tgx
	 AFYmRTDxSW//FxoyZOUCLJvBNy7qd8pVSBaLP377NWksch48TSYKglSzfCAQ9DuXKkPs3
	 7E25lnjaWR8GoJwHsfZg+EzUNKynW1Bj/1X5EKcFEQPv58jK1RQlOFBYkSZhfAmYw3W35
	 las/22scpN3mZw3AsvW8lYzCAoUTP7JmfkeTe8fAkdGIKgBnW/GmnqPMEIqLg8cjhRzub
	 78jYZssIEVpw7CE4oZD8dOPeZF8TFF+24ZJNndouO+gR6Kp032rJNhfvXnruL4+dEJA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AC6901F00893;
	Sat, 28 Nov 2026 22:29:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795904958;
	bh=71nOhDxBTJWA84fDK68OabtNf7TOhbg6Sy53mdk5UCk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=B9Wq35a6f2Su4t+fBm3jyyutviEAHlGWCJiqW+I2oz6H5Agx4f97O0OmV+qD44Cz3
	 eh9j7NNCQwgEFsy44FNFobzU/Gd2+nOEJAG8yfmy1Ue9hiTOHeabh5RAhG+kHe3WbU
	 WT3mnGZBNitDw753hcb3PRYINtljdVjT9uFIGRE0y/nsLkkyHlIJz6ZUK7g+0Aij9S
	 +fhAmtpAIg9C1/jxHgoY9uucYVAwr0eyT5C4yzOfL9NQTbFpceZrd1MLadtIsG5W+W
	 i/k3WMKIROZnEoU4M+c3tE3em/WP7/ZlhkFVYk+MWJ3/a0uUlgR4bw/HireVH/3q0y
	 rhAai0SUxzI1g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3DC2F4E283;
	Sat, 28 Nov 2026 22:29:17 +0000 (UTC)
From: TAKANO Mitsuhiro via B4 Relay <devnull+takano32.gmail.com@kernel.org>
Date: Sat, 28 Nov 2026 22:29:16 +0000
Subject: [PATCH] staging: greybus: audio: bound sscanf() string widths to
 NAME_SIZE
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
Message-Id: <20261128-b4-greybus-audio-sscanf-bounds-v1-1-0477ec86d253@gmail.com>
X-B4-Tracking: v=1; b=H4sIALxVC2sC/yXNQQ7CIBBA0as0s3YSwIZYr2JcMDCt4wIMI0bT9
 O5FXb7N/ysoV2GF87BC5ZeolNxhDwPEW8gLo6RucMZ5a90JacSl8oeaYmhJCqrGkGek0nJSPJr
 JRu/I+DRBjzwqz/L+DS7Xv7XRnePzW4Vt2wFoEzEfggAAAA==
X-Change-ID: 20261128-b4-greybus-audio-sscanf-bounds-3091c62b06d9
To: Vaibhav Agarwal <vaibhav.sr@gmail.com>, 
 Mark Greer <mgreer@animalcreek.com>, Johan Hovold <johan@kernel.org>, 
 Alex Elder <elder@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev, 
 linux-kernel@vger.kernel.org, TAKANO Mitsuhiro <takano32@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795904956; l=2497;
 i=takano32@gmail.com; s=20261128; h=from:subject:message-id;
 bh=UE1qlvJ8vmZLZWZtK6/Tihftr/TSTad5WktIBiNaJvs=;
 b=SmQYAizJweC5IfED0iPm9qY5OmVGhwjdkJd4UO1O5zOBctj4uAMt9Z69wRyMTZljtyheNk+gK
 rRkw5SN5fgNC0eJaMgVRqas3SRdAdnMr/buQg4GIcRgJjOQTy8X5Opd
X-Developer-Key: i=takano32@gmail.com; a=ed25519;
 pk=TRagOzwhUH617+mf3t6zOBDec87yxkHafrF76srBcI8=
X-Endpoint-Received: by B4 Relay for takano32@gmail.com/20261128 with
 auth_id=1682
X-Original-From: TAKANO Mitsuhiro <takano32@gmail.com>
Reply-To: takano32@gmail.com
Content-Transfer-Encoding: 7bit

From: TAKANO Mitsuhiro <takano32@gmail.com>

In gbaudio_module_update() and find_gb_module(), sscanf() reads strings
using unbounded "%s" specifiers into stack buffers of size NAME_SIZE (32).
If the input string contains a token of 32 bytes or longer, sscanf()
overflows the stack buffer.

Limit the string conversion widths to 31 characters so they always fit
within NAME_SIZE including the terminating NUL byte.

Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
Verification: compile-tested on x86_64 with CONFIG_GREYBUS_AUDIO=m
(drivers/staging/greybus/audio_codec.o with W=1, 0 warnings;
drivers/staging/greybus/audio_topology.o default build, 0 warnings) and
checked with scripts/checkpatch.pl --strict. Checked against linux-next
(next-20261127) and lore.kernel.org for duplicates. Not runtime-tested on
Greybus hardware.

The change and the changelog text were produced with an AI coding
assistant (Gemini) working from the tree; I reviewed the diff and the
reasoning, and I am responsible for the submission.
---
 drivers/staging/greybus/audio_codec.c    | 2 +-
 drivers/staging/greybus/audio_topology.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/greybus/audio_codec.c b/drivers/staging/greybus/audio_codec.c
index 9a4f6bca8..2b3d834bb 100644
--- a/drivers/staging/greybus/audio_codec.c
+++ b/drivers/staging/greybus/audio_codec.c
@@ -311,7 +311,7 @@ int gbaudio_module_update(struct gbaudio_codec_info *codec,
 	}
 
 	/* parse dai_id from AIF widget's stream_name */
-	if (sscanf(w->sname, "%s %d %s", intf_name, &dai_id, dir) != 3) {
+	if (sscanf(w->sname, "%31s %d %31s", intf_name, &dai_id, dir) != 3) {
 		dev_err(codec->dev, "Error while parsing dai_id for %s\n", w->name);
 		return -EINVAL;
 	}
diff --git a/drivers/staging/greybus/audio_topology.c b/drivers/staging/greybus/audio_topology.c
index 82d6339b2..a69e5e348 100644
--- a/drivers/staging/greybus/audio_topology.c
+++ b/drivers/staging/greybus/audio_topology.c
@@ -28,7 +28,7 @@ static struct gbaudio_module_info *find_gb_module(struct gbaudio_codec_info *cod
 	if (!name)
 		return NULL;
 
-	if (sscanf(name, "%s %d", begin, &dev_id) != 2)
+	if (sscanf(name, "%31s %d", begin, &dev_id) != 2)
 		return NULL;
 
 	dev_dbg(codec->dev, "%s:Find module#%d\n", __func__, dev_id);

---
base-commit: f93eb7cfc4bfa5d46340f360873726e3e77f2365
change-id: 20261128-b4-greybus-audio-sscanf-bounds-3091c62b06d9

Best regards,
--  
TAKANO Mitsuhiro <takano32@gmail.com>


