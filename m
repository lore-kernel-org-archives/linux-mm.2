Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E9C98606A336
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 21:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=s+/b7eEg
Received: by kanga.kvack.org (Postfix)
	id 00AE96B063B; Thu, 17 Dec 2026 16:13:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F23706B063C; Thu, 17 Dec 2026 16:13:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E12006B064B; Thu, 17 Dec 2026 16:13:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BC18F6B063B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:13:00 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C033B1A0485
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:12:59 +0000 (UTC)
X-FDA: 85554724878.30.30B5BDF
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013019.outbound.protection.outlook.com [40.93.201.19])
	by imf20.hostedemail.com (Postfix) with ESMTP id DA3791C0015
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:12:56 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="s+/b7eEg";
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf20.hostedemail.com: domain of jhubbard@nvidia.com designates 40.93.201.19 as permitted sender) smtp.mailfrom=jhubbard@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797541977;
	b=79bCGU8dU9aY6nctn5DyaNSykmaLF512Qv/vz9Yj3CsZXMHDBUgxpowr86V3q8x+8HM6lp
	RywakwWWJy9JBISkPoKDADu23dYBC/943vJlXwABo0S4pMmaVFgpQ4/oBtvezkfWW1lsKG
	wksRWo+ZTpGZ3WBRyDNm0VOfC2/DUWU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797541977;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VPiW/uEgTgV39XA6/yEEIaEPbF2gHYAFvsPWmCmgdKs=;
	b=r8E+I6yPBPiK73yVM81AIx76vlsbfKRBgEWhJ3RwjxwnIYUCQUAF2x6yD39/cXOJxXzkdv
	abAQ58p1vJRBujm70crDydeBBHf+ZrX8f0MPMRLURqnByODbkfiWwSF25BvJJLBAwOStSO
	KuoYXEP1mVEQabXsaOhEEfg0UUWCmzo=
ARC-Authentication-Results: i=2;
	imf20.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="s+/b7eEg";
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf20.hostedemail.com: domain of jhubbard@nvidia.com designates 40.93.201.19 as permitted sender) smtp.mailfrom=jhubbard@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PGAh1l50nIQT24deVl9zno7Ik1TYHhgxPa7ZJFzgzKvOz2S1QLATWP3WWCAJOpDFRidI4YlK40kyM+SSznChGA3g9tdRdySEfxDjzXOt9hzzk5H755VUQAdRbLV2Fz27jmqdB4+oUzoa8mMVD6hj0wvXA1c8DRqlI5cS3It85oiRqbPkdWjCgq8E7wGmOYOOUih656cZvMeVGbdUg8E/SSJLN43YHY4F/DHTLyvsakkbNZSs/1HVFxksuODFwiCnsc23sZh+D43Fan50u1QIWnEPhs1SaTWZXNhi9X0TklIES0C36zUccg40McbAJOvfrcjC77a72DLLDG4XrYE9tA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VPiW/uEgTgV39XA6/yEEIaEPbF2gHYAFvsPWmCmgdKs=;
 b=tVT0wLmT0ymCbILFLopVjSNseP0aVuarugMnnTkNrdOyNp/ZNgI8bIdLhn9TklaXzmdn5tPKvt/ieavzm2donMdKwWLmR/3eG1n4LTp86wjz1K9TRbfAH8mOcG2CH1IldOPLmcdBVGHPPXk7ZHlnS0adxJDnNBRlWO2mpuW701PNabZYcQxDp6YTmABGwnKpIY6e3rfuPePh5pNGly7Ya1uycBcPuMs2g+9GVlAlznxMOFD7Q4BxaZrekrLy3zz7Ja6jcBMrN9Pi1SyX/5U3mlF0zq2DLT6DGwruu6G8+/vk4pkK8KhBKvl/H32RUqd+2Hdkxaav4bz6NHf2Cidvwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VPiW/uEgTgV39XA6/yEEIaEPbF2gHYAFvsPWmCmgdKs=;
 b=s+/b7eEgO4SukBGsH+mkdRcufX6mVm35gjO/aMuIOjvNHf28ttGGkmWknNx/J4X+366TmxVmGG5CXUAFH7OdmJMdDIiiyjZgsj5Vgy/wIdLycZ/75W6dTYnhgZD25rFdkfnPJOHgjyocNYkXT4yywf0Q5Rulkvlr9XSqIjssYKvFIu5LuUaWQ1YtdxFwNGS7DYecUba+J8qGTyi2ZqLccfIGDQQx/KlqClalGXgXaByAQdZg2dUV5AT/Oryz8hU7ZEROBslB+zVkudyGMeBch8kH2oWo+iR2wqE1ixJp6qyuU521iyVhelywBq3+ZLnq0R2Ww52+sl5SXkCNg5yLgg==
