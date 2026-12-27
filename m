Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798374686;
	b=uCPeJ7V5bT7ePuyxZqYPBL2e+j6pXoyjVyANY07B67IwegQWpLsFnDECip486d45vM7B
	 GSEG6CjRj8ciElGuk0Z2V6cxTmv63MvzNIeEpxDUHshMRpqhOKS0PG4TJ9EK1jesoGuQY
	 mKnJjTZGipm02efFxEW5vTr5TRoHoc+m+B4+5Q2V9J69K4BOGc7w/HmXqyG3twNauuiiW
	 PoVzsSxmCPpQ++7VLoYoyA+63Y719uHDJxT1EGlCIEZOS4f2Zuj7DcVUJDcLVxjoe/yB4
	 XAjAD8qFRsWdZqLTJFDTCOCQik7Lk8yUIWh62viWLbTylCtMqPFUqnZK/EGni5UTmiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798374686;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=5IfgieE7I1nR/mFZZf3GuOYpMSVE5qcPxRUYXeItFuw=;
	b=xHvvzY1QfC1vWYdFrry5JzcjX242oOX3vxBkWBswjxlitKs9ywiO8XHVNYvOHznn0xQM
	 jdtj6xhAhI+uMCF5E3D3D2s2VHdNtoNCPYt2opKY+tCLS4Q1LdBbvcBHFU+GHhWQXzPPr
	 K19SLOs+iLNTWoS12UkgYyWMf54zSFF6Xd9tys5rVriNz4LmvlkBVtzjsjx9faPV1QT7Q
	 +qF9XMVZ21UallDAid4U2v86gXL/evAquNPU1E4RIOnqWBguDe+8LAODageApaQpY91mf
	 XJy5r/mWJyl3+PMi3ujKGRoiwXNLdCbp3znu2mdT2psfVX03EyJhBH/GBBv83TLNwYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OOwwqFpc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1864E606A31A;
	Sun, 27 Dec 2026 12:31:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OOwwqFpc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DB201F000D9;
	Sun, 27 Dec 2026 12:31:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798374685;
	bh=5IfgieE7I1nR/mFZZf3GuOYpMSVE5qcPxRUYXeItFuw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=OOwwqFpcxENO0GdlYXtIllOXreMghKkJC977iu3FpmYrrShR6NaadmjrYHb9dBmrJ
	 d80hkuMv3MmtUH64VLpf++fPlI5rm0u9LF21hNfzAIi3EraL4hHwiCq/Um5E8ieR06
	 m5fQ5u85qZ9Ud89DXyxe9kkQAynG46hfMBDjRRjbmFcJ8SSObO7oRp8uKuvQGX4UAD
	 qGuv6ZvFyf5WsO54XC420lueJcMVkH3fsqkNKUCdRFM/piKvMoWoOmXX+Hz7Mq2Vvz
	 hEs5WuXVd7BWaEKsssax4/QeHK8EgrWEbuXE1QaPNlit1J7lhfDFhpNEHFJvbiO4hq
	 Hvga0PTG3eyBA==
Message-ID: <9a8dcfd7-3895-4f78-ab14-5cbd7358e619@kernel.org>
Date: Sun, 27 Dec 2026 13:31:21 +0100
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] media: atomisp: ov2722: Report SGRBG10 consistently as
 media bus code
To: Volodymyr Chapman <volodymyrchapman@gmail.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
 Andy Shevchenko <andy@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 linux-media@vger.kernel.org, linux-staging@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261116173143.13584-1-volodymyrchapman@gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261116173143.13584-1-volodymyrchapman@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 16-Nov-26 18:31, Volodymyr Chapman wrote:
