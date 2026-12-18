Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C52E606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 21:09:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ioffd5Fq
Received: by kanga.kvack.org (Postfix)
	id C5AC46B0629; Fri, 18 Dec 2026 16:09:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C33426B062A; Fri, 18 Dec 2026 16:09:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AADCA6B062B; Fri, 18 Dec 2026 16:09:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7F9E66B0629
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 16:09:50 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0A4E2801A6
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 21:09:50 +0000 (UTC)
X-FDA: 85558345740.18.25838E3
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	by imf19.hostedemail.com (Postfix) with ESMTP id 972AB1A0014
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 21:09:45 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=ioffd5Fq;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf19.hostedemail.com: domain of stuart.summers@intel.com designates 198.175.65.17 as permitted sender) smtp.mailfrom=stuart.summers@intel.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797628186;
	b=0Vp+gk2ROFs7rkTUj9Y2Yak7yZbhzZhUeXVcfBMyleM+ZcQZKAhS07RzgU413C4coxBxhL
	bi/igA4cEwqSYi+prLey+29FGwDdcEAnSyAygN4b9Na5sCntB0uVkaU+GgLipnxpw16tWI
	kXGLpsF/WrV0DAXZ2A2gM86KjyWFz6E=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797628186;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fWmcAspebjFJ/8uq6EqxSddjfmoEEDMgltTC9SqBkiI=;
	b=Ov9HwNjIOgxymOfG8Mw1qqMgFluZHVxb5a58ZoeXuE3h2SyH2Y7tewdJaUYwWj+cQpiOWj
	q7ym463nM1ic6nry8h4h3+KwP0jZME3goJU3TNFoSP0+934zb1AzL9J21OwEJB62gcOxO1
	77mNxGfJRZdChMhxE6ebrGEywtGZceU=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=ioffd5Fq;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf19.hostedemail.com: domain of stuart.summers@intel.com designates 198.175.65.17 as permitted sender) smtp.mailfrom=stuart.summers@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797628186; x=1829164186;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=fWmcAspebjFJ/8uq6EqxSddjfmoEEDMgltTC9SqBkiI=;
  b=ioffd5FqesYnXNjuhxr+cqyYyldxSniODYSGG/0YbJyjArfbcWY1aV2R
   s5UqpOh5Hsx3ngow6G5SMvTwpbs7V8tyybw80dLPjj4Mh5r5/6HBPR6mD
   lBMXo4o1eQqXK81cQXQj4p5HP0PMEpmTrQRVhVd5p7znL1mbZj9BKEx12
   OJ5dg5nyb0oDizVNpM0Nrk5P+yHaAAkGjmH7E+M1J9mMIOk6vjLiHebUo
   mO0Y5bmkJX55wn4M1Q1AfA4YWHBNbwMRA6BVj5usuO1s8e8qVB+/2IBor
   RF1kPEoQfjuKB9IP/HLfHRndfI25kPGFrwyxcDykSBjKA95V/UeFUHoz2
   g==;
