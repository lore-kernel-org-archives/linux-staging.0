Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796047914;
	b=SghTM173FpShz3MkYsiGAlevYovU1ZlCDwUf+7aTLmDnuv4QIV1SM/Uy+IZOwelTd0mb
	 t1IQzG1WJPxqR+b8DaNrZEv36Gcpf+RezTWdIiLUc1HsVEglYGhFtkhEzstlvcdu58az2
	 +qLoxu4IwB0muY3uswiu1gikw+qOorJCOVPg7mY/EkvqQYqToD7iKYMUNrCCBViaFK/pr
	 Aj9iwEPk8qwZrVlSRi0dnyca3jUHlgqHTcqbgcP0Z9KX0ujZ1MXwkGV8W66jZS3GktSId
	 CBb+CMUruAsjAbZ+M+PAfKmXyXV1dJT+ZoNBSVnyB//y1XLLN8zafYhhPKqvKkM5OSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=txE+KIvmET6jDw64FZUG+RAJHxRmmjZPVt+E+jZ+KrI=;
	b=v9em4CU/3wtoUtqcW5g5OLT/Jke68N0oRMtkiXG4GtoRvIhThuK2PKZtvud6SAZwkxpC
	 d6ptfQd34Zjs/cG5/jqkovJqBWoyNeAr8sVElYtY/itp4VHjgH+ik+9xwgroyE7+m22un
	 5VTG4N7VW4eb0jJYj0MO5R6M54atmo5aOL0AI38O5OBNOMeatDr0ZHB3k4dGEd9pHtXBt
	 BFMnKkPX2aa9BYy3YQco+lBke4yw+VFk6l58wKOZBnYhknT2RM1BpxhWxbp51QPbrDiNY
	 SYuTUqmot0Ewy0+mFewB/DTMIjsArg5ZzcUES5DdI6VYSsgjLoDMPiZlCkX+dgbavkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iO8o4rHD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA07E606A32F
	for <linux-staging@lists.linux.dev>; Mon, 30 Nov 2026 14:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA07E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iO8o4rHD
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67da69e7c31so11572415d50.3
        for <linux-staging@lists.linux.dev>; Mon, 30 Nov 2026 06:11:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796047913; cv=none;
        d=google.com; s=arc-20260327;
        b=nGArNvdiebQoWjRWgOTkvfT7ucfrTyiLCXaAerBM5311PROdQVvBsNIxDt1Qmahnri
         UehFmS/FQ0x68m2PAX5mkTqwe+E8B/6Npjs9nvsf1Iecb4RVbbNpT/srE5ajyau25IOA
         I4HfyBFLa1rLJMAFKW2bISmARwc4KaW4uafIyWVc0rJrVKEV1I/hZgrYMeW2u6Vuatby
         OdUSTdI6DlBIMsdxJMw3KA3ATa099A1LPgBcMuYOSLo0If0hOfz2bNlE9DEIQ8p4MVd+
         E31b7qSIu0Demq92Zl0Y8nS32dVwNXgI3XkpQwZlROGmClvChPNehXTYM+HWuthThfQE
         CJcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=txE+KIvmET6jDw64FZUG+RAJHxRmmjZPVt+E+jZ+KrI=;
        fh=1CEUa3BHSE5QtvRfhVq+v1JQ+KbCit0XS33WzpeFHkI=;
        b=M2Xa25rDh0gjvaEcRn9Gb9xQcfOB40NWl1GRF3N+dklftztcEi2lx0lyVzjTXCyBY/
         F2IUte3pZwteRT1xVZfsIxnKbTGOzPi770SRWY1QlVXYB/VtsELTE4boFd3KzWuFK61Q
         qDBywoayXohcsERvzQnaLiNZAXHnR8yqL+BOA28lThGYBPMObdHguU9J1f2W7AslyRCZ
         /+7wPTYbxbrleyzPkJbYO06zmxwRmPn9Lmd27dwACexnHLcX8tHQ+pBtKQuL7asLOhW0
         /oMdDjgV1yls/vMPlmu8Y7pDutTcRjwOIm91OCPQUyCvnjh0Es000k+xC1u0csnDb0zL
         jH2Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796047913; x=1796652713; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=txE+KIvmET6jDw64FZUG+RAJHxRmmjZPVt+E+jZ+KrI=;
        b=iO8o4rHDSeoaDVSonpAp0TE/MffmShqo7twsw0c42AbhAnRGDRifQKAOfMiVIbkdFU
         32mIaYR7qyRt8WyPmj11GTPZv9A5QI2imhUCd//aMB+Lv0ItYDgi2dB3CeOQTedJMKp9
         rWcv2gggjJsE6KgYboT1qE8Z6fuqQ3VbRkImNmbhoY2whiQec1BWSqG0y0x8VvpdVaXT
         blJBZxB74neD+K8VvPBXfTE9kzMgGoEPjJNq4khx7Toz6XTu1KwKTYo9TGkglzQU7wbj
         jSc0LcZEd5ZkvtUgtAp1bAlJolgzM0jXcpRKHhFJVuj6TLuaxsLEcIov/BX0KuZ05RzF
         5djg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796047913; x=1796652713;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=txE+KIvmET6jDw64FZUG+RAJHxRmmjZPVt+E+jZ+KrI=;
        b=YZolfRdUb5odJ7gVy6SbEsmvrVA07EIcBAl8h3/nyqXvpiLVumvvGpNEt/dDIuuvQX
         NKMZuqhZlT5Sy7OWqlga3rZtbgBH9X6tgsJhKWUJ+jR/RraC0HGJ2mIeWkC6sNo7+iFq
         OIDwotVvgCP6UfFGg0e8njgytV2d5kYiKPjfiZdIfLyd69qPBaDHjyVS2uRBwqxxXevo
         o4BTpAXxV4RzYT0lRtMc6s1VEUNlbWMhzgE8j/4MyrxvSLTZZmH7e3432UkCi6toAtnz
         lVTqSKMSSlWifVCVF8kZjogsYVzFqesBVeeRK5GVQYEIPkXr+WI4u82PnIsq2tFKQ5Wg
         kK0Q==
