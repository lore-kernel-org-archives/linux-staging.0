Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796228405;
	b=5e1HO4qot+aLoVkiZ5XwOTvKAUeI0u0xngooob1FUc+oPai4lk2DqzWLZE96dS4efvsO
	 MRL9j1lO1Ff94GUsKU7qch/M4K4iBG5vUbNudJTCN3My2kMxZMztLRofURgEe53SUnikS
	 5pm8ZZDFnpW6NGWBl9oVBTz27ohMQzytx6hLA2fVyGNfIYuqQAz40j8yrSTxtJbplLQOS
	 JfIU/RjV6dWBbhc99Ehnav0FFstBLh7FrlEQFJpcJH716TKUJC0GjHDgKcQiirbVSStH2
	 hLCXJoheVLuxnKmIkCkcqn6L5d/P8c3T7l2BXn64NEB8x3L0u15nDy0K+tDIHuHf1Zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=28KtaGP1IjRR8Rne2i6U0KZE2g5i4q/ny5CGVL88Mt8=;
	b=gUj2HmyhaDyrfoVteTrmG0VHsSE5CYzJa1Fzf1sGCXTr2II7xy++0K+CCzPtrRLU+HtY
	 3Dc1M0rHxzOAVmj6n7TJSOO+yKVyRKI2W7dJYxMoRmQv303sa9mh3oCz/rHZclWz97I3J
	 Xgsl2WsTwB+8hy263GmihG8P1T/lUD9OUQ1kPfOxWKhQpL+ZkdQk7ArSeYeWFzD4H2zUO
	 qnHwpAJcm8jDgRj1ZwjjjlX5wfx3FK6DQzgG2m/hfSMD7DuhTvfJBRGPBk5sCZkz1efHn
	 kJPrx0HtLfHtUv7a461LdIdocdR45hKSAZxB4KRmoviMDLoMDZ/1H+QZkUdmF+UotaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zCnZo06B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6535D606A322
	for <linux-staging@lists.linux.dev>; Wed,  2 Dec 2026 16:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6535D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zCnZo06B
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-843cf077f10so17945895a34.1
        for <linux-staging@lists.linux.dev>; Wed, 02 Dec 2026 08:20:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796228404; cv=none;
        d=google.com; s=arc-20260327;
        b=V/XbUlHc/IeSIylXV3Q59FZWATphf2xMgkJXFO6+gyAAbeEd6tqyc/CzJKehl0He83
         ki2StaQHdQqOMJrhnZg6BlBBD6mt4/sNiPmvzV4oK7K0x2Mi9rLN85AQtgIU8RYIG1/Y
         /Zvt3SoxF9mbCOitLwK6vzyuLIX9uX2AHL72Ep25uFalh7OPoDNCSsZdx+6rtKiChg05
         rQdRR9qKgqWs9Br++OmczLYDxR83pEesAgo19ICfAtQOhgBKATAjgc/vbG+c6J8wv/xl
         v05fBhS2JCl7aYIlrjkh9eFsr+ukIFu3y0Z4Yu4b9HcRhUTz9Wma9vTkep3TYBjltmsJ
         dZDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=28KtaGP1IjRR8Rne2i6U0KZE2g5i4q/ny5CGVL88Mt8=;
        fh=nyv/1SuNCBeXZPMtwrqbGTQpO49eCj04I9dDM9DURCY=;
        b=NbEVYwzRD75JE0q9cEYDGP01mKX0kTmbY3vwh9j2HESTGB0y0I7aXNcYows42TMcYk
         jeWwg1R381u5NMflR/lgIqkVjGSfo5YzunjnrivCTW1Mvd7yF9m1GkgjT69zc16qhvPv
         d3dBaLGSEakSSjbYCug64QY3alsOl62y2h8wplo3/fL650jF68PjTG+DIjSyzay1PTC2
         QeNSAeQiNH4Zjpys9gOfYDFLBWafEl4DQD3ScgETCq4ghZpj4PO6AAsV91HFi9sZmMXZ
         KRolDXVHY/JznEVqcPswtWsGubALQ/kZSog1FcX9BUdm51TeyEceBOYnGpOF/cMwTFmg
         fEAw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796228404; x=1796833204; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=28KtaGP1IjRR8Rne2i6U0KZE2g5i4q/ny5CGVL88Mt8=;
        b=zCnZo06B2FN1UMGIgNtkz8cHXRA3rjQMJTsqTFpVu+mXiSDNQgNN+FTsAV/JO1Kn9+
         uIj6DIUyk0u6MQENwy9bY9sCshkjYZqpvPw9gwU+zIyXYeuk3wHeaxflG3v9/tGYy1Q9
         kM0RgymjvHV7BdlScf3jmHkP3j7Ia51v0ROe3tjWvG0DrkRA7WPQ+yqwbKS6THtOgmeD
         7z4NbWz2ACUSyLj+kzIHzfrhdd7sIeAApM2uLG96/qTeKFSKIsx7AhGVb2N491B7+WTb
         RYhnhva+yEqzqqQQoi4I0Yeocxp2pBM+eZ2A53k1XXZ3x0wIezg/kndr1m3ZY5WEJiZz
         s/HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228404; x=1796833204;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=28KtaGP1IjRR8Rne2i6U0KZE2g5i4q/ny5CGVL88Mt8=;
        b=HLCO1Eq8ZqiXec6MPpww9emZdntsbcUJ9eaxGB9uPAHvFtUv4wkGMQdrD4BVOhCkjb
         G1wCe2Hyo+gFkyVQlGc6/+8d7eHJ5kioMuaJMB/lXSZQNFUxaFSAKBk3f/RTDTgIWKsN
         lBPNq3RCKQDJ40WTseAlAUWilikygIAt/mezT6Ewhd8/KKgJmF/wpa8j3SCLQPqiofmR
         CMAnM3KE00qma/1qXzl0NsYA187XWbuguKpU8LHetaVJ8Nnn8UseE/ZuEYT9C01Dv/Mt
         JNKLZtEx26fk01o7aJZH4/W+D8BLvIqceGZkEzJHoPTtJDIjZl5tJgi1r425R8bQ/HXq
         WLxQ==
