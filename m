Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EFDED606A33C
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 18:06:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oLFSMyLp
Received: by kanga.kvack.org (Postfix)
	id DC91C6B05FF; Fri, 18 Dec 2026 13:06:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D9FD66B0601; Fri, 18 Dec 2026 13:06:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C1A816B0602; Fri, 18 Dec 2026 13:06:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 856376B05FF
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 13:06:09 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 0F3811407BC
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:06:09 +0000 (UTC)
X-FDA: 85557882858.27.8E51572
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	by imf12.hostedemail.com (Postfix) with ESMTP id EFCA74000F
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:06:04 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=oLFSMyLp;
	spf=pass (imf12.hostedemail.com: domain of stuart.summers@intel.com designates 198.175.65.15 as permitted sender) smtp.mailfrom=stuart.summers@intel.com;
	dmarc=pass (policy=none) header.from=intel.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797617165;
	b=n05c0fspOsw0oMf3rl33yzUHd0AXnHGYOBXtaP/c4POhU2pG2dsLIuXnmAw9bgg13IAZjv
	EoZTDqC91P5MF+V5qQNBFGkI/FlZMP3NSXLKLdWXRpDFdvWJJGfdJ1d+QxQ2Xf8K+5UYOF
	mM87SkvgspTmXuqi8IlESDPtLvd5KTs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797617165;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xPV3sPIchRZZk+jyKiwlLCNr90DsOeveUNpxHfQHMrs=;
	b=3ETBPDi2nu3iJbf0lU5o0adNKWVbkhsL/nNmzdGj20tuJNqJZMwyaPwUhQuUk4lBw1b5e9
	uHwsm++E2B0TwRoy5x20k0GIdsEnA6LFDgvyoo3XEMADua0TV+wglELPwn3Ul9BL+32CDG
	05jjaN89mIn6tbpyNxTu9F/kglTgqAE=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=oLFSMyLp;
	spf=pass (imf12.hostedemail.com: domain of stuart.summers@intel.com designates 198.175.65.15 as permitted sender) smtp.mailfrom=stuart.summers@intel.com;
	dmarc=pass (policy=none) header.from=intel.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797617166; x=1829153166;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=xPV3sPIchRZZk+jyKiwlLCNr90DsOeveUNpxHfQHMrs=;
  b=oLFSMyLpQLxOm3NRdHeyrDVskPmXDqgVviaH6D4aPTxd32WNiYjmiHiH
   +CWu/PPQA3Hsfkfk6yHn4B3aumvHFraA6++b+PqGBqKGKSzYncKoDGsD3
   aMMnnHVHzfJn9C60KTczlGP/MbKYO5pU5kW5HDb2GWGOEC23cS+4sKkee
   16mmt0AlyAib47slq2XjDxNAHhWHt0Z/nCxK21/ObcREyDcjWe0IjXjt9
   s4TWg7vvSU678pChN5mhIJZmcVtoiZW62fBoi/qov/XzoGA/RonzT1QVb
   g3Tnz7E5LZ2LVq/nGrdsaDppeqYLhvOOK21ViS/iFjbRAvca/Kp0hWb2A
   A==;
X-CSE-ConnectionGUID: 8p6Y0A5HRKSUQd8kVdP03w==
X-CSE-MsgGUID: 5J/e1NyeSvqby6BwAuF12Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6795081"
X-IronPort-AV: E=Sophos;i="6.29,113,1794902400"; 
   d="scan'208";a="6795081"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 10:06:04 -0800
