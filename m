Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063440;
	b=pnWoPIz5VWW4VoKhjrjc7TxJNb/WsN/hF92Ab5EI/c9CgY96SS7oT12uTnmZEHOXs8UH
	 4/QJW1tKiCA2FC3Is/FulVO9HRpXoyLVS66Q3RNngm5s/jjLxPhzbkMDtfGCtRDsIpIlE
	 V9A0RFx6d5rziZm/IViz07d+RiOLRIq1fI98jnnsCVpmug+ckl3s8EWy0+Yk1ef4cTS1W
	 lHMnTJ8m3fHussPIpPyiXgvNWK2fkLznxZfN39AZy2LXtMSWIHeCHTLvmTMzDQWnJPcQ+
	 Ipf6BjLjVzIw3r3Zs/sVbVDBmij6/wbcaybyXdiQ/4PWuOwwwd2wFkW/IG2MjIG7yow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063440;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6Pc2dWECgFNEXcOT+84LabR4fHyv1zBy76lB5u0ewLA=;
	b=Td5n+RRziGF9fJkEE1waUcJdnMXSBIhQmWEsicJowFj7kqUn+CtTlcPcdBGGFI7Exg9/
	 Yk6kUSXZjUiXudOdiVQuPToksu5zSnU0MZviRWGB3En/C1FPBpsqiSCkVA5ZKG74EMxhO
	 w4GaVO32KXwnkgmJWCS7jmYA9BAS1MmePa88u3c3FOvT0vU0hhZCuMj6h0JGaVQZZ+4oH
	 sgB3PAddDgFWPk+r+nyTVeOBfmIGuPmAWednzAW7sin/MoGYtBJsh76Ov4pNRnZcK2vwn
	 5A9Pb1/Q2KQrnn0CTvA2M5hNsktOaHlTAfKQFGEs5g/KvogswdQYKiPtavC7VdCJofA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ZY67atgd;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF48606A33D;
	Mon, 30 Nov 2026 18:30:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDF48606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ZY67atgd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063438;
	bh=rUlmZyjLKAHL8Zm3JbcuuCEdbqPI6ciO5/nYcObKEn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ZY67atgdflu15v3PWTufGLVYFVUDrUCo86pFOSHViVajIJ9WzA3/yjP/fawn8fczB
	 88HmXQrrV0AkZ61j37FTiFTE0xsdktSaDvMUg4MkODBjtCqqesJUIMpPFNwdxB1y59
	 HU4hHQYMZx6AhJLNtLOTtUi1xkOL/FcGrmPno1PkLD30d3wvZtS9jAQYVCEMGsIaMP
	 trdbOILyNakeR1NO92W7OyIwD+C/wI+wWstniPwJUbNP8mXMx2WuDVxo+FC2afkkiC
	 T7wF7N5mvod7EBdfPKCQMgLmybJ6zzn4Huc029hj6M/Q4EeVUU0E3Yayee7LKc4u9o
	 AZ//qxQwlEUUw==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id E894017E09D8;
	Mon, 30 Nov 2026 19:30:35 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: mripard@kernel.org,
	paulk@sys-base.io,
	mchehab@kernel.org,
	Caio Vinicius Ferreira <contatocaio.ferreira7@gmail.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	gregkh@linuxfoundation.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: cedrus: fix typo in comment
Date: Mon, 30 Nov 2026 13:29:32 -0500
Message-ID: <179606297695.348956.2056656718467032384.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261007140056.7447-1-contatocaio.ferreira7@gmail.com>
References: <20261007140056.7447-1-contatocaio.ferreira7@gmail.com>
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


On Wed, 07 Oct 2026 11:00:56 -0300, Caio Vinicius Ferreira wrote:
> Fix a spelling mistake in a comment: Neightbor -> Neighbor.
> 
> 

Applied, thanks!

[1/1] media: cedrus: fix typo in comment
      commit: 82299b4d48a365fabfa9deedb8a9e85427a24d3f

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>
