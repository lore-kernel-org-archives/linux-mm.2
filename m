Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 16785606A327
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 23:44:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gAOaleKx
Received: by kanga.kvack.org (Postfix)
	id F27B36B09BA; Thu, 10 Dec 2026 18:44:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EFFEF6B09BB; Thu, 10 Dec 2026 18:44:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DEEB56B09BC; Thu, 10 Dec 2026 18:44:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id AE16B6B09BA
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:44:23 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D3ABFC08B2
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:44:20 +0000 (UTC)
X-FDA: 85529704680.05.31F53DF
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	by imf28.hostedemail.com (Postfix) with ESMTP id 64126C000B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:44:09 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=temperror ("DNS error when getting key") header.d=intel.com header.s=Intel header.b=gAOaleKx;
	dmarc=temperror reason="SPF/DKIM temp error" header.from=intel.com (policy=temperror);
	spf=temperror (imf28.hostedemail.com: error in processing during lookup of reinette.chatre@intel.com: DNS error) smtp.mailfrom=reinette.chatre@intel.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796946257;
	b=lngG9lGzcFdN/FkAausbDBj/y6HiKfmTMG4A+w8sj2Ahcm8c076cFDjJXD+6uM+PHrqmJP
	aSGH4t1zvPL0wF3Px583i1LADtqviyKe2Jh3NIXCMDHp+QMyRo4pCgAxQds91jKTXLE/uE
	M43PEyln7FdDuIih6WGA+Jx66RhDzSY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796946257;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=h+9b8d6Wly0u4cPCipnDBQPRVLNCNA8G5EOC47bVWwU=;
	b=kKmxUXubuhNbomWaUYz3BARerWGZletQeCM/OvejURAKf1A5XBI4x+abRNHcosbn8RLSnt
	wu+P7xjcP3h4xeVzxclK+SouBoiLsD60SMMBgEJsPfzl1efZQHbwnQu7dMZcvh7IQ86Emo
	9h0F16jYAPT7RN0O+0AN/tD5wnJavkk=
ARC-Authentication-Results: i=2;
	imf28.hostedemail.com;
	dkim=temperror ("DNS error when getting key") header.d=intel.com header.s=Intel header.b=gAOaleKx;
	dmarc=temperror reason="SPF/DKIM temp error" header.from=intel.com (policy=temperror);
	spf=temperror (imf28.hostedemail.com: error in processing during lookup of reinette.chatre@intel.com: DNS error) smtp.mailfrom=reinette.chatre@intel.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796946250; x=1828482250;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=7+9/bmwMU5DfZiJFN0h8LX66FJm+b5XEcYKEvO8c4aw=;
  b=gAOaleKxbs1BSkmEX6jivjPX1uLLk2MWqtLTN5k5Ju/kCli8JTJhFf0s
   q2Igq9vfv/m35D7lJ8gGjsfn+1U8tP5XB7Qg1Y1NC8BRluEThoQv/LNij
   r1HH6paMUK4SP5BpCCJmzhaVmglSqwQik73QruIJ6/wZPiQ8RC0oCs9BL
   W4CPX+ZQtU2I7XZ9mqfuUbTdhp44ikWeL2QFdgpSogwhmrHavHrvv9fy+
   Jf3WODrcpYDQNSh+Hr6hzkqPwW2ACEh/ESs9DZ8fhyRb/OYhg0JA9BC/E
   j6HyFnlVj/08VPE+3ZNvG0LHpJdHh08G63jkSneIwG+2AII6smIag49q5
   g==;
