Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796224220;
	b=H7qqKNE1xj/5Rj69fz5vOhfJV8NtaMe4B3uqpCi8uAGnscJe9yqQnt85wlYEAvP7nCSY
	 7ZdbGgfdEPN+CmcrZfhvMyoaH1fim1ZbvG44cyp/fcA02TBQxxrn+hFQAfGEcuWtkbC2T
	 vTrP4BGP+YB0X09qaXyjBBQ7gc5cs/B9ZjaZIGoC4FNTNbQL0IIwE6HhIfS26HUK6Tbrz
	 RH0MeytPKm2USaULTDC5f0s9IN3qjycnOSrcqHSovqW+Fc6fHiFAO6Nx7L/SBcB/aeMMM
	 u24EukQUnAur5HPrtydY/IiKEX0dC/czq87QW3WdcrtGiOfsjmsxFjkH0nszKy+6KAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aKqqjgODRrDU4cCNOB15T6a4MCphiWzHer9gL1lHiOs=;
	b=sHLxG39c64Q/U615WPMSh+wHFnnvnnMhGs5rQ4UlbfxpKvk0p9O3tO+wOL2H61VbqDbn
	 8suLoDFkTE0G3PnJEFD5b7diOzvo/a8OjWRdre9ExxKWpmT3G26mJt3hMhB4xX8FC/QI/
	 QINNz46ENdppy31PHqLTVK3lYy0NwHERIYJLY9hEGi0MxRlVI1YqbS+5raZdDPUowoWgh
	 Ev0Nnzv5EKHdx91AmkN89rVvQp9AI98u062fdDqVdX9QQzbMMU/WbCIFWm3xpNg0J37WO
	 e6Zn5/MNxw2mdwukdoJE4EwAyDCX61JKonSQCHQVRvFyoUOWw09E1JCT71vFf2o+tDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZOOdfOqV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC39606A330
	for <linux-staging@lists.linux.dev>; Wed,  2 Dec 2026 15:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BC39606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZOOdfOqV
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-844a8bf7e25so7358244a34.1
        for <linux-staging@lists.linux.dev>; Wed, 02 Dec 2026 07:10:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796224219; cv=none;
        d=google.com; s=arc-20260327;
        b=CWSx+eIEilLXRP8TirJ/OU2KSKBKcxOlTskAHno50/vRXjYdwQnlCvP2wDoID1H8lQ
         0wLibBwp2ZcZUSj6ADOCPvWKoxbfS+WLgKakAlXU3X2yR7elZgY1Fswp+/VGpq2l6MAb
         k4iXkzW57uPKJADEJH7XHQO2/XB+SdQacW74OR7/ZXaKRpnCCAeASalBiOmadxOAlEwD
         VifSJhlxf3251K7yMwsNlTZldNP2PHlD77YJLrbrdpRtprX+FQNLC+/zenBnQpKgF5kk
         d0FewZHx9cdiKQUu8GxxhVBiMxkXM6cdmV2fZ3mGq/zTx8/w6zdj/E3NIJ9zD0DjLLQp
         NwKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aKqqjgODRrDU4cCNOB15T6a4MCphiWzHer9gL1lHiOs=;
        fh=mm2DvISsuKvtVvKa31R9fK0VRhOK0Gz7GH4TMJzuEks=;
        b=ONLnskZ9+g7oUtdJda+EpZxVSmP2wtsxzPfYzc4cs6jY/R8hUKHdZcsEzrp/DiG4dH
         C2bt8rfoeSFOl7rIZE6tKZeAnqpJmNwm2ExMSp0A27QLNHzmESpSiaP/Rr37VO9d5jY4
         XzqG5xFKKl2e4NETkg566DapD9bTHgv/+S++Cddncdw/IzfifPyahw3/K5ild1QFDLTX
         RJ/EZs1n1AngY6Qrrs0gZ0D/vQFz7CtVOgl03bVwC9ajpMIiGkkYNCne3gq0gV2kagOJ
         eYICFIBcveH/jZEoLU/xDHcMcn6f8CZS6GuPrJvZbZ744gaUVsZPrrwvq3NRulQRessS
         Dw/Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796224219; x=1796829019; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aKqqjgODRrDU4cCNOB15T6a4MCphiWzHer9gL1lHiOs=;
        b=ZOOdfOqVVJ6uMJO+Mzv7JNTGvr2OLFo5KI7WwZQKutTCSRxS4NyKs6MZ5fXKWKN1nI
         G4/EaOxW5NOZT9XmWZe+VLLaJ0Gu1fTdc+ls7lgB2PLFuxy2DDsbBfcGomddHLwX5Dkb
         zrUDOJ2998LcapBoC2PK3GLLIWOGepbJnXnbzXEjZOGEtGflRp1DrEDRCoXGvQRe7eqn
         sN0VOtJ/+sKNyHn+ShZIRJCEn+oA97A2RloEechNocKzjyA0eywMcrIVMmw2nyFleLHP
         +xLGyv3Z6pZqhcfZMx5yenNzHhPLTkk0y73XkpGyrFqTb0FrOBaKc57Q5ZrgxG5IpcPX
         RM+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796224219; x=1796829019;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aKqqjgODRrDU4cCNOB15T6a4MCphiWzHer9gL1lHiOs=;
        b=wI88LIFu59x/hm3h1B53UMw5zQzpxWK14iIM4MNAq8wIZPLsubAzLOy71UVCaK6Fbq
         bn3Keo8meBwkRpfcjl8yK6VvYnud+FVk8F+NXIlPNNjxNCaX96qgbD+PpVdovfR+NT16
         MqqitUi0RXnQjnLYMV5BAxR45ubYZelJfIqUzdEGZ80C3Je3KigRPaOQi67OQuVlnb9o
         Qk1wGeZpSlHLP6Is59iLHUNCauheZgxlIGoTkUu8FjIVxm5V4oqXoOA78in9uAoGs5uH
         lVIIR1ztpCVzfgDPrYBJXCJ62NfnXgHd+ov1iS86Uw8LN/0fahv6WnVMB0et6yFrG8h9
         J56w==
