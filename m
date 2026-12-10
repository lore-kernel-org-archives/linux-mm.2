Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3A673606A325
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 04:46:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=a5GOfugJ
Received: by kanga.kvack.org (Postfix)
	id 4F7A46B06C7; Wed,  9 Dec 2026 23:46:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4CEB86B06C9; Wed,  9 Dec 2026 23:46:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3BD676B06CA; Wed,  9 Dec 2026 23:46:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A6B1C6B06C7
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:46:23 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 98A5640447
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:46:22 +0000 (UTC)
X-FDA: 85526837004.23.FEDCFBC
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010013.outbound.protection.outlook.com [52.101.85.13])
	by imf25.hostedemail.com (Postfix) with ESMTP id 9705AA000A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:46:19 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=a5GOfugJ;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf25.hostedemail.com: domain of xinmengs@nvidia.com designates 52.101.85.13 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796877979;
	b=PJS6TpDQHAey22T5XIRBZF/nJODrV6Xb8ltOKE/kju5xZemu2qznOJ6N1ShUO30Q7AoTqr
	d6fV9i+eFSXZagosPxSIpmlq06qXWZxnh/u75iNLoVHtebNSi6iD+cOKoGA9zBYuf2EDmz
	4kv6JKbMDEpAYePsxi8w1Wic++lGROY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796877979;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=etmJ9aYYSwPEMMeFBcHkXljzd+cMOvKgBNo7+mcZido=;
	b=eFuKQKbaH26Dtq5K+BRaBCoYQv053phZlSNyVM3mgWHZhf2ieoYrXsBxgpIyf658HBEqqh
	ro7I4hJrPSd7Pl8+zeLyUoXEi/oJx4UOZM/8U3CVrEE3doeSCZZCwnnMDFZH0VTBBjfFH4
	hLTggSiFiu8QD/JhUWDhljQYLATB4Yw=
ARC-Authentication-Results: i=2;
	imf25.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=a5GOfugJ;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf25.hostedemail.com: domain of xinmengs@nvidia.com designates 52.101.85.13 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xH0BWUDejb9bg0Zv+TI+E2UNyDX4iW0koW5wtO0Mfn563Fvs5oKanj8flqqbU9NRwJe+bMXo2ZQ4tG3Mz1G2sbPSQrfIdQo7VsZVk7XZYb2I0G9DeTTm/dnEqhXWBRSAikJ2IXhcNgA+g3G8/4ZXZz5fAxnzdsJvazbH3TZX84jPRZ8EjQYVsFd5Wu2ou2sQ3b/KQtFqmIKO1ci1GFQ8mUQz68ZlRnKZGSRRxwfvKx/mpGhxehr6l7iijm9Grh84jFyjPhI8GC4/xyqSSiYEOGlAHfBD0v2DsFDaQ+g/OGrkZqVGziecScDtN7SZOuMgt2s801sbyYqWkLZENHl3sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=etmJ9aYYSwPEMMeFBcHkXljzd+cMOvKgBNo7+mcZido=;
 b=pD7QNHB0eRjJoBdpiLSpflbFJqh+CLACjlCMHeaZKrxkx+iDYpLSfeCe5NI6gTt2woxF/7lX+6vx+FQLtmeDrUjJ7Mj6I3yUEd1vVIAQ+rAmH9Vs3H7yqVf/Wp7bAVcPWd56o/GL6RH28XDZccbEfNUuSZfkhjH/Z2BQH417PENfNXmk+j/W+BuN40cL2Z01TYoT6mz9VfQH4mVPK7M8zRcnvH997FlF5TE0KbVK/2qXaeYJMys0ho5ePt/R/yV3PY1qvW5M175AIqYNwqGQLigoQKOcEbFlvUw9CccN2ust0nZTj6HxxrZEA4NYwx8CNC+FgyLVc9NjgUJiZpORzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=etmJ9aYYSwPEMMeFBcHkXljzd+cMOvKgBNo7+mcZido=;
 b=a5GOfugJ9848uaAyy8j0UkwSpkqebOARDILO76gdd/p659RjSCh2jX+zWQGFwSLOFgQkndzFqTJ6pgVQkOHChW9hEBAOwFT4x/U+IYXUj66hsICzNX8B1eavxk2sQCb4ceUuUkGgzZHO/PL92SCJjE+b/Md8XpMSTNBTDFZI8icGoF8alrQiBG63kS6aWwd7EoPunPbwHOvUcLVqoJ1PvdbCB9TA22sYMy0iCq3T2UU46brd1sIWuNi27Z785wFwV7Ls630xob9I0HVR3gpKYbrdi9yHJmgqTS15lQeWerI+9Fh8cAwjStwBjTi6fGUCzDSmQH2jsDC8a7nyuIOENA==
