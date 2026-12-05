Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796470050;
	b=OF847qMvwOet8OY/RrKk96ehoJUMCNCRwGzDHuF+O3oVthYp8CR6Zw5lhRz25wdIfEva
	 iwQHsPu1UVuZnYIpM6E3em5+R2a2c3g2LElhS0rqkzQm6TRL+uzquTGvA9Ko2Ytw050Ak
	 6V3IBIeBvzjPGIHI0B2MqsR9n8rDzJpswLeBQx7U8hmXJmfFUmkhEPdZ40vcqrr3Cu3vG
	 dO4ybeCb8EIwpyaVB/0RvVqLOxV5MRITSf8Tzrql3UuKPpqDWC7PfGUb3Xu6A1fu7Jl6N
	 JI0QJkjRtmMnr4X3vzC+jFzLCcD/UKl8HJirUAO9hzs71juf5TFUTDEveoFPcESH6IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796470050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=nDbH+C9B0tw5wnInxPURwd/+Ppn2nm5GKAmCNj/NHTg=;
	b=I4+J0UNTLRK7uQxOmleqMSkyQJRXRWqQZT80+V4bS2wzEeHKAWUmbDfl52lNTpzf2mTZ
	 ERZhCQvSNlNMK1jg8lRbPOvkBv9927c/tf9C+LUUcj7SnDB72e8yXR26tC9jlhZTcEr+D
	 HMrtfvLgT+6n/2YiQDlZnIg/XsJh3CbWgOdbOzIVZ7rnhXIyAhjTzVDFTlL/vxu0KutSM
	 b9hadmRrQnTo3mf1OAw0VdVW3/QdA/YkU3gkLzVSa9CQtxmcTomNUw1KTxDDZf+m5VYkt
	 5y+hErPV7rYslFMW8WjtoR8+3Sb7QzK8tuNF64qQZ7h3aHo5r8QPrUc6vyo8yzAX+Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D5WSxf9b;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8CC9606A681
	for <linux-staging@lists.linux.dev>; Sat,  5 Dec 2026 11:27:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8CC9606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D5WSxf9b
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48e47347279so1215995f8f.1
        for <linux-staging@lists.linux.dev>; Sat, 05 Dec 2026 03:27:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796470048; x=1797074848; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nDbH+C9B0tw5wnInxPURwd/+Ppn2nm5GKAmCNj/NHTg=;
        b=D5WSxf9bULFHJ9DdqUom9Tv0rEmjP4FLi59DVdh2rF4eX92TKXsp7Jp+9s3tv34s29
         hLORILVKzJRdS9OZwYdWle7J2xzVyASgiE8H5JEeuTwY02gIU2ixTCQBkAvraI6rvyvQ
         djedH2zDNM97oMRKOmNPzjN28Lulo7l1BsJY0RvsGp6XPS7N5LwHdp2SC6k1rwCfOVQI
         11gdolmDjQjICgBGj0y/cHrTB+zIvY42aX2cPfqYtR19hJEz/tetqZzr3v0ceBzCW1BI
         YaFuV8pLGhKdRi5moP7EdjR+jdVuJL3296+WY88TMunu/IEcY3nft0v37/SRQ8Fe0d6l
         xWgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796470048; x=1797074848;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nDbH+C9B0tw5wnInxPURwd/+Ppn2nm5GKAmCNj/NHTg=;
        b=P+WGOodLbxkDZYmGuC5Gvt+T/q5SaBG0A3srpiqj23S28u7PXSZy1nkyaKAcAQaz7h
         eDb/fcKecHShNU4tzyorxZhy0cxf5fS2w6ZxMwrXeHmxVswdzSAtzHoJIJA84FMh4ltf
         lTkvIX/KSLU4AC79uMitN62wKmt7rNWSLMliig1L/oaVosmQKFLQU8BBYMmqyfEIESfD
         Dsnvb7ZahN3FJShbU0n3+HYU/mXwftrBYJWoPKIZmoOCQPTf452wFo3uHfarRrjVGeic
         rxEI8JZ6G/QPpAtuLabql0FU5Dwe7FGskZRvQLdIMLKs5YwDV6av9/zCnVF9gRvQh7Bx
         dfcw==
