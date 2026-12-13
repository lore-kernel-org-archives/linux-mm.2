Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D59A606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 20:35:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZdA5ursF
Received: by kanga.kvack.org (Postfix)
	id 0D39A6B00EF; Sun, 13 Dec 2026 15:35:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0AC526B05B1; Sun, 13 Dec 2026 15:35:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EE1976B05B2; Sun, 13 Dec 2026 15:35:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BC2366B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 15:35:51 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 3A8EE401A2
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 20:35:51 +0000 (UTC)
X-FDA: 85540116102.26.4FEF35F
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010023.outbound.protection.outlook.com [52.101.56.23])
	by imf31.hostedemail.com (Postfix) with ESMTP id 4ABEA20009
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 20:35:48 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=ZdA5ursF;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf31.hostedemail.com: domain of fenghuay@nvidia.com designates 52.101.56.23 as permitted sender) smtp.mailfrom=fenghuay@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797194148;
	b=ktCh0R/awnDDMQqqvC9HlLjHE3YkQIzKTKwjuxqt6b0Mp/q0k4XfMEgq4DCCs/JhtxAunK
	nTSWx15pHMCtgNIcQTx+l5S2aCD7+dFZIem7uWVxBk0d+2vyOTmt7vSHr7nUvDwBNoJ6VP
	cUxv/KjMv25KkCTz5da+LZoAgukLhvo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797194148;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dUIr6lNDZQvDiZWIotLSjRfXxHV/yyAGkmCz0+FPRyY=;
	b=JR2Uf9qDKxbLDT2GxZRDPaEE1oH06iegBNsO4zfzbf4a2TXt5OxfnlbnnvyI305mOrZYL5
	ZKMs9GgxlBF8Qqb08Jgz1sZsc2UdAO/ICKrrNvmsciS59sm8QThBx00VOSCJffYUeEsFEt
	G45s8uRaJJ6ZN+d87eOJ9gwAkmrn34Q=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=ZdA5ursF;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf31.hostedemail.com: domain of fenghuay@nvidia.com designates 52.101.56.23 as permitted sender) smtp.mailfrom=fenghuay@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fyxehmDN71U6d86kxX4dghP3M78amPrUnda3vPhsK2LTZYT44STOGIfvp/RSRjvkaGR5uLX1e9boZpE+Sm1vpOZIznoGybsynUUhAheVFlKepLlBCZaG718SdGEn6jp9CerItp6/KBnI+leDlDFU3ZAe2IrlN2/qvNNXZ0GisgfQBp0//GcE7XSHyo+VRG2E+zFFHNa7slityCnFuDxNdhtD7uNr7BK5XA3+7VCHsiK0+KtO89vBdUyBcYg1BmfUCYGl66vegGDOg/P0rMR6krzesdjImKvFT0I+gBrDMtf8I3L7bA3qNTeUjvqFjdOOhBXiepNqikkD3Y2QdKzJww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dUIr6lNDZQvDiZWIotLSjRfXxHV/yyAGkmCz0+FPRyY=;
 b=ZgQx9rgE9e5MDdQ//j7y/mkUUYabMC8/ZMgInJaPLnmzpWMYQT2pZRXf5abY5KWGcvjHCc57KFF4Yo2uLLuJeXO1e30AU6VS5dyJdXsTKWMg1O0NiPsAVGIwVXdofR4uyfFez3ku+UL8u8iEuo2/DNvEvAYLjUONqGGqgYOS7FKxIF3rRpkxiGx8++kJilPSGXY3bowAbvCnsLYvf5hUN1UH658XQNSxC9eQKerxT9CwlxJr00F3sBjMXtgEnoFzBWjWjd1P4Kp7np/zpB6YASwQBcSuJb+d/Zz6tdteuDwzMT++FkpgDa2jLBKblt4SrqN4/E0MRT0Ee8KLYZeQEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dUIr6lNDZQvDiZWIotLSjRfXxHV/yyAGkmCz0+FPRyY=;
 b=ZdA5ursF1/VFV6xQMxIZQfqos5fEpryiUb2KmzP08Cc3etrYbOBKWVayJtmgsh57O/jVjFrz8QdyMOKFTB9JV32/ff3HCayatcAuXPIu80Xn9DCbuJE8X+kdQl/IaU3AVGt9bEVYOw1cfxuPC9oXDuLaoFi3TbBHJ6dBRonhdaPwVTN6eRdFIMn0NjEk3elTuYWaHGK8hahFjSdyQ08JWilsn1Y0OOnACUGqGHinTlFYrlU+ACZYk41778U6jCGri0NiB1oP2P+7PJqlbLdNOVLMUXm6Le3+Rp1SA6tIabXVO/FAXdH0u52cmZsDnraiCvprOyXAvCaDPfgHJtch5w==
