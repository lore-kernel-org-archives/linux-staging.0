Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502097;
	b=Z0TKL9Py2HN084wjhEgXkcTKL+NGBXbHf+y3ENIEzNNmE4XVzm+N6ww3XxksSsIV6bsz
	 HDeRyo/raWrD2IJhjkVibzHBjQW+0OWAaVLkw5blPEtdkFrd2uv91NxENCJ8GjBgf2hmS
	 vGTnsQUqh24bipSGCzieBJG5YzA4mjQmN2EsG2kmeW1b2VNa0+upD9kWpYsNfU8sFYzLM
	 oE++0tPUYh1ecA5cTp2vZhRin5BHt4dbkFTkRhfozp2SYrifXmgP2rhYRbxM4zuSwRYwu
	 L/YrxG+vPpskoEFi8VqLQlIfwEWppAOyIy3lPKgHHcXdS/teyUPFk9+HzQ0v8MdPtng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
	b=dgVpiRVqUQOU6mFZwG+PHavXAyB/Z1HU1S3BtTKEGvsraY5buT0+Xrd4hoRTiwgiNVAM
	 vbzeXZhp0ZaQ3Xe/fL3uE3bTqHVpNS0nW0ruDkYF7qTXKluFmfJo+JkR7V2iPcKFVVT3l
	 o5kB2FpkHoIOvw03f1K2hGqjFtNuh2m6g9+iuhHoTIFp9OYJ27QD/KzvEsY77ayezKshK
	 KNZq3RxxnlCGRKDwGI/bbrUPZFXIjsNmtrAf2UV9N2O+9ogI4U2Axj1IT7bWv5AEDjyJs
	 I75Suu7A0I3AP9jzXZEp0FxdoWNVCHyravnCHDm3C403e3a3WktsfxWpSyiFr9gicZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FsAKA8v3;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A5D4606A32F
	for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 10:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A5D4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FsAKA8v3
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so275065f8f.0
        for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 02:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502095; x=1798106895; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
        b=FsAKA8v3Qofdja6ubsmrWjeStD4lugmm7A1YsBTCVr9DgzmqhV7u7Fy3zRMHEydDZG
         3U6C06rCjZ2uYBF4CRegp7GTrgNE9yVQ9m1Y20rYmcTC9RHX0AuEGU77q7lj+RxB3/KZ
         xam+h1Hcc+tRTULgK9LdTj9fvl6gclPSgG7xQqJ4+7EiqKLA2Sa0AkvhYyvr987XNJQd
         JLCD0kfYw4Z9n+7832Q5VM3OvSIdLpfhEbmFcOCWTjM0WKADqCfD24/cuilnMasvqADo
         /TV+Bl7TPUajcGNJF4X2JJQld4gex1BReuHZGzjXnXxNYu/4A9Jv3sRSmDEiRO+E1BoT
         hy+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502095; x=1798106895;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
        b=z3bMSpIBT4FI7OKWxmJA+fpNSoOqCqPSDphm449INY42EmHZyfjIhn3XLvzoMuSpb+
         MkZcTe0pwPJSDpgQeq4XVn0VZdxLnx7Fg6+edFnHa4a5v2lw5qlrC3vChjig08Qz02Gn
         rUhcB1tRyKmc3zzGQTNaCUBAQG+9PJjGMGoHg8bwnFZaTfNaFNoF2WnEAEOIw2/4T3Yd
         UQu7CtcgR/ivJskxB5GUpE1Y3TUtRfpUb+6Yn+AtmehR6eGZg9QD9eNKaRfdFuTu9+3v
         PShdgNWI2wb0zQ1EQ0H+3Kmch1q9KGioezP287hIeisUgesgyc12tSkaZd9UPqN1EqTK
         anqQ==
X-Forwarded-Encrypted: i=1; AL+hErFstESkekAH0ZVTiaOjBmgbwqWQDYELi86P7MHTmLpVURRu9G78z7zEDDWBO3fivFbUAfQ5YEdYWNmT+wAI@lists.linux.dev
X-Gm-Message-State: AB4q+uGm7hsjArnCpq+uuHHadNbhUd0RDNBq57sy9slXioU3MucgxE7D
	aU3qscxtWRQuq/9U8yKWFwGq6t89PpG+ijxWp8N8uubLKpqxhYHqklxS
