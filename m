Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796822078;
	b=rdlLHW6CJvYkG9SEPzonAGgJ7UiiiPj5/E+FUgDE8TbIU/gwVccx9gtYDOkiXex2iQ9h
	 /V0P/t5auczENKeIXwdDQmeq4f9nvj7PzJxRdOf0t2hni+NC1NT2RZFh+wha+ZIEzCPPB
	 ikUe/F5HFutTXbcrgJMDOfQfI+S/3aNtRrVPMrZ4qrHkmH0JJ1w3++nT4mlgIA1jg4knd
	 XKj0njqN8VThwARtV2Og975LFj9UmpyFwO/FrX+v5JAAu2+dAuElNR4SGTr/zc++nYyRv
	 R24/EZkp6e3DR61u0Yh7GM5C2f1xRRPfWAOVcF2GbGfnWrtRYk9SUOBn+w+/+E7IuQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=b4qAhCX4bvgIFv98M+i0CefRKtO70lu1KdECT034PAQ=;
	b=ZwonzPHcvM3+LI/mLcz+3wbVT7OCSBTgb38L138X0NRSTEHBVEQ1g1snZuvQ3yKwujyO
	 mni1U0myUr/lXxNuxTO3wLE0U3zsPcYc63rQemt1lhKAvJgz2ebzttlA7dU0wDBee8Qvn
	 V+Mn/kBORuPxTzyt3RhBLPWLU0HHnz1gzQ0oUh+yXZsPkN/SdXdqjfM1U38ek/arsU9HQ
	 LTdXQln1wIIdd+GbqlB/iHeJtP4Hzm9cUjK4+c0eH/hb0GFTAMOrLQhsm63I2ZDl+jSwX
	 Ro+R6V+J7wtkybpRA/MIKnQiaBgmOa5ugUyidnTs30I5c9OFMK/EPeN/MF2Go5YEU0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B6JDHlzV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B84A606A31D
	for <linux-staging@lists.linux.dev>; Wed,  9 Dec 2026 13:14:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B84A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B6JDHlzV
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso7419915e9.1
        for <linux-staging@lists.linux.dev>; Wed, 09 Dec 2026 05:14:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796822077; cv=none;
        d=google.com; s=arc-20260327;
        b=VID9q41os/QWBAPsQVL9a1YdJuFwWqPtx79n9fFlmfgKtuJSu0T39YluQ/GMC7bygH
         XnZfCGLCtADU2YCK3+DuTdof4Ver4wLB53GdoAsnsZLCQ82ZrKTLLfuQjXXwSYKINRFZ
         e1dybab0LRHkPYwoXrxMoXQi8IfR465t+MCInsORhzRTKsyLoWYgpr822G16kjwvClcf
         8AbNs41cDUTuosZwv2SP11D6Bwe3NX+QUkfWgYkRuC1Yi9Awit6AOtqAPBvGEU/kJD4s
         NIa1IzIQ2a5gP6LygncTLLz1g1MiyBzfjhQAQLJHEzDTeh7m1U3Y/uojfw9rTI3uVWmB
         CtWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=b4qAhCX4bvgIFv98M+i0CefRKtO70lu1KdECT034PAQ=;
        fh=gWk1nKwo16FA6wnF2DLq9nhFwT+XgrxYZnd5f3A5S30=;
        b=MKIVGhz0+TMOgxNVbm3HA4Zz0qmuSfB5KvwkuFgQ0+CbM6XbonS9B7S/UlDjhUQErk
         O/FkFK67tORWAWS+oreT9clrQZrxf2w/Ljq7KUtYowu7kf+ihFgDAh46FfP2BFK6NmeC
         02b+u6QSUFikeRiZhBfIXWXD5u7Ggg0Anv6LlnhF1EJ5r+97bqxCeSHP+Sj4VpnGnnDo
         cY9DiJDzkspEw3EDgzlIEqjS9HyIifzUTYGUAtMBNPwvKQJG12WdSjfXWqGAyhfo58ve
         biyRn6kdvo24G/lS+UkBs5Q7xGvuf7u09vrzbpm61ptkkPuuMLaLnY5TDHo5S+sgnH3g
         5V3w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796822077; x=1797426877; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b4qAhCX4bvgIFv98M+i0CefRKtO70lu1KdECT034PAQ=;
        b=B6JDHlzVN6i0L6jwx+JYVo3NsS3iMbYbBQUFu563qmU45bdEEEaakfyf0TNgylPDZ0
         6xIiomCTF3ooXO3D3dMBZ8H9aboVjcTT8ozWBYoJTd4FGp5yvzBlETst1VfA6k8aotU9
         HYumUa+/QGnIUONzuSKmv8GJ7ot95wMyqICkO0YKzryH43bb4XgOYRXMapzJe3EGj+xL
         QA1fPy1TYb0vvPaibrFTHhSdwEztY4YMEnuhX7eInwqypSSQi2lU5K4S+A4lkLreglPf
         J4iUY1/RMLI1CnLzuifNEVn8KK7jnGFskckjRRdpxZMeJg4Rqbb2F2f3JAjiOKtyZ+5L
         gLPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822077; x=1797426877;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b4qAhCX4bvgIFv98M+i0CefRKtO70lu1KdECT034PAQ=;
        b=ZK+uikOKA49rXFohij2N6eI6i+2/9gJD2Kg0rHChVX8l7SEZM3QMX0Eg4CUZqCP5ug
         hTz+Oz5PbYDsbtxr76OJaYhqIKxGzsB5FGpd8DpBvbGtP6yaZ8Gjl7olMeitq8CcOPUM
         V3lLJzrEOw/w1d+h2NkmYu2X1zjqFEdTU1lGlA5UPiRK9GBDq+f1euLZ0h8HSzNeDT/s
         bnNaWbyBI3HohLoElcd2f+a0QMQPWOEzGpWnpisoUgsB2ZgmsM9iC+SJEEGIXH0p3zuX
         IfVVk0Nan1G/Ez43ZSNM3Uo+3jPyCOtDnYefVHVbke7rtPSxKf6yxbCCTd8lN8EkeEaX
         p4gA==
