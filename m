Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 19203606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 23:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N8lleY7r
Received: by kanga.kvack.org (Postfix)
	id 10B9D6B05B6; Fri,  4 Dec 2026 18:00:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0E3D16B05B7; Fri,  4 Dec 2026 18:00:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EC6296B05B8; Fri,  4 Dec 2026 18:00:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id C3DDC6B05B6
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:00:46 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 0C496C0641
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:00:46 +0000 (UTC)
X-FDA: 85507822092.29.E81B0B5
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	by imf24.hostedemail.com (Postfix) with ESMTP id 88C3718000E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:00:41 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=N8lleY7r;
	spf=pass (imf24.hostedemail.com: domain of reinette.chatre@intel.com designates 198.175.65.9 as permitted sender) smtp.mailfrom=reinette.chatre@intel.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796425242;
	b=vjKz0k6ZHy0Z5ezh9WtTu744vGj7eI8td6ISgwT4rOfRs9KKOTn7vd3FeHdyDH0xLiya4K
	Kc9n0bZgAuq4Cvb60wE2bWxWfzBkS92G1Qm3znFsXje9Fu2138FZuAr6sHBtCJJaKJvfsc
	M1o588l17fnFx268nFpkk3sqkRfh5dA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796425242;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ETKrRNb5rDC6K7IuONIFt0bDeG7FuhpigJ9Usnml1Yw=;
	b=0WePfC4MNiisUvfNG3miogTrbXkGXIM4/5QTmQNFCOQwgLY8I421cgUIcyx4AvcMF2i5U0
	f8rxqg5VRfLvHWC833sEPJO7tJCckdoTfFR4Quniwk9GZN/cugnwY8OTptLiuNg4HFPeFO
	3f/b2CiLgFdYUKqxAHJwyBKJuKn54vU=
ARC-Authentication-Results: i=2;
	imf24.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=N8lleY7r;
	spf=pass (imf24.hostedemail.com: domain of reinette.chatre@intel.com designates 198.175.65.9 as permitted sender) smtp.mailfrom=reinette.chatre@intel.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796425241; x=1827961241;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=ETKrRNb5rDC6K7IuONIFt0bDeG7FuhpigJ9Usnml1Yw=;
  b=N8lleY7rWyQYOS/v/+4I+lr2v4pNWJ7TPSaqg+HDo0GGK93D6wpYFOK8
   j4m3KTNoIvtvCWFaG5ZoOmjc9ITWQJ9djiycT+3sriEZJXG/zHRc5Np12
   5OtoHKr8d1W6uNWYrefSF9DQD8yeFyM5M2bH3+P152dFJ6/WCc46Bbx7n
   hl/4WRkiI73g9CDugdqFw5mnVc+Cs+4lZj3PYwXYftuI+xSxMuEBimlEB
   OUqPhV0KgN+j/hYy6Or7Hq7NA1GcyQ4qIfme//9mr6nAeh9aldcucKEn3
   Hd8kgFfkLNZWXfWF2hk4I1KoOUFB6nNInBma/Lm3suuMsaPH9RwFidAjx
   g==;
