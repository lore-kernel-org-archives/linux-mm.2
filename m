Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2D901606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 21:59:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WS/uJGWv
Received: by kanga.kvack.org (Postfix)
	id 0931C6B05B4; Mon, 14 Dec 2026 16:59:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 023616B05B5; Mon, 14 Dec 2026 16:59:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E259F6B05B6; Mon, 14 Dec 2026 16:59:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id B6EDF6B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:59:06 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 3CA8DC058E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:59:06 +0000 (UTC)
X-FDA: 85543954692.02.CCF3AE6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	by imf23.hostedemail.com (Postfix) with ESMTP id 435C814000C
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:59:00 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b="WS/uJGWv";
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf23.hostedemail.com: domain of reinette.chatre@intel.com designates 192.198.163.19 as permitted sender) smtp.mailfrom=reinette.chatre@intel.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797285542;
	b=Jky7tgmcMqVTkp6jeZIZ4g7qrA1J0NEPJ6ycaRsq/AEr6Cq5NN43pNck8/OfnbbtmsydtC
	rdvpw0I3QpyqTu55K6RMYO2ZjTj6tmpYhXUYgtbZWDwgWPvjnEvTpg0DNFUUXW8KdwT6Ez
	jh40hqxFaR3ZnshM/fqq5wddiysty5I=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797285542;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RJxYqNmiEXKHL/9K/JwPSvyZBHnSbvwU8gS5qvtWCtc=;
	b=4yvcQfyjC+Ow5UY58hVPQCDWAq8i1JvjVkfVbFMRHyIojNcXWVKjhqT1irnOahrHUtIHxm
	ycJI6Dc1OX3xcOprWopjJyoypkj9wHMCHctqJa1oSJ4tQ1Cl6rRhcIBBL24XrW/cOfSNmR
	QQUwKTtHtgujr+A1RYmmLeDC+hYEndc=
ARC-Authentication-Results: i=2;
	imf23.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b="WS/uJGWv";
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf23.hostedemail.com: domain of reinette.chatre@intel.com designates 192.198.163.19 as permitted sender) smtp.mailfrom=reinette.chatre@intel.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797285542; x=1828821542;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=RJxYqNmiEXKHL/9K/JwPSvyZBHnSbvwU8gS5qvtWCtc=;
  b=WS/uJGWvSneqBNnkSg1jf2AFKogMo+5upVM4oVDT7rL/NJhmPL1YZIEu
   uap+1A0lbwhTIhftxvCPSyXKqtMGz7pRGcu1MrkaTTd5iFfuOoxa2ZtjN
   T0K2hV5pGqXT8PtUJHnK2jqgqOA8N7avaip1VGN076qkxZVZuMnyNnxCp
   ITXdEUaB/LKga8qYBbZIKP6YaezIo94/uzjPdoP/AZUoL28r3+XyqnDzg
   c87UDYVLrDiysvraG1AcReMwc19+pWpHVvIsYXh+lUn9qEFkKhFwkhaXp
   IKd/pWnIz17PdUgVEw8Y3wTS3zc5XSLqm7vCD91wQFehFAUPK8eeoK2S5
   Q==;
