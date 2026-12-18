Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 700ED606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 23:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JjL9vHQv
Received: by kanga.kvack.org (Postfix)
	id 38D9F6B0646; Fri, 18 Dec 2026 18:00:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 365066B064D; Fri, 18 Dec 2026 18:00:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 22CC16B064E; Fri, 18 Dec 2026 18:00:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A7D636B0646
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:00:31 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 2D3C91209C4
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 23:00:31 +0000 (UTC)
X-FDA: 85558624662.24.64343D6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	by imf12.hostedemail.com (Postfix) with ESMTP id EAC594000F
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 23:00:26 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=JjL9vHQv;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf12.hostedemail.com: domain of matthew.brost@intel.com designates 192.198.163.7 as permitted sender) smtp.mailfrom=matthew.brost@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797634828;
	b=bXQtHQprloILmMK+VQNvICn8A2IfHhUuw+i4MB666Cn+FEWxybLtxmM1eEfdqcSPFZxj5X
	BcLyuIng8kyXthjPzz/L8Fft49Vw+QmzCeBfN3Al8myJIbMJGyjDYJuxoxlYHOA+BNHiD1
	JfukKbE1FG/oIkg86cwH4syA6L0a3Fw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797634828;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sptwVEQofKsjzCb6cJ9h2KVo0KOb0FNLjUotwpUtusI=;
	b=1N6fPz8z97OB68r5qORxzODrQ2jQcyscb3a3qb80br365h9euLd0caeDXiJn3LHX3mpNEk
	oML9ZjYreDiRlL734IwB1ciC9HbeAzDv6dw9mgwF6RMVF9bJziCBrnnfu+E2SYFahd8dLL
	iGVv5AWnNg7L+PSV3G0fIZowmYo8sHA=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=JjL9vHQv;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf12.hostedemail.com: domain of matthew.brost@intel.com designates 192.198.163.7 as permitted sender) smtp.mailfrom=matthew.brost@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797634827; x=1829170827;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=sptwVEQofKsjzCb6cJ9h2KVo0KOb0FNLjUotwpUtusI=;
  b=JjL9vHQvneLi3Yqy5lQl8dCOusM4QWDDf42gQMF06aZBGqd4WApU9IOw
   D1O38p2+lPLHv9TqFUYnGt2f3NqDbDopR62bgqP+2i1awHMKjsm/JYZaT
   Bko56d1V9qfA4YvCiwkwPJXHupFJZLgWdlSBC90nRzNGUkOmRV2Gl8JSs
   mBGahEDG4cyjbp82/Va3NRa4MdK91s74HPlvAuEnNjUOyEHk2jNTRxkJF
   0hX+KMizWntPxWnBq9PUrpAxHBbPh4YJADpqMxLOVbC8WwReobK54CEao
   D+9HRGSgOK7jO/36c7PtzRq17ddfsh0oveX4xqQbuZ2HzxmJYM4LYC/9o
   A==;
