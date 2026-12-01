Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8BF24606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 11:39:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YcAdhbQP
Received: by kanga.kvack.org (Postfix)
	id 46FE76B00EF; Tue,  1 Dec 2026 06:39:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4207F6B05B1; Tue,  1 Dec 2026 06:39:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2E7446B05B2; Tue,  1 Dec 2026 06:39:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id EE52D6B00EF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:39:40 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7D3CE1A0D11
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:39:40 +0000 (UTC)
X-FDA: 85495219320.02.05D2A1D
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	by imf04.hostedemail.com (Postfix) with ESMTP id A591E40005
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:39:35 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=YcAdhbQP;
	spf=pass (imf04.hostedemail.com: domain of nitin.r.gote@intel.com designates 198.175.65.10 as permitted sender) smtp.mailfrom=nitin.r.gote@intel.com;
	dmarc=pass (policy=none) header.from=intel.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796125177;
	b=dR1N2IkejG49R1m9UigIPBEjtHhbcThGWAT8lj/QndeKdPWOf2jG6nmKUB5Sq4pDs/Gc5U
	PygvZq91v2/9AAN7UWHYKw6RtycpyI3fPpBzRxDQRvtBcKcJcaPdb2eNrJUqdp/MYj9KV1
	Ps9davKO2MYuiPbLbxWx3Z4E4I9Mdbk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796125177;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cP8I4576GrtTCTnEHlF0hwVbsDQkRhRPGJ4t9bwFLFo=;
	b=CaD4Khe2qAp3t7L4zanmRf8a9Mfp3cWOogB0KfWVC/vZOJrV7SBIRS9WNJt24SEIjA96f9
	yfyx1jWKMFZwGrkdD1vMYvO6FuHW8D67KSY6/2mFioKH9t8Wh3bhyh9FWEvNr3xIu5BuX4
	v4dzD1yXmtvp0qJO21HhBTNQTMQaogg=
ARC-Authentication-Results: i=2;
	imf04.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=YcAdhbQP;
	spf=pass (imf04.hostedemail.com: domain of nitin.r.gote@intel.com designates 198.175.65.10 as permitted sender) smtp.mailfrom=nitin.r.gote@intel.com;
	dmarc=pass (policy=none) header.from=intel.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796125176; x=1827661176;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=cP8I4576GrtTCTnEHlF0hwVbsDQkRhRPGJ4t9bwFLFo=;
  b=YcAdhbQPR2Ln/NyGrssG4a/n0mAEz6Y/N8ykPkd6eZAy0+lfX7A1jvBC
   zVI50VViTanNYqjdXyvbqvnf53vGpRn4d7nQHc8GGnN7YK30GEFAJmOUN
   mnXIJePWTE7TrSigpoFhbFb8LBrok4IifviJakRcVtYO3dX+DA421X5vr
   sybOEK07FTaxaN5QEz2q9IUni6Gq+BrA4+Rja0Co6iJMERR27TWORqe1b
   fG/bZriv5ckKfRwaw2rihU1/stmG60JI4Ytf+Pfw/rvDSg3LBJHMPZuLR
   nkVmc4y4ZHFuMbQN6u6UH/ek6NXXnV0s9SK56JrqxKwjQH4a0E633xM99
   A==;