X-CSE-ConnectionGUID: 716m8QyPRSeiMC/XOzuimw==
X-CSE-MsgGUID: Lzzx99OcRgC6Nu703OI7Zg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="717415"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="717415"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 15:43:55 -0800
X-CSE-ConnectionGUID: +4nv7Wz8T5mPcyDO4S/9Yw==
X-CSE-MsgGUID: BtzjQS5tRKmX1sVqSaLCyQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15628293"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 15:43:53 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 15:43:53 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 15:43:53 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.66) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 15:43:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a5KrNStcvko/VeBf6QXbS8CLdarjNNz3j9qSwm2HRH3cq/ITULj63ZjobtfWURJ7ExQMwYzWVMdd69FT38vunMRihVDTAyoVP+bXq57a95HgHqCNIg+Ao7aYQOz874tXjgcHoYLZ9k5Hu9a+GxAWz8iLhKR5Z+kFbQbeHOJVuUBtNVbewuSJRsokY0jY8DSCUEn9PYXL/25EJfNvjy+raeWDYOahYJxw2rQp8eaFdjP1Wx7MRCYIDjTWKW1oeMCXA23cXFuJ/nq8PFoae12UyBtJRmfh66/KdERSCK0ACg5F00Qd8yG3ko0qYaj2virYfyFTVq012Xt5Srqtdk0dyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h+9b8d6Wly0u4cPCipnDBQPRVLNCNA8G5EOC47bVWwU=;
 b=pT6zk/xCuHw64XENFqKan8q5Sc8kCmhwgC/ovg90wwqVVWaa0JdsY4WzvFqRq94EjQMarKovtNht3Smr/V/oDkdBc9u8qPabwlSRqeeSxTLFr59/BR0IUCZ94la8VAqG1jODJ/S6+UaMcfugAv/PO687uGqYk/ojMp/SrVCD26Xoy6HU3kglP1SkSfoyra06jGgTmrE/wlfjX01Yb0K36xe93crSWMQeDkFMeb811ybHs1ED1tSUQ4g1yv+n553nk8P0QPIon4DFJge7ZuGisfjIAylvNtvg8lzfKTsXojoNLqMa53nX+ZIJ6IwHWhRkP9c9ES89BAYdbHs6BCsmgw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by IA1PR11MB8787.namprd11.prod.outlook.com (2603:10b6:208:598::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 23:43:40 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 23:43:40 +0000
Message-ID: <fdf15675-5042-44ca-a964-ad1cca07f6f6@intel.com>
Date: Thu, 10 Dec 2026 15:43:37 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/4] fork,arm,x86,fs/resctrl: Fix stale resource group
 assignment vs copy_process()
To: Fenghua Yu <fenghuay@nvidia.com>, <kees@kernel.org>, <mingo@redhat.com>,
	<peterz@infradead.org>, <juri.lelli@redhat.com>,
	<vincent.guittot@linaro.org>, <dietmar.eggemann@arm.com>,
	<rostedt@goodmis.org>, <bsegall@google.com>, <mgorman@suse.de>,
	<vschneid@redhat.com>, <kprateek.nayak@amd.com>, <david@kernel.org>,
	<ljs@kernel.org>, <liam@infradead.org>, <vbabka@kernel.org>,
	<rppt@kernel.org>, <surenb@google.com>, <mhocko@suse.com>,
	<tony.luck@intel.com>, <ben.horgan@arm.com>, <bp@alien8.de>,
	<tglx@linutronix.de>, Dave Hansen <dave.hansen@linux.intel.com>,
	<Dave.Martin@arm.com>, <james.morse@arm.com>, <babu.moger@amd.com>,
	<fustini@kernel.org>, <jedrzej.wasiukiewicz@intel.com>
CC: <peternewman@google.com>, <yu.c.chen@intel.com>, <x86@kernel.org>,
	<linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>,
	<patches@lists.linux.dev>