X-CSE-ConnectionGUID: V49jU6NdT/S4aXMgNCuziw==
X-CSE-MsgGUID: fp1zZXT6Ti6WHgf+X54Imw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6807463"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6807463"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:09:45 -0800
X-CSE-ConnectionGUID: b8HofdhATOmNHDokcnOQfQ==
X-CSE-MsgGUID: uI0NC3ucTNy1eIZFzIJPbQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="20087702"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:09:44 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 13:09:43 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 13:09:43 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.3) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 13:09:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f3Hd2moYM6UhMdmYW/mFVZjqsO1a1vJiiXyNqao5x3vvWDWDQGpB9ZNqnkxQRgPAI53J++6Oan2mKoG7o4e3Hr/4+VccBv+D2g+VFQIh8WoQGx87QQEyfglVu8suRzJ5o9COBpGXGroTT//Rd2eo5oSEcNJGuE3eSWWxn1DKvq3yKWLAdN7q6S7gStbZbGzpEZJ4YmS1Kms4qxvc0VtEcTeekkIubRkfs5eTF1IZRLaYi5JqQY0qxutUnwcPNyR+tVX4Dx3zC0utlqgU0vyNHG/WFfJ/05tJXx76ugKbtBbffOq+sOpiAmN5r7FefVZ/JwVpeltZlv1tKnNa1DfcoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fWmcAspebjFJ/8uq6EqxSddjfmoEEDMgltTC9SqBkiI=;
 b=OyE+w3fiUW7ZI23nrDHM5HABWB3v+WYMt6q4X++CddtxBSBbwwzUNmlceb1PGnCne2IB9JleJ5iwLos/b8YtXjAjgyPwe3G7LjYMA4qwwI7Lym0KG9OBBOQ01DoLSu+wgDBgCfGkkug5ADd0f7gMyqIjMHvvMZKbWpMPHL6ySrDUBe4BnrAZZv2Leia1fPC7fIrhxDB+4rzEAqko5r1Jw6l6huPNW5wTppuzHSITWy8jkBuH6HnceDToCSzf0o05JYG1cS5qJGIpumnLKsIdwht6UolkB9VTj46NYQmcxUwjyMkGW7dPT9cNmGz7z3+3u5ATtvtCHDBz6wr9FuFf6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 (2603:10b6:170:10a::16) by EAYPR11MB668861.namprd11.prod.outlook.com
 (2603:10b6:303:2fd::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 21:09:40 +0000
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b]) by AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b%3]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 21:09:40 +0000
From: "Summers, Stuart" <stuart.summers@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Yang,
 Fei" <fei.yang@intel.com>, "Vivi, Rodrigo" <rodrigo.vivi@intel.com>,
	"linux-mm@kvack.org" <linux-mm@kvack.org>, "Roper, Matthew D"
	<matthew.d.roper@intel.com>, "Vijay, Anoop C" <anoop.c.vijay@intel.com>,
	"thomas.hellstrom@linux.intel.com" <thomas.hellstrom@linux.intel.com>,
	"Tauro, Riana" <riana.tauro@intel.com>, "Brost, Matthew"
	<matthew.brost@intel.com>, "linux-pci@vger.kernel.org"
	<linux-pci@vger.kernel.org>, "Teres Alexis, Alan Previn"
	<alan.previn.teres.alexis@intel.com>
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Thread-Topic: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Thread-Index: AQHdjailFFarsGLNlESD9BGe72qxELdhyE2AgAGEkYA=
Date: Fri, 18 Dec 2026 21:09:40 +0000
Message-ID: <fe83793eac2dfbab30f76f1d7dc44cfb05474d85.camel@intel.com>
References: <20261216215837.89235-5-stuart.summers@intel.com>
	 <20261216215837.89235-8-stuart.summers@intel.com>
	 <sashiko-outbox-276300@kernel.org>
