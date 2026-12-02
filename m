Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 51C3C606A33C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 19:53:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cJ7SpBSr
Received: by kanga.kvack.org (Postfix)
	id 711546B060D; Wed,  2 Dec 2026 14:53:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6E9B76B0612; Wed,  2 Dec 2026 14:53:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5D7406B060E; Wed,  2 Dec 2026 14:53:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 29BE26B05BC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:53:13 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7E18C1A048E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:53:12 +0000 (UTC)
X-FDA: 85500091824.20.5819FCB
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013054.outbound.protection.outlook.com [40.107.201.54])
	by imf14.hostedemail.com (Postfix) with ESMTP id 93654100012
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:53:09 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=cJ7SpBSr;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf14.hostedemail.com: domain of xinmengs@nvidia.com designates 40.107.201.54 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796241189;
	b=fF4EH8gX5SbR7wiLCWM2k0A4yC2RZ84eFz8Nel2WkP8yrRN0jtvRio5Ywyizm2eCSUSaPX
	BleA+PRkCWqXo+3ZX20HmdxCOyEfnmF01JR8LSnirf10YpTs2xts1ug03tDlsavzprai/D
	v76MHBeqjU7VmuPt2w6RscziHGOKEY4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796241189;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=z+V10sDzDxRGlaSgcFBNhoAec6Qe2o06VxDdLnPdHnM=;
	b=MCdMPUbBHXUV5GP2MUItdiVZG02N6RJVK7o4jj+bchmE9yWWM2Uj0J9DRGB4uAXsn8xjmT
	npUp+zlWxFu1PMVn8pKvGsDv487U+5fa99bIPiOZrKoArnMYNBQA5gxUClXpICRlRKC3ND
	EwBPGQYJEKvkFs85kfbxx1UnGPoVMe4=
ARC-Authentication-Results: i=2;
	imf14.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=cJ7SpBSr;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf14.hostedemail.com: domain of xinmengs@nvidia.com designates 40.107.201.54 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NP8OEmqQaJRyRc6lWAArksatp55APDIlsCmv0uCUmkuQG8Y7QN2geskRRQcJ3ixFYe5HogJUZVH1qHGdWuMVgx8SarNrRaVL8pPz3ju1Vn4ZukaFhJlx/DfyVHRwD1N173OepuCU/lD0tpnzDoaDJzScsH0qhNxIo/8+gwVIKgMHFtPjSg2wWyXdNf5kZnsB5n93z2pb4FvMEaGqJHUiH/X+2DPsoEXvKWutwCiSEKjaXd4mqNpmeA8m6HBAg2pZtrle+LtDmuD0iPru3eLo4ZhBlwkXo6v9DnFDgKvrgO4OBUTPwT4U/tSZrR5TJ/UnbcRNG5CONizWNkWM6zcfJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z+V10sDzDxRGlaSgcFBNhoAec6Qe2o06VxDdLnPdHnM=;
 b=QI1N/39JFb2GXGLIHuBUMIopklERIrj4JpDpvP15ysDJAyehm72xwjUzR8SB3P3gAl57S7kupx5hboBoJdMC4d/kLs8l1Lasqf5S6g23g/7QQGQNHSafu1SX9QM2BL0y21F4SAuuG7UN8HR3MCjSSgf2+plCSvs9B/rDX3VZgGf6Hq/yD3IghqAQnywTtAxR8Z6hD95rO9obEkCAV/ZHJdUl+xuC7ubMMApgNn6ZLdVtKmm8kIZLesreiRS6HVE2KnF/pGlBUYADcxsWiC7hsx+bYbvkQnyJjyMaSQpTlnJq6nq8bTVx7oFXrYjmiR49Enob3u5gFZ93MHSEifTg/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=z+V10sDzDxRGlaSgcFBNhoAec6Qe2o06VxDdLnPdHnM=;
 b=cJ7SpBSr8pHZU3aC6aQiuc1Z6Rz37oLyX/7LjWaETDZtJR6ScESP8mxrAgpAvni4yTol+NXNcddr7BAuBx+osOAaAu95wjSYIWNCKf9gA7V/iIeADtXBzb0uIawB7eqvezmCFva2Szy1qhPJcG6n1Ccsa5yuhHn2bq9jpunIghS+eaJY/LkDToiU5a/B54UuPyFYKPYg7LS/CxGdJFhdKiIq9Lqabcn01/MmNXeUVYT0S5w5diLCt50T62QnG/gUC18CxQuJt38XuT6kggX4vvwVTpeSNw7DIKIdfdxbO9Yfnv7h0dwK0DyN617ibu5WCyxDbtaaODtwpM8f2h3kFw==
