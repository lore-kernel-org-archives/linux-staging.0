Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796373349;
	b=ja8oNldBs4We8Uz6NYid/zTugH3okdtSyxBPHWKGtaa56ivVR1JoMjzeBPb1OhR4Gizd
	 poTypW6+eOJweebbsR7cVrEhmAz2E1TPjRv3TOXk+3VFagWwvQiztFf6/3nZKL1ibmnos
	 yVyZEVnR90Yf7k7aFC0FxXeIs85IjSDtNEH6AUQM8xvkg3A1MZmy2GlaAp8scK1m5AVAi
	 bDVywZdwu2FO+6FuvR5/7J6XNs89dRJdJXnfVt+CDnZjPNAPzHkl5Sz474eciGbisJ9j4
	 NvI5ourj2XAS8L3PYwL138+wQ1Q5aObh9p/D714R6vjCdsl0uZespAYN0CtTrG4GR0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373349;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SharedMailbox-RoutingAgent-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=k3bwGpglxx7e7Oeuu1gp9bD8Wa3ywNycG5XXkTHgWE4=;
	b=wQcuGwCgXK5fCAiKDXTvURjplLa4OGzdWKnw4OlKH1mTyDSo2FJqiFXVtIar2m+rgqE/
	 zJ/VYr9IRY+lnOSRo8s1RPrQcxxpfLTnAcgksZZL2JJQDxmKWj/SHhhbOjIwspUsSGmO/
	 GAjd/BTJZ5/T+aATmROLGvfn5tD9LGGR8YrMhnhlSAxMNnW/0R3hdLR/Rppv63dfDzFpA
	 rPoDkfdJEj2E2kumG7CnoNX1Di02FiUde+qnuWZ6tf3y4kXubzvPFstW18V5j68GJvhnA
	 Sl8FQIaI9dyFaWUvdg7SlumUU3Kxn20JOqyy49tzprO5x9rYLr6UVpVDXf/+XO+fkgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=kh3qhpf4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.44
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012044.outbound.protection.outlook.com [52.101.66.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05900606A322;
	Fri,  4 Dec 2026 08:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05900606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=kh3qhpf4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RLrMNeFzviWxkAl96iuUOZbt5KxaMiAX5ap9IZUAPk4/ZIP27y2OZmpf3uEG7EqPnr9F7XOTTNXx14TMqDnZpwzATo92RMTT1ww1sOocybPRRasmQ2o7nk0Z5mDHxceCb0EjOtDN/cZZ1wYiEC/6w60IyymEc/i3islyuK2qIVYFAGoDr4eJPhPh0Cr7F0Dpgc6atFiweqEJP8eS783OsOqhberGKgRrbYYkpGHBlZjfE/QAyXDZl2BKN80ApWlj01Au3vitGdRZoDS2AnrrRcHFPE8WI+hPJ6TnaLn+hNuKuk6wJfVk2R7m2+PvcHHB2sf82958gpXx1Grq+8zKYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k3bwGpglxx7e7Oeuu1gp9bD8Wa3ywNycG5XXkTHgWE4=;
 b=DtsOEfgxvShM8NsbQfRRZhzg2PvxEOf57rtx/ERGdhQF10c+rOQSCbde5KCGeXbPr2szuSNzkCqkHWHSicc7f/mvNHUnYp3O96yBBw7UAKXBJAPtLb6cxny1D3a8BbB6RWqYckm89+jWBOKdmF81LTCJXcAkgIrkbHus2Ury8847hGkRoqRPzFF7XkF4F09RKeBl9V5fOHKjkaBu5VEaoAN1WBLmKnGbIgG5MrY14SV4naWSjIoJfmgsAjv+t+2EfABrs0obcn73Ozio+k5NRIxwicp9hptEcHEri5d0Ay9y3OG3F+nzRL7btIsgwtwkZm1HrUrS4RPiULi5PoTmEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k3bwGpglxx7e7Oeuu1gp9bD8Wa3ywNycG5XXkTHgWE4=;
 b=kh3qhpf4d9IDe6fRIzX9C0N0y+NvOpolgFR8TLn5EYV+zxAErWmbUT346oUhP6nFIHWe16sBbpLokmwen1S7snUivT8LwlivL/NzHkCYtTy4Ghmv0gxYDkyELRKVN11hyaZccAHSDYfS0uqP5pBw/ehXD1eYO5Y6U9U9pPoqbU5U0Ke5eY4EGxEg53n/i5CljIWj71II724feJK2lIp65J1j3NSn2RmcKYD1GGZP67pX1vfLA8Oa0ItFlJ10eb95F5OsAtlPeRQnbphSvQUwBScp9N+nfUA+8hrx6kf/1hUdGuEoW1JRjMCuHFTU/INldAuc7fGfsJeosn+Jv43MjQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GVXPR04MB12316.eurprd04.prod.outlook.com (2603:10a6:150:2c6::8)
 by PA2PR04MB10185.eurprd04.prod.outlook.com (2603:10a6:102:401::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 08:35:37 +0000
Received: from GVXPR04MB12316.eurprd04.prod.outlook.com
 ([fe80::fc6e:ca22:f065:def4]) by GVXPR04MB12316.eurprd04.prod.outlook.com
 ([fe80::fc6e:ca22:f065:def4%5]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 08:35:35 +0000
Message-ID: <15abac4a-7216-4f28-8d25-fb79050d9673@oss.nxp.com>
Date: Fri, 4 Dec 2026 10:39:28 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 0/3] media: imx: staging cleanup
To: Jiaqi Shi <shijiaqi_develop@163.com>, linux-media@vger.kernel.org,
 imx@lists.linux.dev, linux-staging@lists.linux.dev
Cc: slongerbeam@gmail.com, p.zabel@pengutronix.de, mchehab@kernel.org,
 gregkh@linuxfoundation.org, Frank.Li@nxp.com, kernel@pengutronix.de,
 festevam@gmail.com
References: <20261202171827.867089-1-shijiaqi_develop@163.com>
Content-Language: en-US
From: Daniel Baluta <daniel.baluta@oss.nxp.com>
In-Reply-To: <20261202171827.867089-1-shijiaqi_develop@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0034.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:14::21) To GVXPR04MB12316.eurprd04.prod.outlook.com
 (2603:10a6:150:2c6::8)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: GVXPR04MB12316:EE_|PA2PR04MB10185:EE_
X-MS-Office365-Filtering-Correlation-Id: 0583ed7a-032d-4267-4a9e-08df51e19146
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|376014|7416014|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261021121427099003|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	xlnkJEsWAJBcqG89bX61ogr5CKNFgwqnkMS9uOI91wqHUhzhYefo5QrZXs7qHiHhIGpXOFANQAlDaDrfsXEP1vioUMJlU8vWhz1cFMMiHn/akC2aoFQAj6uIpwriIMcYY8AoZWrsbAG/DcOK7NJbLPWhuduWzVNZZKcNrkuIDdbshlDRDC2k1/t24J6zfzRWwU6VRMAv1ubB3N1d4z8IWR6Hmh7F5nr4bjirXCt7CMEXRfWFQD7MaLR29qdEWnzgYfdLo3CpDnRb35mJpgjxG0hLjcl8XHNUuwSlT7C/feYFslRFkJQWczaV2xUsE64KbUqdeW+j/7Bg0lEsPX5NW+DbM6UuDgE/Gj+sv0MAEAmg3Lvnz/3zYIhlPRmB/yi4Kw+3PLBoh74TmU1gLfd3xlS7hwnyf4E2cJP9YoVBoZ+WmzhMhScWQQmy9kuE4tEfxONdzAKmq+oNYvO/eTWPtGHapR6PAemB6j9hhlNvpKcOXH5Vj8OhRfZ3gOCJF6m4WQ8Szzy7CG3uuuiKeIScXepTr+rEgbe2CRrXgADRW2Yrge/f/fpJmabbGDaCyTBWstQjwhNNPoKUIgnshacpVljbc66qHGixBv5+Z144qKB2uUke39KEL5gbknQ5bWEO9A+QxJMhIdPoSPS7x/o+VjS20mRaMgJyYIZ95yeg0Bc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:GVXPR04MB12316.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cFJDaHVBVGszSG5KKzQ5cFVQZWgzTE9rVFNqTlVqTjlCRzlucEJKN0sycFhR?=
 =?utf-8?B?U3pPbE1oODFEdmtsMTFZdWFmSnNDQzN5ODZBbFZ4dlV0UDNtN2ZtbE54Nmp6?=
 =?utf-8?B?am1yYjFlcWd0cUJiVlZPUk5oVmI1Smd2aGpaYkEzZjRVMGlRM3lNUk9QUHNR?=
 =?utf-8?B?L0E3YXRDWHNWbUlQSFVuSmpwTDhpU2xkWk9oNnVPMlVMakN6NGRJZUx5UXVH?=
 =?utf-8?B?RHNzWHNmbmVpdk95TG5KMUc0bTQwS2IzV0MzVGRjbmtRY3FJeldzNDV2MzQ5?=
 =?utf-8?B?MTZNYkJGMENRalpiUGJIR3VzVHRSWUtDR2RCVisvb0psaC9lWXN3UUNSbnZD?=
 =?utf-8?B?ZWFJUFJPeTFTaUlXbWZmdnRhSnF2eE96TlFlUHRhTld5eVYzTG9SQ25TZHZl?=
 =?utf-8?B?ODRQUlZYTFBsb1VLZFRBYXJzQkVQRjBHZTd5THV2Zyt3UEpxanNXeE5RK0VY?=
 =?utf-8?B?andZRngvVG1tRW5YQzY1WmdYUndpMXdlRUZlNU9hS2xSRm9JNy9MdHlZejZE?=
 =?utf-8?B?VE1oL05zQklYREt5WTBQSSt4MituQVNYbC9aZzVFRk5XSnhKMlZWQ3RQajBr?=
 =?utf-8?B?Q0FFTmlNOS91WGIwSk5MbThUYkdOYm1Md3BubmRoV2JNbVJkejZlbmlZbnNM?=
 =?utf-8?B?cjNLLzYxbEIwVzVmbGNuazVpUHQrVElIb1dHRm5HQ1N0MFdBYmFtRkRQSjli?=
 =?utf-8?B?V0pHSFNGZzRkbGlFTUh2OU5IbXVrZ0tnN1ZOYjBEeUZFa3lJY2dUalpwUnVi?=
 =?utf-8?B?eko4RGdoWHFhTnBjYVNjajZrTTVldWpORjBSUzFzMnZLZlY1cWYvNzBtY0pO?=
 =?utf-8?B?ZkdCM2VwY2lvZG5mb0kyYVNqYlpYc21HTTFKNS9reGhJT0F2K3hyRHFsS3lL?=
 =?utf-8?B?aE4xcHBrNXh0NVpqUktXY3I4VCtRTGZEWHNydzBqSGpjWkFaaTlDWVFJU2xZ?=
 =?utf-8?B?eWlIc0JjK3VkcytZZms1V24zU21KUTV2WnpHaW1peDRzWS8zZG85SUtHQ2V3?=
 =?utf-8?B?cHRXNlFSekRVZFM1YTVUWFByUGhxNTdUa3JsQmxRV0NLYjJteG1Pd0dmRkRk?=
 =?utf-8?B?d1o4K0pBelJ2aVV1MFZOZjd2ZGxQT2NyY1ZxcGp4VnNXZlh1Z1cvZXUwc1JQ?=
 =?utf-8?B?R29LT3NkbmYyZHlPZGZVVXY2V0tqT0VOUHN5N2NhSERXTTRKZk9iOHFnaWZa?=
 =?utf-8?B?WXVEdHh3MFBmdXY2M3RQUkI4aWxrYlltVFJFdUkvYmJzditJOTgwSTFmNmEz?=
 =?utf-8?B?V1FDUVlLWFlKdXRIYWlPVm8xL0ovWkRnRG55QUQ5cS9TK3Y0UE1rSVpCMTI1?=
 =?utf-8?B?WFRRd0ZVM05QTVdZQzh1azFZUUpYRnlidm92RlduRFA5bGdRMWxYRUJWYjVz?=
 =?utf-8?B?OTZOU3JuR3pZZ1RoZkFRZ3lkMGxqbzNZbjFWN1owVjNCcXNtNERhMkdTVnJT?=
 =?utf-8?B?S2Y1ZFJCQU5saWFYMUFsQ3duZmxRbXhWeHNGWkJUckRxbi85emZPR2M3MGtn?=
 =?utf-8?B?UXBGYml5ZmhpSVFpbStiY3RXQzBoNlFUR05DMzV5VjFGd0J1UWlzUWwvR3hH?=
 =?utf-8?B?blVhNWpLak5kVlR4QmFsQmRxeVNneGN4YXE3VFZNV01VZ2JoaXRnZXhCT3Vo?=
 =?utf-8?B?cDAzaDAwSkhMZDRva2Q1RnFIV1VHT3dLdGhxdzdrUkZjTFROWXdWTlFqaDlO?=
 =?utf-8?B?OCtldSs2SUw4Yzh1RmpiMTJCOG1ZbjZKNUhEeVNUQTN5MXZPUFZYbVd0Ryt6?=
 =?utf-8?B?ejErVll4THZ1cEc4d2Z2cThtOTRLeDVoTkl0TlBhY1RqMUZ4b2JYa2ZMUlNq?=
 =?utf-8?B?SWVTcWk1SjUraEt0UEY2M0VaV1IzNTA3SGNtWG14NUVlUWxhMnM5cE00QXBZ?=
 =?utf-8?B?endvdkNVajZhN1ZsQThiNDBETW55NjM4cTNwc2NDNUxob0ZvQkFxYzh2WkIw?=
 =?utf-8?B?WTdjV2RRRmpEK3M0QnhvcGxRYlMraExYbDRneFFWUDJDT1ZTL2dFOXZ5VUwx?=
 =?utf-8?B?OGJmRmJPamtQMEduM3BYZGF1V3kwU3MyK0VwRncwSHh0Y3lNZEpzRjFwdWJh?=
 =?utf-8?B?RkwyTDR3SSs2aDRFa1V2ek5XdFNDV082Tkp2UW0wNWlMbWttS25RRm9BVktu?=
 =?utf-8?B?cDcrNndkNElINzdYMldGTTZ4Y1V4ZUUrbDQ2d0hTVHdxNUkvK0JqRnNmdTVR?=
 =?utf-8?B?Mk5XTWlzUnBGRFMwU3Q3bmdqY3U1OXBtanlYUTIzcVQzelI0aDRuWXhWeHRx?=
 =?utf-8?B?ZDBkOHMwQ2c0OVJWdmt3RUg5eVBYdld5cHdxNEo2bjFFdk9KT0VNWGdUQTBD?=
 =?utf-8?B?TTdEUlhpaEZJYnFrNmNFMEdPb2xRT1hqSjF5WGVSRUZ5UDVoUjdMUT09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0583ed7a-032d-4267-4a9e-08df51e19146
X-MS-Exchange-CrossTenant-AuthSource: GVXPR04MB12316.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:35:35.9226
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: abwsWCJjYDSCK1RD82U//H581fuKmyVsuJO86kHWQpAqGCeRZ+JzYs416koUB8cZcBiODnAwZkqZgNl0uJ1ClA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2PR04MB10185

On 12/2/26 19:18, Jiaqi Shi wrote:
> Changes in v9:
> - Split the previous cleanup into three smaller patches as requested by
>   Frank: control inheritance removal, format handling rework, and FIM
>   removal.
> - imx_media_capture_device_remove() removal is a consequence of dropping
>   the per-video-device control handler, not a separate bug fix; the
>   original error paths had no leak.
> 
> The result is identical to v8 apart from the commit split.
> 
> Validation:
> - builds on media-committers next; applies cleanly with git am
> - checkpatch.pl --strict is clean
> - i.MX register-level and hardware DMA paths remain untested
> 
> Jiaqi Shi (3):
>   media: imx: remove subdev control inheritance to capture video nodes
>   media: imx: drop legacy capture format handling and validate formats
>   media: imx: remove frame interval monitor

Do you plan to move this out of staging once the cleanup is done? Wht is the purpose of these patches?
