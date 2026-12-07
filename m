Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614571;
	b=iuO6elfpB+/zNFOUaOhFYRQdha+KTDba1NdfWlHnUD64A9G5t+k4HDDzBbC7+myFTsGf
	 i+ja70o4HbrayajKb5YupnkOKMeTbTo0NLZnS7gJ8pbOs4n84C/cIpfMsoM1TRKNr+Jp4
	 V9lpkW3YygmycEwzB6qyeIF9s00RFN91F6ZEvpJCy5WmTBic15P0ekLBA0yMt3rT4Ari+
	 YqG/jnc6Eay8BmPEcLUFSvfbkuydpt9Ywn2ipQ8RsJuZII6+7q2gotY12HzmRnObHegKR
	 Dfmj+r8Sn6lVL5V63QoEwGE70BdHlBiUfd84QG+DQA43+zYS4UZpven6FgprWyUBXpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=gEXTkv109ORF3PWh0yNlrcmI/ajz436I5Q76KYVZdLE=;
	b=AaAXnK4czeYqStRN8c/ZKYMQvxS6Ai58bdSnQZXmrWIxUckMyewUE/rrL1Z0WeHijmv7
	 PZ9I8Uk5S43bQy6Lv4w3Vz/g6eaZwvMktWdeeGHjxnRj6gT2mTk+E2+dNx0vtGyOB8ghb
	 UjMxHNFCtiHQVTs+iPAtK2bVwYOfDWFJ2Rnax1RJbK7UV8SwQzLJcMOSZ/2w/EsHM6r99
	 mrguSPYuJTIJh4X5MMvO9hDzRngmm9YAde6igeYa6wUU6thXgLoUfYCUT4J/kx9jpTHTP
	 2RTfbzJpmB9Kiw1q5ih8rXqZ7NqiLQL359pyNwPqHBemEp2SM9rWF4JzRhwhJZUVxUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LAqG9ucu;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F234606A31F
	for <linux-staging@lists.linux.dev>; Mon,  7 Dec 2026 03:36:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F234606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LAqG9ucu
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1aefd1bf74aso1915257c88.1
        for <linux-staging@lists.linux.dev>; Sun, 06 Dec 2026 19:36:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796614570; x=1797219370; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gEXTkv109ORF3PWh0yNlrcmI/ajz436I5Q76KYVZdLE=;
        b=LAqG9ucuermPIfFpZ7UF7lSXNkwEl4B+YMDAEXbKpZ5xwWKOjIpBfDhf8EJPlBwxsT
         KRmL2D9BfCGV2Simx/YfB2XvmlVz2u7sIm2YIdMU3QQfdadVBX560ETD+4Fp9jf6ja9M
         llBTxGQDXbAhJYCaIX+oSbYHSA+i41U18CeB9ztB1AQAvYNubVcYfQBRh4MJ1qUeVRMV
         k3uB0aBYGZj+lObOfrnG5jDhqKyOs7jfR7Cr72JCvJKzSN/pOxAU0BaxVjllsZUk5wCP
         qKDt8OGwWWoExYG2aDCr5kdxe4BxjaVrsPeWv9vvkiFiN28dACcGwxjwGXTfuGOfBZlq
         fRag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796614570; x=1797219370;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gEXTkv109ORF3PWh0yNlrcmI/ajz436I5Q76KYVZdLE=;
        b=cD9MlQhBMi3PZa6os+nWxy5YUw/KqjLXtVfiV/3DjE6BmcoAHL6h8A8/mbR/Cp5wSd
         At5VHXVNiLF62nYyZs9WZRF7Du4hw3zAdioxvfU2QUXT8cHHl5/Wz0usGXttaEpLlUn8
         kNRnozM/v3OryaZqeRJAJy6e2e9p8mjZzjnktbuT3nW+hNiImkVS8fPYaKpyLByQS2Ey
         TyEMSqnu4wEpiRxdcYYgh8j9quHO3l+T9b68w5pBkACWs8qdErgF8Zlg2TFd+5yHnKgI
         mzzZFq2inVmVZ0G3LIP8iyPaPRHp/Ln4LOnlMYqdZSgpdw7LFUfLS/VJwZecdTcTZ6/Q
         M4Yw==