Received: from DS4PR12MB033229.namprd12.prod.outlook.com (2603:10b6:8:50c::24)
 by IA0PR12MB7579.namprd12.prod.outlook.com (2603:10b6:208:43c::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 20:35:44 +0000
Received: from DS4PR12MB033229.namprd12.prod.outlook.com
 ([fe80::d666:2f16:7d21:b7f0]) by DS4PR12MB033229.namprd12.prod.outlook.com
 ([fe80::d666:2f16:7d21:b7f0%4]) with mapi id 15.21.0709.005; Sun, 13 Dec 2026
 20:35:44 +0000
Message-ID: <aca7b0ba-7edd-4972-bd67-e85ed9a70f04@nvidia.com>
Date: Sun, 13 Dec 2026 12:35:42 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/4] arm,x86/resctrl: Assert tasklist_lock is held when
 setting CLOSID and RMID
To: Reinette Chatre <reinette.chatre@intel.com>, kees@kernel.org,
 mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com,
 vincent.guittot@linaro.org, dietmar.eggemann@arm.com, rostedt@goodmis.org,
 bsegall@google.com, mgorman@suse.de, vschneid@redhat.com,
 kprateek.nayak@amd.com, david@kernel.org, ljs@kernel.org,
 liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, surenb@google.com,
 mhocko@suse.com, tony.luck@intel.com, ben.horgan@arm.com, bp@alien8.de,
 tglx@linutronix.de, dave.hansen@linux.intel.com, Dave.Martin@arm.com,
 james.morse@arm.com, babu.moger@amd.com, fustini@kernel.org,
 jedrzej.wasiukiewicz@intel.com
Cc: peternewman@google.com, yu.c.chen@intel.com, x86@kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, patches@lists.linux.dev
References: <cover.1796411500.git.reinette.chatre@intel.com>
 <b0b5078b1511c0cc0ffbb3ed70bc7341e9090a53.1796411500.git.reinette.chatre@intel.com>
Content-Language: en-US
From: Fenghua Yu <fenghuay@nvidia.com>
In-Reply-To: <b0b5078b1511c0cc0ffbb3ed70bc7341e9090a53.1796411500.git.reinette.chatre@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0019.namprd03.prod.outlook.com
 (2603:10b6:a03:33a::24) To DS4PR12MB033229.namprd12.prod.outlook.com
 (2603:10b6:8:50c::24)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR12MB033229:EE_|IA0PR12MB7579:EE_
