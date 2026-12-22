Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942082;
	b=0H2mWlvwQINXrehrCCyVJLaYEAunl0dqTMQBIU1cvDVxYsNchDP/cbwNkvJ51SvRIn5Z
	 g4Od27AYDeT8CI7DSbRaRFJZ15M00Qae8t6SiuYhqPaIcy+FWmxv848hwzGlDRUckEwSY
	 7pU9XBsFl20tvqVQdhMm8vdjhaDb8EiTSasZZ7fMEPIowjJe+7Y6QyYmnRpFVw2oDGh8z
	 P07V4fa9jFBFPrp9RryNgMK7RUJqj7nsb9LPMVBPz8waYEgjHrb7v+y68SJ0+W/cHZpVN
	 HgGzlb+WI0RnsWGRZFQQamZSVXmp4uSPTYS883S8UseLsA7vSt7QZED+HLmxecrWieg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JlAq21lhIlu7/x8l7yfQYWdmV09O2WDB4OfUpHOUw34=;
	b=MfoWoNFjT/vphJYfNTvQVbeqTRIqULhwyNOo2ZSf3klak7zk7W3+qb29YxT7HpBLjg6y
	 44ackTDTQSve6U3neEgF0bM2RzUF3XRrpued3pleVsDeetC+78gqozNBRCbS9DfmuTaAB
	 2zpiKlFhlBbzgq5FQ5k5uZUpyuxTbbd3Rlhyav9WuQ77++dtRcqqjyNo63wOF10ETFQv1
	 4Qx8A/hITJszj8oKMXd2JXaMSmH2SvVROSGIaod4Yh/sRYfjrSTHwwnRawHHjiYkEJk7J
	 k7EhZKIktXQnt9iuFxtJbdy2CAg3bAl4eMO/R2MGy9PQKxouLKk2NZrkRZCWQv49mlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lwoEopsM;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEB00606A333
	for <linux-staging@lists.linux.dev>; Tue, 22 Dec 2026 12:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEB00606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lwoEopsM
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so7121815e9.2
        for <linux-staging@lists.linux.dev>; Tue, 22 Dec 2026 04:21:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942080; x=1798546880; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JlAq21lhIlu7/x8l7yfQYWdmV09O2WDB4OfUpHOUw34=;
        b=lwoEopsMK7qorn67SJBR4dy8Z3QaEMKay/5pPcrG0prg/m4DEftgQJLzPVZPmS6Ml9
         +XXZcF6oJ0BrKr53w2yKR66/tpEDXHKaodU40BUuYHlOpO2YmNEi4gMPw6JEyANCYSVU
         i1ywVsd9KElC6ZEeVJCVM7IPGzevhiOePVsGfNEHp8ULD7r89krzWGH6G7/+hECdIKr9
         1vBOE+HF4SMycY5mfQwHiwGv8LUMsflNnbQtFdIoU4LRmCghyve5JjnP28sB/0oR3Y0Z
         EVS1+COPvwouMBdk5HSz5kWgFmEL/QT2dZv/mFeG41mGrmD3YoCRUBz3tvHHeHti0UU+
         E3zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942080; x=1798546880;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JlAq21lhIlu7/x8l7yfQYWdmV09O2WDB4OfUpHOUw34=;
        b=NlhSmEUsy25g1vNOkMmsUYwvqJCMkhuejT4kN8rvV5fGdk15wh57WEKwKO0sngbgby
         X+UsBDA9AXlqbXLLp7GEeXeUBsrSRI6D9vM+5FeXyd+1yjKw0BpdqsEpdkuJvv/mOzcL
         aprM6p7CbwqQG3+4w+IH99BrJBkPxl6gptw5CNoQJUE+WQR4wz4xsB7aWfsuVG5mKI9+
         3tZIjZLrvu5VINjlXsLg+8AUsRh3TaxVfQbFNL3Rdqrpzi4kG3iG1iaoLZnFLhHa7mYo
         R+MjvW2AHdbAFx4T3a9VaFMvZAOpHj0qCKhycYllBBhWCl60HZ7DT4lEXIhMpIBgJ0LS
         TAOQ==