Received: from CY5PR12MB6549.namprd12.prod.outlook.com (2603:10b6:930:43::6)
 by DS2PR12MB517653.namprd12.prod.outlook.com (2603:10b6:8:70a::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 19:53:02 +0000
Received: from CY5PR12MB6549.namprd12.prod.outlook.com
 ([fe80::2cdd:a549:db13:202b]) by CY5PR12MB6549.namprd12.prod.outlook.com
 ([fe80::2cdd:a549:db13:202b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 19:53:02 +0000
Message-ID: <6759f8d5-67f1-43f7-b847-c308673b6786@nvidia.com>
Date: Wed, 2 Dec 2026 14:52:55 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/5] Rust VFIO PCI support and NVIDIA vGPU driver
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
References: <20261127224928.1511382-1-xinmengs@nvidia.com>
 <DNAAVFHNUWQC.1SVOQS0MZ5UWW@garyguo.net>
Content-Language: en-US
From: Simon Song <xinmengs@nvidia.com>
In-Reply-To: <DNAAVFHNUWQC.1SVOQS0MZ5UWW@garyguo.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BL1PR13CA0247.namprd13.prod.outlook.com
 (2603:10b6:208:2ba::12) To CY5PR12MB6549.namprd12.prod.outlook.com
 (2603:10b6:930:43::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PR12MB6549:EE_|DS2PR12MB517653:EE_
X-MS-Office365-Filtering-Correlation-Id: 3915cbc7-ff5a-4d3d-8023-08df50addf71
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|11063799006|4143699003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022105027099003|261028144727099003|261021121427099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	BGK9NSn1g4c8CYi3/JW4MtZpnHl6VJyBXeVltygfg/1rkzPRCyiuAykrm1lu3bvF42wfM5rSGnGDs7BB5iaVdcd48Iip+S6ipI8Xcg1uBhWHK9vx16SEXdZ9abJ1brWEKxEGXoFuGFwMfWZKLgSYEgUj2r2+hQYkxyWzu5cuuMnWdYT3ZA1hhWkPmBKrAyuRbRru3chIY8WjfMG1Vv/U5093Gpo1/5SITqM+MsqKwZmA0v+dYerMwfy23ABLVbfDjk4/q3QF0YONkgIUPaEXFVQjflQBqDz6ctrMiyAaHXs+ri92fjC1/haQdC2Lwh03W8C7MqDYAmKbloFLwyh9sWPT6nPjJgaAx7LuQ2+Q61TKm59y0L7GJzW8MwICn46PMX6RipaXkbGbCdjnDOR6haE2s+gbJ/pGYTATg5hSzFI2rFt+We9sOO6cvqpZltbGgMxOwpwDPP7ooa39aC0u0TEiovgoNVpfH0bPJiVze1c6a6q9SVOCxt47mdy/4W7iMik4+CReWmu1wCpcaOcGcDJ7XobX3dum+WmYca811ID7wXKdbTFRl4en3kvlW9DXzSBonTXAFBf26G7gVJr6dlUhEWTxPu8rRwCtQpm7+lvHyAPPhJ75vbW03fbN5KtO9+riMo0tkWi54OTnXLZGOK5caX9nSvId0y+ogclHJNw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6549.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QUZRbUZzSWFvQXhzTDlGS2xZd3d4dm9sTUpOVk43T0t1UTBtUWM1RkhjVXM2?=
 =?utf-8?B?UUxWRjlwSVdBU0VxZnFZbS9ndVo4NUNWTzhNak9NWlRSZis4blNwU0Nxejgy?=
 =?utf-8?B?OCs4MmMwUnI5dWtVTitVZndOSTRLL2RDeGZqUjJIY2tzY2NPNkpZR2pLTk8r?=
 =?utf-8?B?VjRuWHlCTGx2Z3luOWhyTVorQWhndjBhaUFmeCtOYmF1bHd5aFlTK2UwcEd1?=
 =?utf-8?B?VTZYcUNWWGZpR1ZQbmlBNW41d2lad2lLcjFkaXBscmJjcG1qMmNBdERmdUtV?=
 =?utf-8?B?cnp0MGQ1OEQ2dldLc0VVcEQvQ0h6czhRUzdla0VZbkpWdE5SOVBpZU5CQjdy?=
 =?utf-8?B?YkNTSGg5QW8rbW5ocG5hdDVnQi9uWmROZzN1aEZKaTE4T09NS21YRmtJTUMr?=
 =?utf-8?B?a2h0ZWpWMHV6TVBNdyt2RXYxT1VhVHVOV2U0T3V4Sm5iNTVQT0Q3YVZIdTlv?=
 =?utf-8?B?dWZXYndNSHlqbmV3SzNmaUhKZG5kcFcwREtQd0RScDNKVFRBVnBIU3FQV3Bj?=
 =?utf-8?B?NnRaemE4eXdlWS9qQ0w1RUtldHVvZVhRWE1wQVVwK0VRNTdJN3ZDTStQTFpN?=
 =?utf-8?B?ZXg3MEpHY09LNDVxN1NKdHJleTYvM1ljcnB3VUhZS3hDUjgraHhzM3M2aGNp?=
 =?utf-8?B?SnQwRnhRODNKOHV0V2VlOWcySnFhNmNXWnMxYmhLTktCNXJGUG5CVGNmUGx5?=
 =?utf-8?B?N0prM0NqZ2hwaVQxWGd3ZWswUDhhNWVIQ2tZUVAzenJMTWcwODFJTndBY0hF?=
 =?utf-8?B?OXJsMTRHTEhKakg5OUptY1BYOUNJS1krR2J6aXBmY2E5MzI4bHJGWUhGOFdV?=
 =?utf-8?B?QWV5cGtubXJCZk9LK2R2bVRLdTZMbHB1anVWWHVneFV0TmtrOEloSWIzUWZa?=
 =?utf-8?B?K1VPaGJhUGRxclZWcFVIRlNseFF5SSt0ampxWTdQbmR1RTM1VHhLS0J4UC83?=
 =?utf-8?B?ZlBaMXFvcWFlQUd0Tnd3aWl6emg3UmFldzkycnVRU0RZMk5SOEdlY3h6R3lr?=
 =?utf-8?B?STZPNmpTb0t6cUpEMll6OFFWa0dSWGFmMmtzWkNTWWJIZWcwUXJOQjZldTBN?=
 =?utf-8?B?R1dmdkF4cUxJbG5OV2Y0bXJHWE9aZFNiQUtPSE80eHoxaEFWUDhDL0pqOEFJ?=
 =?utf-8?B?WWFEbFRsN1dHK2RvUFh4b1BxVGlZZm1pRGwyZnpwbmp5NU0wL2U4TjRQTnpD?=
 =?utf-8?B?M0VMaW9LMFphWDRucXhYc2dmVEJlKzRZRk9VcUUyZ3A2bkRIUTFvVEU4YW5i?=
 =?utf-8?B?dDdkcUZqOGpPc250UTBYZXBHTGFDRElwaWJFZWxUMy9VYjFiT0lxcUV3cUdN?=
 =?utf-8?B?YlRXZHRRbC9FeFBia1QzUkxwNzdGT2MyWHhZYnY5VXUxTkVxMGdMQyttNC8z?=
 =?utf-8?B?SGdDQ3creTlyMUpnKzBrRFl0Z1BURTJPRlVqYVlidUlwY2ZLc1VEK2RCbVdl?=
 =?utf-8?B?Rzh6eFBlTVFueUdWZFdGYWdPZXlZaTR5YVNnQXQ2SmZuamFMTjZMTmZYMGVH?=
 =?utf-8?B?ak1QS1FVQnFkVWhSdVd0OFlCNExzaTFSS1dMN3g1TW9yUWxKUVZCR3ZETkp5?=
 =?utf-8?B?MVpTUWo5S1BUOTJQTG1WZjJVZDJsZTNEQ25WNWM3akhKVnpLRjBJUmNMT3l0?=
 =?utf-8?B?NFBzaGF6dE51UjFsZSszSEdGVGl6UDJPZXVUUnhBeTlXcnhEU3hsRTQ3VE1T?=
 =?utf-8?B?V1drcjdwMTVQQ3kvUXRTRFdyQ3NHUmwvYzM3RmlNNFllL1JHb1RCSGhHdTVh?=
 =?utf-8?B?c0dpWlVlSXNxaFRtSkhNNksyOU52M2RmRFFCSWYxbDF1LytIZnpxYmpqakJm?=
 =?utf-8?B?ZDlERElRTjd0WlZhL3lpd1RBMzJxWEdlTzVaWUZyZnZ4SCtUZEZnUzJLVDFZ?=
 =?utf-8?B?dFBMZTVVdzZITy84aExjS1owekd6ejlWNFYzVjhMRFZsMmhRNmV2YVpjUlpP?=
 =?utf-8?B?NzhrbWoxeVNnelZpVkUrQmtaZUk4d3ZuMVN0bVRLMTErWTdrVHBCaXZHNmFv?=
 =?utf-8?B?MHVqMnRQTWo3SGhYbmE2dHB6VXM3Mlh4Wm4yTWxSK0ZjT1ErcW5yZmxTa1ll?=
 =?utf-8?B?aDNZbHI0VXlBalU1MGtiQi9yekE2TlZKNkZELytCRmpnUkkydmNRN0FjTG4z?=
 =?utf-8?B?M2hZRkdRV2FNNWMyWG0zRlByRVNSaUJyTnEveURMOFVTUTZEclZhQURrSURj?=
 =?utf-8?B?Y2pPTDJRZzViR01jcUVmaklCYTkyMTZNeHdkM2xpbHlEZTdRYTJ6NjVtcW1D?=
 =?utf-8?B?RVlXdHpzenpIVXFUcnh1SjNqVi8zUDFQYTIvOHVFUUR1S1dDN2lNMkZIYkxX?=
 =?utf-8?B?NU8yeG02aVFsZmVLTDZoSWlqT0dYZ3lvR2dxbmdCY2hBZjZtVjBTQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3915cbc7-ff5a-4d3d-8023-08df50addf71
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6549.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 19:53:02.2614
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QxRr8xdtwBIu/7Wq3ZkO3GlNfIPYV1Acm9osKprAr22Fy8M4YD827Qa4ZnMQbWnsvm8afLTw/2196PXQ7WlR9A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB517653
X-Stat-Signature: hp71oqs7kggxpgmbegu4p6mnmwne3kzm
X-Rspamd-Queue-Id: 93654100012
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796241189-485594
X-HE-Meta: U2FsdGVkX19yTJNiMQIPDraTvMpvLNRqY2TSX0W6KylOr2qNMcSFsOLttTBDmeN9xsHUUE5r86mBxvGBTvaUn0/KFf2Eppc+fgJ9H2QfYBJlgNyziXGVnEzOl36PowloHvz/fXjuZslYHb8SNCLNfK/oSi5A9yil9hTPzO8ObgWWydEZb7gF5vwIdlGqZKDLyzGTX7u84geogvvbAUvYwkn+ZnOOuT9LXFKzf9Z7rfo8WaikBvvJO2cVDniIN7F+jwF6t9ERGRDUEFMfXvE06p3NyWfKGvNPjX2X77hq/58R5Zs7vtZ0cOc3l2SVUsYlOahM9YH9ASYv3r7N2meZnjGlFyJ3aNMP3cZKmwslTCC1LkCy/8f7chGVxqh3kjSIov78+iITrA+Fj52KUy92xms3cEWNo1efjNnLNmuJfpB+qU0sW68FFd4q4lm2AEpguBbAvBTLm2AdYSrcNe8qc36jeiIhMoiK4KufzZtkX1BbL/Qc+oF/2GvCQnz5+T5Aejde20qekrRyyUSGjEvlU6n2Hidfxgo/eIBMFcVmh3nZwNarHEW9H5ytAYfgk4lQW63yDvEl3mZkAfUEQjWI3ayMLNzNH7Bb8TtJHhsQJDzixt8eOZYYtwgH/vBBbWWGau8iNrsYiK67fXDHTgPZD6JLBFIVFHNTMY4RBfqpfG2dqwd6q9lIW1hIwZVejztJPRtwOWzHd400Q4q9Kpt/Ey+/eVL0bMj7Ws5xRncBDsG9WOcqg2thexkMZjVhGmFxTyXGi73LzvPfwWwCOkmhaOmtFGItE7oceb9abxQ+Q3Gg7PBNMLY2PD6hA6Upy4b4GkzewIqUQzzCcjUprz8P9RNovWAH7pV5tBZx0EkLsd3Om18xFofIIq/f9sYl0ivcSQZmQj2oZ1VImoXzFRP0ymZ1NyB5owoLbCX+RiSEZMPBA8P6DbVldB5NLH8Sg8jGsw+4Qa25jaaIVHZN5Q1
 kYroFE8D
 tsJlNRB3Amg/OQXLaz6kEGkDiDgZ+z20fNfgWU3utIeXYEbihguAQ4ml3xaUVHORi3gnZHnhZhydJziUjbOzINgNdi4+1Xe6Q8ieMllqsMpjZTlSc6GZw1vJ2SYkAak9aBCHT55v6KzzQi+Gi0KwFv3WpWFRDxjFZEDQc0U2Z1Q0hnz+jteOSxtSqSpx1h3kvVaR23zT5iePlbOVyk8Ij8lBNsjdQrVp476SWHrYlgC/sJM29n339m2S5dxG72R/wsPvRgqYiyc1MK6z8zwgaDalPWYothwkPdFbPywF5dkIIipmD0n9Uzh53hIm5Z/ztU9O8+koZPBI762wb39J5HSOPp2YFETbLlmg3P1cnEvAWB5Fx1/7Y0SrDV0TOr6ugQQPefT3a82/dv20RLnaXbJ5xrmbUCA1h830bmPfxpjjm21Wlu8ca4StVGHtQ518f7LdTFXCSEOVXwJxRS6bforGVct9LPo5dUsPTQEuAB1Y3HrbJ8q1Y4id0jplkOvVJicTYDfgZmZgi6LRapEykNp3hBevTgetzZ6Xpwdy947sBeFQhEUWjduqI8XhSjfngMbBtmXSMccb4YiuGntCGT6wncdVw/JVq2bnA065mIQxrzLTDm1LGVbesQ+rOvE63KBcnpCxUAD3zOJ50c0pogTUn5ZIbIUpfOO2Auc00yY3Io2m/2ByfDT5O5zj6yU077p0/FbJ3EqnQq389Xi2At+5kizo+t4U5KeTYkh/0qixuAi7TPcz+uHY6HE7a436HQENXRZnIZlfZRVjz8usCTKGJ7Ryp8+v/b0pVf/8jVzVwBqNXZAC3oWL539ES9p4vfT9UQOEzvxtBDlod6U4BPhWjJMEz/A7rVrNtMa8AHKCvKN01W6bCrnzLEw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/2026 9:01 AM, Gary Guo wrote:
...
> Which tree is this created against? This doesn't apply against rust-next,
> linux-next nor drm-rust-next.
> 
> I checked that the status of all 4 versions of the series is "Failed to Apply"
> on Sashiko so this series never went through Sashiko review.
> 
> Best,
> GaryHi Gary,

Thanks for looking into this, this vfio series is based on Alok's vgpu manager series as mentioned in the cover letter:
https://lore.kernel.org/nova-gpu/20261124135937.18583-1-alkumar@nvidia.com/, Alok's vgpu manager series is currently also
under review, hence the vfio series will need to integrate the vgpu manager series in order to apply for sashiko

we have an integration branch with all the changes at: https://github.com/alokk-nvidia/nova-core/tree/nova-vgpu-wip-20261201

I will include the integration branch in the cover letter for next respin, but I suspect sashiko will not work properly unless
the vgpu manager series are applied.

