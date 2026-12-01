Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102616;
	b=014+BHeHgcvAIk26yFwY1XzT13UuPaJOKR5WjO+V04gqth8jsiGYAxbITa4AWbLoK4q/
	 9HDxn/5FgacykpMfaBM/JMpJLW58OtNr00MYwK8tFXWLg4MqFFMpL6NH8jCxO4FB1r6s1
	 AkZvlyL+4WQ/XAiErHXWlLXKfD6ZKMGybZfXa936gnzCv4Pmk48CCvSihRpQLTjw90qWz
	 uJ5jjVvBzHg/8ehdLpdH0oMT3SyOzSHJs3gQK/Hv/9FRyPBnZa7dff/B/70c1NuSy3qfi
	 /fA55HQx+DLnZvwWuYIJY+DTf9dsY56aDrh3FS8czQWhZ4ivUvAWduCAe3BVpfVAwBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=KcmMC39xJrKoOBXbRKI8mkbf8VxPhloVPs8N35yF17w=;
	b=jqLi0SLQ5Owz/r+hZvanR64AbXBYJ+mGz2DE9aeGm3PJxehZTqAAOfWXwNN9pyRZqJjm
	 10QqP/DBTQMladXHxLniKUExr6zgb8SOAWoArBzSk4GKPKHyBrECUafNCmIN0EZK5b1fM
	 VKVHZr1b2VdlLSsKx5k08S3VpSNQm1hHT4t7osOzYTmhjX46UVCg72w4yUxXwdSq8cUeL
	 HOQSh/XCbEF73UlviKhYAf3mpv60mykWt0VFXySkXh7eh4m/06Bm60JWnsTUeJKt9Hapi
	 9v17+s0rFHNA6TZABnyCPrVsDdixzbK+62npLylo2zWmPLnqP0rN9/htIJnlK7dJDZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bb+0CBtv;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4607A606A31A
	for <linux-staging@lists.linux.dev>; Tue,  1 Dec 2026 05:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4607A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bb+0CBtv
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso1390815f8f.3
        for <linux-staging@lists.linux.dev>; Mon, 30 Nov 2026 21:23:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796102615; x=1796707415; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KcmMC39xJrKoOBXbRKI8mkbf8VxPhloVPs8N35yF17w=;
        b=Bb+0CBtv2GohBnSKLeRH6Xre1LLwr/To85Y6jejOTxj0/OxsKFAG006qTdhJ5PSXJ/
         vYUcRb+3wubC7871luXoya/kbHjINT9GcsbCUr2Aj+sVj1ZfloJRLxURvmurx0rLGdO1
         N6R6Tbgj57Z8NNquvjBGnfZUtsz2ij3ez3kT2H7TzJKXZhNeQ3apOoP4TilVlcBj2qTB
         33NJZIpGsQHkt4xNrBJAwN1fapc2PfFQH+hdxGR90rjm+F/leTAH1nh3pzqraTvR8CC+
         TpX35vaf/2t1W4GliT0oCdTTkBL1JUleO842doQsEsveTHbv78Xz8vMRhLB7y7o3NhGW
         P9MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796102615; x=1796707415;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KcmMC39xJrKoOBXbRKI8mkbf8VxPhloVPs8N35yF17w=;
        b=T46w3Um/4S2k/48AxdhtYF2vCfjGkcgEg19P/aI857CLTXD2HueXbMBayEcjXxKzxp
         vtmE1l3IxyPC0m13UkT9eKg1ETR31G/JVp8spHA5R0F/aqvhhl/IbCxImnuREygtqPux
         dGnCTpxkG1v67TkM0vXlgbBazG2VpmPV9PW/DH4sv3xgd2m7XpSh402JGxeVIXInP+KA
         r3p1BElHuGaeFnx7kkAAjCCBaC7RxF5TEUeiX+0cUHUaX7OV5hMoepU5SD98oCRUq6B3
         fOGVIqGz5jdwjQ0NEnewsxX/zD2j/h5C2lwFPE/zoMIAKNF5fY1XfxoHbUHiriwU5cDF
         hkiw==
X-Forwarded-Encrypted: i=1; AL+hErGQp0kdCezKrUdLtvLeIAw+KVSFD3eh5YpitGBJcwOFvHObO0NPRMeLBGVYBGemBHkY9rVRfWV5hsWX5JqN@lists.linux.dev
X-Gm-Message-State: APuU4Z/asomBv99IwJnDWCHOIpibyxYImFWD/HWW/5pAaiYCcTUp6iok
	aVK2iR9oU4fTS194Tk5+fvoqFgVQ+MV/c83w5+M4WOg8wcks1vDU4ca6
X-Gm-Gg: AZFdTZckBYfrAnMd7L6KpQrVZsHCJvlAzBRZbjZU1lWOwWtx7eWxcYpxqoJ45sk1RM5
	KpynN5gaphH065/FbxQTxj7hk92o18vlroV3nAioPGgMyEWQIGN1GNsNh100DdMB5ksq5w9ZYqo
	PDB5b7/8J4kGqXW6tDwb5wYVeySL5Gj5XHw/98reVwM4uihDMhCilVUh9FqKGQiEYIJ/K1rcMvr
	EjfOxR0arJOdXJk5R8CsrCzlgklsOC/zKJS/INPa7c4ZyPQ8QXudBselDUdXBtzPNRPk5IzY6Pe
	8JNhqXPwzSbYuEt/pmVJkHhPI98LVYAcw27sBK750FWz9hcO513pw5RtTdgGoOBe31/08rXtcLZ
	T/z8kmHtpx7q0YajMe8/U3Fi18utDbz5T8wEvWqmHf3QCN/I1cqKynLDDXdKvu7cUNIXzunVolG
	BTnn1KViKIB+vvXRl4hhORX59oyPRNsOADSDVGDowtyz6MlB8rug+Hx4yMr+usFEYAc9cAB8Oi3
	neA/8T29i1+ndEirqAG2diPwUt1Z2cnE0ouJtNXWZJNRkCjMjXuFGbG2xPOcxEJsR3xLPnGll32
	jcerQUVRb+6HJRxiBJtkrxsY+fX1r/iMYXtxa46UFnX8uanLRnnss3A5S8aGE3D0w5bgi2svioO
	rNNQC5SEnlj9aBPKGePTrNBjeUC3tzFQ3fXl5L+3AFlVet7zP8C31g/NOSkFI+dv/Fw==
X-Received: by 2002:a05:6000:2997:20b0:4aa:d196:f325 with SMTP id ffacd0b85a97d-4abb7f2ee9dmr48837862f8f.40.1796102614591;
        Mon, 30 Nov 2026 21:23:34 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf62f7sm68464684f8f.13.2026.11.30.21.23.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:23:34 -0800 (PST)
Date: Tue, 1 Dec 2026 08:23:30 +0300
From: Dan Carpenter <error27@gmail.com>
To: Gleb Titov <dexield.community@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org,
	linux-tegra@vger.kernel.org, ac100@lists.launchpad.net
Subject: Re: [PATCH] staging: nvec: use dev_err_probe() for reset control
 error
Message-ID: <aw5Z0iNWYUVV8xCE@stanley.mountain>
References: <20261130193540.1510-1-dexield.community@gmail.com>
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
In-Reply-To: <20261130193540.1510-1-dexield.community@gmail.com>

On Mon, Nov 30, 2026 at 10:35:40PM +0300, Gleb Titov wrote:
> Signed-off-by: Gleb Titov <dexield.community@gmail.com>

Run your patches through checkpatch.  The commit message should
explain why a commit is required.

regards,
dan carpenter

