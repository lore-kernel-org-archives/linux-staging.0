Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796637620;
	b=XXSGJx5vTpNFn1RigyxVA+L65E1d+ozQCGI32uTrTqMZLnbdbNtD7fN5s1YLQqQFcSRv
	 6LbG9xwAzWIctueHF8E/OqUz6UIZVtv1HA6bUhXufpe5BEJBMvZc/Jf5C5VSpVIvFxMZ7
	 Onhaf+3pkq6bMZxoXESdNAqkNk7YvbCCnnGJX+opqXtnRCu6wrmwL49J4Bj2fj0pb4Qtn
	 CCB5MC9OlX5s9IWPTqm0amOo56TkrZIaSUvqg3oE0sZiKo3aVOav8tprJMcEvwcsd1d2M
	 0ikd5Hk/Mq8Qf6mpjdNxD35X9An7Pn7NV5yYtsglhdnWAXjgL4BdsyZmt//LVxc1UUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type:Content-Transfer-Encoding;
	bh=grNPnJmX1XL/X5B3pCkxQU/bsAwO2xpa/bScX1wXhk8=;
	b=sbhiKdIkBHE8pPgNsTuNIHM187LgcI4QhKA38PEq7O3F1H68X5OpXQq6W99DT61nFpMK
	 OBKHFt6csmFDV1PpBuQOoUKLlD9sEQegScfPLr4dayQWATfqfYq+OsvMsToRihdrUQ7fo
	 cJ7agFtmoeCc/PcoXPs/AgYxeHx8zbLGTIAH3KgR9tuJvqQM2mCmC5GQDT7F18m7ST/tT
	 kW9SAUZ9nVKUGNY9qKdCfc/scEJ5w+cTGq1MWXMNPuYT7K5hEYXg0SB7Ml8egitsORbhM
	 uMn1UCRUCUra91gGUoZKnvNLFbCEG2VyjdiEcqBrd1ucOD2JmpZc5ry1ZzY7IjNPWDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YXXyM26N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1571E606A324
	for <linux-staging@lists.linux.dev>; Mon,  7 Dec 2026 10:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1571E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YXXyM26N
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b0d126f631so24223957b3.2
        for <linux-staging@lists.linux.dev>; Mon, 07 Dec 2026 02:00:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796637619; cv=none;
        d=google.com; s=arc-20260327;
        b=BpfsW3Mx4OBYNyY5Vybu9YhbhTHuRG4wxAMD+q8RwJ1CXxyr4sM84rhebgtkGMOTcG
         V9DJpT0JBO+3gXF9s9GPxfuX5s9SZAELpAxZbn6I26cubIwhmtPkc4F1BmHnwdXeFTw1
         /V0bGMOq3ZUC7HRgj2OAT89PEbr9ckzLL1FvROko3GYI1eaXx/5j/xE1d3pODqlmfe9o
         UuSGLKx0pvJ8V/o6iQCKawcfd5M/JaRxm0kC3eCfqLQh/viTN3RU8TTgfmvcLuR9Y19D
         is5AJ/RbYb7vMVH5FnU0P19f2zV9WH2kFj4jbJLQYWChAmMeIFwtTwPdV4XbTTjgElX1
         p+nA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=grNPnJmX1XL/X5B3pCkxQU/bsAwO2xpa/bScX1wXhk8=;
        fh=/acSKtvcJPil/wpYW6lQj61X6u4WPc1KjqPXOd1QtF0=;
        b=sopQNy4xkgiZ72XW+EYGNshhQWBMGA9TuOnQhc20Jo4p1G3/OA3LaDtz/zpE8MKcrz
         PwB7HaO/zvxH2OCvubkeBKJMv6et+e1DU9HhkUvfc0zwux6j4Egj4KJX5SMjnDcmZSgV
         XKlSiNu1bLNzMrMmoFf8PTiRMpchHPEgqWV32tgXskciizjVgZ2lWb3X2dXfPZfpLt7U
         eLWLe/aHQfeyvC1JBWFzPuu1O/JS/WeinX1cB4Vr/hVL6PXRUZDpK2ZcWsth9NEMCAxb
         t74I2JLBTcLX3VieYHPMa2VNxQ8j5FwRtIkg8DSOHNbgdFvOuyjlCEjc+l+SLmdLJI2t
         jNaQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796637619; x=1797242419; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=grNPnJmX1XL/X5B3pCkxQU/bsAwO2xpa/bScX1wXhk8=;
        b=YXXyM26Ntlrf9EsODgZxp43qB8eDWieUUiAyNVPbmunBn8GTMPgXdI652iHsOSIxYn
         F3BuGVtzLTXuF9kqUDR7dQM7rC2OpUsz69+aE+TAIPGAViZ2kqfC9kOcbklc4Ij/6OR8
         nXEaJXT4JO6eYG3fmsdZfAq06sTaEvMgazcILSh8/kWOpVl60obe5wxPEEP0N/xqvRYi
         9OK4O2Bp22oC3hQBWzQ470ziByp600jfSvwfPUi7+bi7ihzrC9x/v66l4X6doeqZxTsf
         ++E2nxfz/HsgM9NP9zOIt0OLJHxzct6axM15SCyvqoGfUVBFs6dGi2QK0BNvVCJx7D6/
         VDYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796637619; x=1797242419;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=grNPnJmX1XL/X5B3pCkxQU/bsAwO2xpa/bScX1wXhk8=;
        b=Z9bKtVAGCccnYueYUKxt3/CHNqVA5iUA6g8ujfYLQW6j5IlW1JGKEK8IdL5cVi4SsI
         4MRviVyEZ7wAd4zij482Its7Fo0CE0NwK2PWxIG/QU8VNzdlO1CXkIjxYkIKRfXf771b
         rTAn8PC6X29OrFyJwt9+pLcW+vjrc9SU9UhI404SFOnZjSwJ0TWHxwrhK+SisYAaiDgU
         a3zfDBQvLupReH6QgkNZVoSSab5rUz8v059Hlo9OPtf1sqTwBJoekvOX/p9Chw4DKXx5
         iYcay0UkkVcD1do2sqfsOPE1Y/J38d4Zy3zaSqr1yb77+UclXAZEZTFclVThz6dxVCqS
         0WsQ==