X-CSE-ConnectionGUID: uFvIznQESbeOXPZfSUf4GQ==
X-CSE-MsgGUID: lRJarG6uSDiB2bVIQlnqxw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,113,1794902400"; 
   d="scan'208";a="20050890"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 10:06:03 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 10:06:03 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 10:06:03 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.13) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 10:06:02 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KFNACMLWr/pwopZmVpn5dDSkLwLJoz3//HisRbjvOokZFuA+A5MzDc0ht6h9Y4ZoNR9Bu2QjObKQAloMnoiYdkoD9cDuIYEkZGf0aurSIiDuPSN6jlizTcwjZ2DoexhMStlIUI+S/N61JCa+J96QLiyy9A3NluWB7F2RnUX09spK7sFNBMZWahVeGK4sFKG39yAHMjZIDeefnHQsIV20qxovrKtJucoEQzW4QBql32pBv9QlYBj2Y1yZ7haf0/Skwdi1X5Z6/HU4AdpthgtyLP+fvkzHOHcofqFOtxi/OgqpYBIrCmwKdbyQZdNcTtu1NgnhiuEM2pOoB7OPeT7BFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xPV3sPIchRZZk+jyKiwlLCNr90DsOeveUNpxHfQHMrs=;
 b=pfXL2ANug8qJLyJTsc38V956iR6Y/G0OUFKAwUYeAWXaesGXJ5lLamlOxj6k1L2kTpP94xV3iThFPjYPs0uuT9A5DOVJiSBZ35O7U8HHQwKJQ6fFTsvHnzTFhoSHeXewze9pkdzbwbxKIK53CNB3pEtW3kZx+zg1ZPBUpq03FGW6ZI22bthoqFpIFPmu3Ghr3mCCJ3ge6nYjJJjqExbeLjr79cHQuYNGhhQX1OIJrKWJey711zQZNpxOHQJovTxuDhQws+QqisaHgoSXcil31a9+qQAb9T5tGRM5zz4dJYoWBFTeaW9kUR7ElSsZVYSem7Otx7NXqL3cMbRsnavBiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 (2603:10b6:170:10a::16) by DSVPR11MB483333.namprd11.prod.outlook.com
 (2603:10b6:8:3e9::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 18:05:59 +0000
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b]) by AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b%3]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 18:05:59 +0000
From: "Summers, Stuart" <stuart.summers@intel.com>
To: "robin.murphy@arm.com" <robin.murphy@arm.com>, "helgaas@kernel.org"
	<helgaas@kernel.org>, "logang@deltatee.com" <logang@deltatee.com>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>, "Roper, Matthew D"
	<matthew.d.roper@intel.com>, "Brost, Matthew" <matthew.brost@intel.com>,
	"thomas.hellstrom@linux.intel.com" <thomas.hellstrom@linux.intel.com>,
	"leonro@nvidia.com" <leonro@nvidia.com>, "Tauro, Riana"
	<riana.tauro@intel.com>, "Yang, Fei" <fei.yang@intel.com>,
	"linux-mm@kvack.org" <linux-mm@kvack.org>, "m.szyprowski@samsung.com"
	<m.szyprowski@samsung.com>, "Vivi, Rodrigo" <rodrigo.vivi@intel.com>,
	"lukas@wunner.de" <lukas@wunner.de>, "linux-block@vger.kernel.org"
	<linux-block@vger.kernel.org>, "Teres Alexis, Alan Previn"
	<alan.previn.teres.alexis@intel.com>, "Vijay, Anoop C"
	<anoop.c.vijay@intel.com>, "linux-pci@vger.kernel.org"
	<linux-pci@vger.kernel.org>, "jgg@ziepe.ca" <jgg@ziepe.ca>
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Thread-Topic: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Thread-Index: AQHdjailFFarsGLNlESD9BGe72qxELdhkNKAgAAeCACAAAUFAIABZa0A
Date: Fri, 18 Dec 2026 18:05:59 +0000
Message-ID: <fe665713a5e93b55370e81f24e20138f56993df2.camel@intel.com>
References: <20261217184021.GA2764435@bhelgaas>
	 <12032760-a91e-43b9-a3b2-079a65897ea3@deltatee.com>
	 <e358830e-9d52-4caf-8d76-468a7501e05f@arm.com>