X-CSE-ConnectionGUID: TYYVELHDQQeMBNs+X1UUrQ==
X-CSE-MsgGUID: vVL1pZ4EQkirli5CZ62JoA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6666105"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6666105"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:00:25 -0800
X-CSE-ConnectionGUID: g4/eAJ0zSeOfBaVRCEq3Tw==
X-CSE-MsgGUID: 3yOCcO0xRk6eIuQaWgZeEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18871593"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:00:25 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 15:00:24 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 15:00:24 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.37)
 by edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 15:00:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I+B6h9OS4SKS4wh5d7FX3uG87ul8tguz5x2StHsPn3JscRlPn/EaI8agR3gKFUIOYpGq2+c0NqYFPYgsqMv098zWwlG/SCVyea0FaEi8m6MTmXSa6mtYrIyNeKHKETiOg9gB5EVGzVzv7hhjOPdXdz9fV1IFWpx8e1gICnQe31pvE7YUuol3goT6SntTn6URl1LDpPY/MCZxNUbvj0o1Ab4C3uD8eAanJFlGatcFINRaQJH+BRidNAEV7haF1+f4bLI67S5vmqxFTm39mBYOWGoTXfHcC75XiTJPZf5pAUlSpRvUJw2O70vt4cSHOhhKw+wWN3YMX9ZOjm2mGv1wog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sptwVEQofKsjzCb6cJ9h2KVo0KOb0FNLjUotwpUtusI=;
 b=GzUHAmhFBMhgj1dzAWCcaQERRWYgKML9okwjKMXbklevTOt+27aBKC4EU2OdVjVPMUuAWyptizICo/ROZdjStf11n3IPYDX3H2ygrRLG9Ob4fH/06yu9IBC1Prp7Gw3t2K1sCiaeQu4fM+fKtmJUVZFRuQAC+k30xa4xWqvPUnn0xecaTAicA6+0t3R2/+0NFwiq9TE1Ktzlliplsm08OmqslaHBSOK9rD0bpI/U21nk1Rsbf+gTvd22g5KTff+wxnhuUMjFV56g6RrzDYuKg8YHxMoWMznjtvxnR/M00P6h++RGahgXZ6xE7Kb+hX2izA7EXoY/kBjIF+H/aWYsWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by PH7PR11MB6908.namprd11.prod.outlook.com (2603:10b6:510:204::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 23:00:18 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 23:00:18 +0000
Date: Fri, 18 Dec 2026 15:00:16 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Stuart Summers <stuart.summers@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <linux-pci@vger.kernel.org>,
	<iommu@lists.linux.dev>, <linux-block@vger.kernel.org>, <linux-mm@kvack.org>,
	<thomas.hellstrom@linux.intel.com>, <rodrigo.vivi@intel.com>,
	<alan.previn.teres.alexis@intel.com>, <fei.yang@intel.com>,
	<anoop.c.vijay@intel.com>, <riana.tauro@intel.com>,
	<matthew.d.roper@intel.com>, <leonro@nvidia.com>, <logang@deltatee.com>,
	<jgg@ziepe.ca>, <lukas@wunner.de>, <m.szyprowski@samsung.com>,
	<robin.murphy@arm.com>
Subject: Re: [PATCH 2/4] drm/xe: Clear xe_tt->sg when unmapping a dma-buf in
 xe_bo_move_dmabuf()
Message-ID: <ayW7AFfmckUUwwqA@gsse-cloud1.jf.intel.com>
References: <20261218214701.316110-6-stuart.summers@intel.com>
 <20261218214701.316110-8-stuart.summers@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218214701.316110-8-stuart.summers@intel.com>
X-ClientProxiedBy: MW4PR03CA0027.namprd03.prod.outlook.com
 (2603:10b6:303:8f::32) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|PH7PR11MB6908:EE_
X-MS-Office365-Filtering-Correlation-Id: 07410d3d-1e3c-4b2a-9c51-08df5d5aafab
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|7416014|11063799006|56012099006|4143699003|18002099003|22082099003|261026140227099003|261028144727099003|261022075727099003|261009223027099003|261026121527099003|261021121427099003|261102123227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: o8KMEt6ws/9J7rB4KRkKnD99B6X4LcZ0PyhvHiBr6HtZqkDbLPiN3qveYGDkRt1RkCX4NObLKIPnKNE2vN4mnHd52K1WrgPpClegHLtOI3Ae/PdNVFbsaWSxB91QHmtdTry9D1npl2T21GxssS3chNfbSjTtAvOsBRD2xLaNfWKLFXS6GsPrEYCjASORMBNjquIOUndTVb2DmcYHWhicG97XMfHJPAj5Hk/67grviaa5z7ucMPQqa3KnCFrzLNUNdlTaSzf8J40a/ccv1JtY88xG5Eth45IJz9JC/NS8gl2hvsfaTNcMd6tRfmLWfr+qY8mNAR3Dqc7iNshx48goAUBhs0V/tSNJfTFhCJo8J+G8PMScnfR7cxQfobrSCXGhfttbVO6ElL/cJ6uMdHjwSfuiaW25Cke254VgqiAISJ3vdXJYRjJKGT/tP8/+aNew9Hr6D88vdlNBrIwA5W1JLgwSg0aNnOFDLGUky2cXqahKs6+A+KrNcGEiGygbB/O2Igln1kHQo9x95XKWvS5CgXPRzqzOltpQ12WbHV4VsibSdLKGEeLlk4AyK+mE+bDeal9nju4cA9jcq8Sl/3JQtMdxac305Cx/+RI2jG0b68Akqq+UGPcs1jEzY4ecsjMuIbvMdb2e1+N+4Q4+xOMhk21dpCkSm4/xkphtt0EeRBk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4787.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(7416014)(11063799006)(56012099006)(4143699003)(18002099003)(22082099003)(261026140227099003)(261028144727099003)(261022075727099003)(261009223027099003)(261026121527099003)(261021121427099003)(261102123227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Ky57tyFA4Fr4j1pmjHaZNBhktAOACn39zdnhBsslFLOwXnB7XQUSSHtLPtUU?=
 =?us-ascii?Q?yMogr/XHEyMAz+QkxVMnwlHxqnsUwa2dsC+XgG9WuLXNDt3Wvkg3p4iL2tAQ?=
 =?us-ascii?Q?G+XzJ3KmFDAhkDLyecsjFWeIF5AOfd82KEYbxpJxCkiAaeE9WhOMZdESFhD1?=
 =?us-ascii?Q?eRxqWC3nHveX+eR43bsKZv73zf1UC53b+OJYAxUnibtPergvr8rkcGaN3zbO?=
 =?us-ascii?Q?asQeVCL2gmBh+CqJoCdKSwL75nh0UV0oUHpFG2lNsVE/YwzZhvxH6kQ1sPtB?=
 =?us-ascii?Q?6vLoa186jEsAwev+5Yd6Ej3IrD7sfKCLZn8n/NfEg5ObCYP3GfzYXXQiavPC?=
 =?us-ascii?Q?MBV3Swj60UyA7wwdGB7vun/jUZ8K0iNWV5MbOjS6bzbuOKnk4vbICH0AbodL?=
 =?us-ascii?Q?dQnjVJQrw3XpIWlGiDdR00Rz5QLzvNyJYXwIejxnc4SnQa92mmJboEXKuMPx?=
 =?us-ascii?Q?rhpeHsG7uMarZTPCNuLoEFLaPB6+5ULPjkcG8hFM4Vy4+aIyn97KE5Onxw1y?=
 =?us-ascii?Q?S90J0p2gvGtOkyc+LH3y67lPzshagBjY/ydUI//Au4w7NTHsiR1xKieHSlUh?=
 =?us-ascii?Q?3d9mn2nlt3fEkogpQkyXs+nwnvyB3V4lmc3/B/xgX9jZx//1Yz+ZNtDAe6Y7?=
 =?us-ascii?Q?dKLgJs/vwD56t0TVH/57kqpedGAfFDW4tqZKv1C3rlA8dklhK219PjOEKpn/?=
 =?us-ascii?Q?0kYl3RiOsJzSZtwTQrFWB6C1+Zr+OPzA1Q1eiBFbbI8V5O4RqOI/KyO6F9V9?=
 =?us-ascii?Q?+856bbLAfSNV2fywNjaBpsas6jcc0Ow2f4vCH4dLhKCzwdVo7ml/W3IYLE5d?=
 =?us-ascii?Q?Xq0IoOiUHqy6gbcy21ESl5qZYZOjAY8p+LcYPLjnrImuzDoRlXPFwz0VKLza?=
 =?us-ascii?Q?1TscYiJb8F0Q4nEwaxvw2KN+xt0Td56N6TFrc63rHxJf1lEN5Z+DHQ7yjej1?=
 =?us-ascii?Q?dRAoLVBKU1It1Awov9M4MdilxJwwYYyIFr1Su0EFIfWxfY6yEokenbkSFpxD?=
 =?us-ascii?Q?peYBHGxiMphKGX4yu4u2i7rLlKzExbXvcdG/Hzsw6ph7n2AScMStFtOa+JhH?=
 =?us-ascii?Q?Yh5l3SXCX/jqwJrtlLCX3wrmzHgaExYGd/Mgr7GqYcvsFTbmOxy+wtw1MCZy?=
 =?us-ascii?Q?BmvrcXJsRY8Wihbmp8XoiD9DotiZ0IngDEwlHXKuc9EBGEB3SYdpASMHEI74?=
 =?us-ascii?Q?kj6uv4i/uZc9JmYtKzgvt5+00xXoYMUt0trIHg8+ydhhTjMDifmT7mhB6D8a?=
 =?us-ascii?Q?NaACR44hOXYv79gFH4weTnWsO9Sk0dcbPM8vFlHtwn5tKabdv2XKM2iKeuqf?=
 =?us-ascii?Q?jiUPV0TNZ9P/S/Cm6giU2rYS34NB9us+oyaQgf5c+XG8Fi6hsgRwhmnfd4GM?=
 =?us-ascii?Q?m6bHjHxf0n5XA2/lcrXtoeBI4VsGoEA3GDS6YwLL55SSHP5m8hl6kCkXrfYD?=
 =?us-ascii?Q?WicMDJTg/8MtsYzKp2r7jeCmTk3D8imOoqD+o2v62yeQh9vkPsA1Rz58sqTr?=
 =?us-ascii?Q?WWCV16rOPPj/9abrU97cBZX1Uhq/fCv2SoNrOdMKGspGnbHvG3BWMUgKOSMd?=
 =?us-ascii?Q?1kvjhp5O+q4IM+jAdZSYT+u+I4hkg+R4azu9aVE1uYSGS4rNv+As4g9odmh9?=
 =?us-ascii?Q?655+KbArjICX1kH5otUic/RT/ykx9eJ1Jo2UGf+e02Re809Q9ik2AZK/7+LP?=
 =?us-ascii?Q?5Ce8Hn74Xq9aUOdfFBHBuKxpBEL1eaCQgjGK4fVpaFUEsDNB9mwH971H3tCC?=
 =?us-ascii?Q?2rSnwEi85Q=3D=3D?=
X-Exchange-RoutingPolicyChecked: X6BpwxaQnYSupYhmOsoKFUSnKicNdXqWqzyIWE6Oe6nD8Sv8tTnHv6up2sfBEuBOn6xS5iw8U3vG2IUHcVqMq0LZg3t7x22lW18M2YTZtmO7oTAHO6ZjL89eQ3tPrQN/OiVGCF2K8l6NuO4tI6KJZ7KjAG55lHHnwRQ3QaWdgm4ny7Krm6AXr01bOQSFcXPR7pGRbeRwWeFEb/kSvbjNTIOYrMxjOSDs6LHtOFX+IdE3/dar9Eclh6g9UqR6UnM8wzwHyUeOFpFxDciVVmZoFjndDd335K0v7qnlc5fgjIhY8lS5AIPsUWZPgedHZmqbjN/0HZCL1Bdu8n+VACr6SQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 07410d3d-1e3c-4b2a-9c51-08df5d5aafab
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 23:00:18.7108
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CvZc2otADzr8ejW6PjDys3/aBdSCq9ak1O/+3ON7m9obxp8HpFQm0gwEu3RQouRME3ynRhHbUb3l3/MnIpNsHg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6908
X-OriginatorOrg: intel.com
X-Rspam-User:
X-Rspamd-Queue-Id: EAC594000F
X-Rspamd-Server: rspam03
X-Stat-Signature: h69ory6td7hf51n993n1xwjeqysgn99d
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797634826-919773
X-HE-Meta: U2FsdGVkX18uoR+Tb6UOWyI4rLQHZGXBockTqbTJJ0hkzlWkorntyMmjB3979EmK9XKS+y3Ytv2wJSW0IlJDr8V1aUmGSIb33WALVag6i2JgQpA35tIEhK0wbHkPBGL/9QfJMNKfm4dtrxvVBsFIX5ySPbTiGzeBTJ2QWL3n97UCE08jV/pgyu1DDq5dajhzcN8fuokfexn7h6c3lDkl/DpZkgisGQZ4SoIDi5ixUZs/2WB2awkFFA496OMBCEkessJ8ljOxGqOiUujSzMHgEHMQEptXg+cQ2SeArmiV/t80D0b63Scc5lNgc90GG2ITvdOQqAcWqe5Uawtt/FzeE99xeOOlCuFHbrfp1sWKeVFleBRW/l7/ANLl2YO5XSBEMyaxpUWuEhGeLqn9EqxdXbYERF3goYfjxbEcRvi91eQCzTQTlefPWFspmShoNsC3/kZ1UWFMhXkLE3+QRl17QEZH2aQqc27dR/KmEOrQkCj5QxrFpStEpAPOq4McMngz/CeqZGR3LEvlee4dwyhZ60m2KwAHbOlnMR3lvGl/o3YL5BEr6Aa59m0cCTW+3jY8TiB7gVTRcqumoESCY8rPt4K3RqnIrxDVBQ8s+H8BeYcydzKEzxvty2kODkKXu2cPwg/vALAl4QjRqDrO5Sy3WcRw5xUHcpmewyMTPuz+3BZ9TI3mcFJwI8SdYjsnfjajEYXSRzdPseV+D5KjyyS20izTTZ4mlQzdeg9UdRdYKHbdM/nuLFfCQSy92rhxnpqDsLTC7oOaoFtgLYggMCvlXy5glagg0guV11rhrmIM+8GVWuamL9pWsZzrVe+ti/XmXpTduecbHJA+AwWyUVh0l+RxKv602Pjoz5vpogxRrkrogLOdgrCDyioe3r9UHzrAYrSqhIhDoEWN5+oPu2j3jq//vuqBdLn80J32V8AOjR2SUpljbhrQSGEHb1FwhHPYHpKYSH5O5qp+1RB3gXH
 B3kxkx+X
 K6eoenPWFbhfJJF74x/CosYO4aeCGwIRBPrjMhRKrJvY+B7PCWCXNnQaiauERav2ZGca9kJAUObU62jWGhxACTYRIpKaUEjV8faWrWB3h7T/ZqQCZt5/PnhTbMG2sMa0U51jqEIjdiIWdvs7kywX949phNLpkVJSYPBwvGn/tucJHdxb+HtP20/xGu8ztj6yptNMEsVWMiOWqu0/SHQGNQ7Kj6KqWnGwiQPFBk9XjJc+yU7eJcpXO+4CuqEfuwthus1AqVBCJTeJhGhTCCeNRy+//FZ4xXeK113+QkdU190aoRjvaEjX5diWxVj8STDrT0IsJkC6ipTNOzsT4XiUdcmGE+mnElrQ5A7j/9AINngdSMkWpgZSfYqKphRwX4A6FY3SB5M1DdOf+YETOZXzh1rxaJkCxkISReUqRHWGUmSGQomZ0Qlc+apNLQArakpfmT3ztsXEc7oSLudVOitG3/o5COAsMLFYrIzgLodeJS50/eRjDJsUuzupdt0y2c1rcHoworre6ndvzZ4uEM9162EopN/306lh8Cy3IH3Ea+edPMltHP/X4PSwJ6u7OhJQhfEvGCeMLc51IBGAQEMUHYeOgU1FiI/Q2p9z9uvnATshp+RoggOU2NAGkAoiGUCmFlsgOuPuHr7dEL2JyCpIduT/+tIp3ab2oYhnUuKVK5NQJ4Ph0H0uxsh8CxAavix87NubqcMusnC0ieMmhNnRiwOeAKgssxjxaq01BsBqNAuIonKU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 09:47:03PM +0000, Stuart Summers wrote:
> xe_bo_move_dmabuf() unmaps the old attachment and clears ttm_bo->sg but
> leaves xe_tt->sg pointing at the freed table. If the following map fails,
> xe_bo_sg() returns the stale pointer and xe_bo_dma_unmap_pinned(), seeing
> ttm_bo->sg NULL, unmaps and frees it again.
> 
> Clear both together, as the other dma-buf unmap paths already do.
> 
> Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
> Signed-off-by: Stuart Summers <stuart.summers@intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> ---
>  drivers/gpu/drm/xe/xe_bo.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index c89b39b503fe..6ce04e409298 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c
> @@ -874,6 +874,7 @@ static int xe_bo_move_dmabuf(struct ttm_buffer_object *ttm_bo,
>  				      false, MAX_SCHEDULE_TIMEOUT);
>  		dma_buf_unmap_sgt(attach, ttm_bo->sg, DMA_BIDIRECTIONAL);
>  		ttm_bo->sg = NULL;
> +		xe_tt->sg = NULL;
>  	}
>  
>  	if (new_res->mem_type == XE_PL_SYSTEM)
> @@ -882,6 +883,7 @@ static int xe_bo_move_dmabuf(struct ttm_buffer_object *ttm_bo,
>  	if (ttm_bo->sg) {
>  		dma_buf_unmap_sgt(attach, ttm_bo->sg, DMA_BIDIRECTIONAL);
>  		ttm_bo->sg = NULL;
> +		xe_tt->sg = NULL;
>  	}
>  
>  	sg = dma_buf_map_sgt(attach, DMA_BIDIRECTIONAL);
> -- 
> 2.43.0
> 

