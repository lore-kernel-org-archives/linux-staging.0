Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796404090;
	b=0Rz7bp9giLTWKAx6O9hbKIZ4oFph3GvgoQuMJRrckxXC7ml9Bo7heVWyXgkDCR4XZJYD
	 rGfgd+qjO0wVgGeudD0vcDvc2S9/2/FFnmtVxjXVP+f6A++9JaMGqa7f0Zyn9ivDO8JmL
	 /W1c3uaR6e3mUsMZWxXfBVLXIXbAICDEhqRe+iVQ3blGBWqRuCWMCrqyz64F983eyt7Up
	 ucfrjKRZ24mn2PdHYSqIpSl3I+GOHnO1FYPijR2Qxe5mtyZxpc7OTC+TB/e5qh4TsRZAt
	 2Ti/t49tMhrh2ZW10zQ1E/io0wlgE4N17j3qVupMP9QkcAxxUFQdoPyYwWXOgX/nKPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404090;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=YlYZzG2l/0Uy+k8llDdJLvocfJvDr1In+m7NcnDv2M0=;
	b=sLldlVE9SD8wUNJmZrEmkf7YxnwzRvtzritrXILTnMOVzaQNBtGKQp5cuMiluULv65ZN
	 UmL45jLza3mmTqfsfn2unbTL5YfgC98BBzMhiVm2umn3gi8Sy7DgTssh9uhZ4mZfz+nHu
	 S3qiLdJP09sRSoXnLKzAe24F+Zr/d8APGwpeTatOchLYge1/0zS2zjUN1J9XnfjsbGjlj
	 0UcUbpceIhSIYn9S8Neqb5IP0d0R7gYMdZ6YDWsf4sCgMXHxdQHyIUzAdQvSCVdi37bBP
	 cNPOFXgLGcnYwQo0xUNoPhWTUK5fYZQ6FMUlctbeSAcCC3EcFGgWm3FiKjXi6peZ3Nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XZgHQaar;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65087606A689
	for <linux-staging@lists.linux.dev>; Fri,  4 Dec 2026 17:08:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65087606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XZgHQaar
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4e2fcc300so11459937b3.2
        for <linux-staging@lists.linux.dev>; Fri, 04 Dec 2026 09:08:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796404089; cv=none;
        d=google.com; s=arc-20260327;
        b=dej/DGoICnL/sDzCVswaUORh6XR40frIqEcqs+VeXitj4PrIhbMQbLffg6zNDl8D5K
         p9GpbYuxH59/P/2kKXAuyvqwu7S2okfv/snZjMOlLiA4YKwQItAYMGF1fNWQOnpzjxoz
         /iOlHpeDk00Ua8t/GZ+79EtnfALKjP7//i1eifYCZbEsxL9zSC4XsKF3ZHC11h+C+cuh
         TpFzNeKJA+5SaWpuOEhSlGcRl4RdxfMRcEZPHsJ2+WH9VOdMo/g217e0MluZqbvnmdU8
         MpTmQ7s5hV1cB7yS38+YsGijamNNTK2Z6Vfk6ts7KBQtGb4LeGEb+rdwfZMVCgQDxKyw
         fOdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=YlYZzG2l/0Uy+k8llDdJLvocfJvDr1In+m7NcnDv2M0=;
        fh=ARgJ2wOjoWg1huHqpuv6iV6Wzg8DR+CJDwSGcAV+rMA=;
        b=o/p6/gdH1VVAJ/uDM3gKdhKLn0Qdz2c31YnrIpS99eglycnZhnNg0Fae70q99beDes
         KsnrcY05GergZQnLb3Wo/gy3v6GavODNpsWNjiD6E0Uk9jzI8abS+/CQWtc22j9oyRk3
         8vv8y0h7608qHdozAI9S2KfTrgIA1N5EtCMzsehn23oDeNMQjuyg26JizLs+RwLUMsCu
         A3bKRmPZYxyA7ztx6wpuQDihJPYuB2oJOc8hbV94e3cBrKzNS0IOMwaC2XS5dvudNkw8
         3fg549uKBxc33IQ4SNfiJMnxz4cdAW81fOaYBL0zI4ixRpHNPChJ7MLsR08KQfFGUYHx
         VUbQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796404089; x=1797008889; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YlYZzG2l/0Uy+k8llDdJLvocfJvDr1In+m7NcnDv2M0=;
        b=XZgHQaarsc2VSzSEkiiG1/XhJ0JXqJpC5BkzwCYNECSztjBW54Q6qhtDUJAspSW6m1
         RTYUwP8QUtAL99gZrqbxsd4+umqZq9c9Vhq2NHY7rlcjeZ3Bt1r8ctqo468hUB2xE8D4
         nPc92eUneEkPI/EVPAsG9Z/h028vHlmtPsdU+qRmhfzQg3nST5APHhV2MA6bq5ePlegz
         kY+o0N/60xmJNCX31R6kZLXJGOAQWuib2HG13MGxlAWW0r+S5HaX0sClCbBij6KOgj02
         5zVcvgyQL2WbzuWM0lqrIDjutNTwGpbKqsYiMTeUEJwbQAQM88DhqYpd38Qrhj3Bo2B4
         uqng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796404089; x=1797008889;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YlYZzG2l/0Uy+k8llDdJLvocfJvDr1In+m7NcnDv2M0=;
        b=UyekrMHn4YCRT41CPdVsG2gZxsFjbwKDkt8oLGRZguPjdsc2hnbCwEBDNKmtULbEPl
         q0Ab2qK2oHCH1RYHXYxl4/+zQ4DwxRsL2CUbkO2l9GDMG3pz6tmHp7u1YtoMiX53Va55
         8LrTLJgubh1F6uQYbry55KhhLAN2dRGzumiertKOI01bTTeinhkszFTg8MeQKMQQlfZa
         16pULk3vRUpzpFwEXXeKtq6xqgdaw517yxrzDtot62uFIrvl8Wj1Kyy9Wnv7vTuYuqkD
         dQui2yJp3SAFVSfxt6TFKTqWZDXrOEMdW/pFLUKVhporiPlwqPp1+lisaD/wtPw9RayM
         UZ/Q==
