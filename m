Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 36563606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 19:08:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CcoLgyQN
Received: by kanga.kvack.org (Postfix)
	id 9D8286B00EF; Fri,  4 Dec 2026 14:08:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9AFBC6B05B1; Fri,  4 Dec 2026 14:08:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 876CB6B05B2; Fri,  4 Dec 2026 14:08:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4318F6B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:08:23 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8024940309
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 19:08:22 +0000 (UTC)
X-FDA: 85507236444.11.ACDBC6E
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	by imf08.hostedemail.com (Postfix) with ESMTP id 78A7D16000A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 19:08:17 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=CcoLgyQN;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf08.hostedemail.com: domain of reinette.chatre@intel.com designates 192.198.163.16 as permitted sender) smtp.mailfrom=reinette.chatre@intel.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796411299;
	b=r/PrX6H39gGAMGNfE7Un+LAOjAIA8EdVbyhnHtKKWxf/omIDRwgN9cDceDGoG+vWC6AOp4
	JaA9FxU1vzi+MlstuFVWWJY6v6dpbO4KJaMhEIVWirpt57LMfcVPdvkZeGuMB0vNzVBAcF
	lGe4pXILVGOjmX3SB8KIKDUxkqvUHds=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796411299;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=95PtJLOzdZYWYQDkzuukvcNMam0TPzAkkFxo6A5IUh4=;
	b=TL0WWAgN68Y9tTutfb5mBBWmZBqwPJy/xnM+essZNetkWn8/N9kncnEErorFM8hHaUVFbu
	QpQaANSMkBQrY7tw6CJhh4Hm5vXD2u8hpSrb4ObNNqk3OFeROLk3taPW/cFh0Ou3LplnAo
	KZroFroXcfN0vLi8iFAU96a0Vd4/32w=
ARC-Authentication-Results: i=2;
	imf08.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=CcoLgyQN;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf08.hostedemail.com: domain of reinette.chatre@intel.com designates 192.198.163.16 as permitted sender) smtp.mailfrom=reinette.chatre@intel.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796411298; x=1827947298;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=95PtJLOzdZYWYQDkzuukvcNMam0TPzAkkFxo6A5IUh4=;
  b=CcoLgyQNxAU2FKc5MtVGb8GuW73eJdDpjnNbczpTpN/8+lKQPLGjIj+Y
   m9f/MCVM58mXal6xe5xiZNu6mg/JX1NOrPXbV9eIsyliSObI048WTlKx0
   eEQWEdhgwUDzSHb9W3JkuDTSK5gwr98t5afAtETSR4Gh5Ds8onndBgnKD
   SaRlPC+GZz++eGXYFL1TLqv42gHoY7c9e2190TOZGFoXMufFtvVhgVU4B
   DbLwN/q2QCWX0xV0i8zn4fDFOQ5khTjB276Dspkh3Mmw3up65Zeh/U0vu
   M3w11swl8w5zEPaN/3t/GYd9YARAMLAxaUNFbZFc7hz041AXIRS4vkKzh
   A==;
X-CSE-ConnectionGUID: +uLGoCHSQ26dcPChoxJEYQ==
X-CSE-MsgGUID: lX/ZxAKMTwqzNoKllTfvrg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5408944"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5408944"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 11:07:37 -0800
X-CSE-ConnectionGUID: 1Oog4D7bRQif02AvSLia3Q==
X-CSE-MsgGUID: jxSPWMorTsqca3CZJc2TnA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14474793"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 11:07:37 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 11:07:36 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 11:07:36 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.12) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 11:07:36 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fAckMI4PiFRH0dA48U/l/vJXCY6QhxZdrXeCv/6kxqKn9Fm7WIZ5GK0APtCIQObSO6FSapjBZ8bmgVKyCNgnFGeZympGJc4WLkSYQ0Q6d4HXxWX0SLgBDYUDxnkVczzWzXujLzOVvoGNrnpykWX9O4EpC/u90A810jY0f3FgYEqsY2rz5aoSH2PVYfOA8o3zkZR8/ne+RVH9iw8otZorUrTrU1LgvwskU7+P1D6UCfmboZkKDyksxpFbXx3/C7ZwhqJGNj/MsBrDjVcd1bOji1bmmdrYC8+k+qQxjNT2D+Rk9nY4ZCVVrtlCpEGvop0ZxrYeX0DzaBmizVssf6+rOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=95PtJLOzdZYWYQDkzuukvcNMam0TPzAkkFxo6A5IUh4=;
 b=j77ytjK7DHsJXrcCqJo2Si/cAgOYPXXSJFHYq4O36R/+c/usI/SiPJNjsFTqjV7HZci+VetwFluRKyrcTeaR6Sso/yFlWQCXEagild+9inxhiGu9T7kBnBwN0pEFr/7Q2GrHhpN6NPnjWAMTOCMkBnyW56QBgn2X1iZOEQtaJNmq2bp5DLIYnouSIvZK0MOjVzbNIbSUezLdOyRN38GfaKkf2sUxH3q+tOPY7RaICua7GBvtu+tyPtnVq1FSL9mAbmiqJXDEc3Y5hRETtEvllVmLtgaFdRfPDzVqGPUN9uk5uq7ixvT9A9AyZHUX0n5aY3Q77euetcuj/Rtud/8dvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by CO1PR11MB5169.namprd11.prod.outlook.com (2603:10b6:303:95::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 19:07:31 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 19:07:31 +0000
Message-ID: <d4c4f4f1-b7a0-4ddf-978c-35bd7ff7f7e7@intel.com>
Date: Fri, 4 Dec 2026 11:07:27 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 1/3] fork,arm,x86,fs/resctrl: Fix stale resource group
 assignment vs copy_process()