References: <cover.1796411500.git.reinette.chatre@intel.com>
 <a157cbf2e2db3ef6a1d81e99395845b4c96681b7.1796411500.git.reinette.chatre@intel.com>
 <2b83a2c2-4814-4d9b-bc9d-54b43faaacba@nvidia.com>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <2b83a2c2-4814-4d9b-bc9d-54b43faaacba@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4P220CA0015.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:303:115::20) To SJ2PR11MB8370.namprd11.prod.outlook.com
 (2603:10b6:a03:540::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|IA1PR11MB8787:EE_
X-MS-Office365-Filtering-Correlation-Id: 4467e644-b1be-433b-3248-08df57176b2c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|18002099003|22082099003|921020|10067099003|56012099006|261026121527099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: hmfwVaU40XkpeowSu32SvutsyMLgKxBpDb46JFNdWjptSulhtlQ4c5x8aVZ1SsKxRvFLT72KI2n23sfcPFuvpHhI9TSbpjDy29GNkRi46XV+kPID/6pqai/u9qqu1qprRzy1VxO3YAiUeKDeQWu/Kr0UENYDV2/aDoLHVtEy3skpURAXltQBkfLjjlbljHVTdrL2U8afvwxeuyRSjCJx+r/YVrs5e11Ng++/MpEsML+yhC4tVUqEbsyvS3f5USPoj+Va9psuVNxCC1/b4Pypavj0i26BWx2BMbROAiViQkhoQHaIbvViI7Dhn0ZGenHcnR8Dwj7Ysv426SrLFOxjvC0Pg7jEUfbWyu5+cexLT6/aNAWsmJdLMcPyLLKz81+pGstytgkibyAJKqQTkfbzbkWi0VQbc7DM4QpGslAA9KYQCl+Feu6/fdpbm+P21OgFGPuVcwhmorCfZcPT9h7yBhtrQ/LjZI3YkXU8MCHDtD4J9RG771oyl4SrFgOLrFxfhG5ALfRJwUgz9Of1/1g+RJT/D2XSiDrbF6jMV+fa4auPd/LG/vvHmOKPyh4ShIlOAlcuIQmj92JpaYX958tWPN9GE4zAby4+vwb2v6o/6heW/oBAVW09i52Xtzgmy02vzRVjbZhUctVBoJVhNbo+N8OHF0rwd6MEERPnVNcKyAP79rwtQj4Uw1rZvaZdRSgtw1mjtLV1foEeMgcwLlshoA==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(18002099003)(22082099003)(921020)(10067099003)(56012099006)(261026121527099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YXdUc2M1WVpNOG5RUmJVYjZKVzFPS0tnejNtNHhDNEdxMHloMTY0QVMyclVS?=
 =?utf-8?B?MWJiU1hBYmdWZXdJNmE2TnB2cEpSTDJiMFIzbmR4ZGZwUnYvc0g4MitpUzdW?=
 =?utf-8?B?RGJkdm9ycTFTODBqUEpmZEhaRlhNcWplOWJsd3dOdk0wZmNqSTJvM1dlc3da?=
 =?utf-8?B?YmlUYUFjMDBZTHlwR2VuRTUyMzVpZFo2Tk1kRmhOQ3FxQUZPa25Sa2M0UHhp?=
 =?utf-8?B?azZiWDgwU3FhY0FDRGtzTFFQbjVxbmhpQy9SNmdSbkE3MU85VTIwd2NWM3Z4?=
 =?utf-8?B?UHgvVGFDc294eHFNdThkc1dKWmxyZUFPN1VxRkhQTWtvTWNBblM5MHpJSHlK?=
 =?utf-8?B?NjVGVXVwZzk0eS9VdUtHMWpDeGN2U0tsTjhmd1RWSEpIZC9yamx3ZlZ1SGxX?=
 =?utf-8?B?V29nZ2FnbytobG9ENmU5K2svbzBtUUIwNE8rcTBwZXBiaGprL2laL0MwZmJT?=
 =?utf-8?B?RkhZL2h1UFNKNzZ0SFlUSEhxQitKTWxMYmpGT09oODNBRnEzREViaWx4M1hw?=
 =?utf-8?B?cVduNGxsRVFZYnBOTE5sazArRjlXdFdZT2F3dXBNcDZVcmZNRmt1WC9ySlpP?=
 =?utf-8?B?MDIzNlpMbVB3aTdTMDkrT1V4RVNCR2JKbUNXYnhCRStPN2d2WEtIZ2tydjRx?=
 =?utf-8?B?T25jMER4SG0wTGRpLzY2N1BUMDlyRGU0OFVWTlJFelhWRVBaWmdESTI2RmFQ?=
 =?utf-8?B?TmUzUGJYM2g2bDJZM0xnS0VTaUNmbyttT3pXK3dUTTYyQmZLTVFZeEpjOXhC?=
 =?utf-8?B?WkcrZFltYTNlTy8zaFgxd1o3VWxzd1kzcUtydi9SRlNCOW1WVVlwdUdlaWVK?=
 =?utf-8?B?RzRVbDNQSXQvTVJSL2pHNU9ncUdaeVF3Y0NQNVN2Vkp2ODc3SXpsdGEwZi9R?=
 =?utf-8?B?dHE5YmxtTHVXMytObGgvM1IwYm1PRzhRUVM1N1pJWjNKTXZzbGhiZzZsNG8z?=
 =?utf-8?B?RGhjMW1BRy9Wb2hGRmdsdWkzdytTQjJMZGZGT2tCVEdWSERqdVY3R21Kazhp?=
 =?utf-8?B?Z1h4aXlsdVJ1TUlVZjkvVTVveU5PYzlNM3RnN0U5ZmJwTWRuTndHblg4THV0?=
 =?utf-8?B?eWxSNENXYjl4b0UxUGRDUmNmbHFqbTA5OUNCRklUd1hMQ1c3VDNiWjVIdjFR?=
 =?utf-8?B?dlpSUm92Znp6NkNGZTBwV1Q5a241eU5WRHZseWsrL0RnUEszbnl6R0FBb3p1?=
 =?utf-8?B?M1htWW9teUVoeER4V0wvTFl6ek8xdjJhUkw0Wi9kU3VxZDMwdGl4MXRRQjNE?=
 =?utf-8?B?UGl1UERBdk03cWkwWmsxLzRYOXQwV0NBQldaeERLYmk1eGVHd3ZnUk8rT3Nq?=
 =?utf-8?B?Y3k4K3VWSjUxT2JDUERhZ0M2ZVhUWm0xY0NHRkZ5NW5FN0JEbVEwbFFrV3Ro?=
 =?utf-8?B?WFhqSHRwNzFhV0xpMTZwVEpvcmJWYnA3QXdLdnBuT0FOcDlnb3A1YU5MV1RE?=
 =?utf-8?B?b25kUWkycndKSVA4SEV5ZzZKSXU5aUdyaUdXUVlhQ2tNb3BDUXR2c1RnVmRM?=
 =?utf-8?B?U2NTdGZxUVB0TGU4UGl6bU82ZTBXVWh2QzhMclRhYXhZcE1xYUcvWjk4OENG?=
 =?utf-8?B?Ti9XQURJQndKTFgwaTF6eVhKdjE0MWZSREZxekVhRkg4aHNxeTVTZ3Z4Mnlz?=
 =?utf-8?B?Q1RNRTFHSlFQS3o2RTBjNVJBc3NNeFVheFBUV25BVGF5RUVHQkZ0UEpndE80?=
 =?utf-8?B?SjI4TzFISno2MWdVTC90SFVNS2RDUmZsNTZ1SE91THVDUDI5cHpXR01vVDgv?=
 =?utf-8?B?eFlBMTh1ZGdkMDhWN2xRMVpCN0xrTi93NVZPclFmNkMxeThUeVIzSFc4MSt1?=
 =?utf-8?B?MEdpY05sUXRsOTBYMCt6WVV2SUxRTWlnNFV2S2RIWnZRRDY5WFlTb2xHdERY?=
 =?utf-8?B?RVdBNkdDSmVVWjBZUGF1VmhKUnVqajBJL1E2MEt3dkJUMG5iWmJkZmp0bXRO?=
 =?utf-8?B?aElJVUZ4b3R6eWgwQmUwVlVvTzZMK01OSzF0bisyY1pIVU82WVZjYUtjWkNl?=
 =?utf-8?B?OEp3ZHBSbE5wWHlLQ3l2UDhnNCtKbjcxVm9GdDNLSjI0RFFjejVMQVdRd0JV?=
 =?utf-8?B?L2FKb1p5aGdCcUZxTExyV3R3QzF5MEZpM1MyYlBEYjBZWG9xNnZNZkkvZ0lJ?=
 =?utf-8?B?UlUzNkFHK3IzU3FkOEFKK2VySndLUDRpWHJVQXBhc0l1WjJmcTloRFNlRGVu?=
 =?utf-8?B?MkZkMng3YkF1LzRqZyt2N2dqM0tBSjlzdE40c2pic0FRYldDbUxOalhzYi9H?=
 =?utf-8?B?L2N5ZGlPbkluT1A5RHFJQmR6WXl1dGEwVmRZOHFYRU5lcE1ySUtGdXBoWWxt?=
 =?utf-8?B?M3dBa2wycVo3Zkg5NWtsTVRaU3k1YnhJd2RadW9vbXVoMEVOWkhGWUxPV1cz?=
 =?utf-8?Q?ZpcJHxhlFWUHLYas=3D?=
X-Exchange-RoutingPolicyChecked: T/oeGv13vIfubGDx0lE5ImJd+1DV+6SfrbOSOS9JHnZvUFZj2t4eh8ROSD3IuQAFuVhrLlnABwdVTevDTkU/9NTpTtnIO8FHG2NAX80mkYI7AlArEiBvrikx7o3bwRY7RMsXWx+APxGBeCw8CBW6JBRyEOUJNIA1K0TxjNsud1XEpn5xx6izCXvBS1mtKwzgUfrhDh9RReNY1p0Og2b+N4obnXp9OcLU9PfgagfeYKRle45eqzB83UbkroJyCSZlWcV+GgT/S3Pc8KExA0lUiNKU+GhE2nUy3qb65YAxv4yp7laeTON9vLUGUPWqySUoQ4wimH192ivy+6hIBz0Kgg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4467e644-b1be-433b-3248-08df57176b2c
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 23:43:40.6259
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yN1zlbZQSFzQRv1OUy06xWctKZn3TLtCkkolb9I9FZmWJbaicFn28YSU4HPPuj2IwrU/mRHwZB/kam6viauJpNYgOJsJTwePtTiX2NJXMjk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB8787
X-OriginatorOrg: intel.com
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 64126C000B
X-Stat-Signature: jq7k4mfwwgo39s34d5q1cq7zacwt5mw7
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796946249-661851
X-HE-Meta: U2FsdGVkX19CV+xynCVOcr/W0fDSEjsp4N595WXj+dqU08kE0eTMNxEwoHLoFR/6GSCZOgHg57KJ0mg5m4WLg/HqHE6OVKuZGUaxWfoH/2nRxfGETGee2ce2w49V4aN6LYNJPDf78ymlxJefGfsfFbpBreMkyHA4gMi25BWzlSmLpmS/n4rNmYAQxKc43VWC2OZXx+LliMNosbyDIprS7Qc4wpYHS/h2Xn9lS5M6s02MIAbMQ93sRDHQvG2BPNM6lC17Ok4adx1uGZMSB/eQ0TQyqmYKeMNTwG4CtJK3QsSWekD0WQgseYFy3twOQMBtY1WEcWDkVZxjDGmH4ib0+ML+8gPTHyF+BHR1g1GRhAczNJ9VmEy61WxmjgGLtzw+oGR2DrinnXYMIzGEtDU9uHHJ0VgVQcSFY/HxCF0yogIAYmMfiWtnkT+UwZwvF7bVGr132Cf1mGEMDkBqy7kGjaa6+V1+AgGMJg6DPbHO47i0X++VfoJRKRqhc1z5j7QSmirn7ngUFQ+YHOqNPIzMp3I/aS7rXVaLk0MwsB2wli3IbnRAj7PowcvhMd75xYQye4Hkgzj3YLHi7QGMTLuWo5HrpGqUZzihWIzDchaQZF8/1ZNKio1k8D38ZIITddMCOZ+9MwDn22KOgWc9Sqlp6Q4SJPcEJ1sLmTO/qC06jCMT7g/wrheuHuCqEetFgFwX9QlbXGloCnZNQvwzHZGubzkDq3OMx6a6YsvUgCp0VZjp6ohNf4yviZ3CpPhTvT8NtpHI+gq6lVwr2OYI6lk1x/fBwpWeiB90NncUa0pY7MjJPBwhrjO3kjurX9vSQ/cFWd5XBMiVoL1dTKgr8IJ61fUiA+Wgaa0AE2m7eU1uSql+Jtpk0a1SIukG9SNoju4lwQYHjBeJTXD7tYrLDi2jdVtVIVD2/0nTaxMCsFt+odFa/7wigCB1SMHeihHWcxJD2eVn3ZieT85FF5oSrCC
 XUkeO4cA
 l1pUS+4F/BCa5187rDESwQcXOCDxABIFTOzpeeICWtT3cjkx4Rc36CGiwwO1gOHHTPLgkcSbbnCPeLs/RZK2TdhGI018CtJFdBlcP9yFio9VZI6Qm+AgTd/dtdpAHx62I11Bb38aPMN87Q3I4NKcPE94t3uRcUwo9Px6cR3A3NNPzSb84MIzPmcnq8jqUcJS+QDyaqsufxONaZj/oVXuuQaHin/oh7kGDJX4pXWRtS6mGPm/K4ScHoFcTorNYDdumUOx2x3O7q/5nafb7P4EDowAO0+NdKd3dBvDvK5LeYgNY5hoU489seRQYVCsRV1LZJWS70iAvdTsYkIEmh1LGb8c4jRUcziaHnd8CyvGtM0AMLQAoW8u11VsoDYnp13VGpT8jTJi2CYpsLVNxpu19PpQwYSojt3P7Prs1qN04ez3HPPVq/760GuM5sdxK/kvJWI//Ca1gO4SHMU7jUZwqhZE2SkgXEUleR3rlayuxsMbKb+ZxfIJYO4w0E0XokhJwWPWwllDF2+4RFfo9NYKp07a+ks//pi/6vVZdYj5BJuRiUU0e2ve43E7GOrH+Uc+MWzbCLRRIeXruQeNMjWBB/nFFk+VfXLqVULRg0Nk6PjjexTulA7y9lxUTAg1kzgeWg9V6DzD8QPYTofGptBFkIQoHpKGZMNvFjrVUWE73nY9Evqg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Fenghua,

Thank you very much for taking a look.

On 12/10/26 2:00 PM, Fenghua Yu wrote:
>> diff --git a/arch/x86/include/asm/resctrl.h b/arch/x86/include/asm/resctrl.h
>> index 8f6edcdcfd87..199ca9af0089 100644
>> --- a/arch/x86/include/asm/resctrl.h
>> +++ b/arch/x86/include/asm/resctrl.h
>> @@ -153,6 +153,13 @@ static inline void resctrl_arch_set_closid_rmid(struct task_struct *tsk,
>>       WRITE_ONCE(tsk->rmid, rmid);
>>   }
>>   +static inline void resctrl_arch_copy_closid_rmid(struct task_struct *dst,
>> +                         struct task_struct *src)
>> +{
>> +    WRITE_ONCE(dst->closid, READ_ONCE(src->closid));
>> +    WRITE_ONCE(dst->rmid, READ_ONCE(src->rmid));
> Is there a reason not to call resctrl_arch_set_closid_rmid() here?
>     resctrl_arch_set_closid_rmid(dst, READ_ONCE(src->closid),
>                      READ_ONCE(src->rmid));
> 
I find that making it clear that this is a direct copy makes the code easier
to follow while preparing it for a smooth transition to the x86 conversion 
to an u64 used for storing the CLOSID and RMID within struct task_struct.

The direct copy is easier to read because it does not mix the "assign this
group to a task" and "fork-time copy" semantics. Avoiding this coupling
prevents any changes to "assign this group to a task" (tracepoints, accounting,
any checks) from being inherited by the fork flow. 
Another way the x86 direct copy makes the code easier to read is that x86 calling
resctrl_arch_set_closid_rmid() while MPAM continues doing a direct copy makes
one look like an oversight. 

When looking ahead at the planned conversion to u64 the copy code becomes
a single:
	WRITE_ONCE(dst->closid_rmid, READ_ONCE(src->closid_rmid))
Cycling the copy code through the setter would result in an unnecessary
split and recombine.

The only functional change between the two solutions is that the suggestion
performs both loads before either store while the current implementation alternates
load and store. That does not matter since the destination is unreachable
and the source is ensured to be consistent via tasklist_lock.

Reinette

