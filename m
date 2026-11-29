Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795979429;
	b=5nI24zOyHt+lKRuvVkiDnvP3HS39WyJgx3ro2N9xjWRowfMeWaHIIiXUVocPqL5OgVGW
	 ivk8fHXkpA2vSP8zwO2EPk7DvOKbEyMNiNWhHr6+Yq/J+2re+n6b9uOgC1Ynwddmsb607
	 FP+yKypDRtLRpYtaqZvsPpmZyabJvqG8Q5VCL7XDfrqxy9Z5DfWJKOL+t9pYOoXRZVeLu
	 doFCIOmqFsJe0+vhZzCzLIQdN1LzTJndXRZ7HaxPRuG9WmlkWHF1B4ba3zf61FN1M6tDG
	 DwhnIWJipg+dR2a/8+MqZ+U9/+fpBbhuEbblrEa8oFJYKXpDqgCfAG2bYiihCoAmXfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795979429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=i/QTpHBcACr1lLL7ZFBCACG0iSlscA4OJecObLImnsY=;
	b=eaSYZ5/gqE/PAEpH7+1OewyX0wN/QwmXGWlnW9Tq81MjvosYpESF/qGfJAxRneJJs4+R
	 BRczlqsTHryyAS/zTQ2lWU1lJu6TVf1zzPajOF94ej+o6jvPETgfWn/cGW1HXjrGoPWhW
	 U137T7VtjAgPtykK0XUsQ3jVpAZpUmJZIlBzoFy+9D2pX/5mtmSlwmp/BvB2OoRM0nGOv
	 bRnkCEhvlw7NXm8I52/kq8k1f5fBz3eGJ6G5IU+htVxFHjvjFXWL5EDBvomJuUFOCVWP8
	 9CrmvoweRQ93WjNBBTs9gk95XWxkfrzhv4AfaAmO9B1Q5rfrbZSBNd4a4dW3z2tvLZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sEf21dLu;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44418606A325
	for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 19:10:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44418606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sEf21dLu
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-92116a3ef3cso114977656d6.0
        for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 11:10:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795979428; x=1796584228; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i/QTpHBcACr1lLL7ZFBCACG0iSlscA4OJecObLImnsY=;
        b=sEf21dLuNvp2MTXR+KzbdgL5M0EPf8PydYFyVdoVWuDVjElz0+jdz9isBH2/EQFK2s
         9THQK7KFts6kCyLmER7rZ72upd7uM5Oi1mgfcuN2+WqJ6YB4wuZ+klZAi94jGMurO6pR
         2paMMVvuqE2Pha7Ts4gU/AOM5An2LaqZEWnNxQCrYgRj05ZaQYtnGLAwr084A3I14SwL
         TF4BnUsPmHaCbQ1sU9BOXAPIQLzk8Fh4HA/Jp/72oFEZ02QY8WXnVAUkSOk1zu8GE9Cr
         tVwUNe/yiuPx3JsyNGW6f49D7HJlpKJ2W2qDoWMb9qPWccGu8pYQHjwE2MJtT4DFwi7J
         pFqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795979428; x=1796584228;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i/QTpHBcACr1lLL7ZFBCACG0iSlscA4OJecObLImnsY=;
        b=GtHYXxh9RCvdC78yO9BR4mZ1Frc1iD00kKtYxVnw1pvJE2wNKiwVZttEoUlhlPsg/m
         /pE8HXMinrxkIKjH89Q1kJYDB7CbHmVXWiUd+8LAS3W6N6ZB/ecPNz+2t9bm2yYzDxvi
         5uu0DMpXJBlA+puBqiAhG7rqjXxroH/nNOS5GPG9fnPnf3LgtH2810ZcJ7NG3I130d7/
         +MJSbeziK0PySekbguZikhKJRu2EpOIq6fn/ArlCLFBPgrDZ1GGiNcQKtaElMk2xctn/
         LYF8fbr+mwlTySy3RtBZkqW1BkRNpEHKChTwfMQWT85tKdrEeloGZBa9eqA1DH+4osbs
         /Bkw==
