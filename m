Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D41C6606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 23:42:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CvX/hIdR
Received: by kanga.kvack.org (Postfix)
	id 9B7D26B0649; Fri, 18 Dec 2026 18:42:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 98EE26B064A; Fri, 18 Dec 2026 18:42:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8589A6B064B; Fri, 18 Dec 2026 18:42:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 180E46B0649
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:42:51 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 7AF5A140AAC
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 23:42:50 +0000 (UTC)
X-FDA: 85558731300.10.2708AE7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	by imf14.hostedemail.com (Postfix) with ESMTP id 81E97100013
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 23:42:41 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=temperror ("DNS error when getting key") header.d=intel.com header.s=Intel header.b="CvX/hIdR";
	dmarc=temperror reason="SPF/DKIM temp error" header.from=intel.com (policy=temperror);
	spf=temperror (imf14.hostedemail.com: error in processing during lookup of matthew.d.roper@intel.com: DNS error) smtp.mailfrom=matthew.d.roper@intel.com;
	arc=reject ("signature check failed: fail, {[1] = sig:microsoft.com:reject}")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=fail;
	t=1797637367;
	b=5jCp0yS/JeVyHF6IYmtDsq9pVlNtYeDVDEd2tQ6TqkWm6L3DCw/MJCdwLshS3DOxQqS/8E
	pQWNAYTTr8wSYJ4+qSBfS3x5TWXstZMxRfAH1GPqU/xwXoAadsgZuMjA/1lEP1npZdwHmz
	qBg12i0xscW6Bgq37wAhnlO8Gz56OG0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797637367;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NwWjVlpQy9SVN6ttkxombRyvZmvvmSkk4S0jqqQcwJg=;
	b=dB0z/RB3Ub0Qmb3WhXuDf5osUgcaTZMuWE7hQwJ0AC4UMXrDhc03TZLYLsKNxb1VPVDzvS
	HSaNk4O+AQejFb0WUaT7KDvGQWAVC1TJk/h9bmYrG1KVRtTzWF3eJdowOV0Rb3szHZhEgO
	8omqKmsFSYfUHItWjiYFVBB+xGz/Vfk=
ARC-Authentication-Results: i=2;
	imf14.hostedemail.com;
	dkim=temperror ("DNS error when getting key") header.d=intel.com header.s=Intel header.b="CvX/hIdR";
	dmarc=temperror reason="SPF/DKIM temp error" header.from=intel.com (policy=temperror);
	spf=temperror (imf14.hostedemail.com: error in processing during lookup of matthew.d.roper@intel.com: DNS error) smtp.mailfrom=matthew.d.roper@intel.com;
	arc=reject ("signature check failed: fail, {[1] = sig:microsoft.com:reject}")
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797637361; x=1829173361;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=NwWjVlpQy9SVN6ttkxombRyvZmvvmSkk4S0jqqQcwJg=;
  b=CvX/hIdRLqu916rRKUBfMzhjxDnCj1YQ3A0ED02xdYZz5ibDwXFH4L8p
   V5kwA+hLnhaZG8eOnLwxrPsAVzVfwsEvfuWkbw38gUlkiKdrh2qu4k9Zc
   uROnCkFAsNkE9FA1WaGw26PzWIuvacAc4LL2RkKZ5huexoiNVT/TjeIzR
   SGt7eWG2LhtTfe5v5wsSiAsb9ZJTgwc6k/DKmuy4Ok+Gm/YNnNf9lN28v
   7FFvUM5ZAzwMF22n15eJ2+XxRcBZxF2WSzDHpyXWlYDfRgHFD8qTgR4l2
   wYXNPitT1zw93/tubZZL9TrEtCAxRSlge0xoTltVK0tLjaOnrrTbsFvnK
   A==;
X-CSE-ConnectionGUID: LbxcS0FZTT6PalLNIfn+Fg==
X-CSE-MsgGUID: X8NcK2+wQcyK2RrHvIdDmA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6730219"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6730219"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:42:15 -0800
X-CSE-ConnectionGUID: UDCg9EprQjugcPvxhtMK5A==
X-CSE-MsgGUID: juYuZtaWR3+dS8xGhYlu4w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18231530"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:42:16 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 15:42:14 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 15:42:14 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.25) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 15:42:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y3amjZ+WLc62iGkRXal9Wa87Y/+zqPOflBItN0fXIGt0CB1OEqWi+1EYsB/uSO+KfceoWHkd9jFayzpCFVWN4s5NtjyhY9NN9P+//Zf9Dc4c3iaePtzEYjUsG4gbbz+G+TvazP5K/oAlW0BRg+0v6tNxJ/phiyAEfyG9mMqGcUK4+YkSgEsaYJrVZAGsU3X0K7RvM2r8D1/oCD1CshEyZu7+PmDNCFA6xaeXLHausmcqhC6bE5kPJnM1HlivKc0wamC0+T9uNfM3rZg8zkhZ6umJlaRjijmjarGPQQtwF+trXmkFdCXgHzT2ZsfMsdAb8Se//yWIPcThnqnbaOB3Cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TbU9jRllCxbcIWtwlbKFyjrdFRUIdaD1s5KqP+gJWq8=;
 b=oUfnzfefw0Jv4SUwp39faRJ0Zl6B7hUxJi6PH8RB8aODoqErLZbCRmrr6itPVQYtHAQooNRtx3ErFX/EIbsBimfRQlGJOI1NNNiHTxVXH2nTemXObDzIuns8otTz8Fo6C9qww3mtWPCxaXdsmy9k4eWtauI9LbHjGkZHIINOJMaOadHxrdFqUox+1Urbppu1cLEStIykp1QIEBDxHsu3Tk4zem66xOfQgt9YOGIelbGD01H8IEUhsj8txWYEIEfo53sxfLIOyJRvZKjTPWTUuZWmk21UwKxFZ+mpuqfr51LFhek22FZIuyAsXpmDPqQBcOYe7CprAZwDw7HcEq100Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS0PR11MB8182.namprd11.prod.outlook.com (2603:10b6:8:163::17)
 by LV2PR11MB121525.namprd11.prod.outlook.com (2603:10b6:408:423::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 23:42:12 +0000
Received: from DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e]) by DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e%4]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 23:42:11 +0000
Date: Fri, 18 Dec 2026 15:42:09 -0800
From: Matt Roper <matthew.d.roper@intel.com>
To: "Summers, Stuart" <stuart.summers@intel.com>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Yang,
 Fei" <fei.yang@intel.com>, "Vivi, Rodrigo" <rodrigo.vivi@intel.com>,
	"linux-mm@kvack.org" <linux-mm@kvack.org>, "Brost, Matthew"
	<matthew.brost@intel.com>, "iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"thomas.hellstrom@linux.intel.com" <thomas.hellstrom@linux.intel.com>,
	"Tauro, Riana" <riana.tauro@intel.com>, "Vijay, Anoop C"
	<anoop.c.vijay@intel.com>, "linux-pci@vger.kernel.org"
	<linux-pci@vger.kernel.org>, "Teres Alexis, Alan Previn"
	<alan.previn.teres.alexis@intel.com>, "linux-block@vger.kernel.org"
	<linux-block@vger.kernel.org>
Subject: Re: [PATCH 2/3] drm/xe: Work around media 52-bit limitation on CRI
Message-ID: <20261218234209.GB6083@mdroper-desk1>
References: <20261216215837.89235-5-stuart.summers@intel.com>
 <20261216215837.89235-7-stuart.summers@intel.com>
 <20261217180545.GJ7214@mdroper-desk1>
 <fcab2ea69d4574b4f7310c967d3a2bac75d12365.camel@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <fcab2ea69d4574b4f7310c967d3a2bac75d12365.camel@intel.com>
