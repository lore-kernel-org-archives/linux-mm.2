Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D4408606A683
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 03:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i4HBcWAk
Received: by kanga.kvack.org (Postfix)
	id B91E66B00EF; Fri,  1 Jan 2027 22:41:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B1B1F6B05B1; Fri,  1 Jan 2027 22:41:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 994FF6B05B2; Fri,  1 Jan 2027 22:41:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6839D6B00EF
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 22:41:01 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id CCE998070D
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 03:41:00 +0000 (UTC)
X-FDA: 85610134680.18.F8BBBE8
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	by imf16.hostedemail.com (Postfix) with ESMTP id 20DA718000E
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 03:40:55 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=i4HBcWAk;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf16.hostedemail.com: domain of philip.li@intel.com designates 198.175.65.20 as permitted sender) smtp.mailfrom=philip.li@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798861257;
	b=LBpkdVtWiL055rmL0dIbVPO5TAGImBv+QiS3ildx1qX3dHgq1X4qFSrk23HhjfOZ/Id3wd
	rLTzqkhRnGz5dTQ65beDmqU9B8XlFmni2KXGv7yEu1+K4xkKcF+QpRGYQlECIncULcqpLD
	cnAOUq9mUSouDZf9v5Ld5YGK+tcZtBQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798861257;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ESQYnEZXUDMzG5ZRl1uLWdzl4L6GdiVA//Jcfite6xY=;
	b=EVniKC5XYXc4jp/dghU/JNuy1eAvEN+0hCbcaNkCANEF2fkZnsZfjm/qAm5azybOjk3oMj
	vu37xqNf3+9XvnwO4oijHWSoztoX3XmGmQt8DrcLgiEb1+hSLNaJfroxtVykXuXb/z2a6G
	f74yMeOc2nNTvL7QGcr7XExoxzmUtvs=
ARC-Authentication-Results: i=2;
	imf16.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=i4HBcWAk;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf16.hostedemail.com: domain of philip.li@intel.com designates 198.175.65.20 as permitted sender) smtp.mailfrom=philip.li@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798861256; x=1830397256;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=ESQYnEZXUDMzG5ZRl1uLWdzl4L6GdiVA//Jcfite6xY=;
  b=i4HBcWAklGPlNSxFZSSLiPDCYRRT9sICFFIzgjax6ursFG6SOdRjedte
   CgLpXN8W8udAwYhbS4AM7qYII/Y/nCbnMTTKsscOso9CX57bBVxffTUEL
   JLssuDCkTd3xDPIRLb21kvO3BKGFs+PgZQDnXyuyOV3J2Q+UyBakDj/1t
   chw/i688+QfN0KE/OMZ9MF/SfC8iZisMOiQHkfVifk/WhvKdEZRS195Gn
   N72kuKfTXwa217NXSt5gdhUTeZJqAqU4HWk9oxVHTakXDYH8fHk4+IY/c
   cJx7KIMaSTfidTRVd6ZQ9BGKt0xzYcTZUjdmQeg6LhKktcxYfJZqG/yHv
   A==;