In-Reply-To: <e358830e-9d52-4caf-8d76-468a7501e05f@arm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AT6PR11MB072844:EE_|DSVPR11MB483333:EE_
x-ms-office365-filtering-correlation-id: 38650157-5a5e-4e66-7400-08df5d31922c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|22082099003|38070700021|18002099003|261022075727099003|10067099003|261021121427099003|261021135927099003|261026121527099003|261102123227099003|6133799003|11063799006|5023799004|56012099006|4143699003;
x-microsoft-antispam-message-info: IMYVLyW7uVZfFOly36QS8E3dUjw+TBZ9BWGLNArsYg89IAHVi9VUzCjo9GjcDi60TBa/hhJUjxm/lQ2bzb+UMm8P/8NXDZLxU7o4gEDeyIR69eJxa+GkJS1QJw+NAjocMFWQRa4tlNqVpIRfrViqQMz+/E0wPS3wzrw5W0oCTI36rPzoQrdJaK2swznbiTNydL+Gv8qnWV/165lFV6nHoP4WANp32pldA5BKwEFPTWeCx2Y1ToUmX/NeveyF1w+mh6wr5sjfKnt9mrYo30TcjiYKwbPm+e4XpFBC7IpGm9nbkLUU34OoQF7YCVHygi73LVH8D+WDi1yqMPJPddQvujC2jFgsL9kTD9krRf9yqGl6QhIt8DDmr1XQzmekwJr6rkmOOZU+5tjxjmSWajeEvvW72KaU+rM1KSN9mUnbzXYLZE6nn5sijMULFkM3JcGseP4/GFegECiaeRVGBceIhU98HiBVXWRuSqri9RJu1zZk6e5x/gr7QoS963C4Puh85uQofGrd58anpuPCsREdP+idfNxOaoJu7DNR1D+b2Ijy6I8ApyW1+t2xUrLydZlAqHU45sW8z/GGiauq9htdld8qX2qBeN3spO44QUqr1Cp5LA0NCErDXrU0QrdMnXNg57bW/8niWSOgrJetTtRqi/XWa8KwVr0ykABn87D/KP1z/5oxgSmGJ67qMZP+Jvqdj6JBNo+56oVAGCpIMJ6TtNJpAahZxjreBAJkbcK0IkI=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AT6PR11MB072844.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(22082099003)(38070700021)(18002099003)(261022075727099003)(10067099003)(261021121427099003)(261021135927099003)(261026121527099003)(261102123227099003)(6133799003)(11063799006)(5023799004)(56012099006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Y1FhbVAvOTR3V01PS1g5bjlJNFIwZzFYcE9sRjhPRnVrVWp2ZkdRSEZWQ3lx?=
 =?utf-8?B?aVBEYVBpM2doOGJKZnVUeUJzZ3I5aWc2MmhHcmVBSnpCdWtmQW5ibDJqeVRa?=
 =?utf-8?B?akR6MGdYQzJUUTBEdGlaNGtkb2JrQmFmN2hRZHF0MTZONEhkaGJrcG03VUEv?=
 =?utf-8?B?UjJGYTZ3YXA1aHJhRnd4NEltYlJtbGhPaThaeUJmK1NCdVMvaWpOUW83UHVJ?=
 =?utf-8?B?THNHVUVCcnNLWW5ISGk3Uk53TWdLdHNITE1JSXcybkx2WGtpd3ovSU96cVIy?=
 =?utf-8?B?K1FJNXVGRlJ0UlFkNGZEdlZTcmNJK2RyejZ1RHJIazd0ZUhrWjI0WXBZK2RU?=
 =?utf-8?B?Qkd5SHVCUVB1c2VZVGhtYzdrZzVzaXU4QllINDE0ZEhKQnp0SlJ0N3lqb2Vk?=
 =?utf-8?B?Um1pRlpRYk16YVFHNEtYbFBhOGdpWkpTc2d0VkJJcWN2Y3l6WkV4ZGhyaTli?=
 =?utf-8?B?VWRiU3psYWpOejlrR1REckZyS3h3azNFNTVHWnN0RnV6YWQxWUlXbDJOUDR4?=
 =?utf-8?B?MlZiYTFEWEhIZFRCVldHVFk4eENtcTFheXRWVy9QSWtlOUlES09nMGJocTY3?=
 =?utf-8?B?aGRucmVJa0U3M0xZQ0ZCS3VFQXBaa0d4RmhrK3d3Qm04Zk5kbkFSSXFjdmw0?=
 =?utf-8?B?dUkycWpQckZ6R1BIWW1qaE01RXgxTTNCT3ZxZThJYzRDS2dTL1ZCSDFHb3Qy?=
 =?utf-8?B?TGhxclpYMEN5SFVNQnp2VThRcTJPc0ZYYzk1SE1iL3Fjekd2ZXB4aDZQVkxi?=
 =?utf-8?B?VnBVbVR1aHFFUkIvdFp6bXhoN3NRbHk4eEExdDNFc2Q4bDMvNTdabEQxT0N6?=
 =?utf-8?B?cTI2Vm5Eb3F4Y1VFWjdmOW9FcWEyVjhzTEhtWVg1ZjNxdkNQNnJTWDE4TG9r?=
 =?utf-8?B?WGNpSFhQK1BTcURacmhvNnBBcmxDWldyb25RYnpSbXFXb0I5OU0wT051cFJi?=
 =?utf-8?B?TWRRNUZ2cEdNNFVhL1JLaW5KYzh2OTM0dVROQzltZXcxekpOeFFIUjIxY3Rj?=
 =?utf-8?B?TUI1bWw2VnZoTTRLdUlXSWN6WUt3eFV2U3JPTml1cnRzeGJIT2tWU1JXU2o5?=
 =?utf-8?B?OWxwbVZiMWlXRGJReHJWNzd3YW1BSEYvcVpvdEdHQTZKSnE4SWpyb3hBU3dO?=
 =?utf-8?B?dVlrckxUbUs4MElndFR5NGtRRmF3YjNGY2JKVHhvUktHcXFOQ0hVbmRlN3JU?=
 =?utf-8?B?TEZVZitLd0V4QjArQS8rWWdnZ2wxdEpzL2JhdmlqNEx4THp4Q0NaYTRXU29i?=
 =?utf-8?B?cEZOcWJ6bG5QU3loQlZGTFd6RTNYMEo0bUxtNExpSFduaWtPNlVVU1JwVTR5?=
 =?utf-8?B?SWN1ZjNHSWpnY1RmdFJOVVI5VG0yZmRhcXhvQUtKeE05dEE4UytzTnhjeHZn?=
 =?utf-8?B?eTg2clYvUUJJMEd2T2MvWWxrZUZJbXZnbm8xMkdwUzZtZkFLM2N1REo4VkEz?=
 =?utf-8?B?eVAyUytGblZnTkQ4ZlVTRWkrb1JJemxWWXo3OHdmNllTN09wZmhzVlRRY3JZ?=
 =?utf-8?B?YW4yeGluK3ZuU1VVL0tMb2F4TXJRS1k1MjZlUTRsWmpPRWlPQTlLTWxvMGlv?=
 =?utf-8?B?R0hlY0wzaUVYNTFVd3ExTGVNSXMxemRYRmx2OXA0MllYeUd2alltL1AzM2w0?=
 =?utf-8?B?dUovcFFrZkxTVHhUTWd0eWh3bzdYWk5UdXdWNUlLNzA4QVhhSHFHQzhUYUR5?=
 =?utf-8?B?bXVWcS9FV1Q5MFp5d3A3NXc4MVBjc2VldVUxWk1CSGI2UHMyU2ZRT0dKWTF4?=
 =?utf-8?B?WFhHVUtqRW9xbFdZQVVVempuSFR6RVJUbEsvSjB0Ym1IMmJFSE84a0svMTdC?=
 =?utf-8?B?eGorbk55cXRTc1U4YlJVTnFyTElXd2lyeEJ6VnlCWTZqQ3JHOGhnaGhseXFF?=
 =?utf-8?B?WExSMUN1akQ2ZHoyS2JLbXoxWXJNbzZrWUpQd0RodTlSQm5pWmZneWg2amtO?=
 =?utf-8?B?NFFJN0dZaDJxdE9mN0ljamxqVjZtT2ZOcWc3czhNQ3BiMCtCZTRBb0YvNFo4?=
 =?utf-8?B?RmJIRkl3S2NBSTZGUE1tTGtydEFTaVBzZmhQc201YnFLcGVoOW9NUlQyVWxN?=
 =?utf-8?B?VW9lL3FkcEFhWitJR05GR2dFd1BqRGNvRWRoczQ4YTRzQUV5U2pjc243MFpK?=
 =?utf-8?B?UVVaWElUZy9EcFREZDNvU0JseUhIU3FLa2txU2l2QldtRmo5RllnM2tjZGkr?=
 =?utf-8?B?NTNJeDJVbFFmRzlRUWhXeUcrS213ekRMV2JmNmdyaGxkV1NxV1hWeHBqSTJn?=
 =?utf-8?B?TEtodk5wWFdiUS92ZkxQNkh2d1hQRGMvc3RHZHlpUmlqNUNEYmF3VnRHS0VH?=
 =?utf-8?B?M0dKd1p1b0d6UTI3Y0tsN3hWditNR2RjV1pyQTkvZVVMbDUzb3A3ejM5c0Nv?=
 =?utf-8?Q?khDyl3RVq9pjSukM=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <1AB83B1833994B4A990BA9AD2FFD7EEE@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: UAbMivi+hrz+KOZ3Kpma86ZWfjRthx+x21g/O9E4c7+8cn6AQmKcfopOCGw/R58KZqzCGPSyZljiJAjsJo4Fz7RXEG/qOYP7m9BEhoOTbLDvX9V/IonS9ruW0Cn7PzVl4hhXP50XnPZIwRGVIrJS1Q9vAMdLzkHBY+tm1osVVzMYkF+kawgrJrfu0v6Uv71WFwzhqTzoOx+z9DxRLWh3TyaengCclxBtvSNFeUOMQDHmxWwJzIJUa7e9vKqwSYFvI7fV8HFYBgv69/wtqTfI2HEggZXYf7Gw5m0cQBNmsElLidolG0eeHsQajA/ESw3IB07VnD0Q7gm46Fo/79NoAg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AT6PR11MB072844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 38650157-5a5e-4e66-7400-08df5d31922c
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 18:05:59.6645
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: sKc5/NGsBZuTqJStpc0u8hWC+8TsZc7KtVTzE8N9cN0tbiYwSDv9oJ+4HDhUP609sOKk0Kun/2m8b/CEJVQl9eTtvGwnGyonn6yJHScMjes=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR11MB483333
X-OriginatorOrg: intel.com
X-Stat-Signature: g9o7teea9qg684i16b4zif4khk9c9k59
X-Rspam-User:
X-Rspamd-Queue-Id: EFCA74000F
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797617164-283
X-HE-Meta: U2FsdGVkX1/86JJZdUyIN4JUujCPz42NaHPd8RbAX8iYVjlyxQvLjgFcG6PSnL+MggTlxtICMf2ZUk0Xn6/9euJxjSYB2SDDqwYxL0hzboHq+ADHEaXVlGX9WcsOHVCa4diypE4+1OyVnxh6kebaGVAsaESrGr5nThi4qk8rvGfinmi2VngIPPusnpsBM5qLMwNYmjwRYfc/9kHSGhw5S6VHYh2/wVd6PLIF1seyo18+9Gakw9fD0BpXqFwy+VXn0twaaajjsc8ZU7gOIFLCcTKKM4IJsdtAGZR5ZAbJAvhld5Fb4U0jIpc469ccUyLHJ59Zl1yBLpXWOzavSSUeKmVnxcLRc7NsfatpiwjPcw+SnLPjZx3d6dncIVk4sK30CWgrLxGlrn4pAobKNaO4SsDFNt/No1iFLBXRr/Nsdhr/OKunOdtu596Y3ZzxwOfsDou5sh0X2gBNTErVH8jh2qC5t2LYOETCw+CkpSVm7QNVbKGPwJKBPEnliVI9ahs9c8o4G9TMB5PBmEZHjVEgL6TO8RuLDKCF4MpTPX4zm0aNiycCQ8LKKVGSRAJDEGDcBAGlbpVZ7H4EkRJz2yi+DF+fMY2ImxJOhh0/kw8oMO0/a7TRM0ozBCGaWOuLuRI65iqMKH556NsHk2Wu1Bj4P4GyzeMMeb4rxVesoVHPTHta+mCKR4L/055aoY34Gr2NcdgajJzRaAimRp/z5m5i/M8cGalJdEwQ0C9FvbClkc5+EogoLb8rI6hA9Pp/cUutIG4sO/yrupjLouyUuC2r6zMJ05Gn45zWainn/u+PKaWtkBPR6+1NAC7bflMhYqyM+phVvlNotQZIGeDkxNeM7WeKRfcZtYMKGrOZnqwWzKpLPZYJz97KjGtBF1wMJMtvDLvST0U0YQmSo1GWs5FTWHGx2ZUR4Ragv3ILj3+cUh3MRLTM8is99EP/4iFWtQ5X8pg1PoHbNKxX9tNDvbJ
 ElkDR1YR
 jC+51+zSYPQ1MuOCv8B1kHleIPN0YZxQ4rdSpLy3kwwEnQW6LEVPLUyV6VU7ZUHjqzIEMJCUauRBPF4h7WLuLLrci/yMBFGGe1EV3S86/kWsnwFbLz73WF0WsTalnfIvZWCNlS+UWfh/yVQosqodd+AU+IzO1RU1e2orR5LEgcli+IO/SbIl0HepOOvP/XBPGRWvLU5jtgMYcpMb2jgJfCL7OFZUKuexMlz6bFeTzIKPv863AYULDmrk0hAPxvRHyW79whn5P6CPYqQLQFNohLCK+Yj8ec8X6C7ZMmQTSvSMlACscS/4yDvIx51+O/4j/dQhMwAaKNE09COrDR/Sx3jSEe3moP+MP8JDEn+FDKE+hzX7cu3tG4k4UUin4VVHWP7Cm+p4HXKr7ycKc2G0TkyikNYTLXP2A7y3SXv/4j+nuFxOaKBhHiKP0MUcxBC1/sC8C95h+BgIeMMti3ZrJHJYaKEHZBotUkn/tFbg/Ggu1PQk+A+/j41TFNQgnaEIFXp60OO30owEJT3CmevSItbZ/rZ+5KCzc4Rv574sHma9ZvoGmFlj04uySS2EhMuUHtLGY7/jMLqv8+iRmATQMkIi0S59RaMHmmVHYV0/zLKJaViw428mgt2pqTH2iu4upJvnObszZo5DfagtvWuy0cmUwbPClGfax+oSEqsBLLD9+96RAmcuDWE4j+w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCAyMDI2LTEyLTE3IGF0IDIwOjQ1ICswMDAwLCBSb2JpbiBNdXJwaHkgd3JvdGU6Cj4g
T24gMjAyNi0xMi0xNyA4OjI3IHBtLCBMb2dhbiBHdW50aG9ycGUgd3JvdGU6Cj4gPiAKPiA+IAo+
ID4gT24gMjAyNi0xMi0xNyAxMjo0MCBwLm0uLCBCam9ybiBIZWxnYWFzIHdyb3RlOgo+ID4gPiBb
K2NjIG90aGVyIFAyUERNQSBhbmQgRE1BIG1hcHBpbmcgZm9sa3NdCj4gPiA+IAo+ID4gPiBPbiBX
ZWQsIERlYyAxNiwgMjAyNiBhdCAwOTo1ODo0MFBNICswMDAwLCBTdHVhcnQgU3VtbWVycyB3cm90
ZToKPiA+ID4gPiBQQ0lfUDJQRE1BX01BUF9CVVNfQUREUiBtYXBwaW5ncyB1c2UgdGhlIHByb3Zp
ZGVyJ3MgYnVzIGFkZHJlc3MKPiA+ID4gPiBkaXJlY3RseSwKPiA+ID4gPiB3aXRoIG5vIElPVkEg
YWxsb2NhdGlvbiBvciBkbWFfY2FwYWJsZSgpIGNoZWNrLiBBIGNsaWVudCB3aXRoIGEKPiA+ID4g
PiBETUEgbWFzawo+ID4gPiA+IG5hcnJvd2VyIHRoYW4gdGhlIHByb3ZpZGVyJ3MgQkFSIGJ1cyBh
ZGRyZXNzIGlzIGhhbmRlZCBhbgo+ID4gPiA+IGFkZHJlc3MgaXQgY2Fubm90Cj4gPiA+ID4gcmVh
Y2gsIGFuZCBzaWxlbnRseSB0cnVuY2F0ZXMgaXQuCj4gPiA+ID4gCj4gPiA+ID4gUmV0dXJuIERN
QV9NQVBQSU5HX0VSUk9SIGlmIHRoZSBjbGllbnQgY2FuJ3Qgc3VwcG9ydCB0aGUKPiA+ID4gPiBh
ZGRyZXNzIHdpZHRoCj4gPiA+ID4gcmVxdWVzdGVkLgo+ID4gPiA+IAo+ID4gPiA+IFNpZ25lZC1v
ZmYtYnk6IFN0dWFydCBTdW1tZXJzIDxzdHVhcnQuc3VtbWVyc0BpbnRlbC5jb20+Cj4gPiAKPiA+
IEkgdGhpbmsgdGhlIGNoYW5nZXMgbWFrZSBzZW5zZSB0byBtZS4gSSBoYXZlIG9uZSBtaW5vciBu
aXQgYmVsb3c6Cj4gPiAKPiA+ID4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgY2Fz
ZSBQQ0lfUDJQRE1BX01BUF9CVVNfQUREUjogewo+ID4gPiA+ICvCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgZG1hX2FkZHJfdCBidXNfYWRkcjsKPiA+ID4gPiAr
Cj4gPiA+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqBi
dXNfYWRkciA9Cj4gPiA+ID4gcGNpX3AycGRtYV9idXNfYWRkcl9tYXAocDJwZG1hX3N0YXRlLm1l
bSwKPiA+ID4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgIGRldiwKPiA+ID4gPiBzZ19waHlzKHMpLAo+ID4gPiA+ICvCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgcy0KPiA+ID4g
PiA+bGVuZ3RoKTsKPiA+ID4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoGlmIChidXNfYWRkciA9PSBETUFfTUFQUElOR19FUlJPUikgewo+ID4gPiA+ICvC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoHJldCA9IC1FUkVNT1RFSU87Cj4gPiA+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgZ290byBvdXRfcmVzdG9yZV9zZzsK
PiA+ID4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoH0K
PiA+ID4gPiArCj4gPiAKPiA+IEknZCBwZXJzb25hbGx5IHByZWZlciBpZiBidXNfYWRkciB3YXMg
ZGVjbGFyZWQgYWJvdmUgdGhlIHN3aXRjaAo+ID4gaW5zdGVhZAo+ID4gb2YgaW5zaWRlIHRoZSBj
YXNlLiBSZWFsbHksIEkgdHJ5IHRvIGF2b2lkIGRlY2xhcmF0aW9ucyBpbnNpZGUKPiA+IGZ1bmN0
aW9ucywgdG8gaGVscCByZWR1Y2UgY29tcGxleGl0eSwgYnV0IHRoaXMgZnVuY3Rpb24gaGFzIGEg
bG90Cj4gPiBvZgo+ID4gdmFyaWFibGVzIGRlY2xhcmVkIGFsbCBvdmVyIHRoZSBwbGFjZSBhbHJl
YWR5IHNvIG1heWJlIG90aGVycwo+ID4gZGlzYWdyZWUKPiA+IHdpdGggbWUgb24gdGhhdC4gU3Rp
bGwsIG5vdCBhZGRpbmcgdG8gdGhlIHByb2JsZW0gaGVyZSBtYXkgYmUgd29ydGgKPiA+IGl0Lgo+
IAo+IFllYWgsIEkgZG9uJ3QgdGhpbmsgdGhlIGV4dHJhIHZhcmlhYmxlIGlzIG5lZWRlZCAtIGFz
IGxvbmcgYXMgd2UgYWRkCj4gdGhlIAo+IGNoZWNrIGFmdGVyIHRoZSBzZ19kbWFfbWFya19idXNf
YWRkcmVzcygpLCB0aGVuIGl0J3MgZmluZSBpZiBzLQo+ID5hZGRyZXNzIAo+ID09IERNQV9NQVBQ
SU5HX0VSUk9SLCBzaW5jZSB0aGUgZXJyb3IgcGF0aCB3aWxsIGRvIG5vdGhpbmcgd2l0aCBhCj4g
ImJ1cyAKPiBhZGRyZXNzIiBvdGhlciB0aGFuIG92ZXJ3cml0ZSBpdCB3aXRoIERNQV9NQVBQSU5H
X0VSUk9SIGFueXdheS4KClRoYW5rcyBmb3IgdGhlIGxvb2sgaGVyZSEgWWVzIEknbSBoYXBweSB0
byByZXdvcmsgdGhpcyB0byBnZXQgcmlkIG9mCnRoYXQgbG9jYWwgYWxsb2NhdGlvbi4gSSdsbCBh
ZGQgdGhhdCB0byB0aGUgbmV4dCByZXYuCgpUaGFua3MsClN0dWFydAoKPiAKPiBUaGFua3MsCj4g
Um9iaW4uCgo=