> ov2722_set_fmt() returns MEDIA_BUS_FMT_SGRBG10_1X10, while
> ov2722_get_fmt(), ov2722_enum_mbus_code() and the format initialised in
> ov2722_probe() all use MEDIA_BUS_FMT_SBGGR10_1X10.
> 
> atomisp propagates the code returned by set_fmt() to the sink pad of the
> CSI-2 receiver, but link validation compares that pad against the
> sensor's get_fmt(). Since link validation runs on every stream start,
> the mismatch makes streaming fail unconditionally:
> 
>   atomisp-isp2 0000:00:03.0: Error starting mc pipeline: -32
> 
> and VIDIOC_STREAMON returns -EPIPE.
> 
> The sensor registers atomisp_bayer_order_grbg as its platform data, and
> because the platform data sets an input format, atomisp configures the
> ISP's Bayer order from mipi_info->raw_bayer_order rather than from the
> media bus code. Changing the platform data to BGGR as an experiment
> produced a nearly colourless image, while GRBG produces correct colours,
> so GRBG is the order the sensor actually outputs with this driver's
> register settings. Use MEDIA_BUS_FMT_SGRBG10_1X10 everywhere.
> 
> The Bayer order does not depend on the platform: the driver passes
> atomisp_bayer_order_grbg to gmin_camera_platform_data() itself, and the
> board specific data which atomisp reads from EFI variables, its DMI tables
> or ACPI only sets the CSI port, lane count and clock. All three sensor
> modes program the same mirror and flip settings (0x3820 = 0x80,
> 0x3821 = 0x06), an even horizontal crop start and the same vertical crop
> start, so they all output GRBG.
> 
> Tested on a Lenovo ThinkPad 10 (20C3, Atom Z3795, BIOS GWET50WW 1.50)
> with the ISP configured as PCI device 00:03.0, using this driver built
> out of tree against a 7.2.15 kernel. Before the change VIDIOC_STREAMON
> fails with -EPIPE; after it, 1616x1076 YUYV frames are captured with
> correct colours, and YUV420 frames in all three modes (1916x1076,
> 1616x1076 and 1436x1076) have correct colours too. v4l2-compliance on
> /dev/video0 goes from 8 to 7 failures (the streaming test now passes);
> the results for the ov2722 subdev are unchanged.
> 
> The problem was found, and this patch and changelog drafted, with the
> help of an AI coding assistant (Claude); the testing above was done on
> the hardware by the submitter.
> 
> Fixes: 1c3432df2339 ("media: atomisp: Call media_pipeline_alloc_start() in stream start")
> Signed-off-by: Volodymyr Chapman <volodymyrchapman@gmail.com>

Thank you for this patch, I was just debugging the same problem
while quickly testing that the ov2722 sensor on an Acer Iconia w4-820
still works with the current code.

I plan to convert the ov2722 driver to a proper V4L2 sensor driver
using the new v4l2 mode-list based sensor driver helpers / framework
which I posted yesterday:

https://lore.kernel.org/linux-media/20261226114140.45586-1-johannes.goede@oss.qualcomm.com/

So the plan is to completely remove this driver (replacing it with
the new one) soon. With that said:

The patch looks good to me:

Tested-by: Hans de Goede <johannes.goede@oss.qualcomm.com> # Acer Iconia W4-820
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans



> ---
>  drivers/staging/media/atomisp/i2c/atomisp-ov2722.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/staging/media/atomisp/i2c/atomisp-ov2722.c b/drivers/staging/media/atomisp/i2c/atomisp-ov2722.c
> index 2a8c3ee77..4d0ab2555 100644
> --- a/drivers/staging/media/atomisp/i2c/atomisp-ov2722.c
> +++ b/drivers/staging/media/atomisp/i2c/atomisp-ov2722.c
> @@ -711,7 +711,7 @@ static int ov2722_get_fmt(struct v4l2_subdev *sd,
>  
>  	fmt->width = dev->res->width;
>  	fmt->height = dev->res->height;
> -	fmt->code = MEDIA_BUS_FMT_SBGGR10_1X10;
> +	fmt->code = MEDIA_BUS_FMT_SGRBG10_1X10;
>  
>  	return 0;
>  }
> @@ -851,7 +851,7 @@ static int ov2722_enum_mbus_code(struct v4l2_subdev *sd,
>  	if (code->index >= MAX_FMTS)
>  		return -EINVAL;
>  
> -	code->code = MEDIA_BUS_FMT_SBGGR10_1X10;
> +	code->code = MEDIA_BUS_FMT_SGRBG10_1X10;
>  	return 0;
>  }
>  
> @@ -976,7 +976,7 @@ static int ov2722_probe(struct i2c_client *client)
>  
>  	dev->sd.flags |= V4L2_SUBDEV_FL_HAS_DEVNODE;
>  	dev->pad.flags = MEDIA_PAD_FL_SOURCE;
> -	dev->format.code = MEDIA_BUS_FMT_SBGGR10_1X10;
> +	dev->format.code = MEDIA_BUS_FMT_SGRBG10_1X10;
>  	dev->sd.entity.function = MEDIA_ENT_F_CAM_SENSOR;
>  
>  	ret = media_entity_pads_init(&dev->sd.entity, 1, &dev->pad);
> 
> base-commit: 3fc9303dba01676c2090768126e5327e341b7761