X-Gm-Message-State: APuU4Z82hAZe03ebPMak3JsP4w2eCHkUikzXsRPkYDlYY/jSp6OEqmba
	APgh3vwO7tNy6rA1qNO+H86GYM8tvLBpZaDsu9wmFfe6/4pc8Jlfh9Yqrome3PuqQTtViWpNQQB
	ByRgN7rhex0owFxZ0FcpnxscP4RRd/zpeH0IoC6U=
X-Gm-Gg: AZFdTZf4NPOJV0YdVJ3XSvsGE2JuyP7MQOo9jYYvSCl7OGbiMP9MrKNZqRecvFGcrCa
	EGN0sSDp86y/P/FIx5byjyZEOkVcPc6aDgx09DPKthZjgJXKVcVuL/JkcHJn3u3Bm5DH9xICQLb
	EK+S9iL2dYGF4I+xozLZGw3PufkmUL6slYAKXpEtE1dMTufc0cGSxaGPPW/BjKaPVglCeIvogiH
	WzUe7fUR3BK7+bKbVvBoS/8Q+++dBwk07mRqLjZ/ScDt45m5ODRambmLjz9p1dIpmIQoVqsaq2h
	1rLvJG4Jr+nNguVcogoNfB4oFb1/CiKiqYNIPPFWT6E2WgAj+0LZCKEiK4eESwJ8OOHntwIljEM
	Lju257EQICnKDxbPZQKp8cjSZDNdYkSyxm+bYpj/TSV9D2qTqG82Wa4qKJnOLRmhy7Y5tKA==
X-Received: by 2002:a05:600c:3b18:b0:4bb:6f77:1e35 with SMTP id
 5b1f17b1804b1-4bc0ed2ed9bmr59399305e9.21.1796822076718; Wed, 09 Dec 2026
 05:14:36 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209115827.17887-1-adarshchahal5998@gmail.com> <2026120953-blasphemy-pouring-30bd@gregkh>
In-Reply-To: <2026120953-blasphemy-pouring-30bd@gregkh>
From: Adarsh Chaudhary <adarshchahal5998@gmail.com>
Date: Wed, 9 Dec 2026 18:44:22 +0530
X-Gm-Features: Aa3M54p_eBvv67XkGvDLMoM7qB-QW4KZijyKTCcJPvESTNc95NWXifF3jZUa_lw
Message-ID: <CAL=2cVzZRVTLon5AbBVbZDq0nEzXYLrHY-dyPMi_SYxZfeDrKw@mail.gmail.com>
Subject: Re: [PATCH] staging: axis-fifo: use mutex_lock_interruptible() in read/write
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 6:01=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Wed, Dec 09, 2026 at 11:58:27AM +0000, Adarsh Chaudhary wrote:
> > Both axis_fifo_read() and axis_fifo_write() hold read_lock or write_loc=
k
> > across wait_event_interruptible(). Using uninterruptible mutex_lock()
> > prevents concurrent blocking callers from being interrupted by signals
> > while waiting to acquire the mutex.
> >
> > Switch to mutex_lock_interruptible() and return -ERESTARTSYS when
> > interrupted.
> >
> > Signed-off-by: Adarsh Chaudhary <adarshchahal5998@gmail.com>
> > ---
> >  drivers/staging/axis-fifo/axis-fifo.c | 6 ++++--
> >  1 file changed, 4 insertions(+), 2 deletions(-)
>
> How was this found and tested?
>
> thanks,
>
> greg k-h


Found by code inspection of axis_fifo_read() and axis_fifo_write(),
where mutex_lock() is followed by wait_event_interruptible(), leaving a
second concurrent caller uninterruptible while waiting on the mutex.

It was compile-tested only (make W=3D1 drivers/staging/axis-fifo/axis-fifo.=
o
on x86_64) and checked with scripts/checkpatch.pl; I don't have the
Xilinx hardware to test at runtime.

I can send a v2 noting this in the commit message if needed.

Thanks,
Adarsh