X-Gm-Gg: AZFdTZefdeoA6nhDiPZpee3ZXaJRV5wG3Ssd0x8kEuZZ0eQQq1IX/letc2s0YZCClE8
	cDNKMdSDmAM7uOb0Gqx9V6Oh22vPFKOyC3M8uX6/HKUvV+YZ+e6A3QtBRdZNeXpSAU0ibtDo96D
	f9PnuKjbDQy45io+2bjcGjKUWOTvXJPMhV5f84ywTL5Pm4ypIIbHK6hY77iYcQun/2/UjahAXVW
	sphHrB/NtD/q9Igzy2ObFWXEG7ByklLycp4hqx6RkZOJG6HJH4iLUFIZWiGeyHj2jLFpqv4KroB
	tQbp2HBN6YRgZU7zv0dQ20yiD7tVJ2UiT9egEJpfpGxn6aWs3lUSp18JEzP2WNxBtjyaN31Ne08
	EoKPjd7OQh/rOc/0ABfC+zBUpRjBKO5VMRLZwyjWjWcGu0asY8TJYqGRpU2Ia1fsBOf+5ghqWr4
	McN9UhDdnVZq1EtuVnsdXWtJJ7JuPqRBoPm6ucKhmYBg4l7SJcJe/229UopIg8rqA0m/B/i+Xu/
	ibzOj58MeFkm+KPpEYds+IMpAL7i40F2tpwDCo1xHvSCTcVotbO387dBWvORJzx3woJRKl6vP8y
	Og3/isXqNwaWZIfBm3DRpAyxtIRURW4EzBq7jNSGyOstEcu4tzsAgiHL7xainYEaNw0WhUeJ3yz
	0KL9Cy+VNdeqci8U3rABntOj0XI5va+eQykyMX+X+ppj5Dy9v/oq+aI40/FSTGfszQqhbKfQmDK
	Y5eU2kguTqv/fB/w==
X-Received: by 2002:adf:e007:0:20b0:4a7:1428:13dd with SMTP id ffacd0b85a97d-4ec1ecd5f7emr1695616f8f.21.1797502094781;
        Thu, 17 Dec 2026 02:08:14 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecb42d4648sm254441f8f.48.2026.12.17.02.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:08:14 -0800 (PST)
Date: Thu, 17 Dec 2026 13:08:10 +0300
From: Dan Carpenter <error27@gmail.com>
To: Richard Cheng <icheng@nvidia.com>
Cc: bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org,
	dave.jiang@intel.com, alison.schofield@intel.com,
	vishal.l.verma@intel.com, djbw@kernel.org,
	karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
	ogabbay@kernel.org, yangxingui@huawei.com,
	James.Bottomley@hansenpartnership.com, mkp@kernel.org,
	jeff.hugo@oss.qualcomm.com, iweiny@kernel.org, ming.li@zohomail.com,
	carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
	mhi@lists.linux.dev, linux-crypto@vger.kernel.org,
	qat-linux@intel.com, dmaengine@vger.kernel.org,
	linux-media@vger.kernel.org, netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org, linux-wireless@vger.kernel.org,
	linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org,
	linux-staging@lists.linux.dev, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org,
	newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com,
	kobak@nvidia.com
Subject: Re: [PATCH v4 2/7] PCI: Propagate state restoration failures through
 function reset
Message-ID: <ayO0ilvHXE2GxnY9@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-3-icheng@nvidia.com>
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
In-Reply-To: <20261217091617.24097-3-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:12PM +0800, Richard Cheng wrote:
> A successful reset does not guarantee successful state restoration.
> Currently, PCI function reset interfaces return only the reset result
> and may report success even when state restoration fails.
> 
> Return the restoration error if the reset succeeded.
> Preserve reset error even both operation fail.

It's unclear what the motivation is for this.  Is this part of an
incoming feature or does it fix a bug for users or is it just a
correctness issue that doesn't have a known effect for runtime?

I'm all in favour of correctness fixes, but the commit message
should be a bit more clear.

regards,
dan carpenter

