Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586849;
	b=PXZYl2vexjo3FjXaRODYo2TH3lJlIa87vTDWZnmNkVM/mwz4zZtyNqmJ/S1dPfP57n7m
	 8zzoc42ESt+ckE3T3OgY6oEKfei56FXPYZVCHqK8TS2k8L5OCWqFYxndOhpQXFo5ENruK
	 XhtOTJ4fbOdEwCDzRlTOmIxoWK0ot2rwbqShzu+IpYo8+7lhhcwATntq75zmGF1wuMe6F
	 paXenUcyrhIxWmFbSbJwUaPtTHCgfRV1Z2AhjhI14oeHuu2fdAUNFGFLUlGnLObhz+Vci
	 bRI/No+LF9DggnbkRaRB0m/ofKdFV3YejlueHuWlLagRKqiXlEYHck4Wxfm72RtPhhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=CY1BLCuWcVtEodBzR4l1eLM9IVmVxGzopRKcjsK1aMY=;
	b=z3+hwBHqQkkZQHfIiyvSHU0BEBNH6e5uVSHMNeO7N5zuQ9krm4spQ3xqbqnqs6sfh9F3
	 HU+VkEFdg/Py32TsG1Ttkdj3X9GVnD/Jm774zTWfrZjTfkHlH1ckSZEP0kQZYuqfPPUx8
	 9xd0Mtuir+x7nIbQFj9n1nspwAlD9u+psGOXH5coMlimZo8U1UFv6ZAxCWyLHSJgWeF32
	 JvmjvdCHzWL97jqnoOTM3cc2xFZ39AR+rX4lMJms+I9DakFh+EWQP7+1G8pfMZ2Jrpszw
	 jFZ8BCjH4WUE7MR95ndh97ml2x6YPEmbYWRIuGYZ/tFlIp6cItM3MQ7MWbzYGP2saaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iUiHtHAk;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CC8D606A32D
	for <linux-staging@lists.linux.dev>; Fri, 18 Dec 2026 09:40:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CC8D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iUiHtHAk
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc36889656so11282415e9.0
        for <linux-staging@lists.linux.dev>; Fri, 18 Dec 2026 01:40:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797586847; x=1798191647; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CY1BLCuWcVtEodBzR4l1eLM9IVmVxGzopRKcjsK1aMY=;
        b=iUiHtHAkrhJwLzhGlRPkKVkR10DyP7fWtdIU3dH3SdWLMTXTEAFPYkZDXiNmwkoXWP
         rmEa5xxPE0R3yY3rYOcccVk85AjBlJW53+YDEnjtvY+ekwC01H8PQB9nhSrkS3+DqU2x
         qI1MG9G2al9k8QUN3AXrVBXQOKTgSLC6UUhhGFvmzFWclcWPaRLOjgFaFpTk1g3gNIJp
         FvCw/tJIWje72gawwR1VKMb2Zkig3ejAajrHpupQTkHo3rUIoPQA30+PUNzE56CqCYLG
         fbiYdTtazSBvseQG6V/+m38dC82Z6ShWGh0wl7uSPpEIEhTicA/MKkftj6vh2SaxWlNG
         fHTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586847; x=1798191647;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CY1BLCuWcVtEodBzR4l1eLM9IVmVxGzopRKcjsK1aMY=;
        b=AzxqzHtArLZkGnIqatXd+mJkO0DJvdvIoC9n5XIBosHqexHbXRTLZMMpKm7r8UzmSr
         14AnwhWQnDAfPRFyi81bLnn/QklqojoVvqMc9BAwdG3K+ZmqcYraSsQn8ztQsJ7eHPrR
         FJa+bwf/Y+tKIjVr03oA/IDzvtH/Lac0l0G3uCBWMmKaRYPfk2fXiagzE6hmQmYxuo31
         aJ4r8y4je2DYkRbNkMegf7PK10DU1HpuAfOX71NgUUAio8xOP6BNjo7CruF5QOC3yi2R
         m3ppVm+zqimq2inIMKdvdvzmb6EkK/Lj7cupQBXoo5BEUqw7OeaAwr6raPBq/AnLVAZf
         uMVw==
