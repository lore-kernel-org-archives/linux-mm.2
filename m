Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 461EA606A337
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 18:06:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dUUI8App
Received: by kanga.kvack.org (Postfix)
	id E1BE26B05D6; Thu, 17 Dec 2026 13:06:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DF3AE6B05D7; Thu, 17 Dec 2026 13:06:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C944E6B05D8; Thu, 17 Dec 2026 13:06:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 836B56B05D6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:06:45 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id EE3841A03CB
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:06:44 +0000 (UTC)
X-FDA: 85554255528.21.D480795
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	by imf02.hostedemail.com (Postfix) with ESMTP id 8F39280016
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:06:40 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=dUUI8App;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf02.hostedemail.com: domain of matthew.d.roper@intel.com designates 198.175.65.14 as permitted sender) smtp.mailfrom=matthew.d.roper@intel.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797530801;
	b=eCX1bXoQE1XjFSFIxAbreTKC42CNYlmS6dv9tQ/zOF8xEz9hWCxOXB5EodY4Dij3oITVtk
	BQxETM1kqyzhCdVyTdohSpHYVkO9Z3/739jm/7G+gaBGoLCbxoDo6Sq5b252ZJB9cF52Ca
	L2Qy3KhuvZjIlgVBbzoyg8IvRreSQeA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797530801;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Kn9zo/FgxPFh9a39Zm1NGZtqC0VmS+WSsKfJ3c/1iIU=;
	b=RCE0qFgBJvs42gByEubp8Bvwq21XEJu8z3rEeYpFH+KVSFtahHpYCetz2flB9f3JmA4Ba6
	GR7Un8j5QFR+3Dd+ZdTZ89kZ1p2Nb5rqgDTOq4hQrAH3eq7jJSzspmEG1O+ZJNxRspBAcH
	e/w9Y0RkZXFWT+sSiu3rXcg7D0bVWuU=
ARC-Authentication-Results: i=2;
	imf02.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=dUUI8App;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf02.hostedemail.com: domain of matthew.d.roper@intel.com designates 198.175.65.14 as permitted sender) smtp.mailfrom=matthew.d.roper@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797530801; x=1829066801;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=Kn9zo/FgxPFh9a39Zm1NGZtqC0VmS+WSsKfJ3c/1iIU=;
  b=dUUI8AppwfYBUyedLwnAdM3A9FiUtjD58DrHlSrI1U205ueX5OhF+Soz
   yRzM92AsErhHhwzYaB3ZUkZvmyKj/Sw7e4xUVBbiVkTXmC2Wk6R7VJ+Jg
   LdsjQSROc6X1OoH/IhzJV74D8unWY5meHEKCHwCg2QuVDMvM2XJk7elvq
   yNAL927X4tPyjCy6CVoZPhG2DisAQi5Icxl9pDDdflmrKvAa8Kj72KM/G
   rviv4Nwa6uIuQj86ud2UOqOnVBB1ne4uzzA10cvr492tkJ5nYFz6vEVqf
   569I/0fdWsc+0EorqyDMUAewBltnE9y220HJKj+frqbrgW0fsSS+NBLoz
   g==;
X-CSE-ConnectionGUID: FcN5bgIQQcO0HCdlqxTSOw==
X-CSE-MsgGUID: 8kOuiSutSRqlx5gCZGuJxA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6606094"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6606094"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 10:06:27 -0800
X-CSE-ConnectionGUID: PaaJEyeKQLaMLoO6zWi/TA==
X-CSE-MsgGUID: Pk/PCruBRT2TvykFpLsfow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18279540"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 10:05:55 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 10:05:50 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 10:05:50 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.64) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 10:05:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dctFYvO17FCGof1of52HY4m7SP3SfgHrOeC/0tZ7i1QUz3gAoCbQOZXpL9VE7O2YrCdRlHSTrvRb9LAGWgSZ6zTc3kz0cZvkLIwZssaCO9vEXPI1cwl+qUiI6tBdoPwAAld3UK3RdVG4Nq+9FZLpP9uAJVqSwoz3sfLodW29spJrIluWtUQ1Gv4v6u/mgyiZ5ShvrIlH0OPVSBNcVtqtTOfPkPYtsvsQxeR51Tz1I5kUj181hmUMo48/IcGtniWB0/yh4slRUZnmSlWEPhUcyZIlfEwUCqwYq9l34cCPB/GaJc68enjkBjNiX4whD0IuNSgrUbuqE/Sr5rAstUBwaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Kn9zo/FgxPFh9a39Zm1NGZtqC0VmS+WSsKfJ3c/1iIU=;
 b=JNRaaeaB6CqGCpVKeHbo9LWiif8m742p6VvmmsVels9dIon8IvVsPMmX4sTkDciuCT9ujAgAZEoo4Puh2yfz6/cSyfRpJR9qBNKt20HHuzTJzKt3cs05nOXdLCPcHlT0nFlRotstt3a7bLJ1uayKA3Rba1/VWh04rX4oXcTj0fmmme3UQEbTrwsXynGQNxL5ff3l+6iTJxluu8RX4AkOsHPMGcYd0P2xh+touMLcSkSpwxFCloifOy9OSC+FkYcV68iKyb3cAZAFCnBaVsSbts/DBpDfa2Qxwm5AcFppA4wI6YMiDGxvoB4TDhzSz7ZyEOfiEQGXv2BiIlsDVvQoEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS0PR11MB8182.namprd11.prod.outlook.com (2603:10b6:8:163::17)
 by FT1PR11MB268872.namprd11.prod.outlook.com (2603:10b6:170:3c::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 18:05:48 +0000
Received: from DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e]) by DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 18:05:48 +0000
Date: Thu, 17 Dec 2026 10:05:45 -0800
From: Matt Roper <matthew.d.roper@intel.com>
To: Stuart Summers <stuart.summers@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <linux-pci@vger.kernel.org>,
	<iommu@lists.linux.dev>, <linux-block@vger.kernel.org>, <linux-mm@kvack.org>,
	<thomas.hellstrom@linux.intel.com>, <rodrigo.vivi@intel.com>,
	<alan.previn.teres.alexis@intel.com>, <fei.yang@intel.com>,
	<anoop.c.vijay@intel.com>, <riana.tauro@intel.com>, <matthew.brost@intel.com>
Subject: Re: [PATCH 2/3] drm/xe: Work around media 52-bit limitation on CRI
Message-ID: <20261217180545.GJ7214@mdroper-desk1>
References: <20261216215837.89235-5-stuart.summers@intel.com>
 <20261216215837.89235-7-stuart.summers@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216215837.89235-7-stuart.summers@intel.com>
