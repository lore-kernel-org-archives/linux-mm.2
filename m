Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 836FE606AB57
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 14:46:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=QQ9sEUl6
Received: by kanga.kvack.org (Postfix)
	id 906016B05B2; Mon, 14 Dec 2026 09:46:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 886636B05B3; Mon, 14 Dec 2026 09:46:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 74F326B05B4; Mon, 14 Dec 2026 09:46:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 284BA6B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:46:17 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 492C41407CE
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:46:16 +0000 (UTC)
X-FDA: 85542863952.16.6B62BC4
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazolkn19013043.outbound.protection.outlook.com [52.103.14.43])
	by imf31.hostedemail.com (Postfix) with ESMTP id 62BDB2000D
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:46:13 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=outlook.com header.s=selector1 header.b=QQ9sEUl6;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=none) header.from=outlook.com;
	spf=pass (imf31.hostedemail.com: domain of NicoleBarnes6102@outlook.com designates 52.103.14.43 as permitted sender) smtp.mailfrom=NicoleBarnes6102@outlook.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797259573;
	b=dMGnE8Ei9I+8Nm6K5aZy7cy6u9JXnsYl9QuvmRFFz7CkjqUJ+MG8krMYo1V5BcxY9scFMa
	Bs4caEQeGo0lp1tAR4O4UZuv6ymMKyAJToNnSPGNtZfe/B5j/JmgMGck08IuKvFKvR/Mv4
	hP8tttc5OzxQMvEYKOlvaj6nGgxXwb4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797259573;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=49xgkkGvq3l5Bac/l8+15AyQOfVUZtD3CccmmmvPCyM=;
	b=s5j9QABFabXIjCocOFl+JmfbsxnaY9tDzf59FOHNAZJMYmryHikszQTsMx3eRsZcWC3Inh
	0yt2pIb4M5vK1i3HIAQTy82UcpLyAtuzipFdDKSFGbdOdFXog0fBM2WY68vV9Jdbc+UTPW
	O0SZaojST1kln/dQ8ahGFpSqUbDtS34=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=outlook.com header.s=selector1 header.b=QQ9sEUl6;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=none) header.from=outlook.com;
	spf=pass (imf31.hostedemail.com: domain of NicoleBarnes6102@outlook.com designates 52.103.14.43 as permitted sender) smtp.mailfrom=NicoleBarnes6102@outlook.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w+HS37ggOzGSjWbGmMb0Ftl7/GbnIAHtKQVYdGSEYRU2L07Nua0NZZ22RdNsDuGGKqYNFfapDylzC2vHnZNBzlfYBw5jKuZvy6Ezryge3qu5rkDVYHGF/t3hfdxaBJ7Wgm6niHtzpvv2hY+kRnt1Ldoj6EIYuyfVfXuPg/QMPveL2URiQxQU1vLsdGrmSx0HMO/JTPx/QJNHZkRw1qsaMBkVBmLEjR+YZa/T4gFtiNcZjHR7haoeOarTHYrJCGAhRAhOSkgWRNNEItgZxlCpFtbjSvZQgKoJxrWzjT37kKn9PpcWX4k2mXwyQJpm7g+HE1El/2PTgqxzbuHCAOm6pQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=49xgkkGvq3l5Bac/l8+15AyQOfVUZtD3CccmmmvPCyM=;
 b=dI3Tkw3lhaxWZEYZWqtMx6wiJtIMZOP5FQPrq3FRYA+IGYR42aiTz3XblcmISqNX+HGCEW8tfdR9Fch0gJLFb6v85fNlO6kcGiTI0/h2jhFUs/eZ5+VYZ55DhGirrrrCmwk+8+jHsgeMWOUz2S4FRUNtx3PIOMcqUfemvg76gcyzuUw33pI43qK/TqfrpBxA5bpvaLHCfW/XsU2OrSYAY+9zszWAr4CJSWPF80x7Xiqsn4hw6LK+01XoYxa2NXITBg1JGgZZZdMs653DrU4GHVKOSCx99Xr2I4RlDkqq8/pGR5PZWKGIawdr4EGiHRSqsJ1hWmRmOl0Ts0UjA+34TA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=49xgkkGvq3l5Bac/l8+15AyQOfVUZtD3CccmmmvPCyM=;
 b=QQ9sEUl6ms97ppVUJXeGRoSLwRxK2AOi4W/a5zoc2YCkdsH3iNRln4fW45OnpJ1f7aCcJKiknV/H2qBZnw3gpCUAha/4mU5IQU/SNjx5wBI6wvl+FTZ0KCObiJMEda8sBvwg1ZQTf3+7i5I9yQvFWn4uiUmBLrOGgN4B3vu2BNxtn67Bmmk77I4eU+xEkb7smTQ0RsoTz8oAmV/moIlKpufrmyv4It8t0pENHC+OCpgv5IneUxHF/VcF4O7yS7bfUo2eUt4a9JPQbaRrFfSxrpBPNbK8xaTussk/JFqkqUj/SMG3nJtmTXZ7W6FyPrLM6reEtxxf8ogHPhS7yxbY9Q==
