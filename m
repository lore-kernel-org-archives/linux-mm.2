Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 49C95606A33A
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 17:41:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=aGBnph9H
Received: by kanga.kvack.org (Postfix)
	id 5A3506B05BC; Wed, 16 Dec 2026 12:41:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 559EB6B05BD; Wed, 16 Dec 2026 12:41:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 41A166B05BE; Wed, 16 Dec 2026 12:41:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 0C8DB6B05BC
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 12:41:00 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 9203DC0ACA
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:40:59 +0000 (UTC)
X-FDA: 85550561838.19.DC448F7
Received: from CWXP265CU010.outbound.protection.outlook.com (mail-ukwestazon11022119.outbound.protection.outlook.com [52.101.101.119])
	by imf24.hostedemail.com (Postfix) with ESMTP id ACFD2180010
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:40:56 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=garyguo.net header.s=selector1 header.b=aGBnph9H;
	dmarc=pass (policy=none) header.from=garyguo.net;
	spf=pass (imf24.hostedemail.com: domain of gary@garyguo.net designates 52.101.101.119 as permitted sender) smtp.mailfrom=gary@garyguo.net;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797442857;
	b=xTpkEzrn4LO6Pf82KwrN57uj2E64pShSRrQ0zSQHfUsKqprfvQKISy6pOb4DjgjHcpzogv
	/AKSld5IlIwMvbWUN4VY2BqukAvl122C969JIok8qohZVClBkq2aTDxsmBqa+AyyTmWzfa
	4QA4gkH8FHV3dAGyNbi7fdFdSsS1Ee0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797442857;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+zNLUluEYLs69mk4P7MxLGLG/8sag5+QhlQ0kIsISiU=;
	b=j+AOSQsLenQO8yYpGqvk4TaDZBmjZ33XGIvqT+vzh5k3La4kc5XIYQep1N/iLKso9Gg96V
	S9CdFIw9woMjgVBUfD9sykUJoLTarO82SXDWdezf/VxxdTwO8fmpSodlTjSNNxSunlM+Pv
	3K2IwAjfjQt9TRnVvUXyUaIj2xxlCXw=
ARC-Authentication-Results: i=2;
	imf24.hostedemail.com;
	dkim=pass header.d=garyguo.net header.s=selector1 header.b=aGBnph9H;
	dmarc=pass (policy=none) header.from=garyguo.net;
	spf=pass (imf24.hostedemail.com: domain of gary@garyguo.net designates 52.101.101.119 as permitted sender) smtp.mailfrom=gary@garyguo.net;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fJhlfgf11aec6XDN7/RMdURFgiB+SxGcVcaAWH7cDIawHFUqBeEg2GdRFexUywmbSWOaRVEgidOn5EmUNy3FxP2lB19WBGvf2U6aOQwV/uSL2k7dMJanUTBVb8pyRoOQ5XKM/g4rUJJBniP6RCKWRwNUFXUt2e87yXZ9MvR2+K9DwyQ9fLv49x18jS39OdrXt3SHeL29LvnJA2VZ2one8iZXXs0cFgm28J3lNHJuLR6VtDfyvVfcP0dajrsP3nOH7MM7ETI3lgXRyhU+dLk1xw8L/hBCgCQLqJQxeWpYgpmGfecEif2SCYJq5bvhxdp+fhGusPAo/XMO/qLo3GycOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+zNLUluEYLs69mk4P7MxLGLG/8sag5+QhlQ0kIsISiU=;
 b=wPU+ksjmxiPrmER3x964jskt+njyc/xIKrVo9dBTFvJgCn0Xb17OH033hakGbRmSb86lw59frEa8vkbN2oqk54xoN31CqW/Dvqpo8GMzXgEVwmdQLIksgEHeLc34S2vp8tg4i7OmNnylONH/OdMY7qCDi9hPhmOli/nKxMqxUQW3LNMS4S1mqtsYKyIeTt9AO+KQEtpdeCCXuuVoIEQJSngFypHNTHTTlv69OcPaZqqX1ZHOrSA55IGzDCd/VH9kXhOV905Va6IsftTqLjM5jmR7+bWlPld3hBRHAOcThNDFLeWl82jUdu2GhMWui3ST4aKrl3wP59FlGF1OX7kfZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+zNLUluEYLs69mk4P7MxLGLG/8sag5+QhlQ0kIsISiU=;
 b=aGBnph9HiAt2dSMjRSoqIJbhEfKq8qdqMAa/WcTfZksI9dgG83I58vVNZOxlrpNPLNIcI4PHLOGN+qGYJyrJgid4VfmF9aLMmGGCN9AIhUsSPRDS6oAnwr6r+jktiVtklTVTv2/v4DPFFy2LXsJHqNw1AVaFU9rV4pQrA5Taiuk=
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LOVP265MB8709.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:488::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 17:40:53 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 17:40:53 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 17:40:52 +0000
Message-Id: <DNMCBAWWHVWU.Z4JSDSN3W8TP@garyguo.net>
Cc: "Lorenzo Stoakes" <ljs@kernel.org>, "Liam R. Howlett"
 <liam@infradead.org>, "Miguel Ojeda" <ojeda@kernel.org>, "Boqun Feng"
 <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Trevor Gross" <tmgross@umich.edu>, "Danilo Krummrich"
 <dakr@kernel.org>, "Will Deacon" <will@kernel.org>, "Peter Zijlstra"
 <peterz@infradead.org>, "Mark Rutland" <mark.rutland@arm.com>, "Daniel
 Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein"
 <tamird@kernel.org>, "Alexandre Courbot" <acourbot@nvidia.com>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, "Lyude Paul"
 <lyude@redhat.com>, "Abdiel Janulgue" <abdiel.janulgue@gmail.com>, "Robin
 Murphy" <robin.murphy@arm.com>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, <linux-mm@kvack.org>,
 <rust-for-linux@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <driver-core@lists.linux.dev>, <dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH v6 2/4] rust: sync: atomic: add memcpy