X-Forwarded-Encrypted: i=1; AL+hErGZBansq5wo+3+xAtwHdE1OSQtnnqxMhw1r4rWYdrO9pXU5rud3BGma5CvvZWGDSH8XdWnw24X1jRq+tzjh@lists.linux.dev
X-Gm-Message-State: AB4q+uE4pm4hwRw9baxAWpeNzBONdqaZE7sahqpgCw27nlHlD9nlP1m6
	cXxFvcFyo0WebK1S4hilp2C75pIeBbwbJpUAkgBS5IoH7KD1a+CIS1RFrPvWfisc003iCuOVV+b
	klBwqhuOaI7qApvAF/FUkV9djA7BMriG6+NjM
X-Gm-Gg: AZFdTZfyWc4/1I4ifu7UuJsQdRAHhtlkd9HjpIqP3ia37PZ+oDAoc/t3NdE1Txo+BaZ
	ddfOvbrmwfRew7/aL58VMOEIrQO1pqOK6iRue+x0mlUdDf+YbwsL+jZ0ni8VoOIqQIBUyRDP3Aq
	Yz8mzeRvVLsGJyH1/elzsPlWJNnzRNAQjJziN2SZ6j+x0atPiqusLaggqdUgvn6jqzMSgf9yDzm
	p9xNLsg7uHF+oHuvcfhVz+F1dzePt7yITwBNBpdM8w4GNlt++RODRn6ys2Hp7O6yq88kH6xO8va
	Ny9U63ynvcEBy+pT11E01XC5xc6aizJ+Ni5swnHOHYulblrUz0kPfjwpAJJnSRzFVwYn9IGBwDV
	CY/cDbqUyRmaqXAITMCp3fKgQ1i5sfSexUCWmGL2OyEAQUgH3WhxhaclZz/yQ59gU6QlGOxY=
X-Received: by 2002:a05:690c:789:b0:8b4:cd96:e2e3 with SMTP id
 00721157ae682-8b659da88f1mr11499927b3.4.1796404089326; Fri, 04 Dec 2026
 09:08:09 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 4 Dec 2026 17:08:08 +0000
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?T21hciBZacSfaXRjYW4gTWVuZ8O8?= <menguomary@gmail.com>
Date: Fri, 4 Dec 2026 17:08:08 +0000
X-Gm-Features: Aa3M54rI6arPujk-NwbPCNRu_3cNqHyEaIqXxx1NsJVzUlnDRFOyrtwcfh7_rhc
Message-ID: <CAE5crmQxN+bMu3XewnyZ-CpskznBm9Ea_EdAoAjARbnbGHmStw@mail.gmail.com>
Subject: [PATCH] staging: greybus: bootrom: fix firmware size endianness in
 debug log
To: vireshk@kernel.org, johan@kernel.org, elder@kernel.org, 
	gregkh@linuxfoundation.org
Cc: greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

In gb_bootrom_firmware_size_request(), size_response->size is a __le32
field populated with cpu_to_le32(bootrom->fw->size). Printing
size_response->size directly with %u outputs a byte-swapped value on
big-endian hosts.

Print bootrom->fw->size directly with %zu instead so the logged size is
always in host byte order.

Signed-off-by: Omar Yi=C4=9Fitcan Meng=C3=BC <menguomary@gmail.com>
---
 drivers/staging/greybus/bootrom.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/greybus/bootrom.c
b/drivers/staging/greybus/bootrom.c
index fb1fbd3f7b9..4e225084851 100644
--- a/drivers/staging/greybus/bootrom.c
+++ b/drivers/staging/greybus/bootrom.c
@@ -222,8 +222,8 @@ static int gb_bootrom_firmware_size_request(struct
gb_operation *op)
 	size_response =3D op->response->payload;
 	size_response->size =3D cpu_to_le32(bootrom->fw->size);

-	dev_dbg(dev, "%s: firmware size %u bytes\n",
-		__func__, size_response->size);
+	dev_dbg(dev, "%s: firmware size %zu bytes\n",
+		__func__, bootrom->fw->size);

 unlock:
 	mutex_unlock(&bootrom->mutex);
--=20
2.53.0
