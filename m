Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944523;
	b=DpxI+bwkmT8YYj51kEUxkN62AAJTNcqTUeVK7bqwho92aJ8OAS/wNAKnejZTs8mDikek
	 V4fzR5uMWoVHlCFqdEx6em5gjcK1w12c9G2UnCrv9eNNIN5ekLjUdNNeLZjuJ8xAfSaDA
	 rbXH9DbA9G8n+aPNQZ84EYT3ZTrw1JAiAszeAqJhMRqkZmvjRXuT+WgGxBiFjcaF7ImzZ
	 o5Egpv32/Ynfm4EtVGfIwa32g9cWq/uc9wn+FMPJRyiqY8z1NSrNG26MRAD6Tq+TCL3V8
	 5QIA7XGddd4+JGG+OEABxYlvVu8ELM5P4DLNazo7GN5G7FZ/eUbDX2d18EBZlwZG9Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=lLsGT7Nz7dkZfZu9r/5ymq9eNX8mDlaZ11ks5RhkIZY=;
	b=qQ1YwR6c2Mdz8M9xtKDnFu+yjN2gC1rO1ZTgxC+eLwldeUomOpf97CnzQYuBlxjBbDok
	 VrnFKcNBuwEIjG/9zbX5BqrP4wHxCLBygRaYRd5GNuK2THW9XTHDReYg/qwRDGG+YnkAh
	 2P2Dv5h970EvWwzyd16cCR7qOf1NXGkrM8nnBBu7oJFHg3sKTceYvJyhcwa5uOMFRrPAL
	 p5L8kxkhV0+dc3ot1mzEqZffgFYB4usrYR1eEa+8sRIO1N9I6b1HLW3IG829qa5CmClZs
	 BSfovSmv48sUwBlx4uFUVyfZAkowMZq8ltI3HTjmNV8dlug85PE8fvOKbdmcrBazB1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fnr0sNbR;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B821F606A333
	for <linux-staging@lists.linux.dev>; Tue, 22 Dec 2026 13:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B821F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fnr0sNbR
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so460345f8f.3
        for <linux-staging@lists.linux.dev>; Tue, 22 Dec 2026 05:02:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797944521; x=1798549321; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lLsGT7Nz7dkZfZu9r/5ymq9eNX8mDlaZ11ks5RhkIZY=;
        b=Fnr0sNbRmaYPsEUAwwvh9mLTA0jG6Q4c4wkSLrOf5tLUpbAEFGvSlsG11WVLg8samw
         jGpUPl5/yUXPBkm/aZRRBhOZFN6ECFGYbjR+u7YmR+6CE5Z7OcVTJi1z0Op66D2q/Pup
         UY0/m/7se1ohJ/4VL56f/JZV5IZ8epQKazo2Ic0mv7GZBts9mZ+8+Xw6afl3xRl7ODIn
         r932ZTAlWXk8nfOG9tNw2oDRFG8Q49cjOzfZ04eF6X+HW4OlCMjalQr+GdcW4KgnzWI+
         gLrqzoMXtH1ZKW/9kL0B5OWxkbaXd4gPB5O1SQRbyFJwac98ffWT4YSH6cDeh+vxW7jO
         h7lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797944521; x=1798549321;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lLsGT7Nz7dkZfZu9r/5ymq9eNX8mDlaZ11ks5RhkIZY=;
        b=DhNPUp6rHolPE0QsOIxMDQo27aOT33dvmmq++yANHAS4eLgYq1qyIDLADDYKf7Z8Qs
         jXJoTgT63jyvTvTxcBfIz4+Yq3R7hB9DfvVfGash2YJsUO23deg2ZOfUp7cGqNovoYby
         f4n4D7/BkLW82hFILQkoO3WiWOL5wicEsGxq7CzR3RvIYxM2f8FkfUj8jce3CELqbkNc
         HqWwPyfuCU8Jy+k7N4vjPcvkSDJiqan1LK6kxLNJq1iu3KIllLnV8C/VECTTcfIB3pek
         hFGKaGgoPWXZZuP7jCeaFc2wh3RCts7GPNPq4FWLpW2kt2I6xae4kNtrRmplQYZEUA6P
         Ev4w==