Received: from DM5PR20MB2134.namprd20.prod.outlook.com (2603:10b6:4:b1::39) by
 CH4PR20MB187194.namprd20.prod.outlook.com (2603:10b6:610:522::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 14:46:10 +0000
Received: from DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f]) by DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f%5]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 14:46:10 +0000
From: lite luna <NicoleBarnes6102@outlook.com>
To: "akpm@linux-foundation.org" <akpm@linux-foundation.org>,
	"david@kernel.org" <david@kernel.org>, "liam@infradead.org"
	<liam@infradead.org>, "vbabka@kernel.org" <vbabka@kernel.org>,
	"rppt@kernel.org" <rppt@kernel.org>, "mhocko@suse.com" <mhocko@suse.com>
CC: "linux-mm@kvack.org" <linux-mm@kvack.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH] mm/cma_debug: use debugfs_create_u32() for order_per_bit
Thread-Topic: [PATCH] mm/cma_debug: use debugfs_create_u32() for order_per_bit
Thread-Index: AQHdi9moqYwz5zq3pkqUfr5hg9c4rw==
Date: Mon, 14 Dec 2026 14:46:10 +0000
Message-ID:
 <DM5PR20MB2134364ACAA973A2A7A1899ED2502@DM5PR20MB2134.namprd20.prod.outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM5PR20MB2134:EE_|CH4PR20MB187194:EE_