Received: from SA1PR12MB5614.namprd12.prod.outlook.com (2603:10b6:806:228::7)
 by CY8PR12MB7681.namprd12.prod.outlook.com (2603:10b6:930:84::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 21:12:52 +0000
Received: from SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6]) by SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6%6]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 21:12:52 +0000
Message-ID: <4966fc38-c9f5-4d82-a3b4-f5550af37de4@nvidia.com>
Date: Thu, 17 Dec 2026 13:12:50 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/5] mm: gup: make mmap_lock acquisition in
 __mm_populate() killable
To: Yeoreum Yun <yeoreum.yun@arm.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Peter Xu <peterx@redhat.com>,
 linux-mm@kvack.org, Jan Kara <jack@suse.cz>,
 Josef Bacik <josef@toxicpanda.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>,
 David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Harrison Crosse <harrison@crosse.dev>,
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
References: <20261217-infinite_mm_populate-v3-0-240e400d76e4@arm.com>
 <20261217-infinite_mm_populate-v3-3-240e400d76e4@arm.com>
 <02854069-e927-4bdd-a379-488657530d43@nvidia.com>
 <ayROfrE0uAdSbhLO@e129823.arm.com>
Content-Language: en-US
From: John Hubbard <jhubbard@nvidia.com>
In-Reply-To: <ayROfrE0uAdSbhLO@e129823.arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ2P220CA0004.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:5da::11) To SA1PR12MB5614.namprd12.prod.outlook.com
 (2603:10b6:806:228::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB5614:EE_|CY8PR12MB7681:EE_
X-MS-Office365-Filtering-Correlation-Id: 802d4108-9b8c-449d-d4eb-08df5c82831f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|18002099003|22082099003|261028144727099003|10067099003|261022075727099003|261021123027099003|261022105027099003|261009223027099003|261026140227099003|261021121427099003|261102123227099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	3KXE7IEELbPnCxwyR39mLulWxau5T0ihgZxPf6zsI6COg00I3YSVy434YZszqlfEWrCxtVonUPVgWl0eqRoaC2X4VR9VhhrqdCnFciddEJnyFRmRutv6TT1gjg60X846yIKtJ3lRid2v8V5sFdvISxSAmW0ty73qOH4huQI0K6tGz9uaA3NXviyv6YqXSkQlbcfnnuHK5y4LpBHluL+spN19zoS0Oteb5eZYQhjCe00+0wFOCAc2rYrhlFHVAHH7otEmnRAFNUvkSxR9fMMCcAhUDRsX8n5e8d2tQwOF3wGyE6QbL+Il5TjnUtu9u9LJLQQbqMwCSoiHdkpzlEcibscW4zhaxuSyL00TeLcB9H0CjehNu8BZrUCjUKV1eSTcgmaD5/TYFEO5uNhG9H5gyYV0yD3FsUTS2Si6Fi39mv1SKbEz4UvLk7cKMg9Elpta+HZte+bgR3uHhTnraPaW15c+wXgA4hKw9dqoMoBFP5uTe5fCO2Mqz0kQUSBZLurTWGA7QPvmHTN54Sy3mzMcRgCCIXvduPD/b39bOSbJ0Y0UkGlDR27v+89efhrvk8iDTTaY7KNEfauHEfmJE4u8oEOZg7Ju4rQqhEHc5ltBPJZzlv6rfoE/jbwO45FJSY6SGXQHc0GqkIMthb7l2T9XwnmjKM3ESBWn7fmx6Ng8WcU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB5614.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(261028144727099003)(10067099003)(261022075727099003)(261021123027099003)(261022105027099003)(261009223027099003)(261026140227099003)(261021121427099003)(261102123227099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?M2R3RTRwTkgya3NGdkNyOVNTdytkaVd3WmJHeWxndGdHWThya2pjZkxRbjNU?=
 =?utf-8?B?dHd3ckVHcXNhSnRSMkVjZ2FhZm9GelQxQS9SZWtjR2FzYnF2MlFzc09RNnJK?=
 =?utf-8?B?RGV0ZlVnUlR1WjRXZmsyYXM0WnVRdWNzUER5SzJYRzYzN0dnVFlDR3ZQOWlz?=
 =?utf-8?B?SHZtbE5oK21aY1lEaXlzeEsrdzF0VHhRRGJ2ZVc0YXg5NDlFb1FNY3BUaTl0?=
 =?utf-8?B?alhWRlY1VE1lU012V3Axbi9DQ1J1S3c2S3JZTld0dmM1T3hIa1JGTzNFbFBU?=
 =?utf-8?B?RHhJWU9iQjJYbCtZbjBuZFNpSmNrblAxYmx6UDNNbWhwbUpYeXpZWkcyYWkv?=
 =?utf-8?B?azcwVjZnZlVBUWJ2elVhV2lQdDBvL2ttL01tTUcrV2VpWVNCWHBZcXVORGl2?=
 =?utf-8?B?T1FDTThHbDIvNTNjM1ltakdORUQ2S25KbVNNcUlHNGtFbnQ4eGIzVHp5am1n?=
 =?utf-8?B?Ti9ZMERNQ2tUTFlIWjVFSzRBNldXNmZzamNnOG9QYWZqMUVVb2JYblpzREJo?=
 =?utf-8?B?VVRrMjRTanlUQWJvR2lYUk9vN3ZhU3B2eXRqZFlTZVg4WUtGUUc0b2plczJ2?=
 =?utf-8?B?TDF5SndyUEFTeFI4eHB2UGRpOUV2QWhmYTA2RElvZkdtem9KMlI0U1B2WTk2?=
 =?utf-8?B?WEl4U1o4cFZoL0NsVVVnWTM3bGpKZDdzS0hWcWxhZnh4VXdqTlVuWXNyR0Ry?=
 =?utf-8?B?anQzRXp1R3hza1B4aTNrSTBIU3lhOGdOUjgrcGhWWG9WaGxoTlFRWEo0RE02?=
 =?utf-8?B?SVVTSEVtVmRhU01Jdm5vNk0vMldDS1pJR3R6bFM5VWp6K0wwRHUxRUFoQk1R?=
 =?utf-8?B?UTRFU0s2OTYzVENqTE51bjBuZ3g3Z0x4Y0pYODM1Q1k5VjgrcmFad0M2bDJv?=
 =?utf-8?B?L0Nzb1V3NWsyMjdRNzhGR0RicXIyK2lZVnVUNEZyUk1oSWpkMkJlYkNKYTkv?=
 =?utf-8?B?cE1qYmJ6U2hWQjBSL0tlUy8zSUFMZXV1bmJ3alNWUGE5UXZhUTFWaFk4MWxx?=
 =?utf-8?B?aVJjckFiM2NRSEdERDRCRjdwUnViQjc4NkhSd0ZrM1dMKzZ4ak1taStVZ1J3?=
 =?utf-8?B?M08yY1NkZkNZb2NzMU9Ld1BrT0xoTUw3Vi8rNWI5THBiUjVzVkN4WWFyRDVI?=
 =?utf-8?B?eE9CK0hBVE95dXZxQnpwSjZ1Mmp4UDdIaWZkbkc5Ly9CclQxYnlnMjhwZkpn?=
 =?utf-8?B?TU5vdEJFNVViM1B6dWR6bERGa2daSWtKZDhKTnlYWitwQ1FERVdSNnpiZ2pN?=
 =?utf-8?B?b3MvY082bDQ0VHJlVVdyY2RzYy9sNFF5WTg2SVJsaTB1MDVoSHBnNUN2UXpx?=
 =?utf-8?B?NGpPU0dGY2hNdndZclZpTFZqVmdwdWJVbEFkYmxnTHRLcm5kQzBhZEJJdDJX?=
 =?utf-8?B?Y092ZUkwbFdzZ2poMTdHOTB1UDhGbktNTndKSDF5TGZzNUI5YzNvM2xmaCsy?=
 =?utf-8?B?VUhOQnkvdW5oSFZCYVg5b2RuZU9pSm55UEFBR1lsemxPNElzdnZqeXB4ZlNI?=
 =?utf-8?B?ZDdaVDNDeWp6bzBhNHpwb3RLbVp6c0VqSER1c05FdnFrMFd5VSt0RUJibEw3?=
 =?utf-8?B?ZG8zcjdDNnVsdkpSMHRsVDFQd1Q5YXZvOHJwYjZaMCt1SHpUTDFJRVhidFRT?=
 =?utf-8?B?N2VrVlNOY3pRUzRmczJxWC9CNzRrZnVpVTJwU3FxRmlnTzIzUFJLUENwSElC?=
 =?utf-8?B?QmV2MXMyeHdyN2dmWlljTGhZUlg4aGNrL05OTVZzdUZpOTZVZFQvUEVKOWlT?=
 =?utf-8?B?Y3cvWU5yMW03K2gvQk9ENjlsVmpuUGErYjV1QUM2YTN2UHdTWlREMmE4TUNL?=
 =?utf-8?B?dXJoNitYcFJuSmVsZENnSkFxVVFpMUpBdXhKOEpmOTBMZWx5NXVsNiszU3Js?=
 =?utf-8?B?MEN0L2FKRXJUMjlpR2tGRjMwMFo5bjlEYWxxNGVreEFMUE4zWVQyMzgyS0pB?=
 =?utf-8?B?dzIxb2RQb2M1blROUjFLYmJpVzdQQ09ZbkpScHZRbFpQWkM0TGhZQnM1amUy?=
 =?utf-8?B?YWRkUkxNTTFvTlZZUXZGQ2JxREZ4UWZVcGRHWUlhN2VuVkI0YndqMFR5WHBs?=
 =?utf-8?B?OFhoYkdrVmovbGNFRUVoQjl3MWdmWStCaFNVVUZ2dWdoejZpZTlhcWVySTho?=
 =?utf-8?B?a0hxTjBnajdMNHZSV0l1d0wzcmlwUFVabVUvNjd1Rm4xd0F0dllXZ0k0Qmhs?=
 =?utf-8?B?NUVYVHd2MlRuQU4ycEN3UFFZeVVEZlVCVWN5KzJPbTJKRWtOVG1od2J6UEY0?=
 =?utf-8?B?N0wzUCtkUnZEcHpaMWlRMWE5TkRHUGVHQXlhSnpjdzRzdkRSN1RueTJwTXZp?=
 =?utf-8?B?aDFlbjFRQXZ5Y1hEVFRtTkVDK3V5bExjbWQwMHNUa3FHaWxWNXF6dz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 802d4108-9b8c-449d-d4eb-08df5c82831f
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB5614.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 21:12:52.6415
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LAy/WxxuNlKNDtP3agyNllZSGe12WYr+ZqIAZvJ7QYFVyy4WRwDeUk+f+kebEXsyFg1T3WJvDAtzfnX4Js8sRQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7681
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: DA3791C0015
X-Stat-Signature: 5snj8ow798xgu1qxxddpt9ke7ri3778y
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797541976-497358
X-HE-Meta: U2FsdGVkX18PxRplvlGE9xrLzQ3RA5sIfRMuJM0Xp0lP2padA99mYFMI6A8EQ1MwsBd7u0ytxRsXY//YG24UK2b0K6XIZw+BWVERdPWEB0oOVp5Mm4VBnn3tEYRDEVM2k3seONdA6kJPDWQIoxYm30yapmOJon02vJprbtuCF2ikrV1BuOs6tuaXFtee9Xjoi2rqlsltPQqCxF9m9bkjkGhyVGRLyK5OXx+mq+AxEC/5mRkvSM8gXoepmX0BYb05ZPg0iSX5eh761UZHCUK5PiIfyQKDZ7v/n3cNfUVIDc2plYbiBzZJMNhRptNaO55FzQELWqxcLTGGz0l6SuLaXmRSDWXNArFtZ4scNz9AXksyQQyxcgLXBtIp+FOhCj8p4Pt3Oxe34RrwGg2Sjl4G1daxM5MQNrA4LsTaB9Zy8eDlyspf1HsHpM2f5zdeZzwlDQl4r6ngp80IyWoHU4uYwYtdZgfWhi76K9avv6F5sRMovwJ2MbcOx1x5zxtyz/CwAIz8ZfHjwDgqcyDknEpQeXPq25KeKUtUSTIrDZCVG7FzxmmUdeumr5N681pw+bg5chyB8ZufGwfSPpDRQNuXrZlaPFGE3JQhwc6plOVJKnNkzJxLi9/lTr6iTJ1hCTXvF268QW14tVmtE4qg/xxq6qtHSt43BQ78FxI3l8kUUXJlTM/Pj0Jokxg0cV+fsjiTk+4nXE/+ancxl6j0zPtWqaVrMcaWQaMO5Vz9mGwoW02vSLW1ZBRFtKj/ofO0mAtO7t5C5iwxKCyb6Zv/6+HoVw2v7Psy9/lBs4BYfAcQGN0tlghuCsmpJVW5c8ZRCWcB2JcN0kLr5FNFBv1EKfBaOtEmT8lrGXJYuEPsL9zouRP/vWrWAxU5fLAnO9Fe9PBjEcTFWZiFUbnC3CFGhwEenHaEnSt18T8xhCsNUsrpxhOBEFFVNqfUfASkTTiUNG9IVG7b70XboKQuTsfFCLc
 7N5vQUlJ
 jtbgpwZLFFNVnaUsVgh0PLofd6IXf1HP+sry5uQOl+ExD+wyjVthhT2VvxAZTZwXriI+xuDEydmNrcIHJP/bZuZ/WFvPLEtaw0L+XBblyQl7h/6QQPU0e5ECkpGBJ+8KtsJ9KYFV1KZez3b0EVmNRDiKL7OcjZxVKHBIKKex7OrQkxmeRUR6sIcaqWTAQ6RNgfx1LQIVOgKRFO9so05Spsr4FTxnXtmw5OpS/LaM6UgBiMgpBzqi2njbz5CsQoMNebkElVqzW7gF6/jg/bxukTT3tRZfeYyJI/zAevpGR3sTG0t99Xih5xG8wS/MK5eQV61oHE4qdiXpshFqQAqN7Z+n5aKiMSTRINryBEPHTeTAx1tFF/l80ALGDscMi/e8gOkQkbX1oaB3iyCO5bAvhCrdGXicfRLoQIdDkTf2RkefZzyHqmdIlJOPIV/Lnffb6FJ1Xh4x4Oz5zlkc8eruyVTrAVwTIoJphw3A0MVtQPYLs0AX7eB/7XBRY2NT1WmlNh5W44vnGNKzWDHCejoRlC9hWaGUUNw59SbDowjo8Bny3mkBS/p/faVVDd9gGqVh/qlXb3OcwYDD3AG1t7Ik/3p3J7lo8+VANZvPCKAbNZChQbawopUmlnyyhSEGU6jwkXQcNXekocNij9IeCucQzTY7Urio5rPWKsKeMOIPyZIHQcesGLBwSHv144gKe1PMjt1U4DTqPfM7h957BCuznuURVQfOrzSHqTf2jbKGWBvcJCJllLqsneT+keVhcvTECiP1Ai5jqWN9r4frX1tbm8GMDXtREPR076jrS2bGtAYOAs/NK6+089F8TSoqtIGEmiLkrXpsfe5Yyf6m6esOQIEtMxVyw+UPq54FP6fppq93x0KpKwJACV/uPy90wLM9yJzur
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 1:05 PM, Yeoreum Yun wrote:
>> On 12/17/26 5:56 AM, Yeoreum Yun wrote:
>>> __mm_populate() acquires mmap_lock with an uninterruptible wait.
>>> Under contention, this can delay task termination even when a fatal
>>> signal is pending.
>>>
>>> Make the lock acquisition killable so that a pending fatal signal
>>> can abort the wait and make the locking behavior consistent with the
>>> retry path.
>>>
>>> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
>>> Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
>>> ---
>>>  mm/gup.c | 3 ++-
>>>  1 file changed, 2 insertions(+), 1 deletion(-)
>>>
>>> diff --git a/mm/gup.c b/mm/gup.c
>>> index 2e564167c72d9..331c0ece3a6c8 100644
>>> --- a/mm/gup.c
>>> +++ b/mm/gup.c
>>> @@ -2051,8 +2051,9 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
>>>  		 * Find first corresponding VMA.
>>>  		 */
>>>  		if (!locked) {
>>> +			if (mmap_read_lock_killable(mm))
>>> +				return -EINTR;
>>
>> It's a fine point, but I think it's better to return what
>> mmap_read_lock_killable() has returned, rather than hard-coding
>> what we think it probably returned.
> 
> I think it is better to keep this as-is, since
> mmap_read_lock_killable() returns -EINTR on failure. This is also
> consistent with __get_user_pages(), which returns -EINTR when it
> aborts due to a fatal pending signal.

It's not consistent with a recent discussion we just had, though,
which is why I responded here. See Chris Mason's patch which now
forwards the error, instead of hard coding it:

  https://lore.kernel.org/20261216185153.1391-1-mason@kernel.org

> 
> On a related note, continuing __mm_populate() after
> __populate_vma_page_range() returns -EINTR seems unnecessary for
> the same reason. We should stop on -EINTR even when ignore_errors
> is set and I'll apply this in the next-spin.
> 
That sounds about right, yes.


thanks,
-- 
John Hubbard


