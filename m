Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4594E606A339
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 13:51:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=p95SCCO9
Received: by kanga.kvack.org (Postfix)
	id 622016B05B9; Mon,  7 Dec 2026 08:51:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5F94C6B05BE; Mon,  7 Dec 2026 08:51:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4E8EC6B05C0; Mon,  7 Dec 2026 08:51:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 27ECE6B05B9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:51:22 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id AF431809A5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:51:21 +0000 (UTC)
X-FDA: 85517323962.27.24A191B
Received: from CWXP265CU008.outbound.protection.outlook.com (mail-ukwestazon11020105.outbound.protection.outlook.com [52.101.195.105])
	by imf17.hostedemail.com (Postfix) with ESMTP id B979A40010
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:51:18 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=garyguo.net header.s=selector1 header.b=p95SCCO9;
	spf=pass (imf17.hostedemail.com: domain of gary@garyguo.net designates 52.101.195.105 as permitted sender) smtp.mailfrom=gary@garyguo.net;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=none) header.from=garyguo.net
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796651479;
	b=32auXvDG2tDyiqPxisIfvGRMgSqe/xbmFLf//5I8Fo6Rq7MPajXFqNIZzWNP16nTvU4Vcw
	HpcLRSodpWhVK8W/9PRDMj8ondmykt3wcM5nr0ZAnKFio4UhVBEk3JrAzG/n08cr1eiwnm
	BZYdRpdZy/EQi87X6KhcVQW3FuFy0B0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796651479;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0tNmQ6/brzLw+jnNI/7UVw4eyiK/AsQQgApL9x19HjQ=;
	b=JD1sYYO3sFPlpPXTEXemM+xmlm0++VQLq9/mfGFIVrokibussqixeE6aw4PlpHjZA4D0w/
	LoDjWrFPlJkJNQDdtfMuQABJQCIVYfSUIJhQdSZkFitWm7YOD2qanLggrZTtIhQHUQdUPj
	+v5CQfsGGD2YVK7GF7WPW410uUAiYLQ=
ARC-Authentication-Results: i=2;
	imf17.hostedemail.com;
	dkim=pass header.d=garyguo.net header.s=selector1 header.b=p95SCCO9;
	spf=pass (imf17.hostedemail.com: domain of gary@garyguo.net designates 52.101.195.105 as permitted sender) smtp.mailfrom=gary@garyguo.net;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=none) header.from=garyguo.net
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Nso2nlM4HfLNaPjfQmUl+WccWyLjjQM0uxfdc+M+nlppm/aYOJk9OnYh24zYSXLcxmAGIW+XotevTidi7RHiyw69urPf6Jdsh2BnuaylSGLJA8dJPb23WVIP1e8PRZnnW6tS4ErC5EbHx/FQSR2MACM0RZ6hs6quw8evxOkadHYnIShtXFG5tvZIJcs5C+SEBqAyRYMGOTB0GAwrWtACk8sYPtLaUzBVIc8MW2sjKXVm04OTJSnh2/TM+gFrpz2jJKgMR98xnvxW+N15U0/V7YwDyv+kHnn76gdNRJzFYntXEq9PhHsvoZxQ87FolCWk6yHBJfJT9BML/q0rf2yzgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0tNmQ6/brzLw+jnNI/7UVw4eyiK/AsQQgApL9x19HjQ=;
 b=lSUbgQM62onFXaN9mSuySOuT7FeqIu0lGThRdDoGLNzcuRYMt1pPTZs6Bdl0QR1EO1BcN+ulheNXRN0xqYwBwUSOGr3j0lh89lpq10n9Uof7WjFyWiD1axafe1w/fT9R+u61AJl18mlu9HAsNYTI5qsplioQXrPv4DCRk86s6+zW57rDRjN4Zc+eersbrl43gmaLvtKEgUGj2Qd78SDdL3oi0DwMiH64BWhbIKWyRuDHTXOyS7GryJnNJXsab/zcaQYYWZYHTfFch7lmf/ifkC1aCz27ZaNZ6ce/L98ATQXqLb04s1IdcWXfgM+yv3QpjsEp2D6bJzQKL0572aUu/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0tNmQ6/brzLw+jnNI/7UVw4eyiK/AsQQgApL9x19HjQ=;
 b=p95SCCO9o5KN9AFZhoDaBlkBAfDA907O6od2lShbxli1rPA8aAeMnTtzmyCJ8ColAWJbuZgdX2xN/fNUm1KP+ySWKno26qXHS1vpQtJf1B+AUU0RejNqGt5zh/wwKLeqqYyE3tCjPUWQqA+Q9/2ftthJqPIsSNbRlU3mFWHnI64=
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO2P265MB5775.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:26f::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.6; Mon, 7 Dec 2026
 13:51:14 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 13:51:14 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 13:51:12 +0000
