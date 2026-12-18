Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0AA08606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 18:31:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lwgrSSQ+
Received: by kanga.kvack.org (Postfix)
	id BB94B6B0624; Fri, 18 Dec 2026 13:31:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B69D76B0626; Fri, 18 Dec 2026 13:31:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A09CB6B0627; Fri, 18 Dec 2026 13:31:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 732596B0624
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 13:31:51 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id B29E3C088C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:31:50 +0000 (UTC)
X-FDA: 85557947580.10.5C2D1CD
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	by imf12.hostedemail.com (Postfix) with ESMTP id 088654001D
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:31:45 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=lwgrSSQ+;
	spf=pass (imf12.hostedemail.com: domain of stuart.summers@intel.com designates 198.175.65.20 as permitted sender) smtp.mailfrom=stuart.summers@intel.com;
	dmarc=pass (policy=none) header.from=intel.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797618707;
	b=xQCjkzbKIBd8udYO9CBbJU8MvKt5h0Lr4CvPo+0SWcJPODuc2DxXc6nAEoEbi6W23z24n7
	8a9cpHkkPL5RkX4AdQ6PfXW33/PQNsLoVSmo9P4Sc+KRfWs5qMh0JSGhUmWsBlUCAExiCG
	qDLpwrj8Y/WfPtefDgSgnJGTas9b9xs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797618707;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LLnm3ZvS2Ronk8Vp0F+bCxAE1NdGe8IgCDTTUMD0rzk=;
	b=gqKBYa9rtlSidkV9d2rQcMN/2dPmg85dHrlZ3qAKJdpq3AHTh19wGsAqKKhnL19wZsEjuh
	xx7cPsHTiNft5O50i0EGQB+VkCrTRMuZteqyrwt+tt2qqc1AB13Zkc4UxCzouXCKfQoB42
	XczJBpIg5FEdDVkJ7nrA7HoTCKcCRqw=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=lwgrSSQ+;
	spf=pass (imf12.hostedemail.com: domain of stuart.summers@intel.com designates 198.175.65.20 as permitted sender) smtp.mailfrom=stuart.summers@intel.com;
	dmarc=pass (policy=none) header.from=intel.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797618706; x=1829154706;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=LLnm3ZvS2Ronk8Vp0F+bCxAE1NdGe8IgCDTTUMD0rzk=;
  b=lwgrSSQ+iyEAwwmtR8WCB7J+wLm0DzD7doDjKj4odB9V7WGZ0cKdzGkY
   RAxGAlbWJzCAFyB1I9ytUbOr/fsAbKCEVb8xyJLOei5lLsVOYD3ahCbid
   8wVMyF37NmnFG0vYP8F6xMGkb6+f4hOhgwbVaGUD16A0ax1cy0BaBwYq6
   7PtaPaIE540CBvqIX4IZUR8+axFsKeVZfFniriS6fz8gFF6MJfkekTAhw
   7io4p3OICYArnWV5pcuyxIAQMSs9vvupaFZyl289SzAAvfd5m/iveLTF1
   A7Lgyg3XHRZDXgM4CJiKvFWWT3/VW0SjgLnJS4lIjlEXOUSMRnd7a/QA2
   Q==;
X-CSE-ConnectionGUID: 9YUEnLOzRcqNXPxglBikhA==
X-CSE-MsgGUID: /pbQ+C6IRsqHWdvf8L5vgA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6832278"
X-IronPort-AV: E=Sophos;i="6.29,113,1794902400"; 
   d="scan'208";a="6832278"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 10:31:45 -0800