X-Forwarded-Encrypted: i=1; AL+hErEyOE5ZCbP+X+jWVVXXnuDjt9+QjaX7qHEQnnytRKF0NZoPZHlhqxwJwNd1kWr0RsOkOdBNFu4Ybja3BG3k@lists.linux.dev
X-Gm-Message-State: APuU4Z/VAWhSWQ9gVdMymzx0qYBqtYs3HmMorA9ImvDDwFpby560ecmS
	eXbQdnflI66VlDdDLgXs+FGcsq7jNHaEFwdMhyrjxAEIDwi1m5WXLk3IpHMB81F5AbBqTcvt6r6
	v85pePNhbU8RKX2QzS3zrLLUiR/OReRo=
X-Gm-Gg: AZFdTZej0imOEGYSpe0kpQaMTdM5s7dsdoxW7R8BsadM0JO4Fl3dltwcB3yIF9PnnbK
	GeID3TwcOJgFVGfwonAk9VfKgHEvwzMokCrd6mQmBq/1WDFsPTTpaVLv8RouIMKPjVYovydDvKD
	RqoodDXDzif5UJx9nxqsm6AAU4dxfma+3mPISTYmDlV6Na5A/C/avVpLZDxYepexnWQmnPFleMx
	fx0GT9uUkLvatJQ5rOqw8CNYFILPzUqd0g+1Ovaw+r7QfaVO+Rklyz9HzmEi+2iw5Z/vMmOiH58
	4WWyCwQQUP6nxlwDu0wkJpY9xFLi0rs1jbyIbJUxjCkxcDj3GcpAIJ2fqC5PeN4kzPOF98zwcqm
	fFlvrO/8FuYdnPeKPshpW0Ag3qjIcci8v6OrKkg==
X-Received: by 2002:a05:6830:6f0c:b0:863:acd7:a73b with SMTP id
 46e09a7af769-863acd7b22bmr13946420a34.22.1796228404384; Wed, 02 Dec 2026
 08:20:04 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202145543.121935-1-himanshu.bakshi478@gmail.com>
 <axAzp_ANsU0bbCqv@stanley.mountain> <CAGLmz9L4JCvb5chc2kyO2ZWRHQARYRZc7AnyL_mUzHMiw83zyg@mail.gmail.com>
 <axA5HMGKTQ-xIi7z@stanley.mountain> <CAGLmz9+zqiY61xpuft93RzkH23r74U7-QGYjkzR-3ZKZyMGeag@mail.gmail.com>
 <2026120205-visa-storeroom-eb7e@gregkh>
In-Reply-To: <2026120205-visa-storeroom-eb7e@gregkh>
From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
Date: Wed, 2 Dec 2026 21:49:53 +0530
X-Gm-Features: Aa3M54poZFuriNtmPJn2oSdE1JKii5a5GbCBjvA4DQtbMyXoNN5x8yNXOyg7EzQ
Message-ID: <CAGLmz9KbLABoJjQvTDvSW8MQqdGzXGHe8UUcjVMxnq8Twxhoog@mail.gmail.com>
Subject: Re: [PATCH v1] staging: sm750fb: add hardware-accelerated color
 imageblit support
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Dan Carpenter <error27@gmail.com>, sudip.mukherjee@gmail.com, 
	teddy.wang@siliconmotion.com, linux-fbdev@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Greg,

Understood. I will hold off on adding new hardware functionality until
I have access to the actual hardware to test it.

Thank you for the guidance.

Thanks and Regards,
Himanshu Bakshi
