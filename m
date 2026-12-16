Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C419E606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 22:56:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VGOqj/yX
Received: by kanga.kvack.org (Postfix)
	id B10016B05B1; Wed, 16 Dec 2026 17:56:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AC09A6B05B2; Wed, 16 Dec 2026 17:56:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 939DA6B05B3; Wed, 16 Dec 2026 17:56:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5CDF46B05B1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:56:42 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D868916013A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:56:41 +0000 (UTC)
X-FDA: 85551357402.26.D6D8F54
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	by imf09.hostedemail.com (Postfix) with ESMTP id E6F45140006
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:56:36 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b="VGOqj/yX";
	spf=pass (imf09.hostedemail.com: domain of matthew.d.roper@intel.com designates 192.198.163.10 as permitted sender) smtp.mailfrom=matthew.d.roper@intel.com;
	dmarc=pass (policy=none) header.from=intel.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797461798;
	b=pqhNH3qGeQgu/dB4p8YxwFWxIF4oCpMce3wlgsGYsD4AqLuZ8wyI4IWsKxh7HXIGRmSRIW
	7CjCxNPFlZogd6XFxk59noJyucLhvY4oC7FMx/7zaVczhtLsm9tCap/xE2cd+rKR/T+Ss7
	Ztq7dz07Rl41jr/TWKKD09gCuZ+RNIA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797461798;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tCaG0Y0srp+C+OeCgINKP0TnzK4eyuGvHQWOAEZDCF4=;
	b=NJkGtIwb7l59I4Wr2u2XnwbY2IWZVe3JM/bkwhiy4+jl0Tn8RYn3KEW7bwc+FZf8DoBmrQ
	x9U3r4SD9jJ6h6haFV1uJ6NOv2W+p/0wddxyQElitV9zOOKfbRM8AipSm3QU5xTPAYmSmT
	ZoNz7Mg7ReEDaU96FXknP82sQuNqAs0=
ARC-Authentication-Results: i=2;
	imf09.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b="VGOqj/yX";
	spf=pass (imf09.hostedemail.com: domain of matthew.d.roper@intel.com designates 192.198.163.10 as permitted sender) smtp.mailfrom=matthew.d.roper@intel.com;
	dmarc=pass (policy=none) header.from=intel.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797461797; x=1828997797;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=tCaG0Y0srp+C+OeCgINKP0TnzK4eyuGvHQWOAEZDCF4=;
  b=VGOqj/yXjShBYlEXSkpeXyFSEn9yT9n6hbWqUnH6RG43mjbOJ6XMZtTJ
   9F3w9Qe7KJ1ImKmQePLFLwmROaazDMHuPmRzCN/UzCBDhNVrhG+2lq26u
   jvUQimpN9UpTYgrTbqL6RXRxPha2JNp0Z2Ls80VJF56twT82vnrvsNrQZ
   Usw6tPCATTc8ZIzhWHmPlvyEGJmLuQPkDOT40QkdT3rDVVWBWhScac/WN
   mmfCVjagttDvUqqIRtgw8FFScTMACWsxP2pTb6wCNpBs1Ok4ItURDroDf
   Y0/CWzXjWT/nEHITha+nu11hWWaz//OpeI+wELJiFDqpbX2vpBSdvaL3n
   g==;
