Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798812082;
	b=DvHItWVmU9xTJ5dSBAtEiqp32j/WcxIxWKJQPlb8XfR7F+lADwZqxftA3qrk2aPI4jhu
	 vjAyKLquHJvLB4b8YoDIPqQfeVCEvtJoRnJ9Fjq80xyKkFUFSiB5gC5bbsWajFtMRp0fJ
	 sGgn2P/RunjouR387Qn7cjNDx3KzkmPLrzkpanhAw65fvhcI/4kk+Ku3ZZ2t2CVYQZoSm
	 KF5gh9poCWuLV21uqjwxjf9aZzEdkD/iFVY6VKmbyBWIjkscvFqDN8ykP4XAzMKVAXSFh
	 XT6xMikNekt7LYODSyLd/fKJJeaVK1OMMVnLVrLYuPWJM4eGHISSJVV0FM4gTlpVFIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qTbAFPWO8HqGNJ1XoVWdrUEIl9q0Pewh7IjA94ghf8U=;
	b=vDdX9eCA9D5+ciZCDHZu+1C8Zum4fKyVli/tFkBHbR9p0DyZ+yjW6/hl7XuAwOuAe7fg
	 fTLZw9mMrcB+7UDOgH6DicO7+WDu8nVXhbdQRZapMlgnFSYAb49w5cJzlJUwP70bhHoGA
	 /1Q8ugYXhnxK/yi1V8IcMb5JCr8+Uj1JvbNlkMDD5h1wCkHXyA8aQuc0lrgVGm97kFyfO
	 6p1mh++U4SVJUqQwgN+ruFDH20v+efbBNkoRda6yTPGvD2y9XNhe0mECpeiHv7NmW859P
	 1ei/OL6PKNWXXXyw6Et92c9O/xEm+B5keAe+3birgyGAQvlwKkx83Uhf5Dg4LsmBweg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rCR2zCcm;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52BAB606A683
	for <linux-staging@lists.linux.dev>; Fri,  1 Jan 2027 14:01:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52BAB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rCR2zCcm
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so5124840f8f.1
        for <linux-staging@lists.linux.dev>; Fri, 01 Jan 2027 06:01:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798812081; x=1799416881; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qTbAFPWO8HqGNJ1XoVWdrUEIl9q0Pewh7IjA94ghf8U=;
        b=rCR2zCcmkFtisSEpm4IptUUPqmc/sup3FXNEO8YJo0UoqsID8u2u/qil/LfrHfABhf
         q6bl5/naZCH5lyIuGJq58uuwdUa+xltP09OGZoscduaSVaCT/EgrrNKPvuAA8uOaTchH
         6TJKiGNxp9VnPIPSCC50EnuL6Cy9JOzj6rN5X2dc6vmOBuEFNelYCifvo2f63CmtEoW6
         z2QjUcXPE9LMX8o+uYSUtEcVI4BP0P9m4VZ9HJYw6dGLpnF5sAfs9+Kk8xoqSr+EHLAi
         7rBSjrr0Pse/AwOfSSXqOb/XJF3JnzLOrUSpquTcOsfEFZ1cYOrCeeHucAvnZ3lHlEoT
         X4pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798812081; x=1799416881;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qTbAFPWO8HqGNJ1XoVWdrUEIl9q0Pewh7IjA94ghf8U=;
        b=gL+48JDvqyux05e6EKxsa2iziUyPH9lXbxOVp5+WgjkJqXFSSgPkQ8OTLOvVnGyBGw
         VUqIyqrohrW43F1+6au6RE+eZc7reh9/t67po1Rk8fkCZln//hIrpq7AN0rqRxnzRt5D
         yX2YCGp994kXhMdFZ8aAyafC1bFQPt2hRfXYKr9i4XIGadWqYcj4dy5oT0lUd2psMOo/
         SckmEyQoqx6m+UOJWVzQ2Io2brapcaQl6H45NrYoT1ensu+4tFkJvVWgb187hIHLSHxj
         1Aky3wKPHgarmlhFhZaUVSHu6SDsG8ucWTH+zQRwKREHTAYKABl5EaQqI1HITk/UIlQo
         jFAw==
