Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 165AD606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 17:36:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=UuKjfMpl
Received: by kanga.kvack.org (Postfix)
	id D9CC56B05B3; Mon,  7 Dec 2026 12:36:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D74736B05B9; Mon,  7 Dec 2026 12:36:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C636E6B05BA; Mon,  7 Dec 2026 12:36:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 637BA6B05B3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:36:11 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id EAD17140982
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:36:10 +0000 (UTC)
X-FDA: 85517890500.02.93182DD
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012041.outbound.protection.outlook.com [52.101.43.41])
	by imf18.hostedemail.com (Postfix) with ESMTP id DF1721C0015
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:36:07 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=UuKjfMpl;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf18.hostedemail.com: domain of ziy@nvidia.com designates 52.101.43.41 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796664968;
	b=S9pm7lr+3ZYsZks+d1p1Nd+YR1wmpqlSLMSWy2qZ3zgWoGju/Km9WExH62F0dmFIofpG4K
	5lxWykpkKZbbd3Rocc88Xn75p51Ml3UuoehWqXZgz0Q26cCHJ27XNkX351eldOSpwiK4c8
	aIW96YLR737MTyv6nttYl34dp7r76sM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796664968;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VQnEbPyOqARDlodeHqhv65F27Fz0A9p3qo7qU8/hAyQ=;
	b=Uj5BuGChF9ZiIEEzsR4rdyMa7A+BrUluTwvs8HeRuDXDZo+pS/no4Tdh4VgX96BaM3D7k5
	c48neBtyjprQyVhfznpXJgScOg1ci9DtD7Teauz0GWiCUUNnCNcdL55PZS0w+rbdIrWAoL
	RveVHc7KV2ro0rAwbCL4E0c4/XsmlI4=