X-ClientProxiedBy: SJ0PR07CA0030.namprd07.prod.outlook.com
 (2603:10b6:a03:414::32) To DS0PR11MB8182.namprd11.prod.outlook.com
 (2603:10b6:8:163::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8182:EE_|LV2PR11MB121525:EE_
X-MS-Office365-Filtering-Correlation-Id: 36e7c9d6-7501-4b0e-ab2f-08df5d608942
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|18002099003|22082099003|10067099003|261021130227099003|261021133027099003|260925022911599003|260925021311599003|260925021911599003|261102123227099003|261026130827099003|261026135527099003|261028144727099003|261021121427099003|261021123027099003|261026140227099003|261022113327099003|261022075727099003|261022115727099003|261009223027099003|261021135927099003|261009221227099003|261022105027099003|261026121527099003|6133799003|20046099003|4143699003|56012099006|11063799006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info: KKH9nhZpcP6D22n2xlzBq3m/EIVTjBPmNdJZTip7rSTmlUzPrJjR8ebY3zfRkZlbfJP70rUOtgp7+Ic8/Dke3gZ+xik7KEIqv1HGiHgUeIJEdc5zjQ+I2pr05vHHXFv94Os4FmZ3M2NeqqiKZqt3I2fdZBLwp4DsDtl25s/EfDJTUre/f1mv9Ycf52eEOgxc/C5YQuBEJOzH++BeoJliE9fK6dHb+qBlnvNtOM0hcLUlAIh9QgcL81KEN9vBxfGVeF51xDxBmdJrztFH8FCCf+QLuSGECZ5tSPIsumyHuwqocP+TDjXU0BDyprHST9peoEl8uUODBPdEqHzNIHGeV1WlLCEXojDgCos2DrXkC8xbsn6jworYisLg5YzFdRFiGJPVEBsO5MeX0Q5MolZpj4pMXbvcwuABBSGxGSBNG8Qr8PWhDZ6iG84JDN8vSYFE8+qAWG4QlHea7rz+wdFYBjk6Ebve+MGXxsgy1iJ3k3mi9JvUmm1RdA5QcA+yG3L05zwYPHLSqaKkPeuQNB9d19GrREWX0X34Zid5ewbmKh2OYi6aatSMilq7QPmhYwGDplbyaegABMB0ceFhmH4W0bfbbkFeQsicfDBQ3OxK777Iufg5CXqeDqej2aiXbrwCcdvFcAJ40bT00wpb/iL5TQSf07U6uakFvAO9Q2TSoec=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR11MB8182.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261021130227099003)(261021133027099003)(260925022911599003)(260925021311599003)(260925021911599003)(261102123227099003)(261026130827099003)(261026135527099003)(261028144727099003)(261021121427099003)(261021123027099003)(261026140227099003)(261022113327099003)(261022075727099003)(261022115727099003)(261009223027099003)(261021135927099003)(261009221227099003)(261022105027099003)(261026121527099003)(6133799003)(20046099003)(4143699003)(56012099006)(11063799006)(5023799004)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?+qSpuBoOsjMx8KoqHJCnaci3pKiK7vkrkogppkRc4zIEnqtfr+wsPFMdxb?=
 =?iso-8859-1?Q?vWhZT3Zzh27WX6zfTapAUkNBTwHzjFYdXG1kP27bx2O+q59+oM/ofxZhiN?=
 =?iso-8859-1?Q?SCrAW6+zJtidizOZJTo4rsw2xfyMMGy/ymnRkSzx1EHV++SjDeuEbLgFXY?=
 =?iso-8859-1?Q?ALP4eQcimHtQmk77e6HvPIqjwhRZEp8aP5OopOBWhYkVvSBqUJJY6JqCMw?=
 =?iso-8859-1?Q?tCu4bT78KQBPXQ63H07xooYs9ggc/12WqHY2N/WkifhMJbQejR0egv1tjy?=
 =?iso-8859-1?Q?hSIgZj9XRZBCmh4DxHvEp1AyYiAtq30K/LHsVg1moUA8TJgfgWiL2+ynpb?=
 =?iso-8859-1?Q?IqXZYpH4boi5/gfUqUYRJah5HuLSY0xYCHjCXXrIQshtQI/Q/0GQQxmF/u?=
 =?iso-8859-1?Q?mymAkfyAc6dpN2u6yo6JP3ot7dcKK9X4pjM4F23G0nrQ+oDDht1UpeS64+?=
 =?iso-8859-1?Q?g6Btx8P3oMTwDupfxa0oeOKuilN/TfuTfK+Mi7upkdMDD3IQpY4+ICDj+G?=
 =?iso-8859-1?Q?t79Xv422Xb/8WjtdhPrUGr6aZ7ckKSynQIeaA3KgVqHYDe/gUCH1FeEnWU?=
 =?iso-8859-1?Q?SeROhnpL7jwR7M2FtjhCD0VTRNnrLgkrgNpGJ+5nsIVpUPeCsjfq2HUCHm?=
 =?iso-8859-1?Q?l+NN6Gsd5/SG3fFXHb0/AwePMpcwMJgzIWRV5WW0LJYdrDqVRRTCT0G0zp?=
 =?iso-8859-1?Q?Bj6qQaW1AUeqeYyIdNS5d2IeKmjndkTyuyqoUcjoqxyTcignylfuW0Ehro?=
 =?iso-8859-1?Q?fkr9+vNaN+di99SIjje/GqZTPerPUBgYVWqu3h58lRhAL3L/ELeVTPUkAp?=
 =?iso-8859-1?Q?sP6zfdngQhLoyw+kWsNY6zztPlE/y73B9c4r8d3CBg0aGRFOGMarSvakNL?=
 =?iso-8859-1?Q?1oE9oIwQ57lmN4Fz0sIbYlRGTu3ExrJqsJuNAQ+UHsea5o89aHbloNlOOP?=
 =?iso-8859-1?Q?XBHjWDtAtC/3EhKs+p4enVBOGnSW80m4si2NB9CDaAXk+ezXPqYKmjezSW?=
 =?iso-8859-1?Q?3eIXV431poyOsBmjxtqEHi7sDVejRVHKBHPH+aXdnrfW7kX6CwrEKhdlT2?=
 =?iso-8859-1?Q?pAEAwi0YeIWH7Hfr7eQc1qGT5SLJnNQCCzPo57Zvdl8BMSH4nlb7ISeS4/?=
 =?iso-8859-1?Q?8NRRdzI6hG3rYaeu2Ya8vVvoLtPPZiEMyDA2HJ+d5C1F2l7G4SwKW8MDz9?=
 =?iso-8859-1?Q?SKEsZrWBO3Mq7P3CZwTjAhj2tSf9eyV+uj4aSBg5TUalSrxOXZUAVXgfEH?=
 =?iso-8859-1?Q?BbnIKloE87W2sa0Stya/3+VoSGXe/xHwW0DuA1kdTDOAXIerAu4n8P/4Ak?=
 =?iso-8859-1?Q?VdwpVlLcYdk1PnNfh+cTiln1PrEiHRzZ6pxXRn/9+xh8KH66tp3EPBJ6qB?=
 =?iso-8859-1?Q?hoYJjtDfaDfCiQr2qUpoorO2gOh6OEmTsWOrdeiUQVo7Z3NsdjshYKQSUr?=
 =?iso-8859-1?Q?v66xlz5hhporANbcoNClIrXbFz0XKW7C79TdE6PGqEC1FuYQKXZHWKWjgv?=
 =?iso-8859-1?Q?sC2OCGpf46rwbuagiHiue3mmMBpnEtWLFB5z8HsaAkyfumfMzbG3Ht23uG?=
 =?iso-8859-1?Q?q7rxJciFAqBvHGe/TbK+o9BR6G27vgQhT3Jw8T7tqW74hT33E+0brVKZqB?=
 =?iso-8859-1?Q?hWRIX7XyHyNPgcQfbJ1g9f+wuCp27VWbaDfX4nk1em+b2tDVnHN6LWpLIx?=
 =?iso-8859-1?Q?dO/0b4Wi7RxUj2R9sJpquwuGU+KpeeUvUtYO3gId+ri+uMS8beHKCsYBAi?=
 =?iso-8859-1?Q?WoKLFy7DehYty4moLDo1t+ytDkfn7O6QDTzRlg6MNruJ+ZC35kHQuqiemz?=
 =?iso-8859-1?Q?7mqYxfOQ+1rGkoU55UP2GjAccqi265g=3D?=
