Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063456;
	b=U+eeJx92S6EZgFloH8wLx53vDV0SwhmlCw7+U4gJg5RMksaN/zYOUAG3GMWMVf1pIpNk
	 Q/aHQWg0/zpzS82VHqRK5sy/XoKBv3C4jRRFXMILRorXop6hEiUh6BJwewmPfqPXUQ7E9
	 RuDDzezjroNsicV1C2rpnNQnbHzcbbt4RUkZQrKIdZ7bVsNQFeH9aL+R9nI8Pc+je8YSo
	 95YqnSp45fVzGa0KMViI2740prlrjgHIx58gOcdVWJTwCvQZZcayD7qEODeg3YFibaku+
	 8NWZ5y5qaekvEAnvPjIAL4xY0aGj7jLoSUslvGRET1fKT1EN51Dehanw8F41TJqpfZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063456;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ypRiE0PLvbTeq0QdpuL4F82eua+irtMLo6liIvLgDRo=;
	b=doRn4+17ZLoZub0RB17aSsiYbMQ2HyZ0Q0qF0JOow1QNGBgzD2O6kJ8r8BMOMUitplH2
	 1oU3rQFCzb5Fj0cp5bZU4sAIU+ZOA1tKsRPhLjVJ7z0vuzgT+p9IZ8EBtfr2tg+DOfHW2
	 6RugHZf+rgWgk6oEoY27X2mGdncWanJi/Llrk4fYSbneBQZAwF0D1atngHZAGwyDqSx/S
	 QnpKYrH9bU8y6pAshY1Kt2vVNtA15PgPcEi47ea4StgDsv4ppicaMHGXa0YWmK8xxYpZ2
	 YqqU/1ReLV+Pre+7yYh306RIHGbSmmqDIdzRbUISSQteL29uQLiBOkdUDS92nSPWVSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=nVJ+T8kf;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E0A606A6A3;
	Mon, 30 Nov 2026 18:30:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46E0A606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=nVJ+T8kf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063453;
	bh=nFClxUwbnOdzmlCGidSVdJlPkyqaBDGwQfTpb49Z1Go=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=nVJ+T8kff9Da7tM+VqcNFkZUv6ZuqDmUVzGECP9F7rcNIdfK9I174q6xv7mZrFGQh
	 mCEml877tUqjK7N0Sfc7fIDZsG7BXXtx4cWWJYRoNUB/O+HJ66+8dYhZ1AgrauQKWK
	 j+Kw7vNd8BLlzhu6vsIEbBCTWito/21LY1WB4UvfgKoAgTOqgVYo4YdQseKCJSvqpf
	 /0eV7kmZVL8blQwv97IReRLYXdYqngyfJ/MxrXsNxM4IENoo3Sa9rOsYT8chtY/JwJ
	 7BFbup0luBqmU1poR348oIyFF4ec+TaYus1ak3tMxtXcBg95HjoZ7sUIpGi7c4iaIU
	 Rqu4VevvvMkoA==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id A52D417E09D8;
	Mon, 30 Nov 2026 19:30:51 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Maxime Ripard <mripard@kernel.org>,
	Paul Kocialkowski <paulk@sys-base.io>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Samuel Holland <samuel@sholland.org>,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 00/11] staging: media: cedrus: assorted fixes and VP8 4K support
Date: Mon, 30 Nov 2026 13:29:40 -0500
Message-ID: <179606297703.348956.13747067359938559619.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261109175016.42061-1-jernej.skrabec@gmail.com>
References: <20261109175016.42061-1-jernej.skrabec@gmail.com>
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit


On Mon, 09 Nov 2026 18:50:05 +0100, Jernej Skrabec wrote:
> This series fixes a number of bugs in the Cedrus driver, found while
> running the conformance suites and comparing with the vendor library,
> mostly on H616.
> 
> Patches 1-10 are fixes:
> - patch 1 fixes MV-col buffer leak when the file handle is closed
>   without STREAMOFF,
> - patches 2 and 7 reject H.264/HEVC SPS and VP8 frame sizes beyond the
>   hardware limits, and fail jobs whose picture doesn't fit the buffers,
>   preventing memory overruns and hardware hangs,
> - patch 3 marks H.264 long-term references, which fixes MR8_BT_B and
>   MR9_BT_B conformance samples,
> - patches 4-6 fix MPEG-2 field picture decoding (field height, field
>   order detection and references of the second field),
> - patch 8 enlarges VP8 probability table to the size used by the vendor
>   libraries, since the hardware uses the area past it as scratch space,
> - patch 9 switches H616 to the 256-bit DDR mode, which fixes corrupted
>   reference chroma in H.264 and VP8,
> - patch 10 clears the sizes of the H.264 DRAM buffers on start, which
>   fixes a double free when a narrow H.264 stream follows a wide one on
>   the same file handle.
> 
> [...]

Applied, thanks!

[01/11] staging: media: cedrus: free MV-col buffers in buf_cleanup
        commit: 6eff75d7d9f8f6752dbbf716a542bfc437039d5e
[02/11] staging: media: cedrus: reject too large H.264/HEVC SPS
        commit: 36ab8e87241cd11bdc83f3797120e15aa1b504c2
[03/11] staging: media: cedrus: h264: mark long-term references in the frame info
        commit: 7598dad4b50961e8a7dc442ea5d6c40ec5b3fd51
[04/11] staging: media: cedrus: mpeg2: use the field height for field pictures
        commit: 628be510efec4a351383275676efb9f44a4fdfd6
[05/11] staging: media: cedrus: mpeg2: derive the field order of field pictures
        commit: 359030d60d61f86ef3abbb47427a4695de1a1dc0
[06/11] staging: media: cedrus: mpeg2: fix the references of field pictures
        commit: 8663f6fee9d241f4c71a0e8aa140178de1f8f2f4
[07/11] staging: media: cedrus: validate VP8 frame size
        commit: 23379bb0a5a4532b719199cc99e966010b545849
[08/11] staging: media: cedrus: vp8: use the vendor probability table size
        commit: 961e2e367dbe1a24ecb1e69bdb057527266dc657
[09/11] staging: media: cedrus: h616: use the 256-bit DDR mode
        commit: d00c0bb41a067901cb5e2169c2c18bd0b53491bc
[10/11] staging: media: cedrus: h264: clear the DRAM buffer sizes on start
        commit: a3132907339b705693df2c874ea97676669b159f
[11/11] staging: media: cedrus: vp8: support frames wider than 2048 pixels
        commit: e923da6c35a0ee3206186e3cd1756c7eeb7b109d

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>
