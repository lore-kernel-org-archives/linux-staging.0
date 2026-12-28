Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798448661;
	b=00bkTFs8+wpH32K32yfjVk1Z0UMTdH/OYWGiz7Bei1FcEm609X/4+xyIegHxAeoolfMu
	 N+wgT99kfdfUcw8A4Ee65ziEd8MHTKNIU5x6YzuUQzZa34DU6MxSq7yXIKoS9us+6TvOl
	 z67edVY/LxiVKXntztI4wv1r6UT5kiPVOTAPkwLoD2XuWXyFq8Z/1P52DtXvFItMmNLQG
	 rQ8+mmUhz+AJAKWoTSTOlcmlkbtNilXXO7XlESMoKE7Tb4p8OipzO2HIYo02uq/XS2a0I
	 vJVxTPtX7zHWre1Bz61Ts2Y++kunnYXqXzkdObDsDPEX4YyzlgJf42IA8hH753XT/Kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798448661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ri7H0OthfJSSAWlI0kqrNamda8gOrMhcMhxK2fu4KtM=;
	b=Mud2VpfXkLpIIAa1cGy5VTLJUfSgZ6bvaUrR8q4tXvFAPShlAVV2XQqEvnti/XZcJj8b
	 f0CX9PsFSx4wCiyi1bdTVfvZ++1wuBl/DP0c8Bzifyodi9Gu0nXOJ8otATBOmxiDyOw+l
	 BDwbzxYEF/rLtz/Z87OcXKwdUXPZ+rNblAzgSMhfIvJEqoJhBly9w4NZsYNawszWr2clT
	 t/t2ROzQ1WtmRiroCEDM79ojLXaSpSrMMqNp24H3EwlBIEc9B/ruPHJlSjIml3UoMfUG9
	 HiOLq4JvZ1XZq3VRRoOp4hjIXMek63RjaTeb67ze0FGGFeNYDhdkckMOwzrburs6i6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FkaialmD;
	arc=fail smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42912606A31F
	for <linux-staging@lists.linux.dev>; Mon, 28 Dec 2026 09:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42912606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FkaialmD
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-68254bbabf3so828728d50.3
        for <linux-staging@lists.linux.dev>; Mon, 28 Dec 2026 01:04:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798448660; cv=none;
        d=google.com; s=arc-20260327;
        b=DDZipuQ0zUVeZ0PzFb0dTaRItfBCaJ1HX0ConZQKlp7+wAAHY/5OiAuiVcfirWE2IQ
         DICLEH2neTpkTAmLhtdeichlHPuUQcJ5mwwmlAZqGXnQ3i0GA0SE8j5KxhmMIy9L/pFs
         4lfDW+28Sp4XawkKNi53BzKtW3Lu9oftPIpL5LEY7w/XaSETH+diddRMuXA0sfLb6sVU
         hMA2Ynk7N3w7vAwwIWMUYp2fNZ2YchupuoTj9sNzKQxyS5vwmpjKL0TyfdDlCAR3HJiJ
         zo4D1w2yXjslBXEWY1eoKI+4afa9Zap9pyYFdiP1WrBVC7a4bH3UencPxLdkqTDxsgMg
         CJQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ri7H0OthfJSSAWlI0kqrNamda8gOrMhcMhxK2fu4KtM=;
        fh=lLroKn61Sm9Yz91Meo43b+eeB08jzPNzoMa77GEBXxc=;
        b=tBOWLILX25nuPMYm38cyGA7VT9EdOCLM0t0Uc/ZN04WxwhnHbyumSigkpuWgt376TY
         qA6fkZ35zKJdvb+koBXp3MzyeBfsytdH23fNbFYLJSiJ3miN746dP6EAA+ISC1mn94f1
         gCkFMXCHhE2MpXcgIKK1n4rPTNA/+3w44nJmUzKVvlCu2chTI/CIEDjsHFKUREboyL87
         kVIVQwaW5+KjF1ZTiCx8ppiCv4RNEWB1d5nIjQn268HLbgIKAwsLfLDWXJ8XLbBxweHt
         cscShANXAJfbM5xAyr8TMTqM3B9OYdOkcsZmF8D3ErzEIFuFjB14nw9hcMTXnEZ3UxgQ
         hhow==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798448660; x=1799053460; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ri7H0OthfJSSAWlI0kqrNamda8gOrMhcMhxK2fu4KtM=;
        b=FkaialmDInFT4piYmxRS2LMvX2ReAaDZW7IZznqmIEv2gqnxO33c1PjOjCi12dT1N1
         EHnMGApXq6s7tnoz4tUCjTr2jPu9focceTvtQwYetlV93hBATJYJ6kgblxSM2aETsHv9
         UsPnA4/z6EG2CQLfLkkkYZKJlDmL5Qbnvpk4JaaV8GKFdin51qjYO9XhOA+jdQFRcSgy
         92WXAeN5hXecUAIQ+/tJ+OmGkeUaOMfGo8g0VgDqowjO9yLMkuhej/KYE+mz9Gre0KPN
         Qv5OR42zJVEvK+4DTtNWBb4CrWnus17SSTxchmiw7ljZLcWhmkxe7TZSttMp6gcWkdpN
         voPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798448660; x=1799053460;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ri7H0OthfJSSAWlI0kqrNamda8gOrMhcMhxK2fu4KtM=;
        b=UYdMavuFh/jXEug5lYTCB0n6C3kXzAY/UKrvb1Mln+lSK9Is55EWRJVwJY/rBKmvfL
         PUWsiDcl9pcq7wA/OVOmkH20ag7bDKWBomWepoq6Q/KNwGiVqBci4zH3dtM1TCvJad/f
         PZLcMopcEw5neBUuQ991+oPDEPpgjx90bZ948VeR4KzH88syKcfIYRxpGrZfz02zZhaD
         0AS6ygwuCDrZLLoeTvEkOQ17snvehbfGQTgKF9JIQ7Q9hShcKiBmKYK0J2iNur+2TpUJ
         UgfKojdqlU4eqcJkLOO4OVXRD+J9ADLi+l/jr4SAkrZTcy/m250h9FFRrYC5FBRRz61+
         kbCw==