X-Forwarded-Encrypted: i=1; AL+hErEizf7xKFy02lWgXao5VyTk6HbzoTGkeNBqaImG9vqE9RIuKhBexCu25N2UnzWjVnVuYwFUzUHe+Q0/inH8@lists.linux.dev
X-Gm-Message-State: AB4q+uHHr0DKYTz26JPHaM3DaSLMY1vCZWtg7kp/OMrhxM1+qEXaQcoo
	RqkNxfrCVnxvosz/F84ICm3pTA5H9g0J0H8KpDVSEAK7z2HqXqOisJdZ
X-Gm-Gg: AZFdTZd+l6lZPqm4nK4xGbam4SFmtbOOMxbMseFPNWXEkCLN1FeXCB3COmC2lV8MHiH
	opVeQq7gtwNT6YNHopouKXv2BGN4YXnY7yzdba9lPFeTbXMU3zKfj5PceTD5GDsU7d6eDqSvS9M
	7O7NMLruqQy+i4pQDYKs3Rimjfu0vfmLQo1rqMkSs9rnOeWMfjTAiIT3l+cBwx10lu7Nl5ELUdz
	/ZzPLWi4bDp62buv1S3if9mVZcGmI/XY+CclQL4InevqPz8sk/Kkuv1ozi4VKlveG7JphOCiivc
	7cM75beD42oNJjZvqxpi3RhgMtvaLoVXVBdnIPJbpTWd1UhemGG254sH6iHnTypdHCKeM+kjah8
	/89ZXqebwWUaYFV5H6482CgOCTFrnNNeELK87Wl2GkDNI2ubJ9yAz63GoKVHvPfHvDQxMQJxVPS
	3lqe7Viimx4AmaOjy5U4aFDXJcQIQpJmlcn2GK0mcGelChtvwu5D3iV+P2qCTNU4PpoPO5mQL/q
	RfcqVe4yBOQ5a/xUF1/T3CYM2XxurILmhqgMeNlKS3t7HrCf+ZzAn+vngFEQIKB4Vyo2/gRSb/b
	v6j65tegkeEbIx56ox8Z3v/nMfJIZaRx7fembbJM1K9Dn9GUt2PcUpH3lJJGGl/2tY1eAiln0Ri
	gvXPPgTpLrr27FDjE1fnoBuz2TRqGik4532QtRnIFHYtHadpoFTv1SjlDXZqcfiXHuEfzJJKoWf
	YcOy35SJbf5vQ=
X-Received: by 2002:a05:6000:178d:b0:4bf:2f91:dc71 with SMTP id ffacd0b85a97d-4d1e9b208e1mr10058490f8f.42.1796470047836;
        Sat, 05 Dec 2026 03:27:27 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad349sm9993677f8f.16.2026.12.05.03.27.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 03:27:27 -0800 (PST)
Date: Sat, 5 Dec 2026 14:27:23 +0300
From: Dan Carpenter <error27@gmail.com>
To: Omar =?utf-8?Q?Yi=C4=9Fitcan_Meng=C3=BC?= <menguomary@gmail.com>
Cc: Viresh Kumar <vireshk@kernel.org>, Johan Hovold <johan@kernel.org>,
	Alex Elder <elder@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH v2] staging: greybus: bootrom: fix firmware size
 endianness in debug log
Message-ID: <axP1G5oHNZeY6JiE@stanley.mountain>
References: <20261204182526.414-1-menguomary@gmail.com>
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204182526.414-1-menguomary@gmail.com>

On Fri, Dec 04, 2026 at 09:25:25PM +0300, Omar Yiğitcan Mengü wrote:
> In gb_bootrom_firmware_size_request(), size_response->size is a __le32
> field populated with cpu_to_le32(bootrom->fw->size). Printing
> size_response->size directly with %u outputs a byte-swapped value on
> big-endian hosts.
> 
> Print bootrom->fw->size directly with %zu instead so the logged size is
> always in host byte order.

When you're writing this commit message the only thing that matters in
what you've changed is the s/size_response->size/bootrom->fw->size/.
The change from %u to %zu is really sort of an unnecessary detail to
mention and reviewers maybe will see that instead of the important bits.

I guess where the line is, if reviewers are going to ask about why you
made an unrelated change then you have to explain it.  But if it's so
trivial like this it's better to not add it to the commit message so it
stays focused.

But it's fine.

Reviewed-by: Dan Carpenter <error27@gmail.com>

regards,
dan carpenter


