Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3D9CD606A32F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 22:19:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=epYgZ6Ao
Received: by kanga.kvack.org (Postfix)
	id 280966B05B1; Mon,  7 Dec 2026 17:19:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 232296B05B5; Mon,  7 Dec 2026 17:19:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0D2656B05B7; Mon,  7 Dec 2026 17:19:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 7061D6B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:19:14 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D23D9120AFE
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:19:13 +0000 (UTC)
X-FDA: 85518603786.10.92F1443
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012030.outbound.protection.outlook.com [40.107.209.30])
	by imf14.hostedemail.com (Postfix) with ESMTP id AABEF100011
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:19:10 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=epYgZ6Ao;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf14.hostedemail.com: domain of Felix.Kuehling@amd.com designates 40.107.209.30 as permitted sender) smtp.mailfrom=Felix.Kuehling@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796681951;
	b=eG9I/Fd0p6mWm74f695FcMnJ98hMSC1InfW0dgyn3TuvCPsejl2cpDX3UnjiLnIsB2kYPL
	xXeizfyqDk5lz8m0a8JvQIP7ramq1D7XOeOhJ6Bem0LnqIpXTpT+WFrVA/Jr5iy3OltOYD
	Ge2f6C3uUoIduFMi3dCoQWp7QiL5kTg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796681951;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aUeT8uY5VEcmsw5Lo0gjOzyu3z0zo+g3bURiZaVoRUY=;
	b=yf0nY3vlZixwBxCKTZwDF4CZSfrDDAlw0ohDFPjobVnyEMmWggmX41GMrqJCN6SoOVZ+j1
	8XLNOhUFMbe8mVET8UV42niB8IZ9Ue7xJBNhJntEedPq/mVR2wX46bWhqRVgLUAVe0YGKU
	fsVrxwXfAQZ6qZ1Epf7QSYY8s7HY35M=
ARC-Authentication-Results: i=2;
	imf14.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=epYgZ6Ao;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf14.hostedemail.com: domain of Felix.Kuehling@amd.com designates 40.107.209.30 as permitted sender) smtp.mailfrom=Felix.Kuehling@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YipnpYK3uT8jjeYBh1BJR6RapiJjeJ36e+Jm9LTcEQ0v4rIjV/KmtF/dzXTSN896lcYJpsKjDrk1ScUSxJpWaH0kY9NIG0yepnxwgnAYSwgTw8PcrSQpI3MUWLQ5oVwwQ3f3QAcU9YUVOGXuAr+FqWNwCSgedwHcGCP22HO0q6VUZ5766+4vDLzNWLRLDsRpyE8ZVob731BgWstL9318Ol0CyvYcZZY4VuRTD4uZp52leLzw1osJqDaeImCADfqBww2IP355tEEzCx8+p/1GbbATzAziC/wCNuQLfpMb+JuOe7jDULcjmwIBFcj3luECS1l/GcCPQsL3b07JUEQkDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aUeT8uY5VEcmsw5Lo0gjOzyu3z0zo+g3bURiZaVoRUY=;
 b=NxDTpzvgzOSdU8z/6eZmulrvNaCC7IVhy7Z2IPH7ga2rfQgIhUXSW4NYjkmKhlWckoQ1iJLdWKgEW4HzKvFuCDhtmKYWBeyk5Lpi3Cs7rNqzyZ1IIlBSJm7l6vLTwNzwgSj5cKbgxdPC3LCBUTgUzlWTnX2R5r6ndfHXN8wrLhGxgOzEBydN50WTh2d0qUICr+H3Mvj0FiumiSktLONPjKGPy/7TnUFJLlA4VKlIwhvLGUEM9Fsq3zUc/ZkadZHo/+00gJ9KbzwAsOiN3aZLa1jhBgG3s1ZgWPkQwK3sfVWHCth5ofFgDJolrCQ0KawvyDDKYnxN+2xEBi9mjJ2wCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aUeT8uY5VEcmsw5Lo0gjOzyu3z0zo+g3bURiZaVoRUY=;
 b=epYgZ6AorpEVa4+CpGcu+VRkkZWHbM1YQilnMurPNbZ4mfzBJh2HtUq9ej7siPKqiILVK7X0CAmsZG3K56QlIDzZswJ6MhKum+05LTQkKZB3JlruU6rxZBoFsjjrqv7jd14blsxw8xsuuc4Hmi9lxGCptChINEnNutzqcXx7a+w=
