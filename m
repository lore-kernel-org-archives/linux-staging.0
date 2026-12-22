Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944458;
	b=3cLpHlLxGQuiAJrRd7cKq7owpvYkHlr4mvHm9lIvakpIjSxu3bOPPXtRaQW4OCXCr5kD
	 pnVjyHZE6t0kpKGJSuZzfTGdO6sLG1l1h/YbpnYG1a5UauYIZVAoSf64VUQBterC8oMnB
	 aWevoPJMr0rGkl4GmWiVx1RjDrnTsz+uIV1kEmDslQF40GrjMN4EdGBvR8iwn+F30mrGz
	 ONnjs3JIfMVVoxrpx3Ci+9vsssGhJMvqoDjHMKQn0oF6ePqF4whlRqU0lVOG2l91ikqM6
	 jT5IjI4uORhBUJjtjDoRweNuaYyO45ijsTyA4kFr4TCaLWL7c0dnj1aiO6meAFZHT1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=vTPrHH9A7d9NPJN+E6kLHOGgYbnboXTmPyD4BTi5pYc=;
	b=QP+iQtDu0ZrRA/1dhbY4ckaoYr+26Z0mTtxmxri4Ee/DZWsVvpBN/W9Y6SkSH3cMkx5z
	 FutU3J6b2jHrYVvMwhjRnMxIwYjRtwFp8RsP0t86Z0+l13A3WdV1jWvO9XFw+RHY+71ZA
	 ZJPBov6ym6NVufyJDXnRLq1fArzHHzst6eBPLmZjg+S4J4fCtEOubip74HawzlEn5ud+1
	 5mRxGsys6mdcd5R5VFIrD4XNyX/lt4rq+/Y1LrT0PefTDLi3BJbr38e++zBZwFlbS8YCh
	 Lf6q6oK6fKT6PbumKWNWF9eqtcWWu1lNwYp8jCkI+AjHL8a6QwsoUMnwDXPRlWfWuuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h4mbqhTt;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC0F0606A31A
	for <linux-staging@lists.linux.dev>; Tue, 22 Dec 2026 13:00:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC0F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h4mbqhTt
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso3726795e9.3
        for <linux-staging@lists.linux.dev>; Tue, 22 Dec 2026 05:00:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797944456; x=1798549256; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vTPrHH9A7d9NPJN+E6kLHOGgYbnboXTmPyD4BTi5pYc=;
        b=h4mbqhTtLGxRv1ckD3Ln5qDvPZCMU/KKdhtCy/SAlPL4vlAQsYrev8imHmA3Ks6QTh
         4xcfCYJOqmfoHnLccqNA4aKJrIhJTL/65YnqtqRs9fMYTtC+MOJahEMHW89cMJtcr63W
         PR1IInc15A+19RbxNWyxRDvRgRtp7qEetrYUcvKZCetQ4H/e7MxOSASOvwjMHp5q+vsV
         1MG5RTDuvReC02oN+ZbFkKpi+WZWAOhNWdMGPbXhqkpp0LaG5Ake2BlY6Li2ikS284lz
         hhOTRz8unD0oSYaBB64LK75z9E04lF2fjTYjjio2J8hcxrycXlHlj8m3ZAJx8CAZL9pT
         MW9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797944456; x=1798549256;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vTPrHH9A7d9NPJN+E6kLHOGgYbnboXTmPyD4BTi5pYc=;
        b=yFO0FeQ2mGJh5aGTfxrkDGl9RfxKcnJn+aXPuJLLuHV3ynxHrJ7Ic5Ka1GVKvXZlkg
         9c/sJwcT8HMgKXcJ7frSh6Vl071H2+dh1+aNGAdXmIzyj5j2nm1+d3IXz7SsPEtqav6f
         RrgVG7P/6uUZr6xbcpHpJ2tzhYlhOCr9US8eAtQJxMdUjsp+Z6+H96zssZu2Dui+OcY6
         jrYE/bT07xMDNCOM7K5PssY0ubSLgBuTERD5x+PUNWnt9B6kVYbkMPqrKz9+CAxiIrMx
         aMUxD/+zQrL9xtrlpyK0PkV6hGfvNA7Cz2mMpEKrVmwYBAYyXaJ2zeDd0lFz8n5wI5yY
         3vow==