In-Reply-To: <sashiko-outbox-276300@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AT6PR11MB072844:EE_|EAYPR11MB668861:EE_
x-ms-office365-filtering-correlation-id: b0a19f51-3332-4918-40c0-08df5d4b3b04
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|38070700021|10067099003|261022105027099003|261009223027099003|261026121527099003|261028144727099003|261026140227099003|11063799006|4143699003|56012099006;
x-microsoft-antispam-message-info: CZ0wLPOAh+12sFdTg83kvur1v5Bf25qiiylpUVmAButDneAohWJPyw1FS7NsrL4LRhVkAtF2Kc4msOCkPdM3c72Igsara4Dq1wpUbM+k2+BpArIcNfZVhHlr1wNg8QSbXy17AtWXc62MoCh2G71XezNFGX0n+LxPAdKUFnt9VtbaHsrE314aynImljyv4qHptzP278AHLhjt6zatkNvA2tnIg0iWwHVpzQxkmvZbW7t+q8VboTAhQqWLsG10SkgyCXqVG1Ytw/XHY954iWm/yOa2kwz9hBo+ogsfW1k60ndj/RQ/eTlqH1m16FnllmRliF8mX4UOiIZqFdsayvlXcwGBOrmdiIhJtx2oIX1lFlcaeAcf39QOXtXmt5qI2EGokSCy6zQjVrPA7fOKladi1MVxSMA7ZnsRMFSEWto6Uu8Zuv+jcLYyhYeGUzM9hlHlH8FBMgaqdIpVC3N6pYpWOtYqGztoG7eqORMkr81M3/zjZWvqY/GPNfwJDDbLQFNrX4jME7AvJkZxaXanPRJTBO0uk48pyJBBt2w8mZsK+6yLFGsehqVY3/7HLDaFsx5Ozp5TJe+X5OUSF4zZA6p56TFNIVkS3oJQw/M2tefxqBYXpK6Ri3lcafb17Wpvp2oP38rgRlkfCZcbnhgGhzazOBYurx8Iz3aSDPfdFAuAaqiVbxP5ZcX2hHNxV3nNP9BIJEcyl2qSpcAS9m4X1J/ZlC18WZkT9thR6LkoFrdpol8=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AT6PR11MB072844.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261022105027099003)(261009223027099003)(261026121527099003)(261028144727099003)(261026140227099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?aHNCMzI2Q0VkMmZ1L2phN3hYeElob3ErRmE3RGNxdHNua000U2xiR2FJN2Yx?=
 =?utf-8?B?aW1CNUZEYmU4SVpONTJZbVM0aGZNRFpmYmdGb0VNd2ZuYTNuT0IvWEVma1hv?=
 =?utf-8?B?UWxmTENENW1RNXFWSE85SU45ZTVPeXlFaDNzNFhJUmdqeFBPVnNzN3kvZTZk?=
 =?utf-8?B?ekdiVzlseEJjdnlRUlJnbE9iWWVHcUI0SjU2QnkzTXFnL1dLbG45RDRBTXFY?=
 =?utf-8?B?ZzVreVpxSGlaMG1QcVVqR3VhMUFzZWJ2RDAwakQvUEUvVXVyOSthV01kRjBm?=
 =?utf-8?B?RlBabGEvZ1daTzJjM0h3TWJRZUZJc2tJNE8zQ25tL0QxMU41UEdlZDQ1bHVM?=
 =?utf-8?B?OHBFVjlCa1dERUIrempBaVl6UzlCQktGZVAvUEJFaFlVK0ZHSHEra3NidmRC?=
 =?utf-8?B?WGF0M3FESUc3YWpVSmp4OXI3aGJob3RkRUVUdkVDa0V1LzZGRExCbHlTbWxk?=
 =?utf-8?B?NUFrNk9GY1E0OEJPZmpPL0ZYdjNYZDdYejBLWnFkaEh5RHdtQjU0NDN2N2Jx?=
 =?utf-8?B?L1ZGclFKVWZVNzJEMlNlVnRhck02blBjaFh3MGR6cS9xUDZFT0VzNi9DR3Iz?=
 =?utf-8?B?OU16aGpXSlYvUDJxVFRsRTlReFduVkwvY0VnajdreXdDdGV3dDU2SVFKbFlM?=
 =?utf-8?B?NWNEVUJCT1NnWDdNTFdMWDdpWWJiQVQ1ZUEyLytnR2RaaGpKOURheDBCRS9J?=
 =?utf-8?B?U0YwdEFrcEp5Q1VzTkFYRmFjZm45cXR1Z25tVjJvZVhUaDJRSkVONU1KS2Vq?=
 =?utf-8?B?UnhiNGdZTWR2c2ZUOW5TeVA2RzdONXhPWHVmV3IyZWVnWnJ2V1p2ZTdESnRC?=
 =?utf-8?B?NGVFMnJWdXorS2RwSkN6NmtzVGovenNEbUF1UUtXQmVwQmF4Unl4ODB1WjVO?=
 =?utf-8?B?ZUpVbk1HcDVaN0NXdnZ5aStLdURPNUczUkRielc0YWxFZU12MzBQdG1JMUhV?=
 =?utf-8?B?Q3dvRVJraTZQby9TMjZGaThEM1p1U0FjOHhvcTM0cHZseGV5V0pzbHMvY0lM?=
 =?utf-8?B?UXRtZU1LMXl1ZE9lV3pmWkNFNXdPZUFBbkVSZkdtRmV0c0RTMFZzUUh0L0RK?=
 =?utf-8?B?SndmeHVlcFFtcU5nS3pPMHVLanRqa2Z3V3M2US9vNjdZTTlBYnJFUkVLU2FN?=
 =?utf-8?B?S3V0dnYwRUFoemhYNlI5SlQvdHczSENDZWpBNnRRR2hjbjZ3Wm5CZVVVWDJZ?=
 =?utf-8?B?RDVKdWtTeSt6TTE5d0lrRWlwTFUrVithdCtjNnIyVkF4WG9laE1SRWU3TUFO?=
 =?utf-8?B?VVo5MW03K2xWcTltRnMzcElUNzY1WUFOaWZQSGlWaW53RmVVMW9kZEhLMHhZ?=
 =?utf-8?B?U1R2YmtyNVE0UHVHMUVEaXpXNlRXVGJHbDg4Ukd4NzRiendDVzg1VmlzRlo2?=
 =?utf-8?B?OStwWkJOVVJrejY4Q1FiZGNzOFRyNWd5RXFPVlZMdU9mNkcycHNJcE51Qnh0?=
 =?utf-8?B?WmNrL2dOK3EzTHM0aHB2L2xVN1QwUDROS0YvM25UMDhON0VZbURuM1NJYkhE?=
 =?utf-8?B?azNRbHZ1UW9HZ2oxVi8wYjVleTNWWHdJTXVPUkZsTkI4dTU0Wk1nSCt0cWFs?=
 =?utf-8?B?YWpOSjVSWkI0VmpqNTg1Z1dyL2RXVXZOeGNUMkNoVTRvd0NHVThMaEZuWjRw?=
 =?utf-8?B?RHplMGkrK2NFOWVZMDZxSWNPS3pLOGRXZkloOWpydHBOaFM2bzhUVFJURGVz?=
 =?utf-8?B?cUFBT08wVGYySG5VRGhUTFRpWEhzV1UvbHc1eHRsbEdyZXJOdUpnazJHVmNz?=
 =?utf-8?B?N24xbVJCY01ZUkpPNUFHZU9RZ2FvMFR3Smw3UnZwb3RHUEhBeVpYTTFoeVly?=
 =?utf-8?B?eHAyNEpieVpya2UydE1oNTBrN3lFOFYyMXlwODlEMHU3NHZPWDQ2clFNWXRL?=
 =?utf-8?B?N3I0eDNRc2FjcE1lVXFhdE4yQ2dleXhiYU05OVkyUnF6M3pta0xlSlptRkNo?=
 =?utf-8?B?U2MzR1hLRHJkSDNDbm9sRFhwbWF2ZksyUWZMRDlqWWdrbWQyU3J5dG1qYWZL?=
 =?utf-8?B?ZU1RaVIyUnAra1V6STk3UVRZcFlkbGVsbk9LaERsKzlXbGd6SmdMbXU1aTNn?=
 =?utf-8?B?VzBOSmxTNUMybkFFY1BOMkNOVklxcXdFV3dFQS9SVlF3QlBaS0IvNzVmV1lp?=
 =?utf-8?B?cVRjV05RT2JIVlIyQmsvd0M0WjNMTDdOTlFDcEd5T0ZPS2dqcVY4b3J2ZUVJ?=
 =?utf-8?B?REE1QW83M1NWbnRCYzhlV2Y2SlhBOERaUHJUMmNONUl5WHN2QVpOLzZSVGJ0?=
 =?utf-8?B?TU4yM2pGOUZJdUloZGVSSStDSlBQbnpXclVBQ1ltbEx0REdOUElsRnovd2dX?=
 =?utf-8?B?OEgvS3FwUC96WHhYbGNWODBzWVp3SklmeXdHMEwzU0JvVXlFUldVa1ltanhu?=
 =?utf-8?Q?oCxFEL8IcgKsIiLk=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <9A1816D8B184DA489548F2ADBC899D49@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: T4514S+6154BEM3/oJyZeH/42GTPJ6/pwEFrY87+aThcZJpq3TjoQWO7WDNLWBQfddg1ECiKPFBM1bXQDuOvTbjVi2vfx/cNC55YPSFgfQ4H0sru4zaX6Lb6C0dxQsNfEJ9mnxnRN6uPSM2darZNGQqAQNu3Ddfnp6gYT/ktp7wuCWAN6Xx7ueeZCd1wOLVdfkTzi4WVq1P7QMuKtjJHQ06kL9yX3W4Ql0B+1tWIbfJc8Tf9DvVprIaPgqCGAesCOyUG57KILcDgfQqBIvViWCT2Xf7GZoi+3iMc+YvjukLi0lgJN0IWv3vyGWGfHua+AvXfFqkmvv9BcL4x3u9ADw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AT6PR11MB072844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b0a19f51-3332-4918-40c0-08df5d4b3b04
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 21:09:40.3010
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: skAX7o8rnVbCN+LoK32oQl8XIiX25q/JDXHpjJaeL2d3ej6WNOoOD1V7kS5j4/ejzuy9/utTdBl1w1RQknwLAJaaYSNyvOR+wJzkhI4BwKI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EAYPR11MB668861
X-OriginatorOrg: intel.com
X-Stat-Signature: 58o6ti15kwmhanqm69ho6eem6cotz6zi
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 972AB1A0014
X-Rspamd-Server: rspam07
X-HE-Tag: 1797628185-903454
X-HE-Meta: U2FsdGVkX19U1SYuwbZCnZnReEBirsUTC52I2FJezD+wyEfbmJn8+5VVzd9RObuq50sHKYN2/2LKL3iIaAcSZy+3sJjYo53e4R8S8aUsnO6VIEUF71HAH5wlyDBKLEGLhQH3MG0i0JnIB3Xd9FnnBls4DYUvSRX81NS8xtsGwGSr6HVr/6TLJLUzNzOol3J79InmGRBNlZaCA4MZelQKJ4tgBk550E3YtpUE1hrKmF/bQyyIChmv2Up9O74IXrLguyJxZJZt3Fk/s++zGVmHIRG7WQNa2mIkqSyGCU+RnMoJYKNN72TDAP1VnvRJp2Hw8g/+VKUG5pTsM4f9BITtdgoE5ye5LyhutRG5c+b1oRmGPrZYgoR+9IdODXQlrkxd0+MZVMP0IfmwWCkkkGUN0h0xybWgkdyZJcATlPSiEmQrGJSkhucVxvPOzkCB4uaY2o4pWoU3JPGgQ6bY8weFpxYNCfK0k6LgQrnGI1H/wIE5AqG9DjRvivGfPgB+6Hyvx+MJTH5t3MeQWYqVWarU592ILEpK5+LlqAyXbXV8yaVlhkwWtcR/a90UWqjMLq4KGYfHh7bqtrEpsaYWSWcTiFyCYVl7Wpz/CcN+dFHHuK6jWFFM/2uijcNxYY8Jc5rBMCL5YBGWOsAyhzky9UaaYZVDUD52g4jQtLau00iaF3w80L+XgROsMJHfZ2HK5fJdoHg32bUX2zlhAk8vSPqtO2uU/1+TsLVavBXfQ4bij3JREpP4lDZRxyRFkZq0j+OK4HagpJH7ALVDsCfF+8F+WApmQ4AYr1iYO/NMiqcG1Z2VLEQ+TfTZNrlH6d+0SA9ABK9LuD6AuLLwgZiIHNDBm6zFB0dVGarqy99F4tVGFIvJfCdDkOxJJN02qxFgKYcSM5jNGD4i83985JL9EbJZR+oIjXCkmJt90lsxbsem8VLTWvXytHO+ltmz2lVcoSjO1fOgfC6DeDBHemOieTK
 Py7Kf0Sw
 wDnJsnYfxdQJxQNIYeDGrwXBUeSLLNIyOveHxwx7V8tzTRKMGUgYmJc5zGWFf10e0esYSSHREOsOEiCHBvdUFjuE9KRLMTqvXIAB0ML0ltQPHDEAIZAIxExTOiQxX9MeUWnQsS1+DyIDmKg3Mh5O9cuS4W2ZiKx2vZbeSMMhZ5x9yRm5rogp8TsFAeOlwLlFAVnJmrN4hMGy7ErA3f1Aa/ToOni5rMPUx9/LrRdi9/KOxUMZQh34vVx5K8Pqbd7RnTQ3wuDgVR6MttGRWnBYnU5CCWMj4ROjb272jtL0oGZljQ3VC8wTcpE6Ng7Mw/bZkCUb4w0FK8M48N81VwNxtDiATbNBVZmcMlvQSOAiMzsEhwZgb8cpvZ2zgfDRPJQAE0L8YAAI0ihFs4nJFLOUV272ySgn7M5wg7Lt2UBBfN3yONKoi5PGPKCBRT/W3bupBUi8pp2cjJQULWYI/6mv2RbUSdLTzGA2DX0q7C+cDbWySUxH+tnzDsR/9GcuC3YQ2Qf1046fEHHotvBm4ZiFTL0WgkUeHnsNVA4yn+CrE4nvcn/bov2hELpbBgHmE5vEpcZJKwgZZgWCgOwSTHDr8WYG4P2mdIgE47UaJzyMeIqCld/CuLjn5DnSytfn1y7mMc7FLBgY8m5qSlsj+wMmwhDk8J0V/k+zEX3Xmey9szVdH4/lxSHCL/RKgOjfg+TSh4URV9k97M1SpcbI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCAyMDI2LTEyLTE3IGF0IDIxOjU4ICswMDAwLCBzYXNoaWtvLWJvdEBrZXJuZWwub3Jn
IHdyb3RlOgo+IFRoYW5rIHlvdSBmb3IgeW91ciBjb250cmlidXRpb24hIFNhc2hpa28gQUkgcmV2
aWV3IGZvdW5kIDIgcG90ZW50aWFsCj4gaXNzdWVzIHRvIGNvbnNpZGVyOgo+IC0gW0hpZ2hdIFBD
SS9QMlBETUE6IHBjaV9wMnBkbWFfYnVzX2FkZHJfbWFwKCkgZmFsc2VseSBhcHBsaWVzIGhvc3QK
PiDCoCBidXNfZG1hX2xpbWl0CgpBbHJlYWR5IGRpc2N1c3NlZCBpbiBhbm90aGVyIG1haWwgdGhy
ZWFkLgoKPiAtIFtNZWRpdW1dIGlvbW11L2RtYTogbWlkLWxvb3AgYnVzLWFkZHIgZmFpbHVyZSBj
b3JydXB0cyB1bnZpc2l0ZWQgc2cKPiDCoCBlbnRyaWVzCgpUaGlzIGlzIGFscmVhZHkgdGhlcmUg
YSBmZXcgb3RoZXIgc3BvdHMgaW4gdGhlIHNhbWUgbG9vcC4gSSdkIHJhdGhlcgprZWVwIGFueSBj
aGFuZ2VzIGhlcmUgb3V0c2lkZSBvZiB0aGlzIHBhdGNoIHVubGVzcyB0aGVyZSdzIHN0cm9uZwpw
dXNoYmFjay4KClRoYW5rcywKU3R1YXJ0Cgo+IC0tCj4gCj4gY29tbWl0IGE5ZTM3MDNhMWE3OTVj
ZjVhMjNhNGRkYTA1MzAzYzE2NmNkODEyNmUKPiBBdXRob3I6IFN0dWFydCBTdW1tZXJzIDxzdHVh
cnQuc3VtbWVyc0BpbnRlbC5jb20+Cj4gCj4gUENJL1AyUERNQTogUmVqZWN0IGJ1cyBhZGRyZXNz
ZXMgYmV5b25kIHRoZSBjbGllbnQgRE1BIG1hc2sKPiAKPiBUaGlzIGNvbW1pdCB1cGRhdGVzIHBj
aV9wMnBkbWFfYnVzX2FkZHJfbWFwKCkgdG8gY2hlY2sgdGhlIHJlc3VsdGluZwo+IGJ1cwo+IGFk
ZHJlc3MgYWdhaW5zdCB0aGUgY2xpZW50IGRldmljZSdzIERNQSBtYXNrIGFuZCBidXNfZG1hX2xp
bWl0LAo+IHJldHVybmluZwo+IERNQV9NQVBQSU5HX0VSUk9SIHdoZW4gb3V0IG9mIHJhbmdlLCBh
bmQgdXBkYXRlcyBhbGwgY2FsbGVycyB0bwo+IGhhbmRsZSB0aGUKPiBlcnJvci4KPiAKPiA+IGRp
ZmYgLS1naXQgYS9kcml2ZXJzL2lvbW11L2RtYS1pb21tdS5jIGIvZHJpdmVycy9pb21tdS9kbWEt
aW9tbXUuYwo+ID4gaW5kZXggNzg3NDJhZWJhOTMyZC4uYWVmMDAyMDE3M2M1ZSAxMDA2NDQKPiA+
IC0tLSBhL2RyaXZlcnMvaW9tbXUvZG1hLWlvbW11LmMKPiA+ICsrKyBiL2RyaXZlcnMvaW9tbXUv
ZG1hLWlvbW11LmMKPiA+IEBAIC0xNDU4LDE3ICsxNDU4LDI3IEBAIGludCBpb21tdV9kbWFfbWFw
X3NnKHN0cnVjdCBkZXZpY2UgKmRldiwKPiA+IHN0cnVjdCBzY2F0dGVybGlzdCAqc2csIGludCBu
ZW50cywKPiA+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oGJyZWFrOwo+ID4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqBjYXNlIFBDSV9QMlBE
TUFfTUFQX05PTkU6Cj4gPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqBicmVhazsKPiA+IC3CoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqBjYXNlIFBD
SV9QMlBETUFfTUFQX0JVU19BRERSOgo+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oGNhc2UgUENJX1AyUERNQV9NQVBfQlVTX0FERFI6IHsKPiA+ICvCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgZG1hX2FkZHJfdCBidXNfYWRkcjsKPiA+ICsKPiA+
ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgYnVzX2FkZHIg
PQo+ID4gcGNpX3AycGRtYV9idXNfYWRkcl9tYXAocDJwZG1hX3N0YXRlLm1lbSwKPiA+ICvCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgZGV2
LAo+ID4gc2dfcGh5cyhzKSwKPiA+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgcy0KPiA+ID5sZW5ndGgpOwo+ID4gK8KgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqBpZiAoYnVzX2FkZHIgPT0gRE1BX01B
UFBJTkdfRVJST1IpIHsKPiA+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoHJldCA9IC1FUkVNT1RFSU87Cj4gPiArwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqBnb3Rv
IG91dF9yZXN0b3JlX3NnOwo+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqB9Cj4gCj4gW1NldmVyaXR5OiBNZWRpdW1dCj4gQ2FuIGp1bXBpbmcgdG8gb3V0
X3Jlc3RvcmVfc2cgaGVyZSBjb3JydXB0IHVudmlzaXRlZCBzY2F0dGVybGlzdAo+IGVudHJpZXM/
Cj4gCj4gb3V0X3Jlc3RvcmVfc2cgY2FsbHMgX19pbnZhbGlkYXRlX3NnKHNnLCBuZW50cykgb3Zl
ciBhbGwgbmVudHMKPiBlbnRyaWVzCj4gcmF0aGVyIHRoYW4gb25seSB0aGUgaSBlbnRyaWVzIGFs
cmVhZHkgcHJvY2Vzc2VkLsKgIEJlY2F1c2UKPiBpb21tdV9kbWFfdW5tYXBfc2coKSBkb2VzIG5v
dCBjbGVhciBzZ19kbWFfYWRkcmVzcygpIG9yIHNnX2RtYV9sZW4oKSwKPiBhCj4gcmV1c2VkIHNn
X3RhYmxlIGNhbiBzdGlsbCBob2xkIHN0YWxlIHZhbHVlcyBpbiBlbnRyaWVzIGkgYW5kIGFib3Zl
Lgo+IAo+IF9faW52YWxpZGF0ZV9zZygpIHRoZW4gYWRkcyB0aGUgc3RhbGUgc2dfZG1hX2FkZHJl
c3MocykgdG8gcy0+b2Zmc2V0Cj4gYW5kCj4gb3ZlcndyaXRlcyBzLT5sZW5ndGggd2l0aCB0aGUg
c3RhbGUgc2dfZG1hX2xlbihzKSwgY29ycnVwdGluZyB0aG9zZQo+IGVudHJpZXMKPiBmb3Igc3Vi
c2VxdWVudCB1c2UuwqAgUmVzdG9yaW5nIG9ubHkgdGhlIGZpcnN0IGkgZW50cmllcyB3b3VsZCBh
dm9pZAo+IHRvdWNoaW5nCj4gdW52aXNpdGVkIGVudHJpZXMuCj4gCj4gWyAuLi4gXQo+IAo+ID4g
ZGlmZiAtLWdpdCBhL2luY2x1ZGUvbGludXgvcGNpLXAycGRtYS5oIGIvaW5jbHVkZS9saW51eC9w
Y2ktCj4gPiBwMnBkbWEuaAo+ID4gaW5kZXggODczZGUyMGEyMjQ3NS4uOTQyNjc0ZDljMDU4MiAx
MDA2NDQKPiA+IC0tLSBhL2luY2x1ZGUvbGludXgvcGNpLXAycGRtYS5oCj4gPiArKysgYi9pbmNs
dWRlL2xpbnV4L3BjaS1wMnBkbWEuaAo+ID4gQEAgLTIwMiwxNCArMjAyLDI5IEBAIHBjaV9wMnBk
bWFfc3RhdGUoc3RydWN0IHBjaV9wMnBkbWFfbWFwX3N0YXRlCj4gPiAqc3RhdGUsIHN0cnVjdCBk
ZXZpY2UgKmRldiwKPiAKPiBbIC4uLiBdCj4gCj4gPiDCoHN0YXRpYyBpbmxpbmUgZG1hX2FkZHJf
dAo+ID4gLXBjaV9wMnBkbWFfYnVzX2FkZHJfbWFwKHN0cnVjdCBwMnBkbWFfcHJvdmlkZXIgKnBy
b3ZpZGVyLAo+ID4gcGh5c19hZGRyX3QgcGFkZHIpCj4gPiArcGNpX3AycGRtYV9idXNfYWRkcl9t
YXAoc3RydWN0IHAycGRtYV9wcm92aWRlciAqcHJvdmlkZXIsIHN0cnVjdAo+ID4gZGV2aWNlICpk
ZXYsCj4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoHBo
eXNfYWRkcl90IHBhZGRyLCBzaXplX3Qgc2l6ZSkKPiA+IMKgewo+ID4gLcKgwqDCoMKgwqDCoMKg
cmV0dXJuIHBhZGRyICsgcHJvdmlkZXItPmJ1c19vZmZzZXQ7Cj4gPiArwqDCoMKgwqDCoMKgwqBk
bWFfYWRkcl90IGFkZHIgPSBwYWRkciArIHByb3ZpZGVyLT5idXNfb2Zmc2V0Owo+ID4gKwo+ID4g
K8KgwqDCoMKgwqDCoMKgaWYgKGFkZHIgKyBzaXplIC0gMSA+IG1pbl9ub3RfemVybyhkbWFfZ2V0
X21hc2soZGV2KSwKPiA+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIGRldi0+YnVzX2RtYV9s
aW1pdCkpCj4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgcmV0dXJuIERNQV9NQVBQ
SU5HX0VSUk9SOwo+ID4gKwo+ID4gK8KgwqDCoMKgwqDCoMKgcmV0dXJuIGFkZHI7Cj4gPiDCoH0K
PiAKPiBbU2V2ZXJpdHk6IEhpZ2hdCj4gU2hvdWxkIHBjaV9wMnBkbWFfYnVzX2FkZHJfbWFwKCkg
Y2hlY2sgb25seSBkbWFfZ2V0X21hc2soZGV2KSBhbmQgbm90Cj4gZGV2LT5idXNfZG1hX2xpbWl0
Pwo+IAo+IFBDSV9QMlBETUFfTUFQX0JVU19BRERSIGlzIG9ubHkgc2VsZWN0ZWQgd2hlbiBjbGll
bnQgYW5kIHByb3ZpZGVyCj4gc2hhcmUgYW4KPiB1cHN0cmVhbSBQQ0llIHN3aXRjaCB3aXRob3V0
IEFDUyByZWRpcmVjdGlvbiwgc28gdGhlIHRyYW5zYWN0aW9ucwo+IHN0YXkgbG9jYWwKPiB0byB0
aGUgc3dpdGNoIGFuZCBuZXZlciBjcm9zcyB0aGUgaG9zdCBicmlkZ2UuwqAgZGV2LT5idXNfZG1h
X2xpbWl0Cj4gcmVmbGVjdHMKPiB0aGUgdXBzdHJlYW0gaG9zdC1icmlkZ2UgaW5ib3VuZCBSQU0g
d2luZG93LCBub3QgdGhlIGVuZHBvaW50J3Mgb3duCj4gbWFzay4KPiAKPiBPbiA2NC1iaXQgcGxh
dGZvcm1zIHdoZXJlIDY0LWJpdCBQQ0llIEJBUiBidXMgYWRkcmVzc2VzIGxpZSBhYm92ZSB0aGUK
PiBob3N0LWJyaWRnZSBkbWEtcmFuZ2VzIGxpbWl0IChmb3IgZXhhbXBsZSwgQVJNIEp1bm8gcGxh
Y2VzIDY0LWJpdAo+IEJBUnMgYXQKPiAweDQwXzAwMDBfMDAwMCB3aGlsZSBkbWEtcmFuZ2VzIGNh
cHMgYnVzX2RtYV9saW1pdCBhdCAweDlfZmZmZl9mZmZmKSwKPiB0aGlzCj4gY2hlY2sgZmFsc2Vs
eSByZWplY3RzIHZhbGlkIHN3aXRjaC1sb2NhbCBQMlBETUEgd2l0aAo+IERNQV9NQVBQSU5HX0VS
Uk9SLgo+IAoK

