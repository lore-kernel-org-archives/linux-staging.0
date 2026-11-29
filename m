Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795934391;
	b=ib/8JUho5TH4nGe9wNv8Wvp1vxPq34WgLAXtskt2GiDVKa+X4ogZ8hbn93ggQ6r+3xtY
	 DkW3/Qv+h7jOiFRDjD9lP7w9hH8QMsya93+R1OmfpCSX1ShIF2qt2xpI4yiJJJK5UV3gZ
	 ayjdMiNRfnvwwM12y0RMgHvdgP5uOr4y1czEHu9V+j2THAICns8kMWqjZf0KeNFLkUqGd
	 OEc/avDWRqlIrj06ruhDTQ/J793rKrgwOmoGV8grmQF6m0mg0HilY4lOt00wFaHc9UG/u
	 cFGnE9U/siLYSr+04lKZV4knM/SB+DkCJgYSc6yZyTj49PikcSMqsItoY2Dy0CptdPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795934391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wPPlATwLj9qFxxPTr2592Ij1tryUz3gNfSOejGTb1j0=;
	b=z2MuK3JuOXLTiAbdtuCT/heSWL4fic4sNqRHR8Lf/qaLUYmu4GwPW3oQ/pjjmfS7AKfO
	 5hp2YVbc55fXAYQbdJ4ww+2zQtmSxWIBzXonZHKcjMYo3SfNn5eqre7ZN46ebz6er0nyU
	 SxJKyOIGmRa8u/h4JfSl1hM379tnsTedUM9sbyaftieS5u+tPxiJuWMkTTqrjDYmcQ16S
	 XFY5KdxhtJFzdP+KofNNMg2d1AykYl6pT1E1crK2V4g32okoQMTLpOaHcfa8U7ZIT4y2R
	 fYlDBl0UUZjCNQk9EvsL4i9cYXXX7SjH8E4ERPc8OZr8d8r6d/uXnOxH5QKMiGCIvIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lp9RxeLK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 584AE606A325
	for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 06:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 584AE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lp9RxeLK
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-702dedeb70dso5398728eaf.1
        for <linux-staging@lists.linux.dev>; Sat, 28 Nov 2026 22:39:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795934390; cv=none;
        d=google.com; s=arc-20260327;
        b=X7y0p7azjjeXcV9tp0DNuf371FgjxW/8TURgvpOXbPjkFYnJJMBBDI0+1ee+WSP4pG
         tKaqsFAEYaTSsSNu8TWDOqiHY6Jw0si3QDYd0OnfrTeiGw8/PZFrYzwsEv8DhMM8gq/P
         rhPKX/UEtprbCGEz3HnAn+jFmclOWbc7YutyZxG4d9Ord09sKH+U3kMfQR+DF2DEQTKS
         vkignrAGPkLi5jGAPviiU5R9XVOlAQy/gRRc1BKay9dsIYhg9t0QuFAWLvPK8xG9PZ26
         RnQQIV79Zr4R4FyJH7wNqA1wnAa/9Kqn9eINSHlrlc2/IJbSeM49oqM3vzgrQGPA0zIm
         fWUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wPPlATwLj9qFxxPTr2592Ij1tryUz3gNfSOejGTb1j0=;
        fh=yZx2gwyuZLUIWZlbxXo/7uj+O1nEHP3LAJgqxK4DOHc=;
        b=qC2kkAx7F3ppdHjiDEu/Tgqmzxkjjip55xpSHufvPchxSgKpa2AaqZyWi1IvszWLly
         6E6U/UhutIiq5l7dDHZJA7FgvsrLlXuwDCr5UOanmp0Cfv+aISg2dgdYqMZ5/EZopaIf
         02bDJopRt2pdE3LHOT3ZsxDwCjGUlgRm1/r2VWDN7Nmc33e/dF7FaEJFjIeDi081XkWv
         tzKFEyzaEIDKjwhvSMBwHi51OakwPN29yZGEUm0bBbxR+IqOCWLXNaPlwgFrTVlRqJcC
         yjHiuO/FgIi9djBunR6ldLZdXkMmGn83RzOovWG5Mj1AGtFi2nzcr0QGHykmhNVSZ2CZ
         dSFA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795934390; x=1796539190; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wPPlATwLj9qFxxPTr2592Ij1tryUz3gNfSOejGTb1j0=;
        b=lp9RxeLKL4eK1D9Plg32N/vym9pk+algxaswfZ8+nOuutKXyhHbNurPKIBpITKAqLU
         kN11oQ/UbGl6tXW6163wkrBGHy0XeuneQsVZT6lYbeg7Mm6VusXC8ow3svWyomvQLW1Z
         c3WS0890kpIJXY5j3v73BT4tPOfUs4wIAqu4w/wArR2yuQo1GZZkhd3Q7cGh+oS872ct
         2TiqSekynxB8DEH6rzxs9GNwDWYBzFuGHKU8Jbv6huJrQBLh0FvWxhKBva7rS9vAmJvf
         ju1/Yr6FFAV4QbsxICvmpgMPI1Xs2rUirGCQEBLvKzY5JtojHIitPVSGNQzy/Cz9BNHr
         /76w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795934390; x=1796539190;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wPPlATwLj9qFxxPTr2592Ij1tryUz3gNfSOejGTb1j0=;
        b=Q2zdVJmwQAx57dHHCYsb0qsOaxDN+HHlzl7nv6nP2e+Th+3wEbON3TWdWPK3ie+AqS
         6zx+yEw+8adm5YAQ1nPGdkxMZ3yKV/0hjlxCFGae1I42pQp3EsJY+hWL5Hq4tzsFySyt
         aP429L5qUF5NKUhaYQ9d7uRCmhXw2DC2YeGYPabFEfPanZm9rE2QARf9tdRTZXtVWG7D
         yuT2LVg/o5QQIdxiqAZUJKLBNOVZq1b1QiqREUKyYmTsmPaHenMWstp6Sma0N5Snpe9K
         SAllrKOeetvX/dLjfslJxXotT66SAFLpGvKU6GaLoMGzIhFqx3lFv1lh5lAdunZvZa9A
         UYpQ==
