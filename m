Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 078D2606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 20:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XrfvQZaO
Received: by kanga.kvack.org (Postfix)
	id CE2756B05B9; Fri, 18 Dec 2026 15:26:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CBA776B05BA; Fri, 18 Dec 2026 15:26:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B80EE6B05BC; Fri, 18 Dec 2026 15:26:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 758F66B05B9
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:26:00 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D128D1C4288
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:25:59 +0000 (UTC)
X-FDA: 85558235238.30.5F9FE55
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	by imf14.hostedemail.com (Postfix) with ESMTP id 7B880100013
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:25:55 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=XrfvQZaO;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf14.hostedemail.com: domain of stuart.summers@intel.com designates 192.198.163.18 as permitted sender) smtp.mailfrom=stuart.summers@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797625556;
	b=Mtd1QmqCqdsbSYXdBuiuiJHDDso53RuQFhTFhP6kCZuI9j/QtxEG2KF8Ggu4cD3Y8YB4iu
	XhA2frVg40npBDxY65Y3FtrCD45KqsqjUZ/txAXeJHvIs3SJPIzxZ6ooxLR7TdYoYLLKS1
	Ub3JypRDCEKItKL6qLUrUPjkjGYX5go=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797625556;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mYizy8BADQ2pab5/nSt5DOp2ZOKm/5YcYeRuig2gqZk=;
	b=tTwXv2EXRkix4GodHZr/NPNBCsWxKjdfdVr7R0hatcJ1auDCpAboWZyI5Gy/wzlOnnC1Gu
	4KZse6c7KB0diDxS4b1XUuEkYlasu7GnN6xvTatvtmOIxX6vCfIj8xDCsl/tKQwNgWbBLQ
	sBErlHlwSm8hJ9pM6sziQMNbpyNqCsQ=
ARC-Authentication-Results: i=2;
	imf14.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=XrfvQZaO;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf14.hostedemail.com: domain of stuart.summers@intel.com designates 192.198.163.18 as permitted sender) smtp.mailfrom=stuart.summers@intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797625556; x=1829161556;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=mYizy8BADQ2pab5/nSt5DOp2ZOKm/5YcYeRuig2gqZk=;
  b=XrfvQZaOi+ivcVhsRkGuZopr1A+wVYGlGYUNHvH73rfjvCmJVVLokeYI
   p21SiVmZC65uvLPXNmnlBT/5c6Sc8/Sd+woNLxZ1dgM52FIEQX2hMilmN
   uRd7eAZVW2FdqWSEs70hdsc644QzP0jjfQ92SrxsIJoVAUnqu8NQS5LO0
   WmdOBo+NywVVK+O93p6eF5VvFV4o19m47yn7BkEqMU2s006uUQQkYu9ao
   XZzX7MH9P08bD57yCclRSVED55igRjpBCY738V6OF8k0JFvM77K3EX+Lr
   RZdMipStmNQ+yvXuWlG+trtN+qXVXDyJgXDSrdjFUyTUhVPiqQzsPENtx
   Q==;
X-CSE-ConnectionGUID: Pt0H/ABmR6yV/AsM2qGoig==
X-CSE-MsgGUID: rJ/P0B+5T6Cne22YVmajqQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6804487"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6804487"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 12:25:54 -0800
X-CSE-ConnectionGUID: FO1pn4TbQdmeVtjXzWLzbw==
X-CSE-MsgGUID: LjXUnW+PROq3/WTFzXIxuQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18120587"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 12:25:54 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 12:25:53 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 12:25:53 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.55) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 12:25:52 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vJs/y+qpyudLcL61Fts5kJwqZXRzj9EX2ODlQtJg+zxq4tM+CU8LH7xWBL1a6axDD9BbFFIbEo4zuW4ZuY4nzJQ0+ImUvSo8wT+mPaCQi8JWHCLlCdjuyjRa5ckFKBrWj3Fqo33PdXtFcyZxcD3I4p6KD8GsXTWrt4kJEIOfNlLxz6FCNf/c6omzaC8VQb90htKPJ6Oociz8WsKWzHYqlqRV62lymKneDPW+eNksNFkKMniGjhqTthnPwsBCL0QDwkyKX0PRlnPDLSbE4Gy61IEgp3nBPJSjiHTzGoZqBYhpCuZUZSZCjSfnQKZyxHHpeEwQehgxObHYXChOD74AkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mYizy8BADQ2pab5/nSt5DOp2ZOKm/5YcYeRuig2gqZk=;
 b=QezBgi9fMHbCpyDZU2+ldx8uv9Q6ZfvNbUR81fTEUTxXP+6lduOXweP+wUAJXD6s+MnacL9xhipyzE36jA/O9Rr75ZF3D/el+cfgW9q/viJAZfiPEK5GcPfmDJgIxkicbTP1XCryskS6/6N1kVCB1HZXwQGH1/+LfXZy7PUwKNxpeKT6L8sSBOG5Qe4NT/hvOutSuT2nUlx8Q5JGcXPy9E0MBHm/TyrOlbVx+MpsqXvtul0WMCzPLe5nFf8cABdNK/P1OiHeRrPTWFDa1xGxWF1WjJ2TLApEeOOlOx+LJVAIFh4xtw5WHBUnbhaqzSxYLKzfwYzPZ3+In7NH9s5bOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 (2603:10b6:170:10a::16) by CH3PR11MB8517.namprd11.prod.outlook.com
 (2603:10b6:610:1ad::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 20:25:42 +0000
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b]) by AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b%3]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 20:25:42 +0000
From: "Summers, Stuart" <stuart.summers@intel.com>
To: "robin.murphy@arm.com" <robin.murphy@arm.com>, "leon@kernel.org"
	<leon@kernel.org>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
	"thomas.hellstrom@linux.intel.com" <thomas.hellstrom@linux.intel.com>,
	"Roper, Matthew D" <matthew.d.roper@intel.com>, "Brost, Matthew"
	<matthew.brost@intel.com>, "helgaas@kernel.org" <helgaas@kernel.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>, "Teres Alexis, Alan Previn"
	<alan.previn.teres.alexis@intel.com>, "linux-mm@kvack.org"
	<linux-mm@kvack.org>, "Yang, Fei" <fei.yang@intel.com>, "Tauro, Riana"
	<riana.tauro@intel.com>, "m.szyprowski@samsung.com"
	<m.szyprowski@samsung.com>, "Vivi, Rodrigo" <rodrigo.vivi@intel.com>,
	"lukas@wunner.de" <lukas@wunner.de>, "linux-block@vger.kernel.org"
	<linux-block@vger.kernel.org>, "Vijay, Anoop C" <anoop.c.vijay@intel.com>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>, "jgg@ziepe.ca"
	<jgg@ziepe.ca>, "logang@deltatee.com" <logang@deltatee.com>
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Thread-Topic: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Thread-Index: AQHdjailFFarsGLNlESD9BGe72qxELdhkNKAgAAfqoCAAAgvAIABZ12AgAAZugCAAAbTgA==
Date: Fri, 18 Dec 2026 20:25:42 +0000
Message-ID: <126a340706ddc9a0ab99968d9111d3cab5cc20a3.camel@intel.com>
References: <20261217184021.GA2764435@bhelgaas>
	 <779b828d-c590-41ec-a78a-54ffede87d05@arm.com>
	 <20261217210258.GE32164@unreal>
	 <e4388e09c3e088f070f2abb99eb4dc49e235cd6d.camel@intel.com>
	 <40aa2e2e-10a3-4a61-b77c-555f8ec1c5ac@arm.com>