From: "Gary Guo" <gary@garyguo.net>
To: "Alice Ryhl" <aliceryhl@google.com>, "Andreas Hindborg"
 <a.hindborg@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261113-page-volatile-io-v6-0-5603e527c919@kernel.org>
 <20261113-page-volatile-io-v6-2-5603e527c919@kernel.org>
 <CAH5fLggy1YryUuZV7pvAgLB-D0wHx8-1Zcp55mskr94c0jbFdA@mail.gmail.com>
In-Reply-To: <CAH5fLggy1YryUuZV7pvAgLB-D0wHx8-1Zcp55mskr94c0jbFdA@mail.gmail.com>
X-ClientProxiedBy: LO3P123CA0026.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:388::6) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LOVP265MB8709:EE_
X-MS-Office365-Filtering-Correlation-Id: b865f1a1-9065-4b72-92de-08df5b9bbb3f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|10070799003|366016|23010399003|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261021133027099003|261021121427099003|261026121527099003|261026130827099003|261022113327099003|261021135927099003|261022105027099003|261022075727099003|6133799003|261026135527099003|261021123027099003|261021130227099003|261022115727099003|261026140227099003|18002099003|22082099003|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	XcgrdMPuOAn332A5P46/P1EunCoR3QePYDOEd6f4SgYc/63c/GfbQR9BXdgBmgE/mo97di/X2CluexuyHFRUIRCevUWo00D+QwSykcai/fx5KL+GXfIqwzmmlhw7gC3AaBspqW1xUMm4nq9d1xeKZI22nWyCOoreD4MPvjpxyEkJak6qr7wSetDQ++P0NRFDltHvJbhzcSUew+MrM05AR0XMkgzFfLujMg4VhglEriyCk4x3Ib67JeyNJ8uu+jrKNx8j07F3YFjjMXYE22nRud2fGZGMcSmuWl1tjXS6g5iF3oE+hTHCCVYfl996cNBeZj9KOQnU5hXUArL006sjoWKO0tq5cS42Sok20p+Pq6AupeRgaQobHPjJrb3yjpfKO514Had9lH4wwt/aGIWF9Dt6l5ZUCUu+mijVRBD3BhJJi6LiisWoYgbPWRVYL/aICeAoA8GPrx1KQPAngKZi66Y0fDSS/G8Whn9AN9T80E6+G9czlBnRRxBYf9bRhWD27RmLk8k39vsJLCRy+DGeETGCdkEW7i1qL5Xx1tGIhnWI5Vjsx3E0gSJ0WBY+nxM5kZaQoQBL3GsWGlWe3PW7Wrsjv/F66LNCwO0zOy2Z/kTDqCwB9UNFCpLFqI1k/mk5
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(10070799003)(366016)(23010399003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261021133027099003)(261021121427099003)(261026121527099003)(261026130827099003)(261022113327099003)(261021135927099003)(261022105027099003)(261022075727099003)(6133799003)(261026135527099003)(261021123027099003)(261021130227099003)(261022115727099003)(261026140227099003)(18002099003)(22082099003)(4143699003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TUJaSGdzNXRUOElobWFDMEVuTElxZ1l4d2hUZmc1c0pwaFBpeDNpTUhscWdJ?=
 =?utf-8?B?Wnp4ejljMTV1dkRCaEtxb2U0MUYxV0dFMmorQWJsRjZKdTlha3pVMUdMWVZz?=
 =?utf-8?B?emlxWFdta3Fwcnlnc2RZUHh6RDZjWk9pVVpyZU55UWdBc1BKUS90RkF1R1VN?=
 =?utf-8?B?NmJud3Ywa1B1dzJGSSsydnVlZjAxQ3JrVXdsTDQ3ZnR3OHZCdm91T1BXWHNJ?=
 =?utf-8?B?M2kvSWhXaE1iZ2p5czl4K29lMW1KNVR3S3UxSlMybHN3aEtEMEs2V2d2N214?=
 =?utf-8?B?NmlIUjZaQXROM0dqdk10cmVXRXozajQ3V2NjYncvNXF0cnJHWmljelZ5eWxu?=
 =?utf-8?B?LzhjNS85NG8rSTZXQlhxZ0pHYUNWU3ZmTSsrbnRMc1NMbHVKYlZhS3VhQld1?=
 =?utf-8?B?UVpaYkZFZ05veldZTEVFWWxycUlzbzBBcnlZc09KSzBjeXZlU1FOU0R1M3Zj?=
 =?utf-8?B?dlhqWEQ2SHFLZmpIY2xQaExxMHNHeGhpbXFpSTcrL2tMNUlPSUhoeWtGZnd6?=
 =?utf-8?B?SU50THkrVHR3ZDR3QXgvQzU4WnJycmRWajNzNExuRU90dmRZY2MyMGlEaHl2?=
 =?utf-8?B?WFYySE5GSTRIL0lMQlVkd0V5L0c5bHNUTVp1cTFQemhZdGZmYVJHRTJiT3Fq?=
 =?utf-8?B?aEt3N0xmZWFzeW8zN2M4eTBmTEN2UlpJT2wyT25xOGZxZjBkZ1RGQWc2SXZW?=
 =?utf-8?B?SEN5SU4xWENsRG04ZER2bXpvb1R5RVRMYnhTelMvd3hqbXZLUnR1TkwwczJ1?=
 =?utf-8?B?OGI2V09pMFU1dzZUb3RXcUt3OU9iWUdKK2Y1RkFDZ2djY2xWblNQUFBnbkJZ?=
 =?utf-8?B?TnpSOVZPMnBPQjBTUnZLZUVVYmRnSFRJbTJoSWlEUjVMK2xtdGZOWEhnRTlS?=
 =?utf-8?B?WUhVUitla2N5QkZhSnJpVTUxVVlic3pTcVM1ZnRwQmdsQnNRVjMwQy9BU09m?=
 =?utf-8?B?SE9hYlZmeVU5Zy9MRkdxdndKMmZzQ25vM3ZFUzl5YjZJdEVibzZLaWJSTVVE?=
 =?utf-8?B?NzhhSEtJS1NxUGw2d09vWmlaZDlOZXhtb0dGbDZZUkNRbCsrSmduckVyUE1t?=
 =?utf-8?B?U3djUklRL3Z6Uk84OCtMUmdJWEFseHJPWlNYYVErWTRQbjVhWFVqcDRIOHRV?=
 =?utf-8?B?STU5Q0VKbFVKU2tNMWVQR00zTHp2ekJMQVdpT0NJYVBEUjAvTk5JT3dUeEVQ?=
 =?utf-8?B?NFkrTVZDblh4d2lhSFRIaHY3UUJrcmVHdUZMRGZkM3JyS0RrTWllT1RvNmJU?=
 =?utf-8?B?MnZSRk5YR0QyMUozK3lGSGU3b1lCZUNpbjV2akM4R0RKbjBpL3c1TEVaZHlB?=
 =?utf-8?B?L0JXck9vNzRXQjlzdkszMFp2b3NZRENrbDNRS2VVT3Nuc29ZUWRLRkNCQ1U2?=
 =?utf-8?B?V3dST2E4RTArQWFrNTdtMG16aEprVnVyaG1sK2hkS1ZXM1VNS0YxdSt1Q3hk?=
 =?utf-8?B?Z1BseDBBaGRZVGZwOGFvbnYva1dERm8rZmFhcGZXd1NJQWRvbkZpRkJGeXZn?=
 =?utf-8?B?ZjJTV1BQOCtCN1d0NHFRQ011bkRtM1FvMHpyaWxuOHhYakYrVkJkaFRHbGF3?=
 =?utf-8?B?UmZRc016YXlrUWtvNjdLek56Vjc3S2ZzWjJ3alM2bHZ1NmtvbVBLR2pjWkVk?=
 =?utf-8?B?VnZzYkcycWNORkdkVFBZeVFUZ0xFUGZ5VlpDUVEySEpYTTg5NzQ4K1JqbWNZ?=
 =?utf-8?B?eTBVR2tseWRoY0dEQkFsSTlMcDBaSmlNRnFmMm8vR080c2ZmeCtHUXRsSFpM?=
 =?utf-8?B?WFBOYUZ0cDlLNmRxdG13VGpwczlDMFFWSUQzRHIvUzZka0NYTmpjcm9GdWd0?=
 =?utf-8?B?MC91QmFhYVBsTTJydnFnWFBLWHp5dW93UWpjSFdOdTkxK3N1TE1QZDA1aWR6?=
 =?utf-8?B?Y0c4eUNPNWF5ZEdLa0VmQlBIaDRyS1Q3NjJDNlhPUjUyNG00cGJJQjFLNlp0?=
 =?utf-8?B?YmdGR0dSQU0zb3pOU0g2VytwQXYwVXIxMGxydzJhemxJekRKSXA3MW16bkhq?=
 =?utf-8?B?MjNOTS9HQVNuN0g0cDVHNHdyaFpFSnRXRHdMdHFpdkRhaDJkUFBGdGtMMTdm?=
 =?utf-8?B?cjRhMzUyak1jQW9HQjhYb0YwbkVaeE1qcmdtdHNNTXZoUVJ4VjI4blk5SHFJ?=
 =?utf-8?B?cTdLWGFhNXF1M3J3OXFrMmdxQzh3cVV4UlAyeFFLMHNqejNLMWdVK1RLOTAw?=
 =?utf-8?B?SStyd3U2bmg0bHVGTmlyOGNCUUFKZ0NIelcxdStnbHBwMjdSbkpoMi9UeVEz?=
 =?utf-8?B?alJhMFVSTHRsZ1hRNExtejZUTlFwMVdGK2d0bWUzLzZzZ1dXNmhBUzNsWCtI?=
 =?utf-8?B?c1lMWTEvZm1EcnhnMkIyeTFhQTVZQ0FwM0Z0QnhjYTQ0WFRHWGpBdz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: b865f1a1-9065-4b72-92de-08df5b9bbb3f
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 17:40:53.0615
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: az2fav6jqQZTnft8OZyQ2oqtNtyKnDNfFbfWeczOjO4hTCSvqKA3DItaNzJj6VxJ/Kh+UdgeuMZbprlUR2gyKA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LOVP265MB8709
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: ACFD2180010
X-Stat-Signature: 8196freu7w9hdh4cy8pwn7dhskd9ry8b
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797442856-48681
X-HE-Meta: U2FsdGVkX19mCuv+W17b4a+a7mpeyV9ZQaLu/Yzbpb9chEc/jenxmWuEoq/1kryN+hqdTAmgiB46ojywOa9qBHIgPVXPkd2/VUAW7LBdYspzYHfhui6MLciFlKyz7pVUeohGnESfAQJ2uJ/HqGTCdf978MIRavdNyjU1DeGwF2rCbZR139d4bBCCgkEUy4k9FOEgT70vlhPNpWQncweO8yZg7ZsOqR5uZ8ngLlctk6pAz5YmQEksmxJIuAIys7lT9JpVxMniC0wepFPLUSZC3TBkBGGjPdgMFm5zh+SAgBlsLgSvO/UokRuq9F/Hh4RZZ2bbwosQGKELoKtdg7WdDo5L2ueNHnlzVlinIKpgZ/GgAt/tAVi946V8Rurt4Ba6Rvc+OFJkFxaoB/ECADRt7OY3BTh1qnhP1rCOmV0xmh2HaoJHbhmtj8xr6T2/iqP+yua/P6tsIFx5JBQIRdoUdyj0LbdZKvt8/snjHispRskqPURPG+A7IjG5pi+vJj/9cm4CKnXqUvl9aPzoDjudR1MgWskQxNXvgF6GtDIKf5QsOM7CeHLyAr9jktjGFLYHBr9OrRezyJrP0oGwmANyTdQ17RVu7NbdPkm5LThrXQjXcXDhMBLsbKSzO6zJOz3Htfiv/1zjD0CjKdPL2oImsvsD9Ewbw1CKRdhggxWrTZHgxFkcJKpStLqdxjtc+EEOtegnrpkuH7w20ZQcyb4CjPwDAto3Q5VCGjZoiMsmfMIO1EQp0k8M0cq22hvy933P49DtVgIihLnkWfmkbd6UMeHdwPBOm6DFCPR0vZ7mFf0xT/0vjKYC9kxC3V1lk7LpzXAwPGOgb6F2tImvv3vpGttYtEO/Naoq2j/o7xaXoigYv4upzhv2M6hi16/ZklDEBqEgwpS95bz0Uba6vl62LCl8hpGNmvPzXxnAoG58SSLb1cJ8ZTB0XNiq/BLWMV0zeGPLcXMNyrCnGi87Bd4
 KJwZGpqH
 8SrJYpTlQwXg0YfhIF+ykBR9vFP7PWCbf7fQ/ADvw1mMsNUwiNXmrTJ7kYmYM1cwf+6gFrTajF8f68r44DhYYn52Q8mtzvfcYO3Yikq9mu6v22xu3ysWlyLkx4ate3GCTe6If/y16UhTJMnglWcXy0CwGyDFqPDa9vBald52/mZ9V7v8VwCjgIPW2pGGYVHnnbNKq8EiVbOJOXWLZHaMlekyDWB6WKyYx8Q9P0esPUMU27q8PihO4T4sityW7n3awAq6KF5Vz4mAYrMctY0OUHWHjqGmpHOU4dQ37LEmlHSsDHFEi4KMYnpOGwB2oxDrMDHMpTiwVZUbKwuY72kwskIlOEasgH6o1paQ+fIL9GCq5nsmKfjtt3nD2Yqxb2LXST480ocjpmDi1PIdaB4Y7NfHFz6awBSG1bjpBzwbjWz0jqVbU7CiHNrImceoaFkt/efNPF0+4RgEYk9aim/FFqjSWKbfU7YqJV81lrAAtMtnpsJES7WW+Cm1URaJQE9GINeHdg0IS/zniV/5K5K5qK9VxZZwzkqYuk4U8EH8y2sdxIilvMi/knfTFQBPZLdhBxNonVcVHzM/r2DIKCqJCcunsObUVBYhTSYCP4fA41tX16hKSFEJ+ildH6S+JPX6HfV01f0qPHb2HFBP88G67xkb/GShelUbkpixF7Pe9GjjteTGZgbHmNPuQbXQQ0+B3/vz7ndjEKkGFtjxBwBjUtX7dQoRRoIuselJG0ltCYowxMp4G1ySGm3NaWn94Gsr3KvvHNLFwdfbvHuzAOCQG7C6877QXSlSf4diZ5ZHO0U3sKdEleLOz+m51rFGxLdVBOnM37tgpaS6hlgLW215tdTLkFsC+DEuZoDmSD40JoYI4Ibh+fXPCcz+XeH2H5WL5VH1S
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 14, 2026 at 4:49 PM GMT, Alice Ryhl wrote:
> On Fri, Nov 13, 2026 at 2:15=E2=80=AFPM Andreas Hindborg <a.hindborg@kern=
el.org> wrote:
>>
>> Add a helper to copy `len` bytes from `src` to `dst` using byte-wise ato=
mic
>> memory operations. This is the concurrent-safe counterpart of
>> `core::ptr::copy_nonoverlapping()` (the equivalent of standard C's
>> `memcpy()`). Because of the atomicity at byte level, when the copy races
>> with another concurrent atomic access (or when a normal read races with =
an
>> atomic read), or with an external access (from DMA or userspace), the
>> behavior of this function is defined: the memory is copied at (at least)
>> byte granularity.
>>
>> The helper is the building block for higher-level copy operations that n=
eed
>> to remain defined under racing accesses, such as the `SysMem` I/O backen=
d,
>> which copies to and from memory that may be shared with hardware or user
>> space.
>>
>> The implementation forwards to the kernel's `memcpy()`, which is
>> implemented in a way that byte-wise atomic memory load/store instruction=
s
>> are used.
>>
>> Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
>> ---
>>  rust/kernel/sync/atomic.rs | 36 ++++++++++++++++++++++++++++++++++++
>>  1 file changed, 36 insertions(+)
>>
>> diff --git a/rust/kernel/sync/atomic.rs b/rust/kernel/sync/atomic.rs
>> index 6d27898add42..d25627fa6557 100644
>> --- a/rust/kernel/sync/atomic.rs
>> +++ b/rust/kernel/sync/atomic.rs
>> @@ -848,3 +848,39 @@ pub unsafe fn cmpxchg<T: AtomicType, Ordering: orde=
ring::Ordering>(
>>      // per LKMM.
>>      unsafe { Atomic::from_ptr(ptr) }.cmpxchg(old, new, o)
>>  }
>> +
>> +/// Copy `len` bytes from `src` to `dst` using byte-wise atomic operati=
ons.
>> +///
>> +/// This is the concurrent-safe counterpart of `core::ptr::copy_nonover=
lapping()` (the equivalent
>> +/// of standard C's `memcpy()`). Because of the atomicity at byte level=
, when racing with another
>> +/// concurrent atomic access (or when a normal read races with an atomi=
c read), or with an external
>> +/// access (from DMA or userspace), the behavior of this function is de=
fined: the memory is copied
>> +/// at (at least) byte granularity.
>> +///
>> +/// Implementation note: this is currently implemented by the kernel's =
`memcpy()`, which is
>> +/// implemented in a way such that byte-wise atomic memory load/store i=
nstructions are used.
>> +///
>> +/// # Safety
>> +///
>> +/// Callers must ensure that:
>> +///
>> +/// - `src` is valid for atomic reads for `len` bytes for the duration =
of the call.
>> +/// - `dst` is valid for atomic writes for `len` bytes for the duration=
 of the call.
>> +/// - The memory regions `src .. src + len` and `dst .. dst + len` do n=
ot overlap.
>> +#[inline]
>> +pub unsafe fn memcpy(src: *const u8, dst: *mut u8, len: usize) {
>> +    // SAFETY: By the safety requirements of this function, the followi=
ng operation will not:
>> +    //  - Trap.
>> +    //  - Invalidate any reference invariants.
>> +    //  - Race with any operation by the Rust AM, as `bindings::memcpy`=
 is a byte-wise atomic
>> +    //    operation and all operations by the Rust AM to the involved m=
emory areas use byte-wise
>> +    //    atomic semantics.
>> +    //  - Copy between overlapping regions, which `memcpy()` does not s=
upport.
>> +    unsafe {
>> +        bindings::memcpy(
>> +            dst.cast::<kernel::ffi::c_void>(),
>> +            src.cast::<kernel::ffi::c_void>(),
>> +            len,
>> +        )
>> +    };
>
> It was previously believed that bindings::memcpy is not treated
> specially by LLVM, but it looks like that isn't the case (or if it
> used to be, I don't think it is anymore). Should we ask Rust about
> using the unstable volatile memcpy intrinsic instead?

I used to believe that this doesn't affect Rust, as Clang is involved in
lowering `memcpy` into `llvm.memcpy` intrinsics, and Rust just turns
`bindings::memcpy` into a `memcpy` itself (where copy_nonoverlapping would
generate llvm.memcpy).

However, it turns out that the SimplifyLibCalls pass can also make that
transformation, so clang is not the only thing making that transformation.
https://github.com/llvm/llvm-project/blob/main/llvm/lib/Transforms/Utils/Si=
mplifyLibCalls.cpp

So if we don't have volatile memcpy intrinsic, the best way is to ensure th=
at
all platforms have `_memcpy` and we call that instead.

Best,
Gary

