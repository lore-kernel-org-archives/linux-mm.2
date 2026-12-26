Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1ADE5606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 26 Dec 2026 11:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LOaV9Wh0
Received: by kanga.kvack.org (Postfix)
	id 0D1846B05B3; Sat, 26 Dec 2026 06:37:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0348D6B05B5; Sat, 26 Dec 2026 06:37:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DC92E6B05B6; Sat, 26 Dec 2026 06:37:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A87E66B05B3
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 06:37:50 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 1E3E01C315B
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 11:37:50 +0000 (UTC)
X-FDA: 85585934700.26.BED91D3
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	by imf01.hostedemail.com (Postfix) with ESMTP id 42A9B40009
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 11:37:45 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=LOaV9Wh0;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf01.hostedemail.com: domain of yu.c.chen@intel.com designates 192.198.163.7 as permitted sender) smtp.mailfrom=yu.c.chen@intel.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798285066;
	b=mR3/+tVy4/Mpx6EeMHXYGC2a/AUvN59EzrOzqOYFNa6yuV0nY/DPAPLOCJi+Y7QaxNSMKk
	EFBpcPfOqiSQfVg/d8Vt77BTn9iJE9xXm/rBaQHq2yi2N+RZP6Pl0G+rvbUzZtZLADCObf
	9ABxxryOKgjdEeiYYoKDE+cNxTfNMHw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798285066;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=F/A4FYxr8itaqPr5YuZaZin0FeGFqVS/iVUU86M2j+g=;
	b=yCTI8lf5XWFpcm6/CMXUKKNPmlGOrVhI3LQElCISFBFbBT8UN5PGz/2viJ+Y1m+AqEHX3P
	t1J8gs5AxcxRCcGHNk8mfueBrUmPsRGosECzInUP2D0FODPjYEASMmiJg++K3ML2/XNQP4
	R/Dc0BJ1l6uehf9V/CCawtl7uQdajeA=
ARC-Authentication-Results: i=2;
	imf01.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=LOaV9Wh0;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf01.hostedemail.com: domain of yu.c.chen@intel.com designates 192.198.163.7 as permitted sender) smtp.mailfrom=yu.c.chen@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798285066; x=1829821066;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=F/A4FYxr8itaqPr5YuZaZin0FeGFqVS/iVUU86M2j+g=;
  b=LOaV9Wh0MSm1ZGhRAbgucZhiv3Pw6vmpswa1riZ1b8irsHxh6neMdQ2E
   COTBgVT++SR3Jp+n0NOb/bZmDoKyrMDYdkdl8hWzOLolqlq7xzrTvw1jK
   1eK2aX8bcBwEVyED4RGjk9CSajOsu6dsSh3oxXF+LknY/27QdYR89X/ae
   PD49BZqssBzlJFPVdlLE9DJHT5lSJJIlxv4zCmj1IfCWU8SAm9hCyNhHE
   PNxSXeGYeaxC3A5v8P93SnpvmjNw42EQFO2YM1jSBFQInqi8eH2vukp2S
   Z/HU5eQ//mWdcnUxsW9bbbh7Ce9f5eenY5wnUtGMu5r/GysCv/PosgS7U
   g==;
X-CSE-ConnectionGUID: 5yybssuSReaJBTto+DgZQQ==
X-CSE-MsgGUID: q3ALqe/ZSNKlhy/mR5DvtQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7168162"
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="7168162"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 26 Dec 2026 03:37:44 -0800
X-CSE-ConnectionGUID: Ol+CCtgrTj6QoF12pACwOA==
X-CSE-MsgGUID: AYkQS0BwTvSjCR7HeNF09w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="20395383"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 26 Dec 2026 03:37:43 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sat, 26 Dec 2026 03:37:41 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sat, 26 Dec 2026 03:37:41 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.30) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sat, 26 Dec 2026 03:37:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ynjXqquO/4f9AvxEo2YKK4IFoQH4QOwJTWmaYJ0RfryBpHKmeiWNavoAQulHI6IFi7fsZjYNIANUgq9DmlGQ5hZA4GgkkzU5MqfKRNqxIgH2ZAOpfyoMuVbwlgqTu4bZeL7KiZPWOuYXz8U4x5jtw7etNA7lCTYosD9jr18pUpCx/7XL1TYklUSRV5Lmw8/WM6EB/Fjw7ke289k9Ctji5qRkqZA2YkUQVLWCzaNYVK/EfBBI+XUkvraKSGXFuc4AfHeu8rVkpM+9JRWz+4GOL624rJTHz11nSSdC8yPmLlxdXOggibOxmioMBQt1PB4so6y1n0H9C6pnL4AzZM3+PQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F/A4FYxr8itaqPr5YuZaZin0FeGFqVS/iVUU86M2j+g=;
 b=D0k+gi5VEXN8ezFN8brbip45QPXlnb/Fl3ipPAW/e0nDs6dLY3UTDO0yfFNu4PyPCM2EHolJ1OCNRi6qa0eppSqMtTAwdmMCOMPK962L7Jl6ZhPW5lpSnoJysOl2R7GWoUf6zriH+Q+6zTDqAO3oDryPVCnaqmQ1bX1aiiGikO2F6WUwgf1Dkgt+5URCHZRlkjPsZow1Nmqd37KFteTOgF2DC8vY2p7eti82AidSaSs8Rlc/18Bkm1FyOWGWb9XRk/RtbZCf823zkrV53TXwNblpGBvq1pzNOdTJt9/sDgjlqX8ejPlK5Hsu4iGdFWM/Y2sLZuG0c8RgQj1uUI5P5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM4PR11MB6020.namprd11.prod.outlook.com (2603:10b6:8:61::19) by
 SN7PR11MB8068.namprd11.prod.outlook.com (2603:10b6:806:2e9::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Sat, 26 Dec
 2026 11:37:37 +0000
Received: from DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765]) by DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765%6]) with mapi id 15.21.0755.012; Sat, 26 Dec 2026
 11:37:37 +0000