In-Reply-To: <40aa2e2e-10a3-4a61-b77c-555f8ec1c5ac@arm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AT6PR11MB072844:EE_|CH3PR11MB8517:EE_
x-ms-office365-filtering-correlation-id: dda2f778-301f-427d-b0b2-08df5d4516ac
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|18002099003|22082099003|38070700021|10067099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261026140227099003|261022075727099003|261028144727099003|261026121527099003|56012099006|11063799006|5023799004|4143699003;
x-microsoft-antispam-message-info: rwhg7rDRbV3LqvT5QzfpbVYVDEqcMTsoA6GBW2uSHCxKGqnPNCvy4faSdbdsZ9nxoIkhqCYgaA10nonWxaliqLY4OgoGF3dAL7SA9Uszpz9GLF4JcW8xAA2p9owSK8AvmU9xQJEN18CKlcV/XAC0ymdajMjTK5cfGmhPuNm+5snm1hDTxVkzbn5itu9i+oJGQ/+UJXw3Az6aNguV1qf56/cQHbgAFOzwCHXkiwKfZH6YEDiWC0sTO8mMoeeCE5aaSK4arAflJZLjdjdDubWBsWodxkIdk9UebtsgSbTv7YaSZY3/+UWOw3F7PEPZi710m+ybgTZ5lJx5QkIAi7rbvTrLY+iko3YLEsilim2Fpbjjl0wILxtzzH1nBk6GdqVKPxTfWQCfr+TbGiegaah6Kh+HKbkq+rYDxrG8R/x5DhQJDIfMzMrr5kDDcLROCpCeRFFNNF26UgBf6QQVQ6hHRGELjmrSBQp9qXwy5mNzFhwRFSTUeXpkwdYW3kK0cBTKQ2ASAXqsdJ4dZQr0WnQwq7nyZR+KxYhKzMjeRbNao6ytoAqow4t41oh3lABLQSZ0J2rw8GNqsm6qF2zTnoZvQc816FqGlbTgMwmy+kVHEKrhsQ94Odcbwrk9p4nq+fH77xrNZrmW8YczAy52yMFQlAuZ3aJrcj432J1RAAwSLhIfVISb2B7jQy30ihkcEFcpreh+OtpCpCG4qW1YdYRVllyN0NKVratS52wgk804adQ=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AT6PR11MB072844.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261026140227099003)(261022075727099003)(261028144727099003)(261026121527099003)(56012099006)(11063799006)(5023799004)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Q3lyOG9WSEFvMnV2NGFtQTJVdzhzZEJjUnpkUWd5Y09jWjJEMVpGOFdWbFhs?=
 =?utf-8?B?aHhHR3Rqb3ZpRWRaT1o0cTlGdWtZMzFvd1NjZzhiaTExT0ZoS2xwMEFvU0Ez?=
 =?utf-8?B?NDdFanpzTU8vMjk5aHBxVWVrMWxuTzRTdVJhemlsQ3FjTnNFMDFjU01seDEy?=
 =?utf-8?B?YmlDaXJXNEZwU2QxSEVVbWdyUGZiSll6R3lxbUJibDYzSnhpNWsxM1RFWmNE?=
 =?utf-8?B?ZFRyWHpDSXlDb0Q2WFR5NTR6K2ZjWi80MHFwbHhvdTVNL29UYkZxU2M4UHVX?=
 =?utf-8?B?dzRyYVBnaFY1bEpTV1lFRkxVNFUreG1LTUJTaGF2SFF6ZXpmUmZTbU1oMGsw?=
 =?utf-8?B?dmc1OGsxSmhQKy9pYTNtaHVWeDRwcElBQTEydG9zVEV2bUNxWno2blp4djlj?=
 =?utf-8?B?cWI3K25QNnBSamFYZmRtbTNKdnp5ejROaGQ2MlNIZXBnd3N1TjFWM2VDUGd3?=
 =?utf-8?B?amJ4NDJXTUZMdTdnNXNiK3BJWGtyczFOeTZwVU9ycFc5N25sREdzcWVYNDJp?=
 =?utf-8?B?WHVZZU1VSnVmeEFSSUMxK01rTWZwUCtxZWJVNDU2UnFJRUtTOVZPVzFPb2tO?=
 =?utf-8?B?WDczQnlaV2NzSkRzS3pFNnU4UFRzNUxsc2UxcncrSkl4WFhUUVdNQkNaZ0FX?=
 =?utf-8?B?ZlBBUk5DSVdUWjNOTzVNTWc4bjF2VFBsUHptRXNCbWZ1elNrSFJrMG5VUytU?=
 =?utf-8?B?SUcwMlF4RVQwRUFEVWEyb3FJZ3B5SDNtWU84RS94SE1yZG9JLzMrRUxZWk8w?=
 =?utf-8?B?WW5jL2dZOHBxbTZqSjAvazg5enNqSXd2M0w4MTBYUmVTeGVWR1krVExTRDJT?=
 =?utf-8?B?bjJBeXp3MmYwajhPRVV3Skx4ZERLMUZmKzlUa0xDWkxkd1hYZVlsSW9ZZDFI?=
 =?utf-8?B?S1F5dTJSRnpEcUErd21PTUhOTHF2d25wWFRWV2pNNnRkWVUrOEZELzUyVmgx?=
 =?utf-8?B?cHN6Y3ZMUU1XRzhmNkNmNUFxVWlxcUhRMWUyWHRBQm5pdWdlVzdzZlo2Tk9n?=
 =?utf-8?B?MTM3WWRneFFJd3l6a2FZcVpudlJTaVdzaFRMTTczd3V1ejJHQkY0QXRsSmN1?=
 =?utf-8?B?amQzbi9KS3RjSE1UQXhZZThrTUloQkVKQXlXVUh2QkVQZHhadkNaM1FDb3Yz?=
 =?utf-8?B?LzNINmtBUG82NXAwUkVVc0h0MWVtR0s5VVJDY004d05kZEd3RjdtVmc0ZUw5?=
 =?utf-8?B?aXNCWks5Y3h0bjN1NTFVbWloUjlmaDFvVmU5SjkxeVoxN2F6VVNoMnlqbHFJ?=
 =?utf-8?B?UEthTVVmanJZNFJTcW13ZzJYWXlXN1FKYXlKTmNiTHBTc2ZDYi9TdUVOeWNK?=
 =?utf-8?B?bjdjbW5rdnNmZkFrNnBEbzZRcGFscUpQQy91USsyWUcrUWVmOENUNzlraGsr?=
 =?utf-8?B?NTZPbEdJNnRQeVp2K0dzWmRNUWhXUUppcGJadVdNOUlDTWQ1M1YyTStmemhB?=
 =?utf-8?B?RnE0VUt0QjYyWFVNUTY2eFkwZWJ5SEJRbDE4TmlLQ2lQRW9oT3NiNDA0ZXZr?=
 =?utf-8?B?bnQ2NXQ3WUZVdWZxck8xVWRWbFJKNnVxM0VUT0F6MnFDQXZSeTV3NS9VV3hm?=
 =?utf-8?B?bFVHQ3ZLcTRzcUVXY2ZTbzZaWHVtTXU5ZlV3YXhCeEkvcWpNNHhKYjFPKzZU?=
 =?utf-8?B?SC9TRmVNaDk2RkxSMWZxanB5TU9zMEpOcU9KRDRYMFBLU3lLL1JqOGd2R2xt?=
 =?utf-8?B?ZWxwUGhGbWlmSk82QjkwdVQ1WU9STkNCSEU4VG1VWWxsb1BCQ3g2TG1PcnFn?=
 =?utf-8?B?d2xxakErN3MwVmFwbEpWNkUvZjdVMDNhQUVSUGdLOXVYMXY2b0c2UjZYRDV1?=
 =?utf-8?B?NSs5cldENDRYVUthN3RnN0lNeUxOSmFrWHJGeDJhVnpzY2w3eEdBV2tQTWl4?=
 =?utf-8?B?M0ZOalNubzNOSXlOUndpTnp4WlV0R1FEQ2JiT3NKaVB2ZGdRd09pR2dCY1p5?=
 =?utf-8?B?R0NvL0VBdjlPTkNwbDNGbHdFS016ZThMQVRUS1ZnWHNqaDZWeWpzODFReE1D?=
 =?utf-8?B?SXgrb0dhamlQamUwVHJ1bU9MS3doYi9venJ4RjJrMkRLYjVkMXA5TDU5R2pK?=
 =?utf-8?B?NERxWTZ3RTUvZVZLN1BKZnR4ZDlvb0R6bjdKMDF4L2ZBc2JiYUtTTEFacG5y?=
 =?utf-8?B?aDZIbUdyVUtJaFNqWnd2VS9mWTR4YkZiekk1ZThUUy9DcTdaMlVaUHFKcFZF?=
 =?utf-8?B?cjFXdWorTGU1NjFMYnlnbVpOT3R6dkIzL1lIdjR2NXlxT1NTUU9paW5WRXQv?=
 =?utf-8?B?K3h3TlBoaWdkVjg2TGRyT0RMcjd4YUpROE1jc29BOGxyL1I0YUFOWS9DT2JE?=
 =?utf-8?B?NkZRMlo0Q0FKdXllNXJtMjdMZC9FYXV1Ukpmd0w0cWFEdVQxdVFrR215UFIr?=
 =?utf-8?Q?knvHFmY0CT7aX/Go=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <60463248A6A8F942B1394E4A630F7F4A@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: V2KnMrDn5oxuuaCVRNMzpSO6mDGOZzKVmFPbegz8xW1KIbeyq/r1wGiAXDy4ncepnIxszndIpYymbmT/XCgjexy18gI96TWgb5poLMcDgtPCEJx+064ItPhJTgslzLjqR1YCIqHrRmgysIO14sH7m5DU94qLTbeIeC0u+zM42bk+/unwHb1fPymMIJ+vBqrRlofPN2ycT0ijvlA+8NKwZz0qrBgCbxIJva772B1I0vk6Xr3p8Day0wtBbmRXAA0j/4J6WBvoINibRLow2bREoIrAidybOBhQKtFyvKpR1mnflSbLYacjsKWpexy9syEe24M2vpuzzAgRubulJU7aKw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AT6PR11MB072844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dda2f778-301f-427d-b0b2-08df5d4516ac
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 20:25:42.4421
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 7ULHllMFFlRXBQm8SZBoDzLIKwg/lovGd9C0BtkD08xvRg/IE4XBhUM2NNVEuDEjPtVeGYLewkZXtlvtXObjV5v33KVITdrKiGtRu9o3tJs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB8517
X-OriginatorOrg: intel.com
X-Stat-Signature: zyuzgpcrgqjzkij9qzqusow6bs4tg9b1
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7B880100013
X-Rspamd-Server: rspam01
X-HE-Tag: 1797625555-73715
X-HE-Meta: U2FsdGVkX19ItZdMd/nVJAE7kOs5fsxhCQ1FJBmYpEst1wMOIumfWNKng/E1dYuP99l8WDq2qeezzoQZ9xTytNPju9i16ibfHZpqEYEqWCMoOrzpf5BIJRVhtL87ZoY0gnKOSsXWSNbTZN1YB+shK5gqaZtT0Db3gn3GttOrRfRYHRaPOXLm3GFjI56Pk32oK1lOJO6DfPMIVXGWUS3/YXz8Sq8X66Bw/DeH5VKTD/yCU79Gz/JZI2pC5Io2ZUt50nGYLi8cNSqvE+qMFKKl7v6mEWFmwuz0qcwb0NziG7SAuLDWTA0Z6dUmX+CrNzNfj0fTcMympLUkhDUamNWK3efPjWSXOn8iBIK1sWHo0kffxfFPYwNOq9eL3jLIwetteazZ3xrthTUfyHaF85xF/sHJE+msgqBLe2iuJ/pULgOAbKBRyEV6P8Ffxcc3B6mtIS00PZs1t9R6iLL8Hfrq5ccvWQaw3ypcgr7zw245OYDnyODY+oIiAAvmcGY2+kVQ0eOZ11WA0Uj+LCUhElREC50iwKR6kAnVcf0RCTDmlmTyypWQMbEnlCVNNMu9c3XLKulD24laV1fIA9KA7RpX70KrNGO5KVo/ir/63AFe6F9DoA0iG2CP+cwpTS7pBaI62Uzjd/B9znqIB7eI8twDtmTWYrzOQ7ya+pEX7a2mrnW4Mqql5h/UHTi2ozE9axZZ3xg1GJrvZEcYENWfaIKntRcvoq0Xe5kft2OuQQjr3yqB01BH8iyOrC/j7GELOIgsFR6/7+pUnBiUZwtKS/oBNXiBp1GDJYrzgogBFmOcjcWWjK0KUk2o2LfIau6X9IyYvLyXcTXEYyGlp5W4l2JG4Ucj+ymfDof7p8eBNOX/kqHE05O4eNVVYtWq1a4vscGEC72cKnqt/dDNW/WertpPw6jYKf4uQqilPExRjbPwXSkshWdkG0Vi8UacvWGcaa70/tiJeBZbtpxtf52FuGv
 THOvd+zg
 G+qPTQydy2tTjE8GJqqPanbjjC7uxvuOHqKSobv0p/R141Nvy5B+5NBH/b+WwquNzU336mAQBF+1e/4Qs/z03ffEDzfFmwvkvz+c0CQLTERZL+v+DubtKWVNA7OFelUqMJq74QaD4tlPofjabGMXKiobroKvPb2G8zCIc9IhaeEqPVxdrUPOl3qczPRjeH6tnL5yIkTEbR+4T27/OAlu9j2ci2P4g2hRvgg7yeWQWdnf4cwuT/AFrX4EAm6rEfmID0B7OsasH1s9BCHlsQY7kSdFHFjXyqzWXcHB2RZESQNnPwXsVoSxqdY+OBLga5sa/6VbbSiIwiz8ZCoHY9CU+BPSSKCldpRDhjrjTo58iYj/aRZcomsqQ9HQN0qo4VzoeYn+8urdbeUKWKlI9r+w5t+WbvLW9Bwc6xvi4yCWVB5gYK2N0LVpm+MGs8XPmJ5m/xv/atGJk+0hpynx3ge20+dsxdTT0VSYLwaSIax3k08AU0z/PkUHp42mj+tsIWpuc4SEtr+kKybbWo2UNQg43h4CyMstaTbkcCRSPxOfGm3bylNe6rzwTT6VqTdGoO5+41ufxe5WsyZuQ2bswiIVvvpBMpkcAyyY4BXFeYFJdFFtEcyHrhRpoNhgvTT6yo0SfpYHcSuG1oreYMzmPmeZNaHtnnye3CxzHI9CI
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCAyMDI2LTEyLTE4IGF0IDIwOjAxICswMDAwLCBSb2JpbiBNdXJwaHkgd3JvdGU6DQo+
IE9uIDE4LzEyLzIwMjYgNjoyOSBwbSwgU3VtbWVycywgU3R1YXJ0IHdyb3RlOg0KPiA+IE9uIFRo
dSwgMjAyNi0xMi0xNyBhdCAyMzowMiArMDIwMCwgTGVvbiBSb21hbm92c2t5IHdyb3RlOg0KPiA+
ID4gT24gVGh1LCBEZWMgMTcsIDIwMjYgYXQgMDg6MzM6NDFQTSArMDAwMCwgUm9iaW4gTXVycGh5
IHdyb3RlOg0KPiA+ID4gPiBPbiAyMDI2LTEyLTE3IDY6NDAgcG0sIEJqb3JuIEhlbGdhYXMgd3Jv
dGU6DQo+ID4gPiA+ID4gWytjYyBvdGhlciBQMlBETUEgYW5kIERNQSBtYXBwaW5nIGZvbGtzXQ0K
PiA+ID4gPiANCj4gPiA+ID4gVGhhbmtzIEJqb3JuLg0KPiA+ID4gPiANCj4gPiA+ID4gPiBPbiBX
ZWQsIERlYyAxNiwgMjAyNiBhdCAwOTo1ODo0MFBNICswMDAwLCBTdHVhcnQgU3VtbWVycw0KPiA+
ID4gPiA+IHdyb3RlOg0KPiA+ID4gPiA+ID4gUENJX1AyUERNQV9NQVBfQlVTX0FERFIgbWFwcGlu
Z3MgdXNlIHRoZSBwcm92aWRlcidzIGJ1cw0KPiA+ID4gPiA+ID4gYWRkcmVzcw0KPiA+ID4gPiA+
ID4gZGlyZWN0bHksDQo+ID4gPiA+ID4gPiB3aXRoIG5vIElPVkEgYWxsb2NhdGlvbiBvciBkbWFf
Y2FwYWJsZSgpIGNoZWNrLiBBIGNsaWVudA0KPiA+ID4gPiA+ID4gd2l0aCBhDQo+ID4gPiA+ID4g
PiBETUEgbWFzaw0KPiA+ID4gPiA+ID4gbmFycm93ZXIgdGhhbiB0aGUgcHJvdmlkZXIncyBCQVIg
YnVzIGFkZHJlc3MgaXMgaGFuZGVkIGFuDQo+ID4gPiA+ID4gPiBhZGRyZXNzIGl0IGNhbm5vdA0K
PiA+ID4gPiA+ID4gcmVhY2gsIGFuZCBzaWxlbnRseSB0cnVuY2F0ZXMgaXQuDQo+ID4gPiA+ID4g
PiANCj4gPiA+ID4gPiA+IFJldHVybiBETUFfTUFQUElOR19FUlJPUiBpZiB0aGUgY2xpZW50IGNh
bid0IHN1cHBvcnQgdGhlDQo+ID4gPiA+ID4gPiBhZGRyZXNzIHdpZHRoDQo+ID4gPiA+ID4gPiBy
ZXF1ZXN0ZWQuDQo+ID4gPiA+IA0KPiA+ID4gPiBUaGUgZ2VuZXJhbCBwcmluY2lwbGUgc2VlbXMg
c291bmQsIGhvd2V2ZXIgSSdtIG5vdCBzdXJlIHdoYXQNCj4gPiA+ID4gdGhlDQo+ID4gPiA+IGN1
cnJlbnQNCj4gPiA+ID4gZXhwZWN0YXRpb25zIGFyZSBXUlQgd2hldGhlciBkZXZpY2VzIHdpdGgg
c2lnbmlmaWNhbnQgRE1BDQo+ID4gPiA+IGxpbWl0YXRpb25zIGFyZQ0KPiA+ID4gPiBleHBlY3Rl
ZCB0byBiZSBzdXBwb3J0ZWQgZm9yIFAyUCBhdCBhbGwuLi4NCj4gPiA+ID4gDQo+ID4gPiA+IFsu
Li5dDQo+ID4gPiA+ID4gPiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9saW51eC9wY2ktcDJwZG1hLmgN
Cj4gPiA+ID4gPiA+IGIvaW5jbHVkZS9saW51eC9wY2ktDQo+ID4gPiA+ID4gPiBwMnBkbWEuaA0K
PiA+ID4gPiA+ID4gaW5kZXggODczZGUyMGEyMjQ3Li45NDI2NzRkOWMwNTggMTAwNjQ0DQo+ID4g
PiA+ID4gPiAtLS0gYS9pbmNsdWRlL2xpbnV4L3BjaS1wMnBkbWEuaA0KPiA+ID4gPiA+ID4gKysr
IGIvaW5jbHVkZS9saW51eC9wY2ktcDJwZG1hLmgNCj4gPiA+ID4gPiA+IEBAIC0yMDIsMTQgKzIw
MiwyOSBAQCBwY2lfcDJwZG1hX3N0YXRlKHN0cnVjdA0KPiA+ID4gPiA+ID4gcGNpX3AycGRtYV9t
YXBfc3RhdGUgKnN0YXRlLCBzdHJ1Y3QgZGV2aWNlICpkZXYsDQo+ID4gPiA+ID4gPiDCoMKgwqAg
KiBwY2lfcDJwZG1hX2J1c19hZGRyX21hcCAtIFRyYW5zbGF0ZSBhIHBoeXNpY2FsDQo+ID4gPiA+
ID4gPiBhZGRyZXNzIHRvDQo+ID4gPiA+ID4gPiBhIGJ1cyBhZGRyZXNzDQo+ID4gPiA+ID4gPiDC
oMKgwqAgKsKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBm
b3IgYSBQQ0lfUDJQRE1BX01BUF9CVVNfQUREUg0KPiA+ID4gPiA+ID4gdHJhbnNmZXIuDQo+ID4g
PiA+ID4gPiDCoMKgwqAgKiBAcHJvdmlkZXI6wqBQMlAgcHJvdmlkZXIgc3RydWN0dXJlDQo+ID4g
PiA+ID4gPiArICogQGRldjrCoMKgwqDCoMKgwqDCoGNsaWVudCBkZXZpY2UgcGVyZm9ybWluZyB0
aGUgRE1BDQo+ID4gPiA+ID4gPiDCoMKgwqAgKiBAcGFkZHI6wqDCoMKgwqBwaHlzaWNhbCBhZGRy
ZXNzIHRvIG1hcA0KPiA+ID4gPiA+ID4gKyAqIEBzaXplOsKgwqDCoMKgwqDCoGxlbmd0aCBvZiB0
aGUgcmFuZ2UNCj4gPiA+ID4gPiA+IMKgwqDCoCAqDQo+ID4gPiA+ID4gPiDCoMKgwqAgKiBNYXAg
YSBwaHlzaWNhbGx5IGNvbnRpZ3VvdXMgUENJX1AyUERNQV9NQVBfQlVTX0FERFINCj4gPiA+ID4g
PiA+IHRyYW5zZmVyLg0KPiA+ID4gPiA+ID4gKyAqDQo+ID4gPiA+ID4gPiArICogU3VjaCBhIHRy
YW5zZmVyIGJ5cGFzc2VzIElPVkEgYWxsb2NhdGlvbiBhbmQgRE1BDQo+ID4gPiA+ID4gPiBhZGRy
ZXNzDQo+ID4gPiA+ID4gPiB0cmFuc2xhdGlvbiwgc28NCj4gPiA+ID4gPiA+ICsgKiBub3RoaW5n
IGVsc2UgZW5zdXJlcyB0aGF0IHRoZSBwcm92aWRlcidzIGJ1cyBhZGRyZXNzDQo+ID4gPiA+ID4g
PiBmaXRzDQo+ID4gPiA+ID4gPiB3aXRoaW4gdGhlDQo+ID4gPiA+ID4gPiArICogY2xpZW50J3Mg
RE1BIG1hc2suDQo+ID4gPiA+ID4gPiArICoNCj4gPiA+ID4gPiA+ICsgKiBSZXR1cm46IHRoZSBi
dXMgYWRkcmVzcywgb3IgJURNQV9NQVBQSU5HX0VSUk9SIGlmIEBkZXYNCj4gPiA+ID4gPiA+IGNh
bm5vdCByZWFjaCBpdC4NCj4gPiA+ID4gPiA+IMKgwqDCoCAqLw0KPiA+ID4gPiA+ID4gwqDCoCBz
dGF0aWMgaW5saW5lIGRtYV9hZGRyX3QNCj4gPiA+ID4gPiA+IC1wY2lfcDJwZG1hX2J1c19hZGRy
X21hcChzdHJ1Y3QgcDJwZG1hX3Byb3ZpZGVyICpwcm92aWRlciwNCj4gPiA+ID4gPiA+IHBoeXNf
YWRkcl90IHBhZGRyKQ0KPiA+ID4gPiA+ID4gK3BjaV9wMnBkbWFfYnVzX2FkZHJfbWFwKHN0cnVj
dCBwMnBkbWFfcHJvdmlkZXIgKnByb3ZpZGVyLA0KPiA+ID4gPiA+ID4gc3RydWN0IGRldmljZSAq
ZGV2LA0KPiA+ID4gPiA+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqBwaHlzX2FkZHJfdCBwYWRkciwgc2l6ZV90IHNpemUpDQo+ID4gPiA+ID4gPiDCoMKg
IHsNCj4gPiA+ID4gPiA+IC3CoMKgwqDCoMKgwqDCoHJldHVybiBwYWRkciArIHByb3ZpZGVyLT5i
dXNfb2Zmc2V0Ow0KPiA+ID4gPiA+ID4gK8KgwqDCoMKgwqDCoMKgZG1hX2FkZHJfdCBhZGRyID0g
cGFkZHIgKyBwcm92aWRlci0+YnVzX29mZnNldDsNCj4gPiA+ID4gPiA+ICsNCj4gPiA+ID4gPiA+
ICvCoMKgwqDCoMKgwqDCoGlmIChhZGRyICsgc2l6ZSAtIDEgPg0KPiA+ID4gPiA+ID4gbWluX25v
dF96ZXJvKGRtYV9nZXRfbWFzayhkZXYpLA0KPiA+ID4gPiA+ID4gK8KgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqAgZGV2LQ0KPiA+ID4gPiA+ID4gPmJ1c19kbWFfbGltaXQpKQ0KPiA+ID4gPiANCj4g
PiA+ID4gRm9yIFBDSSwgYnVzX2RtYV9saW1pdCBhbG1vc3QgYWx3YXlzIHJlcHJlc2VudHMgYSBj
b25zdHJhaW50IG9mDQo+ID4gPiA+IGhvdw0KPiA+ID4gPiB0aGUgaG9zdA0KPiA+ID4gPiBicmlk
Z2UgaXMgd2lyZWQgdG8gdGhlIHVwc3RyZWFtIHN5c3RlbSBpbnRlcmNvbm5lY3QgYmV5b25kOyBJ
DQo+ID4gPiA+IGRvbid0DQo+ID4gPiA+IGJlbGlldmUNCj4gPiA+ID4gUENJIGJyaWRnZXMgYXJl
IGFsbG93ZWQgdG8gdHJ1bmNhdGUgYWRkcmVzc2VzICp3aXRoaW4qIGENCj4gPiA+ID4gaGllcmFy
Y2h5DQo+ID4gPiA+IHNvIEkNCj4gPiA+ID4gd291bGRuJ3QgdGhpbmsgaXQgYXBwbGllcyBoZXJl
Lg0KPiA+ID4gDQo+ID4gPiBJIGdvdCB0aGUgc2FtZSBpbXByZXNzaW9uIGZyb20gdGhlIHNwZWM6
IG9ubHkgdGhlIHJlcXVlc3RlcidzIERNQQ0KPiA+ID4gd2lkdGgNCj4gPiA+IGxpbWl0YXRpb25z
IG1hdHRlci4gQnJpZGdlIGRvZXNuJ3QgbWFuZ2xlIGFkZHJlc3NlcyBhbmQgdHJhbnNmZXJzDQo+
ID4gPiBUTFBzDQo+ID4gPiBhcyBpcy4NCj4gPiANCj4gPiBJIGhhZCByZXBsaWVkIGluIHRoZSBl
YXJsaWVyIGNvbW1lbnQgc2VwYXJhdGVseSwgYnV0IGFyZSB5b3Ugc2F5aW5nDQo+ID4gd2UNCj4g
PiBzaG91bGQgZXhwZWN0IHRoZSBkZXZpY2UgKGFuZCBkZXZpY2UgZHJpdmVyKSBpdHNlbGYgdG8g
aGFuZGxlIHRoaXMNCj4gPiBhbmQNCj4gPiBtYWtlIHN1cmUgdG8gdmV0IGluY29taW5nIGFkZHJl
c3NlcyB0aGF0IGRvbid0IGZpdD8gVGhhdCdzIHdoYXQgSSdtDQo+ID4gZG9pbmcgaW4gdGhlIHBy
aW9yIHBhdGNoIGluIHRoZSBzZXJpZXMgaGVyZSwgYnV0IEkgaGFkIGludGVuZGVkDQo+ID4gdGhh
dA0KPiA+IGp1c3QgYXMgYSBzdG9wIGdhcCB0byBnZXQgdGhlIGhhcmR3YXJlIHdvcmtpbmcgd2hp
bGUgd2UgZGlzY3Vzcw0KPiA+IHRoaXMNCj4gPiBvbmUuDQo+IA0KPiBXaGF0IEkgbWVhbiBpcyBJ
IHRoaW5rIHdlIG9ubHkgbmVlZCB0byBjb25zaWRlciBkbWFfZ2V0X21hc2soZGV2KQ0KPiBoZXJl
IA0KPiBhbmQgY2FuIGlnbm9yZSBidXNfZG1hX2xpbWl0LiBJZiB3ZSB0YWtlIG9uZSBvZiB0aG9z
ZSBzeXN0ZW1zIHdpdGgNCj4gb25seSANCj4gMzIgYml0cyB3aXJlZCB1cCBiZXR3ZWVuIHRoZSBy
b290IGNvbXBsZXggYW5kIFJBTSwgYW5kIHBsdWcgaW4gYSANCj4gUDJQLWNhcGFibGUgc3dpdGNo
IHdpdGggdHdvIGZ1bGx5LTY0LWJpdCBkZXZpY2VzIGJlaGluZCBpdCwgbm90aGluZw0KPiBvbiAN
Cj4gdGhlIFBDSWUgc2lkZSBzaG91bGQgcHJldmVudCB0aGVtIGZyb20gc3RpbGwgc2VuZGluZyBm
dWxsIDY0LWJpdCANCj4gYWRkcmVzc2VzIHRvIGVhY2ggb3RoZXIuIEV2ZW4gaWYgb25lIGRldmlj
ZSBjYW4gb25seSBkbyA0OCBiaXRzLA0KPiB0aGF0J3MgDQo+IHN0aWxsIGxpa2VseSBhIGxvdCBt
b3JlIHVzZWZ1bCB0aGFuIGJvdGggYmVpbmcgb3Zlci1jb25zdHJhaW5lZCB0bw0KPiAzMi4NCj4g
DQo+IENlcnRhaW5seSBidXNfZG1hX2xpbWl0IF9jYW5fIGJlIGFzc3VtZWQgdG8gYXBwbHkgdG8g
dGhlIA0KPiBQQ0lfUDJQRE1BX01BUF9USFJVX0hPU1RfQlJJREdFIGNhc2UsIGJ1dCB3ZSBhbHJl
YWR5IHRyZWF0IHRoYXQgYXMgDQo+IHJlZ3VsYXIgRE1BIHNvIGl0IHNob3VsZCBiZSBmaW5lLiBJ
dCdzIGFsc28gdHJ1ZSB0aGF0IHRoZXJlIG1heSBiZQ0KPiByb290IA0KPiBjb21wbGV4ZXMgb3V0
IHRoZXJlIHRoYXQgY2FuJ3QgYWN0dWFsbHkgZG8gaW50ZXJuYWwgUDJQIGFuZCB3b3VsZA0KPiBy
ZWx5IA0KPiBvbiBib3VuY2luZyB0cmFuc2FjdGlvbnMgb2ZmIHRoZSBzeXN0ZW0gaW50ZXJjb25u
ZWN0IGJhY2sgdGhyb3VnaA0KPiB0aGVpciANCj4gb3duIG91dGJvdW5kIHdpbmRvd3MsIGJ1dCBy
ZWFsaXN0aWNhbGx5IHRoZSBvbmx5IHRpbWVzIHRoYXQgc2VlbXMgdG8gDQo+IGNvbWUgdXAgaXMg
d2hlbiBkaXNjdXNzaW5nIGludGVyY29ubmVjdCBlcnJhdGEgd2hlcmVpbiBkb2luZyBzbyB3b3Vs
ZA0KPiByaXNrIHNvbWUga2luZCBvZiBkZWFkbG9jaywgYW5kIGlmIHdlIGRpZCB3YW50IHRvIHN1
cHBvcnQgaXQgdGhlbiANCj4gc3RyaWN0bHkgaXQgc2hvdWxkIHByb2JhYmx5IGJlIHNvbWVob3cg
ZGV0ZWN0ZWQgYW5kIHRyZWF0ZWQgYXMgDQo+IFRIUlVfSE9TVF9CUklER0UgYW55d2F5Lg0KDQpS
aWdodCBvayB5ZWFoIEkgZ2V0IHlvdXIgcG9pbnQgaGVyZSBub3cgYW5kIGl0IG1ha2VzIHNlbnNl
IHRvIG1lLiBJJ2xsDQpkcm9wIHRoYXQgYnVzX2RtYV9saW1pdCBpbiB0aGUgbmV4dCByZXYuDQoN
ClRoYW5rcywNClN0dWFydA0KDQo+IA0KPiA+IMKgRnJvbSBhIHNwZWMgcGVyc3BlY3RpdmUuLiBJ
J20gbG9va2luZyBpbiB0aGUgNy4wIHNwZWMuIEkgZG9uJ3Qgc2VlDQo+ID4gYW55dGhpbmcgbGlr
ZSB0aGF0IGVpdGhlci4gVGhlcmUncyBhbiBpbXBsZW1lbnRhdGlvbiBub3RlDQo+ID4gKGdlbmVy
YXRpb24NCj4gPiBvZiA2NC1iaXQgYWRkcmVzc2VzKSB0aGF0IHNheXMgImRldmljZSBkcml2ZXJz
IiBtdXN0IGVuc3VyZSB0aGlzLg0KPiA+IFdlDQo+ID4gY291bGQgYXJndWUgdGhhdCBtZWFucyB0
aGUgcHJldmlvdXMgcGF0Y2ggZG9lcyB0aGF0LiBCdXQgYWxzby4uIGl0DQo+ID4gc2VlbXMgbW9y
ZSByb2J1c3QgdG8gbWUgdG8gZG8gdGhhdCBpbiB0aGUgY29tbW9uIGxheWVyIHNvIGl0DQo+ID4g
YXBwbGllcyB0bw0KPiA+IGFueSBkZXZpY2UgdGhhdCBkb2VzIHdoYXQgd2UncmUgZG9pbmcgaGVy
ZS4NCj4gDQo+IFJpZ2h0LCBpbiBnZW5lcmFsIHRoZXJlJ3Mgbm90IGEgZ3JlYXQgZGVhbCB3ZSBj
YW4gZG8gdG8gImVuc3VyZSIgdGhhdA0KPiBhbnkgZ2l2ZW4gQkFSIGlzIFAyUGFibGUsIHdoZW4g
dGhlIFBDSSBsYXllciBhc3NpZ25zIHRoZW0gbG9uZyBiZWZvcmUNCj4gaW5kaXZpZHVhbCBkcml2
ZXJzIGFyZSBhYmxlIHRvIHB1Ymxpc2ggdGhlaXIgRE1BIG1hc2tzLCBidXQgYXQgbGVhc3QgDQo+
IGNsZWFubHkgZmFpbGluZyBhbnkgYXR0ZW1wdCB0byBnaXZlIGFuIHVucmVhY2hhYmxlIGFkZHJl
c3MgdG8gYSANCj4gcmVxdWVzdGVyIGlzIHRoZSBuZXh0LWJlc3QgdGhpbmcuDQo+IA0KPiBDaGVl
cnMsDQo+IFJvYmluLg0KDQo=