Received: from LV8SPRMB0063.namprd12.prod.outlook.com (2603:10b6:408:242::10)
 by IA0PPF7D094C5BF.namprd12.prod.outlook.com (2603:10b6:20f:fc04::bd4) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 7 Dec
 2026 22:19:01 +0000
Received: from LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0]) by LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0%4]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 22:19:01 +0000
Message-ID: <7288e39e-e389-49af-bc16-e96905e2a368@amd.com>
Date: Mon, 7 Dec 2026 17:18:59 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 4/7] drm/amdkfd: fix exit races in kfd_create_process()
To: Chris Mason <mason@kernel.org>, brauner@kernel.org, oleg@redhat.com,
 ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: amd-gfx@lists.freedesktop.org, akpm@linux-foundation.org,
 peterz@infradead.org, mingo@redhat.com, kees@kernel.org, tj@kernel.org,
 bsingharora@gmail.com, eddyz87@gmail.com, memxor@gmail.com,
 yonghong.song@linux.dev, martin.lau@linux.dev, song@kernel.org,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 jason.wessel@windriver.com, danielt@kernel.org, dianders@chromium.org,
 kgdb-bugreport@lists.sourceforge.net, sched-ext@lists.linux.dev,
 linux-mm@kvack.org
References: <20261207195925.14861-1-mason@kernel.org>
 <20261207195925.14861-5-mason@kernel.org>