X-MS-Office365-Filtering-Correlation-Id: c865c0e3-70fd-48dc-b674-08df5958a965
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|23010399003|1800799024|366016|4143699003|11063799006|261021121427099003|261009223027099003|921020|22082099003|18002099003|56012099006|260925021311599003|260925022911599003|260925021911599003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	9tfovTFhfg/OR70zC7ZMGu7zBe9v6QsEBqXL5aJ3cYN9mmxCaB9wLOWng0AWuB2QmUhE3//7rvIQXcdXCWHDaESgN7HI/x4nb+d/WiWEcnkjFS94gkXyAin7rnfYkUbwp0ntuEZfDyIOxnkJ/dgt1rMMF/MYLAUB97qzWSsQnP0m0inTEjHTwcIRrx19sObRLAHiADYz2Uaa+XetK/61rJd1GBbGdmx8Z8tEZqXDz9iqm2a/vXgrkoS6SBytWw/DpohiBy2DKSipoxb2fWib+1u6mHdIYGAxO+5NybyTVlJlq6Fhb4W97U2Ljs1wE8ZgA2d1GW2xmdToed6ryViDvliMuaY0p8mX0e4tFcSiti3n3qD3Z088kDJGatRzmy4tLVVnsc4TGjbIYjO6oMsgSbGTV0+y1Vj5KE1DoSJ59CV8iWJI9antH+mONcpcK7Q3nnHluMF8w0xTqux2csZYwHhLibfutcjVUY7kiEHXqjRstEtqq96OPQ7M/YT7eAatQjDFnOONp4g2POo41yAtWG4Jc8fGjT3dqxXTpYLM+nwNHcnB4VYWCopDlJgH/guPm29LbAqLk300Hk6qwEhc/Zc9f35SRqQOydUIJ5ZknZpbePsEPNOgpgTCjeFZalo2aAUrMugdaUc8CCHuN3IYNE3JXpZgJYz+PIhxbFreUj6sTLqicg9a+3z81D2mscsRw9GzGCkdavt8t8rWvS6slA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR12MB033229.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(1800799024)(366016)(4143699003)(11063799006)(261021121427099003)(261009223027099003)(921020)(22082099003)(18002099003)(56012099006)(260925021311599003)(260925022911599003)(260925021911599003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dTc1WjMxdU1ObmxkREVMaUxNSHQ3ZXdmbFZNYmYvL1crMU1aZlc2OS9OUU1a?=
 =?utf-8?B?TlVjeENlSkxJY01LOTJVbStqMjQ3dXZiSkpSMHN6ZWtDTEFrVElpVkNDNEEy?=
 =?utf-8?B?SVA4UElSbmxmclZSSXMrZkJoTWZEZmYxQk9YZzBPSkR4dDZoVlJyZ1NFUWRF?=
 =?utf-8?B?ekxoU2gzcklLM2ZGQVdGVFhQS2piWXpVd2tzQTNYUjU0YjJSWmg3L1hXYnZl?=
 =?utf-8?B?UHd5S0hIckhCRWRHRWtmYndSdXU5eXQxZTdwWUpjRzI1YTYwUFl5aDlDWXF2?=
 =?utf-8?B?NmdnWEtZa0VRbFRkK3lWVk4zRzMyVGQ5RkZMbkRiQU4wSnNUQ1IrV3JOZVdM?=
 =?utf-8?B?eTNReDhReW44Y2RxNWRxV0k0ajRDQnlWK3R5VFBoOEMwZnk4bXJpWklyK3Qz?=
 =?utf-8?B?eC9iRGJWdEsvbzQ4YXJYNTZGOHZrZ2l5ellTSjlhWDNLQzBmeDNVeFpMaFpD?=
 =?utf-8?B?ZU5yVWpiLyticzRPVG1Fbk9GRGsydHRXRnJpbXpHeWxTRGU3ejFRb0dkQldQ?=
 =?utf-8?B?TEh2bmVaSnRqb1dHcE4zcWJocGYwS2s3aUZxWlo0QmFGelNoV01Qbm1yVTF1?=
 =?utf-8?B?Uk00Rlc2Y0wrb0ExV1JZdkJzRSttckk2RGFMMjhld2hjWFFoRUJTTUV3N3di?=
 =?utf-8?B?OWRJb0s2Rzh0VjZyK0JSVWEzZnFWUld2VDRmczBsU2ZMWDdzcEtJV0hOUGlH?=
 =?utf-8?B?bmhNS2s2V0h0bHYreGQ0R05yZ2JzQlF3NEs1cVVsVlVuamU5eGFDbmNkOGJZ?=
 =?utf-8?B?Q3N1a1VoYjhlaHRiZlBOZmNqemRpYkRXVnJWOXNKWjVYTGFHeVBHNkduUWZi?=
 =?utf-8?B?YlViTW1BYkoxV01zMHFydE9LalQrbzB6TGpaZnBzSDdsbGZyUG90QWxCSEsw?=
 =?utf-8?B?V3gvMVVBUUlBKzI1U2ZSSk1IVWJsazVWdHVLL2VoODZQMWJIc0xQU3BGc2lm?=
 =?utf-8?B?MGJPTzRGRTBDWWxzYUJIeFYxZXhLRVg3U1NKamN3SjJWcXlERDlxMUdqaU51?=
 =?utf-8?B?ZkZGN2g4OEwzeEdJR2N3UkEyM2RhWkFxeGo5WkVkVzZJSHB6UGs3aTZZOS8r?=
 =?utf-8?B?RzF0Rk1QZEVHcFFvcVJPUUJEelBCN1VGWFZqZHBHYTJsQ3ZMdXZaZWtJdGpJ?=
 =?utf-8?B?dFE3QU11dkRlbkV6bW9BVXpWV3RscTdrNjRLejJSWXFuclJiNUxPSHh2OVZL?=
 =?utf-8?B?ajZtelRlcWswUXZod3V4dmhDSE1hZmYyS2haWUFjT2tpTER0ZmJvUzRPYVdt?=
 =?utf-8?B?eXNEUzVUd2E1byt1T2dBQVovY0h2SHpTSlJZcXNYR3c3KzVZQThjTnFjK0lQ?=
 =?utf-8?B?b2lPb1dpdWRFQkRIREtheWxJNmxTYzFPZVpNYmQyMlBlQWlFcWo0dFFwdTJC?=
 =?utf-8?B?Z0dYRS9QTWlzNjBHWUcyZXUyWEFNYkFkV3N5WnIzekQ1TkJhd0RuQmJxQzJR?=
 =?utf-8?B?LzRyYUR0ek5VNGRHRmt6UHNabzB6V3hYZVhMdkRiR1YzSVNTcnJkZkV5Y2Rx?=
 =?utf-8?B?MEYwZFI4VXNSV0dGSkkyQXcyYkxDdjA4aGtEL2RZeGx3Q2thbXJQeHFSbzJm?=
 =?utf-8?B?NWwrazVjS29udzR1MjNQZ1JkUklFUGk2VGRuaFUyVWI1ekJ3KzdvbFZuWWNQ?=
 =?utf-8?B?MEdMamYxNGc4Tk9KZjFZKzdwUlZHN2dYamJob0NCellaRDNVNGErb1M1MTJl?=
 =?utf-8?B?M1VOU3ViN3dpbmpPMlpiUzdKdGtaQng5M0NTMVNqVDZpSjg2OVpkYkJiTjQ4?=
 =?utf-8?B?UzBxTjhsS043TzZpZHBXeGlIdkpQdTVBclJoVGNVOG8zREpUcWd0Sytxc2x6?=
 =?utf-8?B?M3ptbmZPcW41Q29SWUdlaG5XYVB6V0xac0o5TmRFYWx6cXVNNmp3N1FEVlhS?=
 =?utf-8?B?U1lURW82OVc0aXRzViszMzNySlRYdTJSZVRlY01GdEQvN3ZvRHNXenJ4TTVm?=
 =?utf-8?B?VWRtdmVvdkxuUE1helRXMnBZZytRWjVqdzgzR3dhcWlsVGMzZ2YzNUlHVWEr?=
 =?utf-8?B?NWJRQzM0aDJGTkJlQkZRQU0wZUdjSDVvV0gvR1d4RmR4NHAvR3JBdndjNTFr?=
 =?utf-8?B?bG9tclNZYUZXU0FVUUVoOHUxenpacVNXdzNlUDR6a1FYaE0zdlplNmxyZUZm?=
 =?utf-8?B?dEY0dEl0Um5tMktENnl4b2hoWEE1NE8xN0hVTEFUK1FrTjNWRVR6RlJwTG9C?=
 =?utf-8?B?UUZlOVlISEFsZUxmZE9rTUtDMHZDU1YrRzZJS21ZRU1IQ0x5YmsvSWNMcWtx?=
 =?utf-8?B?UndpcUVUaDUzeE5BZytsWHY5ODRNWmQzQkM1Rm1sY2JENUZ6NTRodlJ3QnNK?=
 =?utf-8?B?T1YrL0UrUTQzQ0JER1d3TVJKWU1KWUZsQTRTbWpnME1qdnNObE9lUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c865c0e3-70fd-48dc-b674-08df5958a965