X-CSE-ConnectionGUID: iMbrjpHFSDqvvM3dCvM86w==
X-CSE-MsgGUID: FXNO2c8QSviqpGPlRoPsNQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6456679"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6456679"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 14:56:36 -0800
X-CSE-ConnectionGUID: dKgJ/QNdR5SJd21+YebnSw==
X-CSE-MsgGUID: OLZMXEsqQ0illCHwpBgyNw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17545173"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 14:56:35 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 14:56:34 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 14:56:34 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.15) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 14:56:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dIYtpdGiZs3W18P9lcRoUXPNGCo/J5eCn/BdvGcp106WgdnGTv7lO0kThMU+QCVYfb3JNloa9tN7qu7epNYQhVQrtXu81zvtdeXzDJBXT1t3mH0WXGdVaYrVxDkydc8x9bXktcX2eCuNXRmZ4eSrLlbL8X4KAwidKKga405+A69gNGP42pU5A3nAlekSy3xRdbNXDzPDbpLxkqGMONJjgpgZILtwG13cVBObiP9upqKqM23uYaw30AOJpJp4NpQ105tdCc17ZGB/qfP+7KDJoIzliPLxB/I/DZXYEqWywjpYoFIeQWL/ggE60rYuxrp5RFzCxKW/YNO79xv2F1ttaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tCaG0Y0srp+C+OeCgINKP0TnzK4eyuGvHQWOAEZDCF4=;
 b=P16RcgfbCmfE+qVZCb2oGck++5KNHB7rekRzH9uQWc1EdYdbblgH6/FmwmB02bTEluPIVeST2+cM5yw5krraK8uOGdOo3h28Ze5XlNh21PO7aGw9FETrYSqj0yXF7eowd6XNyr28WeSVbRgVmjuDFFifAEeL+gPRQo0+e85PkVLf58UK9X07xhtyPOEqooRUlKZs11vw65HgStk56hGquIisFGyhNBOFlymYyqyT6Hq4ceUCFmB15pdn2fCrBZWiP+jyOX9s0s9vjdYnGU/EjMA8HkxW9j4hwurp81T+6QLAnu1zBSxQ6V7xoJ7BetfJs0Qmjz5zaPQhhlzdMpRdrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS0PR11MB8182.namprd11.prod.outlook.com (2603:10b6:8:163::17)
 by CY5PR11MB6510.namprd11.prod.outlook.com (2603:10b6:930:42::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 22:56:29 +0000
Received: from DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e]) by DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 22:56:27 +0000
Date: Wed, 16 Dec 2026 14:56:25 -0800
From: Matt Roper <matthew.d.roper@intel.com>
To: Stuart Summers <stuart.summers@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <linux-pci@vger.kernel.org>,
	<iommu@lists.linux.dev>, <linux-block@vger.kernel.org>, <linux-mm@kvack.org>,
	<thomas.hellstrom@linux.intel.com>, <rodrigo.vivi@intel.com>,
	<alan.previn.teres.alexis@intel.com>, <fei.yang@intel.com>,
	<anoop.c.vijay@intel.com>, <riana.tauro@intel.com>, <matthew.brost@intel.com>
Subject: Re: [PATCH 2/3] drm/xe: Work around media 52-bit limitation on CRI
Message-ID: <20261216225625.GI7214@mdroper-desk1>
References: <20261216215837.89235-5-stuart.summers@intel.com>
 <20261216215837.89235-7-stuart.summers@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216215837.89235-7-stuart.summers@intel.com>