X-CSE-ConnectionGUID: dUkZ2T75SQmV7v/9iZwimA==
X-CSE-MsgGUID: cHqgmm/7T2+pq16VxDhJLQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7738693"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7738693"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 19:40:54 -0800
X-CSE-ConnectionGUID: 7jGyl7USR5CPHMvl2ONkMw==
X-CSE-MsgGUID: T8slCYNwTj2D/KgLTV0q2Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="19030412"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 19:40:54 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 1 Jan 2027 19:40:53 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 1 Jan 2027 19:40:53 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.21) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 1 Jan 2027 19:40:53 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YV8S/tVTTe2qttHeNwNI1QUpPkGnmV08v0f85Z5ytCvQbfDPHtC3XLUpkNiJQGwvOBwyQ/WPcbQ3figDfe6YqF0p+1qk12n2qEP5vWR9W2EeD32fDQT6BJMyOp4hhJtpP6JUROSPXZ5teiA0XnyeIsGQbIV4dbFtSp1UKM6XUMwDuYf5UrmF1bx9ZOjF5anczR7IXlZRTY8Jd9FCt4IU3t2JQ8u7WR0kAmhyHz3BydiQs57jVqyxNsCfTdMwpVf0kqPNIRcLnyrCUOCCDJhmgI1r6KEfaZGZXezAuMnOOqKohuxI7TYqOPRAWd9IlrVvV4BamszhMc2q+YkMkvB4fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ESQYnEZXUDMzG5ZRl1uLWdzl4L6GdiVA//Jcfite6xY=;
 b=UJArMxzuug8veIJX6qh4A2SE51cA4EG1gai6isxvlUyDVUeAmoOWZnAJlV7RydFbCuUb6n/lqSVZOrC/N3eZXaUJF2L7Tv6CZ80VnI/7o92hMCm/6t9GXbnMhIRODjRTjBALhjc6UI//ia3qPHnfW5Krs5NsM3c4AaDDUkThtxzuhJHLahy1KbNJ/xbKrvNaujpuggugADsQIvgiblZJApwOdSrGHsVP8ZrI5wSpRFxbaGX9uUx9saOdFwbi7SzIIDTU5cpV/vINORPKhfEv0ECi2WpR361YtSB6OwBKP+xYlX1S9a0MM2r+l61/r2sN2bjMBXaDPRehOEj0GS3CLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS6PR11MB362586.namprd11.prod.outlook.com (2603:10b6:8:4c4::14)
 by PH7PR11MB8552.namprd11.prod.outlook.com (2603:10b6:510:2fe::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.10; Sat, 2 Jan
 2027 03:40:43 +0000
Received: from DS6PR11MB362586.namprd11.prod.outlook.com
 ([fe80::71a6:38f9:43ed:8f8a]) by DS6PR11MB362586.namprd11.prod.outlook.com
 ([fe80::71a6:38f9:43ed:8f8a%4]) with mapi id 15.21.0779.008; Sat, 2 Jan 2027
 03:40:43 +0000
Date: Sat, 2 Jan 2027 11:40:36 +0800
From: Philip Li <philip.li@intel.com>
To: Harry Yoo <harry@kernel.org>
CC: kernel test robot <yi1.lai@intel.com>, Marco Elver <elver@google.com>,
	<oe-lkp@lists.linux.dev>, <lkp@intel.com>, <linux-kernel@vger.kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, GONG Ruiqi <gongruiqi1@huawei.com>,
	<linux-kbuild@vger.kernel.org>, <linux-mm@kvack.org>,
	<linux-hardening@vger.kernel.org>, <kasan-dev@googlegroups.com>
Subject: Re: [linus:master] [slab]  feb662d916:
 vmalloc_error:size#,vm_struct_allocation_failed,mode:#(GFP_KERNEL|__GFP_ZERO),nodemask=
Message-ID: <azhxtJKiwbqUuiZL@rli9-mobl>
References: <20261231040651.6009c259-lkp@intel.com>
 <azY8zkZDmKAxcYxy@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <azY8zkZDmKAxcYxy@kernel.org>
X-ClientProxiedBy: BY5PR17CA0025.namprd17.prod.outlook.com
 (2603:10b6:a03:167::23) To DS6PR11MB362586.namprd11.prod.outlook.com
 (2603:10b6:8:4c4::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS6PR11MB362586:EE_|PH7PR11MB8552:EE_
X-MS-Office365-Filtering-Correlation-Id: fc738abf-2618-415d-1ebe-08df68822dcd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|7416014|376014|23010399003|366016|261223233116899003|22082099003|18002099003|10067099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|6133799003|4143699003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: 6zASIdMtvXxffuaWw/jXKhdjUIv+Q/zBwWgtqwWhw27fo1+EKMgCu+KNb3mV2cZZ7G5DNi4cOS21dKnyvDHNwKNgHqfPyKuuuXb98MG6j1g7Nw4Pg3YPVcosyJ3M3puBPD1mbBQ+38VWyjBpWqAYa/aKOPsQ5tRzlSq07IbzNtvvrFYkeUoa+Rm+z8QVvugOexLJatzXJ2OUiXosZ0Mqv7gMjmG22AoyPGM6Ip54NtvSgfO6NirLQ27SmXS0JNuKHcirCsGYi/HR/yj+Cqd7Bpmwf50PTd85kHrC5dF1ialayFXKIi9I8AP+5yqmLRTSX4CTW7jOzZYnuzlr3WsrQLqSF8TYo9bpL2KBKJ4E1F2CR1RQ35aaHYYZ/H8tSJj5rOQbsDV1UZHhNq/GV7Bh9x+KSjHlP0KodX9HQpmw7Rcyv9dHkNsOB5Pb9wS6tibSf7P3+CaZ0wCQJFvKCcN9cILpyh07morD7mOeRP+0awC2ZJ8nDWzgm2BWRb84qjaAN7Tn5Q4dqL9bLMmDg9I9uyWS9J4ebTzdQUTqZCwZ9gYmYRNAQjUF3Hfh3QXBOShV0aN4LNHD2r56GEdjLYg56CnYlVWBbCxYPRyW2UcEHh3y/6p//+rL39FUHzzOoGMq
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS6PR11MB362586.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(261223233116899003)(22082099003)(18002099003)(10067099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(4143699003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?d5i7vxHDYOPVBXI1I+LFV9FDNaLDtsCfmP5JDto59qUdR8tdfhagKQfEbcL5?=
 =?us-ascii?Q?FtAZljExOSNInGE9/kM2f+LrcOGIhZsWQAc8KWQXBQCRbZDGQYDS7DzKDnkq?=
 =?us-ascii?Q?qIh12H4pR14l7XT7trlNlnApr/IqGvYj4FB80oT+o+rXTrp7JTobZuN6Wvt+?=
 =?us-ascii?Q?tNEArXHcbTXnykRG14R+A94nFf5tCn8EJqXDRlArqut4vTQJd92cu3CBdm2x?=
 =?us-ascii?Q?vwnp2bozjFfnH904Xvv8+UkXUZltf0+laUuVcMm9GciWzXsGpoNge83O/rYn?=
 =?us-ascii?Q?fLo0/Kb7lSiwdGTX95LAkOP1bPbSFkIZUSHzUpDIAxBVvxVu36awPWHVgaUK?=
 =?us-ascii?Q?ZjI/qYKDsGGSwa8W/bBDPRYeriYYZkwpgOmUjCRDjyYrQmhumL/O4Lm1Ht7c?=
 =?us-ascii?Q?tX7jTvMGl65JLYDg89ODC6Yw0fJiLF8cbrcKFqGuF99XCVsJbD3a3DXDf9D5?=
 =?us-ascii?Q?XSN+HrxjawyF27kkC2ITjcQd/F6t4vB+Q4IxG4VMv1D75yhnyL3rH/UEdopb?=
 =?us-ascii?Q?r1WJDzx3ItVifPhzXKcp0P185xlUD9tQre5XRr6cKHouyl6t6ZdSvRwi80Cw?=
 =?us-ascii?Q?VYWK4hpXFBetIZEAI5ZoyQGjyCJW7LTkvfwSw7FJU52TmCirk72qklJUcWPx?=
 =?us-ascii?Q?H2VRVJxZhrYhfr0NqedM73R1ou8BPRTl43KPonB7NUWrTA+jFv50JgxDS9//?=
 =?us-ascii?Q?QVsXIpnUfHODU3hMdRi2GDxFnVczasbrBZ9pUgtSJIpHckMJSLk8Bl+PRgwT?=
 =?us-ascii?Q?ZqjGhOHsXfOhkVr3P5pzUu7AQkVQkKFVEoaSRogreDbywf0i4g8b1jaY/mDe?=
 =?us-ascii?Q?Aer+UOPh5bUc6Ugg7UmLYBDL/KJJsQ3JU437uKK6g4Mwpcs1BMez3zKfbubx?=
 =?us-ascii?Q?XBRZMd4POfJh6bxRicTM/bsFaWlun3LFQPVbAe+6CO0BBIeRy4X2FBFjueON?=
 =?us-ascii?Q?w4YICHCNihBKcd42rU7c1oKpTnG+yCniPrLXtI8gSwtgcIqZ3RhRaUCUINHk?=
 =?us-ascii?Q?2E+FSS8Sfx3FpkdlrTV3NJFEfWb+OcaSIKj4jOklyGhjOOes8cH2tkXFw1hn?=
 =?us-ascii?Q?nTXG9GbbM+/3C7q6vEHKss9ktVO45CZrx7iqHwooeMYr88K1Y0/HW2ginqRX?=
 =?us-ascii?Q?ec21NGlqTCkf8lyvqGql2ElfVqZM6v98J0KcpSyOGggoBZgPyNZ0GvXYa648?=
 =?us-ascii?Q?GPiZiIjgttacorir3MQ2Wm5kA255E8wjzklPxLbEm7kzPFlBm32yxACeOBmY?=
 =?us-ascii?Q?6+b7jRc6APGf+q17AlIvwNmUMw0rkWWJZk5jldQz1eurf3xN/f8obYpTtl/V?=
 =?us-ascii?Q?j54G32kMA9E1aJYCLmjns3Xxy/7t73CihRrw0WmBkdY8WBAOOZViu9zLeG+8?=
 =?us-ascii?Q?3+FSJXgxz8u0dvHdMo4H2TyFW5DdVKMxpYMjIlJBU6Q8Z8CGJkx9N53dxXke?=
 =?us-ascii?Q?Aa4B5aVS2tuRCdDUCI95yWo4S63PuWXe7RLCQyNvrAUYP3d92J2eVhFNa7dK?=
 =?us-ascii?Q?v6qh6KYmZjar6Ko4fSzAETSJSs8aGlVTZtDG3lLeyq70K4xfrNp/7gbgpQWT?=
 =?us-ascii?Q?3pMDnTSyRyYUn6l3CMTn3+A16ifKiWjFnyReAcn1CVMFBa+Vr+qQG90DdgGs?=
 =?us-ascii?Q?ka0r9ii3WHbH8ATIQo06JH6gpNwBDLxZqVsUbLqzkMrBWEHqrXZbey7+dBF4?=
 =?us-ascii?Q?5ie+Y0BC4O5K8RrSFz5sqOojeJKDG57pP85QE+4eHzYRqnpQdbAE9rgV1kby?=
 =?us-ascii?Q?QjqEcJnKIw=3D=3D?=
X-Exchange-RoutingPolicyChecked: i+Q2ydABhDdALdV3L+DhIt2VPKL7GC+yal1KtILioEus3PamjNA5Qi1ZMH4pEJukLhzhPKn4TBb8pAhFSUWgDCZD+Ez7WtOc3zbgZaMhyuw40dVccD1qB0xpthcPfuWSIHYAeTmREfRGwzlF6p8n2pjyeStccl9QnpCOdQy0mjaN8TrgutTstO9mm4xrlnQ73m5nAAVIQD18VoLBJ2qEv60+Cyhh2xYkZcPs6Ss3FPgP0ahPg2W5kKWV9GblTPMPwXXfJTEcRpi4qTTT87TY/rVHomlAnx/yLjEQHrjMoF69xvzo2uJC55yMLKfUaaFS8Vxq26mQCJeGGr2xac9iRQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: fc738abf-2618-415d-1ebe-08df68822dcd
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB362586.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Jan 2027 03:40:43.4509
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mq0NRImB+gwTbStJ6R1sr1uZ4RmPJ+SY6qwVInLEC29oPOs0C63UBlMC4lG4wAQh0nCptdNz1UrRDyJhuzV2fg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB8552
X-OriginatorOrg: intel.com
X-Rspam-User:
X-Rspamd-Queue-Id: 20DA718000E
X-Rspamd-Server: rspam03
X-Stat-Signature: csyg4dhc7mut7q4cwbbx5fhy7bdth5ei
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798861255-868751
X-HE-Meta: U2FsdGVkX19b5FCnfCkDHdaRmI5D9Wh3Mz9fU77yv2jWroXUcbVSjza0MjKssnb+1qN6Osa+1WsUkGDL8r9yPSC0obz3/gWcGohaPzx/0Km94jvJij5+cm2+XNn7cvZqunvSLe3kH0F1uYY0UkttCU2xNgQ1L/GRNO0wjgeHHXSOhhKjRJNLK7aJJKZZ5xLk8Jqa5B03sowfMG5Yf5w8iApSbcId8eM1xMgH+WUzNVeNZE4pvF7g5tiS6yXo26+Mq5XoUjYunczbMRCN4lDWERYY+2l+e/4HzfJTE8tJJeBAY3QFvI6pBXsK/zkF77E0q3enFYegV4gfzNnBVt/zKrUQwSl6lcMMWbpS2I5bZVlTkwNppSIObrt2tlUPptxsW9mrqLtFNrZhWYlSPkwUqO/X1utrrfg9QIXQCEV95MkubSgnITMLDkDHomfsSVaYAjGd/ty6ZPtboNQ6XjyzWMUfZ8E7mXTdldeIuD3C0SkYtfXu27MU/X6My9B1T9pn+KLnEOtCj/k3MIfw0snuwncHc//sKcYfFtnj9zFir4whoOSxBb4TJM2REY2xLe72ysWt17L4qUSb22qI4cmaB1WUOHu0sog1LIFxwOejy0IEqnj0wq38nG4Z132nk/imaLE7CKI3JRvoUsQplezvnCg4ddiukB6FOC8M+zU0ZgNmWskZsS1BCu8r3y0F/y0s9hkMSdnOUiEYSk3KslnJFoB0IgNgPFEkORnhgLFtGXcU18V2OVOIiADfU2VZ6fa5Bcp+nlbHO50k9wJ7dlJ3m+7dtoVlWLGdAEUbOYdGgahCVwZxPRnURpfOukWacrPpZNktdaAvAPY7yOCJiA5Oz8tqv/rd3IFQVbXZyOqmiBaZUwowxM+YxmFL73wNwz6VuJ+/VDF7TEQEdVj1abvHO2S2TV37iAFWu7GVbKMCp1UOmjG+hi8aG6BDshVNb0tfykkKL/lBie1WiF/u37o
 C2t7EQoA
 hMKxo1v34T+lziV4gDTvFhG1WEuwzOpFBEWVdd1mKdHdZYrWjfSb9vt6nDmvOuZPMMft1mtnFXcf9XELvbGySoU7bidoCRyQ/tZwmyVe/zpGI5e5mtLgqA1EW1f7JMuYaPOgXP6Mbe9PUyUgmleabNUbI5VjuUv9AY6CxBaOyId7aP6I+vBFwk7nN1jwgGvZSV72PHWQ+654rxBDh+hBwBjEFmfzkfF4Ft/fVrs9wfZ5kkIzrdxL3AzCNIAaa8hJZMQNyEt8MuFoaK5S2aRDU+jTRMTZmgOLYdN5+9a3pVwubdZfi695NTNs/RVYZ0QBi0CLYNXV2P5MFNhvG4kzDNPB2f7+xRhjc9P/FrIIYt+PayTw+ONP+FOFfEZK9JKvK2xjEDsLGsT0aRRt1FiV/exwg1xob+wlgH+QWt1JqRzs7DaTPhMhMDO03nQ/emgMQcLZTyGrV+puXMfpQcefXfUh9VbQjdyHnBUFwmUYF5AiDqn7dxGzw217o5mYfn24l3l6gbzGDWk0Ce1R9NqFSPn1chveFWviHuPqhEdU4Ng1QDLli7jQ2avcJIBR2gJYI/ta7ebIvYyI5slqvmTDvxBYZ1xFLCux6SVGEcxt79yBx0AP383Wvf1O6kv69cnhCg6ePq33siZW5ed/yKbv9tdcNn6U+W6FCUAFmgoszIXm7/l0E04ryWxlfVMTza1E57JT18d8Ipm0kREHN+05F1BqDLC3zm6dxvWnAutdCROu+OFdFSggG+1qcRPiverJQvVIr9VhhIrxxDESFrkxrWHEPySm57SVKz3mqQD3CWWWhuYU2lYY5CsQG1Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 31, 2026 at 11:49:22AM +0000, Harry Yoo wrote:
> On Thu, Dec 31, 2026 at 01:13:58PM +0000, kernel test robot wrote:
> > 
> > Hello,
> > 
> > kernel test robot noticed "vmalloc_error:size#,vm_struct_allocation_failed,mode:#(GFP_KERNEL|__GFP_ZERO),nodemask=" on:
> > 
> > commit: feb662d9168b63e1d4c02671ec96005410c6f3ce ("slab: support for compiler-assisted type-based slab cache partitioning") https://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git master
> > 
> > [test failed on linux-next/master 7fb701e686ca2395cb196a473617499557d0e56c]
> > 
> > in testcase: trinity
> > version: 
> > with following parameters:
> > 
> > 	runtime: 300s
> > 	group: group-01
> > 	nr_groups: 5
> > 
> > 
> > config: i386-randconfig-2200-20261123
> > compiler: gcc-14
> 
> typed-based slab cache partitioning is not supported by gcc.
> so functional change here would be minimal.
> 
> the randconfig has CONFIG_KMALLOC_PARTITION_CACHES=y and
> CONFIG_KMALLOC_PARTITION_RANDOM=y.
> 
> Which will turn off partitioned kmalloc caches before commit
> feb662d9168b63e1.

Hi Harry, sorry for the false positive, the comparison of parent and 
the bad commit is not based on consistent kconfigs as you mentioned.
We will update the test bot to be aware of this situation to avoid
reporting wrong info.

> 
> > test machine: qemu-system-i386 -enable-kvm -cpu Haswell-noTSX,enforce,lm=off -smp 4 -m 4G
> > 
> > (please refer to attached dmesg/kmsg for entire log/backtrace)
> > 
> > 
> > If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
> > | Reported-by: kernel test robot <yi1.lai@intel.com>
> > | Closes: https://lore.kernel.org/oe-lkp/20261231040651.6009c259-lkp@intel.com
> > 
> > 
> > [ 49.343168][ T1] vmalloc_node_range for size 16384 failed: Address range restricted to 0xf7bfe000 - 0xff3fe000
> > [ 49.347118][ T1] init: vmalloc error: size 8932, vm_struct allocation failed, mode:0xdc0(GFP_KERNEL|__GFP_ZERO), nodemask=(null)
> 
> vmalloc failed while there is plenty of low memory.
> perhaps ran out of vmalloc address space on 32bit?
> 
> I'm not really sure this is a slab issue.
> Is this test flaky?
> 
> > [ 49.356781][ T1] CPU: 0 UID: 0 PID: 1 Comm: init Not tainted 7.1.0-rc3-00001-gfeb662d9168b #1 PREEMPT
> > [ 49.359324][ T1] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> > [ 49.362006][ T1] Call Trace:
> > [ 49.362836][ T1] dump_stack_lvl+0x32/0x64
> > [ 49.364004][ T1] dump_stack+0xd/0x14
> > [ 49.365103][ T1] warn_alloc+0x89/0xec
> > [ 49.366160][ T1] __vmalloc_node_range_noprof+0x68/0xe0
> > [ 49.367617][ T1] __vmalloc_node_noprof+0x45/0x50
> 
> [...]
> 
> > [ 49.478084][ T80] [main] 566215 iterations. [F:486394 S:79818 HI:143797]
> > [ 49.478096][ T80]
> > [ 49.509141][ T1] Mem-Info:
> > [ 49.511790][ T1] active_anon:2374 inactive_anon:19302 isolated_anon:0
> > [ 49.511790][ T1] active_file:0 inactive_file:0 isolated_file:0
> > [ 49.511790][ T1] unevictable:89077 dirty:0 writeback:0
> > [ 49.511790][ T1] slab_reclaimable:13200 slab_unreclaimable:4886
> > [ 49.511790][ T1] mapped:9132 shmem:5057 pagetables:273
> > [ 49.511790][ T1] sec_pagetables:0 bounce:0
> > [ 49.511790][ T1] kernel_misc_reclaimable:0
> > [ 49.511790][ T1] free:603082 free_pcp:0 free_cma:0
> > [ 49.511790][ T1] active_anon:2374 inactive_anon:19302 isolated_anon:0
> > [ 49.511790][ T1] active_file:0 inactive_file:0 isolated_file:0
> > [ 49.511790][ T1] unevictable:89077 dirty:0 writeback:0
> > [ 49.511790][ T1] slab_reclaimable:13200 slab_unreclaimable:4886
> > [ 49.511790][ T1] mapped:9132 shmem:5057 pagetables:273
> > [ 49.511790][ T1] sec_pagetables:0 bounce:0
> > [ 49.511790][ T1] kernel_misc_reclaimable:0
> > [ 49.511790][ T1] free:603082 free_pcp:0 free_cma:0
> > [ 49.511790][ T1] active_anon:2374 inactive_anon:19302 isolated_anon:0
> > [ 49.511790][ T1] active_file:0 inactive_file:0 isolated_file:0
> > [ 49.511790][ T1] unevictable:89077 dirty:0 writeback:0
> > [ 49.511790][ T1] slab_reclaimable:13200 slab_unreclaimable:4886
> > [ 49.511790][ T1] mapped:9132 shmem:5057 pagetables:273
> > [ 49.511790][ T1] sec_pagetables:0 bounce:0
> > [ 49.511790][ T1] kernel_misc_reclaimable:0
> > [ 49.511790][ T1] free:603082 free_pcp:0 free_cma:0
> > [ 49.540078][ T1] Node 0 active_anon:9496kB inactive_anon:77208kB active_file:0kB inactive_file:0kB unevictable:356308kB isolated(anon):0kB isolated(file):0kB mapped:36528kB dirty:0kB writeback:0kB shmem:20228kB kernel_stack:640kB pagetables:1092kB sec_pagetables:0kB all_unreclaimable? no Balloon:0kB gpu_active:0kB gpu_reclaim:0kB
> > [ 49.559797][ T1] Normal free:725372kB boost:0kB min:3456kB low:4320kB high:5184kB reserved_highatomic:0KB free_highatomic:0KB active_anon:0kB inactive_anon:0kB active_file:0kB inactive_file:0kB unevictable:8168kB writepending:0kB zspages:0kB present:904816kB managed:850976kB mlocked:0kB bounce:0kB free_pcp:0kB local_pcp:0kB free_cma:0kB
> > [ 49.578804][ T1] lowmem_reserve[]: 0 17503 17503
> > [ 49.583423][ T1] Normal: 174kB (UM) 58kB (UM) 516kB (UM) 432kB (M) 564kB (UME) 16128kB (UME) 13256kB (UME) 11512kB (UM) 131024kB (UM) 62048kB (UM) 168*4096kB (M) = 725372kB
> > [ 49.610167][ T1] 94107 total pagecache pages
> > [ 49.611470][ T1] 786302 pages RAM
> > [ 49.612475][ T1] 560098 pages HighMem/MovableOnly
> > [ 49.616779][ T1] 13460 pages reserved
> > [ 49.617982][ T1] ptm ptm2: ldisc open failed (-12), clearing slot 2
> > [ 49.626959][ T1] init: Failed to create pty - disabling logging for job
> > [ 49.629022][ T1] init: Temporary process spawn error: Cannot allocate memory
> > [ 49.646968][ T1] init: tty2 main process (1383) terminated with status 1
> > [ 49.649001][ T1] init: tty2 main process ended, respawning
> > [ 49.655606][ T1] init: tty6 main process (1386) terminated with status 1
> > [ 49.660402][ T1] init: tty6 main process ended, respawning
> > [ 50.484648][ T80] [main] 584268 iterations. [F:501901 S:82364 HI:148089]
> 
> -- 
> Cheers,
> Harry / Hyeonggon
> 