X-MS-Exchange-CrossTenant-AuthSource: DS4PR12MB033229.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 20:35:44.5264
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZkYVp8+cb0HjFByyv4SuG082nzcHrTcm2YXmxK48g9E2umA37CfI2+trMvkVVQiRm0Zo2Q/4eBE/M8EhzGKIGQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7579
X-Rspam-User:
X-Rspamd-Queue-Id: 4ABEA20009
X-Rspamd-Server: rspam03
X-Stat-Signature: iy99qt19pyxx55z5i9xnxx6x7hx9r37j
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797194148-647171
X-HE-Meta: U2FsdGVkX1/3CrfsE1urPI0t0R8I9n6iia93o7uH4OlyTZC/OfqtIXJEjdpz/CZtYly4YxCZAktF957MXe0rHinTynDv63TBPzZyCZgoVJbu1qibwM/SvaZ3te7J1UqoKQ6P42G+mYtAD5T2VxiAVvsI/3kVN1UVMur9lpJ3wdb4zfWh8Yh+m7QXTo6SihjAWN4j09Jx2mz9iP/yVuFFeR7pqOhEOx6iiBPUJ4jvJfm7qwP4XfD+y4ZK1q03Sp1Nw81er8VnMjULoyi6N34z/+iLDsJTYoWohvsDOeXa8rgbnNdBaVv6oqhr1A1S0ce4ssS1iQ4kyyQs/INfF0qi/EmX0qSjiNwAbjxuZxt3TRGgZHCOEyxS8GuIVu4JZ75nLj4mW1jDvuim7atP0tgTM5pJ+UxQHpgork4Bj+jD5A9cAf7SIGUE8X0DM0V5LFAAeXSAVZZUdmELdZF+7X5HRdZ38BIVlqtZR05Z65YDr1vv3sRgMuPhr6O05aHZSonRc3AC58l4Qplv6rE4lb++Lru9/lCrKQBRSJ+JS8Xe2NrBe2qeVQrt/MjHHcSPSU524HRBArXLKHO8C9OF0fqry9/4s+vUDL+PFwtLGO5+GwJLSxHI32phDMmww6IQ4m6e1DvEuQuDT++qvAKgIebzxstI2IlOWQRRkybtMXN+Me9JSDr2AiXjP5bmB/9C6rOYfIn5as7G9roXTuGe3BkhK31sPedXx8RiN9xpTT+Eu2LYTwjZKIntxaKwrykbYvL+ev3Uf/fQLT1XYdwSLYZkEGAlnV1MfFjhNfgVp7aHdVLe1k6vcvdGsjyu3e1YL/Smvl6TeUJFKuS1U7w8L9uTc950UnWxtDXA6pz7GHKqbNC3V/m/rBt4dpOjCAgIEZmqpMBPKHSqnhDkdyOkF0Pf26wlNBDYoBWxpcoAeQvZSR0WkNaXqR0xK+x+XQE5ND+Qnodnf60AvfcitHOKBt+
 DYgbv1l/
 siW9HsV+6XGLMZPQNAw9B4kK1AmsvMSb2ax6kiR3kxgbZkORzeK1bWlrriYSV/MMY+TFlHSh4Rc2ZqtQTCG6V7BBgLBzk001wK06ohi3GC4T+uj4Fn7x5ZwEofcC1vyR84Bb368nv0CaJI+PtuXOzTG159dkolU2cJNE458uujwzYXUKnqdHIZwEyYu9qEJV8nuO/Rc91UOwcACusH0vBl56i+geARAKeoi+qtTDOkXFoVGbfs5d5oZXM1YfbJ0Ma1a7YZNh+SRo/FC4wAAmFQ205bMtvgbgTLBst7wzyx7364BtJJ1nvMtnih8QbkVwteC12mWXE+V6HYUsunwnNtIQJ+hu54MJE7G16UtsDXJcXaW2nxhxCmA4jCijwrau1VNoA1tWuXK9mZ5ua+hdMX/jiWI7/2ZSohExkuDskj1s6kk7jlTLUs5FPBH9XMbxN4H/Yiny3WFMBrDFGO0uXZxKzEwtzZBzw3aYD1ZT7yAXJkSLn1qg+CDI1SereQo+YucLbYuxa1mAI0ZFMvIbKRcIBv/TT7Klr1xyzN/gskbkW7S1JEw/JAadWWvE/WGJF0hyqkckZVdc3YczKybX2AZigK2ZKlye0sw6ckUaorlr0vmeAqh2TLLj0UAvQlaiLu0sLeC3UT2yWNrdoBb3+fNDxAE+FbnA4AEuQK/Tkm4wZDhkNoRn5diF/If+6C2qppmw+4I35HiiTeTQeG5NLRxu5iEBTeBlBb+r/dU1m/vVD9onZ6wxpbCpdd9p43Hacji4nc3p+ow/fxpk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi, Rinette,