X-Forwarded-Encrypted: i=1; AL+hErFBZXIIVYOIqAk28BXGONZ0Qp01wZQWAD3F+5QPvwZ6lYNcnRkS64UcHXS0VmvjB2hPTkqLV9tz1SDl83Wt@lists.linux.dev
X-Gm-Message-State: AB4q+uGp36tAOalkxp71VQk9cCJIUPaFWCsrDGYh7XqKEFnF+Q8wKZ91
	+TQ09l/3rXWwdylTv7nHlPM4ht9wzJE6hvcQnfBpAx9mWNfInQyrQ8xb
X-Gm-Gg: AZFdTZdLRZaD0ri9/l2n5YLyZyWlLOa9PUn6Fw0AZfQnEol/+WfaZQX07JULcMyFfmG
	gqXmWtaW5QOG7RvpQTolaqhmBKTHzh37Shpfy6CgLt/1V4Tdcr4P2djqzEOwcgJFc1idUp0XZ2l
	mI18VziKDXB4O23zNdM8VjjqbcGsDGLtIvTKa5/jzGCMGAwT/MGVlPI8Q48RGhLQ0++7HnGt+p5
	WG8qTI6JGvxDCdvw0deU/KdTZ8jjtDzL2ObdAy9R9bV3TNFaU/s3KdeoHWjWT8mX0hcva4VrcBv
	ab0Miwla6ZfsmZCQpah8QyNN7fISLF3sx3JqoUC4Ze1oDawR8ZlpYQXeps8N8GIcQ9Uq/sbtGcz
	LYUNtOzHzKpv3j+oHTf5IbtboyENzWEcivJVWDf8EyvhVc2b9LlW05A5vqScyn6EYW9AyGEeFJ3
	Yj9uUrpoYoHSzWKlQvYQtNpUydjs6RRc3GEYurYaDPBhI0Pxjy8Vh8PtcnDPpLRil5RjN/yVMzb
	Li7IGhSeZVTJroBqdfkMUmOwCz5I9VBN0/2JNuUgPjDaO3eVjh77+vaekhul/7QNAIFL3fB2kdu
	C6I9PSFdXYgu87z3GfmxkYM1CXrW9Z4KYmAnTVXJE0ODA/M0EXQtnym1Ezuf7y8EfL+e1T2wBTB
	YsDuXdrt4Q6zXhmE4Vk4=
X-Received: by 2002:a05:6000:2404:b0:4f1:5768:141c with SMTP id ffacd0b85a97d-4f15768162dmr38881760f8f.25.1798812080635;
        Fri, 01 Jan 2027 06:01:20 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm83919046f8f.44.2027.01.01.06.01.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:01:20 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: doruk@0sec.ai
Cc: nicolas@ndufresne.ca,
	error27@gmail.com,
	linux-media@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-staging@lists.linux.dev,
	sancelot88@gmail.com
Subject: Re: [PATCH v2] media: meson: vdec: fix use-after-free of in-use frames in codec_vp9_rm_noshow_frame()
Date: Fri,  1 Jan 2027 15:01:01 +0100
Message-ID: <20270101140101.955-1-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20270101130328.939-1-sancelot88@gmail.com>
References: <20270101130328.939-1-sancelot88@gmail.com>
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

A correction to my previous mail. I wrote that with my local
show_existing_frame fix, on top of v2 and the change I suggested, all 600
pictures of the clip are bit-exact. That is not true in every run: I repeated
it more often since, and about 4 runs in 10 are not exact. A picture is lost,
and the next ones are wrong up to the next key frame. Sometimes decoding
stalls.

So far I only see this on that clip, which has 279 show_existing_frame. In most
of the bad runs I recorded, the firmware never reports the header that follows
a show_existing_frame. I suspect my own fix, which is not posted, but I have
not found the cause yet.

The results about your patch do not change: it stops the bad frees, and
freeing every unused hidden frame removes the stall I saw with v2 in Kodi.

This text was written with an AI assistant (Claude Code).

Stéphane