x-ms-office365-filtering-correlation-id: 03532b94-8bfc-4692-a75f-08df59f0fe95
x-microsoft-antispam:
 BCL:0;ARA:14566002|19101099003|25010399006|4140399003|19110799012|39105399006|8060799015|8062599012|31061999003|24121999003|20031999006|22091999003|15030799006|15080799012|24071999003|12091999003|40105399003|260806224601699006|26121999007|102099032|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?gb2312?B?cG5ZMkw4L25xQUdXNkkzWkNZc1RqRTNaUTk2QmZaaEpFVTlqaGxsbmxESHl6?=
 =?gb2312?B?WDE4SjdNUGwvN2MySk9VdGpvVmlSV3FsbEFha3FwNGRFUTY3d3JxU1N6anJ6?=
 =?gb2312?B?QmlXSXlPOTJoRG9WMVFrUUUxMGEyQ0t2a1lrQVlrV0lWdFVBVFE1WVhqL0JI?=
 =?gb2312?B?M1lzc1hkbzk3bWpkOHB2TU8xTzlPaXlpZlBDS0lWNEFOVzRTWDJBVkNWVTdj?=
 =?gb2312?B?RExnSUxVbGpQTzJ0d1NhMzNwZjZiZWNHdHBtTHlZTWFRSXJVYVdIYUdzNCtw?=
 =?gb2312?B?REF3Q2l2NWFyVk1rSDJCL3UxQXAyd09ZQmFNOFBxQWJKSEd0TmZEOTVHUnRl?=
 =?gb2312?B?TnYxMmR0QVpaSHJhYW01d29WeUF6OTlGYmNKMXpWb1pyck44a1U5WWtiK2k5?=
 =?gb2312?B?cWVxS2VLdzdURjc3WURPTzVEK2FDTkhwZDc4MXIvc2Nlamc5cDRFayt6V2FB?=
 =?gb2312?B?ZEcra0YzTUJSSDRNL21BTXEyeXVLZFVCYWxuQkwwdW5tNXhZZEJ6S3I0OWpa?=
 =?gb2312?B?SnJjaTVOVlFoSlhzZjF2R3h6T3hESC9qVXBJcXc4UDhZb3JRa1RzOGVqK2ky?=
 =?gb2312?B?aFF2a3ZLaElNdWNzc2EwdG11ZjRWc0lqSHBaWFh1NUlsN0hqUEFOUU0vRkdn?=
 =?gb2312?B?ZkFBUkpWdnB3dmJ3cU9Gak9nZkNtODMzT0t5MlVCUHlpSHhyZEZZRkNUWHpp?=
 =?gb2312?B?L1hlSmNTYlZJNVZ6a25Xd3JqMTBGTWV2dzF0L1h0Zy96OEE0emFWYzBqQW04?=
 =?gb2312?B?NzZLZGEzZ3A5U1JwbkY3RUw4cVVNaUVkaGlEUmFUTkQ4elRQSXlzTmFyUDIw?=
 =?gb2312?B?NWV4eU9tcmczUFNTSktoN1pkdU9YNnJGVlZEVFRaanJEcnBpTjRVa0RGK0Z3?=
 =?gb2312?B?WVJCY20rR0trK0xZbm01SUZEREhId2NKZnZQbUhLSXdxKzhSRGtockNpMjJG?=
 =?gb2312?B?WTRLaE1ieEc1ekVvbk52a05IeGpNcWozb1hsemc5VlNpTHRTQTFDNzI2U2VP?=
 =?gb2312?B?WjFMVGN3QXZzVlp1dDhaOHBPNTAxdzVMU3htMSs0NWExNFI3R1MyRzNYbWMw?=
 =?gb2312?B?OHpORm1MSm9nWVJOZVNweWYzdGg3Qk1SMGE3NEdySWFzVWhkWHZ6QmlUL3Fy?=
 =?gb2312?B?cWdRRk5rSEYxVkphWTV2MDZWbWk5UE1HYWFyM0FHa2F0U2xWeTlyN0ZGOWcz?=
 =?gb2312?B?dElzV2U3UHlHVUg2S0MvV1N3alY1U09QZVZObnlCTzNPcXUyb3VVRTR5dTgw?=
 =?gb2312?B?T3NQVE13ZWROa2pQdHh4Ymt4TXhVSDNtcmM2MHBtQkRkdktPNDJNK0RiSzBn?=
 =?gb2312?B?RzZjYnBqSW9mWGt0aWI5VVhoTzR3RnZtZUxMRW9YemIvck9rSEcwa0VtMkZr?=
 =?gb2312?B?eTVFeW0xSVpGbzhoS3pIVXJ6L3FoQXhYaytFeFArNnNZcm9PWFFOQ0s5SGtR?=
 =?gb2312?B?Q2RxWTEwLzNYelZ0WTV3bTVCbkNWaDVHeGU5V2kwMitTOG9VWFh2UEJVVkRv?=
 =?gb2312?B?MDEvQnVRMjdTWlN5Q3FnNHQrQ1ZJSGZMUXdqYjdCZ3k2NXo3dGlaR1FvVXBL?=
 =?gb2312?B?VFhGZFA1OFcwTFloT2NyMUlMdGFJaFVkUVJYVURzRjE4clRUQmxsVkJYSUJm?=
 =?gb2312?B?MTJicllzMytkeVZCR1V2ODl2NXFwZUE9PQ==?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?gb2312?B?RHdXdncvbjNyaEl4ZGJDQS9pRkJBd21Ma3RHOURwOGtrb1hDemtnS3Fxb3pZ?=
 =?gb2312?B?ZU83K2ZZOGdOblNYQk4wMHFpVUVFdlVxUWpDUVorRlE5bGhkUVhORWg1NnB6?=
 =?gb2312?B?R1JoZ2F1NVp2ZlBPVTdNVU9ieWVjUU5BZDhrS3JMdmVrTlZGWng5ZkZTRnlC?=
 =?gb2312?B?Q2dIM3QxR0dKaG9ZRGdEOE9PZVNGZWdIQ29tNmFJekJpMlp4Qmg4VWRYTS8x?=
 =?gb2312?B?OTNzUHJHT3pRei9sT3ZSZHpodDEyRWMzdDQ0Q2hEbnBzanFFN2JGc1ZSZjZu?=
 =?gb2312?B?Ymt6VXE1b04vR2RXQm44UVlYckUrUmRPbzVhYU9oNmNNWGY1MnV0T205UlA1?=
 =?gb2312?B?YUJEaElNN3dPbW84WDMrK3J1WjhZZThvTGxnbGRCR2EyYk9jV1dxY2VzTzF2?=
 =?gb2312?B?dWZ3NEE1cXNCSlBOeEV3WGlMdUZpRjI0ZEJEY1BHZUJvL2FZZU1OWVBnVUs5?=
 =?gb2312?B?ZVVyM3VLYUN5NGlkUWNzaTd4bmE1K1Y1S2RqRFRtL1REUm4vOGpKci9jRndT?=
 =?gb2312?B?K2tkcVk5eUtjdkU1K0FiQ0I0ckdaUFoxakRDcUd1cHl6ekFqYVI1K3EzbnFq?=
 =?gb2312?B?UUV4TTlwRkJUOUxidGdDYjZRbWlMZ0FuSks4Z0tkZjNxTEI1S1hjS3FLejY5?=
 =?gb2312?B?ZHZOTTIyZUg3eTRnRnM3ME1KanJOblRDTXB1anBRbHhLV3MrNHQyQmpxT2Nq?=
 =?gb2312?B?eTEyam5JNzZMMzBmTytWeDhxUC9LUUhEdTRkdmlxbHpQK0E0T2trZFd4OTlp?=
 =?gb2312?B?UDBVTERzZmJJV3hrRWRvSFhlV0NYUFhReVFkSkFIaEQrVVBsc1hNVEVxSG94?=
 =?gb2312?B?WEFSRkNSNWlWSk1NcTlCeXVzbGozRnJ3VXZzMDFyNzk0VFV3S1RheTE2YU5o?=
 =?gb2312?B?WXlzdHU0ai9tOW5qckJDQW9GVEp5UXh6Ny9XUERKa2gxallLVnpsOVVDSlRu?=
 =?gb2312?B?THViUDdHd0dVU2RIQ0U1eWxxSzlrR2dZZ1RKckYzZ3ltM2ZjY2w2S3RrVmdi?=
 =?gb2312?B?c2k3N1FoelI2M2h1cGx5cmhPb1JtVC82VThlMk41VHVvU3BuR2lGQ3NDMmJD?=
 =?gb2312?B?Z3k1ZXJjZURKbnlGMzQzZzc0eGRoaFJ0L0ZDcGlFZ1ZEcElvT2RONUk0TnVS?=
 =?gb2312?B?aENkSFBQcm1NRUo5VHFsUFdUeHhrMzRHdUpiUy9DVCtCNiswcERRcUZGSEM5?=
 =?gb2312?B?Qm1qL0RGeHZGQ2dZUWs4UVZ4L2V3WlM3UWdidUZBMHFpbnZWV0owbk45bThq?=
 =?gb2312?B?TmVpb09qOFQzK0wrbTNBTEwrTE9UVDhWY2NIaW5TZ1lnS3U4ZzUySVdxdU9P?=
 =?gb2312?B?bW1STWJwUVZMb1BDOVZ3SlM1U2l5VzdmRjZGY2trRWNUNFFWRGJOOTdYQ2E2?=
 =?gb2312?B?QnJMZ1QxY09Vb0w5YXZuTUVQTHFJamFITytic0dOMHIwb1N1LzNYdldkcDdL?=
 =?gb2312?B?SWNkMWxXYWxQS1pMSUZ0QWtSdDJ4MkVYTG5hV2lyOXoyQW1Dbk02aCtFem1C?=
 =?gb2312?B?aitsbmx6aHdVMjVOSHIwdzRQNEFpNkNnb043bVVsd3RxVk44Smo4Sm9ISyta?=
 =?gb2312?B?NnJua0pGNm55ODI1N2FsUDhncW04TXRSa1F4dVk0TmttMHhjbFdZN3k2azhx?=
 =?gb2312?B?c1VaWmdxOGYyTjhCN3R3d3gvaDdETTVzUFJGdFRNWjAyUHArekNndjFkSGdK?=
 =?gb2312?B?aGJ1V05xV21jOWt0WEVnMDRxbGZxWFFBY0hlMElMTkdBV2x2MWt3WGk4cHM4?=
 =?gb2312?B?MkVpWlFnZS92Y21mK2p5QkRPdzVLR24xejBlZzNJbnZKd2syMGdnQ0lzSU5x?=
 =?gb2312?B?S0RTc3R2MU9SVUE0bnBiR2dPZWxsQUYxMnB6MGhlS2RUY1N1MmR2eXVKWDBr?=
 =?gb2312?Q?Y9osD5s6COsGI?=