X-CSE-ConnectionGUID: Y56fhG+bRNSFEuxPCfIvXQ==
X-CSE-MsgGUID: Jtoy0+dvTmSLrzRdUcSPgA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,113,1794902400"; 
   d="scan'208";a="18373984"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 10:31:44 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 10:31:44 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 10:31:44 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.49) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 10:31:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DzE+Y9J0Gm4gLQRro8B4sJR0cWs67gI6Au1z+jsyGAVCX3WCr25FmnajLeGJSlmF06iNkHZebL63+gHwCc6TFMRHVrGVORph7qGCGAAq185MfE89Hrw8wXM6BMHsiblZ6zuwlOo8k4kKwJDd6JmsZ0MjBMYm0ZkYsCIJ5lE+Nx7I0yQvjUSBvv39WRvHG7a1MCF3nwQh7dZEKsHQHtRSxg2mHx+KLmur4szYjSdIru4L68aGbo8R3CsyU7C9uhD1S4QB/8Wq1WLxNBTErBpdbzzIYM5l/m75UlL+uoJHQDYT43lzUeRY2lCRVhuvb6hxZpMH8rEy2VIeeEMc9qKisQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LLnm3ZvS2Ronk8Vp0F+bCxAE1NdGe8IgCDTTUMD0rzk=;
 b=Gwt3y1h6bWSEqcYGgQa5s6jZUul5WwmJwtfVL15cT9bLCVR2vmu+Rt4/E9ZYYnlTI8PDFAdgyaqZv1Zr8Cfe0K34gUEPfupAmK1hs57n7te9ty7Az3rzVPThibW3+xEsWqp18UGK+Vt6KPHsd8Jo87Sp0Olk16Vew8hLI2emwws4yMJp8VTKo0VHZNEAJg8V+m65N2xOiD6cL0rXAXZjB3HSX5OAXKiC0BMEGpLqQDNDDrovAD4BxO9eVIW6lQk6NZ2GxImbniOOUanhMZyVZpv3YkFZCKY6UH7MAuOzXYH6ZWl+nOu93bSBOTJ4Ke7m8/aSqv9C4PLU+hng0VTltg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 (2603:10b6:170:10a::16) by SA1PR11MB8394.namprd11.prod.outlook.com
 (2603:10b6:806:37c::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 18:31:25 +0000
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b]) by AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b%3]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 18:31:25 +0000
From: "Summers, Stuart" <stuart.summers@intel.com>
To: "leon@kernel.org" <leon@kernel.org>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Yang,
 Fei" <fei.yang@intel.com>, "Vivi, Rodrigo" <rodrigo.vivi@intel.com>,
	"linux-mm@kvack.org" <linux-mm@kvack.org>, "Roper, Matthew D"
	<matthew.d.roper@intel.com>, "iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"thomas.hellstrom@linux.intel.com" <thomas.hellstrom@linux.intel.com>,
	"Tauro, Riana" <riana.tauro@intel.com>, "Vijay, Anoop C"
	<anoop.c.vijay@intel.com>, "linux-pci@vger.kernel.org"
	<linux-pci@vger.kernel.org>, "Brost, Matthew" <matthew.brost@intel.com>,
	"Teres Alexis, Alan Previn" <alan.previn.teres.alexis@intel.com>,
	"linux-block@vger.kernel.org" <linux-block@vger.kernel.org>
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Thread-Topic: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Thread-Index: AQHdjailFFarsGLNlESD9BGe72qxELdiYMSAgAC/4oA=
Date: Fri, 18 Dec 2026 18:31:25 +0000
Message-ID: <e48544e397b5cf891cc54b044e46d3cfea68a9b4.camel@intel.com>
References: <20261216215837.89235-5-stuart.summers@intel.com>
	 <20261216215837.89235-8-stuart.summers@intel.com>
	 <20261218070437.GF32164@unreal>
