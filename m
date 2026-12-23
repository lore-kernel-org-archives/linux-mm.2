Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A0242606A33B
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 06:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D1oYZZ3c
Received: by kanga.kvack.org (Postfix)
	id 8F57A6B00EF; Wed, 23 Dec 2026 01:43:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8A5E06B05B0; Wed, 23 Dec 2026 01:43:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 748C86B05B2; Wed, 23 Dec 2026 01:43:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3B28D6B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:43:38 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id BF119140655
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:43:36 +0000 (UTC)
X-FDA: 85574306832.10.9524E3D
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	by imf31.hostedemail.com (Postfix) with ESMTP id 68F582000B
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:43:31 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=D1oYZZ3c;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf31.hostedemail.com: domain of wangyang.guo@intel.com designates 192.198.163.17 as permitted sender) smtp.mailfrom=wangyang.guo@intel.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798008212;
	b=EMA7TrV7vVc+KAADl9EOlRO3Lsgl/gRWuVHtvKeDXSJqIpVyB+KVZDiRZm56mvbImJa/Zc
	qG32p8wiJAeyebcXxCzwJVHix98sOPcx0ngyU6MH3thGDLcqCCYQLnbYNEvFhz7kox7y9u
	vlMt0iZBD7oy3RAy072g+J5IX8sLLVk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798008212;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GjONSCZL5TnV318QKVzWD4cGFN0wT/bqQ5j3Oo3Umkw=;
	b=1l+ALSSHE36WtDjNYVbMdm1POLPIxXB7MRAWJjVW4SyaEcF5vGLgY7HYJtw1IWKIh9RCzS
	HZ2Nz2MG+zz57e/Y+wEfux7ZEjGgmhlUSVMHo+NuCXb4n5JbgAwU9amnfwL2Y0YDGgBKZE
	ZEHFi3bqoj7eJ9AlofyrQBAYGuORd2s=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=D1oYZZ3c;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf31.hostedemail.com: domain of wangyang.guo@intel.com designates 192.198.163.17 as permitted sender) smtp.mailfrom=wangyang.guo@intel.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798008211; x=1829544211;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=GjONSCZL5TnV318QKVzWD4cGFN0wT/bqQ5j3Oo3Umkw=;
  b=D1oYZZ3cnyghuTI2/QMn/yHFLAkj4hlw0PT3oUFJnTIG6lAVkMKw7shh
   VAc1xrTv8JV4/vja/Y2LPsDYtG0rxAGYDuN8+7lawDLpuo+6cbANnBAWb
   wO1shfP9GyQdWuXzZRIp6VK3ImRosba3XqMEL5fKsnlhx0HY3Lt+C019+
   SHGyW7adTigPJlOlUZM7BvSR17lWDSl1L6o5wCfPOMWIiTXlWWGuovdEe
   foinfU/sh2M4SVPToBuavxxhtFW/pBfZzlo7cLML9FuyDCtkoZVvs1Wx0
   HKhQJjmL/I+BRZaXGjF3t7qJzkOyYsaq3fKekl6aMtHJNcqzJ1+SHZS4D
   Q==;
