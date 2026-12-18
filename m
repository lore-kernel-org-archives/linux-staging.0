Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580264;
	b=ru5Evbvb5Lj56JwqBfTi/RCgNXYyXLXJIlJGhz0ZezF+OlFd4w6Gr6FHzpI5NZv21yaN
	 SPPe5yP78OPEs1SEViZ8FrwiDsbS/vNrp2u6N9v1+yC6Drog/xb5Ab53YVlJiq6qcn+pN
	 XcxlPXjiVGHlJarDa64t3qE4ahCnHAoYY/q9pvQNH6X7rDF6BjCLUHdJP7QwsMLTRWnxr
	 xHFCF7+aYR4vN9Nm7giC2ktjCIiGK2GW8cMXmrPZJfB37myGQKbhQweLryXtQG2xehR3V
	 zS+X0yn0/0duEkke9t32sAAEmsdiOoSCB5ELe/K3txYVhJYfDc/HGPXDz700YjbmGsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=YeO/lhf7LBZKyjJLYXPB5qeCQckk/lp5mbGnQd+g8k0=;
	b=ria1EYQf/pbsAzhIgu0L1TAL+EqohGBrsraOBWtt9OrJeRCsrsGr1ZVwQ3pxrVtJUjB+
	 3u87eumNce9+Eiy3mloA4WOK6hfgolKPwHkaF8qtJqC+0abD66J8IF4u36ix/IakgWlwS
	 /QMYrdgNrFxP0jOduSYNvodiyoDzF8bFVCtMIu3skf7/oxJyXWpYeWRqHFDAQ5Ibllah0
	 Ue00rDl6lO6y6orXD1qlQ8KHw8H5+pM0zqZPPKbHYzSsxcE7fhy9Y9OMcEs4U4n50tKf1
	 TKrlmSy9ZDkQTyJ1Rp4oVy8leCVLsOAUBussv6TIFBZ2aChuLLDix7BsdB2Tt2Zoajw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SHUDLb1p;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2321D606A32D
	for <linux-staging@lists.linux.dev>; Fri, 18 Dec 2026 07:51:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2321D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SHUDLb1p
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ed488691d9so260546f8f.1
        for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 23:51:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797580262; x=1798185062; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YeO/lhf7LBZKyjJLYXPB5qeCQckk/lp5mbGnQd+g8k0=;
        b=SHUDLb1pS/y/49bQDxNMBzC0Do3UFAKTvWSGErF2gMvDPNxzMusMjQlf2CkY61ubmt
         xKD2THoVoNs98Z/ZzeXqZfe0Zf9Ev87mOlrylY55Ua4la6R4s2g9cpCBMRF8s/asEz1/
         fvViiByEdqHBNSm3o2CK98P3w4kcOX1Ql9U0rD13EPKbHQvs3Z9iVNU8glReipzDQhIw
         GBMFFTfsjo1Vf19DVJbC6d3PDHG7tfVPl+5ZY73C2XZmQZfi8GLCOLRXKTcX3w+qpPaZ
         r6CYlrACf9I9oHeic+3sRB54GLpd2zmS+Zu/yXxqo+Fzq5XSIPAta++LNly1NOml/WIw
         FrJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797580262; x=1798185062;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YeO/lhf7LBZKyjJLYXPB5qeCQckk/lp5mbGnQd+g8k0=;
        b=Wf5djf3VMymbtDS4EGpx/YZXF+7Nvizr43Ax3ztXdsdIlEa+4eZWEC7lVF1Dk9tzTv
         LFXj32oCClyfPkkC7L2VMvtl3w7EiHEHP+PGLjlCty1MA3/L/t1ZeJ7yC8csWbW4wSw4
         xfP4IGZI2zzP2Ofr9+vG9FxchxjipM5Tfi+WwdpyHrxDKoBAFFCkXO1RB6klyyQHneDt
         B/OY5EpEXB6Ah8HWXRcVdoBceyPqWM7SOwspzlwbcxqL/2yJVwACLyXBYk3MTuxRVwP/
         DEJUBTERN1qVMgfESC8tYwoDkfsR+Duc67nH/6y1XvCEYBC5YrJZ/t3MG9Q/NVEbDFRV
         nyPw==
X-Forwarded-Encrypted: i=1; AL+hErEHF1/R1vJsG4out6PEstewjNfqLeliL8FzRmdt0vo62Z0G7zFMXcENsm8Bzt9pQgGQzq0s4Xz1KAaW8PP8@lists.linux.dev
X-Gm-Message-State: AB4q+uHgMCy99ZvujUnw1OD1+8gmPwQ3lqkL63cnBVKH7t1fgZbjsurG
	x6/e99zEpO168Gl//TJNCSWjLZTFC35LAC0ebSf58SgvnmTbxtejlY7x