X-Forwarded-Encrypted: i=1; AL+hErFfs2aXmKRcbusTsrfF1rLz0MxOpyC7uCE724G3OTmonksu9ro2xM+nNU+10l/igfq8qJonRNSjVIW7LFyX@lists.linux.dev
X-Gm-Message-State: AB4q+uHS/rkLI4lW1HOUW9vUedIauy0XVn8uhgrMaUjQJLt40hnhpFYV
	kyJxybhvgQaez8GUkcFvnKNCzXoWY5wGJBUjXr3P3TLggRHkfUzSARz2
X-Gm-Gg: AZFdTZcj+t9ko9JAXd2gWd37aboLlHvn3K6I98YVxSRLVMpryMSuwX2YzjtFzVTrVoT
	TuQap3+rreOyUVsFAbcE+lkUpoEFA7mUbqWdwG4cJWCNSk3yoEWIQs18ZEDfHS2jv13o5Zn4fdn
	9b4Wf47N81WwxVawqIlPMrLjGvTJtW/ym6H9AWate2d7dLw8rFl2tu2/GozIW7D8JOy6qcjlIYs
	+vcV4ufKTkr1GFrBH9TX76S641WKsi/47zIMIqQKqisrGy70SA9JE1KJgMMXeOwv9Kd8czN1Ojk
	omXJwH7T9HgO5/ACygoiGcXJs3PYywT+PxYmJvzwK+t7UytpogS6TAtntcxaU0HKEB9Hojj1EB1
	LjiAfBaaPbf2AxUi3r7d6S2cK0kqYz2Epp4yUzLlv5LP6K6idIUtxerlz19NwXU015PExoMhG5X
	juj5vSPoLkdUiUUKIYGRX8VyKCs81stnxXdBrpA1bp2OYo5dX9xY1ieVru4dC9ttwNlFj4lQdum
	F/j1dzvUdFJgGWlzNtLesHtkq8GtgJQpnOwPH3XCI64KxeDAnSiLplMzHGFRLjgmtaLbd7fAtr1
	RyiZ8xKCIxUb51K/sX9e9Oosly1UrMgGDeYpgD0VTgfXTfNZ3/YK7c7mwjzLJHa4lDiLDttg1G4
	0glBa/AugeKJnKAK8coT0MBU1ln8K6T9uZ+Zr/8WT4O/+jUSD+sVQfLEfndTiWFVWzhN3SW79bb
	Ca5iltmb5NVlU3
X-Received: by 2002:a05:600c:638f:b0:4bc:ae4:81f3 with SMTP id 5b1f17b1804b1-4bdcf8e76fbmr37585075e9.32.1797944455761;
        Tue, 22 Dec 2026 05:00:55 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef902c4529sm22117672f8f.28.2026.12.22.05.00.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:00:55 -0800 (PST)
Date: Tue, 22 Dec 2026 16:00:51 +0300
From: Dan Carpenter <error27@gmail.com>
To: Lorenz Barta <lorenz.b.barta@gmail.com>
Cc: Viresh Kumar <vireshk@kernel.org>, Johan Hovold <johan@kernel.org>,
	Alex Elder <elder@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: greybus: fw-management: align arguments with
 open parenthesis
Message-ID: <ayp0g73s6ry4dXWW@stanley.mountain>
References: <20261222122112.25454-1-lorenz.b.barta@gmail.com>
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
In-Reply-To: <20261222122112.25454-1-lorenz.b.barta@gmail.com>

On Tue, Dec 22, 2026 at 01:21:12PM +0100, Lorenz Barta wrote:
> Align function arguments on subsequent lines with the opening parenthesis
> in fw_mgmt_ioctl() to satisfy checkpatch.pl.
> 
> Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>

You're working against an old tree.  Work against linux-next or
staging-next.

regards,
dan carpenter

