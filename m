Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899293;
	b=jrMEwoNM+Nx6cISYqggrH6B87+FVXEhfkyuW0kA1wlOht8Z+hxmMUDdQC9mBeapEoEBG
	 xF9zCVSLe2vQpH4WqqnDGf9Ri+sFBoDEzdeCfLTAcxz+CeE8yO3//tWj2MFcOiPGmA2zu
	 aes0w+OBPMuF6lZXb2AQLMj7UKxr0vptxD22tzvvHZz4X3T7LoNtkMDUd/mYpG7t6xVGM
	 Hi4dUxz3AKU4C7XNUtmW/CXcOzHtNSpspl94eaVrmws/FTJgAORsWG7sDTJyDtgCd/sC9
	 Lh8vlJuX6sm8IS8EKoXrC2xquMAE61uh2kET8R2cWr6Ioi2eaMz+O02Dx8ctv3uvhNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899293;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qABfgGm8Khzsl1uQqeXEhVmAnrwXDChpQUN7ObMsBpU=;
	b=AOok46vP4QVpfsn0VB0x7UMmST3aJhGtrwuqeoN9wIneOrOizVTcXYrCkpEv2tLzJIYE
	 jvoBoTvnvv0oW6CMwhZgdAnGi13Mm3xLouGXnB53WqAzBaFYltfuRU/llQylAMzOKsZB3
	 UCaz4W0SDI7QovOc6poyAjeDTH3q4AI2909rVrzEkF5fLq0+rEc96MBODSk0hPQIdMYnd
	 qTtTSg46ohS5gUBCgZ9ZKfGAWvm25wGWjtId9iYluGmhgHHPeZCQEheT5Xi+v6pt0MS53
	 NAoWY2bYXWVgG//sOU7+N/Ek3O9TiLd1hf8LGfuBJ0XimrOh65tI16Jrt8D6qNZmsuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="D4AR+7t/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JS53S+fD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 712B0606A31D
	for <linux-staging@lists.linux.dev>; Thu, 10 Dec 2026 10:41:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 712B0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D4AR+7t/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JS53S+fD
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7SDZR3900661
	for <linux-staging@lists.linux.dev>; Thu, 10 Dec 2026 10:41:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=qABfgGm8Khz
	sl1uQqeXEhVmAnrwXDChpQUN7ObMsBpU=; b=D4AR+7t/Cbic7vNICtzSniMKMCK
	l4fBOZF77XcWGWB0c2VJJW2XWGlb/rDTWL0vybUyKZzwvUvoMRW37WcBfRiUUcgz
	G/p7pQvwrFMjD0d64fZMOcaLrKR5+5KIaD75mZDHs8RKj5fyc3hCa1LARo9uDZu6
	72WTRdNWJX483hT4VcSt8w5GhYimGky/Ht+9NZMAZD48gByasJXK75o2dAz+U1B5
	lnMQ9X3qYKS6zraWabw9OswqHjS7PYSM0CItiiM7X4f+iOWIt6Zb9vbuM9pV5Pqw
	eLtZRt80tFi7jrtbaGMNwm7klz6PfBms+lonQb8h6CtASiKxHM1Cggl9Whg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjgqm3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-staging@lists.linux.dev>; Thu, 10 Dec 2026 10:41:32 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8d3a6306dadso528284b3a.3
        for <linux-staging@lists.linux.dev>; Thu, 10 Dec 2026 02:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796899291; x=1797504091; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qABfgGm8Khzsl1uQqeXEhVmAnrwXDChpQUN7ObMsBpU=;
        b=JS53S+fDCXrVxSXlzKMIPO1WoFK9XL19WI5CUQ4rt8A97Mc+qlSmTHp1L0MILhwnLz
         kxB5TFpS5ov+zAnmpf0Hoe+xOYVqLDDRXzgecvsgTyhXOxUSgg5tMhxsz6Q0DBdniszA
         11+AIxEi8/5quXuT0ctrRGUgjSOqmPsJ6MLdf0g1olGqkQBT0Ax6dZuCH32+IlCNksps
         7/caSwSp/cHPEjC6yp26Gry57HPIImF296OH9YAmFY+LT5kBWSTz6iH9i1W4nLXAAoQC
         bUqHyJ6qtgrd7CEWjik1VoJJlHH7Hkj23aaWNSIiTvmC4dOB45oEkvqB4JP0jy9R4/SV
         D3jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899291; x=1797504091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qABfgGm8Khzsl1uQqeXEhVmAnrwXDChpQUN7ObMsBpU=;
        b=MmhWCwR+2A2zWqXyZXv6YEtme+BB9qHpVSKTzlVTCEC721xGwNJ9ffT/tRpmjQ+hkI
         L48hk/TdUWmfroRY3dQzBIslz29xXC+qLlMpQFbbKqdMC4AYSeCY6Bhjp1iMWNEJ+R24
         VapxjhnG+jlaXu1CSAu3XFxHaJCGlDE8yd0unNWh/aJPiQmuZ1phYm5aYHEec/5HPoGh
         e4N5ScfLwT3kwdo90DrVWqim/Yqcyt9LhSzLo4N/vCcpyBNCZO2gAAO6VoWMiM28xJhb
         /E7PT0AI/HhHLPyaEOQbyQfVHAvVO0Sd3Gfp0tZ83ob6WQNAtDMcdPYjJoSO0obeJlzX
         rb+A==