X-Forwarded-Encrypted: i=1; AL+hErG9qCtmS88u5m82gxNB6esu04ookz4eeFbTUjx7g+CsCQcUm2WepofLkAPGbJbGNBqb0IUmiGJEEr4SCpDx@lists.linux.dev
X-Gm-Message-State: AB4q+uFUh2RxDNwqU4c5L3LrAWwlSJhZQP6nqrGdq4aye32GGHcAX7b8
	W5FfMfOeA8F38Aj4llLXeEXk1DFjE5h7CBX80qR9dfnNNEPNSVaYwdjE
X-Gm-Gg: AZFdTZdcdLJLjjS8T7E15ZETmAt9LCsv3OB/OeLXrOtV55wf8+ygjG4/0NGqmuS41xC
	m01CejAO5TJnMoxJGUY8/1VAohVhHOu9Vn6fXQGciT3+eOEtXeMGCv/UMe4FTfk04Aek+elklOu
	I6OWdEQUoX4621Lgxyhv652OZ1VUrzHtQVSSPxTdGepJQnGzNCFJNAuiBVaHoSfgawqfHsNAUqv
	K8PbXdUtaVUGrjGBGUucfpmMwP4i5JZba0iPOSe0BHekqet2GgOxfiuMN0cbzH1PBhbQmUCbNx5
	BiLjf/fpQJGKry3tZxzrMCwIs3R0EU56G7+15MF5bseEyKR8YJUkpxHZxYJSqaKEbHGjyAtcZ+U
	QVVME2oxrkskBRymGMXVDLBdP+lBp/uR2sPptVnugeDgW0Wy1xBHigl/9NA8qZBOENgO6mQaYwN
	oZwVQM10+0MTywd6nBINqrXGPbDwr5tEt/dAyHF2Q1iQmmpVW8ZDi/LAfdLgFqdQFZ161yDsEkG
	GVjcK5P0YVZiMGj0rfTR+9Y9Bfa7KdcstEJlMP4ieClnpP3XlVfQeU+igNRB/K/n0uXs0HSr9Lt
	hchPs+ClN5i9TAzhKyk6aXWK5O6JTEtNFYap6bFitZrgySYfwE2Llsje7OXxMML8XN5cudYA7ju
	ZUNhPjVOcuYm3ywNGZAevk0paI0OXjrNB23Q6Aw2BqfQgY38B1l2Z4D09R9Nm0p91JAlW5IQGg9
	hhhRqoxI5GKVx1yL4=
X-Received: by 2002:a05:600c:a012:b0:4bd:9cbc:bd0 with SMTP id 5b1f17b1804b1-4bd9e0cde3cmr70300785e9.19.1797586847327;
        Fri, 18 Dec 2026 01:40:47 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b5d08sm274294025e9.14.2026.12.18.01.40.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:40:46 -0800 (PST)
Date: Fri, 18 Dec 2026 12:40:43 +0300
From: Dan Carpenter <error27@gmail.com>
To: Petr Nemecek <petr.nemec11111@gmail.com>
Cc: gregkh@linuxfoundation.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH v4] staging: octeon: remove duplicate function "strscpy"
Message-ID: <ayT_m48x_rqkuywK@stanley.mountain>
References: <20261217164503.53191-1-petr.nemec11111@gmail.com>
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
In-Reply-To: <20261217164503.53191-1-petr.nemec11111@gmail.com>

On Thu, Dec 17, 2026 at 05:45:03PM +0100, Petr Nemecek wrote:
> - Remove duplicated function "strscpy"
> - Create array of char with length 16 and set interface name by switch case
>   and then execute "strscpy" function
> 
> Signed-off-by: Petr Nemecek <petr.nemec11111@gmail.com>
> ---

Please, wait a day between resends.

https://staticthinking.wordpress.com/2022/07/27/how-to-send-a-v2-patch/

regards,
dan carpenter