X-Exchange-RoutingPolicyChecked: TqajN3UYAKEv1iKcRJMQHees5MTErYWo5G4jPtK9uoAD4tpo8WH1afDbDGlkdXLQurLOrqkOP68qMSmkCW9OeW6tks698ynFP0o4Mjc13kT9ebiLjoQp39Fv0mB3IyD+EGpnB0NN9MvK97DHyIPD9CwDzhe2qYnp2avNWphuf4xjRXeTDASQ2pzAJG86NRDMNHsOAhguYn9g2eZ/k/eCPzgLastAvhQi6lAEXeSqVuizR7kJcB6TLb/SuheE/VpCzb8UOnlGB5qJ7OYiXqDMmj/ozOneHKVdTPdkfs95nFw5ks+mie66rzgr6/lPpPSYfh8RgSFFiQ3iflki96msgg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 36e7c9d6-7501-4b0e-ab2f-08df5d608942
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8182.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 23:42:11.5417
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2c4zeHGzKk88kgeZubwRg9W3j/HCq+vN2P8Wdt3wUgWW4QB1R30wW6r4Fr/17cmQBu+YBX0M7SadiX5OdmNqr2Op1PkIuYNHG0wVt0hQBw4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB121525
X-OriginatorOrg: intel.com
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: n55w8ygp4wuqig58hctkkx67bdic4ufm
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 81E97100013
X-HE-Tag: 1797637361-884771
X-HE-Meta: U2FsdGVkX18goe6cYWcSXUpSmn/iAxtm77Mk97SPdE47DgCR9ykFDcgM44MSg+Na0gh5J6sj26uWAWEkSBs+erqsUZS3/g9rVIVKUYgOPN7N5uxmxEOjXXTK6qZGzHxXsxsBW6u3QsdXEUzum9hJW2bQxfATsCQ3lsm4dpJtvlIfR9pjVE5RfuSvqTV7/JNZeeiPhcF/DxuZsgbxSLQHlAUJTQIJ00U1rmuyuY7iwsAovWc7VG8AAWOk2AcDhoSeyRvZ29a2usAPwg334DVgElSHScFZvaX98o7zeiCJ8uiX32a9EHjt+fOLE5BgJHvCEOgruVa/u3X6A+kMq+zbyDeIM8ZyN9ElzJePcpe6UFWj4EGmJ5TXhuqIfFJY/0t3IbBvybRmvclLFrq+TPlhS4Iz6cFZaPVgNFTa9XiUa/B7H++i3UECm6mzflAvJG1j3Qg3yMKSLf1/cyLT8jHh5jgz/hfYqTXpe164Z2th/6vH+NYZlZoYLTfNAePRHIUwEmJ33vUrQkTmX9fxNfzBT5Bh+YhrLqvlpLOsXDee3sBYaSvJ5L9km9WRdatHj9XYhgTzjQHvqmlaUyoJXJCQsnPTLwXgQ4/eXx9AVF1f1W/Q1UmUDFsXBL/FQPKfp7TTMTy0+uKK1Hqy8nDwmLew7Ti6IMGVzWxuFpVI1XI4Cg7AcqgT7aA8hF85/s+4spq/T1j2HHil9e7PfeSS3RnshR8xQsWpnR/HKT6fAjqsnh+PEP6cRT2ql363ELTfEkEMRgX2nP2afaL7rSPTovnEFVL2wYtAN47A5ZcmORmGF5sRx6/qyJFmXmzrMObSsJD7SEmZTz3/16hE06Md/5ZBwSNH0xp/Nzm9O79kpbSHv8iK6dkYF/H5fG53lH302WTC5MkiP4uBwFJobuI9AOZTnYal+yqX7LrKxHhad+HB7XhY2Ziy0U8w0NPeHkeYJCR82OswNYgQ7MllFimIw3i
 egAMNBON
 p3hUpKAcCQjVnA+bVe20MzncGBF5M/RjPpMqyyNSH1kZqS/eJDcNzVkLFEbxZj1KNzo8HFj5P2SoyqHJBft+tj2Z0oqrZCcXTRZVc749iDdNgx4LAW8oNFX0tAb9VuKEnD4hngkXAekbddWEnjzahBO4JRPzaUM8vHJEokG8+1oEZVv4XD6xd5pdf2wIlIVbl56cWSm8+agV2U4xYFONMKO57dR4v2Ic9ipLlk72iASNqZYbQyYENqP49Du6C8uSI3mTVV3MfzIT7Nyp2vZLkBE91H+DeSwkl4+wy1HSHsir27lCRqUBsVDNw+/Uvr+IA1wo0TVBAarpfXGPokoaiDY/Hy0lZqnZs9H7B4lEysqSd+lQ2k2lppefr9sIRxINe3baLURR8OgnJXWEO9Ym5xbD6JpjdUoAAA9AN0UYC+1ZwQjtNjiSvsBcUQYMsSD6pMS2VhVArNyWR7vxn3ac8v3igzjMNb5AFh/eQwGy1xFNtJUcM5ESwFkK7SzW8RSlF//mrM/CJkrMlQ/g9CvVq7vOoVlRSOWMtcMx8qZtaTzw2Gp4PfkA0eKe61VRc+q4NoCODbZIYS0IiB1S/exruhrJ3mhhh0AN+6bsvK2XGGmUCZJvoT0kwpge62ofzhO3BQ/RflE4ubWNSO0o1V/s6XaAOZB3gK/HEYU6yMM7RbRv/2TXFlH7nzGndL6MTVBxKZ+rV5HCP9/OtcoZAZlpBqXMq1nHToVf1VN0QoeCklSQvn4roWJlVPOxURWnSE33AyiDi114aDD07w15LVFiLe/aCVRqN2dHdZVo3bHPuvOIkcOgoCzP6l+XU7GNPU2xyzAjOpmsmiQvrvEiWPnMHZ5lYGqcTE8rHdYv0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 09:52:02AM -0800, Summers, Stuart wrote:
> On Thu, 2026-12-17 at 10:05 -0800, Matt Roper wrote:
> > On Wed, Dec 16, 2026 at 09:58:39PM +0000, Stuart Summers wrote:
> > > CRI media only supports 46-bit GPA. With the IOMMU handing out
> > > IOVAs
> > > above 46 bits this shows up as ATS translation errors and a media
> > > GuC load failure.
> > > 
> > > The workaround for this is broken into a couple of parts:
> > > 1) Media is now disabled by default on CRI. It can be enabled by
> > >    listing it in the gt_types_allowed configfs attribute.
> > > 2) When media is enabled, implement certain workarounds to
> > >    ensure compute performance remains optimal and media accesses
> > >    do not result in the above mentioned translation errors.
> > > 
> > > The first part of the workaround means for the customers who are
> > > not interested in using media, they can retain the full 52-bit GPA
> > > range for a broader PCIe installation without worrying about any
> > > specific limitation to support the media workloads on this device.
> > > 
> > > Additionally, to ensure power is not consumed by media in this
> > > configuration, a new interface is added between the KMD and the
> > > GFSP
> > > firmware to bring media down into a low power state.
> > > 
> > > The second part of the workaround again is broken down into a few
> > > parts:
> > > 1) The whole device is restricted to 46-bit GPA.
> > > 2) Disable address translation in the media block alone to allow
> > >    faster translation for compute workloads with PCIe level address
> > >    translation enabled while ensuring host accesses beyond 46-bits
> > >    (e.g. coming from another 52-bit supporting device) are still
> > >    limited to 46-bits for the CRI media.
> > > 
> > > Media needs every device DMA address to stay within 46 bits. With
> > > the
> > > IOMMU translating device DMA that is guaranteed by the IOVA
> > > allocator
> > > honoring the clamped mask. Without it, DMA addresses are host
> > > physical
> > > addresses, so media stays enabled only when the end of the host
> > > physical address space (iomem_resource.end) fits in 46 bits. This
> > > is
> > > the CPU physical address width rather than the extent of RAM, since
> > > MMIO and hot-added memory can sit above it. Host memory encryption
> > > (SME) adds the C-bit above that width to DMA addresses, so disable
> > > media in that case too.
> > > 
> > > In order to disable address translation for media, a certain
> > > register
> > > programming which is not accessible from the host must be engaged.
> > > To
> > > facilitate this, an additional new interface is added between the
> > > KMD
> > > and the GFSP firmware to do this programming.
> > > 
> > > A VF makes its own media decision but cannot see the PF's, so it
> > > may
> > > want media the PF has not brought up. The media GuC then never
> > > replies
> > > to the VF bootstrap, so treat that as media being absent and
> > > continue
> > > without it rather than failing probe.
> > > 
> > > Wa_22023247043
> > > 
> > > Fixes: 0305271b007d ("drm/xe/cri: Drop force_probe requirement")
> > > Signed-off-by: Stuart Summers <stuart.summers@intel.com>
> > 
> > The media enable/disable stuff all looks fine to me.
> > 
> > Acked-by: Matt Roper <matthew.d.roper@intel.com>
> > 
> > I don't have enough familiarity with the memory / dma parts to give a
> > full r-b on those.
> 
> Thanks Matt! Let me know if you'd like me to bump to an R-B for the
> platform pieces of this.

Sure, feel free to promote it to 

Reviewed-by: Matt Roper <matthew.d.roper@intel.com>


Matt