X-Forwarded-Encrypted: i=1; AL+hErH+79Jn/6jViHxziQtm7HhxF5HDqWm3tMJL+x54TMbN7I+JB0cuauhLo+JdUG30W8/x1e5/a2BJDiB7r5I7@lists.linux.dev
X-Gm-Message-State: AB4q+uG/WKh3JvoKPdMixRnVuPS3yLLY60yzW4Eep1Fu4gNNCnj/94rv
	FOq/V3ORiToXt4FHn2jpCBgg63mhIxxwiedZy9j5Q+LJbnlvdZ3NkMy3plZzaN6fQLFZVGhzRiG
	6qOuicuGYJlO4WspmiGz9CVKwbhqn40I=
X-Gm-Gg: AZFdTZd71nJ7GsR54wAvOYcOrXnSj/2qel7t2UyPX8igStr9peKbdGbTOE+EOH13o28
	/gEr54MXIRsWwdVNY7i40oaEaEJYR2H9dXLY/p+XhT5xWafWR3VZNeWUBbJ8ernpVLjhcneg+1T
	lDtJ+P4xka4XTVAxq0HA8hawpIblRhaLYNY2q0ghz5TVvd/TOcOfEWk9DGQmNIvewtomBCZYN98
	afhIrzY2fVxZRxpNl7MrcqDHh+VzWayeqt0ppteE7VNWecbnVkN6nd2bZzRk/pZrdKvzvHKczyW
	+1c1nNbP44uvgGTSW4XOmOUoWkQYBqyerN6elIuNDRpQvFm+4aEw1uSEDFIsusy9NQyGyBhm8un
	LL6vzyOw5McfgMjo2poLAcUlYsDMyIRICFolvQBXtvAvgeRl8zh4oeu7xGQ==
X-Received: by 2002:a05:690c:2f10:b0:8b4:f757:6ff1 with SMTP id
 00721157ae682-8b660d70b63mr44638027b3.40.1796637618875; Mon, 07 Dec 2026
 02:00:18 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261104205108.1041666-1-albu.victor.m@gmail.com>
 <20261105202110.1081296-1-albu.victor.m@gmail.com> <2026112048-dimmer-ravine-ae33@gregkh>
 <CAE5KA-PZzGXhkqwx27LdEFxHv0gHN83p0k4gC1NW0TQqNRyTHg@mail.gmail.com>
In-Reply-To: <CAE5KA-PZzGXhkqwx27LdEFxHv0gHN83p0k4gC1NW0TQqNRyTHg@mail.gmail.com>
From: Victor-Marian Albu <albu.victor.m@gmail.com>
Date: Mon, 7 Dec 2026 12:00:02 +0200
X-Gm-Features: Aa3M54rddF5VLrpTZGMHqTJUJLmUAKvPr2ugz2x4n8soWF7MKzYHW3QveMQdnF0
Message-ID: <CAE5KA-MjuP6T8UWMhhmPP6yg=YCQrtGXz3zdb3V1aCOHGWYmjQ@mail.gmail.com>
Subject: Re: [PATCH v2] staging: most: dim2: add missing Return: documentation
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Dan Carpenter <dan.carpenter@linaro.org>, 
	linux-kernel@vger.kernel.org, linux-staging@lists.linux.dev, 
	parthiban.veerasooran@microchip.com, christian.gromm@microchip.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Ping on this patch, [PATCH v2] staging: most: dim2: add missing
Return: documentation:
https://lore.kernel.org/linux-staging/20261104205108.1041666-1-albu.victor.=
m@gmail.com/

Is there anything you'd like changed, or should I drop it?

thanks,
Albu Victor-Marian


=C3=8En vin., 20 nov. 2026 la 13:44, Victor-Marian Albu
<albu.victor.m@gmail.com> a scris:
>
> I added a Return: section to every function that kernel-doc -Wall
> flagged. For some of them the comment already described the return
> value in a sentence, so the information was there, but kernel-doc only
> counts a Return: section, which is why I added it. Nothing needs this.
> Let me know if you=E2=80=99d like it changed.
>
> Patch: https://lore.kernel.org/linux-staging/20261104205108.1041666-1-alb=
u.victor.m@gmail.com/
>
> thanks,
> Albu Victor-Marian
>
> On FRI, NOV 20, 2026 la 09:16, Greg KH <gregkh@linuxfoundation.org> wrote=
:
> >
> > On Thu, Nov 05, 2026 at 10:21:10PM +0200, Albu Victor-Marian wrote:
> > > Add missing Return: descriptions to functions in dim2.c.
> > >
> >
> > No, the descriptions are there, you just moved them around a bit.  And
> > why?  What needs this?
> >
> > thanks,
> >
> > greg k-h