X-Forwarded-Encrypted: i=1; AL+hErGEGDlgrfA0NAeql5n4EnbteAdn4bThBTuaAkf2q0vzMZiZoMpn4TmU9DowkO88crxaHgE4vcnI66drgB33@lists.linux.dev
X-Gm-Message-State: APuU4Z9LRXXyvtBQn+rS/vwofx9KGObpSLFhsML3/CdXvwzvGw7rz34q
	ejtdUfFULEYPu+e3615SDQ3FZ8M1vDr1ChHHOgtjh0VwDZHPIbeWsEkt6hIzwYPI5ouYOKGZ/et
	F0Fi37WeuubiarZ4g0PbeECeV8KYeQQU=
X-Gm-Gg: AZFdTZe/eeW65UhASvH5PivhCebNaPcKzm5zxvoXCECCbwmd5zhYKHXs0ghFTz5wd/N
	jmrwoZpVS5wEtAXaYjU78GKBYOa0ZOcfZDRNr+EQKhRmR+NJAadDmcgGq1OnkZOEak0VL47TjMW
	jl1+4BCEKZngtCaYo8l9Hd/1oZlAamtUpdG3jxPNJScJiI/5+zxy11YMzM2QeQOQ7qKQMljdZwz
	IsvOAPzYgK9YcVOMQDWp3vDGpLAzC9V2iNVsrgmL95a1Ecf3+5YVzLyew+kGetyj3dvRER5Hl+5
	edozNZX+GlN4d7iSEQvPgVBALYRT2AlHLORjT4d20IXW46QtUDYOCtecSf647k9++BWlr3N/gQP
	mN/2aI+CZQ5+l1tiQfICj2NZ5ySEejQhMApiy9Q==
X-Received: by 2002:a05:690e:191a:b0:67d:eac4:6562 with SMTP id
 956f58d0204a3-67df44fed1emr16101382d50.97.1796047912967; Mon, 30 Nov 2026
 06:11:52 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261129075921.2897492-1-kero.io.frog@gmail.com> <2026112903-diffusion-babied-69aa@gregkh>
