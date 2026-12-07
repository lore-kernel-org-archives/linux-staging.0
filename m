Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796670428;
	b=CuS6fy/dV9gdn4AeMKu+xvzY7smQcCcT4UEWbYsb+Y4Ndzj4vd1tGW2GYDkcKEkZSW5V
	 JXuY24TLD2ZFfkRvnAoS+pOsMd+UZWc5AASuHMwKOMWnIXiOoNz1vpWGJTcllTjIKKxAe
	 hi1FMWIy7ucvZiZTawUBmnoNReQHsJ4c3SzlIP/Jcy7AqunqwtVsFHHu3fjNq+tsD9/ON
	 T+F3zJtqMC3HdkxHVpsjaEigsY7t8NJhxwZ45kqxWBspT7eGB6SHYBVpP3WL9QuRPb4ez
	 N1L2z+9Sd+nGPAyqHSGMr2c9+uvyc6dx0hwfwecVr72GJx26EWQ+O1LntVjlvj+EuYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gkfS4M588mtQDXygRFhVrFtboRX2R5lStVCPWrV+fc8=;
	b=QNcJdm+8q/bGQvsvfsjfVZCaskRA4rj2qBQNG6tWRwqpBBLXXD8ZcDdY9nMBtYIkZ+AY
	 o77hadQx2E2DciBd2MSjB+wZp7zO6WXKNSZF5blmBOb9VAhy9eiH+cxoVuPP9mqVPEfPH
	 DIiNtHSvavjU+rVAaCfP/qtHh37cgWlrI+m0kipJp6Jx0X5IIZyaLYjYgl0qSL62U5Ewz
	 J94A3e6t2YOqd8xa0rcG9Ifq9IfbRTOWtJABBloiKB7BHvKFINPVqs+ZCCBNG19NJkzvj
	 xrMv1vMILdbXNCXqDIfJ5BtBaz5zwMqE4cd8hDafRIstYtPAi2e6WRGgISmspUFqLIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mIIRPy+m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2569606A330
	for <linux-staging@lists.linux.dev>; Mon,  7 Dec 2026 19:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2569606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mIIRPy+m
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8149841eec.0
        for <linux-staging@lists.linux.dev>; Mon, 07 Dec 2026 11:07:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796670427; cv=none;
        d=google.com; s=arc-20260327;
        b=qnuavYHxc+RARHhy7hRQ1pEQWyLLYcGyXgieafFK1R+rZAo6KDMyzSE5sYAu+y6IPe
         7sZgkqGtOtcgeqXPqXy4TLGkzcigQidwUwGhfOigUMYe5uUPuffGIoaiVxh4Hes1FZQC
         aJAPE/UgMzj9ehP3cwxGGJtL9+o1lpVX8ETdBFLmcGFMYWznyboWYL5D823rE5T2aIeL
         2Qvbx2XW/zHPbNF1n/gcVEVyLG3/bNTaw/sWkLmc4fWDKWCA0euV9kJtOC9hHCpU4er8
         hJFzVJeNYCYfO1rQsoeRDnJM7EsXj4NhqtESi9qPFzaueI2DuEWqEQBQ47NHo4K0GvWP
         Vyvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gkfS4M588mtQDXygRFhVrFtboRX2R5lStVCPWrV+fc8=;
        fh=bcfMgvW20pEMyI1Y75SHshqG/+rjWkEd07tSEzLlma8=;
        b=M5pYtPtbGg/uI7suzS4eugpMkS4yHW7hmWVeBdF9uIHVMRMz9mi5jwv/aqhM8ceW7e
         CWZlf9iDZyS8cqw9jQSW6TOrOQld9fOvQT+FV400hVq6CNbVfru+ZVIiABNGL1FsP4lh
         MUpZadb2+UCYe3su+6LGahK8BCoCaRbL/ww05EkXkD+Ag0HTl7ftEqlGyWkejsqW0MC6
         uZsfxqf+cFJXHD8zxbCS7FDTBmb1Neam1puLsBDzbyyk7hLzPvEl0gsl8Dug8NWQcAIU
         hFuDnaljfEnUU5c2VC1qKfipQvZGFbQRjPzWeBgeCFBcWO42ZOVk0qxORRG7tkqj+kGN
         EqmQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796670427; x=1797275227; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gkfS4M588mtQDXygRFhVrFtboRX2R5lStVCPWrV+fc8=;
        b=mIIRPy+mRsq2s4NaHOzTDEpIw57h4Ech++36KuxLPqQlPoZgWsC85/mbyZa6wXWA7j
         e/w9CeMhCFJdZq4nQjfowYRS/eSp7QnLcZ9SMN7kXqM/QDOrmOdeOOVnZ784nG8ghZF5
         ZTBqsMHqz0fbAKP7uPU4TnW0URzKcUVy5LbWM6TBaL49CVbGdttAnEQk70HHrLXvx245
         x5SQILjLOFCoGC7d5x46Vn9L+kmUSxV8XQvYCB8ReqZD8Yrb2MyTAGJVqZrUgrKpdgEM
         55VGxKKArccv6j6rduQHXNTQzWr3PILGpGh1HBxEGZtPqbaAS9wxr1EQ25PikCaJaxJJ
         ynow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670427; x=1797275227;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gkfS4M588mtQDXygRFhVrFtboRX2R5lStVCPWrV+fc8=;
        b=sXjOsWuakNOmMulZ5+0W2RntNdp+J+yv+1ffUVL2dcv/Ycc5WxOjdAzMZ0Bs70qCSo
         276amKhps62qSSeWR2TIOXeTh9g9Wrw0vLeLKpTEIRlmBYDUxtk/6fPoinwn/pqbsem/
         jXO4XyGFFffyu23sJpnEcPLdWuh/yIQEryOe1qrB/2kWl50XT3FzW0EI5qH3kGCPKjl/
         g2KephKHvsr2OCq37cxSWVnBMF6wdzygrJOSz5ZxIqwEwWNkmoCQ5BBoBKOAUJbqn+nk
         4tzJUQV4Qbr/i+nMyyzZDo2uo4YHljxgdwEU/QXKThwdMuWRIiuu5AIMXLYpGHlD/U1M
         xq9w==