Content-Type: text/plain; charset="gb2312"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM5PR20MB2134.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 03532b94-8bfc-4692-a75f-08df59f0fe95
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 14:46:10.7916
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR20MB187194
X-Stat-Signature: uxafuxo84ut4siyeej1brghg19g5yemp
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 62BDB2000D
X-Rspamd-Server: rspam07
X-HE-Tag: 1797259573-908754
X-HE-Meta: U2FsdGVkX18FychsgOJ4DBkD9wb7YNKZ994giolz6X8hKw5dJMnomf6AgOyXVr6Eg8M2PVVVia3qhpmPtSOKY9FF+vykt7aHSn+pc+BCINyh9q5Ib/R6HKOwSOSESb5suz503MSiCc7tfFO5l8OaAUXLIiE0TfWBQMPbZgktCD6SDVpCA93WfXSFPl2rAg0CencfWeugn66Ut7b9MNK3rWen8payDQKpLM4l0SushYIgIhFGFkxalB61PLgBqTE/K66LGQG3dt5VewbDz+dmnzmJvooFd7rivu77TuAOWe7+UEpx9LYV0VDfT5wdiBM64LORsplXsYiu6hz9JTA1YkFVQe5MjKzekk7X0/7Rpzuq2cpMQkVbV/eHaIbipTOuIOEB7MlWY3RE4WFb6+BWorWlgbEjlTmzsOPIIihfaRuwWpUDS1trCtlEBWPuY/oNOI9xE7ocHCVOJ9lzKDxzqIiTrtJb22wvgev2inBrtPiH+0cxzH8oehNUe6J8dzFgshrxIWyGqaohr2Lp9GuNOjv/kQhA2VxDJWO/9duuDg+boRnLOlAXfl9vER79CuyWPtCka+8oNWl4+dBXyf57DoEcKlbmI31dpQzXt2wHWTuPRG9MQgS8FiGZaOByEdN4nueV3jx1tIufGbANW5O8OpYuO/LFg5tyPqwTs/FBBi6Zw2U62xQlM3Pr/YDWWB1ACP6zOQ2dG9Kt57mf2Zo155bvpSUJWYiTynxsUuIa4VYTET+kF7vEaXyyW/cbyQPSX132axPPUfiwHXd/5/OjvVs2yjdU1YHReWuO0cNokhvYb4cGC07XNDNVRm7I5TUL1mwu78AtTQsMU9WnRf8Tas+OeLpDGW35lEPL+RVm+3jvUXRWXg0gdmOwp6hv8h1n48Txcfr0Ju6UaM4cLjAlqXjjOaBcFHtNI9QjmlCwj42l0yUqkXWPVRjYFgBULvNNtlHjLYehAAxlDHrTXOk
 nulTM5w4
 UapoGidPxBWRSSipE8mhpWWwrqNFg4EigvIvm8LjDErh2yHdRvR8jxU5dtXbOVg8O9xFZSTPpUVUPQBenuS8/MOAIqRo2kOs/a/5N/L/c7rxZpBYl27i1UQ+9J6JixA3bPZgnnCNX/b03mopV0+sFSZlqGGNHjfYYNo3m3C/BlhGL9UxjUcQ0xKBTdNAm3RpLcf4sjq7b58Is7t/HwuVcIr3Suyctaq0rTvNf1ddcscoy9Y0LL+CnAlvY5GxuG+xmFJNSOVsexPg/mBuqEIBu64fq5Hp/XDvOZVflxpcXiDLIfR1agiQc4P0Ss7ZlfCtBAu+vBwfpxozNw+5fZB/O+Jm2+U8EMTlNGhKDZbaJnn7hlgNo8CcrRGPS61PidHEbqlaMsw0KT9C3ilYZqtvGTLdE0IWpPgKGgY/J9q1Zj9cuTxB7ZUwqZDo7hII/a+Upy7vrzNIVCJdGsj0JRjzmaOhOcE+Cx07UACrimLIxt5NSXR/Z9Pg/q6EbhFZ1+GMnGe76ryJt+hFpkGwYhBuUOMT5PW7L05WAfcI225aiye5y6UXm10mbNSpO/ILRVgZfJs5RQhD6+HrgtO1IBAPgUxdGYqIIR+33At19C+BVoMmvwdyc5gRPHLXoYuUPZs+JgudGKT9PWDdYWuhl9EiWnguEzXE/MjFHCzQ84zatDO3dawBtXxuguz/HEXHOsWh2hi1ZmT8jExkIxRYZKePcXO2L5Ut+GJqYHkAWHyi/Mj/ztyRHuxK5vB9xFs2kAYQ4GxfcdlNtHh8X/Q8++qiiIN/UZ7w2jzoeROu4taI49Mb2qgYYhIk6vEUn62Ccf8I6JL/wa7eOkQ5Ur4ywt6fHEORHDjkD0AZnulkGSBhuOxcZ11ghdM9viMcWMWM8vl+40U9UBvlVmUBw8OZKuLqnHyB83rHD6FOPmYQ+0A/YNwdwCrcrF+lde0WDOqtcDT/GZuwrthAvmo8Mb66VG2hC6GmBPn95
 Zs/zGjD7
 Rk4IvJShOhYlk4KeolADBvRrqOyjGEYP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RnJvbTogbHVuYSBsaXRlIDxuaWNvbGViYXJuZXM2MTAyQG91dGxvb2suY29tPgoKY21hX2RlYnVn