X-Forwarded-Encrypted: i=1; AL+hErFAJ320T/RuB/lrzYvHc15D3At/jHtGwE7Jd1GyJcd1sukbH0bIT7d/d1JNnWmguYxMHAkEr8UqD8CLmMGt@lists.linux.dev
X-Gm-Message-State: AB4q+uHkVDBoI/tLL8aGyly8lGxwf6AQcSrsId3lrG9Dw1DBZEJvduoy
	k1d1BduAZK+jPixeV7Yi4YJxsZvbWW812m16jS6693YdOuoGd6oBxOa5
X-Gm-Gg: AZFdTZc723eY16+ttrHQqbHuzmyPZRKr2BYwCblQqh17t1u1PDAu801gVdyTlpO3kbj
	m0Hi4whYIUq/I4yKUBkX4kyyAOZMHIXKFnHRdcuWc833Wv0Zv8gAF2lLQFUMA86sWP97DKN7h5N
	6BV6xf2MCHJB2P12/zz45AL4cBb/gkIqD2F7gD5abHJT0oeuPipUSzcdrWgzk6xMTdG0pe692og
	X0lXjaHph0nrd6dTwjQ+mK4gebC2No8BThZi2ECi2RKs6R5ZBsw4/boOiktTPA75P8Np7IDnjE5
	TvCCEww1pAk7wUGfxSFKJ5iqVz/z9ApMJp0UTWlzv8Bj1iSUUzsWEC2eX38vmzREysGcUPkLhmu
	WIgBZiiKZMEWm5e8j7urpHu8NgRu7kgkTV2cKgo+ImME48k1QUJOrmbv8IDbChR8Wzol++ky84h
	4ER0serOX/clhAsWNMHKhTdfPMZq+lOOvo/05r2iIOufqQ/uJ+i0Lwy1URzxl5nw9dT10IjnC+T
	oWHZ5LV7b2+TqGAph7kdeneqvLIA2IgYXsJFsQXOhsqfWQFEWw2HtMeYkrM2kHoCyHeoEXYaiRH
	bv64MO881Cg0q2Xc/lddPzFN+lWHUyd+LxlNOKoq9Y7O/NAI0jur8zREL98j/8fa5SxaEAOeUrY
	M+ldn5YrhPkTfN1uBGczEqga/w5OuFQaWcW4xjCPkGwNVJ4Zoc6zj8u0aHy3KBsVjLdF20gdzgg
	t9xhNZR9/jMan5
X-Received: by 2002:a05:600d:82c5:b0:4bd:afed:266f with SMTP id 5b1f17b1804b1-4bdcf896660mr35294815e9.15.1797944520711;
        Tue, 22 Dec 2026 05:02:00 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm215527285e9.3.2026.12.22.05.01.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:02:00 -0800 (PST)
Date: Tue, 22 Dec 2026 16:01:57 +0300
From: Dan Carpenter <error27@gmail.com>
To: Lorenz Barta <lorenz.b.barta@gmail.com>
Cc: Maxime Ripard <mripard@kernel.org>,
	Paul Kocialkowski <paulk@sys-base.io>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: Re: [PATCH] staging: media: sunxi: cedrus: align arguments with open
 parenthesis
Message-ID: <ayp0xSla3hptcnmS@stanley.mountain>
References: <20261222123943.32535-1-lorenz.b.barta@gmail.com>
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
In-Reply-To: <20261222123943.32535-1-lorenz.b.barta@gmail.com>

On Tue, Dec 22, 2026 at 01:39:43PM +0100, Lorenz Barta wrote:
> Align multi-line function call arguments with the opening parenthesis in
> cedrus_device_run() to match the Linux kernel coding style. Some lines
> exceed 100 columns due to long V4L2 control macro names.

So, you're just exchanging one checkpatch warning for another...  The
original was better.

regards,
dan carpenter