To: Chen Yu <yu.c.chen@intel.com>
CC: <kees@kernel.org>, <mingo@redhat.com>, <peterz@infradead.org>,
	<juri.lelli@redhat.com>, <vincent.guittot@linaro.org>,
	<dietmar.eggemann@arm.com>, <rostedt@goodmis.org>, <bsegall@google.com>,
	<mgorman@suse.de>, <vschneid@redhat.com>, <kprateek.nayak@amd.com>,
	<david@kernel.org>, <ljs@kernel.org>, <liam@infradead.org>,
	<vbabka@kernel.org>, <rppt@kernel.org>, <surenb@google.com>,
	<mhocko@suse.com>, <bp@alien8.de>, <tglx@linutronix.de>,
	<dave.hansen@linux.intel.com>, <tony.luck@intel.com>, <ben.horgan@arm.com>,
	<Dave.Martin@arm.com>, <james.morse@arm.com>, <babu.moger@amd.com>,
	<fustini@kernel.org>, <jedrzej.wasiukiewicz@intel.com>,
	<fenghuay@nvidia.com>, <peternewman@google.com>, <x86@kernel.org>,
	<linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>,
	<patches@lists.linux.dev>
References: <cover.1795197419.git.reinette.chatre@intel.com>
 <b2e13da64ca3e41207b5d46fb060bccefaf9fecd.1795197419.git.reinette.chatre@intel.com>
 <awO3nYazk97csbpO@chenyu-dev>
 <22918abf-7487-4662-a87b-34c579783e51@intel.com>
 <awhZ2UGIpFDNgcCs@chenyu-dev>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <awhZ2UGIpFDNgcCs@chenyu-dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0377.namprd04.prod.outlook.com
 (2603:10b6:303:81::22) To SJ2PR11MB8370.namprd11.prod.outlook.com
 (2603:10b6:a03:540::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|CO1PR11MB5169:EE_
X-MS-Office365-Filtering-Correlation-Id: c4acadbe-013e-476d-142d-08df5239d8b5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|4143699003|22082099003|18002099003|10067099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261022075727099003|56012099006;
X-Microsoft-Antispam-Message-Info: AGZgF7G7BND59Qqeuujaj6IQi3br3SP4uTmvEFUQQ5b5BIdD2uj/MTU6NpKbr09loMUcea4/WGPecQLgKJ5nln2m9rN2EMlX1Rc8h6dFb3Chwhl0udDlMfqElQEtPgCvKxvBYAHsjt7V4MUP4X/HkihG90QGaIh30dpDqNqkpYVuXAGQYhKmn2YQdinP5Oqcs9hjFAh3TVcyDTEULZHND3J0qGE2jRtShzLXOED6v9UJ1241GvQp13xI8bPDRWoVKAl6PDdZd987Ffz5vQww+BwdS8ti8/k/+xdt+3t8qeCkbM/LWNXmMucEvREHkeJlAp5CmkmeJyGzQL1bRcMektXc+RBJ3FtLovJlB0H2g9tTgB5jltOA0E9RYkIgeDHTZ1Fumx5tPDD9TcOYicVEXrF7Wp8xXQVZhjRZusoYwVEoI/ltBFQAwIjS/V2BBhOi5FvSNrtQi8YZuHyMxtiGXPEWnw+KH4jlAX0O4Q3Oa/DbNSDtuJEZJ9hCrCAVSbnKYmx39b5NqsZCAmXS4ZmdeygBZi+2Q/B2HoxEzjdgoQ42S6hKpeZouppw0/BupUo6TKyM02UmUjJDUi3a2a57NXiB8IjvRMo+bB+jdqq21UWUYJbHReO83tM5f2+rbHGpGUwkqZSzNCWJ9f2wyt/sYkrjT9zbZlLcr0IjquzWUcc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(22082099003)(18002099003)(10067099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261022075727099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZU5BMmFMSmdPdTFVSEtjaHhMQW9HYmtIME5VQkxQYTAwN2hPNUFLbVhXamVo?=
 =?utf-8?B?cW9wQnlQQlZKU1NwcU5KSjBsUVJQTDAzT0l2STZCYlZSaDRkSXZNWWJOcHNs?=
 =?utf-8?B?aVkxSVdUQjBNS0o4MWU3WUdzNnNkZDhPZDdRblNkWE1OTTJPRVczOW44eC9u?=
 =?utf-8?B?cG5hWmx6dllzZ2RmQ3laQWs2eER3NW0zem9LUmxoUlBraFJ4OUQzcWxtLzNj?=
 =?utf-8?B?ZlRRMkRSTmd0WHRoNk92NGFXa0MrbGVRSU1JOXdXUUFlcnZ6OUI3Q2NzL3pT?=
 =?utf-8?B?a3ZWbzB3ekw2eCsyQnpnSG8zM3RJcmQ5cVpCSnNsQk5qbjI0a0I2SDFBbmlB?=
 =?utf-8?B?ay9EZ3h5ZWNtNm83bmwwSUI5LzB3cTFqRGlaUUxLa2J6Rm9LdjdITC9VdEZR?=
 =?utf-8?B?OWg5aEVEZHpLVVBBdkpjdkYvcEZqNkVqVnhwMkNlTk1qa052NkdBQ3E4OFZq?=
 =?utf-8?B?WGE5R2FHTGVuK09kYnZ5alNLeWZNQU5FN0NSUExKYWxTSEk5aElRUEVhSUhp?=
 =?utf-8?B?cUtyUmlZUWI0b0JqR3FheDM1Y2g0TUExYUdRS01NODJ4NjFSSUNHV0VYdXJS?=
 =?utf-8?B?ZUk0c1Y1Y2d4Q1ErajdPNmNSbzMzR1dtQUVmUWV2NFJNUUZaKzgwYStMcXRF?=
 =?utf-8?B?WFpnQ2FpZGxXMVN3QVc0dU5zQWRhV05JRldwN09QblZNSisrSWhQWldJOEZm?=
 =?utf-8?B?b3B6SkR4UDBReENUWi8rRWFaYzBjaWZ5ajQrTG5GWG9XVkc0SUtpMno1OFpp?=
 =?utf-8?B?VHpJN2pvOXdtdEh2NEJEbkluNk55akhqeG5RTGNYSjBkN2dpS3RwTDlweXox?=
 =?utf-8?B?ZjJMekxjVU5DRG9UM1kveUZnWHFwNzlJdEdHa2tPWW9FS0FMMm1ucmZweDNX?=
 =?utf-8?B?WWQwbVBidlNhdEViSEFsL05GU25rM0t1RVhrUmRGNVBleDhXOURabUM2Rk9S?=
 =?utf-8?B?andmY0Z0eWZlaXdlYm95K3FtZkdXWHFSYjFTYS9XVDExQ1pIWjFJbVU3TzNu?=
 =?utf-8?B?TXc4dGgyYmd1RWx0RlNQYTEwOWwwSVlSVURxVG1ja3RQMHorUVErUzBUWU5n?=
 =?utf-8?B?VWxBTk0yVWY3NXVUNldIdVp1VFcyVWRkN2VvSWZLa1M4dUNDenhNZ3BZNnhC?=
 =?utf-8?B?aUgxbkJ1M0ZyZHQ3TVk1WnhKT2NqM2crWlc4MU9oZi93Rk95aXJBZGxlNEpj?=
 =?utf-8?B?L2U0WnR5Nm9LSFdxNFl3SHl4c055dTBZNmNFSFRHaFI0OVdTOHNUZ1E5VUNL?=
 =?utf-8?B?akozcSs3cCtpMHFBMzV5aGNFdkpMNURPUTBZOEd5TnBkOEpCMHo2RXM5eTZp?=
 =?utf-8?B?dU95UTRsZ3UxVitGTjEzOUgzZXVFamdUa3d2RlRJR3FhWWRlbXFNRkJaVnZ3?=
 =?utf-8?B?NDBMU3RNQXhTSENnTHJKeFljeG1QSnIrWnNmYk9aS2p0Nmk5NjdMeTQ0bXpx?=
 =?utf-8?B?RTdTSzM2YURLcVAvWVNEUUozM29WVnJSUXRoNExBUXloZ1VXU1VJZnFmTVpH?=
 =?utf-8?B?SmVVZXhCbjFRR1JiVTBmY0dvTnBNMXNkWmVEdGZhaXhJUWJqODR4T3RJL1BX?=
 =?utf-8?B?RzAvanR4am92ZlJjcVZFQXd5Z2NWLy9aM1RIekRoMmZWU2pLMUVCMFg3dmc0?=
 =?utf-8?B?YWRPUTF2OCtzeG1lSy90cTlIUG0yVGY0V2UyVjFEM3FMV01UZnZJN1JKd3pr?=
 =?utf-8?B?Vmp1S2lFdHNHSFROSU45Sm9yQ2RuM2Z0VlZjaUMxcFFBa1dmRW9xMnJzQmFl?=
 =?utf-8?B?Q1VvVENLZjh5MmFXaVpia3ZobFV6bnl3UitRYlZnYU83VU9xUEtzSTdDTzh4?=
 =?utf-8?B?Nm5KRHFTeVBhTjBNOERnOWFvejFlV25nNlBOTSsrZWg3dEZsUU15UUU5Q3p6?=
 =?utf-8?B?NWFyVktlMW5xYXhZT3NwTEtGNWNieGNhTE9qbUdrTWozdm4ydVJmMVMzRmVK?=
 =?utf-8?B?d2Y0MFBEVGxqU3phYVVoUDVTUlhoTXNvVmdQbVZPUnNwaVNCb2xaZlZ3Z3Np?=
 =?utf-8?B?YmdBY1owZ2t4SUdCaGV5bkkrR00zVWZaK092RFBJMzhFNVF2MCtKMlppTWE5?=
 =?utf-8?B?REFDRmNoMEFsNHZ4emwxa3J5NGh2MnpWdGZTZ3RjVXl1OUpjS3VXM2pWYnhk?=
 =?utf-8?B?anJBZi8wdEN3azVDM0l0cERyQ3NKZHRmRW12RmVIaHR6TVFrZXV5U3VrbFkz?=
 =?utf-8?B?ZFF4L0FyK3lVZUE5T1U0OGpUSEJoT1FwdFEvOXc0SWY3cmxSWlNQK25FakUr?=
 =?utf-8?B?eHVoYk5SN1F4bFo2MndJdStTRWJFL2xnTWdPbENYelpEZE04WUVGVXdYWEFp?=
 =?utf-8?B?NllhK2ZnbW1Pak1aSjQ4RG5VN2dWTWp2a0djc3lEbXBXcmp2TWVnbnVKSlVS?=
 =?utf-8?Q?y2hCedIkQiOqzfxw=3D?=
X-Exchange-RoutingPolicyChecked: iTrw8h7krmM6cb70Sz6Er4VDcm08W65zr84IY4hX6SYCleNYpEbkHepbBgTuvnGY8WOV/N3/ozT/BTyI60olqCum6cr1xFxHLcBn+zJyKVpT/Bprndu++kzn/lMzeA5NpW8IwRUsder2w0XDYt42e9HNBlo8JK+qhCaTdn86r25ChnoQbbx/peiKEGuxApoYc44DmcOLfMzgYJ+VMjp/DBMXZq+hnCWjRlOHTXR4/WMHyDRUA2xsPKRtglC2nNUcIrvAGr74LFFRG85dfPAfprV1X4o81Byzhv9VCBHYrACxpD1bEbXAOwKFmI5Ol3oIReNk/Y3HbBL4hKMwCkTojw==
X-MS-Exchange-CrossTenant-Network-Message-Id: c4acadbe-013e-476d-142d-08df5239d8b5
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 19:07:31.4779
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /d/dACNypsAtc/qIEPtWRjmDXlU7ulAfjW5IXJ5kOLUjCiGUuuiUzrcCpMPiAYiyEAVHnaMsTUjI1KPeF0OUN1h6ez8YEDPIzsvZkqX6/Wc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB5169
X-OriginatorOrg: intel.com
X-Stat-Signature: doutjf7w7rihgzuru4xcixe6nxnm317c
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 78A7D16000A
X-HE-Tag: 1796411297-383956
X-HE-Meta: U2FsdGVkX1+hKkBrwt887JpItHBIXDryTbkyDFow9mukahj1QzmOFXozfSMqvYSD7OWUqWv+6XFpcQYuqmJytsdqpiKRBshw5j4xglA4pEUhS4Eq5lDLXyUu2vkQteRTb8F/FZ/OYhfDph46iYz7L8weMhaRO7YW61HzC6c+o1eDW8c3QYC6NR1FJx+JQhhqwLXRrKKyDNsG6HfhEJ9GlOrwmQL6onILD0mQUrr8zsschgy95/ft9Cu4bHeD2ytJd57k0dTgmeaASBGkBe+HFE3IS+12J093t0jI0dgsQUU7Xypj2qfFLDKQTB9JjyxwNa0godEwCZZSWJrj00Wl1GEtWdDXUyYCYYR8LhAKnvVVHTBGGJ3+wK9qyadbeVJUv1e5NETgGpgYxA0kidGDZ8kYSkfM9stgv71iTm/IRNzQSVPStbqFaG1fDy6Wk410ET2jSQ0jELVexhwGqRF60YpleL/AXBkUp4dtuQmC28mvmwwStRrIMeSJjRg6cNkf9cVmaFjIIzJDzXybHOXy3oO2+2IPnZbyvzr8J+F8xRMPZjkWbu+KbGqrKOub+Qq64k3c9SHdBSRo6K+aRikpguYdfi3l/JKw2tWOI5EFQ5BwGaQMhenRLMf+65mYUZYbu5sZyBfAam1SnZT7Bk4e47Tmiy9h8xo+TxttkWxRZ6FByUplqjQZqpYJYHTByqYeMDH09HYn6rSJG+kProerrxFNyI3O6p45tSN6BYPSpd1Ob+G52+dFH0yoqmuv3ArPie6OuuPHPUciSJ4GmkQkEy4ck0+1OMDRC6AgZRRqwpT1c7Y65RNzRqzBkMBINpv4Szej/GqK6Laj7EYckAeY8TERCBCV7J6zLqtS+o05B95tTezadsAKViYv9K0PF3jjglVdx8G0YzVpe80x/VnSY34GHffCpsDV1jGz+LkZVtd3xWzgVfQZELFhDviuKRzhE2bXfumrr4AcUC5RKZt
 P9U5KtPG
 0TFrY0xSZjP5l9hRAciX/RYIg/h+XdQ/7W2SceTqt/4Pow3NkG8BKFM85qUoXWuuRTRaajeO3yX2YWxfHddmviu8KDgUWO7+Cr5kUflB4ycH5zgYGJ8zsuT37L11VZQr5B1VeWyz5LvU5+5WYdQsYHOiXOVOOGycOomF4uy4iyX23T8/fkjI8qah2DCbg9d9BfIAs0GjR1tnEHV/6aEPF8+ZaabMS5Y+FFD7HQ40ZJANIk5i8aNiZRfTt4iv0hCiE9Y0xxQnjCMS73ESIPnmtrfcsWd074xtQJo/D9UxQdYc081+19z2ExbzZmc151DlIxXZ/mDG6g2e0IVDWf4EXsId5ITvyW2pBmK1bQKqmqG4ciDVQUEP7A0yHIkqJSZGEB6mJdtbmXYWSL7UV7SnTvX3ucpWUD+YlqfdtG9mamV2v5+uRj0RZau00j4P0iDsHKlNi/NMzzj12KmxeZkidh16Y1RUNVnElwCFTnnrwSfx4OwUCK34DOZuhi7NxkwPQKdP7opm25REMCl1xIBmmLwWtOz8A+27qNfP9/5rqfZN21OfmC+6ixeQqpBt4s4SbxRz3N/DTVqSI68Cujk3uk+3Pt2xNLYM2jz0Ktd+UBj0HSCzJVNw+hAoP98sJOmAai7FNomqLdH46r8cc2hwD6lIdQhTpbNJXzltSpaVNEVubT0uOC2VRp5YOxUAu5BZN3F/nwfRHAGUngtAsNmlCnsbP1rSXhUNCCO1tPmypPCLeyeI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chenyu,

On 11/26/26 8:10 AM, Chen Yu wrote:
> 
> OK, I think the current version is ok to fix the race, and we can deal with
> __resctrl_sched_in() later.
> 
> I fed AI with the patch 3/3 to generate a simplified test script, and try
> to reproduce:
> 1. The frequent forked task f joins the task list with group m's RMID, which
> is freed by rmdir.
> 2. A later mkdir N reuses the freed RMID, and task f shows up in the new group N.
> 
> Tested on a 160-CPU Intel server with the script, C does not show up in
> the new groups. 50 cycles passed.
> 
> Tested-by: Chen Yu <yu.c.chen@intel.com>
Thank you very much for this testing. Much appreciated.

Reinette