In-Reply-To: <20261218070437.GF32164@unreal>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AT6PR11MB072844:EE_|SA1PR11MB8394:EE_
x-ms-office365-filtering-correlation-id: 966ba7b5-a9ac-4808-5269-08df5d351f5d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|4143699003|5023799004|11063799006|56012099006|38070700021|18002099003|22082099003|261022105027099003|261026121527099003|261022075727099003|261021135927099003|261026140227099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003|261028144727099003|10067099003;
x-microsoft-antispam-message-info: eyM8x394qM6djIWVfYgdNfT87iTD7WctmL6ZMaD0ZEcp5GHPQMtoYi0B5NJ4sC9Zlzz82R7qcpl4FYegZyNFBhX5BNrrCi/7H8sgKesMk4wHK3JRmq5m3XGxTis4z53zXq4ie2T1lJ56iS6IufpT+9Mgc1MJ4BD8ImREkn+lUhHOAiD5v/TKbJ+IvyOtFigYlpT31NtQEANc4rMOMYBNOTrSBPw+9mw5MA5e/2vBtVkVGhonR9TBPdllg00sQPpy1nDNZpekuq7EeadeMqZj29kSqnI3ESEMkcAc8o/jxf2ZCUtY8vKz3FGZ2xQTiRRAM5cp7MTlxM+KPOP2iAHic8WAkRZxd7j9s8oEaLovNDweh+ooxEdWgcxD9KKWWOpkBj2cDx3WaXC4Y2HNcoP6wejE8kdjC0f5R1bI9QsTpLnA/f9/71qscbzblV+SsrX6kdp5HBvRwH+t5D1m1MNIDlHTW6dJ9ruSRjFotYAfVzlvSrPwi7TGdfa8cLRGhzkzScmAuWi1YvfM8+LCt2glpCLsOE0ReRmZTTR4kUx1Nl31r0nlkVw+mPMW14BXKXRxy+oerbeRlZtgjcpQFPDPl81wgV05AiblxzB2q0qSS6qVNdEMc24e7vZNaP0DzFB0706k9tsIS/gbXfAvOUMjYkVLkW3YxG1Z9PfKIBNG1izlxnWHRIjSnYJk4N2eAKmlwrXNebcLJRShg95bE8DUMaXbRDz4uXZlybwNb0bOIEs=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AT6PR11MB072844.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(4143699003)(5023799004)(11063799006)(56012099006)(38070700021)(18002099003)(22082099003)(261022105027099003)(261026121527099003)(261022075727099003)(261021135927099003)(261026140227099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?N28yd1U4L1d3ZVdpVkk2aUlZREJ1QXV1Wld2NUUzeFh4R29xVUQyY3M2NEcy?=
 =?utf-8?B?MXFVREFpdStvaGRUU3Q4dnNyNzdDbWVqS1VkcUY4NTNzY0daWUtPK0dXc0k1?=
 =?utf-8?B?b3V1VGNOVUtQalU2MHNXdE13b0IrMUJlUXV6dlFaZlR2MVZhOW42S1U2R3dp?=
 =?utf-8?B?cE5NQnpRVk1IRGZRTkdFc29nUHZDbVBwaGxCYnpuSjRFSEV1NnpGTjMvaXN5?=
 =?utf-8?B?M0lVTnkzYXdPYVRiQzFUY2cvUjgyNE1ueFNERW9XRWtmRG1uNXpKcWUyM3Z3?=
 =?utf-8?B?OUF0Q3ZXcnZtMW12c0xPbXRRa21TeWJjSEIrSEtTWHdQbVZ5VzI3MnhiYUE1?=
 =?utf-8?B?Y1lrRFpmUTlxbkNVQnBaS002Z3UxT3NVRUk2TlVJSEtmd0pHVURMVnhCUEFM?=
 =?utf-8?B?dCtGbmdDTE9XOUlJOExiK3NJTkV1MDk0Qm5sWjJTT1NuendkZ0RjOWszOGZL?=
 =?utf-8?B?Um5sY2gxdnh3SkZQZi81RnRocW5JMGVVbG9nMEdIQzVlSUwyZFp4MHphODhO?=
 =?utf-8?B?T2xuTWxqaWdPbHVFUGJtZmc3RFdNR29WZUNDc3k2a3VvNzllYVgrYVJOT1N6?=
 =?utf-8?B?K054UVpDRHowWnN0b1UvZUJDcDRUK1ByWGU0OW9lUmxOempwN09WODQ1ZHRy?=
 =?utf-8?B?V1AzME1GYld6eldYNFJDQ2U2WUErOVBvRDE1Qzk4Q3VuWExZVmdlL1FPQml5?=
 =?utf-8?B?TTVxSVcxMU9HYnJPTExvMFQ0bUhmUnV1WDNvSExzMkRaOUhxc2cxUGpzMHg3?=
 =?utf-8?B?bkN3N0MxMWhUSmNFYWhHazdzMDBjQnpicVpvV3NndGpUdzNjR0JVZklXbTht?=
 =?utf-8?B?L0tMbDV2TXhoOUFNUFZlQzRvRFdNTFl4eHY0T0EySmRHOUZ1bS9iNlZDOWxS?=
 =?utf-8?B?TW56cGtzYkxJOE5vS09rRjYzaVRlWDhHU3RnbVZ6QU5SaWswN25UQmIrTGlh?=
 =?utf-8?B?OG5FQ0JweEZqNmpKaGU1M2xLSTNoS09lUEIvTTYzVUdsZUhDOFdTbmxiSEtP?=
 =?utf-8?B?VXo1aUV4NXc3eWxHZkUyUlNSalNIUERiSHFwWVBoOHBYRzV0WFFPZWppc2Fm?=
 =?utf-8?B?aVBnQ1BSL3hwbXdkTmwzdTVYTE9HanBGREpxOHk2SDFQcDlmdDVPTCt3YTdj?=
 =?utf-8?B?REFOS0xocW85emF1dDlJWjNaTkhnb1dsY0JYOUg5VHBxQVRCaHJ2bk5zUkdx?=
 =?utf-8?B?VFZ3RjcxdHYvMDY3b3RmRG9Fd0p5cHY1dTd4SVJtWWxLMW5heUY2NTJPN0Ji?=
 =?utf-8?B?b2xRQnAwSjNZd1JBd2IvbXRMUlRsNXg0a1ZwKzk2TXRobnphQTByUzE3UmxJ?=
 =?utf-8?B?RWFrb3dqdWVMc1FiOWdWOUg2RCtXSjdZVUdBSkhHejFWd0ZLY3FzaEE0Nllo?=
 =?utf-8?B?NjlsV0hCaEJpOU5mdnFNa1NHWXRMaUdONEl1dHdxMTJjcjFuV0F5bjVSeWxa?=
 =?utf-8?B?bkxhdU1MQTU5MVZOZUpSSUFUczNsT1ZzNVF4c2NzTENuam9GTzRFbGJyNk5K?=
 =?utf-8?B?b2lHbmFyYUthUW1XRWYxL2xlcU9IT21OdmhWNjdnM3pOc0FVUlA1UGtPQ1pz?=
 =?utf-8?B?Si9MbXI2S1poLzJsMkdwcTdlZ0YvV0RiMHpjT3RwNGw0eW4xZ05tYjBUZTZX?=
 =?utf-8?B?UUwzZjM3clBNdHZTdU4vN1N1SlRqcWo4VjFBQkJXazdvSVFHMzh2UENyZmt5?=
 =?utf-8?B?dSs1NDlMQlZvWHorZXRYYjlQd3VxeHZrNFZtam5OMHh4c3dpeG5SUGpxUDk2?=
 =?utf-8?B?TXN4cFc0TGFLM2FPOW1wRkZ1OHp3VWhNd0hlRjZQbUg4SmRUNW92UGJ6elhE?=
 =?utf-8?B?bDd1anptUVlxVE1sWVRMUFFwbGoyUWFRUFVtd2l3empEa3R0eitqQXZpNDBU?=
 =?utf-8?B?SzkyTkNEb3dCSTBNQmJqSDJaRjhBU0UyVUcvUHVnUm9HT2JhbUFFZWZ6NHph?=
 =?utf-8?B?cHVyK3BIejlIOEprQThVaUxONWdLSHNEVmI0WTFnd29RYllPWk9reDhzYnVr?=
 =?utf-8?B?ZWJaYjZFczNJRWxQQXZacUNmK1J0OCswb2lGalB5NC9vdzFGdUs4ZFZZMElD?=
 =?utf-8?B?SWR5NjN3ald1M0JnQjAydUZLeFI0TDNmdEFFeXdKY1liQ3ErYll0UXBrSUt1?=
 =?utf-8?B?U0FKa3h4elVyT3RGTldkZEUxelNSemNNbFFsRjNRaFBWVmxwSXdSOTMybTFl?=
 =?utf-8?B?K1RFWS9tU2E2aS9mQUs4MXc5dS9NZ0hCa2pCcTlGbkhERUVIeS85WVlGakVi?=
 =?utf-8?B?cXRSRmN0bWhCL0Z6Ymc3OStuZkl4MzFKMXlLNVhLd2Y2SjJmdW1HVVEvTTVR?=
 =?utf-8?B?aXNyZVgzUFJralQ1Ukg5aWhwYms1VktTeXdEdlQrbU5yaUFHV1RzN1lMRWRQ?=
 =?utf-8?Q?uo2NI/fSwd1A5ArU=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <1039A3DFCAE59046976603C84E8A91B7@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: PTFrC+wloTCXbcIPxOLaBR4dkm1GFAhqNdXZDNRy+VmriSBSiIgH1+pQzaHOSOWiHvJWPVMT2vvg3iAgyrYdKEVBQKGWHiRRTbH9LxhxFUtXq2KMy3YgnpyoC+uKMOjJixSjiQZom/r9VKPwJUoF0VwxW4MCFF/IohQ+OnjixG/sWSfzwF5lwTyNMMP2uk7xMqBAcJ3LAPxHQVK3gL7yb/ECpbiVMgn6k1CvCfNHsn6yAFSAniP4V81GMaobrVYVX2OX8YPeCgFtBpeoDry5LB8k9B1q8s+f/WRFftyPu9htYJ88McaCiiMxd3xNKV7YGECLtlF0Z26AtekoJc+bPQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AT6PR11MB072844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 966ba7b5-a9ac-4808-5269-08df5d351f5d
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 18:31:25.0408
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: mnzflbXLYZK+mpuNbMwiqnyYzlBo3bb9BiNu61M5thJisOY53w+Jvw3wdU46T9oCtUjP4MCZNLZ2X6C+k/0//4uBITWh5mdGjxsSGZp1sAo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB8394
X-OriginatorOrg: intel.com
X-Stat-Signature: nre7rzqyy4d9ao5hkues9gjnq3dzn3tq
X-Rspam-User:
X-Rspamd-Queue-Id: 088654001D
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797618705-489359
X-HE-Meta: U2FsdGVkX1+qLNnPd1E318XcQdWDsXZajn+l9PySWZIsPG2yX44hAV49Da8ozvHvIWLmWREIPGvlz3c0bB7JX2h4FbuIXZAMJ8IigVBWZJ9jcQqxPK/yeF6kSX7H8LvMrD/hn21hZP13uD5rT/SDlAL2/vWw5s4inOPhtKfwg+nucaeATBpcE//b55q2rfNC7bruGNF/Zf8MEO/FVf1yRAIzH28H4ixHq/H+p97nnHhC3u4C/NGyuoQpmCqKj/Kpxn/PiL3V1XhcJXJqLmq+xwhtNQiv9oBMPuBYgrYF5RlUuwA8uHVVouSEUdp9X3kF98X39EWA4cOwmwBVs2zE0v3OIOkHaHhrFUazwYJgIeDXrayCCqp96hff6ayFdtavn+LUo1xjxW3W4+O/awaeJByHDKjavu65PoXydPZh66GFHB3VA5XNeZJHL1s6T9CoDetT8iEZ4XSSkNlFjGNj1S2j5i68GMTmOeZYQFZthAz9lDZO0dd/vncTGr8lbSuy3PtZgc5m+ub0IfgN6LtPEfh8P4bf3Es8HSBfjQwTAhFcVfCpdollmzhBkuEb5oKfsMJniIOE/jKSRR/2AK40skK9yXksQ7VUUpEcJW/vNEuAM0DQM+9Be4tOxOF4M03FUCvpgLF++vCuJc5Xi5qFN+JUEbFUUZDYo4un6pEnCyslQUBhlFav3qmwK1//Boz0icw8ITKruH0rx3gitqR18ljpdLO2G5iLNpCiKHOLWfFXcnTm1UYM7nJR4qGEihu2+9O6ZAx9wZetcGExhdXg0qW2sN36ED03KFUljxLAvpr2BNPh/4C2eyw4iXuN1NakvZI7+I4LHcCCxXXJDgk3TW9LHonOKRNYIoea5Ec0nUb5mvYR5rM4/g4yrzw+pS44BZHxZmVWD6aqKyYAUCy6wkL9UBvwg64nmevSZGCBK+k4t1O6L+1L/FoHcHjtKbu4liES3din7CTAZ6HhTeQ
 5nMOWJU8
 7cZazF3IZRZLmc5ilrl1gHsKFeq4hr3gzWN9OwhhisDoAXuDr5GLn7xXXABX3RIRf09QNf5cYSwkeaUUZOe/0OrJ+g6XkLYc0IUB20Le6QgUv95OfjP2KlAWmH4E1JxoK0u1xKGLJOqzVW4kI5wNaHQCeaB5G02+r28vgs6D+APHSIn3r4mHsZvEsL/BHanD4zaBZKPuyQlvFuZ5/cbZ3H9QH31t1HfnPohv+W0tBrkoex604brE0EFt7RBYJQTSImnNxq0AFgZJSDPsWfvd0dyd/uSHUwEmRcIlOxC0uAKRwQOg56/zsep4D6LkHNAAdmZ++mAhq3/M56MVma/iDY9BBbD85nLi9Lz6uQBMlylP8DUGwpTaoewgkjxMG1HzK4K6HMuIeBEzo2aQhQ1S7yWlCk2/3mWppl1+n2j/2LQp5JKbnbjjVgBNEw2BaIZ2p/bnAuwuIWRxqRgVkIh7yNnSCfkoqn1qk0xn5lf/VzkEmmRCb6D6nnA92O/1xvoAc5sU64QHv88Lbl81eH9RsJMuFCPXyWqTwu/IO3W4Eg6ruure81K2ZMer3g0SVw3NLPHqWa3raLlQA1EjcQbVjkxMDbdTlVRsch9iSntzGOvtIoxGaj7rXSrGBW7V2xVTHifutKQzjEXj8wUU+JGHZQLc+VOFiMQfWiqrbQUFF6ahP1pKtaVjnRDclKQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCAyMDI2LTEyLTE4IGF0IDA5OjA0ICswMjAwLCBMZW9uIFJvbWFub3Zza3kgd3JvdGU6
DQo+IE9uIFdlZCwgRGVjIDE2LCAyMDI2IGF0IDA5OjU4OjQwUE0gKzAwMDAsIFN0dWFydCBTdW1t
ZXJzIHdyb3RlOg0KPiA+IFBDSV9QMlBETUFfTUFQX0JVU19BRERSIG1hcHBpbmdzIHVzZSB0aGUg
cHJvdmlkZXIncyBidXMgYWRkcmVzcw0KPiA+IGRpcmVjdGx5LA0KPiA+IHdpdGggbm8gSU9WQSBh
bGxvY2F0aW9uIG9yIGRtYV9jYXBhYmxlKCkgY2hlY2suIEEgY2xpZW50IHdpdGggYSBETUENCj4g
PiBtYXNrDQo+ID4gbmFycm93ZXIgdGhhbiB0aGUgcHJvdmlkZXIncyBCQVIgYnVzIGFkZHJlc3Mg
aXMgaGFuZGVkIGFuIGFkZHJlc3MNCj4gPiBpdCBjYW5ub3QNCj4gPiByZWFjaCwgYW5kIHNpbGVu
dGx5IHRydW5jYXRlcyBpdC4NCj4gPiANCj4gPiBSZXR1cm4gRE1BX01BUFBJTkdfRVJST1IgaWYg
dGhlIGNsaWVudCBjYW4ndCBzdXBwb3J0IHRoZSBhZGRyZXNzDQo+ID4gd2lkdGgNCj4gPiByZXF1
ZXN0ZWQuDQo+ID4gDQo+ID4gU2lnbmVkLW9mZi1ieTogU3R1YXJ0IFN1bW1lcnMgPHN0dWFydC5z
dW1tZXJzQGludGVsLmNvbT4NCj4gPiAtLS0NCj4gPiDCoGJsb2NrL2Jsay1tcS1kbWEuY8KgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCB8IDE2ICsrKysrKysrKysrLS0tLS0NCj4gPiDCoGRy
aXZlcnMvZG1hLWJ1Zi9kbWEtYnVmLW1hcHBpbmcuYyB8wqAgOSArKysrKysrLS0NCj4gPiDCoGRy
aXZlcnMvaW9tbXUvZG1hLWlvbW11LmPCoMKgwqDCoMKgwqDCoMKgIHwgMTYgKysrKysrKysrKysr
Ky0tLQ0KPiA+IMKgaW5jbHVkZS9saW51eC9wY2ktcDJwZG1hLmjCoMKgwqDCoMKgwqDCoCB8IDE5
ICsrKysrKysrKysrKysrKysrLS0NCj4gPiDCoGtlcm5lbC9kbWEvZGlyZWN0LmPCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgIHzCoCA2ICsrKysrLQ0KPiA+IMKgbW0vaG1tLmPCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCB8wqAgNiArKysrKy0NCj4g
PiDCoDYgZmlsZXMgY2hhbmdlZCwgNTggaW5zZXJ0aW9ucygrKSwgMTQgZGVsZXRpb25zKC0pDQo+
IA0KPiA8Li4uPg0KPiANCj4gPiBpbmRleCA4NzNkZTIwYTIyNDcuLjk0MjY3NGQ5YzA1OCAxMDA2
NDQNCj4gPiAtLS0gYS9pbmNsdWRlL2xpbnV4L3BjaS1wMnBkbWEuaA0KPiA+ICsrKyBiL2luY2x1
ZGUvbGludXgvcGNpLXAycGRtYS5oDQo+ID4gQEAgLTIwMiwxNCArMjAyLDI5IEBAIHBjaV9wMnBk
bWFfc3RhdGUoc3RydWN0IHBjaV9wMnBkbWFfbWFwX3N0YXRlDQo+ID4gKnN0YXRlLCBzdHJ1Y3Qg
ZGV2aWNlICpkZXYsDQo+ID4gwqAgKiBwY2lfcDJwZG1hX2J1c19hZGRyX21hcCAtIFRyYW5zbGF0
ZSBhIHBoeXNpY2FsIGFkZHJlc3MgdG8gYSBidXMNCj4gPiBhZGRyZXNzDQo+ID4gwqAgKsKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIGZvciBhIFBDSV9Q
MlBETUFfTUFQX0JVU19BRERSDQo+ID4gdHJhbnNmZXIuDQo+ID4gwqAgKiBAcHJvdmlkZXI6wqDC
oFAyUCBwcm92aWRlciBzdHJ1Y3R1cmUNCj4gPiArICogQGRldjrCoMKgwqDCoMKgwqDCoGNsaWVu
dCBkZXZpY2UgcGVyZm9ybWluZyB0aGUgRE1BDQo+ID4gwqAgKiBAcGFkZHI6wqDCoMKgwqDCoHBo
eXNpY2FsIGFkZHJlc3MgdG8gbWFwDQo+ID4gKyAqIEBzaXplOsKgwqDCoMKgwqDCoGxlbmd0aCBv
ZiB0aGUgcmFuZ2UNCj4gPiDCoCAqDQo+ID4gwqAgKiBNYXAgYSBwaHlzaWNhbGx5IGNvbnRpZ3Vv
dXMgUENJX1AyUERNQV9NQVBfQlVTX0FERFIgdHJhbnNmZXIuDQo+ID4gKyAqDQo+ID4gKyAqIFN1
Y2ggYSB0cmFuc2ZlciBieXBhc3NlcyBJT1ZBIGFsbG9jYXRpb24gYW5kIERNQSBhZGRyZXNzDQo+
ID4gdHJhbnNsYXRpb24sIHNvDQo+ID4gKyAqIG5vdGhpbmcgZWxzZSBlbnN1cmVzIHRoYXQgdGhl
IHByb3ZpZGVyJ3MgYnVzIGFkZHJlc3MgZml0cw0KPiA+IHdpdGhpbiB0aGUNCj4gPiArICogY2xp
ZW50J3MgRE1BIG1hc2suDQo+ID4gKyAqDQo+ID4gKyAqIFJldHVybjogdGhlIGJ1cyBhZGRyZXNz
LCBvciAlRE1BX01BUFBJTkdfRVJST1IgaWYgQGRldiBjYW5ub3QNCj4gPiByZWFjaCBpdC4NCj4g
PiDCoCAqLw0KPiA+IMKgc3RhdGljIGlubGluZSBkbWFfYWRkcl90DQo+ID4gLXBjaV9wMnBkbWFf
YnVzX2FkZHJfbWFwKHN0cnVjdCBwMnBkbWFfcHJvdmlkZXIgKnByb3ZpZGVyLA0KPiA+IHBoeXNf
YWRkcl90IHBhZGRyKQ0KPiA+ICtwY2lfcDJwZG1hX2J1c19hZGRyX21hcChzdHJ1Y3QgcDJwZG1h
X3Byb3ZpZGVyICpwcm92aWRlciwgc3RydWN0DQo+ID4gZGV2aWNlICpkZXYsDQo+ID4gK8KgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqBwaHlzX2FkZHJfdCBwYWRk
ciwgc2l6ZV90IHNpemUpDQo+ID4gwqB7DQo+ID4gLcKgwqDCoMKgwqDCoMKgcmV0dXJuIHBhZGRy
ICsgcHJvdmlkZXItPmJ1c19vZmZzZXQ7DQo+ID4gK8KgwqDCoMKgwqDCoMKgZG1hX2FkZHJfdCBh
ZGRyID0gcGFkZHIgKyBwcm92aWRlci0+YnVzX29mZnNldDsNCj4gPiArDQo+ID4gK8KgwqDCoMKg
wqDCoMKgaWYgKGFkZHIgKyBzaXplIC0gMSA+IG1pbl9ub3RfemVybyhkbWFfZ2V0X21hc2soZGV2
KSwNCj4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBkZXYtPmJ1c19kbWFfbGltaXQpKQ0K
PiA+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqByZXR1cm4gRE1BX01BUFBJTkdfRVJS
T1I7DQo+IA0KPiBMaWtlIGV2ZXJ5b25lIGVsc2UsIEkgYWdyZWUgd2l0aCB0aGUgaWRlYS4gSG93
ZXZlciwgSSBoYXZlIGEgZmVlbGluZw0KPiB0aGF0DQo+IHRoaXMgY2hlY2sgaXMgaW4gdGhlIHdy
b25nIHBsYWNlLiBJdCB3b3VsZCBiZSBuaWNlciB0byBlbnN1cmUgdGhhdA0KPiB0aGUgc3VwcGxp
ZWQNCj4gcGFkZHIgaXMgdmFsaWQvcmVhY2hhYmxlIGZyb20gdGhlIHN0YXJ0Lg0KPiANCj4gVGhp
cyBpcyBlc3BlY2lhbGx5IHByb2JsZW1hdGljIGJlY2F1c2UgcGNpX3AycGRtYV9idXNfYWRkcl9t
YXAoKSBpcw0KPiB1c3VhbGx5DQo+IGNhbGxlZCBpbiBhIGxvb3AgYW5kIG1heSBmYWlsIG9uIHRo
ZSBmaW5hbCBpdGVyYXRpb25zLCBsZWF2aW5nIG5vDQo+IG9wcG9ydHVuaXR5DQo+IHRvIGZhbGwg
YmFjayB0byB0aGUgQ1BVIHBhdGguDQoNClllYWggSSBkaWQgb3JpZ2luYWxseSBoYXZlIHRoaXMg
aW4gdGhlIGNhbGxlciBsYXllciwgYnV0IHRoZSBjb2RlIGlzIGENCmxpdHRsZSBoZWF2aWVyICht
b3JlIHN1YnN5c3RlbXMgaW1wYWN0ZWQpIGFuZCBJIHdhcyB0cnlpbmcgdG8ga2VlcCB0aGlzDQpj
b25jaXNlIHNvIHdlIGF0IGxlYXN0IGhhZCBhIGNvbmNlbnN1cyBvbiB0aGUgcHJvYmxlbSBzdGF0
ZW1lbnQgaGVyZS4NCg0KSWYgeW91J2QgcmF0aGVyIEkgZXhwYW5kIHRoYXQgYmFjayB0byB0aGUg
Y2FsbGVyLCBJIGNhbiBkbyB0aGF0IGluIHRoZQ0KbmV4dCByZXYuDQoNClRoYW5rcywNClN0dWFy
dA0KDQo+IA0KPiBUaGFua3MNCj4gDQo+ID4gKw0KPiA+ICvCoMKgwqDCoMKgwqDCoHJldHVybiBh
ZGRyOw0KPiA+IMKgfQ0KPiANCj4gVGhhbmtzDQoNCg==

