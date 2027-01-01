Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798808627;
	b=yRrOHZjquFiQoXqUlcsRDQhvwIXXf+Ul6vcxuYY4Eovj7CJf8ahgCxvvEPRxYPQtsVII
	 iTyQnKeUFFnD5qafEbgK5dIeZLIIqLPTuSgp6KWEVIeeAH3bDbLAeEqpNclRJRO4jIwWg
	 f2t7E1a9ZnSsQTFGBkgW0O5NgtLldBaeerh80h8nTxS0ZBUAPnH7xPWIxOgYb+lloMfPs
	 CXEa9/hSrU9BfUKNH4NrygzcrtGqxkDtI6Ah1O37/xU32rTh6jNhVK6oEGpLU1PcY8qX+
	 wDT8Id/AhKuprBeX0fIBQyZVk80VkPTXkwHnLE0qbsOBqdYlF8T3ksWLjXue8jZTtvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798808627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tL1eTDwP4HbjswkYR8vVbs4WleHfK+OZ0Km8VeMVV6o=;
	b=QlcvVplMrJIMBeqNv5wS2/vjaqPouxXlXY0kjwkSwcuoejP5g3rmnfZqrHyt35AHHAt8
	 AutbsOPvVSanN1RCB4TCpWUDU1ojKypRDJPKPCgjxn5M1QhntXfdDhwD4Sg8QdYJx3O47
	 Va014xP8dcd205uSbev4Fqn4BF3tCe64LQ2hDhrTEkUcFPoo8JdZpCO2AsTQVm50SntQ+
	 DBWtL4cJ/B+NLErGKW6eKldXzr2xhJZDv3i5aU9DHyFLy3aVj0GbRMrX9QHaoL8Fun0Qc
	 5IEu3iNgP+tOboQaiU04Mgh0wv64W7LjOYYB8GjZoI9WwMl5Tapog25GBCP1vrS1KEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w12xmCw9;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2FCA606A31F
	for <linux-staging@lists.linux.dev>; Fri,  1 Jan 2027 13:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2FCA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w12xmCw9
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so56067525e9.1
        for <linux-staging@lists.linux.dev>; Fri, 01 Jan 2027 05:03:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798808625; x=1799413425; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tL1eTDwP4HbjswkYR8vVbs4WleHfK+OZ0Km8VeMVV6o=;
        b=w12xmCw9OUwWX6J9VVVwVntdyqpiON+5JqnEtWnkOY8TPw+9GRj2c6ZSdaOqxAJgCp
         +7G5to6jOq6oz4xz1WJsyUDepHdghYaYGG6IYatrA3B7yKCNj3BFQpjn/72P8KITVyeQ
         1FpQ6QYjt0XYnvk/wI2rI9W+ZXLd2Ei8qlHqB2bxkk0ZB4/17Ru53ktCZMzIppQeFXk5
         XpvoOtOnoMUCzr4UATpY0zHvDSZWrDK9a0KWbBwLb6C5wp8P541hRz6+zlxQ9GO/jNl7
         wunCIpzgiDkPp7lVR6AzYZAYlkQrtKNMu3FpeZxQrRQ1gtonN1V2d62JyI7gKchtTdxg
         jhdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798808625; x=1799413425;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tL1eTDwP4HbjswkYR8vVbs4WleHfK+OZ0Km8VeMVV6o=;
        b=sP0jykMuiLlgzZB360lzx9v1iiEnZnzLynyPABKsFCQy3RrvwjQLok6mnDw939PPBS
         u+giOHIywTZ3GfgjjkVKlmj+Jrh4iqdP3e+05ZggQI2wWODufCdLxvioGGTdPp24hrvy
         0uBGG178PVqkEajZTdwxUP6hj8nQ3EnIVzPSkIpXR+PwriEEMuerCBIxmtUepO385XJ1
         04L3DzkcKowMDE94hhuKphFEh1vN69YFVAq69j5oK8Izh6kgSdU1OQz8rw5ItMiurNUm
         GQ46BK4asmQ5rKawul16s+EpTpAfCu3srR51Tp6X2oYMqrtAguuIyClBAM2KjCkeKOV7
         I8hQ==
X-Forwarded-Encrypted: i=1; AL+hErHyftE7Y5U0Zx9NgtN18Veu5QJ7mJRCrKUkCXdNnGT25tx6VHkxhnBCywS9/0JVIiKcXZGIryq73eXCrWTz@lists.linux.dev
X-Gm-Message-State: AB4q+uFoYyR6A8NL4FacuapXDgw9gCqugZa+nO45EmBaDKtYGelM5yeG
	V9rd1zYLCuJuNBILK58rjxJTZVzlrCFqKXbyTNxdofeLWhHY2l1hTBF4