Message-Id: <DNEJSKBMT41Y.3VPGE58EAZW8L@garyguo.net>
To: "Simon Song" <xinmengs@nvidia.com>, <dakr@kernel.org>,
 <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>
Cc: <alex@shazbot.org>, <jgg@nvidia.com>, <yishaih@nvidia.com>,
 <skolothumtho@nvidia.com>, <kevin.tian@intel.com>, <airlied@gmail.com>,
 <simona@ffwll.ch>, <ojeda@kernel.org>, <alex.gaynor@gmail.com>,
 <boqun.feng@gmail.com>, <gary@garyguo.net>, <bjorn3_gh@protonmail.com>,
 <lossin@kernel.org>, <a.hindborg@kernel.org>, <aliceryhl@google.com>,
 <tmgross@umich.edu>, <jhubbard@nvidia.com>, <ecourtney@nvidia.com>,
 <cjia@nvidia.com>, <smitra@nvidia.com>, <kjaju@nvidia.com>,
 <alkumar@nvidia.com>, <ankita@nvidia.com>, <aniketa@nvidia.com>,
 <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
 <boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
 <work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
 <kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <peter@colberg.org>, "Liam R. Howlett" <liam@infradead.org>,
 <linux-mm@kvack.org>, "Lorenzo Stoakes" <ljs@kernel.org>
Subject: Re: [PATCH v5 4/4] rust: vfio: add PCI variant driver abstractions
From: "Gary Guo" <gary@garyguo.net>
X-Mailer: aerc 0.22.0
References: <20261204041727.4021092-1-xinmengs@nvidia.com>
 <20261204041727.4021092-5-xinmengs@nvidia.com>
