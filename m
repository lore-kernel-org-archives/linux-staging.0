Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029551;
	b=V7eAC5+Y7fASVlF2IjW2/UWqBu0ZkhVM7hpDa6itCRU01m3jN8iGbg9qFh60EFUgnJxF
	 wQI3IUjovceleSrnodmlcc7gTRWEnOZ7RUzZmrlQaVC9FzLYaVGojU4A3HSoCPA0Z/AC5
	 wKeJrZkOw9poFFesJ0m4i8SupxLW0n2z8UlXm0qY7wMpjqOqtjtNzOHXIVcg2oinogDH5
	 9P8FOk6F4AdpmPqlGCDUNLplRxE9bLreYKhkOLF2UitnthCXwp9gDp4xi3MIrzh0KdVb7
	 q0cEiawltHqhC67D4bnNA35R9uW5VDKLs9TSdcZHYBO+S6Lnosmx+6ALz7yXYLaVOHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=/21wEnNhqZ5gHh6MWlqUa3EGtUsiqwjBPw8G/YptNFQ=;
	b=zJwPhWX6+O+mBAsrKHhKu/FxlfwhKQ6LHOBJAShKCfjFJv8NhsPbsGH4Nce2JqE0ypnB
	 Gio1jrdCgycDhsW+cxClVWRCGiL4bQAWbvDz1uEJybaEKianMKPiO0utuK/hBHOhkLCDM
	 zG7tRlolXrxeuv5vKjrc7/8PEuBBl8HyYIPaSB4NyztOma1AfVoJa73LDull2LFCbzgRN
	 tf89OKBl+KMibe676FaSrN3xbgAZpYoiWxFuCbYbg7YddbQjLor1RYmIoTpp/phFjsPbD
	 Ro2AwdTOJhUxsiC4lv1B2G2znvQTZ9JGwKn9KLwHwHN7rYJ/yG/bb/aRnnPVdeSePUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wJurrpbv;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A48606A31C
	for <linux-staging@lists.linux.dev>; Mon, 30 Nov 2026 09:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66A48606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wJurrpbv
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso72056165e9.2
        for <linux-staging@lists.linux.dev>; Mon, 30 Nov 2026 01:05:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796029550; x=1796634350; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/21wEnNhqZ5gHh6MWlqUa3EGtUsiqwjBPw8G/YptNFQ=;
        b=wJurrpbv6yda1jZdTbgTa/lvZg4LSNprYl7MQGhhA0lfCfeyv+yA9Vyb5ZzS8McfcE
         gn8Ej6A/jYPAfzIPzkZBhhYImXQP6qkRoHEV5UBMvBscf3NVbAaIKVX8jtAGLbrybMNC
         rJ0jCNxO45X8ljBfMC2iZiMGXktgK0IH5GXU9CXT9PZw2vSDf2l7YJm+AbTh+mg53+sR
         hRjvqMCUZfubQcfvO+8/PDh4f7xBkP+xewJYS6NcfcbLnJu8Op+c94w6Bk+uztIMw5zK
         tdD5l+WRTvZ2KKEIFzvcyWNN3mX/UpuLb/dPf/6AONqZ6FOxiSDjP3rLLc+yRvK3Zn9f
         SVRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029550; x=1796634350;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/21wEnNhqZ5gHh6MWlqUa3EGtUsiqwjBPw8G/YptNFQ=;
        b=q4BwTGEMgpNvBGZH9qZau2gNXQ9ltVaXnidkhQontZ/yBKEKKtZpyk6EKca8adCjz1
         XtjwBF/RGU6Xp+2m/ti3cvN76/C8LQJ59AS+in/jCGzcs+TIyUI+qaZKJF1KkX5hvKYf
         /09Glxh61x4wmMehgLl0GFY6/JVLhoXwusI24GqWi+EHBGgVDTASa6gmRGfdCEUvz/SA
         OxcOBXeSpifY+6Frm47wf4wxMqvfmfVocY4C7ekpYlVO/eaKzYHVuzbRsoE86ZVMoLV/
         ZsE3tBA3yxSOIZlsMGPyApgLT0/iiFM5B2vy8sAn+zcGQOZj0ConGNqdjYSh18UEZWof
         UT5A==
X-Gm-Message-State: APuU4Z9dLbylr+qF6gfuFfbJjJKPebgSlJt3as4/cEQjZzmRlHmlO0is
	tf4Uqk2pwhtkgPX1WRlc/k226Dh61m7O20LoxuulYJZpjcAjNfNh3mhH
X-Gm-Gg: AZFdTZf8jecQ+glXC8rF6Qd50LWua9e0mJpeZpV4wkzk736xfJaWSRpEqDRFaZLZ0f7
	lRVZ1DCtBGoEpYk7dqEmINMHpY08xRyHkoYqxAAi1Hj99lpHBnlgqNEz2KFUesl/KHouEyI+dno
	7YIm1i7vMLHeAjd0PZhaB4LvajMS0OHQDigG6qJccBSbZxt+8ecNvRRMIhuKhw5ju+znRDN78zZ
	SOtGI7bnVCXhAS8V1HsgAn5tEPAKaVpEQwbiolVGUDB73AkD2IJslo/Ckwna/wKsH1aZXv/uQPe
	LextDrsDpaWg1i6Tu0w1tLlsDbXjwucEP9mOzpPsBOZQl0CL+Cxb8H1anjCwfeJKnVQWs6W7aWv
	tmgl0VDTg9ZQzEn4bq8A63sLplGjimXU07fh3+stPR49XhBsCYDDL/sq7PQzV2XuJJv74IsCWLz
	7DeqRb2T27RcCyyopT50AdlldDWKYTB9E2h2xV+V4+ljbTMbB35dcnJrXt+q8T8Alesh8RhAA/7
	j/o1D+pa6d5iH0VP/bixlWSzZq2WIjUFfz7xeln90u3dvm9M60vME/h4LVUB3pOGkkmmTSkL8/k
	fIyGW230kxNwzKM4R5e1SONfvUUrwns317/OA8lGH/Om1gPgEjuVAOtoLj61IZqHYuzEj4KzOBY
	rYcJFkY9LkBusEH/oU6oaG54kxggyqemf3q7say9CWFVDp9QE7AWDGJ7KafVWEBNIyYY=
X-Received: by 2002:a05:600c:828e:b0:4a1:e6a9:4086 with SMTP id 5b1f17b1804b1-4bb88785a99mr622005735e9.0.1796029549335;
        Mon, 30 Nov 2026 01:05:49 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8526cbd0sm1237620205e9.0.2026.11.30.01.05.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:05:48 -0800 (PST)
Date: Mon, 30 Nov 2026 12:05:45 +0300
From: Dan Carpenter <error27@gmail.com>
To: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
Cc: linux-staging@lists.linux.dev
Subject: Re: [QUESTION] staging: When should static functions be marked
 inline?
Message-ID: <aw08aeXUSBKISfXL@stanley.mountain>
References: <CAGLmz9+QiQFugmn86ALnB5p9astDpQQp2xEENaOwGDZh8-Uu5g@mail.gmail.com>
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
In-Reply-To: <CAGLmz9+QiQFugmn86ALnB5p9astDpQQp2xEENaOwGDZh8-Uu5g@mail.gmail.com>

Generally static is enough.  The compiler often ignores the inline anyway
and decides on its own what to do.  Use __always_inline if A) the
compiler gets it wrong really and B) benchmarking shows that it needs to
be inlined.

This mostly affects new code.  With old code, just leave it as-is unless
there is a bug.  Removing the inline doesn't really make the code more
readable so it's not worth the churn.

regards,
dan carpenter