X-Forwarded-Encrypted: i=1; AL+hErGEz9qehIb7V7uAdGT67U9RccZjFwzDE8Wl8jdcAN+gFzCSP6NFM/Ew8o++X/iW6hprnzcTYCjign1XilvJ@lists.linux.dev
X-Gm-Message-State: APuU4Z8JALjYqx6zaiXhh798z4hQOyoiQgPEh6j1IaRa5PcMPjpS2sWF
	sRKjgOU54lDvn95EgQmH11hIAczgRR1gWH+b2EFP+1xjtfugeiOkJKmf
X-Gm-Gg: AZFdTZc7lkO1haBEanQT74l5G+IvUiNJwcA4r43+9NuS/HUdF0dFTqu5d4m/daxrmt5
	RrXxtC0Ygw7F/SmUkrNd/lL9Kj2FDMTIRdAaCVFX5mVjAtX9gFNZSS9YPsOsda+26QhO11JmCmU
	rg/oyVdKJNDUTqTBVJK3c/UDnLkiiB0fnEr4jimKU/hSB2iDL35Bezg2ngmyGyiWtx5SSo8OZhJ
	y+1G9dW5jJ9DbCZKTPjCc+eBgyOYmUaA4N7mn3l+i0Aj/Hc0DtHsfPej3FFXJrpwtFcFpd6e/Yg
	Oy4my5u5SfBda2nUZqVbMUPmJLcHV10tq2YwywQMtaH8s/jpnz/kFowwEizKzG5/f/MY0CpqX6n
	WIQ6mrH/ffVrV8Y52PHnoRVQWj2miKgrOCEevaEW5cpHl8Uh+tRs48vzP3UGMc6YaKg/VaKE2eQ
	hmrUktcjWUacfMVkI1wiFDlQwnZ2Cd3Cpi32q+/WAhAExZqAvL76RQDqLmk+IqT2MUSVuDcOHLP
	VW0A6UiQQ5BAeM0Hbu5Zjup5s4kKAgcVnPXty28EiO6aDuq9cNDiQI88piCms5KWP/vgZb6bmar
	oUGwwzXmwEE4Ofq4ygQUoH8AiqhbCZBjPPIgCCmHo1IXv2VrLYnqBO97atYYMM6zO/LwUvVwQF3
	o71nzIpvtCOn/l8mit+NOPgP7
X-Received: by 2002:a05:6214:29c8:b0:919:5896:e93b with SMTP id 6a1803df08f44-92134b3f322mr537670576d6.19.1795979428047;
        Sun, 29 Nov 2026 11:10:28 -0800 (PST)
Received: from runnervm3lb7s.ob0ekxp3bd2urlvam0p4gi5szb.bx.internal.cloudapp.net ([172.208.109.74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9213514d20esm275387766d6.23.2026.11.29.11.10.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:10:27 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Johan Hovold <johan@kernel.org>, Alex Elder <elder@kernel.org>,
 greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev,
 linux-kernel@vger.kernel.org, TAKANO Mitsuhiro <takano32@gmail.com>
Subject: Re: [PATCH] staging: greybus: loopback: change async field type from
 int to u32
Date: Sun, 29 Nov 2026 19:10:27 +0000
Message-Id: <179597942728.2146.8146570185363401376@gmail.com>
In-Reply-To:
 <20261128-b4-greybus-loopback-async-type-v1-1-62d4f672376b@gmail.com>
References:
 <20261128-b4-greybus-loopback-async-type-v1-1-62d4f672376b@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi Greg,

Sorry for the noise (and for the earlier HTML reply that bounced from the
lists). I missed that policy on AI-assisted patches in drivers/staging/,
and I am withdrawing both this patch and the greybus audio patch I sent
alongside it. I will keep AI-assisted changes out of drivers/staging/
going forward.

Mitsuhiro