Content-Language: en-US
From: "Kuehling, Felix" <felix.kuehling@amd.com>
In-Reply-To: <20261207195925.14861-5-mason@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT3PR01CA0025.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:86::29) To LV8SPRMB0063.namprd12.prod.outlook.com
 (2603:10b6:408:242::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8SPRMB0063:EE_|IA0PPF7D094C5BF:EE_
X-MS-Office365-Filtering-Correlation-Id: 582988b3-d889-42ca-13cd-08df54b0188a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|4143699003|5023799004|6133799003|261009223027099003|22082099003|18002099003|10067099003|261021121427099003|56012099006|261026140227099003|261102123227099003|261028144727099003|261022105027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	4ZPhqISi2gBUiRpQGTKrGi1PfCKuksa6D7mnk3DOIHrFlv8sEdSD+3751w18yqYom4xp5m6GN+7KRsAEUWwSLau7pzrsaPAzS/HaOe+4KOM14xTl97N3/M6O4WndvP5OJobKr+jwQmrC6tZDO0kXi8kF4O0r79d/7jrvw7qlfUWvWW8vjYdjlX3Xnt2Sz1Q+FL07VGw9GLvyzWuAfXPYDMB84ZZZcPJs9gCH6YWxFdrkL53lwdDGItq8uQdSKmRSEMOedhmqDe9m210VnaR96sG51Em9iGa65uSnjwdQBxj124ue9fnvFcRTiaHuUH1Qqim7lEgXFeWI9a70MFyyxD3FnYWcXMFMb0LUlN5JeB0nQCDeu4BW7dKyOw3DveDT6ZdBY2pVHbrCDSvj/Vl65e9AKnIhGXHgbOTatdPiNiGvFR83yBn/RDw5XG17pIQ8giRSi+AETv4uCRBy2xn50iGRy88HYoTJDwLybWyy7pnFIAZ7TkQ2b7FTYmoZf+tE2Z5Q3/0OQygDX+yRDo9wbvqy5dWD1N+MUcMvHerouSPaPLF7oIda0K02torSRN78G/b6AF2jNV/noHoipfS6XylCBQlfsPg1W57/b3Gblw/dUW3fys3nbo4eJYZ1KE6HhHNv1DQyn5/Fb+odli7TU1Y++QOLRUKTlSNKM6t1sxA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8SPRMB0063.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(5023799004)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(261021121427099003)(56012099006)(261026140227099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TlFPdUxTR1VobW9JY0oyQmh0Yno1VWY0UUN3YWRBRnJabHJHL0dFWUxzeWd3?=
 =?utf-8?B?VjlWeC9ENWs5anVId1R2U0d1ajM3RXd3cThXeEI4UzVyc0s0bVcvN3JsaHgx?=
 =?utf-8?B?ek04U0premMvU3lvN0pDYjJDK2x2bU1ybkw2TE1DYlJTR2pVSC9jek02TmRt?=
 =?utf-8?B?Rmwxbmtua1QwdVFoNXl6bmZraE9MN0F3a09ZRzVpcWtUWmdRNFJIRU5aYkFi?=
 =?utf-8?B?YmlMaUpVSGZFM2ZPc2V2TnJ2WFdFUGNoMHFLNWVzYUJVY0U2aTA1aVJ1Mlpk?=
 =?utf-8?B?SUZyOEh2VWRtY0pvaTBmaCsrRjlwMG9NNnkzeTIwK09uZWtIaXdvVWswVSth?=
 =?utf-8?B?VFVkeXZ5MTlmclJGL21iaGRMeGEvRXlxVXJWMlNYc2gvL1JGSWozc3I3b3ll?=
 =?utf-8?B?QUhwS0F2T1ZNMFNTUFF6YXhDVlZIQ1ZGZzVmdGdEL2tpcmhTRDlNakpNandi?=
 =?utf-8?B?UWM0cEdBdVRLWWlSMjFwdDNPNDhSVndzNWplTHJWSXVHS1VDV0FneStQVmFq?=
 =?utf-8?B?WHJndFVLNUVVa1FxVHhydUlsOUc5UFUxaU4weFNoU2kxZGI4ck9nZE5TMWtQ?=
 =?utf-8?B?WEdFblJxNVQ0aGluc0wxc1FTb0xxZmczanlvS1V5cHhXaFFxY0NlTjNpcmpP?=
 =?utf-8?B?U3Y2cnMwVXpkUzVncERXd0wyY0dsNi9xZURIdWdVT3FDNFEvNnhXUkFaa1Rp?=
 =?utf-8?B?L3Y4bWU0V3J6S3IyVldtMW9xcW1ENVByZTRVT3FTQ1htamVFRDRma0MzdVVo?=
 =?utf-8?B?V1NVdjJSb0RVbE1lRndEd0xmSXhRZFlzOVdlZFcyS000TGdTc3cwdHl0VjJz?=
 =?utf-8?B?ZEpqS0hmQjJ1aVVoeTNGVm5EZjFPZUVod3JpQmZ1azlLUmZsK2l0Y0JRRFNQ?=
 =?utf-8?B?ZkRFNmozdDJURDV1cDNUZUZHN1NSMTZFY2VvMHlyM21TbHBIeEkwNVgxakdP?=
 =?utf-8?B?eXZFdFlhZTcvNFRGVWx6WTIyb2Zvc2xXeW43Yis2elFOTUVrbUlTbk9pQVhM?=
 =?utf-8?B?NXBLaUVlbjRHSVhROCtwR3ErQ0NaeENZZHgxVHJ5c2lDRTZhSFhCOUlGSnQ0?=
 =?utf-8?B?ZlpwM0NrOWJyZzFXKy8rMlZab09LenZrSXYrSnV0UGRIeVVDU1JWTkVGTDBX?=
 =?utf-8?B?Vk01MVozeVU3UVVZTDFVNXpBZ0c1c3E2VHY1ZHN4UzFwcFlJSFNEVWNKN213?=
 =?utf-8?B?ckhkQ1hnak85QXJycm9UMGV3QkRaS1RPRFVmYXZpTS9zOUJ1d1VGczU0NHVZ?=
 =?utf-8?B?ZW1BTWpUMkJlcFVqeGxJY0VaL1crTWIvYk1ZZ0tkcDlrVnQzdlBHYVFSK3FX?=
 =?utf-8?B?aFhFdVNVelhDRGJidmYyNDk3amZscjBleCs5MHAwNG94R2VyU1dVQjUvWFYy?=
 =?utf-8?B?WjVqYlZUSjVpNE55YUFDY3N3Nyt5QklMN1VGSHRnTllmOWVMYmFjUHU0V1pp?=
 =?utf-8?B?S1czT3d1YUlXcTFxaHlyMVRTZEVPNG04VGZGWHFGQS9iR3pFZkhPdWFuYnFn?=
 =?utf-8?B?OTB0Kzg1TE9MNUVQL05wNTVwVzQ1MGxOL01kTlpZWWdtZ0VSc3phOWs4T3NZ?=
 =?utf-8?B?L0ZxVWVpR3Ewc3JuOHlIZkFHcGl4bWI5WXEwNjJqVTBPbGdnd2VJTU9NRUtt?=
 =?utf-8?B?SmZsakFuN05vU05ha3RlUk9UaktXRDFHL1ZRVjlsWFdBeDdPKzdsL3FxNWJ5?=
 =?utf-8?B?VzVjL3k0b21DUHFQWERvakR4TDBlZWJZWis5amQ2TVdrMmg0dEFXWmVOeEtQ?=
 =?utf-8?B?TzdURjF2SEpYRlJONCtYclJQRUJvR2xJWG0rM3lsbFRyZ0FUaUVQOWt6aGZS?=
 =?utf-8?B?eU5xNDRUcEpiaVVDM3hYZWxjR1h5MFNaTnZSMmE4NU9mZENDYzFzdkZjL3dx?=
 =?utf-8?B?aU9VbXZsQUhYTlhVZEN4R0tFa0dUYkdSaTZjYmFCNFAwV3hCeU9KRXpDZ0xJ?=
 =?utf-8?B?eUVKYU9SSW9ZYzc4bHNHSDVZL0paY2YvZGhuTDlpUkhLWmlFYlAyRFlFQ3hL?=
 =?utf-8?B?bHZIWGJNK3BnamJpY0E5UkduR2NodE93ZGZMUENOKzVqaUY1WlVTMEVWamZy?=
 =?utf-8?B?QklFd2hhbVJXd1JsdDlGR0Q4ZTVoVkJ4Vk85alhLaVFMbUN5YlBVVzd0aU1i?=
 =?utf-8?B?RHRQM3loa1MvN0tCRlRUNUc3SDB5OVd4b29kRVZOSkNoV3hTd0xmcVYxTCsx?=
 =?utf-8?B?bENJL3ZXWkV5Q09WTk5nV2J4d0hlcVB2dVlBTnM0MjRlSmhGZUFhQXA3dXp2?=
 =?utf-8?B?YlgxM0Nneit0VGZ1UGliZEpSNWswU3lQYmZCTFlBalVYSENtaXZBdlZBMlFp?=
 =?utf-8?Q?l0bCp8qy+HNrTJO4g5?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 582988b3-d889-42ca-13cd-08df54b0188a
X-MS-Exchange-CrossTenant-AuthSource: LV8SPRMB0063.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 22:19:01.4572
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5tB0nBHEy11r4JMVEoGZl4dTrYRSH9U6btUTDVExn2wklN8gk47qPNCcVtuEOTb/vz7/QfLv8iMBbv2JCQeChw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPF7D094C5BF
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: b1kb1fudkz8qnisj9gxnq7w9qp8n8zi9
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: AABEF100011
X-HE-Tag: 1796681950-876698
X-HE-Meta: U2FsdGVkX18QeCp5FOFeNqR8vfE21IiL/eAgM8Pe+FeEzvomZplzE1wwRFNyUkLermMm9d0KAE+Hf6uUZw3wPo7anZOwxYJyZuRhp5mTFrNBu2vNOTZLqMHxGvbiexhSFtpBaDHZKxVSwL+ElkTVr11klnA0czRbCENaZhwSkX8mrRauenXlaU9JveLwMY1YANKac83jMSRQ8IUnJlTmUEtjrEHtHCsydi31jOEuF6EYl48Jjh4WyONCGjnkyZgNiBX2X6sYizwTbmsWABfyULWIlmIlZGX4cOJlXBBu5DLQECsx0Hi1a00ZNMo4dJ9/wU0hSvY+49qWzkEKkYO1lPa45UXYXLRH8wLHeS+7q2yotIbWVCafWEEwVk6ntEWInLn+CijM+m9BrXlR4AzYQGxK2I910n38vF3YM5I4Urvny9gmSwGIEM5bx+hF/UHbtP1vgHFcHjyJnV845R1I53TdS+7yx7kodqvv3kGJ28qoBQKWlRlLF5IVl9IuFdo2Hmgp5dVKOR4Z5TIpC70E8P03+h5bekn7/C9JGAgO0g5mLM5V5F5unQVO9dpyKhOawD2FYGTE3m0XUJ3h/liGcjBl8nuqpmEVgunKW0XfzvVdqib5QZ092ZB813l6tRnSASrqOw0VNaCi0SRemMeviqUTQyBM8QzKYmrPN1gfZKVDPA3TQTUyxoVeTdNRJ3eQ3UBkHyZ8veainvOPAmT1zuB3aU/jtHWBMdJaEnoorSO/cH2afjpLOBg+wgqC/IlyE/VOnnnTXlJI2P0DhuLX3l7aDDx5AeHh+c9KkNWutsugzIE5IQjSIGVmVjl6EoP3Nzw3Uj5ek0nFb8pFK2oUUNPViP0FiF9i3Pejm+E6web7TRqVG4mcX98C6lbcqPo4lKr9/MoI+IUVux26WSWotHp/vtB0kt5ZrQoGRX4gm5DKqFzXmY5f8rUIyu7y+lbC+mHxO2SxDTRRY1jTD7J
 OOhhJts3
 wxjRtdzAI72UbIbii3YCJYm1ORaNgRwHbYzQh1sheAZe3p4zNB6Zt28kspvp7NIRGxOer93L9/OpSsjPyVaQyuT4UUA2jCYO4b6pCaEOzRZbWFh050OIIp5RxhTE5ptKSqnI+4JW5GWYSRkP5OCXUOcwfKBTc4rTRAsgblUI6lzIy5IZOVzMgsDCcuEk3Lnm85UQrTvEyNvaKGIfh5n2DnLww97v3g/hqfgfhoYc6Hhwqan/fcTIfN8uF+erkDSlRQHtweYC6RpwzJyw5ySoMDifzkMxX2Scd0XTQ25icO7tMXmSpAoBdtro10hkBeAVdB+eUEtg8H0hgwd608r+Oz/J2eHYKbGIOnxNo7gVC13A7rCAISpRgDo2EOcE5J6hu1MoMdEyzBCwWwa96FrwIBbDP+KMMtS+uVfNI2laRsK/9J7OXW35lx+4Yu3CP5CFE48Rs/Ukp5lJySFP/BqElF69qUdEJ2By+KtfLSJtfnlDSoT8fq1B01qdNGtOypRuOhOj07T8jWq5J+fmUF02bU627wyYhusEwjtD0YXQWUt3pE1oJbeL9CqS54hkBBimA0a6rWmWkag7D2Hj9iruFKV7ORJccr+bE79pCpLC+/MpKtIz9EP5Am7CtsD0DZ1Ygc/205itk7k0UzluY1bTaQ0YRhk69ReW5dwxLDelH9eCXMsNLHys7yKnQJpLR4J1vu/ZAqN1zfHvP8udyDbdUs9TweJn1pN9HvzQHsFShvaCZFUDq5+TCPnkSHkHMYpEXthUFf2fNuGQVyE6pHW9Ay7rXmyPefeSsTazVCSD2atdCAcckFxyDtTLWWKWB+RiGHdjp/WvqB9WGSZT+7NTOOWXlsQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-07 16:46, Chris Mason wrote:
> KFD_IOC_DBG_TRAP_ENABLE causes a use-after-free or an oops if the
> debugged process exits at the same time.
>
> create_process() takes a reference on the debugged thread's group
> leader. But nothing keeps the leader once that thread has been reaped,
> so it may already have been freed. kfd_create_process() also reads the
> thread's mm several times, although an exiting thread sets it to NULL.
>
> The fix used here is to read the leader and the mm only once, and to
> take a reference before they can go away.
>
> Fixes: 0ab2d7532b05 ("drm/amdkfd: prepare per-process debug enable and disable")
> Signed-off-by: Chris Mason <mason@kernel.org>

Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>

Thank you!


> ---
>   drivers/gpu/drm/amd/amdkfd/kfd_chardev.c |  2 +-
>   drivers/gpu/drm/amd/amdkfd/kfd_priv.h    |  3 ++-
>   drivers/gpu/drm/amd/amdkfd/kfd_process.c | 33 +++++++++++++++---------
>   3 files changed, 24 insertions(+), 14 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
> index 3984b2c3bf45d..a46a4e498ac51 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
> @@ -3363,7 +3363,7 @@ static int kfd_ioctl_create_process(struct file *filep, struct kfd_process *p, v
>   		return -EINVAL;
>   	}
>   
> -	process = create_process(current, false);
> +	process = create_process(current, current->mm, false);
>   	if (IS_ERR(process)) {
>   		mutex_unlock(&kfd_processes_mutex);
>   		return PTR_ERR(process);
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
> index 70d67f9d8cd75..e70d47ec8617d 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
> @@ -1113,7 +1113,8 @@ struct amdkfd_ioctl_desc {
>   };
>   bool kfd_dev_is_large_bar(struct kfd_node *dev);
>   
> -struct kfd_process *create_process(const struct task_struct *thread, bool primary);
> +struct kfd_process *create_process(const struct task_struct *thread,
> +				   struct mm_struct *mm, bool primary);
>   int kfd_process_create_wq(void);
>   void kfd_process_destroy_wq(void);
>   void kfd_cleanup_processes(void);
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> index 336c66d9c5a73..6d35dd7db4c6f 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> @@ -66,8 +66,6 @@ static struct workqueue_struct *kfd_process_wq;
>    */
>   static struct workqueue_struct *kfd_restore_wq;
>   
> -static struct kfd_process *find_process(const struct task_struct *thread,
> -					bool ref);
>   static void kfd_process_ref_release(struct kref *ref);
>   
>   static void evict_process_worker(struct work_struct *work);
> @@ -966,9 +964,11 @@ static void kfd_process_free_id(struct kfd_process *process)
>   struct kfd_process *kfd_create_process(struct task_struct *thread)
>   {
>   	struct kfd_process *process;
> +	struct mm_struct *mm;
>   	int ret;
>   
> -	if (!(thread->mm && mmget_not_zero(thread->mm)))
> +	mm = get_task_mm(thread);
> +	if (!mm)
>   		return ERR_PTR(-EINVAL);
>   
>   	/* If the process just called exec(3), it is possible that the
> @@ -999,13 +999,13 @@ struct kfd_process *kfd_create_process(struct task_struct *thread)
>   	}
>   
>   	/* A prior open of /dev/kfd could have already created the process.
> -	 * find_process will increase process kref in this case
> +	 * kfd_lookup_process_by_mm will increase process kref in this case
>   	 */
> -	process = find_process(thread, true);
> +	process = kfd_lookup_process_by_mm(mm);
>   	if (process) {
>   		pr_debug("Process already found\n");
>   	} else {
> -		process = create_process(thread, true);
> +		process = create_process(thread, mm, true);
>   		if (IS_ERR(process))
>   			goto out;
>   
> @@ -1025,7 +1025,7 @@ struct kfd_process *kfd_create_process(struct task_struct *thread)
>   	}
>   out:
>   	mutex_unlock(&kfd_processes_mutex);
> -	mmput(thread->mm);
> +	mmput(mm);
>   
>   	return process;
>   }
> @@ -1680,7 +1680,8 @@ void kfd_process_set_trap_debug_flag(struct qcm_process_device *qpd,
>    * On return the kfd_process is fully operational and will be freed when the
>    * mm is released
>    */
> -struct kfd_process *create_process(const struct task_struct *thread, bool primary)
> +struct kfd_process *create_process(const struct task_struct *thread,
> +				   struct mm_struct *mm, bool primary)
>   {
>   	struct kfd_process *process;
>   	struct mmu_notifier *mn;
> @@ -1692,13 +1693,20 @@ struct kfd_process *create_process(const struct task_struct *thread, bool primar
>   
>   	kref_init(&process->ref);
>   	mutex_init(&process->mutex);
> -	process->mm = thread->mm;
> -	process->lead_thread = thread->group_leader;
> +	process->mm = mm;
>   	/*
>   	 * Take the reference on the lead thread before the process can be
>   	 * released through kfd_process_wq_release(), which drops it again.
> +	 * A process that's being debugged can exit meanwhile.
>   	 */
> -	get_task_struct(process->lead_thread);
> +	rcu_read_lock();
> +	if (pid_alive(thread))
> +		process->lead_thread = get_task_struct(READ_ONCE(thread->group_leader));
> +	rcu_read_unlock();
> +	if (!process->lead_thread) {
> +		err = -ESRCH;
> +		goto err_lead_thread;
> +	}
>   	process->n_pdds = 0;
>   	process->queues_paused = false;
>   
> @@ -1816,8 +1824,9 @@ err_init_apertures:
>   err_process_pqm_init:
>   	kfd_event_free_process(process);
>   err_event_init:
> -	mutex_destroy(&process->mutex);
>   	put_task_struct(process->lead_thread);
> +err_lead_thread:
> +	mutex_destroy(&process->mutex);
>   	kfree(process);
>   err_alloc_process:
>   	return ERR_PTR(err);