X-CSE-ConnectionGUID: qEwZNblwRLG7SNjKH4kegA==
X-CSE-MsgGUID: wobFkAhtQl6hfhJ2gvExVg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4935289"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4935289"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 03:39:24 -0800
X-CSE-ConnectionGUID: OGBcEAqlRCK7uNeLuTzaQA==
X-CSE-MsgGUID: aLpYrxGqTjmAyIhVUvGngQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13705812"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 03:39:23 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 03:39:22 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 03:39:22 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.30) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 03:39:22 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H0RR0/nZOUrT+CaUX8F8u0SD1gh1ZK+2m6GQvlDmXbdZUl2xXtfNVnVF2nOV4ungOokOe8L/wYsj2hsZFY7UKyNo7v8dGgdX5une207J8+YMXg3f2xxxomAkN3fNc65eSwAxUHmTDX/ca2JQ2ZzU1FFhGq6hNvw+wleniPQz+zdVPrxACnAxfLj66fqPygbOCbOgdUa8ONgKiWn2LVtVW3BrFHAoMLenBdPc+tVqU1BMzZ7IeI75ngoB0Bh15++KUKhrxrLFrun6+h6k82WSgrUeT0R1O0UTRfGUnEMxFXKg0yJ0hYKx7jgP/dJbWWATmy19BuREvYoeu+VCrJya9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cP8I4576GrtTCTnEHlF0hwVbsDQkRhRPGJ4t9bwFLFo=;
 b=hQpFS4jZkmidJruD78XCFcUrEA2SC9hcOzFBojJmN8sXWD7afqqBgr+pW6oiDT6k8Dx0qajm5O2sa7DZXov4tOBmTvyDWoL5aCDis6ZjUqL99GADwLoi6nwSZjA6Q1QSi10R3gi8lVH7IuEiqTtmh4kkUoZ9dVuXPqblfgbL1Xq+UKaU324x8s2WzoJVNuAX9P028YTgo5WWDu4CF3XWi3ZvkOL94esevhI9tUV9tFJEC58asr3gnWfrSmFNiGBVeNb/34xVPIpXOqnN+w/dYau1EJLaxkVQV3l0HRfsFTBVc0+YuJjGvkIf/uyFcBZ9wSrKazyxfm92LiD1ImFSsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from EA3PR11MB406321.namprd11.prod.outlook.com
 (2603:10b6:303:309::12) by DM4PR11MB6288.namprd11.prod.outlook.com
 (2603:10b6:8:a5::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 11:39:16 +0000
Received: from EA3PR11MB406321.namprd11.prod.outlook.com
 ([fe80::d9e7:fbcf:fce2:83c3]) by EA3PR11MB406321.namprd11.prod.outlook.com
 ([fe80::d9e7:fbcf:fce2:83c3%6]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 11:39:16 +0000
From: "Gote, Nitin R" <nitin.r.gote@intel.com>
To: Stanislav Kinsburskii <skinsburskii@gmail.com>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, "Brost, Matthew" <matthew.brost@intel.com>,
	Thomas Hellstrom <thomas.hellstrom@linux.intel.com>, "linux-mm@kvack.org"
	<linux-mm@kvack.org>, "dri-devel@lists.freedesktop.org"
	<dri-devel@lists.freedesktop.org>
Subject: RE: [PATCH] mm/hmm: fix premature -EBUSY in
 hmm_range_fault_unlocked_timeout()
Thread-Topic: [PATCH] mm/hmm: fix premature -EBUSY in
 hmm_range_fault_unlocked_timeout()
Thread-Index: AQHdgNILwn5nbDLBTkaOXTEQe0K04bdGyKcAgAFE9dA=
Date: Tue, 1 Dec 2026 11:39:16 +0000
Message-ID: <EA3PR11MB4063218A6B645D1611CFBE6C4FD04D2@EA3PR11MB406321.namprd11.prod.outlook.com>
References: <20261130143148.2164561-2-nitin.r.gote@intel.com>
 <aw2frJnb8cQe4h3p@skinsburskii>
In-Reply-To: <aw2frJnb8cQe4h3p@skinsburskii>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: EA3PR11MB406321:EE_|DM4PR11MB6288:EE_
x-ms-office365-filtering-correlation-id: cec260b9-6eae-4292-e275-08df4f9fbae8
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|4143699003|261009223027099003|22082099003|18002099003|10067099003|56012099006|5023799004|261028144727099003|11063799006|261102123227099003|261022105027099003|261026140227099003|261021123027099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info: dI0MMEfTE+VK8VCLoHU7Iv1k2NTig1z3G7loUCx1W1mQszAZ+c5aaFVGf50fEjjgJUg4rPrVh3LWRWeFIQUNMQEyuKXyd0woZ/IsZHjanxVqAGohtrAuJ1V0qnRRHyhBSk0+bYe4aRHq0bCNRgcZpijbNOx7ApakLFzhAhtWwAV2ieIPt4xkAMBqCeVt3Gg6CAr4Rj7tFBeOGGcuMJ5roN/JMv7Jjx2C3whCAEgbTjFA1OTBByFIwdrelxJM5VJfKH0XM29lZskZagb6QrlE7k3z+Qna8pOURVQZyUl+Bn0xZw1/C+b7r0fCOnu3qqLCxkEuAqvalkq4nv0gZfLZ1hA6gfABTcRxnfofb2kp5IQNmhKDVE9D+JY8Bm3CLTQZz3fWb9H7a+ndWphOkX/OqI+DUWHKtgq+EQLRd5aH4XrUR1P1rml+TpGEZt6ihwCswtJNDn44ivZgPtsMlXR8dD2wmp67f42FQs1G4bR/6WEsXTHGiUqkW/Yo0LYeiltGqrPZ5zLJDSXp8eU/Wh3JNzXlpdPzqADxFUoVK20BvN4AYeKBzk4J1rB5yHTjWOO7fhubfepCyT70zUHQQYPx0TvNHaX4zTWIYcP4rTbrQQbJHpBl4g76NWenSZreDH4D+QqIc1ihU7XEn0iWZoG0PBtr78Ug17e2I7kqlihm8n4=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:EA3PR11MB406321.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(4143699003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(5023799004)(261028144727099003)(11063799006)(261102123227099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?JGJ8Nq4vmuIsBiXnbNJfAYnqOa95MMypF6NrXq8irsBAxLbeks6EIswFe+QD?=
 =?us-ascii?Q?2OYTXBOIFfPiDKbVwhL7N5I2v1PQmFknDrU4ATJSGwRX9UX+e4g54O7pQEpv?=
 =?us-ascii?Q?e/uewNE3U/EZ8YDKjBsKuO16/a+14avsK0eNT1fACM/vnvIRxru4f6ADEnP1?=
 =?us-ascii?Q?VoEtFEkqxPH2Mn5gvSdyl5uJmHUcZKFEQAfcCNz7Z9TqrB3tw4SF/ygOp5Jf?=
 =?us-ascii?Q?9Q9gqfvfLF746Vz63XOP3Df50067jLmoFMe+Tsjdy+CH+qsHNkd6LGgvkgHb?=
 =?us-ascii?Q?vKxzIwKNWd4qHQ/JD2tFHTRq89cxqtHBnAyJMLvjqy3UNzdcGAuKPfmF1+iZ?=
 =?us-ascii?Q?CvzYsVzTE7rH6DWnp5wSAC93/NC1GZyhJn9uUWcSMS6HZrlyWnPY526bBgcT?=
 =?us-ascii?Q?2Dz3jSPEC2z9K1bInz3oSjG6CsXSL7eOJATDlJMJ6yLkZRgK0hq5K+3OWkCI?=
 =?us-ascii?Q?eFKDrLNFK1Y8vINlTZrlPbnnOkgaB31LZuSS8mwkH1Tjr1TMxokl3qfKgLl5?=
 =?us-ascii?Q?fkQ0pcLMZS9ALPu7A9NmeeOW0iVrp2kU4GB4oe0SBg14THJhge+VCAM/Sf/r?=
 =?us-ascii?Q?jT/YcsnKvfrevkme1pBlUcFBnHUp+/sZUFqQXP/9siek48xL8tl9519DMiwf?=
 =?us-ascii?Q?62LNyTLD47OE2B00mcWlAXXAVgVupu8HTVcliaeBuT7nEEECAEos5HBFlXRC?=
 =?us-ascii?Q?O8+bFhelkHP+5yV6TcT87EFXbLGJrEnS95buYh9hJyAHetzuOJdhD1bToqhc?=
 =?us-ascii?Q?yyzE0ub6BuqLgwhh74QA0ZNc+PhVBjR8Zmbs9uBaIOCegRJxH430FXgWJvyW?=
 =?us-ascii?Q?27jiVbp4FAa5vVUQeROAC05laJrP6xbpz5QO1nx1xCSLUOkFzkEHttZtAvHY?=
 =?us-ascii?Q?SxcWEllJUaCTRjrjalTDMbN73BZNq+n0K4wkQjtBF1UzkRWwgGJGpFvEozp5?=
 =?us-ascii?Q?IeFSPE+j23mBgu2rqUauxHWc2qNzr5yzrbOdzoL8BR4fakCRCkhL1ibZS9aq?=
 =?us-ascii?Q?/YMe3cdLhVbol+I6fDxcykJArkyL3izDuU5XkmYwvPGErh2GhKuUGWyqO68D?=
 =?us-ascii?Q?Ju7Zf9Z6uPlAcuyamRoDgEbkotMlAl1magx89KYDRQA6QIBUHPoZ367p65i4?=
 =?us-ascii?Q?sHLNHZfn8CVUWMtM0AMPh54W/6AvBubKkpdDiFSGraKmDu4Zuia2DdHKqPHj?=
 =?us-ascii?Q?zs2Tu0Vqf56wn1bfeqkjdDD1Y/ewdiKG52zJOz2ndV9YPHnhxi2CaiNIlu2U?=
 =?us-ascii?Q?B/lekrZ4WfYrYgmPmWy8TyaQyx6FqyL2eBjIBXP+bPxQdMLYVQKcClBIz4nE?=
 =?us-ascii?Q?V+tK+nygMeGaRDPNyP/UUFT6iBG7MJdRFASI5gFN1nqRxkINVbhekB3LR4dc?=
 =?us-ascii?Q?YelTbh3Ue1QMhOXeA+A31VWkBpvkTyKiDK8FZJdel3Xd+nW+7XG9oYOXvHK0?=
 =?us-ascii?Q?oTZhl8Yp/UJRD0BO8LC4BUS7aPz+JYOl2kKfN7OvvqPq3UN89UuBnPGogMT1?=
 =?us-ascii?Q?BM7bVPkahanIhMdXVLZ23hbMoj+7PFsr6Txk7htjFWbi3UZ/x/9+ym1wPkpI?=
 =?us-ascii?Q?4YZbm+UpHbmbplTNv9PIvGBWGh3KotiiA+TgxJIrdTOccqnkpuJYY02W5zM5?=
 =?us-ascii?Q?/WItVts+MCqnzbbRE8TpKBr7weETW491hvmHeLN/sywMoJnFJHTKCI/ADzJ5?=
 =?us-ascii?Q?9ZeGhQ6oftPuU3PCPjxDMMymrakAu/xCLmPOHRpMltoWsMnxtAFnuuGtVjSO?=
 =?us-ascii?Q?QBgNQ6h2Ew=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: cVBk6+g5kGCbQAlLv9yQ8mYk0/rSgv6aDi8xi3ihsQIjZcfyO+b1vubLl2pSZJn32GJUjqySnaIuFktY0mO0gMVRuhA+Ohc7MPjbyjXg3zsJB7YVbTGwJ/MVFwYrh87RX6TZzyb4whYtp7PU6SvUw/PZZvlDOmuiuDCg+QOM2XDMXKvj8v5tGhw9b3YAwuFETlBtqJFSGKORIKUMC7dr/yiT0pW7Qi9bDkRCH/wK+7ujj596BE1V4i5pzTaiNAWqOD/V4tBNtOMPlqPO9JKjaQdg4NoGDNziluJTgXuU4c8fhCzaUQHgH94JZ1NoQUNObZaoaK+kX7h82Gh7k3jUpQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: EA3PR11MB406321.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cec260b9-6eae-4292-e275-08df4f9fbae8
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 11:39:16.3397
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: e5VWcB9ElCVi0WZDLChcUNCqwxqFA6NT10/fQOfN+urymoivaPgUXyGvAVpDczKySPaKeiyNteswS0lOz7Zlxg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB6288
X-OriginatorOrg: intel.com
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: A591E40005
X-Rspam-User:
X-Stat-Signature: d3t9g8u66kt3fp5jwcfts8rseikuitsz
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796125175-437194
X-HE-Meta: U2FsdGVkX19DGX/TcCU3Uh/6pq8afbJv8VQ9bKpRGuoRAUrQBUW7xn/eMvseTg8m6wsy0tfsdda8ml8VFxjAJjeIbL4V60zZttQidcjbW1qsdLBACy6HQOJkYXgYfihKpMNGbBHPppzcHhPqahTs/wwJm/pIqUXKlKlIVrSkH3V85SvfXeruINA5YCApIrvS3YCtvy9z7beAPMtsNavVFd04mIIM+LHWaEqmIaM+2kOZyhesqfK842XdqMwLtt6p5DIscMlWBqII/6t02kqpTd/nbQ+FRARjjrvSyx0fIYBOg8hTDx9g9k41yxZ9Oku1Ws5e3LchE/j8/aFBbduKeJpzsjrRlyz00gT78a+V2jC9EdpM+E2xR6emcyaOrq6+4gGrP7pMe+7STHVVMjTyfQlXfceOJXw+p+0k58EUzisdfWHAEjef4a00Br5vRgQ4ybJvefSU1mnizgICl9rPT5bbYqFttDLynkl9P0ueWiTl7XexkG8NkmvvHyh3bA8e4rLc96prY85VAIlLYw55yanacsgJ3M33xSf3nj883ELGGpTys9CA6MC4gFm2Hlu8hV8ggbTWWu2RTZmUhfo5Kgjt/XmWcOhfE5Xyf+WM/o3TTwDL+NRy+S4PQMUMPLvHGdYC0QFo7fPd4zczIOh353UqksoUUYUIMqQgRdPJTpnN08VhHcKGK3s86edAAJOYNcl/2Ddexcm5AVMl5A5d5XYFTbgJ+qCp8gyWbIfFUc70h8T/yKl5ybcMvXceS09EJaCQbvpNq1t+oPPTiBha0BBDeCH4yDDlFXovDRBBIJOFKPbqcDCVenEcbbMs934oNj1LeDP+t7StmkeN5fHGcj9AveIJVjCe5CWFYlfWmwZN4dkPv/KUYps5gjUdAtk5dCGu2xPbKAbbAbrj0dutWVmxRXztvquevgGelYjvGr9avXAavB3CJjM4m3j8ZBO/2ZhIW/wUfBATPXbzYqC
 VtzkO2HU
 2XC54t/EV2LYv9H1nGkcg5buuPYSA8g9mnq5OqOQ82eC4zAc97Vy/wW2CcGrongMe3pk9+XDu/FpJT23dUIw3avneQKYvj5/vJz/3GgbyNychAWRjqxA2K3WKl3fR6sFfBs57y+ZEizq4k90ikllOA/GmmQHihX5wgt43sm9QrPdydrvnryIKdKC0xXZZ/46Z2Ay11HqNJe5GGR8peI4jnEQiGndJYmR1mrBmitqmyqCzHHi29UybNiHe17lpm23Vpx1vvIC+36MdzB16VfnSYWKluuJ+DPs5BHidZy5e05qs71zIEP2nMHrIOGkwBPwK8SgTS7EbLk4NL0LhDlaIdiUVTnXqqVf9craORGfwTgG0ZfM1MO9TLfK+1z50adMHJMPXqsp03LKnQ28gpuPU9HUQOuhoOO5aO9N/bzhRXeieFFZ1KkyZYWMZh03DV1ndQEJXimvTWT3n7fUsc/qDQmOdLjjwgwtkSH4CdODmLji8z5MuncOIW9orBvgFILefem/Zfwm33MRXWrY6EW9ezrpfzwlCCVEMMxtJ5Joasz7+UzBOPx3L3QpaOrr9KciVkHrWqa2vYkGcEHQzEkIBeEW1xF0h8BN6HryntpfuSXlTFU9d9vqyWoTK6pxaOrrjTD+vCKNJqs/5vGEWDvShQtu8EThcIGLzYv8T1sV7+8y/iBfe9C+xth56itjrs6FbO/YBpH/eQKAIgTTiA+GVBKzK5XAhzI0ROxLRdvNxz68AMAwm2Y0ThDUjMIGEI7f0RV9dER4Hljvc2WRzbkA1rGTlwadUiRDEQ9gM4YAvVe78Algcmt97NVS60YLLkHEdbCvoctn/WM6DvMvQ0QeZdvlZZpr5yRj/+pPZI0D931JW7HzAVqMqjA639nUcYVOc9jBXXgDare6dvK8+tIR9/vmDdVJ0do+pxTZeNAhabw3uDJ/4ZrF9gyUCi8Eulw3q4e2tZr+AGAK4ckAxOO+MlBncTKha
 J0bQYE+V
 6rLWViuaPeItmDk2BLPv328vz/liKQ2iYLwEVQyJBivNaEB7Ptlxtr9zG0InYk9PMFvE+mXb0X0cGyWSTZ1/cK7RbDEX08f+c1MpxtFJr+8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Stanislav Kinsburskii <skinsburskii@gmail.com>
> Sent: Monday, November 30, 2026 9:39 PM
> To: Gote, Nitin R <nitin.r.gote@intel.com>
> Cc: intel-xe@lists.freedesktop.org; Jason Gunthorpe <jgg@ziepe.ca>; Leon
> Romanovsky <leon@kernel.org>; Andrew Morton <akpm@linux-foundation.org>;
> Brost, Matthew <matthew.brost@intel.com>; Thomas Hellstrom
> <thomas.hellstrom@linux.intel.com>; linux-mm@kvack.org; dri-
> devel@lists.freedesktop.org
> Subject: Re: [PATCH] mm/hmm: fix premature -EBUSY in
> hmm_range_fault_unlocked_timeout()
>=20
> On Mon, Nov 30, 2026 at 08:01:49PM +0530, Nitin Gote wrote:
> > hmm_range_fault_unlocked_timeout() starts its retry deadline before
> > mmu_interval_read_begin() and mmap_read_lock_killable(), and checks it
> > before calling hmm_range_fault_locked(). Both calls can sleep for a
> > long time if another thread is invalidating or holds mmap_lock for
> > write. Today, if that sleep is longer than the timeout, we return
> > -EBUSY without even trying the fault, although nothing invalidated our
> > range.
> >
> > The open-coded loops that the helper replaced only checked the
> > deadline after hmm_range_fault() had actually returned -EBUSY, so lock
> > waits never consumed the retry budget.
> >
> > This is seen with igt@xe_exec_threads@threads-hang-*userptr-invalidate*=
:
> > one thread's mmap(MAP_FIXED) holds mmap_lock for write while the xe
> > notifier waits for a hung job to time out. Another thread repinning
> > its own userptr waits behind it for more than
> > HMM_RANGE_DEFAULT_TIMEOUT, and DRM_IOCTL_XE_EXEC fails with -
> EBUSY:
> >
> >   xe/xe_ioctl-CRITICAL: Failed assertion: __xe_exec(fd, exec) =3D=3D 0
> >   xe/xe_ioctl-CRITICAL: error: -16 !=3D 0
> >
> > Keep the retry timeout, but check it only when
> > hmm_range_fault_locked() returns -EBUSY with mmap_lock still held,
> > i.e. on a real invalidation collision. This restores the behaviour
> > callers had before the conversion, and keeps the deadline reset when a =
fault
> drops mmap_lock.
> >
>=20
> Could you clarify in the commit message that time spent waiting for the n=
otifier
> or mmap_lock still counts toward the deadline, and that HMM now checks fo=
r
> expiry only after detecting an invalidation collision?
>=20
> I'd also scope the claim about restoring the old behavior to
> drm_gpusvm_get_pages(), since the old drm_gpusvm_range_evict() loop could
> time out before faulting.
>=20
> LGTM and thank you.

Thanks for the review.

Agreed on both points. I'll update the commit message to clarify the timeou=
t semantics and
narrow the "restores previous behaviour" statement to drm_gpusvm_get_pages(=
).
I'll send a v2 with the updated wording and include your Reviewed-by.

Thanks,
Nitin

>=20
> Reviewed-by: Stanislav Kinsburskii <skinsburskii@gmail.com>
>=20
> > Assisted-by: LLM
> > Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9096
> > Fixes: 121170831228 ("mm/hmm: add hmm_range_fault_unlocked_timeout()
> > for mmap lock-drop support")
> > Cc: Stanislav Kinsburskii <skinsburskii@gmail.com>
> > Cc: Jason Gunthorpe <jgg@ziepe.ca>
> > Cc: Leon Romanovsky <leon@kernel.org>
> > Cc: Andrew Morton <akpm@linux-foundation.org>
> > Cc: Matthew Brost <matthew.brost@intel.com>
> > Cc: Thomas Hellstrom <thomas.hellstrom@linux.intel.com>
> > Cc: linux-mm@kvack.org
> > Cc: dri-devel@lists.freedesktop.org
> > Signed-off-by: Nitin Gote <nitin.r.gote@intel.com>
> > ---
> >  mm/hmm.c | 12 ++++++------
> >  1 file changed, 6 insertions(+), 6 deletions(-)
> >
> > diff --git a/mm/hmm.c b/mm/hmm.c
> > index 9871d3c3cd07..e520424394af 100644
> > --- a/mm/hmm.c
> > +++ b/mm/hmm.c
> > @@ -815,15 +815,15 @@ int hmm_range_fault_unlocked_timeout(struct
> hmm_range *range,
> >  			return -EFAULT;
> >  		}
> >
> > -		if (timeout && time_after(jiffies, deadline)) {
> > -			mmap_read_unlock(mm);
> > -			return -EBUSY;
> > -		}
> > -
> >  		locked =3D true;
> >  		ret =3D hmm_range_fault_locked(range, &locked);
> > -		if (locked)
> > +		if (locked) {
> >  			mmap_read_unlock(mm);
> > +			/* Only invalidation collisions count against the timeout
> */
> > +			if (ret =3D=3D -EBUSY && timeout &&
> > +			    time_after(jiffies, deadline))
> > +				return -EBUSY;
> > +		}
> >  	} while (ret =3D=3D -EBUSY);
> >
> >  	return ret;
> > --
> > 2.50.1
> >