X-ClientProxiedBy: SJ0PR03CA0371.namprd03.prod.outlook.com
 (2603:10b6:a03:3a1::16) To DS0PR11MB8182.namprd11.prod.outlook.com
 (2603:10b6:8:163::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8182:EE_|FT1PR11MB268872:EE_
X-MS-Office365-Filtering-Correlation-Id: 653e958d-6818-4171-4332-08df5c6860a4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|22082099003|18002099003|261026140227099003|261026130827099003|260925021311599003|261026121527099003|10067099003|261009221227099003|261022113327099003|260925022911599003|260925021911599003|261021133027099003|261021135927099003|261028144727099003|261021123027099003|261021130227099003|261009223027099003|261102123227099003|261022105027099003|261026135527099003|261022075727099003|261021121427099003|261022115727099003|6133799003|5023799004|20046099003|56012099006|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: PGQlyLNKKVgYFvVN9tZ/m6Fm1dJGMyUeAsOt2OE3QMg61iMO3AIVDL0bX5VCV1+n6noKd/ixvgRQeOYy6+M1EB5Rg5qxD16+fGN2a82GJzoiCICY/JXlFTC21BOaKEEWsTqg008UvaWlprJ0hVN27xRw039QDSfEwXXXquZ52wCzUcKBODz39JfShDNIm4TFiI+Xq+NBggopkVG0/LYI3mYDcpCjY0tAGdoPXeswJouvB2K42gEDjcuXl9wtLI8Q7hJKtSCv4ei6ekNKmKlsFq0YIH42oGDFT/OIyFt6jEx4lgCxrGelmhFdG379gbYUFNItw1moViDHcOpDDzPGbe00CiSDUBHV+hTy88DO7auxD7PXaBL7Okshl/EFTa36HLZl76hFdHx6cVwVjjlSWXBPYKb2C9HywsAXAPpwcw7ibdEhU69lk5tc2J1jVOxkLKZA/2qHHqfdw/fEayN7HCxy2V9p3Dkqh0C3keqfJZ60+u0EthQLWt2ywUY53i08hxM3fO19uy0NV4CdWA5fs+LFpsyU5EKI5+DXNhmEivF91Km5lmvSNp8yqvU/qe26oj14iTvVTJglcjcn+sPmg2XHxZ6uAXedyMAQXkaxKxjal/30PAmsrKM7yWAy5j0v1Fy13S4dGLBj3K/qQgjPhuXqwiKhDnL8cFbAiM7XV1s=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR11MB8182.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(22082099003)(18002099003)(261026140227099003)(261026130827099003)(260925021311599003)(261026121527099003)(10067099003)(261009221227099003)(261022113327099003)(260925022911599003)(260925021911599003)(261021133027099003)(261021135927099003)(261028144727099003)(261021123027099003)(261021130227099003)(261009223027099003)(261102123227099003)(261022105027099003)(261026135527099003)(261022075727099003)(261021121427099003)(261022115727099003)(6133799003)(5023799004)(20046099003)(56012099006)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?BHYseWzrCPYfl2X/D2aFVRoM83iCoEzQJ694qWBnRzpy+TkSCrx0+eXSd5R1?=
 =?us-ascii?Q?cFbiA7jlwqNi1EyVPDrLBCdsMb7PRWVsvX3hwzeuLw/wAqY+jej1ly3VH/Fh?=
 =?us-ascii?Q?+izkEC3Uo/jtZDTY2LX8tvAHGFSJphnGcCrweV30kblYMUoNgcrZyAxsz2LC?=
 =?us-ascii?Q?lD+r/6ycXAu6SodeYoVBuC2wc45bwEG2ShMX5Pfb8S/0EJPPdXwUG1ZhGBVm?=
 =?us-ascii?Q?NNjgQLf/1IiRmo0p7KhB9EQw1fp6i9pRb3Xg0WJHmVDrjdS7yP05fltpxZBg?=
 =?us-ascii?Q?aS6avPdDTIgcxR8+2zwEfg63+81iFH3B2ROtGEg/Er4NUdkT5fdg2j50HMCH?=
 =?us-ascii?Q?/GbkrzfYM1R2mrP/ZgeVOLbJExKFC0Gy2C1r5OLQZyee2Ze028PpHZtLPOtW?=
 =?us-ascii?Q?tNkFZbBbHKtj4jcQ5A11Wbm959iqDZjjpKDI5i5s965AW/jWtdpt7v9rZCUX?=
 =?us-ascii?Q?YyrOwbka5mgq++MEcdzkL6UDGDPOdb3hG/M9hiQHqh3M72IDY21qIvuqNxB3?=
 =?us-ascii?Q?7Ap/AQ/DqE1DkwxeCjjmt+0jLw4llIrqRvRKHdVrQ9q8/mbi52VeJf+97Qi9?=
 =?us-ascii?Q?0mEAjAxxxHRph3+OJKhDN3/uY4olRAsyg5f5vJukV91a1mNq3EFx6/ZGLV9L?=
 =?us-ascii?Q?gY+RawgMuk1jrER1zlBiPF2F8GqzfydAPTIAmgsI45YM7QUKwH4oFiOLfXfb?=
 =?us-ascii?Q?l6MefNaS/q6GkklfrLhOgEYYh2Y6t0deSzvn5thU4qKU6Gray6HZkQ+KOm7/?=
 =?us-ascii?Q?UrlUXXMokF50Ho47nfz9hEX5FXRm6F7GO57/S2tu276dSzXG4bvdivJ7W1vr?=
 =?us-ascii?Q?uYz6RX/AhSyeUTXRWz1GKS0z8xcCdhyfAKOavOW6wWNetmW6b0peraN2KWzG?=
 =?us-ascii?Q?WcUQ2UV4OYueLSrVi8p4izKl6AsFDUsLYHZW/Nn8J/gmdO2gElSjTeTw2HIi?=
 =?us-ascii?Q?VXYW/EcDdXStHgxMFjl/cx9e6sKJu+6DXEQifnB57nPp7/2PvfTzR3wn81xA?=
 =?us-ascii?Q?iqqOmeqVk1svnSmuIe6MtJzRV/9NoK/WXFINuLULOkBruoBbFtTDKjWxZx4c?=
 =?us-ascii?Q?S2iJy29AziXZxjZdVmcnZOcJSkBeioMLpQOINTu16DfFPPlr4MPBCW/Sz9vR?=
 =?us-ascii?Q?oJU8vDbRbj/KIyudS99wehxuHBSC1HR3f3GRYiNumDZ/oHI8QKeltfU5wmVq?=
 =?us-ascii?Q?bHCIR4wEdosoTC9QQ+JuT83UcikcSvno+1fLPfMTnsxrYB66czJIEX3wAON3?=
 =?us-ascii?Q?hXP2RpQYzSjyvyT2IZJ41KpAaIaYdKemYrkz/IqpUkxH3OvSgG1FpMZE8568?=
 =?us-ascii?Q?VG2Uw3M7UyWiiIwQH04eoX5eCzsraCsxjWp0PVovgf5S1NyBZ+MYc8uPS7Is?=
 =?us-ascii?Q?QFW4MH2vN9XNRrX9agcrY58s1bY+2TyBOYIPkiJtbC+ARCT9puH78iwYoqJa?=
 =?us-ascii?Q?lIxRAMzj/cOY1dt1H4a08IJLUulBw0UXgMELtXbfqKNVPhFpH3uNDTpPpNjf?=
 =?us-ascii?Q?PqIK6s5n9DKq5LgFwgBCH8JiBnTWiaJGAQj+dtGmhAWtsULW9tP8QuU0d6PC?=
 =?us-ascii?Q?Mh+HEHXWGiblVJl0VNJV9qFfWSyK2PyNX4TZaXufPxPooA4oUMJygLbbaKFu?=
 =?us-ascii?Q?yoEP4VoOGgHuQ2cD+Q/d6DrHcVW8bRTd0ibQpHXSLx74y6HL3Yk2vHj77BhI?=
 =?us-ascii?Q?mG7nhXYWPom/xBv0kPkRdNaSBr1wDNZne7/nXhfoovVfGxc6vpTPu49xfODW?=
 =?us-ascii?Q?JC2s3kxKwAPio9+Y2t72r5aSW7Ru1Pc=3D?=
X-Exchange-RoutingPolicyChecked: RS+nqeZsIyW/QILnVegeTW0GLaY3hB1uX6x3gAmQVhTEa7TXt0U8rzO45AU3iAXlEfKP0T1A8QfllQzWSR4i398MoHTPy/vjVEwsOXUCWO2RmwZ7Kl3RSLVbwnvwJNgDRi+3/6KqxoQ/Mgnwmk1cRi2aBBTpDLApw18hFkINsZT7MGBTN8A8FSPeHbxxoM5FZEF0sABczyjk8oy7Te/k/BQPDn3Lv61mgCVRWdrzaj0VExaCudDvwLY/X39dSLXQGWkNt/piMSaTZQD3rj+Kn/zgDd/s/hOR1tXabzMHFBloQ9nAeRjmjl4BpstCztQu6Pbctc9S/NJczrD7qk1EWQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 653e958d-6818-4171-4332-08df5c6860a4
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8182.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:05:48.0752
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ompjmjLeG/gIDXDSKnW5mhipDd+sXfXD1gbVNG4X+Nq49Q7QVv3o90ThdZl6uhPL1awVO7ml3BXOJ7jpk87+yC94VrdmR7UO2r6Ex0PnmAs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR11MB268872
X-OriginatorOrg: intel.com
X-Stat-Signature: 84kjpo9muue8t74o6y5a9bi5yuxt7d96
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 8F39280016
X-Rspamd-Server: rspam07
X-HE-Tag: 1797530800-201795
X-HE-Meta: U2FsdGVkX1/yltewSihxLTZCtNJ+wjvukC/b8Hyamyz/JGdFO9rylWjkCKwx5IIFObtl5p3yb65TxFfXTznJ1Fayk5x7PHatHenZTw2S6BfVw92yjnd/BiVRfc3qcoiXW0zJErS3LZednTvr9F2cVdQXSAXIfZyn6APhZJjH4jM47euBxfc9hcdtgAouR7bEX21GPFfsEMwRznDm88DY2Rlg9kpy7rP8Z2xRfBH2/tYjUEyGMfI4+7dZlyT3wfNhcb9gxwKE/JETBgp1prst8IE671d+C3X90PiHBz5bt+J9Wv2VQguHKmYiREci7Hf7wlCV9ony6ChbbWYOK8nafIAs+rLKJbkQvFubJr5yE+LyjcPk3cSU2Knh8K1l2m+Kt4Nn4na9MPBgXqc2grvO96omfEgVJNShKbAgd3bR3fl7WN8+wojtixnDmQeMqbyaMa2TJH3VjnXvxex41HtDtdclpgNLImBnngDlsJy2k5QyZZjKQjQvWBYCKvtLpEsrFYw/tIhpdm0a/7xbG5Td4hqnKj5oKsOKl9Y5DTTozEr3P4YN3BrM5PlyaZB2IZyBpfCB7iE5zkZWOlz+gNT6yoR4DtKt/ehSVbpRtx1NTXl9mQtj2W9xG+2fz2Ou3R8ttynqMszxXYi9MN7Ktm+D7vRBNVUPjZlPFcUwVimBFdHBOWR8+ffG1maj/4KDT1ClbBoK08OFkHrBNb999K0Zec7MonP1/7g04crSnTXF64QfNuUzr13h9+fIT1nUiuutczCTEJkrKNSPdX5uvPuaSjIPtDCP9Kp8WLuj48vJKV2XDWt30KzYhAx7/syD1giHwWa22uS5I0cvbl7xjhblffEDTA6ljnjUM8SmfbKH+YXNI6KSG4STo+N/rN8HsywD6RMfu/OTRMYZJnx3HnllKHfEl7oA46tqVIkHOPJQTYwKZAjVOB4bj6V3DgfIPN4rWIgoUZrJERhpDv6Yrti
 URrfmqoM
 gXlrE9lmBTG69I7anh5Y+xq3/G0ci2O8TKNRADoee56/X41gMJ+j2CDgZVbMV4/fzPdA0+IE4xPsATqkqVNl9ZRMG9AlLaFNnIhwePqWe2XgcLBCl2Bn5ojMNYTEQYEgGspR0o8v6VOzLOXwXLAMe4Alqd9T4F4di/PrRe9Jw+GfdwWfviPdqYl1M8jKTrHHFW0AVWqM9evIC+z1ZbJTs7/8/eGu1yACDQpK7UcGMYIcsi56aqxRCr8IgwSaVhUY8wAWmB/Q4DrH8T2Y59fWyf2ITYZiTZx4iHHvbeNJ9adhQ5VpYFf8bTHn1PGM76RIJebpKvUdAylo9KUq0qb4DA2Rs85oew817ao6+gRIX7wHYi+e9r6X2ZdjUI58rXVTIpHkl+QWbznW5lUYF0Cum2mxk9fCdQiR6LrL0mgFKqSy6x49myEjRBiQzYtyX8wN/ALiWwewyISRDYJa8XGC826Bs1dTlvvAGynzLR4u/memAsjMPBgy6JZ9kYqrGgkQW+wQdFhzLW4S3csN6mOE7THMZd9RkDhRAqnJQHqkeuo+KwHZc17Wg2Rrg0jSMekMDkSRBK4ThwazAvPLld11AyPioxJy+wPp7Aq5fzggeORtmODF0JaAsY6+OnPsMtPJsvQrf2f+eiCOa3HOXip54VZhKUCTfYjzJGgxeTNDh3i7o/3QTFMekibLpDYNzGlASMqJc0hdwC30WBEM6MO3seUKkk0yc76r1Q9M6wZ+qJVCvZdKgIPCyNQblBJNC6mFuioB7xWTP+uyJaQtgHJFYjSG9snyduJVeJTaknF/sunmv3CA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 09:58:39PM +0000, Stuart Summers wrote:
> CRI media only supports 46-bit GPA. With the IOMMU handing out IOVAs
> above 46 bits this shows up as ATS translation errors and a media
> GuC load failure.
> 
> The workaround for this is broken into a couple of parts:
> 1) Media is now disabled by default on CRI. It can be enabled by
>    listing it in the gt_types_allowed configfs attribute.
> 2) When media is enabled, implement certain workarounds to
>    ensure compute performance remains optimal and media accesses
>    do not result in the above mentioned translation errors.
> 
> The first part of the workaround means for the customers who are
> not interested in using media, they can retain the full 52-bit GPA
> range for a broader PCIe installation without worrying about any
> specific limitation to support the media workloads on this device.
> 
> Additionally, to ensure power is not consumed by media in this
> configuration, a new interface is added between the KMD and the GFSP
> firmware to bring media down into a low power state.
> 
> The second part of the workaround again is broken down into a few
> parts:
> 1) The whole device is restricted to 46-bit GPA.
> 2) Disable address translation in the media block alone to allow
>    faster translation for compute workloads with PCIe level address
>    translation enabled while ensuring host accesses beyond 46-bits
>    (e.g. coming from another 52-bit supporting device) are still
>    limited to 46-bits for the CRI media.
> 
> Media needs every device DMA address to stay within 46 bits. With the
> IOMMU translating device DMA that is guaranteed by the IOVA allocator
> honoring the clamped mask. Without it, DMA addresses are host physical
> addresses, so media stays enabled only when the end of the host
> physical address space (iomem_resource.end) fits in 46 bits. This is
> the CPU physical address width rather than the extent of RAM, since
> MMIO and hot-added memory can sit above it. Host memory encryption
> (SME) adds the C-bit above that width to DMA addresses, so disable
> media in that case too.
> 
> In order to disable address translation for media, a certain register
> programming which is not accessible from the host must be engaged. To
> facilitate this, an additional new interface is added between the KMD
> and the GFSP firmware to do this programming.
> 
> A VF makes its own media decision but cannot see the PF's, so it may
> want media the PF has not brought up. The media GuC then never replies
> to the VF bootstrap, so treat that as media being absent and continue
> without it rather than failing probe.
> 
> Wa_22023247043
> 
> Fixes: 0305271b007d ("drm/xe/cri: Drop force_probe requirement")
> Signed-off-by: Stuart Summers <stuart.summers@intel.com>