X-CSE-ConnectionGUID: d/hiOWZ3TWyuuRxdDJpl0g==
X-CSE-MsgGUID: TZAlRyg9RkeTsMVgE0vuoA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5330671"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5330671"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 15:00:39 -0800
X-CSE-ConnectionGUID: Wk6iY/JbQpusoYFPDEqbIQ==
X-CSE-MsgGUID: gMiYUdlgToa+QBntXXG0hg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14054711"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 15:00:39 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 15:00:39 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 15:00:39 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.68) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 15:00:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DOGXUg71rSmi37bCoiHcZI2/yGo9eqOlqHi84T6zUhf2Z7ERxYN4SG3Eqer/g6BZQ1KNr4OQsgFQn/Ss0FwAlE4+pwp54pGd8BTREZnOdHW7FqKjav9my7x39bTDpevqBAs3MCDJBpzyOrfoQdDIwelOeRYB7XGRxXdTNJJn7w9LslBwt/X31sPWGfOdxtszXTInHl1bmEZCTluC6HjH49laLk6bWfbnUkTTZgvGRNRbfJtaOiBlbLLIe/qg/LtHYLzn3jS7wQxGM9ZZqUOsUMM5CQVsVn8G0Ovqbbp8YE5PLI7LnzVYXL8TVe5blveQmOtvT5hZFkjwdjp12LtSNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ETKrRNb5rDC6K7IuONIFt0bDeG7FuhpigJ9Usnml1Yw=;
 b=EjigPmCAH3Lp65jIxDKqZEZvubd/8IN8q4mUg+TmRqVbVg5sErtBDtaHfNRJxGfq+AtU/golAnGJQ8M35nO4XGlHg36lqQn1rWMEMZyDWXwZs96tWG++FHTJJ8bJSU33tZAvIdJ3cfG6RFgEilLyX5Rks5RqyNUGA4LxWlXKHiGD/0IUgO7gTqdrOR0v9aNcCtCH7RoNOomDn0sU/5wWxtLx0d0koBauNqo82rjr/qbpDyEElPuuUrzO/QnQ1wsJlN6iqQypccazff0ggleH/5fyNecoXgNLdtNUzCGDJm+qKu8iYy6ssEK3IECvqeV9gPQHhjEkg0DNHH8ZGt+Nhg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by DS4PR11MB331194.namprd11.prod.outlook.com (2603:10b6:8:53e::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 23:00:35 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 23:00:35 +0000
Message-ID: <f61129d7-5d9e-460c-87f4-d2e09ca024f1@intel.com>
Date: Fri, 4 Dec 2026 15:00:31 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/4] fork,arm,x86,fs/resctrl: Fix stale resource group
 assignment on fork
To: "Luck, Tony" <tony.luck@intel.com>
CC: <kees@kernel.org>, <mingo@redhat.com>, <peterz@infradead.org>,
	<juri.lelli@redhat.com>, <vincent.guittot@linaro.org>,
	<dietmar.eggemann@arm.com>, <rostedt@goodmis.org>, <bsegall@google.com>,
	<mgorman@suse.de>, <vschneid@redhat.com>, <kprateek.nayak@amd.com>,
	<david@kernel.org>, <ljs@kernel.org>, <liam@infradead.org>,
	<vbabka@kernel.org>, <rppt@kernel.org>, <surenb@google.com>,
	<mhocko@suse.com>, <ben.horgan@arm.com>, <bp@alien8.de>,
	<tglx@linutronix.de>, <dave.hansen@linux.intel.com>, <Dave.Martin@arm.com>,
	<james.morse@arm.com>, <babu.moger@amd.com>, <fustini@kernel.org>,
	<jedrzej.wasiukiewicz@intel.com>, <fenghuay@nvidia.com>,
	<peternewman@google.com>, <yu.c.chen@intel.com>, <x86@kernel.org>,
	<linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>,
	<patches@lists.linux.dev>
References: <cover.1796411500.git.reinette.chatre@intel.com>
 <axMrqfLmLZBfIUuN@agluck-desk3>