X-Forwarded-Encrypted: i=1; AL+hErEG8FzRkzIKOY0aH18asYc1O125lzAqh5x2ZmrpMjBiP42u8rKpv3kYkQ+c7yI0bNLzADJQUXSxtpQg4u8t@lists.linux.dev
X-Gm-Message-State: APuU4Z+0oZjGLK95XWJhmggua8PWFzC4qCwBiVZ1j7glhQy9MJVGU3dd
	Y3LliNLlTiEZa4sOgsR7yZIOan057JDss5dYRKUpEcGQ7fM58F4X2gmXj+D9uWNuNoRnz5QoKkj
	SBZ6jNv/XMOAG5c6MNFVDVoO/kVJlT94=
X-Gm-Gg: AZFdTZcn9rs6KZsb6l7ZFTmRejlhq6J6s5VUUye3OjS/Wwkkg/ivAqbwukGb/S/XaXR
	t8BE1jKo41RIVtfNJu9a9sOII7zcWp+0KPtB6ApxAG4mrGQn7hVZeUvKjpDn2hxfubyyadAjT/D
	ElHsk3tOz0gZxEp99xroltX2+2T4BOTa+g6+E4/tRwj7z1s9qLuGojy7vR3XKdQoftjf0dsoP4R
	aMe16mEKfEMcm1xVfXcmheiIKf/4mz3X9o1dQsGTailnWSk3MigDkfhCFamOoWufv0JTVngcSOz
	4sDypoVZ1dqlttx2qyFP0S60A6faaanQv6oCzuYiMuDfezOmB5sfTkDGfMJBpZ9Gso0E4zIgOVL
	Vs7PY2Hi1p97hEK3Uor+0Is/qlk5FTcpHUDSL3g/43VdjJKOYi8xMkcXhG88kZNauig8ag5u5k6
	j7ET3VzAw8nCiyuF3thARfpCoS2nkukQ==