The media enable/disable stuff all looks fine to me.

Acked-by: Matt Roper <matthew.d.roper@intel.com>

I don't have enough familiarity with the memory / dma parts to give a
full r-b on those.


Matt

> ---
>  drivers/gpu/drm/xe/xe_bo.c                    |  36 +++
>  drivers/gpu/drm/xe/xe_configfs.c              |  59 +++-
>  drivers/gpu/drm/xe/xe_configfs.h              |   4 +-
>  drivers/gpu/drm/xe/xe_device.c                |  26 ++
>  drivers/gpu/drm/xe/xe_device.h                |   1 +
>  drivers/gpu/drm/xe/xe_device_types.h          |   2 +
>  drivers/gpu/drm/xe/xe_device_wa_oob.rules     |   1 +
>  drivers/gpu/drm/xe/xe_pci.c                   | 100 ++++++-
>  drivers/gpu/drm/xe/xe_pm.c                    |  17 +-
>  drivers/gpu/drm/xe/xe_sysctrl.c               | 251 ++++++++++++++++++
>  drivers/gpu/drm/xe/xe_sysctrl.h               |   3 +
>  drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h |  35 +++
>  drivers/gpu/drm/xe/xe_sysctrl_types.h         |   6 +
>  13 files changed, 514 insertions(+), 27 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index c89b39b503fe..3d3070d3bfed 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c
> @@ -20,6 +20,7 @@
>  #include <drm/ttm/ttm_tt.h>
>  #include <uapi/drm/xe_drm.h>
>  
> +#include <generated/xe_device_wa_oob.h>
>  #include <kunit/static_stub.h>
>  
>  #include <trace/events/gpu_mem.h>
> @@ -43,6 +44,7 @@
>  #include "xe_ttm_stolen_mgr.h"
>  #include "xe_vm.h"
>  #include "xe_vram_types.h"
> +#include "xe_wa.h"
>  #include "xe_wedge.h"
>  
>  const char *const xe_mem_type_to_name[TTM_NUM_MEM_TYPES]  = {
> @@ -846,6 +848,29 @@ static int xe_bo_trigger_rebind(struct xe_device *xe, struct xe_bo *bo,
>  	return ret;
>  }
>  
> +static int xe_bo_dmabuf_check_sg(struct xe_device *xe, struct sg_table *sg)
> +{
> +	u64 limit = DMA_BIT_MASK(xe->info.dma_mask_size);
> +	struct scatterlist *s;
> +	unsigned int i;
> +
> +	if (!XE_DEVICE_WA(xe, 22023247043) || !xe_device_media_allowed(xe))
> +		return 0;
> +
> +	for_each_sgtable_dma_sg(sg, s, i) {
> +		dma_addr_t addr = sg_dma_address(s);
> +
> +		if (addr + sg_dma_len(s) - 1 > limit) {
> +			drm_dbg(&xe->drm,
> +				"dma-buf address %pad exceeds the %u-bit device DMA mask\n",
> +				&addr, xe->info.dma_mask_size);
> +			return -EREMOTEIO;
> +		}
> +	}
> +
> +	return 0;
> +}
> +
>  /*
>   * The dma-buf map_attachment() / unmap_attachment() is hooked up here.
>   * Note that unmapping the attachment is deferred to the next
> @@ -864,6 +889,7 @@ static int xe_bo_move_dmabuf(struct ttm_buffer_object *ttm_bo,
>  	struct xe_device *xe = ttm_to_xe_device(ttm_bo->bdev);
>  	bool device_unplugged = drm_dev_is_unplugged(&xe->drm);
>  	struct sg_table *sg;
> +	int ret;
>  
>  	xe_assert(xe, attach);
>  	xe_assert(xe, ttm_bo->ttm);
> @@ -888,6 +914,16 @@ static int xe_bo_move_dmabuf(struct ttm_buffer_object *ttm_bo,
>  	if (IS_ERR(sg))
>  		return PTR_ERR(sg);
>  
> +	/*
> +	 * Wa_22023247043: Make sure the incoming DMA addresses are within
> +	 * the target device supported width.
> +	 */
> +	ret = xe_bo_dmabuf_check_sg(xe, sg);
> +	if (ret) {
> +		dma_buf_unmap_sgt(attach, sg, DMA_BIDIRECTIONAL);
> +		return ret;
> +	}
> +
>  	ttm_bo->sg = sg;
>  	xe_tt->sg = sg;
>  
> diff --git a/drivers/gpu/drm/xe/xe_configfs.c b/drivers/gpu/drm/xe/xe_configfs.c
> index 3a05e1cd9dda..1f51c3d86cee 100644
> --- a/drivers/gpu/drm/xe/xe_configfs.c
> +++ b/drivers/gpu/drm/xe/xe_configfs.c
> @@ -222,10 +222,14 @@
>   *
>   * This attribute can only be set before binding to the device.
>   *
> + * The media GT is excluded by default on Crescent Island due to
> + * Wa_22023247043, so it must be listed here explicitly to be used.  All GT
> + * types are allowed by default on other platforms.
> + *
>   * Examples:
>   *
>   * Allow both primary and media GTs to be initialized and used.  This matches
> - * the driver's default behavior::
> + * the driver's default behavior on most platforms::
>   *
>   *	# echo 'primary,media' > /sys/kernel/config/xe/0000:03:00.0/gt_types_allowed
>   *
> @@ -323,9 +327,26 @@ static const struct xe_config_device device_defaults = {
>  	},
>  };
>  
> -static void set_device_defaults(struct xe_config_device *config)
> +/*
> + * Media cannot reach the full device address range on Crescent Island, so it
> + * is left out unless explicitly requested.
> + */
> +static u64 gt_types_default(const struct xe_device_desc *desc)
> +{
> +	u64 gt_types_allowed = device_defaults.gt_types_allowed;
> +
> +	/* Wa_22023247043 */
> +	if (desc->platform == XE_CRESCENTISLAND)
> +		return gt_types_allowed & ~BIT_ULL(XE_GT_TYPE_MEDIA);
> +
> +	return gt_types_allowed;
> +}
> +
> +static void set_device_defaults(struct xe_config_device *config,
> +				const struct xe_device_desc *desc)
>  {
>  	*config = device_defaults;
> +	config->gt_types_allowed = gt_types_default(desc);
>  #ifdef CONFIG_PCI_IOV
>  	config->sriov.max_vfs = xe_modparam.max_vfs;
>  #endif
> @@ -849,13 +870,13 @@ static ssize_t engines_allowed_store(struct config_item *item, const char *page,
>  	return len;
>  }
>  
> -static u64 get_gt_types_allowed(struct pci_dev *pdev)
> +static u64 get_gt_types_allowed(struct pci_dev *pdev, u64 default_mask)
>  {
>  	struct xe_config_group_device *dev = find_xe_config_group_device(pdev);
>  	u64 mask;
>  
>  	if (!dev)
> -		return device_defaults.gt_types_allowed;
> +		return default_mask;
>  
>  	scoped_guard(mutex, &dev->lock)
>  		mask = dev->config.gt_types_allowed;
> @@ -873,19 +894,26 @@ static u64 get_gt_types_allowed(struct pci_dev *pdev)
>   */
>  bool xe_configfs_primary_gt_allowed(struct pci_dev *pdev)
>  {
> -	return get_gt_types_allowed(pdev) & BIT_ULL(XE_GT_TYPE_MAIN);
> +	return get_gt_types_allowed(pdev, device_defaults.gt_types_allowed) &
> +		BIT_ULL(XE_GT_TYPE_MAIN);
>  }
>  
>  /**
>   * xe_configfs_media_gt_allowed - determine whether media GTs are supported
>   * @pdev: pci device
> + * @desc: device descriptor the driver probed @pdev with
> + *
> + * Without a configfs group for @pdev the platform default from @desc is used,
> + * which excludes media on Crescent Island.
>   *
>   * Return: True if the media GTs are enabled, false if they have been disabled
> - *     via configfs.
> + *     via configfs or by the platform default.
>   */
> -bool xe_configfs_media_gt_allowed(struct pci_dev *pdev)
> +bool xe_configfs_media_gt_allowed(struct pci_dev *pdev,
> +				  const struct xe_device_desc *desc)
>  {
> -	return get_gt_types_allowed(pdev) & BIT_ULL(XE_GT_TYPE_MEDIA);
> +	return get_gt_types_allowed(pdev, gt_types_default(desc)) &
> +		BIT_ULL(XE_GT_TYPE_MEDIA);
>  }
>  
>  static ssize_t gt_types_allowed_show(struct config_item *item, char *page)
> @@ -1525,7 +1553,7 @@ static struct config_group *xe_config_make_device_group(struct config_group *gro
>  	dev->desc = match;
>  	dev->mode = match->has_sriov ? mode : XE_SRIOV_MODE_NONE;
>  
> -	set_device_defaults(&dev->config);
> +	set_device_defaults(&dev->config, dev->desc);
>  
>  	config_group_init_type_name(&dev->group, name, &xe_config_device_type);
>  	if (dev->mode != XE_SRIOV_MODE_NONE) {
> @@ -1575,10 +1603,11 @@ static struct xe_config_group_device *find_xe_config_group_device(struct pci_dev
>  }
>  
>  static void dump_custom_dev_config(struct pci_dev *pdev,
> -				   struct xe_config_group_device *dev)
> +				   struct xe_config_group_device *dev,
> +				   const struct xe_config_device *defaults)
>  {
>  #define PRI_CUSTOM_ATTR(fmt_, attr_) do { \
> -		if (dev->config.attr_ != device_defaults.attr_) \
> +		if (dev->config.attr_ != defaults->attr_) \
>  			pci_info(pdev, "configfs: " __stringify(attr_) " = " fmt_ "\n", \
>  				 dev->config.attr_); \
>  	} while (0)
> @@ -1607,14 +1636,18 @@ static void dump_custom_dev_config(struct pci_dev *pdev,
>  void xe_configfs_check_device(struct pci_dev *pdev)
>  {
>  	struct xe_config_group_device *dev = find_xe_config_group_device(pdev);
> +	struct xe_config_device defaults;
>  
>  	if (!dev)
>  		return;
>  
> +	memcpy(&defaults, &device_defaults, sizeof(defaults));
> +	defaults.gt_types_allowed = gt_types_default(dev->desc);
> +
>  	/* memcmp here is safe as both are zero-initialized */
> -	if (memcmp(&dev->config, &device_defaults, sizeof(dev->config))) {
> +	if (memcmp(&dev->config, &defaults, sizeof(dev->config))) {
>  		pci_info(pdev, "Found custom settings in configfs\n");
> -		dump_custom_dev_config(pdev, dev);
> +		dump_custom_dev_config(pdev, dev, &defaults);
>  	}
>  
>  	config_group_put(&dev->group);
> diff --git a/drivers/gpu/drm/xe/xe_configfs.h b/drivers/gpu/drm/xe/xe_configfs.h
> index a55eeb3def17..e812bc6c685e 100644
> --- a/drivers/gpu/drm/xe/xe_configfs.h
> +++ b/drivers/gpu/drm/xe/xe_configfs.h
> @@ -15,6 +15,7 @@
>  #include "xe_module.h"
>  
>  struct pci_dev;
> +struct xe_device_desc;
>  
>  /**
>   * DOC: survivability_mode configfs bits
> @@ -38,7 +39,8 @@ ssize_t xe_configfs_get_ctx_restore_post_bb(struct pci_dev *pdev,
>  					    u32 *cs, size_t max_len);
>  u64 xe_configfs_get_engines_allowed(struct pci_dev *pdev);
>  bool xe_configfs_primary_gt_allowed(struct pci_dev *pdev);
> -bool xe_configfs_media_gt_allowed(struct pci_dev *pdev);
> +bool xe_configfs_media_gt_allowed(struct pci_dev *pdev,
> +				  const struct xe_device_desc *desc);
>  u32 xe_configfs_get_migrate_ulls_period_ms(struct pci_dev *pdev);
>  u8 xe_configfs_get_survivability_mode(struct pci_dev *pdev);
>  bool xe_configfs_get_enable_multi_queue(struct pci_dev *pdev);
> diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
> index d1a6ed2d1500..bc08b62b474a 100644
> --- a/drivers/gpu/drm/xe/xe_device.c
> +++ b/drivers/gpu/drm/xe/xe_device.c
> @@ -379,6 +379,20 @@ bool xe_device_is_admin_only(const struct xe_device *xe)
>  }
>  #endif
>  
> +/**
> + * xe_device_media_allowed() - Check whether the media IP may be used.
> + * @xe: the &xe_device to check
> + *
> + * Returns the decision latched during early probe, see
> + * &xe_device.info.media_allowed.
> + *
> + * Return: true if the media GT may be used, false otherwise.
> + */
> +bool xe_device_media_allowed(const struct xe_device *xe)
> +{
> +	return xe->info.media_allowed;
> +}
> +
>  /* Number of allocated struct xe_device */
>  static atomic_t xe_device_count;
>  
> @@ -1003,6 +1017,12 @@ int xe_device_probe(struct xe_device *xe)
>  	if (err)
>  		return err;
>  
> +	/*
> +	 * Let the System Controller know how media is configured as early as
> +	 * the mailbox allows, before the media GT is fully initialized.
> +	 */
> +	xe_sysctrl_media_probe(xe);
> +
>  	err = xe_ras_init(xe);
>  	if (err)
>  		return err;
> @@ -1175,6 +1195,8 @@ void xe_device_shutdown(struct xe_device *xe)
>  
>  	xe_display_shutdown_late(xe);
>  
> +	xe_sysctrl_media_shutdown(xe);
> +
>  	if (!xe_driver_flr_disabled(xe)) {
>  		/* BOOM! */
>  		__xe_driver_flr(xe);
> @@ -1547,6 +1569,10 @@ int xe_device_resume(struct xe_device *xe, bool flr)
>  
>  	xe_sysctrl_pm_resume(xe);
>  
> +	err = xe_sysctrl_media_resume(xe);
> +	if (err)
> +		return err;
> +
>  	xe_irq_resume(xe);
>  
>  	for_each_gt(gt, xe, id) {
> diff --git a/drivers/gpu/drm/xe/xe_device.h b/drivers/gpu/drm/xe/xe_device.h
> index 6b1e48369bdd..19b8914cd047 100644
> --- a/drivers/gpu/drm/xe/xe_device.h
> +++ b/drivers/gpu/drm/xe/xe_device.h
> @@ -282,6 +282,7 @@ static inline bool xe_device_is_admin_only(const struct xe_device *xe)
>  }
>  #endif
>  
> +bool xe_device_media_allowed(const struct xe_device *xe);
>  void xe_device_exit(void);
>  
>  /*
> diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
> index b1674a9e6c8c..594bec394597 100644
> --- a/drivers/gpu/drm/xe/xe_device_types.h
> +++ b/drivers/gpu/drm/xe/xe_device_types.h
> @@ -233,6 +233,8 @@ struct xe_device {
>  		u8 has_pt_mirror:1;
>  		/** @info.is_dgfx: is discrete device */
>  		u8 is_dgfx:1;
> +		/** @info.media_allowed: Media IP may be used */
> +		u8 media_allowed:1;
>  		/** @info.needs_scratch: needs scratch page for oob prefetch to work */
>  		u8 needs_scratch:1;
>  		/**
> diff --git a/drivers/gpu/drm/xe/xe_device_wa_oob.rules b/drivers/gpu/drm/xe/xe_device_wa_oob.rules
> index 300207596893..58b0df8c02e7 100644
> --- a/drivers/gpu/drm/xe/xe_device_wa_oob.rules
> +++ b/drivers/gpu/drm/xe/xe_device_wa_oob.rules
> @@ -8,3 +8,4 @@
>  14026779378	PLATFORM(CRESCENTISLAND)
>  14028586678	PLATFORM(CRESCENTISLAND)
>  14028434957	PLATFORM(CRESCENTISLAND)
> +22023247043	PLATFORM(CRESCENTISLAND)
> diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
> index 2af9258f74b1..6de804be518f 100644
> --- a/drivers/gpu/drm/xe/xe_pci.c
> +++ b/drivers/gpu/drm/xe/xe_pci.c
> @@ -6,7 +6,10 @@
>  #include "xe_pci.h"
>  
>  #include <kunit/static_stub.h>
> +#include <linux/cc_platform.h>
>  #include <linux/device/driver.h>
> +#include <linux/dma-mapping.h>
> +#include <linux/iommu-dma.h>
>  #include <linux/module.h>
>  #include <linux/pci.h>
>  #include <linux/pm_runtime.h>
> @@ -639,6 +642,13 @@ static int read_gmdid(struct xe_device *xe, enum xe_gmdid_type type, u32 *ver, u
>  	struct xe_reg gmdid_reg = GMD_ID;
>  	u32 val;
>  
> +	/* Don't try to read media ver if media GT is not allowed */
> +	if (type == GMDID_MEDIA && !xe_device_media_allowed(xe)) {
> +		drm_info(&xe->drm, "Media GT disabled\n");
> +		*ver = *revid = 0;
> +		return 0;
> +	}
> +
>  	if (IS_SRIOV_VF(xe)) {
>  		/*
>  		 * To get the value of the GMDID register, VFs must obtain it
> @@ -653,12 +663,6 @@ static int read_gmdid(struct xe_device *xe, enum xe_gmdid_type type, u32 *ver, u
>  		struct xe_gt *gt __free(kfree) = NULL;
>  		int err;
>  
> -		/* Don't try to read media ver if media GT is not allowed */
> -		if (type == GMDID_MEDIA && !xe_configfs_media_gt_allowed(to_pci_dev(xe->drm.dev))) {
> -			*ver = *revid = 0;
> -			return 0;
> -		}
> -
>  		gt = kzalloc_obj(*gt);
>  		if (!gt)
>  			return -ENOMEM;
> @@ -676,8 +680,24 @@ static int read_gmdid(struct xe_device *xe, enum xe_gmdid_type type, u32 *ver, u
>  		xe_guc_comm_init_early(&gt->uc.guc);
>  
>  		err = xe_gt_sriov_vf_bootstrap(gt);
> -		if (err)
> +		if (err) {
> +			/*
> +			 * The PF may have disabled media independently of this
> +			 * VF's own decision, leaving no media GuC to talk to.
> +			 * That only shows up as no reply at all; any other
> +			 * error means a GuC answered and is a real failure.
> +			 */
> +			if (type == GMDID_MEDIA &&
> +			    (err == -ETIMEDOUT || err == -ENOLINK)) {
> +				drm_info(&xe->drm,
> +					 "media not available from PF (%pe), continuing without media\n",
> +					 ERR_PTR(err));
> +				xe->info.media_allowed = false;
> +				*ver = *revid = 0;
> +				return 0;
> +			}
>  			return err;
> +		}
>  
>  		val = xe_gt_sriov_vf_gmdid(gt);
>  	} else {
> @@ -791,6 +811,53 @@ static int xe_probe_info_early(struct xe_device *xe,
>  	return 0;
>  }
>  
> +/*
> + * Number of address bits media is able to reach on CRI, where it has no
> + * address translation of its own.
> + */
> +#define XE_CRI_MEDIA_ADDR_BITS	46
> +
> +/*
> + * Decide whether media can be used on CRI.  Media there cannot translate
> + * addresses, so it is only usable if device DMA is guaranteed to stay within
> + * XE_CRI_MEDIA_ADDR_BITS.  dma-iommu guarantees that by allocating IOVAs
> + * below the device dma mask.  Without it, DMA addresses are host physical
> + * addresses, so media is only usable when the host cannot produce an address
> + * wider than media can reach.
> + */
> +static bool cri_media_addressable(struct xe_device *xe)
> +{
> +	/*
> +	 * iomem_resource.end is only narrowed to the CPU physical address
> +	 * width on x86, so without the IOMMU, media is disabled elsewhere
> +	 * (e.g. arm64).
> +	 */
> +	u64 host_max_addr = iomem_resource.end;
> +
> +	if (use_dma_iommu(xe->drm.dev))
> +		return true;
> +
> +	/*
> +	 * With SME, DMA addresses carry the encryption bit, which sits above
> +	 * the CPU physical address width.
> +	 */
> +	if (cc_platform_has(CC_ATTR_HOST_MEM_ENCRYPT)) {
> +		drm_info(&xe->drm,
> +			 "IOMMU is not translating device DMA and host memory encryption is active, media is limited to %u bits\n",
> +			 XE_CRI_MEDIA_ADDR_BITS);
> +		return false;
> +	}
> +
> +	if (host_max_addr <= DMA_BIT_MASK(XE_CRI_MEDIA_ADDR_BITS))
> +		return true;
> +
> +	drm_info(&xe->drm,
> +		 "IOMMU is not translating device DMA and the host can produce %u bit physical addresses, media is limited to %u bits\n",
> +		 fls64(host_max_addr), XE_CRI_MEDIA_ADDR_BITS);
> +
> +	return false;
> +}
> +
>  /*
>   * Initialize device info content that only depends on static driver_data
>   * passed to the driver at probe time from PCI ID table.
> @@ -817,6 +884,10 @@ static int xe_info_init_early(struct xe_device *xe,
>  
>  	xe_wa_process_device_oob(xe);
>  
> +	xe->info.media_allowed =
> +		xe_configfs_media_gt_allowed(to_pci_dev(xe->drm.dev), desc) &&
> +		(!XE_DEVICE_WA(xe, 22023247043) || cri_media_addressable(xe));
> +
>  	xe->info.dma_mask_size = desc->dma_mask_size;
>  	xe->info.va_bits = desc->va_bits;
>  	xe->info.vm_max_level = desc->vm_max_level;
> @@ -966,11 +1037,6 @@ static struct xe_gt *alloc_media_gt(struct xe_tile *tile,
>  	struct xe_device *xe = tile_to_xe(tile);
>  	struct xe_gt *gt;
>  
> -	if (!xe_configfs_media_gt_allowed(to_pci_dev(xe->drm.dev))) {
> -		xe_tile_info(tile, "Media GT disabled via configfs\n");
> -		return NULL;
> -	}
> -
>  	if (MEDIA_VER(xe) < 13 || !media_desc)
>  		return NULL;
>  
> @@ -1086,6 +1152,16 @@ static int xe_info_init(struct xe_device *xe,
>  		media_desc = NULL;
>  	}
>  
> +	/*
> +	 * CRI media cannot address beyond XE_CRI_MEDIA_ADDR_BITS, so clamp the
> +	 * whole device when media is present and in use.  This must happen
> +	 * before the mask is applied in xe_device_probe().
> +	 */
> +	if (XE_DEVICE_WA(xe, 22023247043) && media_ip &&
> +	    xe_device_media_allowed(xe))
> +		xe->info.dma_mask_size = min_t(u8, xe->info.dma_mask_size,
> +					       XE_CRI_MEDIA_ADDR_BITS);
> +
>  	xe->info.has_access_counter = graphics_desc->has_access_counter;
>  	xe->info.has_asid = graphics_desc->has_asid;
>  	xe->info.has_atomic_enable_pte_bit = graphics_desc->has_atomic_enable_pte_bit;
> diff --git a/drivers/gpu/drm/xe/xe_pm.c b/drivers/gpu/drm/xe/xe_pm.c
> index 19a46f3907fa..57f1c6e5fd30 100644
> --- a/drivers/gpu/drm/xe/xe_pm.c
> +++ b/drivers/gpu/drm/xe/xe_pm.c
> @@ -663,9 +663,24 @@ int xe_pm_runtime_resume(struct xe_device *xe)
>  
>  	xe_i2c_pm_resume(xe, xe->d3cold.allowed);
>  
> -	if (xe->d3cold.allowed)
> +	if (xe->d3cold.allowed) {
>  		xe_sysctrl_pm_resume(xe);
>  
> +		/*
> +		 * During probe, we allow this to fail and just
> +		 * prevent media enumeration after to allow for
> +		 * different firmware versions that might or might
> +		 * not support the defeature interface. But for resume,
> +		 * if we get to this point and fail, the expectation
> +		 * is something critical has failed in hardware or
> +		 * firmware and we should not continue with the device
> +		 * re-enabling.
> +		 */
> +		err = xe_sysctrl_media_resume(xe);
> +		if (err)
> +			goto out;
> +	}
> +
>  	xe_display_pm_runtime_resume_early(xe);
>  
>  	xe_irq_resume(xe);
> diff --git a/drivers/gpu/drm/xe/xe_sysctrl.c b/drivers/gpu/drm/xe/xe_sysctrl.c
> index d362e8156fca..33d836f9ce3a 100644
> --- a/drivers/gpu/drm/xe/xe_sysctrl.c
> +++ b/drivers/gpu/drm/xe/xe_sysctrl.c
> @@ -5,9 +5,12 @@
>  
>  #include <linux/device.h>
>  #include <linux/mutex.h>
> +#include <linux/pci.h>
>  
>  #include <drm/drm_managed.h>
>  
> +#include <generated/xe_device_wa_oob.h>
> +
>  #include "regs/xe_irq_regs.h"
>  #include "regs/xe_sysctrl_regs.h"
>  #include "xe_device.h"
> @@ -19,6 +22,7 @@
>  #include "xe_sysctrl_mailbox.h"
>  #include "xe_sysctrl_mailbox_types.h"
>  #include "xe_sysctrl_types.h"
> +#include "xe_wa.h"
>  
>  /**
>   * DOC: System Controller (sysctrl)
> @@ -37,6 +41,9 @@
>  #define XE_SYSCTRL_APP_RESP_BOOTED		BIT(1)
>  #define XE_SYSCTRL_APP_RESP_INITIALIZED	BIT(2)
>  
> +/* Status flags reported in xe_sysctrl_media_defeature_resp.flags */
> +#define XE_SYSCTRL_MEDIA_DEFEATURE_RESP_INVALID_PARAMETER	0x2
> +
>  /*
>   * Known System Controller application identifiers, keyed by firmware
>   * application ID.
> @@ -103,6 +110,7 @@ int xe_sysctrl_init(struct xe_device *xe)
>  
>  	xe->soc_remapper.set_sysctrl_region(xe, SYSCTRL_MAILBOX_INDEX);
>  	INIT_WORK(&sc->work, xe_sysctrl_work);
> +	sc->has_media_feature_disable = true;
>  
>  	return devm_add_action_or_reset(xe->drm.dev, sysctrl_fini, xe);
>  }
> @@ -249,3 +257,246 @@ int xe_sysctrl_sdk_api_version(struct xe_device *xe, u16 *version)
>  
>  	return 0;
>  }
> +
> +static int sysctrl_media_defeature(struct xe_device *xe, u8 feature)
> +{
> +	struct xe_sysctrl_media_defeature_req req = { .feature = feature };
> +	struct xe_sysctrl_media_defeature_resp resp = {};
> +	struct xe_sysctrl_mailbox_command cmd = {};
> +	size_t out_len = 0;
> +	int ret;
> +
> +	xe_sysctrl_create_command(&cmd, XE_SYSCTRL_GROUP_RUNTIME,
> +				  XE_SYSCTRL_CMD_MEDIA_DEFEATURE,
> +				  &req, sizeof(req), &resp, sizeof(resp));
> +
> +	ret = xe_sysctrl_send_command(&xe->sc, &cmd, &out_len);
> +	if (ret)
> +		return ret;
> +
> +	if (out_len != sizeof(resp)) {
> +		xe_err(xe, "sysctrl: unexpected media defeature response length %zu (expected %zu)\n",
> +		       out_len, sizeof(resp));
> +		return -EPROTO;
> +	}
> +
> +	if (resp.flags & XE_SYSCTRL_MEDIA_DEFEATURE_RESP_INVALID_PARAMETER) {
> +		xe_err(xe, "sysctrl: media defeature 0x%02x rejected as invalid\n",
> +		       feature);
> +		return -EINVAL;
> +	}
> +
> +	return 0;
> +}
> +
> +/*
> + * Check whether the device can use ATS.  The PF's ATS Enable bit is not used,
> + * since a VF can enable ATS later (it only inherits the PF's STU) and VFs
> + * cannot reach the System Controller to defeature it themselves.
> + */
> +static bool sysctrl_ats_capable(struct xe_device *xe)
> +{
> +	return pci_find_ext_capability(to_pci_dev(xe->drm.dev), PCI_EXT_CAP_ID_ATS);
> +}
> +
> +/* Send the media defeature command, logging any failure */
> +static int sysctrl_media_defeature_send(struct xe_device *xe, u8 feature)
> +{
> +	int ret;
> +
> +	ret = sysctrl_media_defeature(xe, feature);
> +	if (ret)
> +		xe_err(xe, "sysctrl: failed to defeature media (0x%02x): %pe\n",
> +		       feature, ERR_PTR(ret));
> +	else
> +		xe_dbg(xe, "sysctrl: media defeature 0x%02x done\n", feature);
> +
> +	return ret;
> +}
> +
> +/* Whether this platform needs the media defeature workaround at all */
> +static bool sysctrl_media_defeature_needed(struct xe_device *xe)
> +{
> +	return XE_DEVICE_WA(xe, 22023247043) &&
> +	       xe->info.has_soc_remapper_sysctrl &&
> +	       xe->info.has_sysctrl &&
> +	       xe->sc.has_media_feature_disable;
> +}
> +
> +/**
> + * xe_sysctrl_media_resume() - Restore the media defeature after power loss or reset
> + * @xe: xe device instance
> + *
> + * The media address translation defeature does not survive a power loss, so
> + * it must be requested again on resume from D3cold or system suspend whenever
> + * media is in use and the device is ATS capable.
> + *
> + * When media is not in use, the media defeature sent at probe is requested
> + * again on every resume and PCI reset.
> + *
> + * Return: 0 on success, error code on failure
> + */
> +int xe_sysctrl_media_resume(struct xe_device *xe)
> +{
> +	if (!sysctrl_media_defeature_needed(xe))
> +		return 0;
> +
> +	if (!xe_device_media_allowed(xe)) {
> +		/*
> +		 * Media disable is only lost on a secondary bus reset, so this
> +		 * is not strictly needed on every resume.  It is cheap though,
> +		 * and avoids depending on which reset or power transition the
> +		 * device went through.  Failure only costs power, so don't
> +		 * fail the resume over it.
> +		 */
> +		sysctrl_media_defeature_send(xe, XE_SYSCTRL_MEDIA_DEFEATURE_DISABLE);
> +		return 0;
> +	}
> +
> +	if (!xe->info.media_verx100 || !sysctrl_ats_capable(xe))
> +		return 0;
> +
> +	return sysctrl_media_defeature_send(xe, XE_SYSCTRL_MEDIA_DEFEATURE_ATS_DISABLE);
> +}
> +
> +/*
> + * Drop media from the device, leaving it as if media had not been allowed.
> + * Only safe during probe, before the media GT is fully brought up.  The
> + * dma_mask_size cap applied for media is left in place, which is harmless
> + * since it is only more restrictive than needed.
> + */
> +static void sysctrl_media_drop(struct xe_device *xe)
> +{
> +	struct xe_tile *tile;
> +	u8 id;
> +
> +	xe->info.media_allowed = false;
> +	xe->info.media_verx100 = 0;
> +	xe->info.media_name = "none";
> +
> +	for_each_tile(tile, xe, id) {
> +		if (!tile->media_gt)
> +			continue;
> +
> +		tile->media_gt = NULL;
> +		xe->info.gt_count--;
> +	}
> +}
> +
> +/*
> + * Media disable survives a driver unbind, so bring media back up on teardown.
> + * Otherwise a later probe that allows media, for example after changing
> + * gt_types_allowed, would find it still disabled.
> + *
> + * There is no plain re-enable request, but requesting the address translation
> + * defeature brings media back up, with address translation disabled.  That is
> + * what a probe with media allowed requests anyway, so it is safe to leave in
> + * place.  This is best effort since the device may be wedged; a failure is
> + * logged and teardown continues.
> + */
> +static void sysctrl_media_restore(struct xe_device *xe)
> +{
> +	if (!sysctrl_media_defeature_needed(xe))
> +		return;
> +
> +	if (xe_device_media_allowed(xe))
> +		return;
> +
> +	/*
> +	 * The remapper window might get torn down during PCI error recovery,
> +	 * so point it back at the mailbox first.
> +	 */
> +	xe->soc_remapper.set_sysctrl_region(xe, SYSCTRL_MAILBOX_INDEX);
> +
> +	sysctrl_media_defeature_send(xe, XE_SYSCTRL_MEDIA_DEFEATURE_ATS_DISABLE);
> +}
> +
> +static void sysctrl_media_fini(void *arg)
> +{
> +	sysctrl_media_restore(arg);
> +}
> +
> +/**
> + * xe_sysctrl_media_shutdown() - Undo the media defeature on device shutdown
> + * @xe: xe device instance
> + *
> + * Shutdown does not run devm actions, so undo the media defeature here too,
> + * for a kexec kernel that may want to use media.
> + */
> +void xe_sysctrl_media_shutdown(struct xe_device *xe)
> +{
> +	sysctrl_media_restore(xe);
> +}
> +
> +/**
> + * xe_sysctrl_media_probe() - Configure media with the System Controller at probe
> + * @xe: xe device instance
> + *
> + * The driver and the System Controller must agree on the media configuration
> + * before media is used.  When media is in use and the device is ATS capable,
> + * address translation for media is not supported and must be defeatured.  This
> + * is done even if the PF has not enabled ATS, since its VFs may enable it
> + * later.  When media has been disabled, either by default or via the
> + * gt_types_allowed configfs attribute, media itself is defeatured so it does
> + * not consume power, and is re-enabled on driver teardown.
> + *
> + * Media cannot be used while the System Controller does not know how it is
> + * configured, so if address translation cannot be defeatured, media is
> + * defeatured and dropped instead and probe continues without it.  If that
> + * fails too, the System Controller is assumed not to support these requests
> + * and none are sent again.
> + *
> + * This is restricted to platforms that need this workaround and must be called
> + * before the media GT is fully initialized, so that media can still be dropped.
> + */
> +void xe_sysctrl_media_probe(struct xe_device *xe)
> +{
> +	bool media_allowed = xe_device_media_allowed(xe);
> +	int ret;
> +
> +	if (!sysctrl_media_defeature_needed(xe))
> +		return;
> +
> +	/*
> +	 * The media GMD_ID is not read when media is not allowed, so
> +	 * media_verx100 only tells whether media is fused off when it is.
> +	 */
> +	if (media_allowed && !xe->info.media_verx100)
> +		return;
> +
> +	if (media_allowed) {
> +		/*
> +		 * If ATS is supported, even if it isn't enabled, always send the ATS disable
> +		 * request to the system controller since the VF might try enabling while the
> +		 * PF leaves ATS disabled.
> +		 */
> +		if (!sysctrl_ats_capable(xe))
> +			return;
> +
> +		if (!sysctrl_media_defeature_send(xe, XE_SYSCTRL_MEDIA_DEFEATURE_ATS_DISABLE)) {
> +			xe_dbg(xe, "sysctrl: media address translation defeatured\n");
> +			return;
> +		}
> +	}
> +
> +	/*
> +	 * Media disable survives a driver unbind, so only request it once the
> +	 * restore is in place.  On any failure, continue without sending media
> +	 * requests again.
> +	 */
> +	ret = devm_add_action(xe->drm.dev, sysctrl_media_fini, xe);
> +	if (ret) {
> +		xe_err(xe, "sysctrl: failed to register media restore: %pe\n",
> +		       ERR_PTR(ret));
> +		xe->sc.has_media_feature_disable = false;
> +	} else if (sysctrl_media_defeature_send(xe, XE_SYSCTRL_MEDIA_DEFEATURE_DISABLE)) {
> +		xe->sc.has_media_feature_disable = false;
> +	} else {
> +		xe_dbg(xe, "sysctrl: media defeatured\n");
> +	}
> +
> +	if (media_allowed) {
> +		sysctrl_media_drop(xe);
> +		xe_err(xe, "sysctrl: media configuration failed, continuing without media\n");
> +	}
> +}
> diff --git a/drivers/gpu/drm/xe/xe_sysctrl.h b/drivers/gpu/drm/xe/xe_sysctrl.h
> index c0b6d4330c88..65ed28dc77cb 100644
> --- a/drivers/gpu/drm/xe/xe_sysctrl.h
> +++ b/drivers/gpu/drm/xe/xe_sysctrl.h
> @@ -18,6 +18,9 @@ static inline struct xe_device *sc_to_xe(struct xe_sysctrl *sc)
>  
>  void xe_sysctrl_event(struct xe_sysctrl *sc);
>  int xe_sysctrl_init(struct xe_device *xe);
> +void xe_sysctrl_media_probe(struct xe_device *xe);
> +int xe_sysctrl_media_resume(struct xe_device *xe);
> +void xe_sysctrl_media_shutdown(struct xe_device *xe);
>  void xe_sysctrl_irq_handler(struct xe_device *xe, u32 master_ctl);
>  void xe_sysctrl_pm_resume(struct xe_device *xe);
>  bool xe_sysctrl_is_oobmsm_fw_ready(struct xe_device *xe);
> diff --git a/drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h b/drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h
> index 50b1d9abaf1f..78a2499bcda6 100644
> --- a/drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h
> +++ b/drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h
> @@ -15,11 +15,13 @@
>   *
>   * @XE_SYSCTRL_GROUP_GFSP: GFSP group
>   * @XE_SYSCTRL_GROUP_DIAG: Diag group
> + * @XE_SYSCTRL_GROUP_RUNTIME: Runtime group
>   * @XE_SYSCTRL_GROUP_CORE: Core group
>   */
>  enum xe_sysctrl_group {
>  	XE_SYSCTRL_GROUP_GFSP			= 0x01,
>  	XE_SYSCTRL_GROUP_DIAG			= 0x02,
> +	XE_SYSCTRL_GROUP_RUNTIME		= 0x31,
>  	XE_SYSCTRL_GROUP_CORE			= 0xFF,
>  };
>  
> @@ -96,6 +98,39 @@ struct xe_sysctrl_diag_ras_err_inj_req {
>  	u32 params;
>  } __packed;
>  
> +/**
> + * enum xe_sysctrl_runtime_cmd - Commands supported by Runtime group
> + *
> + * @XE_SYSCTRL_CMD_MEDIA_DEFEATURE: Disable feature in media
> + */
> +enum xe_sysctrl_runtime_cmd {
> +	XE_SYSCTRL_CMD_MEDIA_DEFEATURE		= 0x11,
> +};
> +
> +#define XE_SYSCTRL_MEDIA_DEFEATURE_DISABLE	0x01
> +#define XE_SYSCTRL_MEDIA_DEFEATURE_ATS_DISABLE	0x02
> +
> +/**
> + * struct xe_sysctrl_media_defeature_req - Media defeature request
> + *
> + * @feature: Media feature to defeature, one of
> + *	XE_SYSCTRL_MEDIA_DEFEATURE_DISABLE or
> + *	XE_SYSCTRL_MEDIA_DEFEATURE_ATS_DISABLE
> + */
> +struct xe_sysctrl_media_defeature_req {
> +	u8 feature;
> +} __packed;
> +
> +/**
> + * struct xe_sysctrl_media_defeature_resp - Media defeature response
> + *
> + * @flags: Firmware status flags, 0x2 (INVALID_PARAMETER) if @feature in the
> + *	request was not recognized
> + */
> +struct xe_sysctrl_media_defeature_resp {
> +	u32 flags;
> +} __packed;
> +
>  /**
>   * struct xe_sysctrl_app_status_req - Get application status request
>   *
> diff --git a/drivers/gpu/drm/xe/xe_sysctrl_types.h b/drivers/gpu/drm/xe/xe_sysctrl_types.h
> index 605bdc62e0bf..1b44308b18b7 100644
> --- a/drivers/gpu/drm/xe/xe_sysctrl_types.h
> +++ b/drivers/gpu/drm/xe/xe_sysctrl_types.h
> @@ -75,6 +75,12 @@ struct xe_sysctrl {
>  	/** @event_lock: Mutex protecting pending events */
>  	struct mutex event_lock;
>  
> +	/**
> +	 * @has_media_feature_disable: The System Controller accepts media
> +	 * defeature requests. Cleared only if they all fail at probe.
> +	 */
> +	bool has_media_feature_disable;
> +
>  	/** @debugfs: Debugfs entries */
>  	struct {
>  		/** @debugfs.root: Root debugfs directory */
> -- 
> 2.43.0
> 

-- 
Matt Roper
Graphics Software Engineer
Linux GPU Platform Enablement
Intel Corporation

