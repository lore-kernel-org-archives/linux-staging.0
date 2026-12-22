Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.233.101.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946309;
	b=Yx4z/7+Su3xeog6VF4DDaIrbNPOSDM46qYRfPtdUIr131i2NOXx6zHpzwGxcVeRHnkAg
	 ZLfPCGyRVCj1F3w1pl3DRCF0AdZS7AeNAyzXmgs/pFnldiQML5L5yHZnzkVT3jMaudbOX
	 OF+2R6NVruGsjCeREsjpsDE3VyAuB0RnqvDzgguwKVmfu3GAkZ4u1tPRP3f8lA7CGFLub
	 hfkf2X7FyFU2MFsq6NwtaP4eQWNjWK0jYOiM6ag2r9Y+yHqGPFnP91h531UKfveoJhPUW
	 5cnVviCEDAe5EiPbsm8fggP38KIYsh7gOjy6s5ruY8bXgLks2p/P1ObtDrY8nIxe+Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946309;
	h=DMARC-Filter:Received:Received:X-Spam-Checker-Version:X-Spam-Level:
	 X-Spam-Status:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JsQlDdJjuhgVZKFXwnO28nR6+Jx9y0+XAOZXGWgHS0A=;
	b=nxdItO5kLz08RVLint+UT9zvD21fgG8P7e7pjnMhsaBK4WhQm90an48Ws/L9yrwKjRI+
	 YM/cxR06c6zdJ+88BbxI0dUrDD/U43MTFkp33qz/5F/9eJgYZft7W4ZHv3gis9ROpkpd1
	 45LmtrPwtBP3Xw+4DCil7GcCmhriJUK3R3oRrjns+H+fIoRTGPiG35Xpq26dxwsjvoR8T
	 fLApjDVzZ1aLyl+gVzhNA9+9ggrvkKOKHNsTHaOAdKHZe9ko8bB5KidrVhmVcD0OQ2FMm
	 beHyUaQPT453Gu6ZDD5kcs3ogV3TZQ9vVOtXfeTxfL//TZjLg5gXLNYmxuNwopjzHzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sys-base.io;
	spf=pass smtp.mailfrom=sys-base.io;
	arc=none smtp.remote-ip=185.233.101.22
Received: from leonov.paulk.fr (leonov.paulk.fr [185.233.101.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86109606A31A;
	Tue, 22 Dec 2026 13:31:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86109606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sys-base.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sys-base.io
Received: from laika.paulk.fr (12.234.24.109.rev.sfr.net [109.24.234.12])
	by leonov.paulk.fr (Postfix) with ESMTPS id DEB0D3700F74;
	Tue, 22 Dec 2026 13:31:37 +0000 (UTC)
Received: by laika.paulk.fr (Postfix, from userid 65534)
	id 19FC9B91E8C; Tue, 22 Dec 2026 13:31:35 +0000 (UTC)
X-Spam-Level: 
Received: from collins (unknown [192.168.1.1])
	by laika.paulk.fr (Postfix) with ESMTPSA id EF1F2B91E87;
	Tue, 22 Dec 2026 13:31:34 +0000 (UTC)
Date: Tue, 22 Dec 2026 14:31:32 +0100
From: Paul Kocialkowski <paulk@sys-base.io>
To: Lorenz Barta <lorenz.b.barta@gmail.com>
Cc: error27@gmail.com, gregkh@linuxfoundation.org, jernej.skrabec@gmail.com,
	linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev, linux-sunxi@lists.linux.dev,
	mchehab@kernel.org, mripard@kernel.org, samuel@sholland.org,
	wens@kernel.org
Subject: Re: [PATCH] staging: media: sunxi: cedrus: align arguments with open
 parenthesis
Message-ID: <ayp7tLLkgjOO_1Ai@collins>
References: <ayp0xSla3hptcnmS@stanley.mountain>
 <20261222132249.54344-1-lorenz.b.barta@gmail.com>
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="Mknn19NWDrFVbLWd"
Content-Disposition: inline
In-Reply-To: <20261222132249.54344-1-lorenz.b.barta@gmail.com>

--Mknn19NWDrFVbLWd
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi,

Le Tue 22 Dec 26, 14:22, Lorenz Barta a =C3=A9crit :
> On Tue, Dec 22, 2026 at 04:01:57PM +0300, Dan Carpenter wrote:
> > On Tue, Dec 22, 2026 at 01:39:43PM +0100, Lorenz Barta wrote:
> > > Align multi-line function call arguments with the opening parenthesis=
 in
> > > cedrus_device_run() to match the Linux kernel coding style. Some lines
> > > exceed 100 columns due to long V4L2 control macro names.
> >
> > So, you're just exchanging one checkpatch warning for another...  The
> > original was better.
>=20
> Hi Dan,
>=20
> Thanks for the review and the explanation. That makes sense =E2=80=94 I w=
ill
> drop this patch and avoid trading checkpatch warnings in the future.

Yes honestly this was done on purpose. The single-tab align is a lot
more readable than parenthesis align.

All the best,

Paul

--=20
Paul Kocialkowski,

Independent contractor - sys-base - https://www.sys-base.io/
Free software developer - https://www.paulk.fr/

Expert in multimedia, graphics and embedded hardware support with Linux.

--Mknn19NWDrFVbLWd
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEAbcMXZQMtj1fphLChP3B6o/ulQwFAmsqe7QACgkQhP3B6o/u
lQzzTg/+N5BHRHfnwHfXlJMBekLaeM51zDxRqNuT+0aj0YkxPN2lkBhGgjQarWnj
TNClAdR6QPycBpr+5QuYWoy6OYXmZnngVxg5ToUoW5CzEpxnN7Pxx3vDgyxbwSt2
QEeXFkTz6H9CtIgREdZXtEwgxagdeD2TbRvdV78bZqeZZqyCNCfuOXlfGRbERWco
qabppNR+1relKLu0YdwYERDTXvJEp7FsvWvD/kc2MX+p1mvZt6qUX+Sk4jxdV2R0
dhB0sS43jqhQpCJVtkbT3968ZYJ2Pl1Vi7ekToaJ/iv/nG+O7DElPoYAV8VP4QW/
xMrdK2TFo2C+ljBMX95PUJQSpTp0oBWdPYWdtvncyiUqPPlfbvW8mmXkE07/S2dE
5Zq10EThDPbPTiV2H1fZduB8g7sRurVKs9qykJG0OKKuUmBC1Pb5xelEed1c9DZ0
ifS4EyGvLuEY3vMWyo/rDuKFgQusZdpRsdfGXB9SuCUkHjaIiiUH0rfX6ODnIH0a
uGNmd+sINLobnaN5W18163UctrA6wh4zRNyJpNXkp03Wi/4WqPx1wpoU61zGINuQ
IYSgI7ICI27RsSeeLwd81H3Zzo5quBDCuo6acS4Nb1C6dkAM5tOCkmu6YKG7C/qI
Vg7c9C5cKCRzHeuIYzPTdZ4cNNll7F9YgvPWoJ2RRjN/cfWdHfY=
=sm+a
-----END PGP SIGNATURE-----

--Mknn19NWDrFVbLWd--