X-ClientProxiedBy: SJ0PR03CA0230.namprd03.prod.outlook.com
 (2603:10b6:a03:39f::25) To DS0PR11MB8182.namprd11.prod.outlook.com
 (2603:10b6:8:163::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8182:EE_|CY5PR11MB6510:EE_
X-MS-Office365-Filtering-Correlation-Id: 47976ea0-c300-477b-d31e-08df5bc7d0f9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|10067099003|56012099006|260925021911599003|260925022911599003|260925021311599003|261028144727099003|261102123227099003|261009223027099003|261009221227099003|261021123027099003|261026121527099003|261021133027099003|261022105027099003|261022075727099003|261021130227099003|261022115727099003|261021135927099003|261026140227099003|261026130827099003|261022113327099003|6133799003|20046099003|4143699003|5023799004|11063799006|261026135527099003|261021121427099003|3023799007;
X-Microsoft-Antispam-Message-Info: /qjrC7faJDsb/BYe2oXxaI9GiVkiTNdksBdpTj8rIosORUdZxuvnyt6yqKn83zXHhn6sk8/pIbZzM2mVmbvdajnrIC2504y46mE10SnHWb6x+5krpKr11NjVdEFjQvqsgOUikRHVO1HyehKiH0dKx7u+FSikXitDIcsGGg8H1sCmh8hfK512Qpq1zReOrZ/4u7geAUd61XfB9awrn6w7KH/AVqym/K/6K2kmi1i3E2ivGXFj76Dgoyp8CvIMXLwvogGX17468sYgGh0RZuBLR3sRIvF1ulK6AnE0hzgsAG6r/B0oD45ftMJJIYlHW+/mkEv1daGPuedIUe0OxIxdhYlCNqciSpEOb+zPE6BxcgXvYnN1VjWRfeL3F2LqR8QgyVmaWKtzhrg+lqxfVAP2AmtyyURl0S04IzfIZ5qrLpOBke9OpJ9+YbwtDYMZdjavEqqa1CfXOg11O0O5Iny2oq4MRqEXCAW7+0/qYLvAuqPj51kl0W0M8LflmJilXy8w2W6DIANVXoGw8mOUdm7BM15mZhj1Y+dKYG7EeYqzYll/8IhBMHxEH5bHe+9Km+rDvxLYrUUDgzovS9X5Ybj3GkEDEsjdZncR3US03QWnRhUGdsMUHhnr8JVyq6Bcd3qUp7FgR0AJ9Xy/oRu5DTEXDzBeQpib42Wya97O41oDGpE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR11MB8182.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(260925021911599003)(260925022911599003)(260925021311599003)(261028144727099003)(261102123227099003)(261009223027099003)(261009221227099003)(261021123027099003)(261026121527099003)(261021133027099003)(261022105027099003)(261022075727099003)(261021130227099003)(261022115727099003)(261021135927099003)(261026140227099003)(261026130827099003)(261022113327099003)(6133799003)(20046099003)(4143699003)(5023799004)(11063799006)(261026135527099003)(261021121427099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?SOsj/h7WDoceeUtRYWrDLOeI0ExZg46hPorCpHgR/8qVsqYXorrnoLUb8Yek?=
 =?us-ascii?Q?/J5UKxP5Iu30tJVXbbzcL0hSkWR8ux+CR9FKUqBmxuKltyxA5nN1OU3q69BA?=
 =?us-ascii?Q?YJNYXTXXG0aVgGC5rNhIIaHKXTdXsx+vEWR7nzwT5U92M58WSr5RrZUpL8FE?=
 =?us-ascii?Q?VDrGbiQ+aenutyuuwemXrKMa41npBT88r2OekcVaAMrhyUGw8KrCLdIaBfoA?=
 =?us-ascii?Q?fma+3fWl9K/etbdSA6bO88fLFURHUThIpEG0HgvZJNuVmHq+LCSNX7DK+JXW?=
 =?us-ascii?Q?3R+oYZNPKnqVEEtIn0tm0vgsw4IF+zZxZK5wUz8cLqg6cdtdkYyt0y5dTZ5M?=
 =?us-ascii?Q?sKMXCvOxrFJCL+RMATXX/d4BPgWEvPoZqwfGM4BxWm+VoFqYyPAzt6bYaTbX?=
 =?us-ascii?Q?GM53bA4/gRuZYFkFlt8K2u2IJptgPnmfWRCozIFZ40SX+wT9yhV1cWKE3j7F?=
 =?us-ascii?Q?nxrKB6k6N+93SMAwnZMgVDoVoai/aZ6qURsPZpn7CWOBAH5YCv9AJnhSoj/m?=
 =?us-ascii?Q?Jjw7xT4PsaIosZ0A33s4Opnf/AfJN4Xgr6cykRImld3dh6EQLxRB8vR9QbkP?=
 =?us-ascii?Q?5DZdmBrO/eDL2SXvW1sPk/wi5+S6RpFoNDEP3KSKYYy94QTRz9xA3ROEit4x?=
 =?us-ascii?Q?wXBSMqYtD7UrdByeKPHtUYQMQRXSZsLsbpC9mQX9dYqWCPbKQzM6/OBZSQRT?=
 =?us-ascii?Q?zI8JBv+9QFcrgC7fa5WJqMPtB7A5u2mVsEotsAv4hxCGnLSczj5PKlT2Szrx?=
 =?us-ascii?Q?nIE8PnfEUBy3dAft5s8tcN/N7/8xcikyjwNT/VskdFmT8OcL0VH51TKPVrH6?=
 =?us-ascii?Q?0RXf7lg117J375DcnBUSRHV13nTBCgLYEXmQKnKTiDKSL8TbQxgr4MfNA0FK?=
 =?us-ascii?Q?Yqi0DiIPSY791ApWvipuyIm+9ML6Nq4qSXArCy5dxpzcf1IHWUrySVPBdZah?=
 =?us-ascii?Q?rpvW5CCtTmU7k4Z5vokfn/YAxHotiIokjINkZVXQBhJG9dVdeDR9f+umLnP+?=
 =?us-ascii?Q?zBrwGRf88r9Z2yyh0fnqDhGqv5k/J5C2n7AwFspjOs+79yM9s3wrH6I5XKma?=
 =?us-ascii?Q?hXABzSKp15zvmLaDvYNxXoz9I6OitMGDiijrAH6awy/HapdyFtYa4iitFTxs?=
 =?us-ascii?Q?LGWtzDzH54F7WmUPPVTafZFXxzAcaDY7YFP9bxD4lMZZZ9Gzere3T6GwmCww?=
 =?us-ascii?Q?i1AOcZMuRTznf5zhlVECFDFaYxJosl55oqdb6VPgZJ8Hq0AdflXUM8bbtkcT?=
 =?us-ascii?Q?TrnS4HJVPRYAmB5C7MP2ZjkPRS/4yrlpkMYeIN6scKK5nICWVNde3/wbLBmA?=
 =?us-ascii?Q?wpuWMkdUPxytwJQsyKav7A+PU0IRed5wJIxLVPVyvGMykMqGtBHduYUGrs5Z?=
 =?us-ascii?Q?FugO6ZUnxFh1D08vb3SU8uQhTWPDl0G7qlv4e1U2fSR7ljRzB0BYXBNRorEV?=
 =?us-ascii?Q?A4OMabvyNgjXF0ZaBaxYbcyrPTGhHcgPsfyD42HYw3jsuXoA63LXIOZAwwpd?=
 =?us-ascii?Q?vgKEYsRaW3s4gOgFyIavJ+N0NYh4pCpuAE1k1BlyezAStJ0lFYGKDOfsBwtY?=
 =?us-ascii?Q?2EdYDDaUm5txTof6rRss88peRSWkBWB//3czjEVgwlxrF7KkrJpLSUDbFfdO?=
 =?us-ascii?Q?uXHceCj55ZbVgEd2xpI7JHRLovLhu3Q9g0yWyvZjju+F3CnwdfJbh1tqF/VC?=
 =?us-ascii?Q?Z8QK+61xtLZamyoYKMUvdKpoMcH2tKJcuRMV+EL0M+mlLhcMWfG+vGdZnDUu?=
 =?us-ascii?Q?+Tm6QP19j+q4DXDaIp/0bzNMlBq/6Dw=3D?=
X-Exchange-RoutingPolicyChecked: XMnklIngw/Q3KgEwHDFA9B4SBKau8BB1zfr8ks/+aPdqi72AbncLXTX7bo6tRHq9SsXxr5YJwxr1nMhB2gyrh0osxxvZ9GNhDbtqrMbexh+38i/3XOQ7S4n85glBGrpcCFYAdCYCTt+8Hx1Itx/ZetYKZO8HuYYIw6330Gh2IuAcBkmxAYd+YYS/DZx7vpKaUqCFBn2RIM0u1w4RhxxuKJbaJakS6IHsssebn4YJE80YTb2VQjmypN+DqkA/nPi4i5t0f5E5ftUQPMZ0InwJNXEM/XRvs4X1HiO1heJKQ8UPbdHAtbULBX8G7UVS7ymmrqG6lFrq4wMBZcpyj+Rpog==
X-MS-Exchange-CrossTenant-Network-Message-Id: 47976ea0-c300-477b-d31e-08df5bc7d0f9
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8182.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 22:56:27.4874
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vzuOKgZECGQHf07pM5+V2e1Lwy7DHIGuTav3+PlOBri1louoJUncOkCqEBV/dc6V/QsgIli0/IDrXhcfxdJFUdSltITbzbgVeke+5MMIzX8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR11MB6510
X-OriginatorOrg: intel.com
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: E6F45140006
X-Rspam-User:
X-Stat-Signature: rf6wkmzhe3oey1gf7skijqunefsmcqh1
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797461796-837251
X-HE-Meta: U2FsdGVkX1+cat0S8SIVKvYu/yEH2JahO4S3fSpI1D47wozZviswhMTXJHcQi6EC+QDMLkbwVnR6d1ITbgNmFLOwLpfj4Z8vxc3Py4upONC0KVbM+ebFP20O2VzOiM3HqSSTQKePG2i96AuCHgnIpSOWrqd7pq4Pn9mWzHAQnjC2Dxk+IaY3VlBYGdl1LlZuGwCNGJr6v6n7XhqNS4aU5QKhLALMrIFN49YjIESWJKSvp/XsNz2s2DnGNoEpG+aMS33mbT3yncCM8cuYesizjGgzgknhebVmm0GZ2PK8Xtn1HsV3Eis461Owrvl2M7qnBiw6/PBBOGs/IfqrfrlULTh74LDQ3ZItxp1eG9b/gtsbAhKJVsD2gT5AAi64pmIG6iaQrQ5lIWFQCm0Zz0nEdCnDXcjn0PglRcmkZchbEOrK9sKp8GXuoGkyCc09+p8CBy5A7cKJ42YycDioIioCkP4XclgMvd+wqgQFUVoz1SB7F3QdMUvh9rG2xFqYE85N7Z8f673VmIYsi6XUkIn2X+KqZhTtfSOb0UEBCmXLmZEK44rzjnPVHdOjf5t3ZTc+MT825i+0CRzEO4T3Zh4m+g8oPyfg9H27/eq5cl9hheh0X+jnoZHxxV1y5Ajd1OBheeMotUHCvr1BPbfAh+ZG7EAYZU5IUEye8goTWbIoYyE4syNtK7kBQpdge4UG4Xo9o1RCAF6S974gNEbPdoKiGU/BYmcTFpd+NYN0u88cGzZF9fVS2cNSQJmEJ0NMDRsFaOoT3bJGBA/JoDoBIbe5VZtPovQeS1aqkgxh50MWLTaFEK9HxkL7CTMsq+WxYgzPgX1u9E1M0RKRELQyigyzFNksPdfgJ1k1mxgTCszL9aGU5H0gDZnq2lUSUkkFcl+y1hqqCeJnNH2KSACgEQ+vrUCBIBPzobnqThWxLKJ9vKB0UMjY0vegcH+0bLFbUuarVg/l3wSZnQfaL+TT0zB
 g0TQvwzY
 FoNVd8HophF/KO6yZYCEJp/UZKHy8AmFXChMaCVlD7MNsSw6vQTgVFLUKBolxiYHkuCZwyuoY3kzEQ3/IVYh5JxfbkjwT75twsF6Ee5yqQ71R1a/XPTWs1ykyBBIpTzQ6ag2FTz5rQeyCq1LZ5cyDtUhjNL0EbGo0eb5T3iUg9efV4IKrjzTMEYtcZbpJ8x06WwTiM08mn4U8LsYkTR40GPvWcrFnnaKmReLwXE7+vvyfAFphs87RW7kgIZ1/BRy00wLG56chtLfWOzT7fVZPQz8YGcPz18WRjVYzQ4kVQCa7elBS43SQjzX02W+siipqafj7BHp5pTJI9WSvgJcAx51vyhi8wSrni8t9iry9Cku6M5/VWzeMaqKw8H8HyuZcUeJfHJFfj6IyM4stmnJttKQF7eDj/w7+jOI9wEsnC58l+yBJ7NUYTPqCPKQX9Y+DlXBhbrDKa4oRaKwJ8jxbv4HmCK3si1B/NWTvsoIvYjIeLUlqSfbbGujgV4S3g9ger41eypJ/YOK3S9miCML/Lml4a/G46BwPechFbZryyMG9jYwZ4AlwHZI3h7C6Zj+o/h5p6HYoNayKO9ynYhebJm/Y9GwZOwbuDWnJt+zmQxWeL1hjeaDtqfMHvTKP10dwQDiiov3/h2/iWww4GuvmdsAr0SYnEfxsFqXF+bISUFr7sDRA5Ptiz5quFXyhGVL6tcz89AUa36l5NNTY2jKSLrZxXjh+EGiWAyh7H86ZtBM8yUF6NJ45gFpnt07uwW/1eEW07/2ktFcqU617UnAdG/QkyiQivBMB+EEkolx5Ne7GZ5R2JAdV55sL3gfHIbeCgoL07hh6QcLUdb8=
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

It's not really an area I'm familiar with, but doesn't
dma_buf_map_attachment() already guarantee that all addresses are within
whatever limit has been specified by dma_set_mask()?  I thought that was
the main purpose of dma_set_mask()?  What situation would cause us to
fail this check?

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

Like above, I don't really understand this part.  Isn't the dma mask
size honored by the DMA layer regardless of whether an IOMMU is in use
or not?

I thought the main concern that dma mask size might not account for is
using addresses from the system allocator (malloc, mmap, etc.) directly
in GPU instructions and relying on pagefaults to go map them into the
page table.  But for that wouldn't the original setup with
DRM_XE_VM_BIND_FLAG_CPU_ADDR_MIRROR be the place to check and make sure
we're not trying to support system allocator addresses outside the mask
size?

This isn't an area I really know much about so I may be completely off
base.  Probably best to get one of the memory management guys to take a
look.


Matt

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