X-Forwarded-Encrypted: i=1; AL+hErEzFqj5Z1MdnqsInCEVGWYbxjVL5u3au09qi5rW29o1epL43XLCxpRZuQnGaB1zatkztsx/yk1Xdz0Q4bZW@lists.linux.dev
X-Gm-Message-State: AB4q+uGtZUu6Xjy/H8drYAD8oscGZONMrLB9pGVkNAtw3ZFaClmGWXIy
	YgYtwM5Ab5vW8Od3lj3OXXbE8c8qcxLCAtMF4GOYhfK4dzuxHoptK2Kj+9PPceZHkuQi3yDKA2u
	a+BQkGSl+04pZIqWTyqZkvMF5Uy/UbWR9N4RZM7cHDqQ9g3MMjbOioCpLBTZbk3vgo8H2
X-Gm-Gg: AZFdTZehGYLhNCxmGnf+Rv0IFR2AvN3anna/WlPLZBXBP1MH+a1vWJScDgu9A7nP3/7
	tsSzLSsjVQVUd5PI2JMleDcsFN7CUT6uIN/59McjlhfsavDBMV8wADr2wBFAmaqciftCSRq0l8H
	hlIjS0u6KLvjNPcbc/WnXQMoxr15hYX4LZItoGoFTRBlNsYjTDemtgK6RPFwGQ0c6OTk7OLOXVb
	gE665dz3E3IsxkiOY+u3wMwIcRRTFu80D8Iyan4SppnEmbBMtHnFPiT7cYDNJbA2fG/59wi9O5p
	84s8P/gklvnGRQimkc84/yZWVSnPA0CTqhapIyp/fpFgNdWFGYSCi5sLQj+8RATgI84MHBHlzRW
	Rh1dFuafRcWx7Q3uJgiCa/st54hmu723j6DY4/yeUuKWVvxBxsEbv1PzyB38OzQ0uuO/lHmtf8+
	hI
X-Received: by 2002:a17:90b:53c7:b0:3ae:6fda:78b1 with SMTP id 98e67ed59e1d1-3b86f72739fmr5336259a91.43.1796899291160;
        Thu, 10 Dec 2026 02:41:31 -0800 (PST)
X-Received: by 2002:a17:90b:53c7:b0:3ae:6fda:78b1 with SMTP id 98e67ed59e1d1-3b86f72739fmr5336230a91.43.1796899290501;
        Thu, 10 Dec 2026 02:41:30 -0800 (PST)
Received: from hu-nandam-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40a6b7sm3645905a91.12.2026.12.10.02.41.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:41:30 -0800 (PST)
From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
To: Chandana Priya Salva <salvachandanapriya91@gmail.com>
Cc: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Vaibhav Agarwal <vaibhav.sr@gmail.com>,
        Mark Greer <mgreer@animalcreek.com>, Johan Hovold <johan@kernel.org>,
        Alex Elder <elder@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] staging: greybus: audio_manager_module: add trailing newline to sysfs_emit output
Date: Thu, 10 Dec 2026 16:10:56 +0530
Message-Id: <20261210104056.3921088-1-ajay.nandam@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207-first-fix-v1-1-1c4c61683355@gmail.com>
References: <20261207-first-fix-v1-1-1c4c61683355@gmail.com>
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
X-Proofpoint-GUID: DXSFb3iZJsT0vaS14rXI0js7E4gvfDeL
X-Proofpoint-ORIG-GUID: DXSFb3iZJsT0vaS14rXI0js7E4gvfDeL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MiBTYWx0ZWRfX64Tvo9BZNq8U
 lbz4xSNBH0Lg2Y0I5nkei7NW2XWEdtFCN6HG4GoXTTF9XjcIRlAfeLoHMQKu/k6xLzbr2jx/rjL
 4tcjcaZ5WadXU7S7YTpQ6/K+GPet+mk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MiBTYWx0ZWRfX98Mf3yqIQcxg
 4i+9A+zK9CH2JzAvkFp4eQ6m9KNAgdLkVN3Uv8NSZOOYQRQ5CuLck5qUd4maLN6rvYt70LAu5Fw
 YoY9bh23Zd7E7xqd63OS900bVUCcVV6/Fe3TA8AScjLjGHZZYltz2WUXXRVIIK8FS9AsMlkd80D
 qy5ahRaMwOBmZr/QeOdW7DtzLTxs0cjjDjQk8VQYQ1muPx1fIDPqm95xRoiK96znb+plfHc2J+i
 EMw51+ApK7/uw5+z1ZUtJqOm5Uv6y74YwbLEU6D+nRhMJeg5gg1AqxY2XXy23KzwMGK0zSibqrf
 RGaoYgzb3Eg+QFkyyyg7vMo6TeT2UJ/EEqBhKf80362hoQ7MvQI2W3pEFkIcE5XphasOBZrQeEV
 KkqicPS7cpqliSJvRoSyNMyWE4hn0puEPVXj7QAy6pQ27qXu3c51qrrNi6UiXYaAk6P0tfa4kQD
 FhrjLB1A7zA8PxwWz/g==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1a81dc cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=18__QfIhRCFafleQBZYA:9
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100042

This exact change has already been rejected a few times before.

Adding the newline may silence checkpatch, but it also changes the
user-visible sysfs output for these existing attributes. So this is not
just a mechanical cleanup.

Please check the previous Greybus audio_manager_module sysfs_emit newline
threads and explain why changing this ABI is acceptable now.