X-CSE-ConnectionGUID: aKRAj84uRAGMIaN4nUgrJw==
X-CSE-MsgGUID: uvZiFmWISDmBBdxdWJBkkw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6726032"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="6726032"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 22:43:30 -0800
X-CSE-ConnectionGUID: +c0XTO6/SuSAd9qqdoKqsw==
X-CSE-MsgGUID: y2QaTPUFR766RE3inkiCwg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19769548"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 22:43:30 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 22:43:29 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 22:43:29 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.13) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 22:43:29 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NBBVaxm+Nmwq/r2WQG/H2REMTpV5UpMRVcWhsFK059/ocNKmdG///4uhZKfjnUHH1x+1chp4KNFgex3N2VtndkPBqJvH0ycl8gEfmG0A1TDXo6bwCuJKIHL74A3RpZhqZ/W1OWiMJfglkgbdtL79Cn1v6olyuZzKjxPIFZ6N1rPD0A26Stt4v2anmjZxiMeAx9RCyr4MQUHtw7vzH7SuzmTF/iUcxphW6eY9TWMl3UuF26KgN2Q8rFH+RI9t7H3V5c1sbRKkJS+bYkkQq/2ng1fN5s/ys42EE/8yC0w2eVxd/uFOBmTB+jP7PH5J6kfPg00oGI/vGKiTKBHfSYx8Og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GjONSCZL5TnV318QKVzWD4cGFN0wT/bqQ5j3Oo3Umkw=;
 b=Bw6+izRRi/t+e3/W75QC/DDxVTgZXAZ3PHkb259HJGHzbDTffYs06ZiaUeInTqw8OMIJhuyGvUU9MwrZ/MaD7HgRIGImTYyARHYiCuEOwnL9eQozX271GIaF+no73mUwLVj46X2QCWj7MwTrJ5GEq175a2hpXZAyfRt0RGcT5dDTaUlvZe9k68cc/YNgv3dzxhBmzKTwSR4xqlrDA1F0nV0RLHJ0IsOF4nmO4SdlQekuj8Jfm1rKrjtXLXOUhqQQbJcgxxB7xwD8tlLyymh0wuemx+7YvH7+XUTC9y7KuGW7VnzpIw5JD3IVe2+n3uLttgTgMe3YPlUITVv40mejNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from MW4PR11MB6982.namprd11.prod.outlook.com (2603:10b6:303:228::10)
 by IA4PR11MB9369.namprd11.prod.outlook.com (2603:10b6:208:565::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 06:43:20 +0000
Received: from MW4PR11MB6982.namprd11.prod.outlook.com
 ([fe80::b676:829:5412:4afd]) by MW4PR11MB6982.namprd11.prod.outlook.com
 ([fe80::b676:829:5412:4afd%4]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 06:43:20 +0000
From: "Guo, Wangyang" <wangyang.guo@intel.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>
CC: Michal Hocko <mhocko@suse.com>, Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, "Liam R
 . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, Tim Chen <tim.c.chen@linux.intel.com>, "Li,
 Tianyou" <tianyou.li@intel.com>, "Deng, Pan" <pan.deng@intel.com>,
	"linux-mm@kvack.org" <linux-mm@kvack.org>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH 0/2] mm/compaction: reduce zone cacheline contention
Thread-Topic: [PATCH 0/2] mm/compaction: reduce zone cacheline contention
Thread-Index: AQHdkb6sC6eU9DH2Jk+ZUdyrdNRZkbdqKqaAgAADaaA=
Date: Wed, 23 Dec 2026 06:43:20 +0000
Message-ID: <MW4PR11MB6982AF916955A09B61E6AEE69227A@MW4PR11MB6982.namprd11.prod.outlook.com>
References: <20261222023932.2685672-1-wangyang.guo@intel.com>
 <178a1655-d1e5-43f8-b887-bfd6a50051ad@kernel.org>
In-Reply-To: <178a1655-d1e5-43f8-b887-bfd6a50051ad@kernel.org>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR11MB6982:EE_|IA4PR11MB9369:EE_
x-ms-office365-filtering-correlation-id: bda59783-e340-464d-0add-08df60c008cf
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|6133799003|10067099003|18002099003|22082099003|261021121427099003|261022075727099003|261009223027099003|4143699003|11063799006|56012099006|38070700021|261102123227099003;
x-microsoft-antispam-message-info: H9u2IJusAObZvht/eTqHEzLZank01/JVTCB6aH0yIMp8FFnHzwYeRgcWTCuQ1TJZINaRPAzaBzdMWURfN0E5zUhXKLtRc7JvAUrfl/rHVNCJndl1SfoA7TDGTGH2P/UcSSte9T+F3gf/ujumJpBtfZ0wEW4WHuaf5jM0aNrEAWfKs2Rhu3qDAqErLXBxaNOireTHUtu00C2hPEaAvGvlehhEmP8rQKjdywo2EE9JOxIlL3W1T5N0VtML8WrFhSbHSKihajdT2R8/YEJT+RXB0A5af71lHpHj1XSUSYACHcRPnz3DMGoRUjcgY9Hh+XuJX68bqN/bJSecTqtHjsBgIeV9VJttQaUomjConlXdwP1eVHQqCM/r1Xcxn3yaSUt8m1jH9VXgPHfnoTntwjrBTHNrxaeRSp13+h8HjawGZAONfdp72JnYMldlJLMuRSfVmjfKT6UxenTsm3zl6dzOstEKGzYd3L1aTGnhMctRHk3WIieeldtehfG+ppF2SW7PLyYMwdSNFZK0JE8h6mKfGTlGsV56FgOxKt9cgWNomikidgKTUt5ScR4/knwGBv8KaQnbxvY3DokCnknMyS5Cyw1mT5czenLKwiI1lEv9AlTLR/V60qZ2UZVTroeFaxPkH5yGlIKuTOOtDw5OoUptXyOHNlPb+rpPnoMk6ZVgnD0=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR11MB6982.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(6133799003)(10067099003)(18002099003)(22082099003)(261021121427099003)(261022075727099003)(261009223027099003)(4143699003)(11063799006)(56012099006)(38070700021)(261102123227099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?9sRWYXOeFb29XCb84LPnXwDX4Jab4wSJwpHvCxiJyFlnihcbpRTF1TziK+sX?=
 =?us-ascii?Q?UAYpmO9u6SHesODrf/Uz/azhGjQv1EJUbOKQ4X5NMFGShwd9rZvKgUkGEki/?=
 =?us-ascii?Q?1jTDfZvg8LokwZTdhz6OXdMuJ29TzZo6qFCIdxscMVHct/BCa95LsjsME7Hr?=
 =?us-ascii?Q?Rj4c6gLGCm6XbiF+mtXMHLZ3IGMeDBbNKl13nFn4+MLolyQufTUOMghw767b?=
 =?us-ascii?Q?iTD8YxQx9wmCNagycOxOlXk3iiFxcGGoHIskIrSqd/f23bR/H9KggxRbAz7b?=
 =?us-ascii?Q?S2i3j41vsBrND0iwOgLtiZLvduxYKWxJFgPLWiJC/js7+deapzZ8gE743/zn?=
 =?us-ascii?Q?Dfh4sqnbSC2JzfJhsbFtIJHOX4TE9ozrNd8n+jPO1qe0FPg+lxdveb+iYUC5?=
 =?us-ascii?Q?N5hE8Cf75WCvHyphB7Z/fFrkUwfcPj8aR8U2VGWvgawKxNIhiAljEmhnH7zH?=
 =?us-ascii?Q?OaaOSuYPU7Rgjc6Gfq3AtCQpK3orV0iHZakEkSwBkk3awe+qB2Ebnw7CNF1i?=
 =?us-ascii?Q?xZ374/YrO/2eve5E9TVxRrvEWlyuq+fiK32XJAseA0zLyT4azYandzmR+UZb?=
 =?us-ascii?Q?FFS1sUCu76VuDt0nEQ2dLfnT4yKl1NjsjUjhCYWTIqwJ2+kv/cjZ3hkPAMvp?=
 =?us-ascii?Q?E5aWiMhLPn9ssPEu50bj3chQimhuH51WFsz71Umpxm2KXYpW4lexAk6eAkZU?=
 =?us-ascii?Q?1dA1PBtU9z4Vx4SmspmLBQGLiSlfAGywnY0QM4J/6+EQNaPNi6uuMoWEqvOA?=
 =?us-ascii?Q?HOKKzVadmYwxayu85z6QpewqWfz7D8RuB3lbfHmm2MhIBOnDKyhCDZh+Uxih?=
 =?us-ascii?Q?ECej2UOpjy5qySEIsoabKNmT8Gpl2LHC/KW1eRFcNYDmOsNl3BvILYOzjsLd?=
 =?us-ascii?Q?Onz1OfNAgJdJvoBzn3z5+K+4IwMzDro85gE1l5CvXEB64mv5vnDL/7qyIMBv?=
 =?us-ascii?Q?TQ60r41LOLCp61QJR8ALW3ycS2aml0VGbO2Ly7bhv/Xh7dyIsb7pi+HIMJEf?=
 =?us-ascii?Q?nEsNMT/Su9CNHSej7Oc8gB8kMw2es5o+nfkSaXidsR3Q4T+26TG7AsbTm5po?=
 =?us-ascii?Q?3tliu8D2aVLIMolEmmKPrmHI0omREnBmU2dFGt3c8VVWUTvs8vljE01bqhbh?=
 =?us-ascii?Q?Oo8sF0EnMwdEJpJXPEj3OJt2Mbo92dXsdoqPNLWqhM693MjSeGbtOka6iU8a?=
 =?us-ascii?Q?umINcrjm4tR2fKPOlKedm6eK3q4Eg3ZTRDmGsHKDyGagtqbaBYKD3xjuddwp?=
 =?us-ascii?Q?x3ggCAep4mBF4sCg5Kqn9ZFVRGz53og/Jik1RN7Yqwkj8XPFUL5iHMuD+Crw?=
 =?us-ascii?Q?NC8oZvs/vFXUwm4JCMbDNHJvFcb674dqRrjIbi1FsSulQKyi8zjHdLbp/fEA?=
 =?us-ascii?Q?AtZSbfIs0U1DLHMGNKX1CgDI22OZA9z4J3mky3Ru/CraUgWtivIe/PaATbiw?=
 =?us-ascii?Q?7pcBLaRTvx/CKBfwyJGsZdZrnudTn8Nr7jnNpDPL/AcnDvmIjReiJNwbZsif?=
 =?us-ascii?Q?4M7rWrtAAFAUiYUNH0ZvBVgiIdNwCG0ZBn5k71PrYLiTeY4qoDSapQ8DmcaS?=
 =?us-ascii?Q?T6Iz8LDjR8F/QJ1of7dwxCqKblSTKn/FXP18HGOKURV5DnSzLnSySTjz7WuL?=
 =?us-ascii?Q?7hPXMLONDpJTrYF9pWSJgxQaDEmR+3PhhvlHh40lWq3+zuie6OTQdLzd1Oio?=
 =?us-ascii?Q?X5BA8umynioJk966JINShECEh/GBCovxbXqhLkGlaWFaq69SgIW38mDPQujW?=
 =?us-ascii?Q?iS0VOeFOqg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: gmi9NgR5+BUYc69MzaNv11HiI7En63XWj8qFsnM7oBgZP9y9o6sQ2c8xMRbO1pCNYW3i/lxRxlubcAjOXbqPFyUOPzKWb2wb3pVZQ7W5vsBayES5ad2i1JVpTK6V4o8cWriSbViPLLSeCOHX1vGSy85lUMD3H0BEQhRTnY6bSSA6SzfIcuoNzj+nxeXEDrBZNtpfbH1oqHlqneQoLKbJ7cKIetjHuz3UOqUN274gBKx8z41LS0OMxZM3HC6QIlZ2+6vwmnp2oZ6SwySS26rTXcAYQqjeqJXhVtOwt6/JmR90fe8hOx9GQyc9g+ZsNcH1g9c2mfL5HwhIh9Vyn+ISPA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR11MB6982.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bda59783-e340-464d-0add-08df60c008cf
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 06:43:20.7215
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 0awPB703jp97abHplTPsIPG1pi078kpHgAIkvGUTkX8FTmvfUuA80D56UmgYU2adQ7xt6xL8VvOjz52AmYx/xg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB9369
X-OriginatorOrg: intel.com
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: enw8qcpmzgut344iacimouqmdktzdfrt
X-Rspamd-Queue-Id: 68F582000B
X-HE-Tag: 1798008211-780641
X-HE-Meta: U2FsdGVkX1+09BpfS8uqrVhhe16pzX/blmwnCWjW+UfAws6y6ouR6qsNQVrfkvZplZ0pZPFnpdwjf3NHX6ESifz/W33YE/35Uzgm+s38l8AD6x9jnQhO8ztTJTeEUxsim249KIfQaVqe5zAZYBK4oKohRYxV+r0YFJCYmaPC0Vf02/+l9JDDz7Sm/AI3fw5lpT+O9x94vav4SM2E/mjAsxqPEQ8kOMziYfpLQOHqjitfAxplkpIKdlC6EyK4p6HUya5vJE7CYGQ1U3eDIWaGjZ6eKUc0afCr0GSSYiPJsoLIFqTdD81uJgqndUv3t9365TiGkFxEE+biV+A3sH3jeNATzCScF+AAM17mkMeZsp3nhXH+AzPFlyhB1i+e3I6pKGFFHuPOB6PWxGYGKeWjcg5KmnwAcmGw9P8KXoRwfLKH/7nicEyi0MH2u6xgmEuV7mtlV9q/XD5dRHP41J/ralEUyp3grSPDR6sMlQgBGbxpXTJwTVuQyDpyow+MP0vAj1JMq5xyC6JvWInZElNBu7tEJEotszyzwIZp8KNlugSrktq2VqLLw0Cy+1Bgm7ByxjSc5WgR390jNus+WkmfHsF0DMdHLeoUX9qFjbQDQwmNtf96LqLQ/Rn0lbg98HSKJ3UJRm4d2/hRTmRyQTW9HAP0iYWcBbNrf/5xpwB/0aoxM5l/nCTl6VsVVSgU6v4GzPmbIbVVrc1al0Ubb5JZNCGRG9Wnq3kQTjSM76Uw+xhPzW4oFG9MyeoMwF9DPJQJu3Q1HQgmC7Pe0EUob5dk2icVMsChZ0o1n3rUtgsNMuj70LvAGs9DWhxK3UZBNB+K4NPvRPk6u1k+on2+4JP1cCR2OXmpodEXP6+s2f0wJtl86UuEZGzXsHQG0oVxeqRJ9H3IwcXlxJUYhnPOpu6Mz6r7ieKHV4PECk5WRFAqpBnCVsMfYUIFTd9aYuP05M6mpU/XlyS4l8Q81/Pu9CC
 432lsS7m
 Bm9Vnf7BUknfPiPY622R9Bc28OyDBEuIHkxBm/XzaTVbgcRWsH3GHv3QmI+r9ek6R5A5zoMxHmJRdE2ItvtMo96z9Ny8i/sissYyW7Pw0/sPt/NpJwYFtaXCfoTooYDu0RJDnpvFAWt9P90tM/6QN4RTkweGLlW5hzHwooiscKMgEBE8SnGTsbzYmZSzRI3w89tJ8+U1i0ZfoSI18346K8HjlMTondnfJmxb/CcQini9KQ8WvzQW9tw+jE6TfXYPx8YIQ7BlAC9HICeta3c8KGhFJW2CHiizMQaSSSUhh8ZG5+Ror1ZDH2d/9irAFeMLDyogtvJ5KcFn5B0fzVxH27FnFu4Xp8Jgy1Be1vbhb//ZucM63vn9foGnoFsgv7H1PbqLq1EWxIldGzIoiKlfC9fFdEEmpNXVWjlg9YB9mXVSl+cpFztVQNP1bUAqY6k5YU+froZn2H+9Qmt8ATojmuozXFbx3pdKbZEkeX4Y6k9jOhp2A8Y3MET6dUSl3uPaUTUZA4EeosjKrhiBLxgfDAaaleOGMjGfdMqE/Zjai0VvNwKedKa71JBK5DBTsUt/wXpTU+OIpqwJ4vS8cPo8365zZ9EE80//yitv2MX3Z4fLuA5VwE/EpxuPmurCltYhiPJj0hS3d/jXSRI1MGbcRy+5NuQgJkjcsCEBMLhDEJNcTi9UwMurHk/xcMh1Xaz913BCKo7DpfJCu3Sv2UXakFGNUV+gr1y8s3IAp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 23 Dec 2026 14:31:17, David Hildenbrand (Arm) <david@kernel.org> wr=
ote:
> On 12/22/26 03:39, Wangyang Guo wrote:
>> Under concurrent direct compaction, isolate_migratepages() triggers heav=
y
>> cacheline contention on struct zone's compaction cacheline.  Threads
>> scanning runs of unsuitable pageblocks repeatedly write to
>> zone->compact_cached_migrate_pfn[], bouncing that cacheline across CPUs,
>> and also read read-mostly zone->contiguous from the same cacheline on
>> every pageblock.
> Hi,
>
> note that anything non-urgent will be ignored during the holiday season:
>
> https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org

Hi David,

Got it, thanks for the heads-up.

Happy holidays!

BR
Wangyang