X-Received: by 2002:a05:7300:c011:20b0:386:c4f1:bbdb with SMTP id
 5a478bee46e88-38752130003mr14328413eec.21.1796670426535; Mon, 07 Dec 2026
 11:07:06 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261125112613.237333-1-clamor95@gmail.com> <20261125112613.237333-5-clamor95@gmail.com>
 <20261207153749.GA474919-robh@kernel.org>
In-Reply-To: <20261207153749.GA474919-robh@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Mon, 7 Dec 2026 21:06:55 +0200
X-Gm-Features: Aa3M54oERPlvWfBhXkyd4C2PARFnazsA8y3zt0px9z4tsoYCHR5eM3zHizuzPg8
Message-ID: <CAPVz0n3JoBfP-F47TGpXZZBZ6S+sigCdEiNBiM2ybo3iPtkd2A@mail.gmail.com>
Subject: Re: [PATCH v2 4/7] dt-bindings: display: tegra: Document Tegra114 CSI
To: Rob Herring <robh@kernel.org>
Cc: Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Sowjanya Komatineni <skomatineni@nvidia.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Mikko Perttunen <mperttunen@nvidia.com>, Hans Verkuil <hverkuil+cisco@kernel.org>, 
	linux-media@vger.kernel.org, linux-tegra@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D0=BD, 7 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 17:37=
 Rob Herring <robh@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Wed, Nov 25, 2026 at 01:26:10PM +0200, Svyatoslav Ryhel wrote:
> > Add a separate compatible string for the Tegra114 CSI, as it has a
> > different programming model, uses three additional clocks, and does not
> > contain MIPI calibration logic.
> >
> > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > ---
> >  .../display/tegra/nvidia,tegra20-csi.yaml     | 37 ++++++++++++++++---
> >  1 file changed, 32 insertions(+), 5 deletions(-)
> >
> > diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,teg=
ra20-csi.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegr=
a20-csi.yaml
> > index a1aea9590769f..6296f3ab1d0ce 100644
> > --- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-cs=
i.yaml
> > +++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-cs=
i.yaml
> > @@ -14,6 +14,7 @@ properties:
> >      enum:
> >        - nvidia,tegra20-csi
> >        - nvidia,tegra30-csi
> > +      - nvidia,tegra114-csi
> >
> >    reg:
> >      maxItems: 1
> > @@ -24,12 +25,12 @@ properties:
> >        - description: module clock
> >        - description: PAD A clock
> >        - description: PAD B clock
> > +      - description: A/B lanes clock
> > +      - description: C/D lanes clock
> > +      - description: E lane clock
> >
> >    clock-names:
> > -    items:
> > -      - const: csi
> > -      - const: csia-pad
> > -      - const: csib-pad
> > +    minItems: 3
> >
> >    avdd-dsi-csi-supply:
> >      description: DSI/CSI power supply. Must supply 1.2 V.
> > @@ -121,9 +122,35 @@ allOf:
> >        properties:
> >          clocks:
> >            minItems: 3
> > +          maxItems: 3
> >
> >          clock-names:
> > -          minItems: 3
> > +          items:
> > +            - const: csi
> > +            - const: csia-pad
> > +            - const: csib-pad
> > +
> > +  - if:
> > +      properties:
> > +        compatible:
> > +          contains:
> > +            enum:
> > +              - nvidia,tegra114-csi
> > +    then:
> > +      properties:
> > +        "#nvidia,mipi-calibrate-cells": false
> > +
> > +        clocks:
> > +          minItems: 6
> > +
> > +        clock-names:
> > +          items:
> > +            - const: csi
> > +            - const: csia-pad
> > +            - const: csib-pad
> > +            - const: cilab
> > +            - const: cilcd
> > +            - const: cile
>
> Keep the names defined in the top-level and just limit the number of
> entries in the if/then schemas.
>

I know about this preference and I have tried every possible combo of
limiting items in the condition section, none worked. It seems like
items list has priority over limiting with min/maxItems in condition
section. Maybe you can suggest how to resolve this?

> Rob
