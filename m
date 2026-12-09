Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846157;
	b=wOIuE110jEBsYE4DMsT94TteGyPozk01/Uwm9catzbyeriAg3wTVZfvFOBzXigDun9OC
	 AD8EFkFoyqBR+04bQhAoThOmJ0Dzi/oUxuA60cJFd9iA1tDiAViQyW0QR2NvkNaf5oOz5
	 MbmLTgTBDDJmvfWIkGmBnAT/eDb6K7h558cWREGMV5dCxriRwP+P3aO5XbAVqWoJp1mt+
	 Wl/OiDgf0iMeqNiYAOADAtwTDauEuxlQsO0ICwC0yZI+OJQcqTqUj8oWXZUXnIFTEunbI
	 vn6xinr/GHIGt4ps7NVLyA+GZoBUVOTsYDw2XqtZwkGyCMndAde1ofZvBQTC0IsJSag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kb1LakyCRBy6YN2aVzzjW1Hc0F9L3Kl5E+ky8X2oIIY=;
	b=zIndV/bZQiOaPhZqUnxqozPto5yAcyhQ2jBOYggWiqA+zTAwoVHxps+84/vTHLUgdDif
	 1LFyfMoeUmSZ6LheT8fsM5YU33zvn8nJ0yJTnfY0l8kDWBhqNh1uuQCcGnexrxVnCjR+x
	 rd+8wfI9Np3I2yVyIAFlF+bmQeD0N0wGF5eHHlZIsRVHKWO+MvQU8JVP169BTIhSv9Ajc
	 NUnebO+pYF5kgeQxk1WUoKNNusyYwOm97q4MP4q93BzYOkUh/egmdCQ3izJliJ8fVbQoO
	 Q06JC24m4LeoYSNpyWLAGCPT3qLHKRxOT1ZMk/EKB16Vja/SCPk0Q/1oJuw78vLBIFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eLodugOm;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04784606A31A
	for <linux-staging@lists.linux.dev>; Wed,  9 Dec 2026 19:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04784606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eLodugOm
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1252062f8f.2
        for <linux-staging@lists.linux.dev>; Wed, 09 Dec 2026 11:55:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796846155; x=1797450955; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kb1LakyCRBy6YN2aVzzjW1Hc0F9L3Kl5E+ky8X2oIIY=;
        b=eLodugOmCwWrNLg+2DySIHrCCnzIRjHjD0D4UHm08g3XFFDk6hWme/Av9Ttyxf8VeB
         1xjN7eaY6FDeoUovUe2A8Op+pIeS47ybHn8I31KOJcgrjxrycVMTFUw21twB86uPbgXU
         68fDGb8+QEabHOCH4utZgNBovNL5zUYmlPdYo/U9AU0YcE/XARtFifpnud1UjeRtwqxD
         tM23avPNJ0jOMh4BHpxX93PK04N/itC5Kn9WUbFxvXK+yS0+22VC40I5N7l9YbANV/Fh
         3ECiSBiPVawDRu9zozrXz29hAqKYX5HbZVdHiQJsi7ar9cB29Lc8lvXFgeXQ9EzjmEBD
         knvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796846155; x=1797450955;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kb1LakyCRBy6YN2aVzzjW1Hc0F9L3Kl5E+ky8X2oIIY=;
        b=YoFbdxJAW8zMS9KmARLg5PPEzh6lH157V1k6wddzh0ajEQbCJkMV402WHuW3ouVn1m
         ois0NGo/0j6OHyy6Y6GShpr8bGvN+jY9eZFJjt68cRz8bK1kB51CCCeIaA6xu8E69/Mo
         jvvRYBhdxr8IEqSKosRzFV8Z+L7oXTYl3IkAUvQlj6eT8+7kSUz6p2KDI6cmnkUt0tkP
         ElJfw4idVa1C4Ha486NdgTCc7gXJ1rG7UbXoGgZxn8Ueaq5AZXvESPnSBo0e9YhZfD11
         ffBceP/5R6H5S5yRL2Dj+PNjoMDg3XNFj3k34Nza8O41SZAzWs4BH4Z6U56qxr2dXvdn
         uroQ==
X-Forwarded-Encrypted: i=1; AL+hErHRTZHqQPm+xPTvxwyjTS5AvkLrj7nocLuj9eQ1AVJL5IQOGmdVFkN56L87XzUViL7ENGFD5pNUXXhI4JT8@lists.linux.dev
X-Gm-Message-State: AB4q+uHo7VTWqF4bFNktvqrBr69fgyjyBxBHczE1TvhYJtl1OGe+8yaC
	SiCjF6kK+4ewx64klLMwNlrDJAizGay9TsiuXW9PSlXv0ftUhAZ2/5zt