ZnNfYWRkX29uZSgpIHJlZ2lzdGVycyB0aGUgb3JkZXJfcGVyX2JpdCBkZWJ1Z2ZzIGZpbGUgd2l0
aApjbWFfZGVidWdmc19mb3BzIGFuZCBwYXNzZXMgJmNtYS0+b3JkZXJfcGVyX2JpdCBhcyBwcml2
YXRlIGRhdGEuCmNtYV9kZWJ1Z2ZzX2dldCgpIGNhc3RzIHRoYXQgcG9pbnRlciB0byB1bnNpZ25l
ZCBsb25nICogYW5kIHJlYWRzIGFuCnVuc2lnbmVkIGxvbmcsIHdoaWxlIHN0cnVjdCBjbWEgZGVm
aW5lcyBvcmRlcl9wZXJfYml0IGFzIHVuc2lnbmVkIGludC4KCk9uIDY0LWJpdCBhcmNoaXRlY3R1
cmVzLCByZWFkaW5nIG9yZGVyX3Blcl9iaXQgcGVyZm9ybXMgYW4gOC1ieXRlIGxvYWQKZnJvbSBh
IDQtYnl0ZSBmaWVsZCBhbmQgcmVhZHMgNCBieXRlcyBwYXN0IG9yZGVyX3Blcl9iaXQgaW50byB0
aGUKYWRqYWNlbnQgc3BpbmxvY2tfdCBsb2NrLiBVc2Vyc3BhY2Ugc2VlcyBjb3JydXB0ZWQgbm9u
LXplcm8gdmFsdWVzIHRoYXQKY2hhbmdlIGFmdGVyIGxvY2sgYWNxdWlzaXRpb25zIG9uIHRoYXQg
Q01BIGFyZWEuCgpVc2UgZGVidWdmc19jcmVhdGVfdTMyKCkgZm9yIG9yZGVyX3Blcl9iaXQgc28g
ZGVidWdmcyBwZXJmb3JtcyBhIDMyLWJpdApyZWFkIGFuZCBrZWVwcyB0aGUgc2FtZSBkZWNpbWFs
IG91dHB1dCBmb3JtYXQuCgpGaXhlczogMjhiMjRjMWZjOGMyICgibW06IGNtYTogZGVidWdmcyBp
bnRlcmZhY2UiKQpTaWduZWQtb2ZmLWJ5OiBsdW5hIGxpdGUgPG5pY29sZWJhcm5lczYxMDJAb3V0
bG9vay5jb20+Ci0tLQpUZXN0ZWQgb24gUklTQy1WIDY0LWJpdCBRRU1VIHZpcnQgd2l0aCBjbWE9
MTZNLCBDT05GSUdfS0FTQU49eSwgYW5kCkNPTkZJR19ERUJVR19TUElOTE9DSz1uIGJ5IHJlYWRp
bmcgb3JkZXJfcGVyX2JpdCBhY3Jvc3MgQ01BIGRlYnVnZnMKdXNlZCwgbWF4Y2h1bmssIGFsbG9j
LCBhbmQgZnJlZSBvcGVyYXRpb25zLgoKIG1tL2NtYV9kZWJ1Zy5jIHwgMyArLS0KIDEgZmlsZSBj
aGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9tbS9j
bWFfZGVidWcuYyBiL21tL2NtYV9kZWJ1Zy5jCmluZGV4IDUyM2JhNGEwZi4uYzI1ZWQ0OTVjIDEw
MDY0NAotLS0gYS9tbS9jbWFfZGVidWcuYworKysgYi9tbS9jbWFfZGVidWcuYwpAQCAtMTcwLDgg
KzE3MCw3IEBAIHN0YXRpYyB2b2lkIGNtYV9kZWJ1Z2ZzX2FkZF9vbmUoc3RydWN0IGNtYSAqY21h
LCBzdHJ1Y3QgZGVudHJ5ICpyb290X2RlbnRyeSkKIAlkZWJ1Z2ZzX2NyZWF0ZV9maWxlKCJhbGxv
YyIsIDAyMDAsIHRtcCwgY21hLCAmY21hX2FsbG9jX2ZvcHMpOwogCWRlYnVnZnNfY3JlYXRlX2Zp
bGUoImZyZWUiLCAwMjAwLCB0bXAsIGNtYSwgJmNtYV9mcmVlX2ZvcHMpOwogCWRlYnVnZnNfY3Jl
YXRlX2ZpbGUoImNvdW50IiwgMDQ0NCwgdG1wLCAmY21hLT5jb3VudCwgJmNtYV9kZWJ1Z2ZzX2Zv
cHMpOwotCWRlYnVnZnNfY3JlYXRlX2ZpbGUoIm9yZGVyX3Blcl9iaXQiLCAwNDQ0LCB0bXAsCi0J
CQkgICAgJmNtYS0+b3JkZXJfcGVyX2JpdCwgJmNtYV9kZWJ1Z2ZzX2ZvcHMpOworCWRlYnVnZnNf
Y3JlYXRlX3UzMigib3JkZXJfcGVyX2JpdCIsIDA0NDQsIHRtcCwgJmNtYS0+b3JkZXJfcGVyX2Jp
dCk7CiAJZGVidWdmc19jcmVhdGVfZmlsZSgidXNlZCIsIDA0NDQsIHRtcCwgY21hLCAmY21hX3Vz
ZWRfZm9wcyk7CiAJZGVidWdmc19jcmVhdGVfZmlsZSgibWF4Y2h1bmsiLCAwNDQ0LCB0bXAsIGNt
YSwgJmNtYV9tYXhjaHVua19mb3BzKTsKIAoKYmFzZS1jb21taXQ6IDBjMmJjN2U3N2Y4YTQ2MTI1
ZDZkYTM3YTA0ODYxMmZlN2RkNGJlMjQK