Received: from CY5PR12MB6549.namprd12.prod.outlook.com (2603:10b6:930:43::6)
 by BY5PR12MB4322.namprd12.prod.outlook.com (2603:10b6:a03:20a::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 04:46:11 +0000
Received: from CY5PR12MB6549.namprd12.prod.outlook.com
 ([fe80::2cdd:a549:db13:202b]) by CY5PR12MB6549.namprd12.prod.outlook.com
 ([fe80::2cdd:a549:db13:202b%5]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 04:46:10 +0000
Message-ID: <7e386ba5-4d00-4d65-98b2-1feffdc5a2dd@nvidia.com>
Date: Wed, 9 Dec 2026 23:46:01 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 4/4] rust: vfio: add PCI variant driver abstractions
To: Gary Guo <gary@garyguo.net>, dakr@kernel.org, acourbot@nvidia.com,
 kvm@vger.kernel.org, rust-for-linux@vger.kernel.org,
 nova-gpu@lists.linux.dev, linux-pci@vger.kernel.org
Cc: alex@shazbot.org, jgg@nvidia.com, yishaih@nvidia.com,
 skolothumtho@nvidia.com, kevin.tian@intel.com, airlied@gmail.com,
 simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com,
 boqun.feng@gmail.com, bjorn3_gh@protonmail.com, lossin@kernel.org,
 a.hindborg@kernel.org, aliceryhl@google.com, tmgross@umich.edu,
 jhubbard@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com,
 smitra@nvidia.com, kjaju@nvidia.com, alkumar@nvidia.com, ankita@nvidia.com,
 aniketa@nvidia.com, kwankhede@nvidia.com, targupta@nvidia.com,
 linux-kernel@vger.kernel.org, zhiwang@kernel.org, zhiw@nvidia.com,
 boqun@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org,
 work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com,
 kwilczynski@kernel.org, dri-devel@lists.freedesktop.org, peter@colberg.org,
 "Liam R. Howlett" <liam@infradead.org>, linux-mm@kvack.org,
 Lorenzo Stoakes <ljs@kernel.org>
References: <20261204041727.4021092-1-xinmengs@nvidia.com>
 <20261204041727.4021092-5-xinmengs@nvidia.com>
 <DNEJSKBMT41Y.3VPGE58EAZW8L@garyguo.net>
Content-Language: en-US
From: Simon Song <xinmengs@nvidia.com>
In-Reply-To: <DNEJSKBMT41Y.3VPGE58EAZW8L@garyguo.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0167.namprd03.prod.outlook.com
 (2603:10b6:a03:338::22) To CY5PR12MB6549.namprd12.prod.outlook.com
 (2603:10b6:930:43::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PR12MB6549:EE_|BY5PR12MB4322:EE_
X-MS-Office365-Filtering-Correlation-Id: c8006efd-8b17-46ac-aaf7-08df567882f4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261022113327099003|261022105027099003|261009223027099003|261102130727099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|4143699003|56012099006|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	CL3VclnhnqFVFGQ7W9lZvrq0U5IwpQ9UNde1m8F3oUC00W+0Myl++8CuCrUQ7PtWilA7hzlM9iinCYNKBj1oJum0Q/04kf6iITN5G+FCC86Wt6nsuLxCzLM25QE7o80jXGbkwNmnyATXZpMqLXJBWnv1ep2fDdv0Yxn2tE1NdzuIdtJ9762l1sO163CPCwzkzlBI/rDajjqD+bi7Q5YkHwx7kZXaOWobFUdQ7F01EN8R9i6eLX8AjfbVWaQtahuSy2rPWTrqJhy9cazJTwxXHBnsPAc8eXY8QCMQnW2YNwbaOss22L74WSo+3I4Z7lUkM/fDqg+cz0zhwGPmcmwuZ/66A0sqfSNdLCDSanTrnOtkzoJY4nixBlMBQ0swGZMhj3hRd8aTznqvIsVjE4L1qXIaLDCOBk8IJwx4n3P2enZbJP5RJMNmWK0o5YFpss3Jl0byw0I8M4Gk63RUsopAyc1EfnNTj1rpmz9t00Wt0FpYlL4A3xKGfgPuoVSkPC3VD2Hx2LHcmyQG5U/HAzm5QZ4FAsTzBtvqwrkBEVqIIZ43+veGBEX0KJdCWeDgK93Ghwsl22QdQ5aS/DVeTRoHxI2Xp6EU9fgOKWcDpCcrRovHqait13tf2b8t4FNI4oVf6kK8YaghlVuePL5snkM7wQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6549.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022105027099003)(261009223027099003)(261102130727099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(4143699003)(56012099006)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NUxQT2ZCZUtmTDNTVGdRMkJVc2Nxd20yMkRnUWZJaVFzUFJzblFWK1FsOUJh?=
 =?utf-8?B?UUJmUGZpV2dUdjQyZnR4SEVoSUVJbmpkdlJGZ2gzUy8xSGV1aFVMdVBmTE1E?=
 =?utf-8?B?K25NK0JaSmFWZUVxYUNkL25NTks1WjFsM2U5OWlQR2o2SXFJdDJTTDFXMEpR?=
 =?utf-8?B?cXJNT0JCbUY5NENBSGlSNFRBODVLOVNUY1lEQlI0WkpNdXQ4ZjRsQ3F0ZkM3?=
 =?utf-8?B?QVNiMnlOVThidFBYaEZEUkpjVU1BSDFpWnU2VTRJdmphTVRLQmJMZTBHZnJ3?=
 =?utf-8?B?ZFJSemVZYkRQbGRPc3NPQml6b09EVTZTTlFWOHRtQWxwNjJTaHNjbDd2VW5k?=
 =?utf-8?B?K283dUdudGk5MFNYYUJaa0wzbkF3eXduZlQ4cTI1amdzS2VlQlhCTk00b0Vp?=
 =?utf-8?B?K295akN6NTdZWGZTbENhY0EwRWYyTXNJeWhDamsra2tGWFpjQU02YldlTjNJ?=
 =?utf-8?B?YmNDNGRMOGJ2WWpNS0ZSWGJ1Wk51QXFaTEhmSXViR0wzRmsybmkzMHh1eTZn?=
 =?utf-8?B?U05rVzZ4VnVTQXZQZWQ4THpEWDYyWFlzc0Ezblo3MHU4K2NmclRVWThIbzEr?=
 =?utf-8?B?RUVPZnFlRmh4WkxGT3pXRFJFTkQ1ZG9QMDVDekw2ZHVtNDVoZjMzSkRuNmxK?=
 =?utf-8?B?bDFMc0twc2krWVRMZjUyelZkdkZIbC84cUNidE9lR3drWjN6bFBwempSc05l?=
 =?utf-8?B?ank2UjkwNDJJNzk4ekJiYzFQeVFnSE42aFpkZUFTUGJXa0V2ay9BOVAvaEVD?=
 =?utf-8?B?d2VQbkszdkx3N0NodXJsK1M3eWJNR3A4a3JUdGxCNXczN3o3d1JrVVppdWlR?=
 =?utf-8?B?SFV4SDltblNZclE0Z2hubUZVWTgvRGNEMFRIanJBQnRHR2ZGS1BMTVpjNjk0?=
 =?utf-8?B?OHFMVzBaUG1nUnRsZGtxcDZBbzdRVFpLM1NoUEdsU0haWWVTT21NOE1XOVJK?=
 =?utf-8?B?WkF1Z2ttNkJQMjE5VVJJRXo3SlVmaS9Cc1NNRDJuODQ4NUVVMU4zTUVaU2hQ?=
 =?utf-8?B?UHlJVHRneVFUVzMvR0dNUFFhV090NEhITzZCaFhmNEtoSnJsU2NldzcrSDZo?=
 =?utf-8?B?TThTRmRNVTlFNm84RTVKeUpMdXEyUXNGL2h2UlI4M3NHMmtPZTdJa0dYVHpR?=
 =?utf-8?B?VjhDVFltLzNGN04rNUQzTVBLRFEzYlB2VmFCSzlDVU5tZ1NZK3RiK3lFckt5?=
 =?utf-8?B?KzQ1WGVCdGJIcW1VZHh5czZRbTRwc0hrUUZVQnJLaFlxNDBwNU1salJsT2hP?=
 =?utf-8?B?bGx4QlBVZ1M5MGNEYXpDN1pnd2lzaG9nb045b29EeWRyMWVzS2hTRGJnZWpV?=
 =?utf-8?B?aUFGTkUyK3U0RjRmYnh3ZjQzVnp4RTRBeXhqOXpIaXVjMFBMTVBJejdXclk1?=
 =?utf-8?B?Nm90Si9QMk55ME1uczhINk1hNGNMcWRkRXdGWVVBbGRzZ0l4Z3VOM2RlZ21P?=
 =?utf-8?B?Y3g1ajZhSm1pN1QvMW52ZTAya1N0V3F5cXp4THc2ZVpiaVkyR3NlV3RPbW1w?=
 =?utf-8?B?RnVHMGVxRktLOHpoZUJuS1BCdjNVNXFSa2RRejRzMHRsRHowMktDeCtwUVBz?=
 =?utf-8?B?dG5QdzRaOEo2dDlqYy9rVllXYkI0UGFnRXpqalB3UHZUUEcycWhHME9UdWNq?=
 =?utf-8?B?OXVlWitDWnFscUNmcVd4TE96Z3Z4VFovUDdBRmw5V2xqOEZvNVBoWkVQTTA3?=
 =?utf-8?B?K24zRm1lUGVkbTQ3ekMwMWlFN09ZWDlCdE5MR0QxaFFWOGFxS0Q4dVVQaFlG?=
 =?utf-8?B?bG05U0kxVGlHUEZYWHFWaUY1ZTBOWldkNTVFdlBFVWJvZjVrcGQ0cmN1cDRE?=
 =?utf-8?B?dDYzWUxHVjNZVFBhM1RZNlorWnR3bzVKZGI4dCs5bCtoWjRHdE1xT0ZpYlpK?=
 =?utf-8?B?bUZJaEZvOEM4M2lwNHg2S1c5K0xscFNWWGNuN0tDWHdsVHQyQ1RocnR0aXlV?=
 =?utf-8?B?OVAwSUZ0TG9kcFRBTTN2cGR6QWlKYUk3ZkVGMHJPVVNYWitNYnRpeUZEQ1BF?=
 =?utf-8?B?UTlrUCtxK2JGV2NEMzNkcWVuOUhZak5jSG1QTU5raW51VnVwYVdJb0s0QkJw?=
 =?utf-8?B?K09FZHJSM3I0OEYwMnJLR0syTzVGTlRoaW1kRHlSbGViQzZiNVl2dXdYWGc1?=
 =?utf-8?B?MFJlMlcrN1FWZWJMOC93cWRvcUx5MVU4eGp0OEoxVWlQdlU2K2F0MWNWRzVR?=
 =?utf-8?B?R3NDVG1Oc2V6NDlJSGpYaTROZ3A3eG1RV1pmWEdoSmptY2huMTBGRndUVC9o?=
 =?utf-8?B?ZW9wcm41VWRRekdrUGVDaFhIS0lqeHMyamM2RFFvMGdLbTRaVlo4Smh3Zkxo?=
 =?utf-8?B?Nk1aMzFHZGNoanIxbi83VWt5S0Q2UFpuOGovRzJSTWUrdUF0Z1ludz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c8006efd-8b17-46ac-aaf7-08df567882f4
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6549.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 04:46:10.7664
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: du5KHMMeKMJeVhYS3hBDXeBO/o4nWvNtLQp2x4HDjVKahCa/IJIRR58GlbpOvmP+k1mkH3coZ9dRFgPVcliVWg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4322
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 9705AA000A
X-Stat-Signature: ocm8yap3j4ghc5x4caiz434uo3tnsyjs
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796877979-35156
X-HE-Meta: U2FsdGVkX1+x05Ww1vvpKv49upiQ09TA8Z2PrX/cT5S6VOvec3tXt5rrV+V1DKPOR+EJm+pWJDPHW7lsSgiUDwSbNzT4mQwPR1UAe04+leoVZvE12+WFsHJxWuhLnGTF33WyKwSiNX79LD2le//IdKUBYQiUJc9gLiIBYR3ZdmqkxaJN5naaFHT03o26iANY1FE039QRuH+4PVZG6hVMNOifiEflM8TO58pVRHvXoQ4YMwFnMqpO9u+4MBqwLe6z1W5GNet50Oern2Pr81rgKUsDBySkGUmjB+ckzUTkQw2zxBFpwj7q2Tmi6w7NRBCbleJYvhppzoQ8eS6z7BYY7Aui3vfby22uQG4ZzoSlUenpXfmVH/whHFW4shpzGDqfo0jQHAeOD3vmqoU0HvMdRoi+12baivQguZKDDlrpFc623rVYZJu+WdeWdhTYjSO8cUthwEYg26uQ+HhX4iazNowo9OUye4VTHUCWBhF7bAwjc3cCLngJfGg2/b7oHEbC7tmhosHImChTiPuVb0XLT778vxXuziYsPIDHyoQiE4Vr7CzxM0uJf8b0c2SWZD1u7m3CYfX45BZQ/hxnIeEcFt0oGOZadjumk4/wx92Ck0gn51T9ThrauBddlUgJhyYlL7G5jSfdIfPqMA6CPusgokV0V7xF7c+ag5zv8C9ORmFR4VhzTmZPmyWRbfo3HOiQMfUGDG/09bpPVkkoQpaCTdaGnZwxeKDtGYLlLxyYCjRm9D3v74zJZMIsyuErejzGlx3Gdi+gLHtEBhZvoq5Ita2sRmJt0THVZPYoxdPsN6u5qIcRdILt8ErwOUMbwr/AQK7jvxwcj3uMQhXkKBUW7pS6FIIMNzegnt84xVyz9I0V3zOLMu57/p8nn8XdH1RnfXpWWFHvopaN6W8OSBpSb85iQy/CbBd3ZnqHB5eRRg5ot/WGcEuCFeBaZ9GThnetaDAk2r+vy7pQKnHSumk
 SlokYavO
 um48tFmHofdeY896NxRvkyKMANUWAqI4wRq4x40qBHWplZwVeNhi+k5pRS5cYTvvrDOMj4wpno60NWEC6Tl1Tmus7DSRjQu/WHW3l73M5iucTI2c7bqYVbJofvVZEUayF+2FfKIrnr6cUbw6fR1YbGoxoeci8GCY4kSIwiZnaWXFRIeYRedD6ZZUGQjSegPd1TRMWHjpDFpN+ooS2xwMyQw014+4b8NZlV69vbzFUFnWNPrNrTN66vvgx6WbbwNoWhY7AU4h6TZriR/ca4zHYRaon/RX9xkRkhvR9EacARO+yIeNC8icYzvsLqNhOjUuMCyoSC4bQ6E4EaF92rNtBpwcSAh5Lt+VJbejMXD7y4KoDq1GTf9d/qS1yoI+X+90K7dTfWF9/0FMp4SjcBgSWTYZfMOIngLp+F+jdpVPySUj3twth/Gc11JKaN/vtbeVXQlu5rYKQLAJFgOsklm8KAJXO/VIL8CAyMkn0SR7tVUjUv1yMA7jwqkG2P+ed/CRvtuJNYHXrKC1ayeiIfA5MGUBXKu2cmIyhfVu+s0vqpfRbb/hniu1IKz2wMXlLWg/OwDUyjd/pwBYt1Uovo2oUrnYtMh9PgGW7YZ0MEGIV8FtjR4YiTd8NeSIj3fCwefWWoGDcKxfoaS8lHOpDw82nuNeNCtqPCh8Ylyenyr2glMTrflL0hi2Gm7aNW9ps0pL7P+PHq5HUMVk6cPFYkXa0Om89PA310enkoo7uv/qdDKBPShWpxyYcsqUyKkKDxxse5RVm38RhoHmsM1KYhGdzd8b9waZStGoMd875AY2zEqtyh8hXoGZn/hhO4nqWIrPya7VswYvc7QZQOPmSvETjRGw5giMczQ9RuHgV
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/2026 8:51 AM, Gary Guo wrote:
> On Fri Dec 4, 2026 at 4:17 AM GMT, Simon Song wrote:
>> From: Danilo Krummrich <dakr@kernel.org>
>>
>> Add Rust abstractions for PCI drivers that extend vfio-pci-core with
>> device-specific operations.
>>
>> Provide Operations, Device and Registration with separate registration
>> and first-open/last-close data. Allow open data to borrow registration
>> data, undo PCI enablement if open fails, and drop open data before
>> closing the core device.
>>
>> Let a driver register its VFIO device with Registration::new(), for
>> example from its PCI probe callback, and unregister it by dropping the
>> Registration. Let drivers forward PCI reset and error callbacks through
>> the Registration. Let vfio-pci-core select its VGA arbitration
>> callbacks. Because runtime PM support follows in a separate patch
>> series, keep the device active while it is registered.
>>
>> Restrict core I/O helpers to their corresponding callback contexts. Add
>> region mapping helpers, and wire up VFIO core support for device
>> features, matching, IOMMUFD and PASID. Allow drivers to export physical
>> BARs as DMA buffers with per-region length limits.
>>
>> Add pci::ErsResult::from_raw() for the result of the VFIO PCI core's
>> error handler. Add pci::Device::driver_has_managed_dma() and
>> pci::Device::driver_has_sriov_configure(), so that Registration::new()
>> can check the driver bound to the device.
>>
>> Signed-off-by: Danilo Krummrich <dakr@kernel.org>
>> Signed-off-by: Zhi Wang <zhiw@nvidia.com>
>> Signed-off-by: Simon Song <xinmengs@nvidia.com>
>> ---
>>  rust/bindings/bindings_helper.h |   1 +
>>  rust/kernel/pci.rs              |  39 ++
>>  rust/kernel/vfio.rs             |  17 +-
>>  rust/kernel/vfio/pci.rs         | 880 ++++++++++++++++++++++++++++++++
>>  4 files changed, 933 insertions(+), 4 deletions(-)
>>  create mode 100644 rust/kernel/vfio/pci.rs
>>
>> [snip]
>>
>> +
>> +/// Build the `vfio_device_ops` vtable for a variant driver `T`.
>> +///
>> +/// The open callback and the implemented I/O callbacks dispatch to `T`; unimplemented I/O
>> +/// callbacks are not installed. Other installed callbacks use VFIO core functions or wrappers.
>> +macro_rules! build_ops {
>> +    ($T:ty) => {
>> +        bindings::vfio_device_ops {
>> +            #[allow(clippy::disallowed_methods)]
>> +            name: <$T>::NAME.as_ptr().cast_mut().cast(),
> 
> See Sashiko's finding.
> 
Will fix in v6: this now uses crate::str::as_char_ptr_in_const_context() remove #[allow(clippy::disallowed_methods)]

>> +            init: Some(bindings::vfio_pci_core_init_dev),
>> +            release: Some(bindings::vfio_pci_core_release_dev),
>> +            open_device: Some(open_device_cb::<$T>),
>> +            close_device: Some(close_device_cb::<$T>),
>> +            ioctl: if <$T>::HAS_IOCTL {
>> +                Some(ioctl_cb::<$T>)
>> +            } else {
>> +                None
>> +            },
>> +            read: if <$T>::HAS_READ {
>> +                Some(read_cb::<$T>)
>> +            } else {
>> +                None
>> +            },
>> +            write: if <$T>::HAS_WRITE {
>> +                Some(write_cb::<$T>)
>> +            } else {
>> +                None
>> +            },
>> +            mmap: if <$T>::HAS_MMAP {
>> +                Some(mmap_cb::<$T>)
>> +            } else {
>> +                None
>> +            },
>> +            request: Some(bindings::vfio_pci_core_request),
>> +            get_region_info_caps: if <$T>::HAS_GET_REGION_INFO {
>> +                Some(get_region_info_cb::<$T>)
>> +            } else {
>> +                None
>> +            },
>> +            match_: Some(bindings::vfio_pci_core_match),
>> +            match_token_uuid: Some(bindings::vfio_pci_core_match_token_uuid),
>> +            device_feature: Some(bindings::vfio_pci_core_ioctl_feature),
>> +            #[cfg(CONFIG_IOMMUFD)]
>> +            bind_iommufd: Some(bindings::vfio_iommufd_physical_bind),
>> +            #[cfg(not(CONFIG_IOMMUFD))]
>> +            bind_iommufd: None,
> 
> So in this case the bindgen generated type is not what we want. This is actually
> similar to the compat_ptr_ioctl case, maybe follow what Alice is doing there.
> 
Thanks, will follow Alice's implementation

>> +
>> +        // Registering `dev` allows runtime suspend of `pdev`. The VFIO PCI core expects the PCI
>> +        // driver's runtime PM callbacks to call into it, which these abstractions do not provide
>> +        // yet, so keep `pdev` runtime active while `dev` is registered.
>> +        // TODO: Replace this with the runtime PM handling of the PCI bus once it is available.
>> +        //
>> +        // SAFETY: `pdev` is a valid device. This is `pm_runtime_get_sync()`, which takes a usage
>> +        // reference even if it fails.
>> +        #[cfg(CONFIG_PM)]
>> +        let ret = unsafe {
>> +            bindings::__pm_runtime_resume(pdev.as_ref().as_raw(), bindings::RPM_GET_PUT as c_int)
>> +        };
>> +        #[cfg(not(CONFIG_PM))]
>> +        let ret = 0;
>> +
>> +        to_result(ret)
>> +            .and_then(|()| {
>> +                // SAFETY: `dev` is initialized, has published its registration data and has not
>> +                // been registered before. The caller holds the PCI device lock of its parent.
>> +                to_result(unsafe { bindings::vfio_pci_core_register_device(dev.as_raw()) })
>> +            })
>> +            .inspect_err(|_| {
>> +                // SAFETY: `pdev` is a valid device, and the usage reference taken above is
>> +                // dropped here. This is `pm_runtime_put()`.
>> +                #[cfg(CONFIG_PM)]
>> +                unsafe {
>> +                    bindings::__pm_runtime_idle(
>> +                        pdev.as_ref().as_raw(),
>> +                        (bindings::RPM_GET_PUT | bindings::RPM_ASYNC) as c_int,
>> +                    )
>> +                };
>> +            })?;
> 
> This logic here is difficult to follow. Maybe something like
> 
>     // Reference count taken even if fail
>     let pm_guard = ScopeGuard::new(|| unsafe { bindings::__pm_runtime_idle(...); } )
>     to_result(unsafe { bindings::__pm_runtime_resume(...)  })?;
> 
>     to_result(unsafe { bindings::vfio_pci_core_register_device(...) })?;
> 
>     pm_guard.dismiss();
> 
> The `CONFIG_PM` thing shouldn't be used, as this should be handled by the PM's
> glue when `!CONFIG_PM`. You can add corresponding bindgen helpers for these
> glues.
> 
> Best,
> Gary
>     
will fix in v6 using ScopeGuard