X-Gm-Gg: AZFdTZfig7cI+tqVr/yICnYLN34dGxU0iWl629J/eaCzOzdoiZWbQFEktcuSnkD0eOM
	mNiz+5esHsj20qKkwzYYWSbGLtrs0roRWCqDe+OFtuf8shkU5lutnfbNG5glj/Cc0FbULP+rQj4
	lD02carWcCkSJyYCfusjHx6CnPmsQB7b2GAzxQbc0d7A0yMdUQLC3H2VlLHLR8wUIt2SexGrFPy
	+BkKbr+Icpw8mr1L/Do8at9qG3Tb1FoJvKRaMis0rqZCigUfaqy5oKqaILPS0y1hKXaRE1QRATs
	UQ3QTwuZCwEse/oIGgtGpcq+oq0U1g6GZCRWt8RxevNqyMq5hVrKPEzkTrOFiMCg7v4+HC+xBNf
	Deoogu0Nh6fgA5D+Gfs7nhIhNSspw4fL0OtuTeFsmgkunj5q2bUSaGk0aZT4+qWp03iTRMZR4vv
	jbfBBUKsghLYfzeAO9ImG60QUY439or4KspDknrKwT5gu4Jchzf7Aern/4Q8Af1G7Lfy0MWpplv
	S0ywbEYZ7NNmmZ2O37iOuyGzq/sKxhSGqSm4Kr/A+z2P8uQ1tGBA/MYjswDHIRet4osxhiD0xcg
	9jtir/DFNuoR9g/L3HlLLfQMvspr4xN05d4fb+ZKv3d8WtEpw0MMGkxSpLonIJrO2FtktbwlOMX
	JwzBxQROJD9c67JBT1xi5ncC/OchdlikuSX98gfMl
X-Received: by 2002:a05:600d:8492:b0:4bd:cccd:44f with SMTP id 5b1f17b1804b1-4bdcf8b8a7amr330914375e9.28.1798808624767;
        Fri, 01 Jan 2027 05:03:44 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm1306492205e9.8.2027.01.01.05.03.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:03:44 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: doruk@0sec.ai
Cc: nicolas@ndufresne.ca,
	error27@gmail.com,
	linux-media@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-staging@lists.linux.dev,
	sancelot88@gmail.com
Subject: Re: [PATCH v2] media: meson: vdec: fix use-after-free of in-use frames in codec_vp9_rm_noshow_frame()
Date: Fri,  1 Jan 2027 14:03:28 +0100
Message-ID: <20270101130328.939-1-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20260627063905.79363-1-doruk@0sec.ai>
References: <20260627063905.79363-1-doruk@0sec.ai>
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

Hi Doruk,

Nicolas asked for a test on hardware, so here is one, on an X96 Mini (Amlogic
S905W, GXL). The bug is real: I see the bad frees without the patch. v2 stops
them, but it can also stall the decoder, so I am not giving a Tested-by for v2
as is.

Setup: 6.12.122 with local meson-vdec patches (seek fixes, HEVC, and my fix
for the NULL prev_frame), not mainline. codec_vp9_rm_noshow_frame(),
codec_vp9_show_frame() and codec_vp9_sync_ref() were the same as in mainline.
I added a message where a hidden frame that is still in use is freed or kept.

Clip: 600 pictures at 720p, 279 hidden frames, libvpx-vp9 in two passes with
-auto-alt-ref 6. Decoded with ffmpeg and vp9_v4l2m2m:

  without the patch: 152 frames freed while in use, 812 "couldn't find VP9 ref"
  with v2:           no frame freed while in use, 0 "couldn't find VP9 ref"

The stall: in Kodi, which holds more CAPTURE buffers, v2 stops after less than
2 s on this clip with "No dst buffer available", and no vdec IRQ comes any more.
Without the patch it goes on. My reading: the function returns after
one free. When every hidden frame is still in use it now frees none, and that
buffer is never caught up later.

Freeing every hidden frame that is not in use fixed that here:

-	struct vp9_frame *tmp;
+	struct vp9_frame *tmp, *n;

-	list_for_each_entry(tmp, &vp9->ref_frames_list, list) {
+	list_for_each_entry_safe(tmp, n, &vp9->ref_frames_list, list) {

 		vp9->frames_num--;
-		return;
 	}

The clip then plays to its end in Kodi, without a missing reference.

Could you send a v3 along these lines? I can test it.

Two clips without show_existing_frame (one with 26 hidden frames) are
bit-exact with the software decoder in all three cases, 300 pictures of 300.

The clip above is still decoded wrong in all three cases, but that is a
separate bug: the driver only logs show_existing_frame = 1, and starts a
decode instead of showing the frame it already has. With a local fix for that
on top of v2 and the change above, all 600 pictures are bit-exact (9 before).

Two more problems are separate too, and I have local fixes for them: the
decoder never restarts after it ran out of CAPTURE buffers, and it decodes
from a non-key frame after quick seeks. With everything applied, a one hour
run in Kodi with seeks (166 plays, 33 of them VP9) had no crash, no "couldn't
find VP9 ref" and no "No dst buffer available". That run does not detect frozen
pictures. I plan to rebase these fixes on mainline and post
them, on top of your patch.

The tests, the analysis and this text were made with an AI assistant
(Claude Code).

Stéphane
