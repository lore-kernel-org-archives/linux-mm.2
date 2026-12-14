Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 041EA606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 17:25:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=F8IsbqZZ
Received: by kanga.kvack.org (Postfix)
	id C64376B05B4; Mon, 14 Dec 2026 12:25:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C13676B05B5; Mon, 14 Dec 2026 12:25:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A8D226B05B6; Mon, 14 Dec 2026 12:25:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8821D6B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:25:04 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 13F77409BF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:25:04 +0000 (UTC)
X-FDA: 85543264128.12.317F231
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012015.outbound.protection.outlook.com [40.107.200.15])
	by imf26.hostedemail.com (Postfix) with ESMTP id F1469140016
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:24:59 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=F8IsbqZZ;
	spf=pass (imf26.hostedemail.com: domain of jhubbard@nvidia.com designates 40.107.200.15 as permitted sender) smtp.mailfrom=jhubbard@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797269100;
	b=CIt+wTl1Zj+DzoCu7IfPJ45I1BcEisdZmxFfJ9DBPd/S7Rv+UEwHQJXdIZoAF2IF5jY7Ru
	9/nzkol3tAjzPX3pX9NipcbuNYu0xhRQ4vrBalLvBOBc7sWFk97UgLZUHYmfdF7Skg3xY5
	O+8AroP+AKXhfR5xcA00GKHMxBWAma0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797269100;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9ttQK8ZSfj9pRo899QS5rVG9Vxfu3ONKk/uEibo7x1M=;
	b=c0D7GLPQafX7RQlBS2qJPk+lWBFl9ow3SKduVlQJyQLhgpnM4YdZaLgX6NVmOhhTJpBzve
	EjegU/0MjL9FLa/nGFEdgFDbDuTwXTJT2mCopnSXT+wTa2ScQQ7tJ1RuQd5oSKp2IeuSB0
	bLH77nHVDJEL9r54KlA3Sev10ms3VhA=
ARC-Authentication-Results: i=2;
	imf26.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=F8IsbqZZ;
	spf=pass (imf26.hostedemail.com: domain of jhubbard@nvidia.com designates 40.107.200.15 as permitted sender) smtp.mailfrom=jhubbard@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Rwfq/TJVIDO/eV7YdasGjaeAA9Ix39ccnq3aQUS2ol8t2m4XHqah/quFULF4bQJilhCX/1QVZR/mGzWxfIEI+VbOBYnVMHs8klmI7xFKfsFNoNhup37BMGGycZ4D49/MGpO6lbgnq2K5XPQEYhB2OVF+mWyLQxjofXzc7Y4wcCsgqlK0eEGQ14gs9pmluz/AYfQeyEr13+Oj3Oe2u6MGmyZcYiW0mnBCqxfplwmfZNQrBxGQdGAqsDKuV2TpzKS1PkQC0BkBj0vDa1RMrHTnotXHhI3+U6DIddh8r7SfX1xE+bkChB+BkoZP3J4qFflNEH/ybh51sRM0P1F73Y+HRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9ttQK8ZSfj9pRo899QS5rVG9Vxfu3ONKk/uEibo7x1M=;
 b=i5Gal7iqcIhaAKJuCZAXjZFL6ow94M8Fkq2f/sqJ73JjQwb3Z/KE4uLvpNjtjF61gVD6EJhDfErgR9PX2XlPfNkqhGVyjqC0Q6+9qoFHZU0J8EX7r83UlOPTp2Ya+6aKzFdkoR5g3nsJlCfDM1qYQHkyqaFeq+Vu68SFPjQIJ5XfC+NTS430ilHxeou7YxmstrKkbzcACQekjYDeIhJApXohTHDUg9nMG6zvQkFn/DJSjVXFoGqx/4oEDyVGW6HPdhBcSv8GQTLIR0e40ffqDMrxAub3NFBeojHPGXv+BxsCE9y5MWcy9bv2yUhbohnP0hxrYRb7MjqEnAEp/1AMVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9ttQK8ZSfj9pRo899QS5rVG9Vxfu3ONKk/uEibo7x1M=;
 b=F8IsbqZZDbqeLix1DEn+TNX8zOvmLQiQbb+GbfrS3+wSUy2fWLUb4dyn6VSdtjxX2t1KWE/xr6kmCvfYVgwIczIVc0w+PLKNXzt+RmpT9DQLIAe/Omo4Adm8C1dRhp9bI6RrOBTRYR75Ilnp2Bu1YciE55CquSZ+zZS5akr5rQ8bM4T5Tf7dAkKgzS4sKtwbeL6NupA0p2N3fyDRbgngl3gn/K/Prfy2L1vbrJU9RJ+kWhAjZPz3peauRMh07iHlkd+HxuMs9Tm2wu+D02S0yAhdWDvTriI9kE/ZEVHPXe0FlU+PkCNroJRm6TP8buwOpeZ70np8j6iJ+zawtaI3Zw==
