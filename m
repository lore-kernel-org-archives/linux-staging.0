Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796470198;
	b=ybqyQu9eJ6saCB+iUedJ75y3xhEg8bA7pL+LwxT+wuOK9j4ImMoM3Qz272G5s5ACHRa5
	 YHEqmR7ljF+KPFq3OAIf8tsBhVAu/R91CCGQpTp1aOfmVfBBSph+itqKua3oaOLuYZhPC
	 Lz6fBwc1djZZV1Ct/fgD2X3EhvsLXbiaSsafEOeYyoaNjye4WAQbcoU7/QmYqQ8vXJ9ES
	 G11bTcQszmacwKxJtlAArqpVdFmg5BsxNrmu5oL2iW2SXHOnktFQC+2MBCGq7xwqj/N9L
	 bPuKsE26TrCuOSbay6ydEK9BZ+G0sD7MnK/eOZBCeH6Ke14N95dc2BxUkDNT/PHZWhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796470198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=Z+rOKY1E91I4T4z2l8DSZfZnhTiWMvxHdAfhkGV7ErQ=;
	b=phcACc4KE5tof89gcl2pATSdFfa/VAodyg3xaOGAkGlwCuXHqh3G+g0pxYQhCtysA+kA
	 nbvsxjb4hY+L1ZwIr/A1Tbf55+6vSzWR433fFdx3NWUdFKp6YjSzONxA6562C/NpomCAZ
	 ez3DvSs37ngan2r5IoEyR3UW9kNShmRHPBZTvf4Tu5OVEVemmS7L0eVoEJGhGaW3s/+zY
	 rlofWM9/D8BcGpOn1O0Wmx29tmHnbQ6Oi3s9EU2NjhOH+7LL0b7O5/1vzPKg1Bx9veVJO
	 aQBh7wvkvdsA0y24zafqbicXpAH9mpkNuatL3ja1/5BZ2V9bl07K4Ox7h3hirK4jd5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="A2Vop/kP";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB69F606A322
	for <linux-staging@lists.linux.dev>; Sat,  5 Dec 2026 11:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB69F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A2Vop/kP
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso20184025e9.1
        for <linux-staging@lists.linux.dev>; Sat, 05 Dec 2026 03:29:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796470196; x=1797074996; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z+rOKY1E91I4T4z2l8DSZfZnhTiWMvxHdAfhkGV7ErQ=;
        b=A2Vop/kP+7o6Xi7FlMx2j/JTVc94bp/VkniC67voIvBTX+lj3SWfWkKkezZpfSOyHl
         Mv1C+Yl3Fl99DIXAeJmcWCWRhdk5ZQ4qsNjjYdEkghDv3i6cAbUr3kKf8gnJZKbsxMsj
         FDbZlSh3OlQbT3udil1CoDFysHYeJVnX5f3k9viqsRgMm9i/AYUSvIj1J+xVGRWHQe0A
         v2td69Gf/75993GSGEqh93DuANaCmYW/0sL2z3/ofjY+XWVgJP56OHt+nc4Yu4VQxtgy
         bbZrXUzWLyxAEw/RMfHsOcH59TTXopKYYVeOkWUitsE8lAZYoxzY/YwP7RFPj9LX8/M2
         g28A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796470196; x=1797074996;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Z+rOKY1E91I4T4z2l8DSZfZnhTiWMvxHdAfhkGV7ErQ=;
        b=GNm78b9XK3sppMS7WVM09TdQYzegWXI3ooJmwM9UPgyMnO67lADBzdtKDv111MuV5W
         y8lrnuZMNXKWOdCZSRXVJRaoB6zabVttLstcxnOFQ+Nf38rmjexQDXTjH5xajUN2cWzr
         0JlicDyuoaqzAxIUTzeOcz/tcpPB5GNr+gGp+KY18T7L95kDadengwMOUplITPYEE23t
         IIqqJFM0Pt/fIMXaYWwLqZLPxaNUG8Wph+x4Vjjp07ml0FnzyX6jDmiUf7aBTtCziABo
         JKpx696fyimBOBlPn84lGqD//UEogfv5iuzSbiEeVMNSg8tREKubAIQI5LsiT20m5jHr
         yoKQ==
