Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407788;
	b=oFQVqMY9JRhH0PmBaV9uhtw3vssZMqhNiwAAS11FybG+ewY289bGLpyLYu1pSJ1uYM+W
	 6PuvYT/LIsS+kF9eb7NCQGiZ3K1OkfFbfyCabcwSIXMZuxSEchJ/J+QCowTL8A+CksbHh
	 Gls2vh6Z6OLkOsN9VNiGTck7pswpCoCs4paO5edFY+eHe9UL4Pm6bSK8UQpGuf9hTRlj6
	 +pxs395xRD6cwcrQ+rTyCFbPWjklg0NFPo7olkSRwzoArCL4TtPOXOCn46UnQCN5ZVaBY
	 ttxK7P873sdU3Ajcl7g4HrfM+nDfUCI/IVYJyBQirFeItR7xW36WT1SEvGQjkjEg1hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=/3dP6RE/kC0eQqIKbB8Bnch8j1Z5SuKCRfTdhwT+JbU=;
	b=1MI3hyEqQ0mbxPjFCrUcAwZ+szCTgQeo8OCo/447vpvMY4KoKuuHhb+uWZvs0LJU2kxT
	 n01ApEUPzyx7etHQrteHXbCRKc4iwKmlkoZiR7oIWJdQNgCVMY5nIysDkAW11fONP9gBT
	 BqoZRgzSbBaCs8V1WYsp09XVJPbv9G6RHX6MFzq6E/bOE+yQfhGB7bxDhyvDd9BBpqPQE
	 XJ64a5SA8P4EId/zml8qsnYheHprdpAUuM8KBdC1lUMQOZr5NvCxFAvjKFsSDZQeuVYvO
	 5r3TKPGNidHQ8Gf6yzHt5SoBlvhAuyguEyqOOAgi5A/5NV+oyHEwcZ4PNuzzYKhI9mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IMVUJBl+;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9297C606A337
	for <linux-staging@lists.linux.dev>; Fri,  4 Dec 2026 18:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9297C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IMVUJBl+
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb61185057so7067395e9.1
        for <linux-staging@lists.linux.dev>; Fri, 04 Dec 2026 10:09:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796407787; x=1797012587; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/3dP6RE/kC0eQqIKbB8Bnch8j1Z5SuKCRfTdhwT+JbU=;
        b=IMVUJBl+EFtD82UVeROyOBfd2qwo8Vjp9dzQmdMmI1l/qILZPItT2CIzj6H2Qy81aW
         KPDEe3uHCFenXqYj5i2LkIzA+Z3HXup1I1x6BXL3Qa2JTXqHfg5nqLBk+etrn9Mqlty+
         ieDaW/rY4Eih3T3LYq67r+kK+TsniX+y4dyNEbVBoSgq0zy+cMFoayv7rL954RN6VLmb
         1GDMcgZtHPrC0VuUpWO+tMJXjHcTIEHJDMWvbD6lxRz3mrnpxmSNtg93fITPIBeqDkJi
         wsSWJJA3DWNbo25noaOB6CtNtneAGgPMEWTtmYZK795v9Z6DDXN81pb9asYQ0Of0Lm4o
         iskg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796407787; x=1797012587;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/3dP6RE/kC0eQqIKbB8Bnch8j1Z5SuKCRfTdhwT+JbU=;
        b=syyHWie9jZ0bDtHABLofWWwL4EyE1a43Q89ffoEhPHDkmMihIlauT3k4fZIjrEC65+
         zd50YxTmwHISs45aFKj/DnEAtJ63EkeldENdjOoaLVebPO9AF+2Ywa0T+D1hjTJJM4dw
         a7SIUkAjsW+4D0kQO1OU2y806XcHSAohnLipGld1/nN1XqOR+4RNjHiYOupcBVPre0Qo
         Mbw+AM49xJJG32kcLioeKl9zwsy4xonayBQb0PYjIpeipvwRzyCr/IPMEdMEr2pECchQ
         odRatZslnOnU5bmwdGQ7I5IqgZWYDtfZedCLZMdNvhm1RubzjkI/X8j8bjf1bbFKoVY8
         hJqA==
X-Forwarded-Encrypted: i=1; AL+hErGZMd94XbO2U/8xVdp7tSKO6pNyCexIn/S6d1D2RMLzQ6u0wRq2Dhj7+mpX0ASZdVyLpefwxl4sqCeADfPJ@lists.linux.dev
X-Gm-Message-State: APuU4Z+X83HgSckeB+AN/W32EC6qofDR0Bb5/vwrXyBPM70OajY0ntx1
	8JdkLjaEdS+rWQahoQYrZkIAcFZ/oVsfZBQ+o+4cOJmKg3XWnFMF4tSC