In-Reply-To: <2026112903-diffusion-babied-69aa@gregkh>
From: IO KeRo <kero.io.frog@gmail.com>
Date: Mon, 30 Nov 2026 23:11:41 +0900
X-Gm-Features: Aa3M54ohm7Yc9KtxNQPBvaqT9TmQWbzvbKpBc-1d042tAOuu09G-P8W_-cD-8Rw
Message-ID: <CAM05N7KXrGfUYR+qWVz2Fr3oJEXBkBAkJ2piArCaKAMMq5pDKg@mail.gmail.com>
Subject: Re: [PATCH] staging: axis-fifo: flush the whole packet on RX read errors
To: Greg KH <gregkh@linuxfoundation.org>
Cc: ovidiu.panait.oss@gmail.com, linux-staging@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 10:52=E2=80=AFPM Greg KH <gregkh@linuxfoundation.or=
g> wrote:
>
> On Sun, Nov 29, 2026 at 04:59:21PM +0900, Akito Nakano wrote:
> > axis_fifo_read() flushes the remaining packet data from the RX FIFO
> > on errors so that stale data does not remain for the next packet.
> > The number of words to flush is computed as
> > bytes_available / sizeof(u32), which rounds down.
> >
> > The RLR register reports the packet length in bytes. Packets whose
> > length is not a multiple of 4 are valid for this IP, for example
> > when TKEEP, the AXI4-Stream signal that marks the valid bytes of a
> > beat, covers only part of the last beat. For such a packet, the
> > driver reports "received a packet that isn't word-aligned" and
> > flushes the FIFO, but the rounded-down word count leaves the last
> > partial word in the FIFO. That leftover word is then returned as the
> > first word of the next packet.
> >
> > This was observed on Zynq-7000 with AXI4-Stream FIFO v4.3. When a
> > source whose last beat has TKEEP=3D0001 sends 29 bytes, RLR is 29 and
> > RDFO is 8. After the failed read, sending the same packet again
> > gives RDFO=3D9 instead of 8, and the first word read is the leftover
> > one.
> >
> > Round the word count up so that the error path flushes the entire
> > packet.
> >
> > Fixes: 82a051e2553b ("staging: axis-fifo: flush RX FIFO on read errors"=
)
> > Signed-off-by: Akito Nakano <kero.io.frog@gmail.com>
> > ---
> >  drivers/staging/axis-fifo/axis-fifo.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/drivers/staging/axis-fifo/axis-fifo.c b/drivers/staging/ax=
is-fifo/axis-fifo.c
> > index 233d2b153934..96653e4afa3d 100644
> > --- a/drivers/staging/axis-fifo/axis-fifo.c
> > +++ b/drivers/staging/axis-fifo/axis-fifo.c
> > @@ -145,7 +145,7 @@ static ssize_t axis_fifo_read(struct file *f, char =
__user *buf,
> >       }
> >
> >       bytes_available =3D ioread32(fifo->base_addr + XLLF_RLR_OFFSET);
> > -     words_available =3D bytes_available / sizeof(u32);
> > +     words_available =3D DIV_ROUND_UP(bytes_available, sizeof(u32));
> >
> >       if (bytes_available > len) {
> >               ret =3D -EINVAL;
> > --
> > 2.43.0
> >
>
> If you have this hardware, any objection to moving this out of staging
> and maintaining it in drivers/misc/ as a real driver?  I don't think
> anything is "left" to be done with it now, so I think it can be moved
> out unless someone else has any issues?
>
> thanks,
>
> greg k-h

Hi Greg,

Thanks for looking at it.

I have no objection to moving it out of staging.
I have the hardware (Zynq-7000 with AXI4-Stream FIFO v4.3).

So far I have only tested the RX FIFO read path, but I can
help test related changes if that helps.

This was my first kernel contribution, so I don't think I'm
in a position to take on the role of maintainer myself. But I'm
happy to help with testing where I can.

Thanks,
Akito Nakano