X-Forwarded-Encrypted: i=1; AL+hErER+PRsAU/+I6929MpSfJDOvfU5b/Rjc/QRncf8Bpnsrdvk6e6rREndw5NOcs0XHOWyKmctTrq3hE59Uew0@lists.linux.dev
X-Gm-Message-State: APuU4Z8foIfyhjlAFszvPB+TqFkf7FDr4LQSuizTji71B6GEKTsc0LEP
	/OqblgxnbtKs+y5iGu8Y9DzaN0oiG8TF9yvkrekHFyip3WMxMvDXYMo2
X-Gm-Gg: AZFdTZffWzrqjmb70LhF+GZM+TQoa5cVIi/608AJVv//ssOGa+ze6DjfsDeCYeCg3tx
	MA6GGC33LuSU++RcaXuMrzSXGGy48azqb/I8C4lr0eHYUWFIVjncJkhrKIPTp20fj9odl98eLIb
	lGeosx+KeYn0WPCnATP7TEr2hVMVk6TRiZPD35lPKlgtNINbYYQlWbJqT6lYhvFymVa54Tgzgfz
	0esN6b1SkKeL2DZDJOQQKike+2+crXiqoJNeqYyS3ICZjAkt0xOXTHyws5K69Lw4ErWVD4F24jj
	R/lZ5VFZ+77veqiUJ/DHehNrMeWWt1LILZVld/ucU8Cr+g4XhDWERpEiBnSbfZtY8SVEM9PPS17
	roDJzwnBKNPXnk+nhLO+Cj4mORshfYMMyz4TNT6IuK5NtFBVdMmIie2DKUDqvwc/3OW+nE4r7yC
	9h9Stf5IcdqvMkDXzxDALjoAm93psGHxMlh43p72w7H3hxSHOY2VebCCpOBQB7A1IvxSypGpt9L
	auBkvXUSwK+7fHfPbPB674xfOIISGLlWhvy8DGullfQcsQR0Q80WNbTFHv8kxOjwrw/nEcwIhPn
	IHrnkhwIMwIaqEHeLCH9RaPfOC2Tbe6/BWrKf3I17lUx4lOp9oqW3tws4bD8DV0X/+uirxxP/fj
	VGJoMlvBEO/KVcHReGu1iqcW8XHNGgsA2QrONVNfJfSlC7QjJEoGMogs+9KkibdQcWQ==
X-Received: by 2002:a05:600c:c08b:b0:4bb:7033:de79 with SMTP id 5b1f17b1804b1-4bbeb8d11b9mr63082175e9.35.1796470195908;
        Sat, 05 Dec 2026 03:29:55 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2a0484sm121399955e9.11.2026.12.05.03.29.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 03:29:55 -0800 (PST)
Date: Sat, 5 Dec 2026 14:29:52 +0300
From: Dan Carpenter <error27@gmail.com>
To: Omar =?utf-8?Q?Yi=C4=9Fitcan_Meng=C3=BC?= <menguomary@gmail.com>
Cc: Viresh Kumar <vireshk@kernel.org>, Johan Hovold <johan@kernel.org>,
	Alex Elder <elder@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH v2] staging: greybus: bootrom: keep fw->size access under
 bootrom->mutex
Message-ID: <axP1sImQYkYt2V6p@stanley.mountain>
References: <20261204182529.428-1-menguomary@gmail.com>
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
In-Reply-To: <20261204182529.428-1-menguomary@gmail.com>

On Fri, Dec 04, 2026 at 09:25:29PM +0300, Omar Yiğitcan Mengü wrote:
> bootrom->mutex is documented to protect bootrom->fw, but
> gb_bootrom_get_firmware() dereferences fw->size after releasing
> bootrom->mutex when selecting the next expected request type. This
> breaks the locking invariant for bootrom->fw and also triggers a
> Coccinelle deref_null.cocci error on the error-exit path where fw is
> NULL.
> 
> Initialize next_request to NEXT_REQ_GET_FIRMWARE and evaluate
> offset + size == fw->size while still holding bootrom->mutex.
> 
> Signed-off-by: Omar Yiğitcan Mengü <menguomary@gmail.com>
> ---
> 
> Changes in v2:
> - Resend using git send-email to avoid line wrapping.

Thanks!

Reviewed-by: Dan Carpenter <error27@gmail.com>

Btw, I think we added an annotation for Clang which says certain pointers
can only be dereferenced when we're holding the lock?  You could look at
adding that annotation here.

regards,
dan carpenter