> 
> -Stuart
> 
> > 
> > 
> > Matt
> > 
> > > ---
> > >  drivers/gpu/drm/xe/xe_bo.c                    |  36 +++
> > >  drivers/gpu/drm/xe/xe_configfs.c              |  59 +++-
> > >  drivers/gpu/drm/xe/xe_configfs.h              |   4 +-
> > >  drivers/gpu/drm/xe/xe_device.c                |  26 ++
> > >  drivers/gpu/drm/xe/xe_device.h                |   1 +
> > >  drivers/gpu/drm/xe/xe_device_types.h          |   2 +
> > >  drivers/gpu/drm/xe/xe_device_wa_oob.rules     |   1 +
> > >  drivers/gpu/drm/xe/xe_pci.c                   | 100 ++++++-
> > >  drivers/gpu/drm/xe/xe_pm.c                    |  17 +-
> > >  drivers/gpu/drm/xe/xe_sysctrl.c               | 251
> > > ++++++++++++++++++
> > >  drivers/gpu/drm/xe/xe_sysctrl.h               |   3 +
> > >  drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h |  35 +++
> > >  drivers/gpu/drm/xe/xe_sysctrl_types.h         |   6 +
> > >  13 files changed, 514 insertions(+), 27 deletions(-)
> > > 
> > > diff --git a/drivers/gpu/drm/xe/xe_bo.c
> > > b/drivers/gpu/drm/xe/xe_bo.c
> > > index c89b39b503fe..3d3070d3bfed 100644
> > > --- a/drivers/gpu/drm/xe/xe_bo.c
> > > +++ b/drivers/gpu/drm/xe/xe_bo.c
> > > @@ -20,6 +20,7 @@
> > >  #include <drm/ttm/ttm_tt.h>
> > >  #include <uapi/drm/xe_drm.h>
> > >  
> > > +#include <generated/xe_device_wa_oob.h>
> > >  #include <kunit/static_stub.h>
> > >  
> > >  #include <trace/events/gpu_mem.h>
> > > @@ -43,6 +44,7 @@
> > >  #include "xe_ttm_stolen_mgr.h"
> > >  #include "xe_vm.h"
> > >  #include "xe_vram_types.h"
> > > +#include "xe_wa.h"
> > >  #include "xe_wedge.h"
> > >  
> > >  const char *const xe_mem_type_to_name[TTM_NUM_MEM_TYPES]  = {
> > > @@ -846,6 +848,29 @@ static int xe_bo_trigger_rebind(struct
> > > xe_device *xe, struct xe_bo *bo,
> > >         return ret;
> > >  }
> > >  
> > > +static int xe_bo_dmabuf_check_sg(struct xe_device *xe, struct
> > > sg_table *sg)
> > > +{
> > > +       u64 limit = DMA_BIT_MASK(xe->info.dma_mask_size);
> > > +       struct scatterlist *s;
> > > +       unsigned int i;
> > > +
> > > +       if (!XE_DEVICE_WA(xe, 22023247043) ||
> > > !xe_device_media_allowed(xe))
> > > +               return 0;
> > > +
> > > +       for_each_sgtable_dma_sg(sg, s, i) {
> > > +               dma_addr_t addr = sg_dma_address(s);
> > > +
> > > +               if (addr + sg_dma_len(s) - 1 > limit) {
> > > +                       drm_dbg(&xe->drm,
> > > +                               "dma-buf address %pad exceeds the
> > > %u-bit device DMA mask\n",
> > > +                               &addr, xe->info.dma_mask_size);
> > > +                       return -EREMOTEIO;
> > > +               }
> > > +       }
> > > +
> > > +       return 0;
> > > +}
> > > +
> > >  /*
> > >   * The dma-buf map_attachment() / unmap_attachment() is hooked up
> > > here.
> > >   * Note that unmapping the attachment is deferred to the next
> > > @@ -864,6 +889,7 @@ static int xe_bo_move_dmabuf(struct
> > > ttm_buffer_object *ttm_bo,
> > >         struct xe_device *xe = ttm_to_xe_device(ttm_bo->bdev);
> > >         bool device_unplugged = drm_dev_is_unplugged(&xe->drm);
> > >         struct sg_table *sg;
> > > +       int ret;
> > >  
> > >         xe_assert(xe, attach);
> > >         xe_assert(xe, ttm_bo->ttm);
> > > @@ -888,6 +914,16 @@ static int xe_bo_move_dmabuf(struct
> > > ttm_buffer_object *ttm_bo,
> > >         if (IS_ERR(sg))
> > >                 return PTR_ERR(sg);
> > >  
> > > +       /*
> > > +        * Wa_22023247043: Make sure the incoming DMA addresses are
> > > within
> > > +        * the target device supported width.
> > > +        */
> > > +       ret = xe_bo_dmabuf_check_sg(xe, sg);
> > > +       if (ret) {
> > > +               dma_buf_unmap_sgt(attach, sg, DMA_BIDIRECTIONAL);
> > > +               return ret;
> > > +       }
> > > +
> > >         ttm_bo->sg = sg;
> > >         xe_tt->sg = sg;
> > >  
> > > diff --git a/drivers/gpu/drm/xe/xe_configfs.c
> > > b/drivers/gpu/drm/xe/xe_configfs.c
> > > index 3a05e1cd9dda..1f51c3d86cee 100644
> > > --- a/drivers/gpu/drm/xe/xe_configfs.c
> > > +++ b/drivers/gpu/drm/xe/xe_configfs.c
> > > @@ -222,10 +222,14 @@
> > >   *
> > >   * This attribute can only be set before binding to the device.
> > >   *
> > > + * The media GT is excluded by default on Crescent Island due to
> > > + * Wa_22023247043, so it must be listed here explicitly to be
> > > used.  All GT
> > > + * types are allowed by default on other platforms.
> > > + *
> > >   * Examples:
> > >   *
> > >   * Allow both primary and media GTs to be initialized and used. 
> > > This matches
> > > - * the driver's default behavior::
> > > + * the driver's default behavior on most platforms::
> > >   *
> > >   *     # echo 'primary,media' >
> > > /sys/kernel/config/xe/0000:03:00.0/gt_types_allowed
> > >   *
> > > @@ -323,9 +327,26 @@ static const struct xe_config_device
> > > device_defaults = {
> > >         },
> > >  };
> > >  
> > > -static void set_device_defaults(struct xe_config_device *config)
> > > +/*
> > > + * Media cannot reach the full device address range on Crescent
> > > Island, so it
> > > + * is left out unless explicitly requested.
> > > + */
> > > +static u64 gt_types_default(const struct xe_device_desc *desc)
> > > +{
> > > +       u64 gt_types_allowed = device_defaults.gt_types_allowed;
> > > +
> > > +       /* Wa_22023247043 */
> > > +       if (desc->platform == XE_CRESCENTISLAND)
> > > +               return gt_types_allowed &
> > > ~BIT_ULL(XE_GT_TYPE_MEDIA);
> > > +
> > > +       return gt_types_allowed;
> > > +}
> > > +
> > > +static void set_device_defaults(struct xe_config_device *config,
> > > +                               const struct xe_device_desc *desc)
> > >  {
> > >         *config = device_defaults;
> > > +       config->gt_types_allowed = gt_types_default(desc);
> > >  #ifdef CONFIG_PCI_IOV
> > >         config->sriov.max_vfs = xe_modparam.max_vfs;
> > >  #endif
> > > @@ -849,13 +870,13 @@ static ssize_t engines_allowed_store(struct
> > > config_item *item, const char *page,
> > >         return len;
> > >  }
> > >  
> > > -static u64 get_gt_types_allowed(struct pci_dev *pdev)
> > > +static u64 get_gt_types_allowed(struct pci_dev *pdev, u64
> > > default_mask)
> > >  {
> > >         struct xe_config_group_device *dev =
> > > find_xe_config_group_device(pdev);
> > >         u64 mask;
> > >  
> > >         if (!dev)
> > > -               return device_defaults.gt_types_allowed;
> > > +               return default_mask;
> > >  
> > >         scoped_guard(mutex, &dev->lock)
> > >                 mask = dev->config.gt_types_allowed;
> > > @@ -873,19 +894,26 @@ static u64 get_gt_types_allowed(struct
> > > pci_dev *pdev)
> > >   */
> > >  bool xe_configfs_primary_gt_allowed(struct pci_dev *pdev)
> > >  {
> > > -       return get_gt_types_allowed(pdev) &
> > > BIT_ULL(XE_GT_TYPE_MAIN);
> > > +       return get_gt_types_allowed(pdev,
> > > device_defaults.gt_types_allowed) &
> > > +               BIT_ULL(XE_GT_TYPE_MAIN);
> > >  }
> > >  
> > >  /**
> > >   * xe_configfs_media_gt_allowed - determine whether media GTs are
> > > supported
> > >   * @pdev: pci device
> > > + * @desc: device descriptor the driver probed @pdev with
> > > + *
> > > + * Without a configfs group for @pdev the platform default from
> > > @desc is used,
> > > + * which excludes media on Crescent Island.
> > >   *
> > >   * Return: True if the media GTs are enabled, false if they have
> > > been disabled
> > > - *     via configfs.
> > > + *     via configfs or by the platform default.
> > >   */
> > > -bool xe_configfs_media_gt_allowed(struct pci_dev *pdev)
> > > +bool xe_configfs_media_gt_allowed(struct pci_dev *pdev,
> > > +                                 const struct xe_device_desc
> > > *desc)
> > >  {
> > > -       return get_gt_types_allowed(pdev) &
> > > BIT_ULL(XE_GT_TYPE_MEDIA);
> > > +       return get_gt_types_allowed(pdev, gt_types_default(desc)) &
> > > +               BIT_ULL(XE_GT_TYPE_MEDIA);
> > >  }
> > >  
> > >  static ssize_t gt_types_allowed_show(struct config_item *item,
> > > char *page)
> > > @@ -1525,7 +1553,7 @@ static struct config_group
> > > *xe_config_make_device_group(struct config_group *gro
> > >         dev->desc = match;
> > >         dev->mode = match->has_sriov ? mode : XE_SRIOV_MODE_NONE;
> > >  
> > > -       set_device_defaults(&dev->config);
> > > +       set_device_defaults(&dev->config, dev->desc);
> > >  
> > >         config_group_init_type_name(&dev->group, name,
> > > &xe_config_device_type);
> > >         if (dev->mode != XE_SRIOV_MODE_NONE) {
> > > @@ -1575,10 +1603,11 @@ static struct xe_config_group_device
> > > *find_xe_config_group_device(struct pci_dev
> > >  }
> > >  
> > >  static void dump_custom_dev_config(struct pci_dev *pdev,
> > > -                                  struct xe_config_group_device
> > > *dev)
> > > +                                  struct xe_config_group_device
> > > *dev,
> > > +                                  const struct xe_config_device
> > > *defaults)
> > >  {
> > >  #define PRI_CUSTOM_ATTR(fmt_, attr_) do { \
> > > -               if (dev->config.attr_ != device_defaults.attr_) \
> > > +               if (dev->config.attr_ != defaults->attr_) \
> > >                         pci_info(pdev, "configfs: "
> > > __stringify(attr_) " = " fmt_ "\n", \
> > >                                  dev->config.attr_); \
> > >         } while (0)
> > > @@ -1607,14 +1636,18 @@ static void dump_custom_dev_config(struct
> > > pci_dev *pdev,
> > >  void xe_configfs_check_device(struct pci_dev *pdev)
> > >  {
> > >         struct xe_config_group_device *dev =
> > > find_xe_config_group_device(pdev);
> > > +       struct xe_config_device defaults;
> > >  
> > >         if (!dev)
> > >                 return;
> > >  
> > > +       memcpy(&defaults, &device_defaults, sizeof(defaults));
> > > +       defaults.gt_types_allowed = gt_types_default(dev->desc);
> > > +
> > >         /* memcmp here is safe as both are zero-initialized */
> > > -       if (memcmp(&dev->config, &device_defaults, sizeof(dev-
> > > >config))) {
> > > +       if (memcmp(&dev->config, &defaults, sizeof(dev->config))) {
> > >                 pci_info(pdev, "Found custom settings in
> > > configfs\n");
> > > -               dump_custom_dev_config(pdev, dev);
> > > +               dump_custom_dev_config(pdev, dev, &defaults);
> > >         }
> > >  
> > >         config_group_put(&dev->group);
> > > diff --git a/drivers/gpu/drm/xe/xe_configfs.h
> > > b/drivers/gpu/drm/xe/xe_configfs.h
> > > index a55eeb3def17..e812bc6c685e 100644
> > > --- a/drivers/gpu/drm/xe/xe_configfs.h
> > > +++ b/drivers/gpu/drm/xe/xe_configfs.h
> > > @@ -15,6 +15,7 @@
> > >  #include "xe_module.h"
> > >  
> > >  struct pci_dev;
> > > +struct xe_device_desc;
> > >  
> > >  /**
> > >   * DOC: survivability_mode configfs bits
> > > @@ -38,7 +39,8 @@ ssize_t
> > > xe_configfs_get_ctx_restore_post_bb(struct pci_dev *pdev,
> > >                                             u32 *cs, size_t
> > > max_len);
> > >  u64 xe_configfs_get_engines_allowed(struct pci_dev *pdev);
> > >  bool xe_configfs_primary_gt_allowed(struct pci_dev *pdev);
> > > -bool xe_configfs_media_gt_allowed(struct pci_dev *pdev);
> > > +bool xe_configfs_media_gt_allowed(struct pci_dev *pdev,
> > > +                                 const struct xe_device_desc
> > > *desc);
> > >  u32 xe_configfs_get_migrate_ulls_period_ms(struct pci_dev *pdev);
> > >  u8 xe_configfs_get_survivability_mode(struct pci_dev *pdev);
> > >  bool xe_configfs_get_enable_multi_queue(struct pci_dev *pdev);
> > > diff --git a/drivers/gpu/drm/xe/xe_device.c
> > > b/drivers/gpu/drm/xe/xe_device.c
> > > index d1a6ed2d1500..bc08b62b474a 100644
> > > --- a/drivers/gpu/drm/xe/xe_device.c
> > > +++ b/drivers/gpu/drm/xe/xe_device.c
> > > @@ -379,6 +379,20 @@ bool xe_device_is_admin_only(const struct
> > > xe_device *xe)
> > >  }
> > >  #endif
> > >  
> > > +/**
> > > + * xe_device_media_allowed() - Check whether the media IP may be
> > > used.
> > > + * @xe: the &xe_device to check
> > > + *
> > > + * Returns the decision latched during early probe, see
> > > + * &xe_device.info.media_allowed.
> > > + *
> > > + * Return: true if the media GT may be used, false otherwise.
> > > + */
> > > +bool xe_device_media_allowed(const struct xe_device *xe)
> > > +{
> > > +       return xe->info.media_allowed;
> > > +}
> > > +
> > >  /* Number of allocated struct xe_device */
> > >  static atomic_t xe_device_count;
> > >  
> > > @@ -1003,6 +1017,12 @@ int xe_device_probe(struct xe_device *xe)
> > >         if (err)
> > >                 return err;
> > >  
> > > +       /*
> > > +        * Let the System Controller know how media is configured
> > > as early as
> > > +        * the mailbox allows, before the media GT is fully
> > > initialized.
> > > +        */
> > > +       xe_sysctrl_media_probe(xe);
> > > +
> > >         err = xe_ras_init(xe);
> > >         if (err)
> > >                 return err;
> > > @@ -1175,6 +1195,8 @@ void xe_device_shutdown(struct xe_device *xe)
> > >  
> > >         xe_display_shutdown_late(xe);
> > >  
> > > +       xe_sysctrl_media_shutdown(xe);
> > > +
> > >         if (!xe_driver_flr_disabled(xe)) {
> > >                 /* BOOM! */
> > >                 __xe_driver_flr(xe);
> > > @@ -1547,6 +1569,10 @@ int xe_device_resume(struct xe_device *xe,
> > > bool flr)
> > >  
> > >         xe_sysctrl_pm_resume(xe);
> > >  
> > > +       err = xe_sysctrl_media_resume(xe);
> > > +       if (err)
> > > +               return err;
> > > +
> > >         xe_irq_resume(xe);
> > >  
> > >         for_each_gt(gt, xe, id) {
> > > diff --git a/drivers/gpu/drm/xe/xe_device.h
> > > b/drivers/gpu/drm/xe/xe_device.h
> > > index 6b1e48369bdd..19b8914cd047 100644
> > > --- a/drivers/gpu/drm/xe/xe_device.h
> > > +++ b/drivers/gpu/drm/xe/xe_device.h
> > > @@ -282,6 +282,7 @@ static inline bool
> > > xe_device_is_admin_only(const struct xe_device *xe)
> > >  }
> > >  #endif
> > >  
> > > +bool xe_device_media_allowed(const struct xe_device *xe);
> > >  void xe_device_exit(void);
> > >  
> > >  /*
> > > diff --git a/drivers/gpu/drm/xe/xe_device_types.h
> > > b/drivers/gpu/drm/xe/xe_device_types.h
> > > index b1674a9e6c8c..594bec394597 100644
> > > --- a/drivers/gpu/drm/xe/xe_device_types.h
> > > +++ b/drivers/gpu/drm/xe/xe_device_types.h
> > > @@ -233,6 +233,8 @@ struct xe_device {
> > >                 u8 has_pt_mirror:1;
> > >                 /** @info.is_dgfx: is discrete device */
> > >                 u8 is_dgfx:1;
> > > +               /** @info.media_allowed: Media IP may be used */
> > > +               u8 media_allowed:1;
> > >                 /** @info.needs_scratch: needs scratch page for oob
> > > prefetch to work */
> > >                 u8 needs_scratch:1;
> > >                 /**
> > > diff --git a/drivers/gpu/drm/xe/xe_device_wa_oob.rules
> > > b/drivers/gpu/drm/xe/xe_device_wa_oob.rules
> > > index 300207596893..58b0df8c02e7 100644
> > > --- a/drivers/gpu/drm/xe/xe_device_wa_oob.rules
> > > +++ b/drivers/gpu/drm/xe/xe_device_wa_oob.rules
> > > @@ -8,3 +8,4 @@
> > >  14026779378    PLATFORM(CRESCENTISLAND)
> > >  14028586678    PLATFORM(CRESCENTISLAND)
> > >  14028434957    PLATFORM(CRESCENTISLAND)
> > > +22023247043    PLATFORM(CRESCENTISLAND)
> > > diff --git a/drivers/gpu/drm/xe/xe_pci.c
> > > b/drivers/gpu/drm/xe/xe_pci.c
> > > index 2af9258f74b1..6de804be518f 100644
> > > --- a/drivers/gpu/drm/xe/xe_pci.c
> > > +++ b/drivers/gpu/drm/xe/xe_pci.c
> > > @@ -6,7 +6,10 @@
> > >  #include "xe_pci.h"
> > >  
> > >  #include <kunit/static_stub.h>
> > > +#include <linux/cc_platform.h>
> > >  #include <linux/device/driver.h>
> > > +#include <linux/dma-mapping.h>
> > > +#include <linux/iommu-dma.h>
> > >  #include <linux/module.h>
> > >  #include <linux/pci.h>
> > >  #include <linux/pm_runtime.h>
> > > @@ -639,6 +642,13 @@ static int read_gmdid(struct xe_device *xe,
> > > enum xe_gmdid_type type, u32 *ver, u
> > >         struct xe_reg gmdid_reg = GMD_ID;
> > >         u32 val;
> > >  
> > > +       /* Don't try to read media ver if media GT is not allowed
> > > */
> > > +       if (type == GMDID_MEDIA && !xe_device_media_allowed(xe)) {
> > > +               drm_info(&xe->drm, "Media GT disabled\n");
> > > +               *ver = *revid = 0;
> > > +               return 0;
> > > +       }
> > > +
> > >         if (IS_SRIOV_VF(xe)) {
> > >                 /*
> > >                  * To get the value of the GMDID register, VFs must
> > > obtain it
> > > @@ -653,12 +663,6 @@ static int read_gmdid(struct xe_device *xe,
> > > enum xe_gmdid_type type, u32 *ver, u
> > >                 struct xe_gt *gt __free(kfree) = NULL;
> > >                 int err;
> > >  
> > > -               /* Don't try to read media ver if media GT is not
> > > allowed */
> > > -               if (type == GMDID_MEDIA &&
> > > !xe_configfs_media_gt_allowed(to_pci_dev(xe->drm.dev))) {
> > > -                       *ver = *revid = 0;
> > > -                       return 0;
> > > -               }
> > > -
> > >                 gt = kzalloc_obj(*gt);
> > >                 if (!gt)
> > >                         return -ENOMEM;
> > > @@ -676,8 +680,24 @@ static int read_gmdid(struct xe_device *xe,
> > > enum xe_gmdid_type type, u32 *ver, u
> > >                 xe_guc_comm_init_early(&gt->uc.guc);
> > >  
> > >                 err = xe_gt_sriov_vf_bootstrap(gt);
> > > -               if (err)
> > > +               if (err) {
> > > +                       /*
> > > +                        * The PF may have disabled media
> > > independently of this
> > > +                        * VF's own decision, leaving no media GuC
> > > to talk to.
> > > +                        * That only shows up as no reply at all;
> > > any other
> > > +                        * error means a GuC answered and is a real
> > > failure.
> > > +                        */
> > > +                       if (type == GMDID_MEDIA &&
> > > +                           (err == -ETIMEDOUT || err == -ENOLINK))
> > > {
> > > +                               drm_info(&xe->drm,
> > > +                                        "media not available from
> > > PF (%pe), continuing without media\n",
> > > +                                        ERR_PTR(err));
> > > +                               xe->info.media_allowed = false;
> > > +                               *ver = *revid = 0;
> > > +                               return 0;
> > > +                       }
> > >                         return err;
> > > +               }
> > >  
> > >                 val = xe_gt_sriov_vf_gmdid(gt);
> > >         } else {
> > > @@ -791,6 +811,53 @@ static int xe_probe_info_early(struct
> > > xe_device *xe,
> > >         return 0;
> > >  }
> > >  
> > > +/*
> > > + * Number of address bits media is able to reach on CRI, where it
> > > has no
> > > + * address translation of its own.
> > > + */
> > > +#define XE_CRI_MEDIA_ADDR_BITS 46
> > > +
> > > +/*
> > > + * Decide whether media can be used on CRI.  Media there cannot
> > > translate
> > > + * addresses, so it is only usable if device DMA is guaranteed to
> > > stay within
> > > + * XE_CRI_MEDIA_ADDR_BITS.  dma-iommu guarantees that by
> > > allocating IOVAs
> > > + * below the device dma mask.  Without it, DMA addresses are host
> > > physical
> > > + * addresses, so media is only usable when the host cannot produce
> > > an address
> > > + * wider than media can reach.
> > > + */
> > > +static bool cri_media_addressable(struct xe_device *xe)
> > > +{
> > > +       /*
> > > +        * iomem_resource.end is only narrowed to the CPU physical
> > > address
> > > +        * width on x86, so without the IOMMU, media is disabled
> > > elsewhere
> > > +        * (e.g. arm64).
> > > +        */
> > > +       u64 host_max_addr = iomem_resource.end;
> > > +
> > > +       if (use_dma_iommu(xe->drm.dev))
> > > +               return true;
> > > +
> > > +       /*
> > > +        * With SME, DMA addresses carry the encryption bit, which
> > > sits above
> > > +        * the CPU physical address width.
> > > +        */
> > > +       if (cc_platform_has(CC_ATTR_HOST_MEM_ENCRYPT)) {
> > > +               drm_info(&xe->drm,
> > > +                        "IOMMU is not translating device DMA and
> > > host memory encryption is active, media is limited to %u bits\n",
> > > +                        XE_CRI_MEDIA_ADDR_BITS);
> > > +               return false;
> > > +       }
> > > +
> > > +       if (host_max_addr <= DMA_BIT_MASK(XE_CRI_MEDIA_ADDR_BITS))
> > > +               return true;
> > > +
> > > +       drm_info(&xe->drm,
> > > +                "IOMMU is not translating device DMA and the host
> > > can produce %u bit physical addresses, media is limited to %u
> > > bits\n",
> > > +                fls64(host_max_addr), XE_CRI_MEDIA_ADDR_BITS);
> > > +
> > > +       return false;
> > > +}
> > > +
> > >  /*
> > >   * Initialize device info content that only depends on static
> > > driver_data
> > >   * passed to the driver at probe time from PCI ID table.
> > > @@ -817,6 +884,10 @@ static int xe_info_init_early(struct xe_device
> > > *xe,
> > >  
> > >         xe_wa_process_device_oob(xe);
> > >  
> > > +       xe->info.media_allowed =
> > > +               xe_configfs_media_gt_allowed(to_pci_dev(xe-
> > > >drm.dev), desc) &&
> > > +               (!XE_DEVICE_WA(xe, 22023247043) ||
> > > cri_media_addressable(xe));
> > > +
> > >         xe->info.dma_mask_size = desc->dma_mask_size;
> > >         xe->info.va_bits = desc->va_bits;
> > >         xe->info.vm_max_level = desc->vm_max_level;
> > > @@ -966,11 +1037,6 @@ static struct xe_gt *alloc_media_gt(struct
> > > xe_tile *tile,
> > >         struct xe_device *xe = tile_to_xe(tile);
> > >         struct xe_gt *gt;
> > >  
> > > -       if (!xe_configfs_media_gt_allowed(to_pci_dev(xe->drm.dev)))
> > > {
> > > -               xe_tile_info(tile, "Media GT disabled via
> > > configfs\n");
> > > -               return NULL;
> > > -       }
> > > -
> > >         if (MEDIA_VER(xe) < 13 || !media_desc)
> > >                 return NULL;
> > >  
> > > @@ -1086,6 +1152,16 @@ static int xe_info_init(struct xe_device
> > > *xe,
> > >                 media_desc = NULL;
> > >         }
> > >  
> > > +       /*
> > > +        * CRI media cannot address beyond XE_CRI_MEDIA_ADDR_BITS,
> > > so clamp the
> > > +        * whole device when media is present and in use.  This
> > > must happen
> > > +        * before the mask is applied in xe_device_probe().
> > > +        */
> > > +       if (XE_DEVICE_WA(xe, 22023247043) && media_ip &&
> > > +           xe_device_media_allowed(xe))
> > > +               xe->info.dma_mask_size = min_t(u8, xe-
> > > >info.dma_mask_size,
> > > +                                             
> > > XE_CRI_MEDIA_ADDR_BITS);
> > > +
> > >         xe->info.has_access_counter = graphics_desc-
> > > >has_access_counter;
> > >         xe->info.has_asid = graphics_desc->has_asid;
> > >         xe->info.has_atomic_enable_pte_bit = graphics_desc-
> > > >has_atomic_enable_pte_bit;
> > > diff --git a/drivers/gpu/drm/xe/xe_pm.c
> > > b/drivers/gpu/drm/xe/xe_pm.c
> > > index 19a46f3907fa..57f1c6e5fd30 100644
> > > --- a/drivers/gpu/drm/xe/xe_pm.c
> > > +++ b/drivers/gpu/drm/xe/xe_pm.c
> > > @@ -663,9 +663,24 @@ int xe_pm_runtime_resume(struct xe_device *xe)
> > >  
> > >         xe_i2c_pm_resume(xe, xe->d3cold.allowed);
> > >  
> > > -       if (xe->d3cold.allowed)
> > > +       if (xe->d3cold.allowed) {
> > >                 xe_sysctrl_pm_resume(xe);
> > >  
> > > +               /*
> > > +                * During probe, we allow this to fail and just
> > > +                * prevent media enumeration after to allow for
> > > +                * different firmware versions that might or might
> > > +                * not support the defeature interface. But for
> > > resume,
> > > +                * if we get to this point and fail, the
> > > expectation
> > > +                * is something critical has failed in hardware or
> > > +                * firmware and we should not continue with the
> > > device
> > > +                * re-enabling.
> > > +                */
> > > +               err = xe_sysctrl_media_resume(xe);
> > > +               if (err)
> > > +                       goto out;
> > > +       }
> > > +
> > >         xe_display_pm_runtime_resume_early(xe);
> > >  
> > >         xe_irq_resume(xe);
> > > diff --git a/drivers/gpu/drm/xe/xe_sysctrl.c
> > > b/drivers/gpu/drm/xe/xe_sysctrl.c
> > > index d362e8156fca..33d836f9ce3a 100644
> > > --- a/drivers/gpu/drm/xe/xe_sysctrl.c
> > > +++ b/drivers/gpu/drm/xe/xe_sysctrl.c
> > > @@ -5,9 +5,12 @@
> > >  
> > >  #include <linux/device.h>
> > >  #include <linux/mutex.h>
> > > +#include <linux/pci.h>
> > >  
> > >  #include <drm/drm_managed.h>
> > >  
> > > +#include <generated/xe_device_wa_oob.h>
> > > +
> > >  #include "regs/xe_irq_regs.h"
> > >  #include "regs/xe_sysctrl_regs.h"
> > >  #include "xe_device.h"
> > > @@ -19,6 +22,7 @@
> > >  #include "xe_sysctrl_mailbox.h"
> > >  #include "xe_sysctrl_mailbox_types.h"
> > >  #include "xe_sysctrl_types.h"
> > > +#include "xe_wa.h"
> > >  
> > >  /**
> > >   * DOC: System Controller (sysctrl)
> > > @@ -37,6 +41,9 @@
> > >  #define XE_SYSCTRL_APP_RESP_BOOTED             BIT(1)
> > >  #define XE_SYSCTRL_APP_RESP_INITIALIZED        BIT(2)
> > >  
> > > +/* Status flags reported in xe_sysctrl_media_defeature_resp.flags
> > > */
> > > +#define XE_SYSCTRL_MEDIA_DEFEATURE_RESP_INVALID_PARAMETER      0x2
> > > +
> > >  /*
> > >   * Known System Controller application identifiers, keyed by
> > > firmware
> > >   * application ID.
> > > @@ -103,6 +110,7 @@ int xe_sysctrl_init(struct xe_device *xe)
> > >  
> > >         xe->soc_remapper.set_sysctrl_region(xe,
> > > SYSCTRL_MAILBOX_INDEX);
> > >         INIT_WORK(&sc->work, xe_sysctrl_work);
> > > +       sc->has_media_feature_disable = true;
> > >  
> > >         return devm_add_action_or_reset(xe->drm.dev, sysctrl_fini,
> > > xe);
> > >  }
> > > @@ -249,3 +257,246 @@ int xe_sysctrl_sdk_api_version(struct
> > > xe_device *xe, u16 *version)
> > >  
> > >         return 0;
> > >  }
> > > +
> > > +static int sysctrl_media_defeature(struct xe_device *xe, u8
> > > feature)
> > > +{
> > > +       struct xe_sysctrl_media_defeature_req req = { .feature =
> > > feature };
> > > +       struct xe_sysctrl_media_defeature_resp resp = {};
> > > +       struct xe_sysctrl_mailbox_command cmd = {};
> > > +       size_t out_len = 0;
> > > +       int ret;
> > > +
> > > +       xe_sysctrl_create_command(&cmd, XE_SYSCTRL_GROUP_RUNTIME,
> > > +                                 XE_SYSCTRL_CMD_MEDIA_DEFEATURE,
> > > +                                 &req, sizeof(req), &resp,
> > > sizeof(resp));
> > > +
> > > +       ret = xe_sysctrl_send_command(&xe->sc, &cmd, &out_len);
> > > +       if (ret)
> > > +               return ret;
> > > +
> > > +       if (out_len != sizeof(resp)) {
> > > +               xe_err(xe, "sysctrl: unexpected media defeature
> > > response length %zu (expected %zu)\n",
> > > +                      out_len, sizeof(resp));
> > > +               return -EPROTO;
> > > +       }
> > > +
> > > +       if (resp.flags &
> > > XE_SYSCTRL_MEDIA_DEFEATURE_RESP_INVALID_PARAMETER) {
> > > +               xe_err(xe, "sysctrl: media defeature 0x%02x
> > > rejected as invalid\n",
> > > +                      feature);
> > > +               return -EINVAL;
> > > +       }
> > > +
> > > +       return 0;
> > > +}
> > > +
> > > +/*
> > > + * Check whether the device can use ATS.  The PF's ATS Enable bit
> > > is not used,
> > > + * since a VF can enable ATS later (it only inherits the PF's STU)
> > > and VFs
> > > + * cannot reach the System Controller to defeature it themselves.
> > > + */
> > > +static bool sysctrl_ats_capable(struct xe_device *xe)
> > > +{
> > > +       return pci_find_ext_capability(to_pci_dev(xe->drm.dev),
> > > PCI_EXT_CAP_ID_ATS);
> > > +}
> > > +
> > > +/* Send the media defeature command, logging any failure */
> > > +static int sysctrl_media_defeature_send(struct xe_device *xe, u8
> > > feature)
> > > +{
> > > +       int ret;
> > > +
> > > +       ret = sysctrl_media_defeature(xe, feature);
> > > +       if (ret)
> > > +               xe_err(xe, "sysctrl: failed to defeature media
> > > (0x%02x): %pe\n",
> > > +                      feature, ERR_PTR(ret));
> > > +       else
> > > +               xe_dbg(xe, "sysctrl: media defeature 0x%02x
> > > done\n", feature);
> > > +
> > > +       return ret;
> > > +}
> > > +
> > > +/* Whether this platform needs the media defeature workaround at
> > > all */
> > > +static bool sysctrl_media_defeature_needed(struct xe_device *xe)
> > > +{
> > > +       return XE_DEVICE_WA(xe, 22023247043) &&
> > > +              xe->info.has_soc_remapper_sysctrl &&
> > > +              xe->info.has_sysctrl &&
> > > +              xe->sc.has_media_feature_disable;
> > > +}
> > > +
> > > +/**
> > > + * xe_sysctrl_media_resume() - Restore the media defeature after
> > > power loss or reset
> > > + * @xe: xe device instance
> > > + *
> > > + * The media address translation defeature does not survive a
> > > power loss, so
> > > + * it must be requested again on resume from D3cold or system
> > > suspend whenever
> > > + * media is in use and the device is ATS capable.
> > > + *
> > > + * When media is not in use, the media defeature sent at probe is
> > > requested
> > > + * again on every resume and PCI reset.
> > > + *
> > > + * Return: 0 on success, error code on failure
> > > + */
> > > +int xe_sysctrl_media_resume(struct xe_device *xe)
> > > +{
> > > +       if (!sysctrl_media_defeature_needed(xe))
> > > +               return 0;
> > > +
> > > +       if (!xe_device_media_allowed(xe)) {
> > > +               /*
> > > +                * Media disable is only lost on a secondary bus
> > > reset, so this
> > > +                * is not strictly needed on every resume.  It is
> > > cheap though,
> > > +                * and avoids depending on which reset or power
> > > transition the
> > > +                * device went through.  Failure only costs power,
> > > so don't
> > > +                * fail the resume over it.
> > > +                */
> > > +               sysctrl_media_defeature_send(xe,
> > > XE_SYSCTRL_MEDIA_DEFEATURE_DISABLE);
> > > +               return 0;
> > > +       }
> > > +
> > > +       if (!xe->info.media_verx100 || !sysctrl_ats_capable(xe))
> > > +               return 0;
> > > +
> > > +       return sysctrl_media_defeature_send(xe,
> > > XE_SYSCTRL_MEDIA_DEFEATURE_ATS_DISABLE);
> > > +}
> > > +
> > > +/*
> > > + * Drop media from the device, leaving it as if media had not been
> > > allowed.
> > > + * Only safe during probe, before the media GT is fully brought
> > > up.  The
> > > + * dma_mask_size cap applied for media is left in place, which is
> > > harmless
> > > + * since it is only more restrictive than needed.
> > > + */
> > > +static void sysctrl_media_drop(struct xe_device *xe)
> > > +{
> > > +       struct xe_tile *tile;
> > > +       u8 id;
> > > +
> > > +       xe->info.media_allowed = false;
> > > +       xe->info.media_verx100 = 0;
> > > +       xe->info.media_name = "none";
> > > +
> > > +       for_each_tile(tile, xe, id) {
> > > +               if (!tile->media_gt)
> > > +                       continue;
> > > +
> > > +               tile->media_gt = NULL;
> > > +               xe->info.gt_count--;
> > > +       }
> > > +}
> > > +
> > > +/*
> > > + * Media disable survives a driver unbind, so bring media back up
> > > on teardown.
> > > + * Otherwise a later probe that allows media, for example after
> > > changing
> > > + * gt_types_allowed, would find it still disabled.
> > > + *
> > > + * There is no plain re-enable request, but requesting the address
> > > translation
> > > + * defeature brings media back up, with address translation
> > > disabled.  That is
> > > + * what a probe with media allowed requests anyway, so it is safe
> > > to leave in
> > > + * place.  This is best effort since the device may be wedged; a
> > > failure is
> > > + * logged and teardown continues.
> > > + */
> > > +static void sysctrl_media_restore(struct xe_device *xe)
> > > +{
> > > +       if (!sysctrl_media_defeature_needed(xe))
> > > +               return;
> > > +
> > > +       if (xe_device_media_allowed(xe))
> > > +               return;
> > > +
> > > +       /*
> > > +        * The remapper window might get torn down during PCI error
> > > recovery,
> > > +        * so point it back at the mailbox first.
> > > +        */
> > > +       xe->soc_remapper.set_sysctrl_region(xe,
> > > SYSCTRL_MAILBOX_INDEX);
> > > +
> > > +       sysctrl_media_defeature_send(xe,
> > > XE_SYSCTRL_MEDIA_DEFEATURE_ATS_DISABLE);
> > > +}
> > > +
> > > +static void sysctrl_media_fini(void *arg)
> > > +{
> > > +       sysctrl_media_restore(arg);
> > > +}
> > > +
> > > +/**
> > > + * xe_sysctrl_media_shutdown() - Undo the media defeature on
> > > device shutdown
> > > + * @xe: xe device instance
> > > + *
> > > + * Shutdown does not run devm actions, so undo the media defeature
> > > here too,
> > > + * for a kexec kernel that may want to use media.
> > > + */
> > > +void xe_sysctrl_media_shutdown(struct xe_device *xe)
> > > +{
> > > +       sysctrl_media_restore(xe);
> > > +}
> > > +
> > > +/**
> > > + * xe_sysctrl_media_probe() - Configure media with the System
> > > Controller at probe
> > > + * @xe: xe device instance
> > > + *
> > > + * The driver and the System Controller must agree on the media
> > > configuration
> > > + * before media is used.  When media is in use and the device is
> > > ATS capable,
> > > + * address translation for media is not supported and must be
> > > defeatured.  This
> > > + * is done even if the PF has not enabled ATS, since its VFs may
> > > enable it
> > > + * later.  When media has been disabled, either by default or via
> > > the
> > > + * gt_types_allowed configfs attribute, media itself is defeatured
> > > so it does
> > > + * not consume power, and is re-enabled on driver teardown.
> > > + *
> > > + * Media cannot be used while the System Controller does not know
> > > how it is
> > > + * configured, so if address translation cannot be defeatured,
> > > media is
> > > + * defeatured and dropped instead and probe continues without it. 
> > > If that
> > > + * fails too, the System Controller is assumed not to support
> > > these requests
> > > + * and none are sent again.
> > > + *
> > > + * This is restricted to platforms that need this workaround and
> > > must be called
> > > + * before the media GT is fully initialized, so that media can
> > > still be dropped.
> > > + */
> > > +void xe_sysctrl_media_probe(struct xe_device *xe)
> > > +{
> > > +       bool media_allowed = xe_device_media_allowed(xe);
> > > +       int ret;
> > > +
> > > +       if (!sysctrl_media_defeature_needed(xe))
> > > +               return;
> > > +
> > > +       /*
> > > +        * The media GMD_ID is not read when media is not allowed,
> > > so
> > > +        * media_verx100 only tells whether media is fused off when
> > > it is.
> > > +        */
> > > +       if (media_allowed && !xe->info.media_verx100)
> > > +               return;
> > > +
> > > +       if (media_allowed) {
> > > +               /*
> > > +                * If ATS is supported, even if it isn't enabled,
> > > always send the ATS disable
> > > +                * request to the system controller since the VF
> > > might try enabling while the
> > > +                * PF leaves ATS disabled.
> > > +                */
> > > +               if (!sysctrl_ats_capable(xe))
> > > +                       return;
> > > +
> > > +               if (!sysctrl_media_defeature_send(xe,
> > > XE_SYSCTRL_MEDIA_DEFEATURE_ATS_DISABLE)) {
> > > +                       xe_dbg(xe, "sysctrl: media address
> > > translation defeatured\n");
> > > +                       return;
> > > +               }
> > > +       }
> > > +
> > > +       /*
> > > +        * Media disable survives a driver unbind, so only request
> > > it once the
> > > +        * restore is in place.  On any failure, continue without
> > > sending media
> > > +        * requests again.
> > > +        */
> > > +       ret = devm_add_action(xe->drm.dev, sysctrl_media_fini, xe);
> > > +       if (ret) {
> > > +               xe_err(xe, "sysctrl: failed to register media
> > > restore: %pe\n",
> > > +                      ERR_PTR(ret));
> > > +               xe->sc.has_media_feature_disable = false;
> > > +       } else if (sysctrl_media_defeature_send(xe,
> > > XE_SYSCTRL_MEDIA_DEFEATURE_DISABLE)) {
> > > +               xe->sc.has_media_feature_disable = false;
> > > +       } else {
> > > +               xe_dbg(xe, "sysctrl: media defeatured\n");
> > > +       }
> > > +
> > > +       if (media_allowed) {
> > > +               sysctrl_media_drop(xe);
> > > +               xe_err(xe, "sysctrl: media configuration failed,
> > > continuing without media\n");
> > > +       }
> > > +}
> > > diff --git a/drivers/gpu/drm/xe/xe_sysctrl.h
> > > b/drivers/gpu/drm/xe/xe_sysctrl.h
> > > index c0b6d4330c88..65ed28dc77cb 100644
> > > --- a/drivers/gpu/drm/xe/xe_sysctrl.h
> > > +++ b/drivers/gpu/drm/xe/xe_sysctrl.h
> > > @@ -18,6 +18,9 @@ static inline struct xe_device *sc_to_xe(struct
> > > xe_sysctrl *sc)
> > >  
> > >  void xe_sysctrl_event(struct xe_sysctrl *sc);
> > >  int xe_sysctrl_init(struct xe_device *xe);
> > > +void xe_sysctrl_media_probe(struct xe_device *xe);
> > > +int xe_sysctrl_media_resume(struct xe_device *xe);
> > > +void xe_sysctrl_media_shutdown(struct xe_device *xe);
> > >  void xe_sysctrl_irq_handler(struct xe_device *xe, u32 master_ctl);
> > >  void xe_sysctrl_pm_resume(struct xe_device *xe);
> > >  bool xe_sysctrl_is_oobmsm_fw_ready(struct xe_device *xe);
> > > diff --git a/drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h
> > > b/drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h
> > > index 50b1d9abaf1f..78a2499bcda6 100644
> > > --- a/drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h
> > > +++ b/drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h
> > > @@ -15,11 +15,13 @@
> > >   *
> > >   * @XE_SYSCTRL_GROUP_GFSP: GFSP group
> > >   * @XE_SYSCTRL_GROUP_DIAG: Diag group
> > > + * @XE_SYSCTRL_GROUP_RUNTIME: Runtime group
> > >   * @XE_SYSCTRL_GROUP_CORE: Core group
> > >   */
> > >  enum xe_sysctrl_group {
> > >         XE_SYSCTRL_GROUP_GFSP                   = 0x01,
> > >         XE_SYSCTRL_GROUP_DIAG                   = 0x02,
> > > +       XE_SYSCTRL_GROUP_RUNTIME                = 0x31,
> > >         XE_SYSCTRL_GROUP_CORE                   = 0xFF,
> > >  };
> > >  
> > > @@ -96,6 +98,39 @@ struct xe_sysctrl_diag_ras_err_inj_req {
> > >         u32 params;
> > >  } __packed;
> > >  
> > > +/**
> > > + * enum xe_sysctrl_runtime_cmd - Commands supported by Runtime
> > > group
> > > + *
> > > + * @XE_SYSCTRL_CMD_MEDIA_DEFEATURE: Disable feature in media
> > > + */
> > > +enum xe_sysctrl_runtime_cmd {
> > > +       XE_SYSCTRL_CMD_MEDIA_DEFEATURE          = 0x11,
> > > +};
> > > +
> > > +#define XE_SYSCTRL_MEDIA_DEFEATURE_DISABLE     0x01
> > > +#define XE_SYSCTRL_MEDIA_DEFEATURE_ATS_DISABLE 0x02
> > > +
> > > +/**
> > > + * struct xe_sysctrl_media_defeature_req - Media defeature request
> > > + *
> > > + * @feature: Media feature to defeature, one of
> > > + *     XE_SYSCTRL_MEDIA_DEFEATURE_DISABLE or
> > > + *     XE_SYSCTRL_MEDIA_DEFEATURE_ATS_DISABLE
> > > + */
> > > +struct xe_sysctrl_media_defeature_req {
> > > +       u8 feature;
> > > +} __packed;
> > > +
> > > +/**
> > > + * struct xe_sysctrl_media_defeature_resp - Media defeature
> > > response
> > > + *
> > > + * @flags: Firmware status flags, 0x2 (INVALID_PARAMETER) if
> > > @feature in the
> > > + *     request was not recognized
> > > + */
> > > +struct xe_sysctrl_media_defeature_resp {
> > > +       u32 flags;
> > > +} __packed;
> > > +
> > >  /**
> > >   * struct xe_sysctrl_app_status_req - Get application status
> > > request
> > >   *
> > > diff --git a/drivers/gpu/drm/xe/xe_sysctrl_types.h
> > > b/drivers/gpu/drm/xe/xe_sysctrl_types.h
> > > index 605bdc62e0bf..1b44308b18b7 100644
> > > --- a/drivers/gpu/drm/xe/xe_sysctrl_types.h
> > > +++ b/drivers/gpu/drm/xe/xe_sysctrl_types.h
> > > @@ -75,6 +75,12 @@ struct xe_sysctrl {
> > >         /** @event_lock: Mutex protecting pending events */
> > >         struct mutex event_lock;
> > >  
> > > +       /**
> > > +        * @has_media_feature_disable: The System Controller
> > > accepts media
> > > +        * defeature requests. Cleared only if they all fail at
> > > probe.
> > > +        */
> > > +       bool has_media_feature_disable;
> > > +
> > >         /** @debugfs: Debugfs entries */
> > >         struct {
> > >                 /** @debugfs.root: Root debugfs directory */
> > > -- 
> > > 2.43.0
> > > 
> > 
> 

-- 
Matt Roper
Graphics Software Engineer
Linux GPU Platform Enablement
Intel Corporation

