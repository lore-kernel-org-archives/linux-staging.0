Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063458;
	b=pOXQ0Y4SE8rBdhsmOUqMMtlRNqWY0mpL6e+NEaYEAIVQ06lnk/5Y8mhzTfkcgDuhQI97
	 x0cjvXvWWotrteDLq9oYq3ZxeARgJPBHLDGlxBZt3Jsp6gjPsx9KJ8IEhjL7PVLa3AcRQ
	 pUANi94JDJJ9gB1m8ggUwuRJ+4gMZXFC6aLs/2cQYzXF+NtVukDYohPAjKDrL5UUOxF9T
	 PhwJO9XJ4WMuDfppsZ+NUclyGcT6pw9ahFZBWU9jkKoF9tLZTQBpumTIAHZJ1Runqp8rT
	 4e6MclwWHjwNyUFRLcGQhvBl1+CRiOq9WfIBY6l3NpiGFqsDfkhzM+KvSDp/j0jHSkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063458;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7YUuPbGCuWjybQp37MKnjnIv13l44HART9LV8PBThrI=;
	b=NxtcaHcHWamRvGVzZnaE1ww7CQSFxeyEZyZdXHKfFWCwel4E+t4mrJ8VP+AB7d1w4g0k
	 tPE4/Q1DTIud+FMpCV/2v//E1Utkkdp0luSRNW5y5rNgq+fK8gW5abtNCmEGtE/Bn85W5
	 cT9DHzdnrhAQxamHDplRUMZTYkpDl1whthOQ8bH1UWGBp0jwrmse7qyrnB4T66wYchbe+
	 /GYO/25+1oivWTjCLrRfCylt6dioXaGgqoJ+JXVFhAWtJA/N/6GoDAiCVClCNeeWr0zof
	 1KKO+SVkbN9C5vKf4RoYSii2YBPYDdX5EmG2OY5ONP5VjKFWHEu38LII9kgrJ9DawTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=HBjNxQ71;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E520E606A33F
	for <linux-staging@lists.linux.dev>; Mon, 30 Nov 2026 18:30:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E520E606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=HBjNxQ71
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063456;
	bh=DywVOL9i4HFGptbG6R0I81ajkI7ltAdWIq4qwwivuN0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=HBjNxQ71e3rW4rVoOMhfiqR7gTXko7ofoPfQ1ai9b8U1JCQgiS+R61KQemVw97MgJ
	 fcw9n51Dob93bl3l3/+DnkbcylIcIyH4QjHeoJ05YTPZlWjGNqV71qtRqmmlzTh2Fs
	 OsTVulJAjAupOZvPtE3i0PBU49P5gtyJYOBPPzGzb0OZSMZDLjJbN/b4emNJ50uutT
	 dm5DbX7tOdbAdljAVqQOOBSOF0H8dhfx7BoC4O1dPsN7mkS61zAoTqnULo5x/IZIe0
	 lUVdTqhAVS4VqhA5ooj1DxEtoOboXDwdiPpZC9vgbRarsov3pC0BttM+U3EnmIirfA
	 r/lUxjl+IcVSg==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 1660F17E1311;
	Mon, 30 Nov 2026 19:30:53 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	linux-media@vger.kernel.org,
	John O'Callaghan <johnocallaghan@gmail.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-amlogic@lists.infradead.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] media: meson: vdec: reset the VLD before H.264 decoding
Date: Mon, 30 Nov 2026 13:29:41 -0500
Message-ID: <179606297698.348956.8963401318959501867.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261024174436.1835068-1-johnocallaghan@gmail.com>
References: <20261024174436.1835068-1-johnocallaghan@gmail.com>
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


On Sat, 24 Oct 2026 18:44:36 +0100, John O'Callaghan wrote:
> The H.264 decoder outputs wrong luma until the second IDR picture of a
> stream. Chroma is correct. The top-left macroblocks of the first IDR
> picture hold garbage that is different on each run. Intra prediction
> spreads the error over the picture, and inter prediction carries it to
> the following pictures.
> 
> vdec_1_start() resets the VDEC1 blocks with DOS_SW_RESET0 before it
> powers on the VDEC memories with DOS_MEM_PD_VDEC. The VLD then starts
> in an undefined state. The vendor driver resets the VLD, IQIDCT and MC
> again in vh264_prot_init(), after the memories are on. This driver
> does not.
> 
> [...]

Applied, thanks!

[1/1] media: meson: vdec: reset the VLD before H.264 decoding
      commit: 5dd69896fe03765759439cc790874cd537385e1c

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>