Date: Sat, 26 Dec 2026 19:26:41 +0800
From: Chen Yu <yu.c.chen@intel.com>
To: Jianyong Wu <wujianyong@hygon.cn>
CC: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot
	<vincent.guittot@linaro.org>, Tim Chen <tim.c.chen@linux.intel.com>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, "Valentin
 Schneider" <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>, Phil Auld <pauld@redhat.com>,
	"Andrew Morton" <akpm@linux-foundation.org>, David Hildenbrand
	<david@kernel.org>, <maddy@linux.ibm.com>, Michael Ellerman
	<mpe@ellerman.id.au>, <ljs@kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-mm@kvack.org>, <jianyong.wu@outlook.com>, <zhongyuan@hygon.cn>,
	<huangsj@hygon.cn>, <wangfengyu@hygon.cn>, <yingzhiwei@hygon.cn>
Subject: Re: [RFC PATCH v3 00/17] sched: Scale cache-aware aggregation at LLC
 granularity
Message-ID: <ay+kcQBVsl3OgO/R@chenyu-dev>
References: <20261029022036.4002331-1-wujianyong@hygon.cn>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261029022036.4002331-1-wujianyong@hygon.cn>
X-ClientProxiedBy: SI2P153CA0012.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:140::15) To DM4PR11MB6020.namprd11.prod.outlook.com
 (2603:10b6:8:61::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR11MB6020:EE_|SN7PR11MB8068:EE_
X-MS-Office365-Filtering-Correlation-Id: 660be14f-5938-4da6-683a-08df6344a41e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|261223233116899003|7416014|18002099003|22082099003|10067099003|261026140227099003|261022113327099003|261022105027099003|261022075727099003|261026121527099003|261028144727099003|261021135927099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: dkgZ5C7E73RKchPklJl8TMTEnTyUpSj6og63Ny0rwOshvr3b+W5VjoBjlfJPiybE6erDECh2p4l2u5ulUIowoFNfy6lg4XLEUMycn3sFVh8mH2VY4YZOE22FDjlefK/5KCn8FqWx2hLgdISHMAJ353UCNAsOtPJZKRfoNaobPpTt2Gdb2i/CPMJF+FvQwcNeRXq+jitEHNNd006ukxpQfh+InipSawlTREyoA/QkRwGKwIIKcQ8wvjPNB5w2RJ8/P9vnM/o4WSa6i5yQVcYMsH1RfcQaslF0cmIW9uVWhrP38MFFhrTYJVXwS6cc+borHItUu9r+MR9zfBc51v6EHEwBf9ZWqJRIjhdpQ75mwf3AO92DQAYdzsCSqi4UPnZHml+/pOLiHvKfaZWRb7KkFwqNDqqBB84PaDi4Avp6rSIt0jwjxAwlBLaouAKOc3Z254VLqnSwH4JqDnG/U6P25ypVgNw5EoBjo8p+CI7kSVvBG0Wh+ntpw5egvvltY0YT5ryCDse8hlqxMgbCD19txjW9c8gUZkDYkweHQzJuvJXAgn6uigFX8BOGnXwux0Q/0gn/VxjgZ9Hjx0GAZL6KHPL94G7CEUjCezqQVVirzld2N2+gSVM8/niNBf/84Zhh
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB6020.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(261223233116899003)(7416014)(18002099003)(22082099003)(10067099003)(261026140227099003)(261022113327099003)(261022105027099003)(261022075727099003)(261026121527099003)(261028144727099003)(261021135927099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?9w+XGt9Jhd4qwyoKasAZjiLlC1uank/gee6ixWtwc6v/xuZ85zxz+uM6vOCM?=
 =?us-ascii?Q?c3iSPxqF/6n1Uyro+WxCr7vDUyKIKqoUFJtrhOSWC3hpv0lD7h4SBlH66vuD?=
 =?us-ascii?Q?HKj1MFWFK6vxrYQApncdj3BCcIIBa8EevYFs9rstAUd5dgqPCAImvczfT5X0?=
 =?us-ascii?Q?Oe0SAKHU+EKqzH3zJwOVtAgPDq5ybchDsizKnFFyYU/7ww3YPgUwlDqHkXpl?=
 =?us-ascii?Q?giGtZCv5qz//x/hoQBdMXek42V1LI+kESxfty6YpLKiyIhQbkpUShZ3IUaC7?=
 =?us-ascii?Q?c29nvd+ZFmq+omFn0C5865vDAwmnXtNIg134gDDfOKAJhzcZYgvM7NUMhw0i?=
 =?us-ascii?Q?4ReiW3djmPwwA+ijEasivFHb2gys9D5Nn7feULK2KCIjZ5Z+J3yhamTX5L0n?=
 =?us-ascii?Q?tEeDyVTVjMmK5FvebiMOrVTuYnlFFPMOZN5q7pzSSTskb8E4+sCTTkXp6UcL?=
 =?us-ascii?Q?j7UmDc1yHxK9ZMMKPeb2rsBvNgYX8O0d69MoOVUYJ+ZF2qH1AbwTY0JHADE5?=
 =?us-ascii?Q?p+5nJYebuKQKUspuzF01ZBpl0YGfSWJ80Y/N8fYpZvDctLg5EhnVYz3GVoDg?=
 =?us-ascii?Q?aYZ3ryS1iBfcJad0k0LvjFkm7Q1+VDEiYozp2IL7nJo9wU7Z2aOTPCe9EPCR?=
 =?us-ascii?Q?b0gtlt5rzyR7IsU/PIlHG7TslENkd88tMBDDmhjH8BRqDvgvb5ZAKvqOXx2w?=
 =?us-ascii?Q?DPxrEDmVZOfCgvD5N//3pb4h4UihS8nPXXrZHP9pCgf35y97MyzZyAlRg2JJ?=
 =?us-ascii?Q?hCzyEirPOG+OW2zxmXHyVLdSDs9mlntjZayw2uLisGVde1A3eoSXlXZfLdri?=
 =?us-ascii?Q?Blwti9KwW05EYoH+unoyjoQeWR4NpUrPXZ/PPwC313fX4pI7uHGqMX5rHi/m?=
 =?us-ascii?Q?fX468rW6eiJL3z4dLRwsg8Ad81Fxn3Or9r55n3gNgHCbfIM1Td2BGtLyGHm+?=
 =?us-ascii?Q?fykRJy3/Vrle1AnTumOR/MA4EXh13bBSYxCwxNr7yeWjUK5uTeWLBLUkMve5?=
 =?us-ascii?Q?FI+VFl1QuG9CC0V8VmSjgTBFRWDykF9TvEJABmQYRUw/ZD0Xau9vm4Dj6AAy?=
 =?us-ascii?Q?15EWrPY5vigKQ6/BckDv0Nvn3bbX9xgQDJuO5V34p3rXRRG9uFGU329cFnY1?=
 =?us-ascii?Q?joVLMRqbP/lKz2pTbY4duBMSLqDcVYu6u6FxgU+40jP7vMSk7G4IWqPpSLg+?=
 =?us-ascii?Q?dqvXIABQ2os/8j/Ex1QZxeZvzpCktG/knWIrHW7yAeBa5pl3ReeIAYbPrmlm?=
 =?us-ascii?Q?aYCaPRCtJNbiJOtKAwsBYaax9827Azw7/m4TNearkDJSKPGhK5MjrLapqd4C?=
 =?us-ascii?Q?RH6G2ADerjKYm1pxe/7iOnNeaSzTg7QC2DtncWjnen6hcZmmHFDN6pre09/j?=
 =?us-ascii?Q?En2P6sOH5QdH7yJ4eZcqzIdAtBPVmrXziXyM7XOd9eCwgxl766b4h0BEJYhG?=
 =?us-ascii?Q?1whpZ8CR0OirD1Xuf3tgwrpeiMUY7ptj6jXkzaZi926rGSFLy5CQN2WLPQu3?=
 =?us-ascii?Q?j7wN7nBZj4xZFc1T3v37Rzo2pAOY8HUjW0rpdixtnW2TIS0hEE5Bt6G6h/JS?=
 =?us-ascii?Q?oxhSVVwv8zwtvKpYFDoQN3i5MNpkxONRp6wUZSvvK5VA2aVJkti/Sn/ApJn7?=
 =?us-ascii?Q?MRPEeDOoqnhsWzSRbjJMvaPO6hXPnVCr5rRtqHooUG1N6DF6n6kAbPtOdMAq?=
 =?us-ascii?Q?wsN7mf4dB0P6RgAPkbOWtN1WJBxKbTf3omDZxlzlpGfMKaqvItsBG1VVoeIP?=
 =?us-ascii?Q?MM+E7qR1vw=3D=3D?=
X-Exchange-RoutingPolicyChecked: ZlvJxOeYhVCcqCPc8ys++XUS1VUHQC2dP6+IhEmawNroOEJR0U8eEZLMSZF/74ZhiMlaqlP59L0XRoBWD9bwwdXEGtrvSWXv+/30XDThYYzTjGIoi0oKWv+ESjiY7/F0PRfNWa24MdJ7tXlcJTjOnjLW8G58U6X4JeHi9VyrPDNRoUx2lz5IAmPIHtqwtaIHYbSqPQxrHl7V9MNQrGwbUrdqs93h5rptQExClL1Z8GNd6mRRo0BefJTjXHuOUsd5x/rKacENs2XrIGfhqkJL7AaRNTtG5M0mbGG8SUa3Q6nS3K7EKPZs9Lip7Whme02uRmVXUzAn9NVOtZADdTKbZg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 660be14f-5938-4da6-683a-08df6344a41e
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6020.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 11:37:37.5236
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SGAKTIzQVWDj+fCK2ko8aQbO9lYkznRnti+qEfQ8ESfZXFJZXQ6KwkotcEIIiuDLypnWVfgQ6idqtWBUSQzsoA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB8068
X-OriginatorOrg: intel.com
X-Rspamd-Queue-Id: 42A9B40009
X-Stat-Signature: cpk73ftw1gtwnhtu7q8xzoyzt6z596u5
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798285065-460162
X-HE-Meta: U2FsdGVkX18A2asfpPMO9mybLFawfiwwB70+uFcCKio5To7d+Q4DR1ZMdvuyqgyTRlWm7SMEoFDRgl7ungNMQZKrnKQvqaChdF5t4UlJ33PJtzpFGmpP500uC6oIVq0qYXsOD5DsJvrdHSN0QJPzgj9pHzjg60125uk7xOuSKr4Ur83WYAFEQ3xuZArOqRmyn6TfxGSSE4DBHlAC5zLUnbMfbn+PKuBsjrzDqYlMH66IJ6Td1JOAJoQaAUN+uYqTQeZuJee9aY+3v4D7j/dMpuQN/vNc7tP/Gp3pVIoEO+ooGxX9vBkvQVspXc08NoSr4P6JU0ZQmnZqqZormuY8nL6OOyc4x57zwuTwhmauDSbfKKc0QyBwV4NwqIU7zPd8wfj6vPBppKOx+tKjs79wVt2uaihoGuhQciWaTw83aVuW1MYM3LpZKm/LR6SU4/XGxAFni0exrrE5nJ1ueEcYanMeB2CJ6g+ObBpyiwFCrbJ0mCCz7tw9Di9g6Vyy1/Mzz/sK2zeFm85L2fa9QL2GtizmHGa/S7rLJWoUfzUWgwBLQEtHtK8XTV6bek8/J6jSMI+anLD/nuAUcnBUUan7ZEl1eyORG/mf3stNE73V//EGVLEz58AxZihunClMxWWX+QwvDVYnfzhfSAgVEvBfp+FOdJbCY5gkKq3S029069k09xKi9tyQYuE9XBOtOxsodVWPHCla7txpOOA1dKgLI52LvUl1rcxXwbn8Z0XIzRBy6Wesuq35HP6iyhwwZCqM3knbBG+RyWLNsi2qrZcec3uc0cg/YGSGq/4rKkg9zFWTRuGs4LCI4bSuzmd3uQnYlMtsJhh4KyU5dxa3x3IvMKXJGkPZVd3odD3C3LZ5V+Epmg1hYrz379FVsc8aXgiAXaemsX/H934/TS6rS9YY3a6cOKMPlZwxPwZWBPZJ26adFY01xLyCU0UWbsxwUu+KmeKutiJlKp4CBPsn9/E
 9prg+CGU
 spkCBUBqln1yTPsKCfowEzJg7yu139uBty/4VOANQmMor2miWNUJqOim+pB0ibNwCCKEQEENKAxdNlmeFlWTtiH4lAOi3wSp4DkwMc7VK3lGoNjyzu+FL26T/x2iA/WZYupjVWLeDdw1Lrjxkma/2WJ1++r6jAOd5RCSV/iLkuK/YRarTeM2QYEcC4vETXaiaRFjItPNwX66IINg+AGcg/TiX0eTbTUx5NG/I2fWBB5xI5tmPDq6FEMW3808TCn9vHRCWBHVN0RuIPmm3prXXV5XM1LJLzMOzOL6Gc6CMWeKA+ray8I400Bl1biHb5h5NQgr6XVPDSR52HNhnz8zmz3yadeu/ros2DaQhsp50Kjb9/PfkaMET3q2XO6yMT8otFirNzSLrWc0hOtJZ5zBoJMbaqO7fJiQZK82oSfpbPbhd1TSTWobglD/BprKLa4GyO53Fpcu/5+mIEr8asW8CIxJ8suTY1afCzVrZDx/ccbsQYsa22DkXe0UHjofxBYAhVE1MgjsvmbDU8f6TMTf/AjweKkhvK2x4fxJoOuHiO1FYJDUDPVF6M3TNwCBJiKSI+YkThzYpbZbMgUF9iRky3zRrEDj+Rb6PW6VepORand5K2wPJ3IVf9jW6BoYnXqEfMHFYkojqWmgfbOo+xLjJjZHqcwwuSyqC5n3rUJdL8dYa+8p47c9hzELstF7C0foGueVhgIG9vPACXOMV+vzRGoR+0HM5rxseR8V/yQ/O9M+kVpg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jianyong,

On Thu, Oct 29, 2026 at 10:20:18AM +0800, Jianyong Wu wrote:
> [Problem Statement]
> The current cache-aware scheduling implementation adopts an
> LLC-centric task aggregation model. While effective for workloads
> that fit within a single LLC domain, this design is fundamentally
> limited by its fixed aggregation scope and cannot scale across LLCs. This
> is especially important for systems with a large number of NUMA nodes and
> LLCs. On such systems an LLC can be small, e.g. only 4 cores, so
> aggregating threads into a single LLC does not help much.
> 
> Aggregating threads across LLCs and NUMA nodes can reduce cache-to-cache
> communication latency. If memory placement follows the threads, it can
> also reduce remote memory access latency and improve effective bandwidth.
> 
> [Proposal]
> There are several ways to scale the load, e.g. along sched domain
> boundaries, NUMA nodes or LLCs. Peter Zijlstra suggested scaling resources
> at LLC granularity, and this patch set implements this idea.
> 
> To achieve this goal, the first question is: once the preferred LLC is
> saturated, which LLC should take the extra load? For a system with more
> than one NUMA node, the node distance can give us a rough answer. Once the
> NUMA node that contains the preferred LLC, which we can call the
> cache-preferred node, is saturated, choose the node with the least node
> distance as the next node to aggregate threads on. The open question is
> how to break the tie when more than one NUMA node shares the same node
> distance, and the same question arises for intra-node LLCs.
> 
> This patchset uses triangular numbers to break the tie at the node level
> and the LLC level; patch 2 gives the details. We can build the LLC
> affinity sequence in two levels: the node level, which follows the node
> distance and also uses triangular numbers to break the tie, and the LLC
> level, which uses triangular numbers only for the cache-preferred node and
> uses just the LLC ID for LLCs across nodes. The sequence for each LLC is
> fixed as long as the CPU topology is unchanged and is prepared at system
> initialization time.
>

I agree with this direction for generating offset sequence and leverage the
inverse array to figure out if we are moving closer to preferred LLC or not.

One thought below:
Would it make sense to split this series and start with the in-node
part only? That is, keep the LLC affinity order within the preferred
node, and leave out the NUMA distance based node ordering for now
(patches 2 and 3, and the NUMA parts of patches 8 and 9).

The policy within the preferred node(this is the NUMA balancing's preferred node)
would be generally the same as your current strategy:

- Moving closer to the preferred LLC: allow it if the destination LLC
  has room, or if the source LLC is noticeably busier and the move does
  not reverse the imbalance.

- Moving further away from the preferred LLC: forbid it if the source
  LLC would drop below the aggregation threshold. Otherwise the source
  is full enough, so leave the decision to the generic load balancer.

Cross-node migration would keep its current behavior.

This would make the core idea easier to review and to evaluate on its
own. Once we get endorsement from the community, the NUMA distance ordering
can be added on top as a follow-up series.

BTW, I think the per-node offset[] and inverse[] arrays need a better
description in plain language, in addition to the formula. Otherwise it
takes the reader some time and has to use AI :( to understand why the code
looks like this. A simple example of why they are introduced would help,
something like:

offset[] lists, in priority order, how many steps to move forward from
the preferred LLC. inverse[] is the reverse lookup: given the number
of steps from the preferred LLC to another LLC, it returns the
priority of that LLC (0 is the highest, the preferred LLC itself).

Example, 8 LLCs in the node:

offset[]  = 0 1 3 6 2 7 5 4
inverse[] = 0 1 4 2 7 6 3 5

With LLC2 preferred, LLC0 is (0 - 2 + 8) % 8 = 6 steps away, and
inverse[6] = 3, so LLC0 has priority 3 for LLC2. In the other
direction, offset[3] = 6, so priority 3 is LLC (2 + 6) % 8 = 0.

Both arrays store steps relative to the preferred LLC rather than LLC
IDs, so one copy is shared by all the LLCs in a node.

thanks,
Chenyu
 
> Based on this LLC affinity sequence, we can aggregate threads in the load
> balance part. It can be split into two steps:
> 1. find the right source group or rq to give the most affinity
>    improvement. An affinity gain is calculated here as the criterion,
>    since we are not only concerned about the single preferred LLC;
> 2. replace can_migrate_llc() with can_migrate_llcs() to support the
>    migration check for migration across LLCs.
> 
> Working with NUMA Balancing is the hard part. This patchset changes the
> way to select the preferred LLC among all the effective preferred NUMA
> nodes of all threads inside the group, to reduce contention and make the
> preferred LLC stable. It also relieves some migration limitations that
> were tied to the preferred NUMA node. However, it's not enough and the
> issue is not completely resolved yet. For example, a task with a preferred
> NUMA node that is not in the range of the thread aggregation may wander
> around, as it respects NUMA Balancing prior to cache-aware scheduling.
> 
> Changes since v2:
> (1) Drop the artificial node distance and LLC distance and use
>     triangular numbers to build the LLC affinity sequence instead. The
>     affinity gain calculation is changed accordingly to use only the raw
>     node distance as the weight; otherwise the weight is 1.
> (2) Simplify the thread migration decision policy.
> (3) Drop the load utilization estimation as the aggregation range for
>     simplicity.
> (4) No longer limit the task migration functionality of NUMA Balancing,
>     and drop the tunable added in v2 for it.
> (5) Address other review comments on v2.
> 
> Changes since v1:
> (1) No longer scale resources based on sched domain boundaries.
> (2) Add a new node distance matrix with no duplicate values within a row.
> (3) Add an intra-node LLC distance matrix to rank candidate LLCs
>     relative to a given preferred LLC within a node.
> (4) Change the way affinity gain is calculated.
> (5) Change the way migration permission is decided.
> (6) Fix saturation issues in some tests like schbench.
> (7) Include all preferred nodes related to the thread group into the scan
>     range.
> (8) Add a tunable to enable/disable task/page migration for NUMA balancing
>     independently. (Suggested by Chen Yu)
> (9) Estimate whole thread-group utilization to derive its LLC capacity
>     range.
> (10) Permit migration to an LLC within that estimated range, even when an
>      earlier LLC in the affinity sequence is not saturated.
> (11) Walk LLCs in the preferred node from the preferred LLC.
> (12) Fix a bug in the debug print patch. (Suggested by XIAO WU)
> 
> v2: https://lore.kernel.org/all/20260827122816.756234-1-wujianyong@hygon.cn/
> v1: https://lore.kernel.org/all/20260625030759.25928-1-wujianyong@hygon.cn/
> 
> [Testing]
> 
> The baseline kernel is 0f23d56f17fd. On each machine, the baseline and
> llc_gran kernels used the same boot command line. NUMA balancing was
> disabled.
> 
> Testing was done on both Hygon and Intel systems.
> 
> Test on Hygon machine:
> 
> Hygon machine with the following topology:
> * 2 sockets
> * 4 NUMA nodes per socket
> * 4 LLCs per NUMA node
> * 4 cores per LLC domain
> * 2 SMT threads per core
> 
> Functional test:
> aggr_tolerance=90
> 
> Ran a busy loop test program with 4, 8, 12, 16, 20, 24, 28, 32, 64, 96,
> 128 threads. The scheduler is able to scale resources at LLC granularity.
> 
> Performance test:
> aggr_tolerance=30. With this setting, cache-aware scheduling detects
> workloads whose load exceeds about 100 CPUs and gives up aggregating
> them, leaving their placement to the generic load balancer.
> 
> hackbench:
> (lower is better, normalized to baseline; the figure in parentheses
> is the standard deviation, as a percentage of the mean)
> test cmd: hackbench -T -p -f $f -g $g -l 100000
> Each configuration was run 10 times.
> 
> fds    groups  baseline          llc_gran          lg improve
> =============================================================
> 2      1       1.000 (22.88%)    0.961 (6.80%)          3.92%
> 2      2       1.000 (58.74%)    1.018 (16.30%)        -1.79%
> 4      1       1.000 (56.23%)    0.732 (15.58%)        26.79%
> 4      2       1.000 (19.70%)    0.611 (13.99%)        38.92%
> 8      1       1.000 (20.86%)    0.581 (7.84%)         41.87%
> 8      2       1.000 (8.65%)     0.662 (9.03%)         33.82%
> 12     1       1.000 (13.33%)    0.658 (8.98%)         34.24%
> 12     2       1.000 (8.03%)     0.726 (3.47%)         27.42%
> 16     1       1.000 (10.21%)    0.684 (5.55%)         31.64%
> 16     2       1.000 (5.60%)     0.800 (2.80%)         20.02%
> 20     1       1.000 (7.44%)     0.719 (4.88%)         28.07%
> 20     2       1.000 (2.72%)     0.890 (3.72%)         10.99%
> 24     1       1.000 (6.05%)     0.759 (6.27%)         24.07%
> 24     2       1.000 (5.07%)     0.935 (4.41%)          6.54%
> 32     1       1.000 (2.61%)     0.813 (7.51%)         18.71%
> 32     2       1.000 (2.95%)     0.990 (5.07%)          0.97%
> 48     1       1.000 (3.33%)     1.020 (1.73%)         -2.01%
> 48     2       1.000 (3.65%)     1.069 (3.50%)         -6.90%
> 
> schbench:
> p99 wakeup latency (lower is better, normalized to baseline; the figure
> in parentheses is the standard deviation, as a percentage of the mean)
> test cmd: schbench -m 1 -t $threads -r 30 -w 5 -i 100
> Each thread count was run 10 times.
> 
> threads   baseline          llc_gran          lg improve
> ========================================================
> 2         1.000 (4.60%)     0.888 (8.11%)         11.18%
> 4         1.000 (50.00%)    0.538 (6.43%)         46.15%
> 6         1.000 (59.38%)    0.676 (25.71%)        32.37%
> 8         1.000 (15.89%)    0.332 (31.26%)        66.81%
> 12        1.000 (25.56%)    0.375 (19.52%)        62.50%
> 16        1.000 (33.80%)    0.326 (14.20%)        67.41%
> 32        1.000 (33.04%)    0.198 (5.48%)         80.23%
> 48        1.000 (59.48%)    0.199 (2.47%)         80.15%
> 64        1.000 (44.07%)    0.525 (6.82%)         47.52%
> 96        1.000 (2.43%)     0.665 (4.78%)         33.53%
> 128       1.000 (9.60%)     0.709 (15.49%)        29.07%
> 
> The baseline sometimes spreads threads across sockets, which may
> contribute to its high p99 latency. Across the ten runs, llc_gran has
> lower run-to-run variation of the reported p99 in 7 of the 11 cases.
> 
> llc_gran improves the p99 wakeup latency at all 11 thread counts. The
> largest reductions are at 32 and 48 threads, both around 80%.
> 
> hackbench improves in most configurations, with regressions at 48
> fds for both group counts.
> 
> Test on Intel machine:
> 
> Intel Xeon Platinum 8592+ machine with the following topology:
> * 2 sockets
> * 2 sub-NUMA nodes per socket
> * 1 LLC per socket, shared by its 2 sub-NUMA nodes
> * 32 cores per sub-NUMA node
> * 2 SMT threads per core
> 
> Functional test:
> aggr_tolerance=90
> 
> Ran a busy loop test program with 4, 8, 12, 16, 20, 24, 28, 32, 64, 96,
> 128 threads. The scheduler is able to scale resources at sub-NUMA
> granularity.
> 
> Performance test:
> aggr_tolerance=4. With this setting, cache-aware scheduling detects
> workloads whose load exceeds about 100 CPUs and gives up aggregating
> them, leaving their placement to the generic load balancer.
> 
> hackbench:
> (lower is better, normalized to baseline; the figure in parentheses
> is the standard deviation, as a percentage of the mean)
> test cmd: hackbench -T -p -f $f -g $g -l 100000
> Each configuration was run 10 times.
> 
> fds    groups  baseline          llc_gran          lg improve
> =============================================================
> 2      1       1.000 (1.22%)     1.006 (1.10%)         -0.56%
> 2      2       1.000 (2.84%)     0.989 (1.17%)          1.09%
> 4      1       1.000 (1.17%)     1.000 (1.33%)          0.03%
> 4      2       1.000 (3.40%)     0.985 (1.92%)          1.53%
> 8      1       1.000 (2.75%)     0.988 (0.74%)          1.23%
> 8      2       1.000 (2.48%)     0.954 (0.66%)          4.56%
> 12     1       1.000 (3.88%)     0.907 (0.39%)          9.26%
> 12     2       1.000 (5.99%)     0.964 (2.31%)          3.62%
> 16     1       1.000 (0.34%)     0.981 (0.31%)          1.90%
> 16     2       1.000 (13.26%)    0.891 (3.06%)         10.92%
> 20     1       1.000 (12.67%)    0.873 (0.68%)         12.65%
> 20     2       1.000 (14.32%)    0.739 (1.71%)         26.12%
> 24     1       1.000 (4.02%)     1.079 (1.88%)         -7.94%
> 24     2       1.000 (20.92%)    0.861 (5.47%)         13.95%
> 32     1       1.000 (15.59%)    0.934 (8.75%)          6.65%
> 32     2       1.000 (7.64%)     0.905 (6.66%)          9.54%
> 48     1       1.000 (22.96%)    0.846 (3.41%)         15.45%
> 48     2       1.000 (4.26%)     1.026 (3.49%)         -2.62%
> 
> schbench:
> p99 wakeup latency (lower is better, normalized to baseline; the figure
> in parentheses is the standard deviation, as a percentage of the mean)
> test cmd: schbench -m 1 -t $threads -w 5 -i 100 -r 30
> Each thread count was run 10 times.
> 
> threads   baseline          llc_gran          lg improve
> ========================================================
> 4         1.000 (20.56%)    0.882 (0.00%)         11.76%
> 8         1.000 (28.63%)    0.811 (0.00%)         18.92%
> 16        1.000 (28.63%)    0.811 (0.00%)         18.92%
> 32        1.000 (19.76%)    0.938 (0.00%)          6.25%
> 48        1.000 (15.70%)    0.930 (0.00%)          6.98%
> 64        1.000 (23.42%)    0.625 (11.71%)        37.50%
> 96        1.000 (12.80%)    0.893 (7.03%)         10.71%
> 128       1.000 (23.37%)    1.185 (30.09%)       -18.48%
> 
> For 4, 8, 16, 32 and 48 threads, all 10 runs reported the same rounded
> p99 within each case. This shows stable p99 across repeated runs at
> microsecond resolution.
> Overall, llc_gran reduces run-to-run p99 variation in 7 of the 8 cases.
> 
> In schbench, 128 threads show an 18.48% regression and larger run-to-run
> p99 variation.
> 
> hackbench improves in 15 of the 18 configurations, by up to 26.12% at
> fds=20, groups=2. With 2 to 8 fds, the results stay within about 1.5% of
> the baseline, except for a 4.56% improvement at fds=8, groups=2. The
> regressions are at fds=24, groups=1 (7.94%), fds=48, groups=2 (2.62%)
> and fds=2, groups=1 (0.56%). llc_gran also has lower run-to-run
> variation in 17 of the 18 configurations.
> 
> The regressions in both tests need further investigation.
> 
> The baseline did not consistently aggregate threads within a single LLC
> in these tests. This may have contributed to its higher latency; the
> cause needs further investigation.
> 
> Jianyong Wu (17):
>   sched/topology: Add llc_to_node() to translate LLC ID to NUMA node
>   sched/topology: Build NUMA node affinity sequences
>   sched/topology: Add an iterator for cached NUMA node affinity rows
>   sched/topology: Build triangular affinity orders for LLCs in a node
>   sched/topology: Walk LLCs in NUMA node
>   sched/cache: Prioritize cache-preferred node selection over LLC
>     selection
>   sched/topology: Add per-sd scratch for cache-aware load balancing
>   sched/cache: Introduce helpers for task migration decisions
>   sched/cache: Introduce rq affinity gain calculation
>   sched/cache: Pick the source rq/group with the highest affinity gain
>   sched/cache: Drop prefer_sibling restriction for llc_balance
>   sched/cache: Apply multi-LLC aggregation policy to task migration
>   sched/cache: Allow active balance to spread load from a full LLC
>   sched/cache: Consider LLC load when selecting a single-task source rq
>   sched/cache: Include recently used preferred nodes in LLC scans
>   sched/cache: Drop stale preferred LLC checks
>   sched/debug: Show cache placement and preferred LLC in
>     /proc/<pid>/sched
> 
>  arch/powerpc/mm/numa.c         |   4 +
>  include/linux/mm_types.h       |   6 +-
>  include/linux/sched.h          |   1 +
>  include/linux/sched/topology.h |   7 +
>  include/linux/topology.h       |  11 +
>  kernel/sched/core.c            |   1 +
>  kernel/sched/debug.c           |  28 +-
>  kernel/sched/fair.c            | 883 ++++++++++++++++++++++++++-------
>  kernel/sched/sched.h           |  97 ++++
>  kernel/sched/topology.c        | 538 +++++++++++++++++++-
>  10 files changed, 1400 insertions(+), 176 deletions(-)
> 
> 
> base-commit: 0f23d56f17fdfc7db69d51f64c8b91bbab947aa9
> -- 
> 2.34.1
> 
> 