X-Gm-Gg: AZFdTZc3aoBvpAjue7qxgINhZy7DwiP50dAsn+Ddxtt3K2zxjjK04rEvZ6+7rMKdc7O
	ej3vHy5ukHVDbGEHAFrbbUgNP9RIbsjDddhR7wCEqsGxxyvaDCAH4PIv2/7YaqUWE1xrlYuWkET
	X8mMKY7ORdmUTJka+fgQkIrYQb0p/NVPPXAigdciLnc4j2SQa7FaulhPvKUa5ddUWrqtQ3qCA8v
	DkeEVB/+Vq9dxfjW75dSbakhFx3Q2Qzsu3DIGVvL29qP0LT4UdekUUj+BR5nSFHx8e78D+yFFH7
	2Ws+vW5pp/Daa7SgnSEFg/Qnl4/9AYEK6oN8PCBBjdQ7OfRe2dW1oF7yA5PY/oVa/xgk1i4rg8a
	Ul8/jOe1cI2S170YMXRFQeCHHVHrQf9fcY38q7L2SOGjOtgrP/7H2GO5JDrxkrdBkcmvrAyP6rd
	bOUqccEyhYI2qrnwx1ZyhpQaodvqKmRJvTQ/QCOdPCX7sgvHJhf/HCCtuICpddbVdSilU+Q1C8+
	waAVrDK4RJ8dUwDdEjliGUdjpfufpwlcwrbRklKanxYl08ScazOqVwuRNR9ThpIcFMZcEXen7e7
	cFjhmRaejWEwV+2C/lLXfVuofLptoqfiQfeKX12+qdN44yxxdsJUYfs95egel0u/4Z1pJs/3zHC
	TKt8nwQ6wSnMxBMFMYSsuN2sjVh2gg9P50pvsDrxfwWMaOMbZh8yD1RCC5PTj0+mNk0qZpBEbzr
	yOfNyLxvL9KSM=
X-Received: by 2002:a05:600c:34d2:b0:4bb:8701:bb14 with SMTP id 5b1f17b1804b1-4bbeb879de4mr56327805e9.5.1796407786753;
        Fri, 04 Dec 2026 10:09:46 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm6123712f8f.55.2026.12.04.10.09.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:09:45 -0800 (PST)
Date: Fri, 4 Dec 2026 21:09:41 +0300
From: Dan Carpenter <error27@gmail.com>
To: Omar =?utf-8?Q?Yi=C4=9Fitcan_Meng=C3=BC?= <menguomary@gmail.com>
Cc: vireshk@kernel.org, johan@kernel.org, elder@kernel.org,
	gregkh@linuxfoundation.org, greybus-dev@lists.linaro.org,
	linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: greybus: bootrom: fix firmware size endianness
 in debug log
Message-ID: <axMB5WkVJi-SboQA@stanley.mountain>
References: <CAE5crmQxN+bMu3XewnyZ-CpskznBm9Ea_EdAoAjARbnbGHmStw@mail.gmail.com>
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAE5crmQxN+bMu3XewnyZ-CpskznBm9Ea_EdAoAjARbnbGHmStw@mail.gmail.com>

On Fri, Dec 04, 2026 at 05:08:08PM +0000, Omar Yiğitcan Mengü wrote:
> In gb_bootrom_firmware_size_request(), size_response->size is a __le32
> field populated with cpu_to_le32(bootrom->fw->size). Printing
> size_response->size directly with %u outputs a byte-swapped value on
> big-endian hosts.
> 
> Print bootrom->fw->size directly with %zu instead so the logged size is
> always in host byte order.
> 
> Signed-off-by: Omar Yiğitcan Mengü <menguomary@gmail.com>
> ---
>  drivers/staging/greybus/bootrom.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/staging/greybus/bootrom.c
> b/drivers/staging/greybus/bootrom.c
> index fb1fbd3f7b9..4e225084851 100644
> --- a/drivers/staging/greybus/bootrom.c
> +++ b/drivers/staging/greybus/bootrom.c
> @@ -222,8 +222,8 @@ static int gb_bootrom_firmware_size_request(struct
> gb_operation *op)

The patch is corrupt.  Read the first paragraph of
Documentation/process/email-clients.rst  Otherwise the patch itself
seems reasonable enough.

regards,
dan carpenter