X-Forwarded-Encrypted: i=1; AL+hErEfqTQVeVKQzVu444ZrucvJWKf1IGAEoWWs09/TknGK82C24IlSCah6ka+AbgEp0Y9gaH6AfxqJFIrUnyfp@lists.linux.dev
X-Gm-Message-State: AB4q+uFq1eR4FSG9Gm0VyWupFeNvnmjYlkcayZIUCqMRXK4l07V6LmcH
	RawjToY0r81p59bo7f+aW9quWo/5EbrTXv3HlxaZpvGtSdyTE+a8PuPw
X-Gm-Gg: AZFdTZeI0cBw9BpOVdLDX1WzZnCAARu8p9lzMNOCK/KJahDvL5R6rWKsLU6wGq3NMM1
	yL/LW9pSuaSIaV/nYw1nwSqJ+/aBi9xf52NOi6QB4otL59aReL3nPAAWOsdjZoglzDsUzheUXAP
	v+HL505/Gvm6GqlPYWwOz/uylmzwMEC3aUmM9KNi1iYutDlQvl4P+PFJ4TNLcckB3hJOz+gpUlt
	1GZCq7P1FUZx+F1AGraQ6hJqy0nXyscTKqunXIUok+N/u2bqIHVwvB656yvbNvejYbOK/aunB85
	3ycuRVYxTbcNgcR4eG6O3qews7KhPgXodHLyn0dwaG19l+DhYhom3Src8Bb/VI24neNIyNMWBdB
	ghkTJ6d8OXR+YweVx0Sx/sxEb5mUZ7B7Ud6mUmYncehXG0WSWA5yRXbjJ+cLcWzJVUOBE43bX6K
	Vi8j1C+68zIFIQUAp+Jq+niabtvsZyFjvNU+7w/m9FX0kvbLPZq/gUXoybXz58avqfkTbP/NLPK
	6q7Ynkqlm00+9T0F9gk/YqVmtWMbChjwhoaoIgPGONOZiqJqgUTIgCNxEv9mSylPl+MZmZu/XIM
	FVm6ZRBWad6xwmh/YBWgxwcjhaiY3/M1fOPao6Ji+8bt0iKgbWw0JbyqArBr2NbzCX0/F1moB3u
	1VgGrWQh5tDBXahvAUHqBewZwhWxUeGCu
X-Received: by 2002:a05:600c:c106:b0:4bd:bb06:c60a with SMTP id 5b1f17b1804b1-4bdcf8b93bemr27448295e9.7.1797942080176;
        Tue, 22 Dec 2026 04:21:20 -0800 (PST)
Received: from lorenzcoder.home (217-149-165-214.nat.highway.telekom.at. [217.149.165.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcec99e9asm43973265e9.10.2026.12.22.04.21.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:21:19 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: Viresh Kumar <vireshk@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Alex Elder <elder@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: greybus-dev@lists.linaro.org,
	linux-staging@lists.linux.dev,
	Lorenz Barta <lorenz.b.barta@gmail.com>
Subject: [PATCH] staging: greybus: fw-management: align arguments with open parenthesis
Date: Tue, 22 Dec 2026 13:21:12 +0100
Message-ID: <20261222122112.25454-1-lorenz.b.barta@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Align function arguments on subsequent lines with the opening parenthesis
in fw_mgmt_ioctl() to satisfy checkpatch.pl.

Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
---
 drivers/staging/greybus/fw-management.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/staging/greybus/fw-management.c b/drivers/staging/greybus/fw-management.c
index 2060ce9f6..e20e9136c 100644
--- a/drivers/staging/greybus/fw-management.c
+++ b/drivers/staging/greybus/fw-management.c
@@ -434,7 +434,8 @@ static int fw_mgmt_ioctl(struct fw_mgmt *fw_mgmt, unsigned int cmd,
 			return -EFAULT;
 
 		ret = fw_mgmt_load_and_validate_operation(fw_mgmt,
-							  intf_load.load_method, intf_load.firmware_tag);
+							  intf_load.load_method,
+							  intf_load.firmware_tag);
 		if (ret)
 			return ret;
 
-- 
2.53.0