X-Forwarded-Encrypted: i=1; AL+hErGVsIQ7OFATqMTIkHge7gan0SfBI44ICH+CEYGcNOTzS87dHrQPTyaTmWlm7GwZ8wkV/9QiJA3lsiVzWUV7@lists.linux.dev
X-Gm-Message-State: APuU4Z909sNBVOKATt3tBK/iMkR72g+itT2EsBV905hV0J0pDLUjrnAC
	Kgwp36mv/uUUYwNXWAzKTBtc2qj1T7GTOV1cz2CVNdzNb9SMJkwE0TC3esMW2qbj2IFyhJ5hUvI
	vThkAdAxTBgoVMx+Nqx7r+p8WGmWxG8M=
X-Gm-Gg: AZFdTZdOxFvOlWgVlTrmVMFke7MrsCRLQI4Z4Ky/rfjrYrRHaaOJKz3Eg/3GWMLz+TZ
	NH/uocBTkXyfhGzf2B5YzG/gM0Gwf4nkr7XGQmKKV5ZWhzMFb9sTkSLR3FRueYJy80yvJV1Vjkb
	FSV2ByeT1TVf5pG/P+fHC2kHQkhcoaD9W+pblYFB79TGInsWkw5zxdR9IScfdTLgDBr7gYg3Vzs
	tJYKakkza00L+/m5lvM6aPO1TsWDRsHLVIE7RTTNDUo4AR7siA2pCGfY5FcSMOEouRUauf+qT2o
	JkjkIxtjl4eE4iIxTb82FSrOs+qsHzH0vc9ZacZJNVNWDcoCSeTQWeizMQCnxWsvZVJ7QdvsGps
	dAUf4YAYetXWiY6iSbGK9SXoPGJSmNkPRFeY7CQ==
X-Received: by 2002:a05:6820:4185:b0:71a:fb4b:a990 with SMTP id
 006d021491bc7-71b395919c2mr21462582eaf.79.1795934390314; Sat, 28 Nov 2026
 22:39:50 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261111163819.143147-1-himanshu.bakshi478@gmail.com>
In-Reply-To: <20261111163819.143147-1-himanshu.bakshi478@gmail.com>
From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
Date: Sun, 29 Nov 2026 12:09:38 +0530
X-Gm-Features: Aa3M54o0rRDRrWx3AHDaizIOfyHKpiD1YFZ-gvG2siEhrcSibJ4QQj74iUNWGEo
Message-ID: <CAGLmz9+PdyZbZ4u5UJ+n19nwoYKR4gOgVYMoogZ7CdmNG-=M2Q@mail.gmail.com>
Subject: Re: [PATCH v4] staging: fbtft: remove unused fbtft_init_dbg()
To: gregkh@linuxfoundation.org
Cc: andy@kernel.org, error27@gmail.com, cenzhang@linux.microsoft.com, 
	dennylin0707@gmail.com, dri-devel@lists.freedesktop.org, 
	linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Andy Shevchenko <andriy.shevchenko@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 11, 2026 at 10:09=E2=80=AFPM himanshu bakshi
<himanshu.bakshi478@gmail.com> wrote:
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> Reviewed-by: Dan Carpenter <error27@gmail.com>
> Signed-off-by: Himanshu Bakshi <himanshu.bakshi478@gmail.com>

Hi Andy and Greg,

Just a gentle ping on this patch, It received Reviewed-by tags from
Andy Shevchenko, Dan Carpenter and Hungyu Lin about 18 days ago, and I
wanted to check if anything else is needed from my side before it can
applied.

Thanks and Regards,
Himanshu Bakshi