X-Forwarded-Encrypted: i=1; AL+hErFwfBg4c5/GY7FHcmJVyl+MBOu+MNe2PPBe271NCLIUsG77e47DL6c4Gz/7rFdZuJxh64WiZ5aaLk835Gsh@lists.linux.dev
X-Gm-Message-State: APuU4Z8JMCkbGQrJSHRMVbdGTuVWhgiC5M1LKBtrrAj+oAs6FdZPyPMv
	xIPDMnLm/gmxITNuI+ZkJTywNuwQoWfn5cRzoNuTgI/RiS8ztLPLlRlanWgwAkVh
X-Gm-Gg: AZFdTZeFrHv81mCyND9nFvI16BPR62l5ipfp1XHx3D3mIdnAZOZ1c7tPNOz9RE8eHSY
	yMZ6aHXvnmLJX8JDkHbLLWa7fu77WEqvCY7Ow/w4lwjdEWPCNBkrxAnx6/Lyfp0HBtQMeaRrDnh
	9wyl9TxndVPyyMJMQlzzkb1ZaGw90XbKK6Kh5BylP+jLfwGTLmilNeQFsI5TsmS/Vx5OIvWnn2L
	HpnCGqLIxRIlsWUySqdYjuaS2QNAnQmTUBB3PZ+tdkSCpgFilTKt6+x2kwNIq7xN1cwDxRg3eLt
	cZ5ZvBTzV7ABfvgRWRQLJDrfJA99uiBuGM1Dsl2T49K3dQgSLTOVm4WNhufrDIpb/2d5bJ8Zta9
	qTAWmNfjTijHNeoOUvb4Nw268yRJr3b89BvZM0dRmw/AZ/5i5i4Moa/B7sDfhSDLI1nuaSRojCa
	YjumAwC+IgwUoUVW/7KmBMBSl7B06hbPzyxd3PyrtI7NDTBEz1bCXxJExcmT9RWzXo7ETUBZFdr
	EXPPZEnD7GbbcTFaICh0JIePZQSCla0B7CejxYkeRcfxK8xMvWb+7EwMSxHHydj9fZ256jWJCiG
	d8sdR7aRnAaQqs4n1WAc8CFz4NBxFQRcS76d5E5n7zIjfm3xQ7T3hfjQbCQeqfYg/eH4MnzaFmr
	b3NOgJAlwTfABhnppyVxGFU0wHwZnC80iICpqNY/vGahdb7nGfxJv7f6VPNl3Jem2nzPD
X-Received: by 2002:a05:701b:2718:b0:1b5:4d7b:9ea8 with SMTP id a92af1059eb24-1b5d710e5aamr9586306c88.20.1796614569620;
        Sun, 06 Dec 2026 19:36:09 -0800 (PST)
Received: from carmenere ([2804:1b3:a942:433b:579a:3158:e545:ed2b])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6480265sm32450504c88.14.2026.12.06.19.36.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:36:09 -0800 (PST)
Date: Mon, 7 Dec 2026 00:36:06 -0300
From: Ellian Costa <elliancarlos@gmail.com>
To: himanshu bakshi <himanshu.bakshi478@gmail.com>
Cc: andy@kernel.org, gregkh@linuxfoundation.org, dennylin0707@gmail.com, 
	cenzhang@linux.microsoft.com, dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org, 
	linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: fbtft: remove macro trailing semicolon
Message-ID: <axYnjIxbrLrhATFR@carmenere>
References: <20261206154859.87489-1-himanshu.bakshi478@gmail.com>
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206154859.87489-1-himanshu.bakshi478@gmail.com>

Hi Himanshu,

On Sun, Dec 06, 2026 at 09:18:59PM +0530, himanshu bakshi wrote:
> Testing:
> - Compile tested only

I checked every FBTFT_REGISTER_DRIVER() and FBTFT_REGISTER_SPI_DRIVER() user in drivers/staging/fbtft and all already end with a semicolon.

I also loaded and unloaded fb_tls8204 and fb_ili9341 in a QEMU VM (no display attached) with no related warnings or errors.

Reviewed-by: Ellian Costa <elliancarlos@gmail.com>