ARC-Authentication-Results: i=2;
	imf18.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=UuKjfMpl;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf18.hostedemail.com: domain of ziy@nvidia.com designates 52.101.43.41 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YXAaerlrqqmfWz7S7go2dyPmRC5vlMKwqcS0WCHta9PDwprHadI3rJZBdDELSFSqjma1nR34jfDJAa2wsp2rCtO/s6E5aooeinFsKu4AOzR7yunv/5fSUeaQrZJIWWHomguADSUJw1baRCVlFyR3rZu33yNegEeGazaoTXmbm0nWe1FxqCov5473HjGppagRjo6Nmj7OPxgrRY8Uz4DDw/NHNPiw8jVt22zk2sddR1jNk9TP5bsNQVRVDReEohfGX6XEJ92Ekxq0iPjWiWBO2eMSc/XmaPJoQBkrKOwIoNaBaLqZxmTMenP0NKuAP+WkfVwrn+QRRa+pB4/+DdJ5DA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VQnEbPyOqARDlodeHqhv65F27Fz0A9p3qo7qU8/hAyQ=;
 b=KRWbOpil3gzKNoYSSfCcJOjIYLTbOfNbJ7UqW1HB+9cwyx7u62JneEvMJ+tPcJeibMKmHhh5F/Wjt8g3ph2kAT6OSHls91Fv9IZonhDnHq7dAKf1gq8aox0GmzKsxzNck35ZE641CoDATrkyjopdBmMNmJJEwSv50LvF9Zb0H79gYT83Kig3vf7Q+pxMZ5S2LQ2GakPQeVmhXYQkYxRmA4nJlsvbKfvR0R1bVql16BrKwTkEAsf/eEwbhox19bAN+SsgiVq+cNDcmB45NzwSHs7bAt6hbxBzmvv89zgDeyb3Vx5W8h1ej6DSbArPflNv7NndftnAAHqQYvMFqgMPWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VQnEbPyOqARDlodeHqhv65F27Fz0A9p3qo7qU8/hAyQ=;
 b=UuKjfMplSRO6FFsPbyFH4H7YzLwCjOQ9pPhEn5OaLSe1i7iwMGiW8dHJYSuBmwd6VU2WUh6OrgMVqAR+1gTEIwHFyMIBRh1L7oXTf1CJQ/7XPx/BFhwpghOpWZdUaeYpS0X4xso9+JJDl1ipL0lqoVwHc8yJOYGjNS6qnpFsKkt2axjYVFXrTRy5JlZ1tjGo5Z890o/mp/vP+9kjYOi26HkoNyFr06VPp1Msf9CRz/zFYeRzOQn62tt0nUlC9m6/hlzil6q2IP+4bojwt4e8pWPqj7+KlnGCfLk5fqfhNDcS6Y5xgn1wZKpaGoawyjY54kJJWcvEwST+DJWSat/tuQ==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by IA1PR12MB8588.namprd12.prod.outlook.com (2603:10b6:208:44f::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 17:36:00 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 17:35:59 +0000
From: Zi Yan <ziy@nvidia.com>
To: Lance Yang <lance.yang@linux.dev>
Cc: david@kernel.org, baolin.wang@linux.alibaba.com, liam@infradead.org,
 nico.pache@linux.dev, ryan.roberts@arm.com, dev.jain@arm.com,
 baohua@kernel.org, usama.arif@linux.dev, kas@kernel.org, ljs@kernel.org,
 riel@surriel.com, vbabka@kernel.org, harry@kernel.org, jannh@google.com,
 kylebot@openai.com, akpm@linux-foundation.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, aarcange@redhat.com, surenb@google.com,
 peterx@redhat.com
Subject: Re: [PATCH v2 9/9] userfaultfd: avoid transient none PMDs during
 UFFDIO_MOVE
Date: Mon, 07 Dec 2026 12:35:57 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <3A3CDDA2-E777-4A06-B9FB-0E0ABCF352B1@nvidia.com>
In-Reply-To: <20261205054521.95611-1-lance.yang@linux.dev>
References: <20261203-anon_vma_uaf_fix-v2-9-3d4c746e8839@nvidia.com>
 <20261205054521.95611-1-lance.yang@linux.dev>
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: MN2PR11CA0024.namprd11.prod.outlook.com
 (2603:10b6:208:23b::29) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|IA1PR12MB8588:EE_
X-MS-Office365-Filtering-Correlation-Id: 202c88a2-2473-4825-7b35-08df54888e78
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|11063799006|4143699003|261009223027099003|18002099003|22082099003|56012099006|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	j/+EVXyKif8zMA/BvPtTcrLvA1flr2RCfpcbOPttQ6L18KBv2yEJ+p5k6REwx/aBbNaW4aQ3sEBdocj0NS5UMVfa6IM0JxknbLiujicso9RbA5gV71gQq+Mw7rGTP9aOF5h3huIRfd7QRX9wHvThpPRGL3kFBRuqYTXVaFUsoeumxM3ww7xTngDBsmdA2TPa4f44De/MyNLm3gf9gFAv0SIZPjx5MOLKOG7m1I3y5vzReKYHJ2sxyowXsRV1vaM2fEh5K3Yb6eF3btUqauHEv5Lb4n2PBS0gj12dIuluEgKrTliXmclSy/yulU3RSTRFtDf7zQ5nTct120BQDCQ/jl7iVGY9EDaDX6imA0hbY3UBzgB1ddo9Ue4QdFYAc5at8D3xiDLwdhopsAzBbUnyiZTjGBe2cPfhmJUnbl455CLcd/xS5M228fH0n7h2KdoThR4gVOu7pDa3y9miqqRfsQAw+bmHrWRa2nqnhwKvbOYOf+oci8saIgk/7IbuUz6lanhoO3gjANmsfVIv7tVHEMfgaC4hPMuIG2nygjyeKmL7vjNKOkjBf+/CFQgvf3XUBpibZYn+BZ9qbb89ItfHugpydIxXnM3Vepk5qbd9IpEb/XU/Yt9toDljpCbC82VbycLy0jnwtpY5BxZHtkdFNXbi05OzVTLymadub0D1CfE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?zjuJGRgi6gU144bntXiUIa4a/EM9mdHT3LSqnlXyA72eTvITNl1JUpIxn0bP?=
 =?us-ascii?Q?R1CxIzI7E3vdK8SyMWxoEyF/hAB9w1eDWMTh5JNgvaJJ5A7CqWJkA23yLFc3?=
 =?us-ascii?Q?UQau+ATgCPShp8LJxgVt7V4OqDmJeiWD8GlF6558U/E7jruHXa4CEBuihqu9?=
 =?us-ascii?Q?gh8/laM9OL9saV5hV0miasDjsYSyJpNo4q+SPdbk2f4KPUv8yUgih4Jq2XKS?=
 =?us-ascii?Q?n/q2TDB+XJ+t7f8ZQ3MBT7GHBHCOFRZvaNlu0atyLGHRysCv+sJvSVGNQqco?=
 =?us-ascii?Q?oiOF0bPNBTkLEtS6+NhhGxCgJTDxPwcRfKvV5ZmytnqiDUINJyrVhWO5a8iV?=
 =?us-ascii?Q?o3yRhSAKWlhxJx43L3uKHre7Dd9PWBgQL8SQQEs7VPZv+/dQAkinWDy4DnHC?=
 =?us-ascii?Q?xGBJiqIuNKFJSKN92S/fn0P8fyzOWbY26PFgIGRpcBY02rDq5V83BOEpNYKz?=
 =?us-ascii?Q?n1zQzcys605Brr4shURp+VSNFFXI8vx546XUiXXPO5Kddqizeku1BJiviDTA?=
 =?us-ascii?Q?COBx6IUJbbXMgmooYfJ5ka5E5G9dLhMxsVQGjmyE7DEg/1iWTTUAsSPHuTF+?=
 =?us-ascii?Q?0g35sQA9wnBsDYs/Uak0FfGrl/q28y4OFhdVqPMvrKvka0V9acI4Z99+14Fd?=
 =?us-ascii?Q?BwAB/eMNTfvm0ogaOaFikPMMHVPjio1dwr697KW2ouCSeUSR93ADPZsqcI2s?=
 =?us-ascii?Q?rTz+ep9byI2zfYv+lk7sfIB5i23OqdYae/f2vNe3ikHvYVeGt2vwPtAARA7E?=
 =?us-ascii?Q?rmk3rHtNWbcA/yrceVW9RbLLhYF+k82fRRcPXIqWs1syKng8w8OvNrRZed64?=
 =?us-ascii?Q?znBB8oSSvxv7VimYfiFahLCVI97Kk3yJ55qLZkbQ+lYzixRZck9C6nKAKaUN?=
 =?us-ascii?Q?F55wWYtB6nToKAs+Go/FRcFVGETOUPjr/FPVc5OCacqS9GkdUxdhU8/8kb13?=
 =?us-ascii?Q?uzvSkSqMf3IKB0jUbRkN6ET05TXovXCm1a+6uPuWrkkpuoqTw1SKKzyITN43?=
 =?us-ascii?Q?ghJs/1SjvuQFLalXzoUy01BYnCs6AsWxb/mTs5AMJZGu9fyeXKDZnllHglXF?=
 =?us-ascii?Q?5/yzxYgwUf35QsBRL1edZAgQpzGpq+xxZ/OZdG83ghrjT0MNbmF100d05Prl?=
 =?us-ascii?Q?crK02y85fZs1lB4BuXfJz7MnQl63jWoMWHKVUxlL7hg3CJ7RyJl2A82+fjru?=
 =?us-ascii?Q?S8eCynZLh8JJGat5ozTUYjV0LvaiCWKnm8BpZuOJkh8LhoCN6Ca+NMQumrWM?=
 =?us-ascii?Q?vcd+saQJJz/eDra3w1iNy0Bikjso/DDO7SQz5EqnfrEVK5cqWtcS7kS9QKf2?=
 =?us-ascii?Q?r5vCgPmOZtVIyDcORsK0pxv3j6/URPcpM5/j0poW6n5nPwpFfBV2rocusnRl?=
 =?us-ascii?Q?K0jrUVt2BD7kgYwaDm74ZREnVJQNYsrRzRERz48Fw3L0qEcWLBuSQmU+cBjV?=
 =?us-ascii?Q?KbQvolR43ejEm47EMk3ldgy526f7qHB8dQBrfCwe4b0JhqCwbyOeH1GVnzNG?=
 =?us-ascii?Q?lQGD9xt9adEptpqqRDyd4gvh2aki1UtakBWh/64S3/2E7SOyyAtQYYqtXgq3?=
 =?us-ascii?Q?6YR9Y7lDeWfgkUHG5i1+8keLELbBUPYIcny3dNiLhbM0SBGJXsrcfbw6CvtB?=
 =?us-ascii?Q?S5kOwDA5A62zYTavAac154ei7r97Wqn8CKZ1Mp27mCZMfweC3CpBrUtS8dFi?=
 =?us-ascii?Q?imp3QCmSdjD15vi12F28TD00OLhIBXnY/zphqhOwbzZ0YOsd?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 202c88a2-2473-4825-7b35-08df54888e78
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 17:35:59.4248
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: h74Psuo4rySy2WVtQgxdF9B04D3CwkuWh5zckiV3TN57bzHhN1pKCIzcTsmGqiII
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8588
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: DF1721C0015
X-Rspam-User:
X-Stat-Signature: 5zby8cxz55y9f65og1x8zwzuagg187eq
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796664967-369973
X-HE-Meta: U2FsdGVkX1/7jLT3VwvAQHcMRklrJAXVdi3/5E3knWJ+/H4T41s1MpJA14Sln1/ztJaSyy+It2G43QYJXiSV4HFJDu//YM1lXk5q4trx+hStaALgmwq3QphMf9Z0OymLs6H0uVwsMVW/iXSueBqjitrAhPc2oDxWfARqVr2IR0x+xzgOhB1FEjdHwfGEsP2Z/iFC+NmnIwMuaA4g3nbSh2uCtWE4QV/GBhhl7uox7uPg/IDHxWnimFYwLERlDNWAfVJY1p2Wj5u76Tew/s66FHQqGoltHK1Sm3+9lRaG+1y4US/isPLdscWkxkla7SlgBjv4+T0/PDOCdeCPJD5P6DMWWyXJPTjHflOfgdo/V+192HcRapQnrMdwOKxdc/OZ2yYuuXqlOnZwtLuyqd6V1GIbLM3Kl7uwRYOv5QqppRK5vZl8Y1duf9KXww+km13eY/4jthvTWiQub6ExuHYAQIdXCEmazJXp90tuc4hn5mr4ZNDBBsVl0T0VbkhkBMtk+FYCQtYWLKsY3dJ7CzHoJOLf2QtOxCG1anfGHO0cyV9BN3k5qWwBa4/nQyACoKKgPIN0nsn9gbNWijjSVIYSLqkt6Pa8Q3D8u6IDZ8qYICVzU2K483651fyiJzh+PxS+XkfNJNROHX+KKVIQ5+jr+eU6WJWDuum3AqcSkvZyjWZuA3HPInI/kqYhe/AzmpFkjy1uNhq163g7D+6xN92NCVOn4rwbNDDEcozMEqSbo0x5jnrNXTVCo5xGzeJZyXeZdLduTT7Y5ys/99Z+SJ5OlANL9g2YwfT70cV6q2AhRQZEzlbRpgZCIJa39nBVa94jfxCS8ENfFEf61B1Zh/9aa9mw3hpyxJyfhhoas8M29RoYvtJTZvkkTVOlfAeX2ZEKlKL5u2z3bzu7+fiyPB42z/xITc9egrZSaJ3ZlNXehZEThgFANBfT7B0YFn566g8A2det+4yaiEU9RAjW6Pc
 NqHG8Ofw
 oGjzrqkQlZjwL9A3t6eyXFcgj5tfxaSvHZY+77LX22AT2Lpu3cNCDF6b8aJqDDZxn70zBTu8TM+OQmbJSmxkVGh0HcwaTDNJLnIxIEomGYxXfoagp3vLoAXFoKZB8vaHeHk07Oxe262kzfFooGp5zoSqCWQaM6IToFkF8G0jzCoTRSMgvf51uURPeAnoyRQJXz5LMc8yZltmCZJQM6UcdpldTm7StOUhnw4K/YXsc+w5DiI4jq90W4JH+6Yiwq2N2u4rOmJqlKK8VzXnlxAOw9iugRr+/Y9G3c+P4KVTrR3CvHGcjJvi1e95bkKEnJ/klnZqENiONDKDCs59YqombeniDAXTjQhkLOyzpS3dbAtJQAKXCoZZyeDfH/lsl8jjlgH2jWDeR7s3jWQ2wtgBh7tKhNl3QN2cxEA50MA9gipBSgqWNFYBUqzFdksdt5EhYZOKTaGWfp84hBG3hs7T4nLhAECbRjO3Ay8hfwQ319Hg03MTZnBINnOWeLBHRME2vmwGZxPT3xyhN+EF5v4/J1e1Ubc1rdpjwho7BR9Q4m8cFnZUOX2j4AeLeLROkTPzxjRc+MlpZT95BJs/N3zpB9F6cnsrTg4WOYxBj7mL11GCoQGs/h3akkSYmcEvpLx2MxbUyARNB/AkOXIxpleXd4FBriZixZX/mdRJynvEz44btRcSg1jw66i0zP8rU9khfDcEHkMz0fDoUkcboWmk7Ys4Rdu1g3tCNx/0TwJQs+TFBqWQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 5 Dec 2026, at 0:45, Lance Yang wrote:

> On Thu, Dec 03, 2026 at 11:17:57PM -0500, Zi Yan wrote:
> [...]
>> --- a/mm/huge_memory.c
>> +++ b/mm/huge_memory.c
>> @@ -2993,7 +2993,17 @@ int move_pages_huge_pmd(struct mm_struct *mm, p=
md_t *dst_pmd, pmd_t *src_pmd, pm
>> 			goto unlock_ptls;
>> 		}
>>
>> -		src_pmdval =3D pmdp_huge_clear_flush(src_vma, src_addr, src_pmd);
>> +		/*
>> +		 * Invalidate the PMD so that a concurrent zap does not skip it
>> +		 * in case a restore is needed afterwards.
>> +		 */
>> +		src_pmdval =3D pmdp_invalidate(src_vma, src_addr, src_pmd);
>> +		/*
>> +		 * Syncing against concurrent GUP-fast:
>> +		 * - invalidate PMD; barrier; read pincount
>> +		 * - inc pincount; barrier; read PMD
>> +		 */
>> +		smp_mb();
>
> Wait ... we didn't even have the smp_mb() against GUP-fast here before =
=2E..
> good catch fixing that too!
>
> Just thinking aloud, since we now have the same pmdp_invalidate() +
> smp_mb() dance here and elsewhere (and it's pretty easy to forget the
> barrier), wonder if it's worth wrapping that in a small helper like
> pmdp_invalidate_sync_gup() (not a blocker though) :D

I was thinking about the same during the development. Will add one
in the next version.

>
>> 		/* Folio got pinned from under us. Put it back and fail the move. */=

>> 		if (folio_maybe_dma_pinned(src_folio)) {
>> 			set_pmd_at(mm, src_addr, src_pmd, src_pmdval);
>> @@ -3004,6 +3014,7 @@ int move_pages_huge_pmd(struct mm_struct *mm, pm=
d_t *dst_pmd, pmd_t *src_pmd, pm
>> 		folio_move_anon_rmap(src_folio, dst_vma);
>> 		src_folio->index =3D linear_anon_page_index(dst_vma, dst_addr);
>>
>> +		pmdp_huge_get_and_clear(mm, src_addr, src_pmd);
>
> LGTM!
>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>

Thanks.

Best Regards,
Yan, Zi