X-Forwarded-Encrypted: i=1; AL+hErGExn/Xj7RFDnnfDPimpIQ/dcV+2Q2wFgmbWDJaFoHTqSq84bgnW0XdNND6qCHwgsyC6wrG7J1dGOsME7VH@lists.linux.dev
X-Gm-Message-State: APuU4Z/w674/MfkyFSOAdzilPGdfLJjXEomo0o9dMJc7FfBPQrEpF1J/
	/VE51GKASciFHJfjiCcx2DlgxDMDGmmedpyzlqwEp1gEMBUEeHSw1SCQoCw5tJWhudGn1hQbuk9
	Vg9O8jt9wsmLAtqV1aXvPUWp99sIyWa8=
X-Gm-Gg: AZFdTZdlv2NQxKZL7oVy2l98lFUeyUm71sKpJhTd15m8EXP0IIvd1KIDhar+lPCoQ0f
	ab7ykby63a928xlFwy4vI9V0RrPeOIWT9JqODOw5GBTh4DfLjkj++Jx5tvhZ1S+2n+1IZNyZVxH
	Lzx1z81v7DNB5m55lVIMKo+WwH3SfmcGBnov+wPZoGCcWutO4rnmgkwCksip38dTdDPUwvymsDK
	K1qCyLWUcSuAn+Yx6u4cVP4W8tDjBy51vm7nNcQuHxYy9kOmkRdOtU0E7CMWdVXRCS1rvsyY9IT
	WybkT2Suxy1Eh+9YgRTb3IbWVi+3hjvkpEL9KuI27Nwzxr3wOVSQX5z+yLtMIHqfByJwVAyp9Om
	Pm7z8l1JFFIQtCG7A3oMJv4ex54AADWE63VWJqhQ=
X-Received: by 2002:a05:6830:2705:b0:844:ec25:c7f2 with SMTP id
 46e09a7af769-863159323dfmr44442872a34.13.1796224219212; Wed, 02 Dec 2026
 07:10:19 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202145543.121935-1-himanshu.bakshi478@gmail.com> <axAzp_ANsU0bbCqv@stanley.mountain>
In-Reply-To: <axAzp_ANsU0bbCqv@stanley.mountain>
From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
Date: Wed, 2 Dec 2026 20:40:06 +0530
X-Gm-Features: Aa3M54rw-ZRGKJrOSwAEktZDuoC_zYGSAvGQ_rSTCAcQ0ISGFRQzrx_Y-oOhq_8
Message-ID: <CAGLmz9L4JCvb5chc2kyO2ZWRHQARYRZc7AnyL_mUzHMiw83zyg@mail.gmail.com>
Subject: Re: [PATCH v1] staging: sm750fb: add hardware-accelerated color
 imageblit support
To: Dan Carpenter <error27@gmail.com>
Cc: sudip.mukherjee@gmail.com, teddy.wang@siliconmotion.com, 
	gregkh@linuxfoundation.org, linux-fbdev@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Dan,

You are really mistaken. I developed this entire code all on my own.
For reference, I took inspiration from aty video driver and I studied
Sm750 SiliconMotion documentation.
If there is any way that will clarify that I did not take any help
from an LLM, please let me know.

Thanks and Regards,
Himanshu Bakshi

On Wed, Dec 2, 2026 at 8:35=E2=80=AFPM Dan Carpenter <error27@gmail.com> wr=
ote:
>
> On Wed, Dec 02, 2026 at 08:25:43PM +0530, himanshu bakshi wrote:
> > From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
> >
> > Add a hardware-accelerated function for color imageblit and dispatch
> > imageblit operations to the monochrome or color implementation based
> > on the source image depth.
> >
> > Signed-off-by: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
> > ---
>
> This feels like an AI fix where the prompt is find a TODO and implement
> the code...  We're not accepting AI code in staging.
>
> regards,
> dan carpenter
>