On 12/4/26 11:15, Reinette Chatre wrote:
> resctrl_arch_set_closid_rmid() assigns a task's CLOSID and RMID. All of
> its callers hold tasklist_lock for read, which is what lets
> resctrl_copy_process() read both values as intended.
> 
> Each architecture declares resctrl_arch_set_closid_rmid() itself, so
> there is no shared declaration in which to record that requirement.
> Record it in the implementations instead.
> 
> Signed-off-by: Reinette Chatre <reinette.chatre@intel.com>
> ---
>   arch/x86/include/asm/resctrl.h | 4 ++++
>   drivers/resctrl/mpam_resctrl.c | 2 ++
>   2 files changed, 6 insertions(+)
> 
> diff --git a/arch/x86/include/asm/resctrl.h b/arch/x86/include/asm/resctrl.h
> index 199ca9af0089..48bf22fb6b47 100644
> --- a/arch/x86/include/asm/resctrl.h
> +++ b/arch/x86/include/asm/resctrl.h
> @@ -5,9 +5,11 @@
>   #ifdef CONFIG_X86_CPU_RESCTRL
>   
>   #include <linux/jump_label.h>
> +#include <linux/lockdep.h>
>   #include <linux/percpu.h>
>   #include <linux/resctrl_types.h>
>   #include <linux/sched.h>
> +#include <linux/sched/task.h>
>   
>   #include <asm/msr.h>
>   
> @@ -149,6 +151,8 @@ static inline void resctrl_arch_set_cpu_default_closid_rmid(int cpu, u32 closid,
>   static inline void resctrl_arch_set_closid_rmid(struct task_struct *tsk,
>   						u32 closid, u32 rmid)
>   {
> +	lockdep_assert_held(&tasklist_lock);

Since tasklist_lock is held for read in all callers, 
lockdep_assert_held() cannot check if any caller accidentally hold 
tasklist_lock for write. Is it good to assert tasklist_lock for read 
only so write lock will be warned?
+	lockdep_assert_held_read(&tasklist_lock);

> +
>   	WRITE_ONCE(tsk->closid, closid);
>   	WRITE_ONCE(tsk->rmid, rmid);
>   }
> diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
> index 5468367776e2..a5f66bf761c2 100644
> --- a/drivers/resctrl/mpam_resctrl.c
> +++ b/drivers/resctrl/mpam_resctrl.c
> @@ -332,6 +332,8 @@ void resctrl_arch_sync_cpu_closid_rmid(void *info)
>   
>   void resctrl_arch_set_closid_rmid(struct task_struct *tsk, u32 closid, u32 rmid)
>   {
> +	lockdep_assert_held(&tasklist_lock);
Ditto.
> +
>   	WARN_ON_ONCE(closid > U16_MAX);
>   	WARN_ON_ONCE(rmid > U8_MAX);
>   

Thanks.

-Fenghua