In-Reply-To: <20261204041727.4021092-5-xinmengs@nvidia.com>
X-ClientProxiedBy: LO3P265CA0019.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:387::18) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO2P265MB5775:EE_
X-MS-Office365-Filtering-Correlation-Id: bd6ec745-97ee-4081-24a2-08df546928a3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|7416014|10070799003|376014|1800799024|22082099003|6133799003|18002099003|4143699003|261009223027099003|261022113327099003|56012099006|261021121427099003|5023799004|261021123027099003|261028144727099003|10067099003|261102123227099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261102130727099003;
X-Microsoft-Antispam-Message-Info:
	SPflHHqAcI2cyqKDm6m94PL82BJZ2xpw2k0ldXlhlj/v7KZURelDCH4xGxT+oiXhXHHNiStFE7j0ElCBuR3Y0K6t90UkVbz0II/UnFUXWARdB3LCIJRylLRLuXF8X5PK500RbvzBGopu383gLl4BgboBPfFG9PnS6ohRArMpEFLYfzxjo+KJ8iBij77i0WX1crvWNTZ8LT+6B3Mw8vtDZFrb5hxD1mOH80rMvBsrI9ze/xml6BNCN8jgT1vQ7FVdRm8Y9w1+fZj0CXv2/0rKidgsf6z1wz8Og5xRknO2Sf21uW+RZx9ND3Z3VMOtH+muM6+/eOlWqL0gSbUc6Yx55Oih76zzhyyDFhFwO5hVVw4qnvH8kCJVKs2HlfSzUYytEJpHQz/X3mRKmKboFWrtYuG+r+bPsBfT84SB5HRz1djOOH88SBNzuXLk57zQAhamSwGz1WngKkcyorVTzbWCbl2dlhn/4mG+JJK5ZnJIxH142rx/410zW+shRy88hwheb+uylx3tt3z3JHozdoMxwgoJA1M8FvoUrv8WptO90jxtL4E767NfWuU7Sf1FJvnp5DCAE2gbUYfMaEfp3YG7JPCcmEzI2SoUW57+/xgyPDWZRpUV105wGSEL3rx45YCAU7U5ahoPgv8uqg6Stew8gjw2NOLc2pxBKpsKhR5RaQE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(10070799003)(376014)(1800799024)(22082099003)(6133799003)(18002099003)(4143699003)(261009223027099003)(261022113327099003)(56012099006)(261021121427099003)(5023799004)(261021123027099003)(261028144727099003)(10067099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261102130727099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MEc4NlExUExpcFN1dHovbjkyRDdnVVJCOExsRDY1QWQ4T0oyV0NNaksySGJx?=
 =?utf-8?B?cmswK3FmTEZoSDRWUjRVSFJ4YmF5K2diazNQSkwyeS9rRGIwbjhpbXVrZ09I?=
 =?utf-8?B?R2pML1p6REIyQVlwT0hSYVZRWDM4ZFFKMDA3bVJDRWRkZWd0QkxtMlk5Z1dY?=
 =?utf-8?B?L2h0Wm5FbzRtN0s2TU5EREtYbkp0UUJEQmJ2MS9NWEJtdkRqS1YyN2FjUXdX?=
 =?utf-8?B?OWxXT0RRc0lqVWVYalhEL3dUejlOWDN3Zm9qZXZxNmQ1Mk9YNkx5ZEJ5Y25s?=
 =?utf-8?B?UTI2ajRlSURwMUNFYmhiNWRyWi92UFoyeWE5dnprZnZuQmRsc1l6ZFNPcWFL?=
 =?utf-8?B?VHRyek82UjR2Uk1vSG9qbXVTYW45d2FIWHh2NUdMQnhQbUFaY1lSc3BXNmgy?=
 =?utf-8?B?TSsxZWRiRXZPcDVmODNsVXl2aVV6dnB6azNyS3gwSkg4NXp2UnhZOXg5aGcw?=
 =?utf-8?B?S0paZy9xOVhzY0daVHBNTVZ1ZS9NdDdBR0Z2TXdUcUthdEYxNndHTXBqV0Iz?=
 =?utf-8?B?SEFEVm0zRGgwbUJFVmhzRWIyS3ZWSVpROFNBVWp2UkVMSmxwOGRQOXVLMGcv?=
 =?utf-8?B?NS93cjFNWVdvM1ZsaWNIQUNDS1duQkNhMTJXYjVxRkxqK1JNR2g2d3VpeVd3?=
 =?utf-8?B?c2EyNDNKVWt1dmtKaUlzenh4Rk5WSEt5Mkc4aDN2eUgyZU5tbkNFdFAwNHhj?=
 =?utf-8?B?eWR6Uyt3bVhYaE9haTFoOGZIY3hTZG5DZFBzT0JmRlR5Tnl3TzJ0MTdMbStt?=
 =?utf-8?B?UlkvSjJvNnBBMHc1RkZxcWNteVJDWTNwQ0hSOHRBdlhudWdNMTFOTVNsbzdK?=
 =?utf-8?B?QWl1Sk5FME1YWlprZE95b3Vzbytzbk5Wa0NFMVpuMkZVTkVicU5KaForMENE?=
 =?utf-8?B?RktNMmdDRnpKVVNVS0txcWZlb0YwdVZDVWoyS1k1R281N29Xbno5bzE1L3h2?=
 =?utf-8?B?MGFWNHB0UUhId1BKelQrZWpsNm9tNWd2S3BpdWFMU283YmFWdG5oR2tLVlVU?=
 =?utf-8?B?VkxaUzhpZXhLUTF6SXcrdFJDWVlaNlZFYXA2d05FdlkxRzMrRk1XbTBrVnRB?=
 =?utf-8?B?OXdoWWs2Vk1vTzRHQ2x1TjIwOUFmN0JLYzB4VlZGbXgwWUorNDEzNGVRRmJz?=
 =?utf-8?B?MEo3TnhBaXNwcVJuOXdRdVhLaUUza2JPR2o0MjZnbDFRUjlWVzVGekd0MU5y?=
 =?utf-8?B?ckRXSmFEM2gwUVJhNG9DMWI4WWNNbktaZDlvWkJGNzA3dlhOM29ON1k4VXgr?=
 =?utf-8?B?R2NXbmhxMVptWStYVkRwaUhWMXByb3JCUFQwYlBQVUEzZUNVc3dDUDV5RGhx?=
 =?utf-8?B?b1ZONXZPUExUdFVKalBBcTZ4bHIwcFpkelZna2tWUTJLMEhlK0N5TG1tbVVp?=
 =?utf-8?B?WVNyRTJPQkhEM2VOODBVV0JJaVF0RjVGMDJNbVAzZTQyMGNUS0p5UGhQd01n?=
 =?utf-8?B?cEVIMlVRVkdiaWFMZUo4V0w4R1dDdGtTVWszWGNEcnROUHhiK3VETDU0UWcw?=
 =?utf-8?B?RnZKd01hdUxYRHNXaW1lY3owNnI3T2dMeEg3QkRzbzVkOTFBY1JETlpsVHVr?=
 =?utf-8?B?aEFXRTZ1WEk0R1VXaUVKd1FxaFFqUGt3U212UTN4cW12d0ZRNTAxajB0Q0pr?=
 =?utf-8?B?Y0V2VSs1b1hPclJ4emkvSmF2dXF1WXFTeTNWWVdmOG5QaW9TUkd5RnR6MjNH?=
 =?utf-8?B?K0QrODFBOEQxWWNwVHQ3VENJSTZGM1VkY0o2OFBQSTJmd1EzZkhMU2JScStF?=
 =?utf-8?B?b2ora2hHV2J2azcxM2N2RFZWSWRoSWpveXRCb2lkMWNWZW1qT0tnYUlxNzBG?=
 =?utf-8?B?RU1YWjRQdlFKUmZQTUw1dTJaZlh1dHdwZFBSL1doZElEMGNOWVRNL2dweStS?=
 =?utf-8?B?cGxXWVc1L0Vsa2JLUTBhWWU3K2lvSkhsU0hPdWNpS040VDJ2Q1dYQnlIWTBZ?=
 =?utf-8?B?eWd1bi93SHRDbm8yYlpyNmdReElwOXc0c1RvUUlJaERPTDh0MXhaSzJNUlVW?=
 =?utf-8?B?ZDNGeGRZNk5UOWdreFo2VEtSY1QwQ1hscU5HNk4xaUx0NEZDNVh3djlYTWx5?=
 =?utf-8?B?QkNrd0hDVGRMZW9GSDM2djRYaDFCbERzV0hzZGhBOXpYK2ZqUG81T1JYYkJy?=
 =?utf-8?B?eDUyL0VZNFovUnFxWmhzNm9OQWQ1WnNqOTlPbEppQlV3MWw3emp4VEJGM0tU?=
 =?utf-8?B?cFdPSGRzYTBOUjdWRnYxdS9OQWR2MWFsZU5rMUJtRUI3aEhUTTNxNFRwdkMz?=
 =?utf-8?B?NjBQSzVvMWZoR2RiUkNaVFJwQitXeWh3ckIwcEN4MklvNTE3RzljUnJwQzhx?=
 =?utf-8?B?TW56TzJyRXc4NVJKd1UvcmtVak0rTWxNWXpBZ3NuOHpCakRwanRGQT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: bd6ec745-97ee-4081-24a2-08df546928a3
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:51:14.1511
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2vn72+Z5qlefqr+PAFgPvYKMtoa3GgD7Uw0hCbHLXOHUcjwyOTsFKVZR/SxuRt/V+Ufs/SgI9eUHtePXfZUg2w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO2P265MB5775
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: B979A40010
X-Stat-Signature: r3459hrqsdrkkj391qmbdgaoeqt6p5i8
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796651478-13345
X-HE-Meta: U2FsdGVkX1+J+F5iu/1VHSVTbPuqXzJjS6d2STNmab9GxPuCdtx0Le9kvSS8zAQHF8gK2rHnbbE96DdrrnqrbrfpfnTzJfOJ8CXug/UFtHTWMH7r/8htFVP1jy5RDdSAVbcc2/ud0nloSJoygy/wlCjlwXHkKPk/NkbJW3S8JqfPbTcvkIoBbEzxxUcXb7CNLVIZdhjlR8Iul2I1VaP5Bim0v9pnEJ7l6TVNZhQjRYfc1x3LSlyxsJq6T/+6Vd3jgN0FZbP62zr9sJJa8jC6+mZyD9HjVI842CDZGI8Ve6QAzl+e/o2NhONmQ870uLOjnNSMbISaPAv1Dw+Gz1Vz0z5Ml3BknpfxB5GKdZY/r7nG6+r4kKfz9yQ1kRdjgByyJW7cMeQmngJMMlntzvlzDZuYDtPoObOPpzbiG0Xj89QKV9jTrYOs45iEXm5Ng1PmGw8tYGVI10XFIRbrDM1VndsRckiou8Nxh7H2W1NfLNO8+0Ko93/s2emnNZrvsQjaP8zUoDrJJVgf1w7JNwr6fCaWSYCjxr6310qbQqjF/IEiwWHxld4DIp7L+3Duyxmzt+bHq0Lkwc4nxsfb8mOfHnwiYGJBEFxMn+CgPvl3PFhINnvhVUQI0UO9S3fom3ynVOpQzNhgVWQq5fZ2ffNNowqIqjwMdDUhj+AxTnX1x0fkE+XOzI0Avqw/jDgM0zuiyVyR58wIK8u4EHKnoaLRUJgL2asFoEfb0iYBwO33TR75ataALk6lpc+tBZeoPZoftqG7uBvFItk2shoOAd5vPAgq4RRgxG/L+waknCuMvczBKHu8On38ovvVkjrBUy2YA/brnIiYM8R0FKVe/7SMTJzA7d1s9t8JLXme3gP3AchdurgebL7LoUdPk8fcaD3vG0AZxos2rsMtaCQ7LYlGHBsqnV5d5kHosHaZNsSKgHSbUdEVZVVVjhp0hS/h/NRBwieOd35yHgCnueRu7c7
 1lzvq4gD
 CYNhaCmQu8nS/8Zsm8+lahOfGF9BpibvduSt+6HUogviMAFr3ZKBtUbYzw0XmIcSTpB6wItJzcOZSFVgoFpL+032QUS8tgVNhqGRKZZ+b4IcAFA8VX7re088Qy2nLk3vHey3Y/TrHQe8fCFmtUoffp/S6FIJ+Sj+o5IcMTpjO4lJq+k1PH0+JRrKgZ2uPvU9yNVOUgBt8n7TayUSU5ZANZ83nASBkbRXyFN9VycT0Qy2crf8kb5UW36BHxjPGzPSmueSYux/vyBww1Z6BEeamiGG+zzXqBTY4qKeodir+jrd1YSKW1C1RYQ8Hjee+FPxE/tmm3WlIonA0n9+AxPgQfqIsSxoCfL800bJYL5OmM2YZ3Ip6RgT/69HJqSGuF+wGNqqpxAo8psJWIvIjERFEecuXMrXpRXnhSUekbCf7uMwKKyeeKYtwDKLKe24S1+suPO4M8CrjViJlKBrEoDXoZCqrKf13tQlwcKLu5y5T0xOwMDQTvpdHNeEHNjiZ/8Fb6kZ7uW+SgkRy07hmVEw1u389fHBhJ1+Rx6T6XsJmsA9Ns1jbNa+MgbdMTIh2ZBfXkRFdaH54mpJ2tzaQaAvsHN8SQhYuBCOv4AuUdrD9pOVkGdCZWOQlylz4Yo3eHRnpCdJM11ehmjhQXMTFM09cZZwlcFCrHMlR/Pdmtb0Puki4sjSwOChqFm2zUGV7TeR36LTFW7BwwlarE1MYjEeQVcrpe+GBKogvKMkibfNFFTt9GDTqKCEYY5nt7ioyYaqlWN6EJdXGlDrCgfKLxiXrWOzlFfxvbvvCY+HfyPN/raURU1wdZbfAwQ0Isg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 4, 2026 at 4:17 AM GMT, Simon Song wrote:
> From: Danilo Krummrich <dakr@kernel.org>
>
> Add Rust abstractions for PCI drivers that extend vfio-pci-core with
> device-specific operations.
>
> Provide Operations, Device and Registration with separate registration
> and first-open/last-close data. Allow open data to borrow registration
> data, undo PCI enablement if open fails, and drop open data before
> closing the core device.
>
> Let a driver register its VFIO device with Registration::new(), for
> example from its PCI probe callback, and unregister it by dropping the
> Registration. Let drivers forward PCI reset and error callbacks through
> the Registration. Let vfio-pci-core select its VGA arbitration
> callbacks. Because runtime PM support follows in a separate patch
> series, keep the device active while it is registered.
>
> Restrict core I/O helpers to their corresponding callback contexts. Add
> region mapping helpers, and wire up VFIO core support for device
> features, matching, IOMMUFD and PASID. Allow drivers to export physical
> BARs as DMA buffers with per-region length limits.
>
> Add pci::ErsResult::from_raw() for the result of the VFIO PCI core's
> error handler. Add pci::Device::driver_has_managed_dma() and
> pci::Device::driver_has_sriov_configure(), so that Registration::new()
> can check the driver bound to the device.
>
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>
> Signed-off-by: Zhi Wang <zhiw@nvidia.com>
> Signed-off-by: Simon Song <xinmengs@nvidia.com>
> ---
>  rust/bindings/bindings_helper.h |   1 +
>  rust/kernel/pci.rs              |  39 ++
>  rust/kernel/vfio.rs             |  17 +-
>  rust/kernel/vfio/pci.rs         | 880 ++++++++++++++++++++++++++++++++
>  4 files changed, 933 insertions(+), 4 deletions(-)
>  create mode 100644 rust/kernel/vfio/pci.rs
>
> [snip]
>
> +
> +/// Build the `vfio_device_ops` vtable for a variant driver `T`.
> +///
> +/// The open callback and the implemented I/O callbacks dispatch to `T`;=
 unimplemented I/O
> +/// callbacks are not installed. Other installed callbacks use VFIO core=
 functions or wrappers.
> +macro_rules! build_ops {
> +    ($T:ty) =3D> {
> +        bindings::vfio_device_ops {
> +            #[allow(clippy::disallowed_methods)]
> +            name: <$T>::NAME.as_ptr().cast_mut().cast(),

See Sashiko's finding.

> +            init: Some(bindings::vfio_pci_core_init_dev),
> +            release: Some(bindings::vfio_pci_core_release_dev),
> +            open_device: Some(open_device_cb::<$T>),
> +            close_device: Some(close_device_cb::<$T>),
> +            ioctl: if <$T>::HAS_IOCTL {
> +                Some(ioctl_cb::<$T>)
> +            } else {
> +                None
> +            },
> +            read: if <$T>::HAS_READ {
> +                Some(read_cb::<$T>)
> +            } else {
> +                None
> +            },
> +            write: if <$T>::HAS_WRITE {
> +                Some(write_cb::<$T>)
> +            } else {
> +                None
> +            },
> +            mmap: if <$T>::HAS_MMAP {
> +                Some(mmap_cb::<$T>)
> +            } else {
> +                None
> +            },
> +            request: Some(bindings::vfio_pci_core_request),
> +            get_region_info_caps: if <$T>::HAS_GET_REGION_INFO {
> +                Some(get_region_info_cb::<$T>)
> +            } else {
> +                None
> +            },
> +            match_: Some(bindings::vfio_pci_core_match),
> +            match_token_uuid: Some(bindings::vfio_pci_core_match_token_u=
uid),
> +            device_feature: Some(bindings::vfio_pci_core_ioctl_feature),
> +            #[cfg(CONFIG_IOMMUFD)]
> +            bind_iommufd: Some(bindings::vfio_iommufd_physical_bind),
> +            #[cfg(not(CONFIG_IOMMUFD))]
> +            bind_iommufd: None,

So in this case the bindgen generated type is not what we want. This is act=
ually
similar to the compat_ptr_ioctl case, maybe follow what Alice is doing ther=
e.

> +            #[cfg(CONFIG_IOMMUFD)]
> +            unbind_iommufd: Some(bindings::vfio_iommufd_physical_unbind)=
,
> +            #[cfg(not(CONFIG_IOMMUFD))]
> +            unbind_iommufd: None,
> +            #[cfg(CONFIG_IOMMUFD)]
> +            attach_ioas: Some(bindings::vfio_iommufd_physical_attach_ioa=
s),
> +            #[cfg(not(CONFIG_IOMMUFD))]
> +            attach_ioas: None,
> +            #[cfg(CONFIG_IOMMUFD)]
> +            detach_ioas: Some(bindings::vfio_iommufd_physical_detach_ioa=
s),
> +            #[cfg(not(CONFIG_IOMMUFD))]
> +            detach_ioas: None,
> +            #[cfg(CONFIG_IOMMUFD)]
> +            pasid_attach_ioas: Some(bindings::vfio_iommufd_physical_pasi=
d_attach_ioas),
> +            #[cfg(not(CONFIG_IOMMUFD))]
> +            pasid_attach_ioas: None,
> +            #[cfg(CONFIG_IOMMUFD)]
> +            pasid_detach_ioas: Some(bindings::vfio_iommufd_physical_pasi=
d_detach_ioas),
> +            #[cfg(not(CONFIG_IOMMUFD))]
> +            pasid_detach_ioas: None,
> +            dma_unmap: None,
> +        }
> +    };
> +}
> +
> +/// The registration of a VFIO PCI variant device.
> +///
> +/// Owns both the VFIO device reference and the registration data, tying
> +/// resource lifetimes to the PCI binding scope `'a`. The device is regi=
stered
> +/// on construction and unregistered when the `Registration` is dropped.
> +pub struct Registration<'a, T: Operations> {
> +    dev: ARef<Device<T>>,
> +    reg_data: Pin<KBox<T::RegistrationData<'a>>>,
> +}
> +
> +impl<T: Operations> Device<T> {
> +    const OPS: bindings::vfio_device_ops =3D build_ops!(T);
> +
> +    const PCI_OPS: bindings::vfio_pci_device_ops =3D bindings::vfio_pci_=
device_ops {
> +        #[cfg(CONFIG_VFIO_PCI_DMABUF)]
> +        get_dmabuf_phys: if T::HAS_DMABUF_LEN {
> +            Some(get_dmabuf_phys_cb::<T>)
> +        } else {
> +            None
> +        },
> +        #[cfg(not(CONFIG_VFIO_PCI_DMABUF))]
> +        get_dmabuf_phys: None,
> +    };
> +}
> +
> +impl<'a, T: Operations> Registration<'a, T> {
> +    /// Allocate a VFIO PCI device for `pdev` and register it with its c=
allback data.
> +    ///
> +    /// Returns [`EINVAL`] if the PCI driver bound to `pdev` does not ma=
nage DMA ownership, or if
> +    /// it provides an SR-IOV configuration callback, which this abstrac=
tion does not support.
> +    ///
> +    /// # Safety
> +    ///
> +    /// The returned `Registration` must be stored in the bus device pri=
vate data of the driver
> +    /// bound to `pdev`, and must not be leaked: it has to be dropped wh=
ile that driver is being
> +    /// unbound from `pdev`, or when its probe fails.
> +    pub unsafe fn new(
> +        pdev: &'a pci::Device<device::Core<'_>>,
> +        reg_data: impl PinInit<T::RegistrationData<'a>, Error>,
> +    ) -> Result<Self> {
> +        if !pdev.driver_has_managed_dma() || pdev.driver_has_sriov_confi=
gure() {
> +            return Err(EINVAL);
> +        }
> +
> +        let dev =3D Device::<T>::new(pdev)?;
> +
> +        let reg_data: Pin<KBox<T::RegistrationData<'a>>> =3D KBox::pin_i=
nit(reg_data, GFP_KERNEL)?;

Eh, why does this need to be boxed? Actually, why do we need to allocate
separately at all? Couldn't `Device` just hold the registration data by its=
elf
instead of having to hold a pointer?

> +        let ptr =3D NonNull::from(Pin::get_ref(reg_data.as_ref()));
> +
> +        // SAFETY: `dev` was allocated above and has not been registered=
, so nothing else can
> +        // access it and no data has been published for it. The returned=
 `Registration` keeps
> +        // the pinned data alive until it has unregistered `dev`; if reg=
istration fails below,
> +        // `dev` is released unregistered and never accesses the data.
> +        unsafe { dev.publish_registration_data(ptr) };

This whole publishing step shouldn't be needed if Device is allocated toget=
her
with registration?

> +
> +        // Registering `dev` allows runtime suspend of `pdev`. The VFIO =
PCI core expects the PCI
> +        // driver's runtime PM callbacks to call into it, which these ab=
stractions do not provide
> +        // yet, so keep `pdev` runtime active while `dev` is registered.
> +        // TODO: Replace this with the runtime PM handling of the PCI bu=
s once it is available.
> +        //
> +        // SAFETY: `pdev` is a valid device. This is `pm_runtime_get_syn=
c()`, which takes a usage
> +        // reference even if it fails.
> +        #[cfg(CONFIG_PM)]
> +        let ret =3D unsafe {
> +            bindings::__pm_runtime_resume(pdev.as_ref().as_raw(), bindin=
gs::RPM_GET_PUT as c_int)
> +        };
> +        #[cfg(not(CONFIG_PM))]
> +        let ret =3D 0;
> +
> +        to_result(ret)
> +            .and_then(|()| {
> +                // SAFETY: `dev` is initialized, has published its regis=
tration data and has not
> +                // been registered before. The caller holds the PCI devi=
ce lock of its parent.
> +                to_result(unsafe { bindings::vfio_pci_core_register_devi=
ce(dev.as_raw()) })
> +            })
> +            .inspect_err(|_| {
> +                // SAFETY: `pdev` is a valid device, and the usage refer=
ence taken above is
> +                // dropped here. This is `pm_runtime_put()`.
> +                #[cfg(CONFIG_PM)]
> +                unsafe {
> +                    bindings::__pm_runtime_idle(
> +                        pdev.as_ref().as_raw(),
> +                        (bindings::RPM_GET_PUT | bindings::RPM_ASYNC) as=
 c_int,
> +                    )
> +                };
> +            })?;

This logic here is difficult to follow. Maybe something like

    // Reference count taken even if fail
    let pm_guard =3D ScopeGuard::new(|| unsafe { bindings::__pm_runtime_idl=
e(...); } )
    to_result(unsafe { bindings::__pm_runtime_resume(...)  })?;

    to_result(unsafe { bindings::vfio_pci_core_register_device(...) })?;

    pm_guard.dismiss();

The `CONFIG_PM` thing shouldn't be used, as this should be handled by the P=
M's
glue when `!CONFIG_PM`. You can add corresponding bindgen helpers for these
glues.

Best,
Gary
   =20
> +
> +        Ok(Self { dev, reg_data })
> +    }
> +
> +    /// Prepare the variant driver's state for a PCI reset.
> +    pub fn reset_prepare(&self) {
> +        T::reset_prepare(&self.reg_data);
> +    }
> +
> +    /// Complete the variant driver's state update after a PCI reset.
> +    pub fn reset_done(&self) -> Result {
> +        T::reset_done(&self.reg_data)
> +    }
> +
> +    /// Signal the VFIO error interrupt and return the PCI recovery resu=
lt.
> +    pub fn error_detected(&self) -> pci::ErsResult {
> +        // SAFETY: This owner keeps the initialized VFIO core device ali=
ve.
> +        let result =3D unsafe { bindings::vfio_pci_core_aer_err_detected=
(self.dev.as_raw()) };
> +        // The VFIO PCI core only returns results `pci::ErsResult` repre=
sents.
> +        pci::ErsResult::from_raw(result).unwrap_or(pci::ErsResult::None)
> +    }
> +}
> +
> +impl<T: Operations> Drop for Registration<'_, T> {
> +    fn drop(&mut self) {
> +        // SAFETY: `new()` registered the device. By its safety requirem=
ents, this runs with the
> +        // PCI device lock held, either from the PCI remove callback or =
while probe fails.
> +        // Unregistration drains the VFIO callbacks, the only users of t=
he registration data
> +        // besides this owner, before the data is released.
> +        unsafe { bindings::vfio_pci_core_unregister_device(self.dev.as_r=
aw()) };
> +
> +        // SAFETY: `new()` took the usage reference dropped here on the =
parent device of `dev`.
> +        // By the safety requirements of `new()`, that device is still b=
ound, so the pointer is
> +        // valid. This is `pm_runtime_put()`.
> +        #[cfg(CONFIG_PM)]
> +        unsafe {
> +            bindings::__pm_runtime_idle(
> +                (*self.dev.as_raw_vfio()).dev,
> +                (bindings::RPM_GET_PUT | bindings::RPM_ASYNC) as c_int,
> +            )
> +        };
> +    }
> +}