X-CSE-ConnectionGUID: vCE1cG+IRmWPfZALumLX4g==
X-CSE-MsgGUID: jcfjmxm3TbmlfeBJklefbQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6345022"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6345022"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 13:58:59 -0800
X-CSE-ConnectionGUID: ZwPlxAftTrex6GkQngivHQ==
X-CSE-MsgGUID: jUh0M0prSPyp5Y6zDC1sWg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16699185"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 13:58:56 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 13:58:55 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 13:58:55 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.34) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 13:58:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TEgHoOJvzl7VLJ01LAf6bDpuepiLRHWEhIe6QgJXzXLsXYE4Mj5/1O7nAgQTyBqe2+j6fas9wr9maHOX84KoYpeNJ+UKRM1fKr6ZXGz+rNUcazghxZtiuh4tra9Q2cbbVv+kH/YdMj8fUWxYJo4Xz3u3DLuL2LBlXl13cTGBOmcHnpH5tv4ggkA4QVvDg8X0ariS2frFJ4UkES+lQJJ6D5V0NVYidsfu3NGo4sfs75Z+4Z7pPDrONZv8duFde1itSUBaf1IKb/EZq9nH0YUGBHnyHLTisTHKkSaCqQtNRyylzOPHADYwQJvcaPpvBDhJqj5swDtLK41N6+UTU9cDpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RJxYqNmiEXKHL/9K/JwPSvyZBHnSbvwU8gS5qvtWCtc=;
 b=HDXhPoPqsVzuGT5/Vtu/hFsoDKN2n0frP5Te8ccCjzDwflAEZLr7DDqfx6yWNWWVdZiLcx7JbBK87vdMpfJthBwP6s6IDm0VADaKuctzbnTodwhdaAgEEWDinzmE+r2OJ0xDi3bMH/l8nyQXpSZUJv31qocv6hI1+eGRDgMe9P2jfC4cvGKH4lwIYu+iUxusHVVWpwZmhdOnVNNEUppAxFw1fYMOqKs9D1VQwJvYsXuRnpZnhRC7iCcmfDMz8GtFkcsupReQ3Ly+1V+W7ZczODtCieElkKqgUCnvJ+xn5WgEBJBsNq33QBjPHZ8XnJ2XB4sX2hvvbn90A/neuIf05A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA0PR11MB8379.namprd11.prod.outlook.com (2603:10b6:208:488::20)
 by SJ1PR11MB6202.namprd11.prod.outlook.com (2603:10b6:a03:45b::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 21:58:38 +0000
Received: from IA0PR11MB8379.namprd11.prod.outlook.com
 ([fe80::549f:e4b3:e10d:aaa6]) by IA0PR11MB8379.namprd11.prod.outlook.com
 ([fe80::549f:e4b3:e10d:aaa6%5]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 21:58:38 +0000
Message-ID: <62c37591-3a82-4e2b-a69c-15a3ec67297a@intel.com>
Date: Mon, 14 Dec 2026 13:58:33 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/4] arm,x86/resctrl: Assert tasklist_lock is held when
 setting CLOSID and RMID
To: Fenghua Yu <fenghuay@nvidia.com>, <kees@kernel.org>, <mingo@redhat.com>,
	<peterz@infradead.org>, <juri.lelli@redhat.com>,
	<vincent.guittot@linaro.org>, <dietmar.eggemann@arm.com>,
	<rostedt@goodmis.org>, <bsegall@google.com>, <mgorman@suse.de>,
	<vschneid@redhat.com>, <kprateek.nayak@amd.com>, <david@kernel.org>,
	<ljs@kernel.org>, <liam@infradead.org>, <vbabka@kernel.org>,
	<rppt@kernel.org>, <surenb@google.com>, <mhocko@suse.com>,
	<tony.luck@intel.com>, <ben.horgan@arm.com>, <bp@alien8.de>,
	<tglx@linutronix.de>, <dave.hansen@linux.intel.com>, <Dave.Martin@arm.com>,
	<james.morse@arm.com>, <babu.moger@amd.com>, <fustini@kernel.org>,
	<jedrzej.wasiukiewicz@intel.com>
CC: <peternewman@google.com>, <yu.c.chen@intel.com>, <x86@kernel.org>,
	<linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>,
	<patches@lists.linux.dev>
References: <cover.1796411500.git.reinette.chatre@intel.com>
 <b0b5078b1511c0cc0ffbb3ed70bc7341e9090a53.1796411500.git.reinette.chatre@intel.com>
 <aca7b0ba-7edd-4972-bd67-e85ed9a70f04@nvidia.com>
From: Reinette Chatre <reinette.chatre@intel.com>
Content-Language: en-US
In-Reply-To: <aca7b0ba-7edd-4972-bd67-e85ed9a70f04@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4PR04CA0073.namprd04.prod.outlook.com
 (2603:10b6:303:6b::18) To IA0PR11MB8379.namprd11.prod.outlook.com
 (2603:10b6:208:488::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR11MB8379:EE_|SJ1PR11MB6202:EE_
X-MS-Office365-Filtering-Correlation-Id: 60b0ff1c-b791-4aa8-2c82-08df5a2d684f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|18002099003|22082099003|921020|261021121427099003|10067099003|261026121527099003|261102123227099003|261009223027099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: 4upANo38vmRRgmbfytL9eBdk6gLUhCGHslzOIOLlV6kB2i1jjleoGrmqDyHl0t80brfR31AvDGifnc/MtCs2u0uvWW0CHOCrwuc6qrY4k9iK1Lqi8AFM0QqGjnu230FsN9WZXFSMiPJkfhv7R7Y8sBwOkXaKkQ4IKBi01HtJ9L7qYir0jgCcHCfx+Yfx92xYMLIV0ONYh/r+SuJniNupRM3uAavtUUnJi/h8kqMAygSejs+gnZTIoio9Xx3bqKFQynykgkoEVDgYlI8DTu8SDn/MTcTv/wWl7BrtJ1/fKfl+MoWznDq3K3kJ8g7tau3rURh1zhvsayrZNdoYAwDjN74s/yo0tPFShfvlmIQNGY/5FmJSADMrqgV2BpNILf+SdOfsDJo5QBFd4+H8IybsmP95Y+KS5VHHB4XvlKSxwE113Jy2eoLlpWzp3WfsiaPR+PjRMwdJRurpVjNsisfXcDLCIkFpcsflQs2p+aeCI2xjR/GdWCEmwpxZaW3JTPeT5oocfX2KdichnaFHSpPxWV70e8yUZKdtO30JsLCrT8RW5VFFtlHTmchs7+Wf7rpjv0Z6ZpLtMeQsjMETypYX0IYMjiNZPI7TF6IDEguDln3Db70rXMI6aYStV2bzm4w3q1ALRBhMTpN/3JWtwcAvHvwnWWZyZG9tCMimHs4Xa0RLWpwTBbM6wz1A0q2u8Shul6SSfnZ6uyjDR4ZHibnN2Q==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB8379.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(18002099003)(22082099003)(921020)(261021121427099003)(10067099003)(261026121527099003)(261102123227099003)(261009223027099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?S0xQQ2hWbzJHWFNWWU5tUDVWRlN1eW9RK29CRloxOFM1MmVOREdNcHlwaEZP?=
 =?utf-8?B?T3ljZlBFRzJ5d0xJVlh3Ky82WDJyVGUzQjdKWXF2R2xPSW5MYS9nalZvRjZD?=
 =?utf-8?B?ZGVaVkxSbHFHOVgvSDMxRmNtU0d2Z1pwb01lTDhCQmc4OGJrMDFLM2Z0dXll?=
 =?utf-8?B?UzhUT1FyS2NOVnVkLzIwRVBUSmw3TU9HVlB6OEhON0tpc3krSm5SVEU2RmVt?=
 =?utf-8?B?Um1yZ1dDM1JCbTBveld2RTUyRVZ3Z3JpaEtxTU5NOUxncmxqbGxyR2VPUzh2?=
 =?utf-8?B?S1lwUTZ4Q1F5VlFWRzBqalAycG1ndzhzdllCbEFnQmxHNnFpUmZwdlE4aDNs?=
 =?utf-8?B?Tys3NnZ1YWNPSm9XNGQ0UXJKdHBzUXRHd1hiMWtmQ1lDcFRMSmh5a1Y4RHFZ?=
 =?utf-8?B?b0RxNi9la0wyTk9lSzB5QkpKRkJwVlVQU2ZCenNiWXc3cHZndUthWndySnNT?=
 =?utf-8?B?YUthS2lOelJ6STBjSndQS1htZEFYMU1jclB6c09pQUhZem5md2ljYXZKbXpF?=
 =?utf-8?B?ekhwS2wxYVQ2Zy9ueUVBaFdGSE4zR1p0SHplWUJ2Uk1BMS9oTmFnREhiRmpx?=
 =?utf-8?B?MzB4Z1QzWnBnWGZETi9zMGRyZlExL2x3R3BKc1B3czB0WWxGVjZlS1VLL0tw?=
 =?utf-8?B?Yzkya1FRUDVXaGtMN01LbUszcGl0WW1pbkFMY0U0cHhSZTJSQm9yY0pRQUxQ?=
 =?utf-8?B?SUpPVCtxUDB1Sm1PVHkxRHRvZTRMS0RPNVJwRWE3bE1sUVZ0S2Nqc29nbkZR?=
 =?utf-8?B?Rkk0dGowMkJiUWxUREJtTjRvdlBnYmsvU0gzREFEWGdCdWcwTVEvcVY3Q3FM?=
 =?utf-8?B?dDltb1ZkbDMxTVF3czlDRGE3cW5MeERHNUw3R0V2ZWI4NlhTMGtnc1NaQ0dJ?=
 =?utf-8?B?QUNzVkViYTNFSG9sdllFNFROS0VwY2EweGUxd1hJM1ZKSERCZVBqcjNSVGRh?=
 =?utf-8?B?ZE9ieTdSeU9oTDR2SVdpbE4wYUp1ZWN5QVFwS0VxbzNndmErNHYrbEdHRzcx?=
 =?utf-8?B?dnFrRHVJaDNWYUZFVVhJb25ScElzQVdFUk5VYkNIanF5ZTdtVDNnMy9vVWxP?=
 =?utf-8?B?SVZpSUlTWDNMYTFOckxaOE1QQ0NhTjY3YlV2NWdLN3g4S2J5c0preTdORWtH?=
 =?utf-8?B?N3RNRnUzcWpvZWpkZ3FpNzBWZGphR1N1a3FCdm5uYTBWVGNRVnFKMlEyRm5X?=
 =?utf-8?B?cndCZFFsRGNGOTlxSkNzMmtRSy9IeG42Nlk1NVJUSm8wOFl3b2VvcE42Q3Zw?=
 =?utf-8?B?dlE2dlprYXhic2FNZ2hFTXJvR2p2MGVqTlNpV2dNVFRKVkFaMGNUSHFTN05k?=
 =?utf-8?B?Mm4rMzUyTk1JekdhbVhuQU9hVkdINmlYMFI1bWlvSjVyaWgrdGhDd3dBMWJF?=
 =?utf-8?B?alV4alZDVWQrWG5WZkhsdlorRWRVdGNUekNPN0hES3RpOTJuK1hrUTZOWWk2?=
 =?utf-8?B?NDdKbWxtSWpUQ3Fjbm1uOEFuWDIydUVBU0IrZklZMGRkMkFNNWZhdE5zbFFY?=
 =?utf-8?B?VG1UOC9nTUk5cWJoRnAvaFhaai9HcldYbmpnZmlPVjUvcENqMnNydEFsT3Ny?=
 =?utf-8?B?d0J5MUhHUExNcE1HTSsrWW1PRW9QWXZDNGNFWlQrYVJFTDFDZTArUkJySXFI?=
 =?utf-8?B?RElnUVVGNnBuby8vcGpESGtOSEZmdjhtVHI3c2JES2xhWG5RbXptK0VUTGV1?=
 =?utf-8?B?eTNQU1ppRTBnNkl1VWRsb0t3VGxBOGw5TUFPOVMwS3NPQ3g0c3hZZ2o0eXRM?=
 =?utf-8?B?RGZkUzdPRGJPaGdzWUFMbjR6MlpWcGJCQ0phaGphMUpSNm8rZ2FubHgwUG16?=
 =?utf-8?B?V0tIVHdJU3pTN3AyeU40OGZ2NlN6TnovUm4zZUZWdE1Fc1RGbzZ2Z2oxZHNx?=
 =?utf-8?B?MkpZcVkyZVJ4bDJkdUtPeERsRGt0N05GR1FCSFl2TjlmS1djVlRVTk9OZkJq?=
 =?utf-8?B?bGdvTkZjbmVOdHF4WjNMTkNNVzlNaXkrbk04WEx2Q3ozUzNVNkNYdzZUWVE0?=
 =?utf-8?B?d0VObEoxdDViZVAxVjdndzZDMk5UQmpJdzd5bFZpa0JvUmN3M1FmREl6SG9p?=
 =?utf-8?B?dGtjS2Y0bEQ5QkhKZi9BM0Vld2pseURMeDhoMkc4dlZLMVJndldoMFVIY1dI?=
 =?utf-8?B?ejZDM3pzbndWRjNieGRKd29TYnpkcFd4ZnI2VHlXaE9Eb28yVU51elI2UW1h?=
 =?utf-8?B?ZFQ1dW9hdGJaQ2ZBOUt1QmUwT2phQjV6bUF6aGgyb0FtK0RaM3I2VTQ5dWln?=
 =?utf-8?B?UENTR0FUTk5MK0xkWUZtYVNBYTRHK2Rwd2ZTY09qYURqVmhmT2o0ZUpRVS9U?=
 =?utf-8?B?U3pQYnRQV0pWL0QxdGMwaGh0NVRZelU3bWZIWGZaRHZCdXdYM1lGU1VtRHhu?=
 =?utf-8?Q?yNcFfvc2SmfRZkBQ=3D?=
X-Exchange-RoutingPolicyChecked: PqGDb8+6IMzABBHVV7DE/iHT8Pfg7RVSyUfNeLuWeYIAY+jDXEgt48FKq2+T7+0SvLat1mKiKKFdHxY6sqwrMEMxl1IDYrQeV7kX4s98Yv7x5mgZJrM1cztftsF30WUtQOdzMoaVwpQwqgfjFCM25F5yKP9yHobSJWqf3NWZdSvanRTkessnRAb0DjWfyigyooYru6OvSo7O4TRsqB1xgauS984IM6+1Bwg1ykCbuSIJkqQJbUyUrNxYUt4pWdJ9BSugpbpqTolcRVxiRhyfmC7I0vOrm3tn1PN57cTjlAL01SUZc/n8Jx7mj+3p7MhWK+adjRXtBZj2wfVMLErQfA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 60b0ff1c-b791-4aa8-2c82-08df5a2d684f
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB8379.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 21:58:38.3613
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8bqVn1kw/uPpvMydJBkpBPL73BlRPfZgytmiXkJjIDKj4PChTNsPlNrC8V6OT9+eb+TwnStjW9o/0F1a6KBDAGN0IXxhC9Y/DKDzGKkM5ic=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR11MB6202
X-OriginatorOrg: intel.com
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: q4nr9rkgabjtd5n7ugzc4g6k4g3u55gc
X-Rspamd-Queue-Id: 435C814000C
X-HE-Tag: 1797285540-702276
X-HE-Meta: U2FsdGVkX1/uTms4dtH8FyqdsNBcFW2KX5bSJ2JMP/7MpnQU0QBgXIWx2aWzTiFeFEIUD3x5jTf6qa2jT8SNONDRpN9EODKOjKUtCeLmIB5Io0DbHfO/VlqQcgLFbj84YJxHKZpjHD8dCaD5Vu+AUak3c3vfI7uOmyq+N4MBl7IIS0jdL2wiAYGv8WK+/hNvj7H8Cbzq2r2MLKpknxQPx8SpUIl3QXwkjG8JuItfczm0r7Pedmpefrwq7pbl1h1qkXeFNAqxv46ECkbqMiQSctjkQ+01FEQzRO0EvmZ/fqKDDiYNteTMeNNesN2v2A0gH62MA671FK1dUeZIejgkMGjIcBXLxH5wZGw59vqoZEExdAUBDcJpIYbwvIvyM93DEbGFiBUFoaI5CxxGkic645eI0a8Cei1KRVbld+JN9NTT21BveiFdfyRI9c8xK0W1SPe4b6k522l7tA6jmw7Zor+8roMeErWJoh+BXbm19JU24gBQXdwp11rBW4G64W69X5y9rfsrmVJ+HZaBbTZmTbzTuiM0rd7Z8D54Z3CDGzFA/kjzXTmKp+fAQb1zyKoqfFl+C/Um3MtrtE8+0VrKEudeJAmoJjSJWf2QsucMFL0+dAXJ1t8TDGOtWTilG4THhe6EWYa73n2k7u6XPp9yC2N4iFgTEYP7Q7ZG8xMXlFYc6vg2Be/vRT0pedeX6akW2x4+JlhsrbvUl+5F2FbMoIrqfPci87R12eBm/3CuuajUZ3yann66T15CbqW7ngLTsAKh4Nt3Gu9iYGH3fQhcCA97KV2LkfSFKBc8GR7J4FThHj4593SrAR7N5UOmJxce1BmmDaXoPR+1q90CzcuMXLwh17YWDD8wlc0PN5/ZaaDbnN9gKJSa7I1Hj3lxyKmo2bvNXlS+UKJs1wibWh68OwVvwa8r2bHWDE4bUxp+ve1xlOv2VhExOaQP0Nr8DvJjPFk6Pvny1z0ZhCFs4Mf
 xWSFNbKj
 SgYDuY+JETIJK8phIQb3jcbFatokQ2dUyf9D0qsi/vhZlV+BhQMHstXyUKYlVU/3TWZsxwRzhIlchOx2Vf0DUVZmEK7z1Jsw+QPkRaE3fgAuZKLDERebbZAYF5T16j5/yqfeRNMdkyyCpaxFFRox1xK68rW2o+ROVBZYe6bRXK5d/728aYFNF/IyElxHC076LzkA64V63yYgR5DZ5t5wAvdcAjQhqnz+sLOJOOvtDPNGn1Uke2M/FvAGrQ4F+/tqhJ9vUmsde5yQzWahIUeh+TlGnZQ5DvpGSEALfnyquCbAIPRYitt0aJ/1XxMehd0U7+ydl4ovd59opey9QHyqEDEY6bGogsHxOIj5vvkFZwkWEUd+n54vRCyvbcHBGSYGCNNv10XYbwkw8fIm3fzH0VqnlILhfKAJowFOJe3nUijmleSQEXAUNO3nq+z7f7PDEAKR8/chcmQ+v04RXHLaYml0MZUz/45kXzAG2Z+nqhJSjG0/091Rc2R964CX25h5s/B7ZxGE3Po/MUM8ceBYgD1KBvMkVNGGKLEBXcYWAC64ZPORSBoCwVlw9pX/JEAsgMk9dsM0HmM0bHjKK7waAK3sul7x2XEucQc9QgiiXEdDEwxzYeyiasdAR7biTL8ggtNhuARiUwxXMcuU3wtbvaTw7H0w3R/kg6LWo06wsRbjtaZKOICZermaObjCGzQmwc81WCsUNdmjsyOqp94Z+Ksx5OlKHIqqV5J14PP2kovf3oDvEfrS2JUrOjFHEe/0ph5UyxKQgJ87n1bUbGizKVI//rc47shCaXP6K/KTHdAHmdBc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Fenghua,

On 12/13/26 12:35 PM, Fenghua Yu wrote:
> On 12/4/26 11:15, Reinette Chatre wrote:
>> resctrl_arch_set_closid_rmid() assigns a task's CLOSID and RMID. All of
>> its callers hold tasklist_lock for read, which is what lets
>> resctrl_copy_process() read both values as intended.
>>
>> Each architecture declares resctrl_arch_set_closid_rmid() itself, so
>> there is no shared declaration in which to record that requirement.
>> Record it in the implementations instead.
>>
>> Signed-off-by: Reinette Chatre <reinette.chatre@intel.com>
>> ---
>>   arch/x86/include/asm/resctrl.h | 4 ++++
>>   drivers/resctrl/mpam_resctrl.c | 2 ++
>>   2 files changed, 6 insertions(+)
>>
>> diff --git a/arch/x86/include/asm/resctrl.h b/arch/x86/include/asm/resctrl.h
>> index 199ca9af0089..48bf22fb6b47 100644
>> --- a/arch/x86/include/asm/resctrl.h
>> +++ b/arch/x86/include/asm/resctrl.h
>> @@ -5,9 +5,11 @@
>>   #ifdef CONFIG_X86_CPU_RESCTRL
>>     #include <linux/jump_label.h>
>> +#include <linux/lockdep.h>
>>   #include <linux/percpu.h>
>>   #include <linux/resctrl_types.h>
>>   #include <linux/sched.h>
>> +#include <linux/sched/task.h>
>>     #include <asm/msr.h>
>>   @@ -149,6 +151,8 @@ static inline void resctrl_arch_set_cpu_default_closid_rmid(int cpu, u32 closid,
>>   static inline void resctrl_arch_set_closid_rmid(struct task_struct *tsk,
>>                           u32 closid, u32 rmid)
>>   {
>> +    lockdep_assert_held(&tasklist_lock);
> 
> Since tasklist_lock is held for read in all callers, lockdep_assert_held() cannot check if any caller accidentally hold tasklist_lock for write. Is it good to assert tasklist_lock for read only so write lock will be warned?

An assert that the write lock is held would be a flag on correct code. Any hold of
tasklist_lock gives needed synchronization with resctrl_copy_process(). Holding a
write lock from resctrl would be very costly and likely a design issue though.

I think the changelog creates wrong impression for this change since it may be interpreted
that "read" lock is what is required. Would it be more readable if I change the changelog
to instead read as below?

	resctrl_arch_set_closid_rmid() assigns a task's CLOSID and RMID. Its callers must
	hold tasklist_lock so that resctrl_copy_process(), which holds it for write, reads
	both values as intended. Holding it for read, as all callers do, is sufficient.

Reinette