X-Gm-Gg: AZFdTZdaNpiVsAJlvbbkz4M85BfLnQiOF8ZcEbCn+jyenzQDI2RRmpCX2vS/56r0Ag6
	Xt4B4JZB4KEwLU8okBZVJ8Gf8uXazM+/NOe3z/04GUur5k54JEx6GAe80SCBFRi0OhJzMFGzYQU
	y2huijHZjmtWRi08oG/iVjGzKHqLjG2NfbHo5YsOONK4g0LwX+91XVTqMVVOlRcp9uZQ9/QDDp4
	kOuZjdJ/GokFiNJ28eOJIoKDjKrwhMCYAFyKCqjV9mEtc7dtQFzQwzD/Lbyd2l8sFG3BU2fWWDF
	Q5uM/IYwPi6Nv60rNx04/EOBdn3+N2ZDdini65TmswrOwDiuQ9CjOsiBquQItqIVk+8Zpq7x6lE
	W3gVMXgBxmgRMMaT9gDCJ1w+bslOsGSgmFXztaa+Y5lQPTdLGk97hStjB/6L4UgJyrr+k+T2d3o
	uqihNp3jStS2DlWECVxA5k/BOPvrwZmzGFXZkpezS1gnM7G1DfNN8JxEubyjDGPWdffBbTc8jw3
	Nbt45n/qnJcK39mXufi8pH/atR0DrrytCSeSfHtiJV+DPVUiKQ8ptUPN9AR9+27/+Tgxwx0R/EL
	C1KOjHukSggJ7P0CDTU97hSn5BFeYrzNLGFypvBFiuRsyOV90Te5tJwpLkNtab0GvM+nBl285iW
	TMuEyFDrumLKafzr28RTWkE32UTvMZQ/Wia/+Ak/S9ngX7xTtnEWQvsFpSY7ArKUBRT2XuH2P4W
	OoUu44+chmlvzh0CZIY7ctYjLNpNsvGb0bPo8i
X-Received: by 2002:a05:6000:2201:b0:4ba:a47a:f21d with SMTP id ffacd0b85a97d-4ec1ad4df4dmr7581478f8f.1.1797580262118;
        Thu, 17 Dec 2026 23:51:02 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ebec508575sm9351874f8f.5.2026.12.17.23.51.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:51:01 -0800 (PST)
Date: Fri, 18 Dec 2026 10:50:57 +0300
From: Dan Carpenter <error27@gmail.com>
To: thedirtypanda001@gmail.com
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-media@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] media: av7110: rename enum av7110_osd_palette_type
 values to UPPER_SNAKE_CASE
Message-ID: <ayTl4VUQimugTYuX@stanley.mountain>
References: <20261217-kernel-fix-av7110-osd-palette-enum-v1-1-2d84a92cbbd8@gmail.com>
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217-kernel-fix-av7110-osd-palette-enum-v1-1-2d84a92cbbd8@gmail.com>

On Thu, Dec 17, 2026 at 02:33:57PM +0100, Jessica Höck via B4 Relay wrote:
> From: Jessica Höck <thedirtypanda001@gmail.com>
> 
> Rename the values of enum av7110_osd_palette_type (NoPalet, Pal1Bit,
> Pal2Bit, Pal4Bit, Pal8Bit) to AV7110_OSD_PAL_* to follow the kernel
> coding style and avoid CamelCase warnings reported by checkpatch.pl.
> 
> Signed-off-by: Jessica Höck <thedirtypanda001@gmail.com>
> ---
>  drivers/staging/media/av7110/av7110_hw.c | 11 ++++++++---
>  drivers/staging/media/av7110/av7110_hw.h | 10 +++++-----
>  2 files changed, 13 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/staging/media/av7110/av7110_hw.c b/drivers/staging/media/av7110/av7110_hw.c
> index b0bd7666d48b..af308fe2fe41 100644
> --- a/drivers/staging/media/av7110/av7110_hw.c
> +++ b/drivers/staging/media/av7110/av7110_hw.c
> @@ -769,9 +769,14 @@ static inline int CreateOSDWindow(struct av7110 *av7110, u8 windownr,
>  			     windownr, disptype, width, height);
>  }
>  
> -static enum av7110_osd_palette_type bpp2pal[8] = {
> -	Pal1Bit, Pal2Bit, 0, Pal4Bit, 0, 0, 0, Pal8Bit
> -};
> +static enum av7110_osd_palette_type bpp2pal[8] = { AV7110_OSD_PAL_1BIT,
> +						   AV7110_OSD_PAL_2BIT,
> +						   0,
> +						   AV7110_OSD_PAL_4BIT,
> +						   0,
> +						   0,
> +						   0,
> +						   AV7110_OSD_PAL_8BIT };

Do this like so:

static enum av7110_osd_palette_type bpp2pal[8] = {
	AV7110_OSD_PAL_1BIT,
	AV7110_OSD_PAL_2BIT,
	0,
	AV7110_OSD_PAL_4BIT,
	0,
	0,
        0,
	AV7110_OSD_PAL_8BIT
};

I don't love the names.  They're quite long and the only thing which
is different is the number 1, 2, 4, and 8.  The numbers are in the
middle so your eye doesn't immediately spot them.

There is no reason to put the av7110_osd_palette_type in the .h file
if it's only used here.  So we could get rid of the AV7110_OSD_
prefix if it's only in 1 .c file.

Or we could just put numbers and comments directly.

/* The bits per pixel is "1 << index" or zero for unsupported. */
static enum av7110_osd_palette_type bpp2pal[8] = {
	2, 4, 0, 16, 0, 0, 0, 256
};

regards,
dan carpenter