Received: from SA1PR12MB5614.namprd12.prod.outlook.com (2603:10b6:806:228::7)
 by LV9PR12MB9759.namprd12.prod.outlook.com (2603:10b6:408:2ea::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 17:24:51 +0000
Received: from SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6]) by SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 17:24:51 +0000
Message-ID: <6eb7c6f5-5c66-457f-9e48-8ec4a00178c0@nvidia.com>
Date: Mon, 14 Dec 2026 09:24:50 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/gup: don't return -EAGAIN to a killed task
To: Matthew Wilcox <willy@infradead.org>, Chris Mason <mason@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, linux-mm@kvack.org,
 Andrew Morton <akpm@linux-foundation.org>, Jason Gunthorpe <jgg@nvidia.com>,
 Peter Xu <peterx@redhat.com>, Mike Rapoport <rppt@kernel.org>,
 Christoph Hellwig <hch@lst.de>, Carlos Maiolino <cem@kernel.org>,
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org
References: <20261214091555.2661-1-mason@kernel.org>
 <ayAUTgW7CfRllsxI@casper.infradead.org>
Content-Language: en-US
From: John Hubbard <jhubbard@nvidia.com>
In-Reply-To: <ayAUTgW7CfRllsxI@casper.infradead.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0010.namprd03.prod.outlook.com
 (2603:10b6:a03:33a::15) To SA1PR12MB5614.namprd12.prod.outlook.com
 (2603:10b6:806:228::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB5614:EE_|LV9PR12MB9759:EE_
X-MS-Office365-Filtering-Correlation-Id: bf9a113c-fecc-44d5-c873-08df5a07295e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|10070799003|366016|23010399003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261026121527099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	c7RtHN6dWB5A1k+c9Cw/eQ4C+ihgTodz2WfUuAyYSrFIfQ77/KIQGDK+3Vd25KjiD4cq63MfDB1H7uaH18wFgQXj4WocXAnVyVutGgPNcrAZ3Dy+YoHpCrQKbiO4YBPc9s0QA2msJFmZ8drSz/c1pYSl1VTW2AnYY2umn2FpbdSmjj8uSvLcsG75uJjZmnjOIffYfCT0jwo6jTKTiMoHWSW0d699LgQbWy+h6bdO3WXHg8qaub7o4XUeuGTL1qEinDeYwDXDMXzRy9FNbdix1npHoZ7FhGqLiSbobcp02Wx1baisuNI3bv+ZJ0xWVrypXgoJNJCzLCb4gb6+kBoOReYidSCZeK1rvTF7EVDbeNEzpnJb/DRiQ0HfgxVHxEkBByewwez3L7s1Dbv4pH2R8bmv3h9X54xUcPBzEDFkRU/Lr+ysb1uxYHaY9Avh11A6LQMOrzA8EqeRgeK5zvgwp/sp4yj7sAkTHBp03dIg00kFYZSZ2bT+AQOeJ92MCuR/o4VSh0l7UzPzJAFdmps2Gx5F+Js/G4SPdHMtsO9V+AWTfJOeQR8mguu63nw9SNDutuLLq6QZMa/+s6Jt3rWQQ4GsMMp33KZGaWrrpvE2SxGmdyHh+BUfWo71QpvDaHXxZqjq6uCNgsrsLcERxNOLuKPEm7L3xPfT0H6y/cmKGmM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB5614.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(10070799003)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZCs3ZEJSQkZ5SXEzdXJ4emhocGRXRElQdXY0dUtJZUxRR1FOdnFYYXRBZE5r?=
 =?utf-8?B?aHJmcnFMVCtkSnk3WnhSY3k1ZUJHb0dXKytZYkJOdkZSRzlQNnIxZFNsM0li?=
 =?utf-8?B?Z2krOWVUeEJWVFBaanhaNUJTeS9LdHM0SFJwOVpyamRVMUc2WFJQNkpTRXVP?=
 =?utf-8?B?c2VCT25hN1JuT3dRQjdGMlRqKzltSS9wcERLOTJqNGlKMDYzeUpiVnRBdVpz?=
 =?utf-8?B?NWlOUFhKK3lHU0lBU3hHUnF4OVdMY1ZVZGozdWRyYks5b25MczNiRk1MUnR6?=
 =?utf-8?B?bXpPMXlXRDUxRklFV0FSVThUNnFTaVk4b2FSY3JXNzQxQVZtMnpUMUVLaHBk?=
 =?utf-8?B?SDBGSHlUaThReCtha0NoWUZpcG9nT1RjNktRWjRnYUVWc01HTnVsY0FHUHFW?=
 =?utf-8?B?VlV0R3ExRHY5cVQ1emMydTNhbUFDMk5CdC9yQ3JjY2ZGMitDWVBJc2tibldZ?=
 =?utf-8?B?cTEveFllajhIcW1WUnFlRWxVc0dhc2FtNmtZY21nOXJoT0RiNkhPVzI5WHhM?=
 =?utf-8?B?OFhmdVd0ZHo4UGROVGFydFAzREp2NlBLSDRoZk1tNVdYMm1OVTg2dzF1bkUv?=
 =?utf-8?B?S0pIazZMc1ptYlAxU1dYejk1dGR5KzZQU2pNWGt1NVh2blFBdXFUMmd3cm1w?=
 =?utf-8?B?bmdTc1NKYTIzaS8rZnlWSG85RzE5NlpoQ0V5Wlo0QUFhOHp0MEJRQjA1OUFO?=
 =?utf-8?B?aVFMdzVibmJyWlRycVNlRHdLZld3bmErMzdqTVd0M0tySnB0UlN3ZzVYRDFQ?=
 =?utf-8?B?bnBaTTExcWFnSXFmbTArekhzSXl0cTdXeHNITUlPUlhVc0Y5bEFNT0NEY1ZR?=
 =?utf-8?B?VUxjZmpkSnRqTWdHdDhrOCtoYW4wckM1ZWU1ODkzbXIydG1nMktzTEtZTVdy?=
 =?utf-8?B?NFVHQWE5bVhLdVFnb1RMNEZ5RnlrSXV4azZ3aVhCL0hiZk84RjBSN29aSTd2?=
 =?utf-8?B?K1lZU2htTmM2YjFRNXJtQ2VVaVg3R2p1S1J6YjZiWUVrQVptRjhXU3BEK3p2?=
 =?utf-8?B?czVVOEJJNis2RExwei9Fa0ZBbnF0R2tNS00yancwbVd0b1I0NDFWS1VuYS9u?=
 =?utf-8?B?YVF1Uk1jZU80cHIwc0dXS2VMTWJlalFyTjB5QkFacU85Y21WK2gxZnZ0cjlI?=
 =?utf-8?B?RW14OXJ4SkRaY1hKbE8wYVV4Z2tBT3pDWFo2TmRzWFc5dEd1TWQyNC9wbHlj?=
 =?utf-8?B?ZW1xK0NTRUV2MlhZd3ZGalg2R21NSjBNWUVlY3g5NEtZM2NQZ2I0S2tUam9S?=
 =?utf-8?B?YkxkU0JZb2cvR3UvYlp0VEpKUG5tOVFub1JVcVlleElGbkIvdFlFMzlXVzUw?=
 =?utf-8?B?MDkycytWQUVuTnZsMWNaWllySkd5L29vdjhIYWtVWVFLdi92Y1FlZ0hra0Ir?=
 =?utf-8?B?Z0lyaXFkOFNJU0VHYjRWUFU3L2tvTEo1d3YwanJwNHZkMFNXYmtyQUlEOWUv?=
 =?utf-8?B?NmZWeGVBQ0JyY0ZHZXd4cVcrM1E3cGRzb1c5STVFdHB1aFlhTUlsVjQ2QWNk?=
 =?utf-8?B?NFlxaVBMeFM4dU1FTldpeHlOM0oxZjFIL2IvcURUU2pxdldmY29UdEpBZjcw?=
 =?utf-8?B?Mk41ZkY2Q0J0UUpCcThxekRtbmxOVmpSMnZqTG1HQ2NJOTdHSmZrQkNvbGpz?=
 =?utf-8?B?dW9GVy93ZlJrYkREWExnUVlhT0ZvaCtpTjRsbEhxR1dCeDEvY3RyTTBaRS8x?=
 =?utf-8?B?M0hVS3pUQ0NFV2lCbVdEQm9RWk5BQlo0SlpVQVdQYXRqT3FsQ3daVStMdE8x?=
 =?utf-8?B?NkZMRGRwdnFHUHp1SGhYUDZJVWt6ZmgvcXBnd1ZhUUZzOU5ZckNYdldYSENS?=
 =?utf-8?B?OVg3YVQ1eXZodXNwNkVhZkF4NlAxUkw0eFBJZGdoNU9kbW9jc0UxUENBRjJq?=
 =?utf-8?B?ZFpHOHBGRHJvbTFOUEs0aU5WWENxbDNKL3EwT3pqUFpHUG9vaEdUNFZBMFlJ?=
 =?utf-8?B?NDA4MHdDb0s4UkY1WGd6TjJPcWVMTnkySDRBZm4yVlUrb1hkK3pNVnhPR1lB?=
 =?utf-8?B?U3d3eTFtQUo3ZUdiK2ZybWlqazl4eXAyQmVNMmp0QmE3M3RDZlRmRWU1ZHEr?=
 =?utf-8?B?allxbk9tNEN2eHFIOTFLeHcxbXd4cnk2S3M4KzVDTlpwcktGR3FjK0luc0R6?=
 =?utf-8?B?VEJCUE43UWVQQUxidG5IQnBVa3ZYVlZnM0x2QlRVa2JPbGQvVkRpYnNUQUh4?=
 =?utf-8?B?a1JqMGlUUHhFQUlJa1kvS2JuYkRyd0hCNTlsK0oxeVB3UXVtTHhlcTV5bzJL?=
 =?utf-8?B?RDAybWFidXhPL3ErKzMxV0FvS3BrQUdUMGthTzZ5ZFg4SUJsbExHY0VJaEE4?=
 =?utf-8?B?aHQzenI4anlTUG9nbHhHNHFzd0hhbUdqTnVpMHlVNlpXTUhOSS91L3pGZGd3?=
 =?utf-8?Q?KWtsbon9SFik9FJQ=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bf9a113c-fecc-44d5-c873-08df5a07295e
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB5614.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:24:51.6921
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: w9wkNTqHT/ixVD8sIV+Zbp1VK3BrNSzbMbbsVnmmbMzEoSvOCBXWY3rpBcSVjEw7WcslL9iYA+ZynLvBfFNGJQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV9PR12MB9759
X-Stat-Signature: rsmpzdce6kenrprmnyx49fmqiaxgh438
X-Rspam-User:
X-Rspamd-Queue-Id: F1469140016
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797269099-576954
X-HE-Meta: U2FsdGVkX1+DS/W4XMGPz91DJKPbhknojTpEm5xO4g+5paBKKe7A+E3fATevppP75EVy0BzUhtwRrLoww93jimzCvCwek/QhH+YvTbIYaLeiajk6tabYafs9VpriiIv5pUTnGCRoT1BxaObCfIy3R4vvYUmrhbI78EHTxCFko8Ud4SEBKP9kC5bN0FJD3NBxg8MXiVrPFgo3551ak++vt1Nsyjh4fYxsQyoKAU1VwxiEWau7kJNZ7HZRzH5Jn4YxpDzEzQfW0VQlqB8DCZZWVGgjmz6TS+/5AwZ/rCi+Uhyo32cjtz1YPaobs1dq/dXZA4LMyXK4mvD9HG1E87aU2ff2XwQ22zc/sd0ycuFrDqrBEHjpd1cH+GvzRQR1eOxx65ke9CG8TDxVKyrKlRqfzIiJqDMTtEugaWOM5gLAhAzA2XspqhWwIdgImCr1B33ftLAibbXZuFno7qQt1pI9KYK/ydzGtZ5YuSEiVVXuEI3iajZ1RlZE/36ijjSpv1tuxS1v1PiVcgN8eXyqp9QTED/o4Cwg7uM0+Qw5hUitNc7BjbeJBhRX3eJZQoeFZvAgKPJll5K/JuZACQrB06pjLCabgPK6b3RVARtVwuY+mw/qfqoADB0InxC+HL8ysrhCE2T8Qlxe6yHknBn8careG+w5hUrAg/knX98IHt5AXQlceCVcNIHSu+Rxl7NmKw0h3OiHtFKAoQnRRh1K0ENUsfKsc7zJ+6WdiL9bUVymwewBeIJMGE4zhc2ZbFKt6unpYxoNERRbVkp902PVYLWYh2au9QItJzffp0MOjww7K+gLXLY8Ghirus6ighD21Y3V6qtCZ/7Xd1ay4RbMhQdxmSfYFr5P8EH2Ii3keQfbgpgh9HXgvdrLh5RPXWDFZmYNyJv5X0EHNkNO+ybgp1zjhePV7nI/WCu1eZ7paqUMAC2qozsPs4X66DVJNqlFlgUopAhLM2L1+Tme9KQhtVh
 dnxhB2h0
 sel30nVmxXqVR7W/IzZw5tXX7r0Vj/NVDK/mNiTMNFsxSEcfqbev3g3C6UP3mrNQq8Vi66N6aFt3CorpnER0OynL7AX09Ngb7K8cIh4FYE+4G5XVOB7zGeLy/s4YV+wxc+R3DulRngpY3Rn0VP4XcIXLKVonPyZFSapy1ZXPDMX8xcMNZGnKvtaHT90HGqbU8ADX+uxUedcYqqYL1a7yeiIvb+jxMYzlxqdqs7qna/6RAjZXgYqB6+i+UJvLVaPJLfUGuURSIUlfOszy2Ma4KKBG2AzsbrBPmMBQ79t7AamncxHBZD71vt+ezJnCt/CQBJKv8a5XH9aB2/fDbs7GOs/06kmrzlHuI3e16ixij2GcP5pW3YB0TLaXJBZDXn7+PQUYTaN2iJRhV8W5nvTNygsJMyu3qNt96Fl50IQ9whHrPSTyeHauYoacDebW9c1439defylOwnalklT4g2wOL+UvjVhZa8v69A74Dm69SkZJp1okTfT+AZPFTcmYxcDt+nwAZPWlcMVkOndZb9nI7r0uMOBjW3+ODLvEr1x3jnzs3GX5twO6cGvK8J6Y/rkr4QIG7bMuRiidsdL5/v+ijU4Nj8uv4yRMmoPLlVLoGeFKlJFhW7iL/RxM9UHIFr6Tx0cexaL7J6ipeO/EBcj8Z3+MTjnKqJic+wUcaTX9W+hBiVAk5iJV1BJGhISY/wbauUfEiQ7aNLEltJZ2Ge2rfbJrg6y8Pf13wwcEQUHW3GPiotRxnatvZf4GTKAptEpeXVfE7hZ6ERnPfFmON1evejhBg8g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 8:07 AM, Matthew Wilcox wrote:
> On Mon, Dec 14, 2026 at 09:27:12AM -0500, Chris Mason wrote:
>> @@ -1679,7 +1679,7 @@ static __always_inline long __get_user_pages_locked(struct mm_struct *mm,
>>   	 */
>>   	if (!*locked) {
>>   		if (mmap_read_lock_killable(mm))
>> -			return -EAGAIN;
>> +			return -EINTR;
>>   		must_unlock = true;
>>   		*locked = 1;
>>   	}
> 
> This is a perfectly good fix, but it was written this way because we
> return a different errno from EINTR.  It would (I think) be more
> idiomatic to do:
> 
>   	if (!*locked) {
> -		if (mmap_read_lock_killable(mm))
> -			return -EAGAIN;
> +		ret = mmap_read_lock_killable(mm);
> +		if (ret)
> +			return ret;

Yes. And in fact, that's what I *actually* suggested [1], too, for both
locations: forwarding the exact error, rather than presuming to know
what it should be in this case.

[1] https://lore.kernel.org/all/9603d0b4-ef29-4b14-a2e3-7f25a6a3462c@nvidia.com/


thanks,
-- 
John Hubbard

> 		must_unlock = true;
> 
>> @@ -2013,7 +2013,7 @@ static long __get_user_pages_locked(struct mm_struct *mm, unsigned long start,
>>   	 */
>>   	if (!*locked) {
>>   		if (mmap_read_lock_killable(mm))
>> -			return -EAGAIN;
>> +			return -EINTR;
>>   		must_unlock = true;
> 
> (ditto)