From: Reinette Chatre <reinette.chatre@intel.com>
Content-Language: en-US
In-Reply-To: <axMrqfLmLZBfIUuN@agluck-desk3>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0305.namprd04.prod.outlook.com
 (2603:10b6:303:82::10) To SJ2PR11MB8370.namprd11.prod.outlook.com
 (2603:10b6:a03:540::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|DS4PR11MB331194:EE_
X-MS-Office365-Filtering-Correlation-Id: 0da8bc71-3386-4a2f-531f-08df525a6799
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|366016|1800799024|23010399003|261028144727099003|261026140227099003|261022105027099003|261026121527099003|10067099003|260925022911599003|56012099006|11063799006|260925021911599003|260925021311599003|261021121427099003|261102123227099003|261009223027099003|261022075727099003|22082099003|18002099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: 9FtPE01I5YxN3p/w7+W/1StOlM3904IuWRkBwRv+sa9IDiwPUofGVqPnVYxKrgFFvcAAJfVKyLVd9fHUr+PVyT1ZYwirwHgxVdnEZvzkBdi/zp91hBzrImCLMQEoAW+5IkSIkZzAYVk4N5yQw2QVY2Kb9cfJVDaANcfTZFOZeDSHnBaFM1fkZQyBkbpYu235ba88S70QWp2QL9P27VrpWdJoeNefmNZ001ufHAHXnQcallTHBrUXg66ytKZ9WJasne5fxWhu3XirrTgDg3BphHGV3EQRlA2AAtojqhmn16usZKDnpGdUhcR3pJQSmEzKsgAlr0o0Brt4dXMAJBpbsgLbWQAZ8cSuHhkSa6FvrXp/whlLknl1Ow79QDVRTOLIjtcwTCp8TwB48l7nuJCKCPc4RbzLFF8/RHYvmSnghETkBkxcWCZE7vWYwcde9qXRrnWjmxh+rGbswp5liKBQWz1CTKBCqxmQ8txo6qaH57e89rBkYCwoLVixm82j4FlxXM5tsPmza8jGUlPnKCHqIbbCtPBFs3z3bGp1uNZn5VYrhOR9DLogBlTz3FmjbCkDlt4tRGtaY/k1k5RRnlj6Yd+V+IKLw19SNEMlJZaAwuaHh9fFjmpBlJX1+i/KSbRp
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(1800799024)(23010399003)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(10067099003)(260925022911599003)(56012099006)(11063799006)(260925021911599003)(260925021311599003)(261021121427099003)(261102123227099003)(261009223027099003)(261022075727099003)(22082099003)(18002099003)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WWhjRTdWLzcrVWxWd3orWjJkTHJ3N252T2l6TnBadi85c24xcStXRW9QdTZl?=
 =?utf-8?B?MmV1M3hmTTh6dTRkckhtalR1d1pOVGtnUmgwN3J4TTJka1czRmZ2MHdUckt5?=
 =?utf-8?B?WXFTTzBSM3pweFZYZzJTNnZxRGRySTQvTmlHR3YzODJnTmx2NWlmWFhUREtN?=
 =?utf-8?B?bjZNdEtnV2EyVDlhbWJnbklNeHc4amxhRFFJK2V4aEcwMHhGRTNwWlVlekk4?=
 =?utf-8?B?dkN4VFhKMmJPT3Y5akxhNWk0ZDlJa0tLNUtMQTFTdDZiWjFPQ1pvWmVCb0hz?=
 =?utf-8?B?Z2RpcHJ3OWlBdU4yMHZqU0FyTi9sbDBTUWs3Q2tWUzhQS2hkdXNNNnRLZzgz?=
 =?utf-8?B?cUNWVWUyMEF4NHdVR1gzcVN6YmpwVW5FQm5qNFBLSWQva05wZ1JzcHpORHFB?=
 =?utf-8?B?QnhWN0dtcUxFNnRLdkljUGZYMUkybWZtZHRXTGdLWFFON0MvTnNSRy9NT3NY?=
 =?utf-8?B?SU8xUnFPUDY3QWVZaWlnRGYrRytqbjZMMFJlVVVZaEtWbmJhZUJ4dzV6NkZU?=
 =?utf-8?B?aDl0SldOOWRmZG9sRXRZdnYwejVtb3NLdVJGd2pDSEIxc3RhNC9zZHpaZ1dj?=
 =?utf-8?B?c05maTd1UE1FTld0Zld5TlF5eVRCOWJCb3NtTDVZWkdsK0RXK1Vzc2J4Yyty?=
 =?utf-8?B?L3Fla3BBTTB3bmpuaFJEV2hhUHQwY2llVk5FN0N2bE9EVWIrNkpoeTV3MDlj?=
 =?utf-8?B?eStscFN3Q2h6UUZFVkhoMGYxdmdFZk93dVZHMXNWTG96ZlhoYjNjMGxSeHF5?=
 =?utf-8?B?Y1lBNmJDdlpqeGlFRXU4NGpGZFBXcWZuSjZRUm5pNGEyc1k4RlBFVUxqdmEr?=
 =?utf-8?B?S2FFK1VpcGlKd09JNVdWN0tXMnQwWCtXTVJaUWlXYTRBRjZVNmNRbDQ1SXRX?=
 =?utf-8?B?RGRYT0ovZ2N6ZGJidllaUnd0R1FvSTl3K3YwUUxnV3ZvMUFwemFFZjZVZzhJ?=
 =?utf-8?B?cE5meVBtK2lYRW5BeVB2YnJMN3lUcTIycFJ5bzhIOHN4cWtjbnZrR0ZTS0pt?=
 =?utf-8?B?L0lHN0c4QXdTR3BCdGVIZTgyeHVhNWs2a0JpeTVGbDFDMWdjdDFMODUxcTFs?=
 =?utf-8?B?cmpITzhNNGNiQ1RTQWR2YnJpN0ZxNFhISkh6NTUycm1tbUpFYnhtSlNMSHFM?=
 =?utf-8?B?RjEwZXh4bVM0UVFwbWUvcHRSWGV6d1ZLY3ZoUE95N2FzM3RYOXVVRlJDd1RF?=
 =?utf-8?B?RFp2bFlucEhsZVU4VjNkQ2tWc2hRTm5HNTAyWVFTRkpjUm84WGRBR1pPazBC?=
 =?utf-8?B?bXFIY0dxcGhxOWZUUGpXSWk0enhYRnJKeUNPUjA0TDI1NVVGNmk0K2IzalRo?=
 =?utf-8?B?MklXQzNWSTVYbkZMSDkyeG5wVlRodC95L25wU2ZNL01rMHlNdDJmSVUycHpK?=
 =?utf-8?B?UlhLSzBNRjExN0Q1YklPZzBiSkUzaTZCVlVGQzNEZVVVMFhYT3RaTXBVVGZs?=
 =?utf-8?B?aitjU0hvSUh5bzVFclB1QmlUWjVRampDTSs5SEhISkZtSVJPdVVxZDI1OXQv?=
 =?utf-8?B?UGJua0xjNUg4Nmk2b3FKRm5xN3hlZng2TXRiUURCdk9OVDZkNGNZUEEyS25F?=
 =?utf-8?B?N3p1TjVSY2llamZTSmdqTHBlMVNSYlNyaW5kdVljUGIzZzhHUUZyWU03UVYz?=
 =?utf-8?B?b21BS0tjSW9vTUQvYTkyV1JrOWkwc0kyRlBFQ2puM1YwRzhna1hDNEtoS0lC?=
 =?utf-8?B?VXpSeE9DcVB3Y2o3Q3YvdWJhajZDY1lFWWkzbzBLT2JzOWVEVGt6UUdmVVlZ?=
 =?utf-8?B?WVQ2Q20ycW0vZXJueWdkU0ZKV0tOZDZsRVpUV3F1dVNNWjZ0dUVsWTh0VWkz?=
 =?utf-8?B?cjQ5eUVGYkl5cWREMTNsUHIrV29ZY3E5RlM3c1Y3Z1kzQTRXRlVOeWIxeUZQ?=
 =?utf-8?B?QWVjLzNMY2FtTUpxMURRdUY0Z0d6SHJOdGlmblRZNDl2bS9tTkhheXMzVWMz?=
 =?utf-8?B?elZFNUR2SXhOZTI3UEZVY3ZkdlpLTDZTRkRndTE1dE94dGNOUS9acGw4ZVY3?=
 =?utf-8?B?WFRLdEp2ZURaRGJSQ25tYkt2Z3VxNWMzc0E2dHMxUkJscWwrd3pvRHBPYVhq?=
 =?utf-8?B?czVaTVIwbDZJOVcwRG5zQWErd1h0RTRiWkRYdXdvTWZHRFMwd2ZiU1NZVnRX?=
 =?utf-8?B?dGw3T1pueG92aStzTlhhWE8yejBMYk1nVVlIZ2VBbGZqNUpGSVErazdmdUQ3?=
 =?utf-8?B?ZFcrRElLOS9FcS9rbzZPUWV4WDRkMDV6KzZrRzAyTGdjbVhJVi94bW1pMnVX?=
 =?utf-8?B?Mkw0RUZ3MURaQS9seHpvcGdtNVIyeWwrbzVzVDVpUlJ4RDh0Qm84ZDZyVEVm?=
 =?utf-8?B?WGZuYjh5T2pJSGFJZ052RXVtU3NZYjFFeXJFUUwwbktEdmpYMVlpV1lyTXI1?=
 =?utf-8?Q?UKNqd3Ka6ouWNEpo=3D?=
X-Exchange-RoutingPolicyChecked: fvy9gw9zBYnwagTxhivM66xuR6HeQpBWtEWhhTQxD7MHslD/Xh20gIkw8f31n5a7ww42y+ok3ueTTkm1TUfb+SpFCTD92YB8o6gslxESu2KFX1cFpqwpoRgefV8p2e5Rr3YKfBWkeWIwSqYyLYOL8qUdMCA/1MOW+oKVgaZPE5FC6czpRrHq51YNJ2a4CdcZVSlYYlcVnzHsSFC3irUMulvYUgvS5yajrVnmsTbzfxYLIAgnCfM8icMlq5Gx0NmbUGqtaAQO3UGZ9bXGbLbT1uUxMKtrzbbVYlA8ej7Blx7jamkGiJBW8z1yyz5vtKSjzWxxZ95ohn1jgOSIjj2Oug==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0da8bc71-3386-4a2f-531f-08df525a6799
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 23:00:35.2079
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gqq1x+rYlqz5pQwxmIqLw8ZQXivZG5/carep8I6Xn3g0JYvBbgfh2a9Dr6hhPYSWJJWmkjxHhKAB3akCKIcSxC9i7aPbuaMP+IYDbfUTFTU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR11MB331194
X-OriginatorOrg: intel.com
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 88C3718000E
X-Stat-Signature: 19cxdi1dcp5xg9nrkssfacnnqaa3zmcm
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796425241-604061
X-HE-Meta: U2FsdGVkX189RyubTyZ687EuFCjhn1z2VLqlKoEGusv2Yuctk+nlhlpKm8PLtDfufeA+jkFtwm2AFNOPKgZe9Ri1nM2gVSNaqNBYOU7NQDN9b/QU2zE3UNhFgOCT2VOS0/Fqh4M2cMdqb363i0okt9elEOCbZ8KOhBPOHeFxjAUYpbJm+A0e40cu+fqoM7Hk+5eIOKmnqKnQt326/hUa144NaNLaQeOWneaPJTBOlqww3PkAg3n3wA1MAg40h/j4kEbyaiY8BP9EI7N8+Zp3o66ax6oC0pIwKKQS2tIdXHbVnr6MK3Lfb2dqWZxnzyXuUaZRx5/dppxnTWLJCeX3HmXd60mVPONIbEyTpL9G544QfPr8ZtIH10L23gCAy0Y1L0vgZvyMcL/Q92Ltf5U2quT40HPAl2aOp0SCMgNTriyBORmHpQVaABbfhVYRZ6mCbnQkq6pSiABndbpmhHjPueOHIkFAAD+ENnaPH/I2ASqTKJN5nCW1NPWzwA9y7EQo7iwYa1CNejncvNb0Lhh4zh98Ln9xF+qRLd0gZLu/30LIdNV8xnEl+oECIX0w5cM/GgCZmk5ZNDQyWS47bevFNohNwJLdNbnAhlq9tIjpUX+cYy+chXZcsNS9fdqAywFvJt8dsK8NweXsfozado46PvqlmcI/jcCRVuZFaydNPy8Ik0yoKdXzsoKOt8/HQzrfsewsHcHF8FwWU4bEpSQiG1ftyJx4HXbqbAQyuddHf8JLJ0SUrKEyjs8mFtLtMkoSPVxP4W/O2w7iA/Pn/xKue8ppHTnwV9pjOMaWojvdISXMDxS6P8MQWKQey3RgEgYzp/xC9SgqKNJm5mq/+x5Orm9wowQ/GVEi4aQfXnlera5J3uXi3h9nszAJC8em3b5C0gDOgnSy6+OnVLswfxkkMHxg36DQh3RcFUU4F2nYxwyh5d4MIF7PNG4Gy+dLCI4WDOqDYdfudsrSt3keyZV
 Z9Cq+6vX
 G51OGM/kk6AEDa9j2FDCKl0ZFWX6GOzD0Xld2K6ZhflIBxUhOgl2VtMOhFBvNSYlpWIC0P0Y3MGRAqRQ3q3T1xZkPPUyCwKNOf1ckUWTk2CN/+39n8Qn0L9wH6sm5MKG09nnN5u0bT/103aSLlGIF+CX7Aww+RW4y1+qsjQAWuKYXh2JtbZZt61vBniGdlLvmgcCXYqkWv9JunRgCPalM+cZYVuLZqJrTSY1TpDpXYyMsIuJH8H/B57DLjk0WCbrWvyuAwmDdv6e434cwADCcE93Db/PN2pXDHxUyzPW155E+kZBQweEZp3Q3UTo1lcMjK/KCoUcejRwkVn7J+/JGCzxXTRLGuFHpUBrJbMOY9pQ/OsV27rwnhtumByYDN5yFx3n7m803Z1MAOaWbdl4uO1C/CO3jFAPluScUv/FNXZCvfAX33tsZKdQ6pgm6dgS+sa7/k+AzMLlUUgUXNlAf7te25RgKgT7TnyKnfTlRAlOVkqRRDhZhof1iBVQtQhPKjS2lqeoiqIOQkl2te2CIQUOBO1IdamdVpihjp8jJV+7y0m8+DirTW5nspXd1qgd86/Ie4wpA1S/tHzF0c3tuFCvufnPcvwZfs4Mm0ALhMwvamXIXqtsbtZp3Bgm7pwEG4A3W3Zkp45TfCjfyz/cIyzQrAooYl/vxMb1XOrv8f24em8X8mNHlgXTzPZGBd+eSGHGlpzAM5QgDx6o=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tony,

On 12/4/26 1:07 PM, Luck, Tony wrote:
> On Fri, Dec 04, 2026 at 11:15:12AM -0800, Reinette Chatre wrote:
>> What remains?
>> =============
>> On x86 the CLOSID and RMID are separate values in struct task_struct and
>> __resctrl_sched_in() reads them without a lock, so a task can still be
>> labelled with a mismatched pair for the duration of a move. Unlike the
>> fork case, which is permanent and invisible to every later walk of the
>> task list, that window is transient and the pair is corrected at the next
>> context switch. MPAM stores the two as a single value.
> 
> I think the patch below covers this (only atomic on 64-bit CPUs).

Thank you for taking a look.

If I understand correctly the 64-bit dependency comes from the READ_ONCE()
and WRITE_ONCE() usage that requires the 64-bit value to be accessed as a
single value. Since your proposal relies on READ_ONCE() and WRITE_ONCE()
it requires resctrl to depend on X86_64. As soon as

	https://lore.kernel.org/lkml/39843a4166ca45ac777548eb70e777e2f23c949c.1793864720.git.yu.c.chen@intel.com/

lands then we can address this remaining transient issue without needing to
involve the scheduler and MM maintainers.

The fix in this series addresses a different and more severe (permanent instead
of transient) issue that does not have this dependency.
 
> Builds and passes tools/testing/selftests/resctrl/resctrl_tests.
> 
> -Tony
> 
> ---
> diff --git a/include/linux/sched.h b/include/linux/sched.h
> index e4f6323d7855..c79ac345136d 100644
> --- a/include/linux/sched.h
> +++ b/include/linux/sched.h
> @@ -1364,8 +1364,13 @@ struct task_struct {
>  #endif	/* CONFIG_PREEMPT_RT */
>  #endif	/* CONFIG_CGROUPS */
>  #ifdef CONFIG_X86_CPU_RESCTRL
> -	u32				closid;
> -	u32				rmid;
> +	union x86_pqosid {
> +		u64			pqosid;
> +		struct {
> +			u32		closid;
> +			u32		rmid;
> +		};
> +	};
>  #endif
>  

Have you considered Chenyu's proposal?
	
	https://lore.kernel.org/lkml/awO3nYazk97csbpO@chenyu-dev/

It matches the MPAM implementation with a single:

	u64                             closid_rmid;

I prefer this single value approach since it does not create false
impression that the closid and rmid members can be written on their own.

Reinette