X-Gm-Gg: AZFdTZfhDcKiR9OSMElulljLOMo58aFIIXhJzM+sEtoCIHJ2jgA312fCoED8cPAL8zj
	oHThDaWX/jOXH0GN+ALsoF3KO70F+9UDlBgmPsDQCiopWif01Cm+So5U4MAOZs6fiKBTUrcMIUT
	kHoGrqEsk97NSuVhIjTti68l+QqexLawnTqxBcUqAbsWKmmY8tMBRgG2/yjBgj0KLA2S1MpDKER
	gXO6SwOTtXCpclvpKJdQH9YY3ZfQJvyXqv/fwGdFrS/8doXJquDIOVAyheB2vDXDGGioaXTuqT2
	Wz9AbOFcSCokoBvveJ8r0QYpyjBeakge9GdX1XpI41Hrjt4RB1tOK8xlldc0Rw5OobcpFV4iNtp
	MG/iyVgMb4LTfvwwfurKIzAOSPyv/cEEP0qduiNomRlhNfpHd+lYGAqBihvacBxijHshKnSYoFa
	JsRKKlyBpdOtOf8SHzHc2kcKBlofSoCazXgv0Fw9vfFp0WzwxxlfxMt9HEHoi+a12WgD7UW5cae
	AjpRZVCHf7xv8d3AfD87PZT4DWd/Dpoj8UvgNlLmaAjsI737uukpk14eB96EJYTXVZk5UczRGCf
	3movBVQ4KXKN8QmIRY+zZkC05Uy9Kk52nBpY9EfF2yvv
X-Received: by 2002:a05:6000:4205:b0:4de:e73b:d356 with SMTP id ffacd0b85a97d-4e04b781e39mr6707913f8f.26.1796846155291;
        Wed, 09 Dec 2026 11:55:55 -0800 (PST)
Received: from Kyiv.home.arpa ([2a0e:1d47:4093:b600:7683:1bc:68d0:66e8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0290061b6sm7913847f8f.34.2026.12.09.11.55.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:55:54 -0800 (PST)
From: Volodymyr Chapman <volodymyrchapman@gmail.com>
To: andriy.shevchenko@intel.com
Cc: hansg@kernel.org,
	mchehab@kernel.org,
	sakari.ailus@linux.intel.com,
	dave.stevenson@raspberrypi.com,
	andy@kernel.org,
	gregkh@linuxfoundation.org,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] media: atomisp: Don't enumerate frame sizes the preview pipe can't output
Date: Wed,  9 Dec 2026 19:55:44 +0000
Message-ID: <20261209195544.11574-1-volodymyrchapman@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <av11D183z21CosFd@ashevche-desk.local>
References: <20261116175750.21905-1-volodymyrchapman@gmail.com> <20261116175750.21905-2-volodymyrchapman@gmail.com> <avwtA3b3XMkGXPfZ@ashevche-desk.local> <20261117175635.11790-1-volodymyrchapman@gmail.com> <av11D183z21CosFd@ashevche-desk.local>
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Andy,

On Wed, Nov 18, 2026 at 11:51:11AM +0200, Andy Shevchenko wrote:
> On Tue, Nov 17, 2026 at 05:56:35PM +0000, Volodymyr Chapman wrote:
> > atomisp only uses its crop path for sensors whose driver supports the
> > NATIVE_SIZE, CROP_DEFAULT and CROP selection targets
> > (atomisp_init_sensor()). The IMX175 driver does not yet: in his review of
> > it, Dave Stevenson suggested that binning, and possibly cropping, should
> > wait for the Common Raw Sensor Model. Once the sensor supports cropping,
> > atomisp takes the atomisp_enum_framesizes_crop() path and this code
> > is not used for it.
>
> Personally to me the above sounds like "we don't accept more raw sensors until
> CRSM will be implemented". Because I don't see the point in implementing this
> hack just because something is pending. Perhaps we need to push people to tell
> what the estimations are for that to appear?

That's fair. Sakari, I see v14 of the Common Raw Sensor Model series
went out on 7 December, including cropping and binning for the imx219.
Is there an estimate for when it will be merged? And would you accept
selection based cropping and binning in the IMX175 driver before then,
the way ov2680 does it, or should the IMX175 driver wait for and use the
new model?

If the ov2680 approach is acceptable, I would rather add NATIVE_SIZE,
CROP_DEFAULT and CROP selection support to the IMX175 driver in v2 of
that series and drop this patch: atomisp then uses its crop path for the
IMX175, and this patch isn't needed.

> > Even with crop support, preview mode would list nothing larger than
> > 1920x1440: that is the largest entry in the frame_sizes table of
> > atomisp_enum_framesizes_crop_inner(). This patch applies the same limit
> > to the non-crop path.
>
> This confuses me. Would this code be still in use after CRSM be implemented?

Sorry, I put that badly. Not for the IMX175: once the IMX175 supports
cropping, atomisp uses atomisp_enum_framesizes_crop() for it, and this
code is not used. Of the other in-tree sensors on the non-crop path, the
staging ov2722 and gc2235 drivers have no mode wider than 1920 pixels,
so this patch changes nothing for them. Today it only makes a difference
for the IMX175, which is another reason to fix it in the sensor driver
if that is acceptable.

Thanks,
Volodymyr