X-Forwarded-Encrypted: i=1; AL+hErG8xopcomi5FcMshiuvlMBhI72PrKMrZ8ZGbUg60poDSAAFIltK6RJxIvf3UW5ALmg8Mxg5MFWwN9Cmr0tL@lists.linux.dev
X-Gm-Message-State: AB4q+uEL59W5CkeZAmaP6hW7tc7hisBtwjs+m3gHYxLCNdw/RAlISct1
	a/rNb1Prt3ukCYdaiCAox1wlncroEFH5lkvRvWkpm0cMr1Bkibw/whzmlSFpKkelVWuxi/9L83R
	PlkRAGL+QL2p4p0l546Un6mE3KpnG2MmrAYUT7SxUmg==
X-Gm-Gg: AZFdTZfy7oJslLXXcg2LSr4YrBHbzG5YMCtzTo2yqcdC8izQZSE9lglYZNY4kA8qORx
	73nrvYramYLLM+FvtASQ9qU35mo/FzNnyqNSOhcPxbYaqW/BfSxRaIpPagv0O0RW50PWln95te2
	IQflACfvlc2E66h7FYRDoRAGhwnOy8AEryuxatwH16cKRNEnNvWimjbfAXuPIQr32FCV41XR03E
	Fklrm6n9OM4v5DlrWEfBJwkaC44PmeEcpD3753nMVfI7q9cw500X+LheG41tia8jjKcDKRko+Ry
	z2VY6FcDIKjdKDzdutvwIrn0R5yvdQD6HvhurYxRQyamFUF71vPtvzuEbb6tdh2ty2q+P1vPzCX
	5Zr5CfxwdSiKpyy56NBnX+4xbnRAKWVEo51rgUmqNLBPhP2Ag5mXmpu2zggs+xfPr3UIEJ5WAIn
	ZqDog2gmVcgNnDchEqTcxw0VhqovFhmXcKtOHfnD60FJf1UiJa7ybNETJZZSDLpHdFAORzVkGA7
	rwiOby/6ghj/tZWsGNIxynW1LT2lBnSxFcPlWgx2gU0SSjUj+Jf2gRZdg9X97vca/yBQlyaTR1C
	ZVf3wn1QfFcdQEVbFA==
X-Received: by 2002:a05:690e:14c4:b0:682:2bed:d04 with SMTP id
 956f58d0204a3-6822bed1080mr3671609d50.68.1798448660239; Mon, 28 Dec 2026
 01:04:20 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261223195533.698589-1-teganjain527@gmail.com>
In-Reply-To: <20261223195533.698589-1-teganjain527@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 11:03:43 +0200
X-Gm-Features: Aa3M54qxGRXcTbSCcMAnT8Ot14JI_918msrCXhCoik5XACVIVhgHqoYC45_GCVg
Message-ID: <CAHp75VdhUMBy-KNPToDjfEOv3Q1HxRh1TQH=kNryOYiqRisjLg@mail.gmail.com>
Subject: Re: [PATCH] staging: fbtft: fb_ra8875: fix newlines in dev_err() messages
To: Tegan Jain <teganjain527@gmail.com>
Cc: andy@kernel.org, gregkh@linuxfoundation.org, 
	dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org, 
	linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 9:56=E2=80=AFPM Tegan Jain <teganjain527@gmail.com>=
 wrote:
>
> Fix two missing backslashes and one missing newline in dev_err() messages

Missing period at the end.

...

> -               dev_err(par->info->device, "display size is not supported=
!!");
> +               dev_err(par->info->device, "display size is not supported=
!!\n");

While at it, you may drop at least one exclamation mark.

--=20
With Best Regards,
Andy Shevchenko
