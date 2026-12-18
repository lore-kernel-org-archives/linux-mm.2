Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B1DE1606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 20:53:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gucMEXJE
Received: by kanga.kvack.org (Postfix)
	id 951966B05B0; Fri, 18 Dec 2026 15:53:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 929D06B05B2; Fri, 18 Dec 2026 15:53:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7F1AC6B05B3; Fri, 18 Dec 2026 15:53:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 55EC86B05B0
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:53:55 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id CF573A095E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:53:54 +0000 (UTC)
X-FDA: 85558305588.01.1705227
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	by imf27.hostedemail.com (Postfix) with ESMTP id D079240007
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:53:49 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=gucMEXJE;
	spf=pass (imf27.hostedemail.com: domain of stuart.summers@intel.com designates 198.175.65.19 as permitted sender) smtp.mailfrom=stuart.summers@intel.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797627231;
	b=doXfzdrSQjdDiRwezF2cSn4MoN/j6Nd+GuXG6USZl+ru4Qdxvsh3+hkNCmVRfSIXg5jLfH
	+hK6l39qv6b2qp7uIBW2nQ7WP/7k2BnG3RLKVpdyFxNo2Vb1ol59C6OqbCFOeIvQGYKiTH
	REAZK3/NNsLSQHMiXTDAXgMDU7AVqzs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797627231;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LGmySj7prEYICYqt6PgIHRg2ye/5OgEU9EZrVUEwPPk=;
	b=JPUyknyesVwRBCcPnu0k+OzzOB0jZxMrQiHcpzk/VgFD62SOQF/zjzYyJIBKvNmtk4Vf0Y
	e5I8xHVbMPlaSnCe5ZL5P9XHQEoJFk6CtgxOxl7Isq/lDocjKrqu4dFQqw7H+KgfhdYUlm
	5xNw9T6b444uFxw/jhx3VvT1g5jRKF4=
ARC-Authentication-Results: i=2;
	imf27.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=gucMEXJE;
	spf=pass (imf27.hostedemail.com: domain of stuart.summers@intel.com designates 198.175.65.19 as permitted sender) smtp.mailfrom=stuart.summers@intel.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797627230; x=1829163230;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=LGmySj7prEYICYqt6PgIHRg2ye/5OgEU9EZrVUEwPPk=;
  b=gucMEXJEvsyGs6L5iG9/tKhcx7TtmJ+U9O6x7iVEI9Mv2R8xYH5uF3Xv
   81AWfahoMKVp62QUo3e9tPoePoiFAIuv741rkl5+9AB4t0dvB68zqA3T6
   yY/jJzvHxPuMAU7JcetnUALJseoTBE9jjT4Q8zxGyMkrPxXeCMZug7rRY
   DQj315n3WdPt4YoSv78v2Vf98xWMo8nbf+vXG5DUqTQuZxF9gwm3okO4F
   Ax3vi1cK7s2MhkxZXuhvPxIztNNqMEyXGQPSCvZE4xZ0TO4ZUoUf6tW1A
   cjJDLYstLrnD860Gktc1tAk5NOgg6LChMBh8sEK1lsVvByupHnrfu7vVR
   g==;
X-CSE-ConnectionGUID: QzUi8tokQCCJVtP1IReFqA==
X-CSE-MsgGUID: 4lUcRi7hReiWbxcF6zk8xQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6865667"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6865667"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 12:53:49 -0800
X-CSE-ConnectionGUID: UHZyn//eTIuSD3bXG20CeA==
X-CSE-MsgGUID: Y4raa42DSdWOEsVlD0OapA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="17878085"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 12:53:49 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 12:53:47 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 12:53:47 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.6) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 12:53:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LZBOCwRfbe1rrpqoJns970WsFLV++2Heeee6sTBWs/e0XaPRPgZ4OfYVPdmLgCzsT6LJWbhEzqA8v54VY/KvLd08oQLhO+ePkMTJAI7XZnJk7/XIshyINBMnEOSyzLBS0/0mPvrvjdBbHDO9m3pRNCiVB2XjEAmCHpEKaRzzPRlsTVBskIXc/Zz25Tc6LFqLtC/NdGzhyoFuq7K0+JcqbNZXnsQKkDGYxi/yHe6iWnXl7jReDsBdqvTpORLt/iKp9yJUMxa9TcvHJtayyWvbjNXs2qeZ3WUTpwBCaR7G0wlNR1mTop7NMDk9xQvVaUW5KfJBvM8yA2X9hgYwieOfkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LGmySj7prEYICYqt6PgIHRg2ye/5OgEU9EZrVUEwPPk=;
 b=CHI4EquEa9xBFsamyRVsxyyOhql78et5+eMCz7er1kMeBxX6wS3GucSiWvR33mDadROy8cxtHSe7Cc7jM7bOUKeOPyWDrW13w+POo6jf7wS9Jeu6libDnUiGXYhlOZRBsPTdbRZcofBnOR7SYVRvcEK0Fu9mkCL70MhCgd6I8d105zjL4UrfhlPaW6WkND68NN4s4+wfcKmu3HUme6Z4X1RQJJAqHrJzeQcjQo7lyPwPAC2Ds0JsyLhoxVeKyVPQxtR5xCqKWc0RoTHDC3/h7vmgapX1XRbWLs2tS/DLPTzSbvtwJLP4i/TDNQKz0jIPXrdNdQRo60RuFJxntw0tog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 (2603:10b6:170:10a::16) by LV2PR11MB831745.namprd11.prod.outlook.com
 (2603:10b6:408:417::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 20:53:45 +0000
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b]) by AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b%3]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 20:53:45 +0000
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
Subject: Re: [PATCH 2/3] drm/xe: Work around media 52-bit limitation on CRI
Thread-Topic: [PATCH 2/3] drm/xe: Work around media 52-bit limitation on CRI
Thread-Index: AQHdjaikANFyPGb70ECmMa3kMLqGqrdhyEsAgAGAHgA=
Date: Fri, 18 Dec 2026 20:53:45 +0000
Message-ID: <d1331331c2bc361b130ed0025bc8f0775dcd14d7.camel@intel.com>
References: <20261216215837.89235-5-stuart.summers@intel.com>
	 <20261216215837.89235-7-stuart.summers@intel.com>
	 <sashiko-outbox-276299@kernel.org>
In-Reply-To: <sashiko-outbox-276299@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AT6PR11MB072844:EE_|LV2PR11MB831745:EE_
x-ms-office365-filtering-correlation-id: c5e2ed8b-1833-4137-69e6-08df5d4901f5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|4143699003|56012099006|11063799006|6133799003|18002099003|22082099003|261028144727099003|261026140227099003|38070700021|261022075727099003|261009223027099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info: nbiYoG5NPi8C90lzAoyexL0nLugjmEE54SGCkNq5sl5wAiphvpf9n8Ei8alZ6LJVI2S2Tq7VXsZXGDfllgx7vo9aIAsDPdreIAEW7rJGiPfmzM0j6k/36VYBIeS2Z/BjEIhssjEeMIm7Qk18kSU93cSp2GiPGU/UZlztCZxEOxL0Yl/XOIIOt8/wGwO2s/Th+1ItoB0bO3EdEdsvnteIZ9ybyhJoJvYo0NEQCtL7xFWfEaLcxnF6Uh7f1ALAAz42YmYov8XQuGpmWBGsqZ3//HOy1q0sBn784QEO3KuGoEsX6kJJDYrX2PgAabgyvvUe1lLKKGdBGMxYhCPx+Fx9eTA7LES/WdJQn7M7/25gOfKk08dS77y9Uw5IE55+hjUnWG7SoKnu1hwNFo95oVy5QgKaZ0/n9abykxFvfyvIfrIGh7UfF5QOQZo1avGJL3cBLEp/rLdrkbGxDAxWTO4tMn4+YDKnoDi48MNdOKhRlY6KKts03GAQGA4PKXMvpmjkRv/VJU9ON8NwXKtyKrFIITiI9rCfyEw42yL6ypjHhlmwjwDXUK3kyqYuqoiDSuYngZrxyFz10Doj40joxmZtIkWkDkNJ8N/Pn3O+Wcc7nrWxkW+6qwUCKMm2/K8qwBMwK4aGPs/UnggEfqL85RzyjZ4vCXYyXb6WM6kev+HHCZflrvOuafx+aJ2nFqgvyMa4DoxdmehGyY8QzG2kf7gGu2vZQ2utBF6ZD/5Q4MtZuSo=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AT6PR11MB072844.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(4143699003)(56012099006)(11063799006)(6133799003)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(38070700021)(261022075727099003)(261009223027099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ZTlPN0RsZXBobStiVnFUaWJnTzZrVXZZUURRbUZCSFdIU1AvRERmVW9oZks4?=
 =?utf-8?B?WVhBUHE5RDdwbGdkVkZRaU1vSk1ab0VTTWRUZlZTS0RMSEdBQkVTOGFqRlo1?=
 =?utf-8?B?aXY3NS9pbVpreUx1TG42VmQ2bEZjQUtBR2pyZzN6TzhFUlBRSXNBVzJ3OEMy?=
 =?utf-8?B?a0ZLQ0daRkJ2Z0hKMnVTc2x0UUdkSHhtd29ia2M0TkxiWXVVMnp6RzlzTFpM?=
 =?utf-8?B?WGhUa1BoY01lcFBEd1BPSENxa3VMdHVXZUtjUi9BeGtoYlVnczcwSHd0WFBZ?=
 =?utf-8?B?ZHdpekhqVzZoWkwvMWhoYXFucnJXeWdNV1pOVVFObEJjZE5kS0x6TkFsNmNJ?=
 =?utf-8?B?eHQyQ3VnemlMZWs2aWR0dHFYaWlWRGpycXpGSG9SdzNNVUlGQ0ZlbjZZdEtR?=
 =?utf-8?B?UlZKN3c0anF6NVJ2WjEzZDBLNHE5eFNCSGZXeURodUtSU1lJWmd0amRpNEc5?=
 =?utf-8?B?ZEpVK2FxVm9LcVFJMVd1WThDdnRUYlphcm1DbGpVL0wvZUkyaldoYjFvNmUy?=
 =?utf-8?B?QmxJWUFFMmN1eUZtWVpuMUFnK0NTdEh6SnVKQU1vbG40bnJRWjBiUFBockNO?=
 =?utf-8?B?ZldNdk53aE5EUlR0VDQwZTZrVXU3M09wQlI3V2NnVlJ2Q3ZVQlk2U0RDcnNO?=
 =?utf-8?B?bmRtMnUzMkdTazFOOUpyQkpGZlhOMnpVT0xhUENoSlR5QjlrYkd2QU8ydy9S?=
 =?utf-8?B?YXBWazhyb3BKdU1RRUUxQUxlL05UZWdTZGRvQlF5N09nSmxoWlYwb0pJN0RQ?=
 =?utf-8?B?YStZZkw2b0NOUXZaVWNSQWQ2cVBCYVM4dXZKUUY2OEswRmZqOGFSM3lOMXdU?=
 =?utf-8?B?ZXF3dGQrOW1Ub2w1UEZBQi9wV3I3K2w0MENSWW5uRHNPbktMUThSMS9lbktK?=
 =?utf-8?B?VVp2K3dTV2JqclQ5a0dna1VuRWNHUXZhWWZmbm03SE92YkthcGttNXNodkF0?=
 =?utf-8?B?WHRkUmQrZk5tMnJuVHJZWjRWZDRQR0lGZmNoUjN2N3hpM1dONGpvVEJTZkhH?=
 =?utf-8?B?QS9HT3QyMWplYjBzUkROMkxPWllDdnZLYkVaOWVNZTFUZ1VjaGRCcmFUcmRN?=
 =?utf-8?B?Yk5EWHFiNktlc2M0elVmVGh4clVxWjk0WFVldXcxZnBrOWdTaFFOdmlHQTRO?=
 =?utf-8?B?TGo1bURueHNhWElRdWdUU2ZnSEV2WDZrRytkdjRDVjVBRStuYlBuU24rZlBC?=
 =?utf-8?B?cnFvaW93MTBuaG02V1N3amFDK3RqeFlXUThOV0p2NzdvQVFLTGdhUm5hdEQ4?=
 =?utf-8?B?MHpzbndkWkxWNk1zTnFQajJQV0hFeWQrYTZRdURnSXU3MklvSzkzbWY0eVpD?=
 =?utf-8?B?VmN2bnVmWGd1enpxVjhqbk03TjZ6c2Nubzg2RStEbTF4ek0yOHlmTVlJdU9D?=
 =?utf-8?B?Y0dXbXFCdmkybmFtOFZyZmQ3MHAzSWFXeDVFc3AvbTJIWVk1ZTF4UVFDU3RW?=
 =?utf-8?B?alZNYUZySEw0bkFJNjAzWEg5TzJaMmJaUGU4eFQ2U2xrRUJ0cXF1dkVnVkZ4?=
 =?utf-8?B?Y3lEUlNUdStva0R2RmNVeDBIQm42SmJHQXExS0x2VlJ5V2ZZWlZ3d1lCaHRi?=
 =?utf-8?B?YllISkZuQWdkNE5tVWVWNlh6bVJUQnBPSm9QVnVUUjc4ZDVSRHZXaFpvdzdr?=
 =?utf-8?B?NnNZUVc0ZVZnQlNzV3ZqRFV5a0RGZ2krVXVhaUIrTzh0dVVnWWJRNVVXaVJX?=
 =?utf-8?B?dmN4RXRWSm8xelhRSTNZQmcrWWl2eHV0aExJOCs0Q2wxMEZNam9FNFdVa2Nl?=
 =?utf-8?B?YkliYUNVNDFqZUwwd2YyWFZvWGhUWkNQeWtTSGdHMEdaY2NUTUs4OFpUblRs?=
 =?utf-8?B?Y3liaU9XOE54ZGpsTWtQRDBicTMrSmJBUXhkK2QyMnFvZ0VtQXU2YjZnRzhz?=
 =?utf-8?B?VVAvUDRRdE43UjgvSTJTRmhkVTNLdDhMWUZJdm1wS1NuOWlRbnRyRlkrY1hi?=
 =?utf-8?B?QVg1L0d1WGlYcy9zdmUwVnBWSGVjZlNmZlVjL3JXZEJuLy9ZdXViYXdVOFQ3?=
 =?utf-8?B?OGdLZ0xpYTA4cGFNaVdFaHMzRk1YRWlhWVZENkNMT1V1dlFZc0lDY2FuSmho?=
 =?utf-8?B?QmZhMEJhU3UzSDVhdkJCYlR3T29iaW9sdFhmYUhtOUE5Q2VzS24rVk96eE5M?=
 =?utf-8?B?VFp4cm44RVFyenRzUGg2TGI0Y2xNYngyaWtadlBGZXNERHcxVTlVWnBnMVNx?=
 =?utf-8?B?bk1mb2p4YWoxa3h1QWZHSjhLVUI3WGNYejJnTG02T0p5b2ZvbVdPWjhWOWkw?=
 =?utf-8?B?UFlKZ1BvRmlFNUlGckgrUkFCRzFOaUM3bVI4Y2ZSYll2S05qUTY5dTJ2cWVF?=
 =?utf-8?B?QXlpRFBBMTJkQUp3TXA2OTQvUnpDMHdOWWVCQTdmWGE1akFUZ1I4WnFiQ2VG?=
 =?utf-8?Q?lY28fU0xuKPb3kjY=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <7E47196434A4C244A9EF86E444B9775B@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: SFabUUytBCLbUpx5iy5S03U7gogKLsPN2U+xOZG3dmeuKDg3K/YHtDo6203kirfOl8g/00Ib6d/QKBmuf3aAkWK2+smiRBOE3NQaKhasS83beWsmkSJj58ynH4uCs/hm6zD6xVOjS8qGPpVwmXmrn54VUbpBLEPKG+6JB7edeqSriMZTTT8MbN+qU2gTeOqVIjgpjU+bdA4smYf7ydGy3SqX+KCF+atKbEIyXpDlRqidYiajUhqIcEC47c1DRFzLd+7/eZveVKVjhgyWBlUc3KvAQpzMcKvwumTZWlLZXWd+luPj5qlvUHonMyUvCRSrfTZuxjbHZxNAVudHUq3Uig==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AT6PR11MB072844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c5e2ed8b-1833-4137-69e6-08df5d4901f5
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 20:53:45.6732
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ktv21QXrrMBuSrfKom67jlF+tHR2dpZqzFbfvcSN2eruTk1/CEYlxvOjCPvoQM1MR465g326ZqPUF7Gv4uYZntho20XzqKdjvinxEHBMHcs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB831745
X-OriginatorOrg: intel.com
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: D079240007
X-Stat-Signature: z9f6qt7ywbxb3iyq8jmttjue3h58rtuc
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797627229-951310
X-HE-Meta: U2FsdGVkX1+RCLz4NsvJh7ozzgI8zT2PhVdiHR+ntRxJZhadzwoSss5BES8/8TiVv5dxBrq8YYlZqEOeLknfIzxP8E2mhbiz/6kawhhSlRn8NxyS78QTT77uHU2Mx+sGf+AzFzTr7ORiet+fLgCjGnHaXil0rhN1JTrqIAbf/DOmcAWH5XU+rY0ZPS/PxHKhPhXHkjj8UTynZhf1JjMgEL1rGh+YTqrl47leojpVv68fH0TaV8sgTWWV4rvI3j6bd/syRHea90ad4k2YfthSgwTD6dx9OEWGuJvC9NFhqFPOGP1TbW4yX3GjhzbFy6RulUmr/HuZixpstf2vqZtcM0TSqbwvqYHVrrU7a4mhoDHBItagpMGvIZSx5D21rt2zcgCAHkFLo1qeJZ1HvHGlN0e7g7MsE/B0CxHmJX0ZcRdmDIJq3d1jCPmIm2rhK7twXf0r2x43SZN+fKs9x812kv72TcQFIwlnOc9merAajwAW82Wf/O7Oiktf/uvA2C9CUyF7EqSj4SGwuzSAeeggs6SJgnnWhSIQrKt1ppmDJKO/6GzOfZGiSmhll/91PzDa2l8rq7d1Re3PSiXiDh7RCpnnuf2rLRhHgsOGzZz8hTwZAoEhbI6/fRv0/F+58L1gqVGYQ4W1N4tRyBpe1O/rYQ2wUu5T9aUoHASLAmHkQyH2kLLUtfyjrjgcr1Yca+yStm9IO385R9/AkaOhxIoRqZUQdXWoCMnz6dqY1bU5L04PJaqL94GGSOJLfd3QqtgT+fzqIH8L2vEnhU2qC/6CDZAf/UZ8v9WuDCBFRB5oQ4a8pjd7G7aDW+wjefJ7Cf7avqT7NElkl2lupmkvH2930pZ51a4gGhDLAtO3UAeQt4XaQSAyB2Lzb+Nv3bl7iBjjimcB5jxFRS6c+vcSMa82Akr5HKepEew47gPH0qUKTTrWnoqlflJPYGEiWj4IKPOmLdU9WRs3AtGM1J+s+f+
 XxzZtIJN
 USdYx5TLO+7W/BbZzx/vb8VIAUKOu56V7VVvAwLc22+dNLiK3UIT7hPDbri9kdkpg6nkl267Xd4WcBlYsMb0Gt0gYH84UH+Qv0zTz8JHcMRUKYo3ykTzdxOA1gQWvoF+UGMsBK9qmNHS2zP43O7sDBnRcQCST5xCFe93eH9iuwFh6Q8f9K6gkMSDRFH7bIMRlKGygC6eyU4cGF5jwxWFq+tACgvIomRsDyvx0SjguSoNUrcQT1h09KUWaxt0IK3tXDh4S8rZPZ5mThAzGrJWSva0GQCL8l33By2gUniLC7KhEPGT3aRquWagiOz5+CPckS7S1MR09ZHVYWewAt9tbuLccCoFwbJo3nLt3XaM1wxxgWlpSQkGdLghfxW5xwEZAQXWZ7gnVBIrLDPCJmiCldNh5pwxlJ89V2Qns2DEkNje+kMA8WbiyWpqpNkKJX2vj48encgA476RGy/ha8FeDV/BMo+jczayMRgrxyd9+RntpzpC0PaqaEtE5WPa/M2dnQNjTtDMfRqMap16fL66zc0haWEw1UekxXL7C2wNl0RBYNOq3xmCG8bKc7CqQtEj4uRLPiyQolGNzybbznG+neEkfSPGX1V18Efes4LrC43gFRjoVvhSOi8EDw2jZx0UCabhXDgzsvoVzRTN8hBDBNnwN9ln7+pJYayAQ+6gFIrAeVZxn45jHjpMEuXUgOFiZeqDWZB58Dh6fDe8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCAyMDI2LTEyLTE3IGF0IDIxOjU4ICswMDAwLCBzYXNoaWtvLWJvdEBrZXJuZWwub3Jn
IHdyb3RlOgo+IFRoYW5rIHlvdSBmb3IgeW91ciBjb250cmlidXRpb24hIFNhc2hpa28gQUkgcmV2
aWV3IGZvdW5kIDMgcG90ZW50aWFsCj4gaXNzdWVzIHRvIGNvbnNpZGVyOgo+IC0gW01lZGl1bV0g
ZHJtL3hlOiB4ZV9ib19tb3ZlX2RtYWJ1ZigpIGxlYXZlcyBkYW5nbGluZyB4ZV90dC0+c2cgb24K
Ck1hdHQgZ2F2ZSBoaXMgcmV2aWV3IGFscmVhZHkgd2l0aCB0aGlzIGZlZWRiYWNrIGluIHBsYWNl
LiBJIGFncmVlIGl0J3MKYW4gZXhpc3RpbmcgaXNzdWUuIEkgbWlnaHQgc2VuZCBhIHF1aWNrIGZp
eCAoYXMgYSBzZXBhcmF0ZSBwYXRjaCkgaW4KdGhlIG5leHQgcmV2IGlmIE1hdHQgaGFzbid0IGFs
cmVhZHksIGJ1dCBJIGNhbiBkcm9wIGl0IGlmIGhlIGhhcy4gSQpkb24ndCB0aGluayB0aGlzIHNo
b3VsZCBibG9jayBtZXJnaW5nIHRoaXMgcGF0Y2ggYXQgbGVhc3QuCgo+IMKgIGVycm9yCj4gLSBb
TWVkaXVtXSBkcm0veGU6IHJlYWRfZ21kaWQoKSBWRiBtZWRpYSBmYWxsYmFjayBydW5zIG5vaXN5
IEd1Qwo+IMKgIGJvb3RzdHJhcCByZXRyaWVzCgpBbHJlYWR5IHJlc3BvbmRlZCB0byB0aGlzIGJ1
dCB0aGlzIGlzIGV4cGVjdGVkLgoKPiAtIFtMb3ddIGRybS94ZTogc3lzY3RybF9tZWRpYV9kcm9w
KCkgb3JwaGFucyBlYXJseS1pbml0aWFsaXplZCBtZWRpYQoKSSB0aGluayBJIGFscmVhZHkgcmVz
cG9uZGVkIHRvIHRoaXMgYWxzbywgYnV0IElNTyB0aGlzIGlzIGZpbmUuIEluc3RlYWQKb2YgYWRk
aW5nIGEgbG90IG9mIGhlYXZ5IHVud2luZCBjb2RlIGhlcmUgaXQncyBiZXR0ZXIgdG8ganVzdCBk
byB0aGlzCmFzIHBhcnQgb2YgdGhlIG5vcm1hbCB1bmJpbmQuIFdlIHNob3VsZCByZWFsaXN0aWNh
bGx5IG5ldmVyIGhpdCB0aGlzCmNhc2UgYW55d2F5IGFuZCBpZiB3ZSBkbyBpdCBtZWFucyBlaXRo
ZXIgYSBidWcgaW4gdGhlIGRyaXZlciBvciBhIGJ1ZwppbiB0aGUgZmlybXdhcmUgb3IgdGhlIGN1
c3RvbWVyIG5lZWRzIHRvIHVwZGF0ZSB0aGVpciBmaXJtd2FyZSB0byBhIG5ldwpyZXYuIEluIGFs
bCBvZiB0aG9zZSBjYXNlcywgSSB0aGluayBoYXZpbmcgYSBsaXR0bGUgZXh0cmEgbWVtb3J5Cndh
aXRpbmcgYXJvdW5kIGhlcmUgZm9yIHRoZSB1bmJpbmQgaXMgZmluZS4KClRoYW5rcywKU3R1YXJ0
Cgo+IEdUCj4gwqAgcmVzb3VyY2VzCj4gLS0KPiAKPiBjb21taXQgZTczYTBjNjcwMjI5MTc3NTk0
OTIyYjQ0NDFiNWU4NmY5ZTBiNzBkZQo+IEF1dGhvcjogU3R1YXJ0IFN1bW1lcnMgPHN0dWFydC5z
dW1tZXJzQGludGVsLmNvbT4KPiAKPiBkcm0veGU6IFdvcmsgYXJvdW5kIG1lZGlhIDUyLWJpdCBs
aW1pdGF0aW9uIG9uIENSSQo+IAo+IFRoaXMgY29tbWl0IGRpc2FibGVzIG1lZGlhIGJ5IGRlZmF1
bHQgb24gQ3Jlc2NlbnQgSXNsYW5kIGR1ZSB0byBpdHMKPiA0Ni1iaXQKPiBHUEEgbGltaXRhdGlv
biwgYW5kIHdoZW4gbWVkaWEgaXMgZW5hYmxlZCB2aWEgY29uZmlnZnMsIGNsYW1wcyB0aGUKPiBk
ZXZpY2UgRE1BCj4gbWFzayB0byA0NiBiaXRzLCByZWplY3RzIG91dC1vZi1yYW5nZSBkbWEtYnVm
cywgYW5kIGNvb3JkaW5hdGVzIG1lZGlhCj4gZGVmZWF0dXJlIHdpdGggdGhlIFN5c3RlbSBDb250
cm9sbGVyLsKgIEl0IGFsc28gYWxsb3dzIFNSLUlPViBWRnMgdG8KPiBjb250aW51ZQo+IHdpdGhv
dXQgbWVkaWEgaWYgdGhlIFBGIGhhcyBub3QgZW5hYmxlZCBpdC4KPiAKPiA+IGRpZmYgLS1naXQg
YS9kcml2ZXJzL2dwdS9kcm0veGUveGVfYm8uYwo+ID4gYi9kcml2ZXJzL2dwdS9kcm0veGUveGVf
Ym8uYwo+ID4gaW5kZXggYzg5YjM5YjUwM2ZlMS4uM2QzMDcwZDNiZmVkZiAxMDA2NDQKPiA+IC0t
LSBhL2RyaXZlcnMvZ3B1L2RybS94ZS94ZV9iby5jCj4gPiArKysgYi9kcml2ZXJzL2dwdS9kcm0v
eGUveGVfYm8uYwo+IAo+IFsgLi4uIF0KPiAKPiA+IEBAIC04ODgsNiArOTE0LDE2IEBAIHN0YXRp
YyBpbnQgeGVfYm9fbW92ZV9kbWFidWYoc3RydWN0Cj4gPiB0dG1fYnVmZmVyX29iamVjdCAqdHRt
X2JvLAo+ID4gwqDCoMKgwqDCoMKgwqDCoGlmIChJU19FUlIoc2cpKQo+ID4gwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqByZXR1cm4gUFRSX0VSUihzZyk7Cj4gPiDCoAo+ID4gK8KgwqDC
oMKgwqDCoMKgLyoKPiA+ICvCoMKgwqDCoMKgwqDCoCAqIFdhXzIyMDIzMjQ3MDQzOiBNYWtlIHN1
cmUgdGhlIGluY29taW5nIERNQSBhZGRyZXNzZXMgYXJlCj4gPiB3aXRoaW4KPiA+ICvCoMKgwqDC
oMKgwqDCoCAqIHRoZSB0YXJnZXQgZGV2aWNlIHN1cHBvcnRlZCB3aWR0aC4KPiA+ICvCoMKgwqDC
oMKgwqDCoCAqLwo+ID4gK8KgwqDCoMKgwqDCoMKgcmV0ID0geGVfYm9fZG1hYnVmX2NoZWNrX3Nn
KHhlLCBzZyk7Cj4gPiArwqDCoMKgwqDCoMKgwqBpZiAocmV0KSB7Cj4gPiArwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgZG1hX2J1Zl91bm1hcF9zZ3QoYXR0YWNoLCBzZywgRE1BX0JJRElS
RUNUSU9OQUwpOwo+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoHJldHVybiByZXQ7
Cj4gPiArwqDCoMKgwqDCoMKgwqB9Cj4gPiArCj4gPiDCoMKgwqDCoMKgwqDCoMKgdHRtX2JvLT5z
ZyA9IHNnOwo+ID4gwqDCoMKgwqDCoMKgwqDCoHhlX3R0LT5zZyA9IHNnOwo+IAo+IFtTZXZlcml0
eTogTWVkaXVtXQo+IENhbiB0aGlzIGVycm9yIHBhdGggbGVhdmUgYSBkYW5nbGluZyBwb2ludGVy
IGluIHhlX3R0LT5zZz8KPiAKPiBFYXJsaWVyIGluIHhlX2JvX21vdmVfZG1hYnVmKCksIHVubWFw
cGluZyBhIHByaW9yIGF0dGFjaG1lbnQgY2xlYXJzCj4gdHRtX2JvLT5zZyB0byBOVUxMIHdpdGhv
dXQgY2xlYXJpbmcgeGVfdHQtPnNnLsKgIFdoZW4gYSBkeW5hbWljIGRtYS0KPiBidWYKPiByZWxv
Y2F0ZXMgYWJvdmUgdGhlIDQ2LWJpdCBtYXNrIG9uIHJlLXZhbGlkYXRpb24sCj4geGVfYm9fZG1h
YnVmX2NoZWNrX3NnKCkKPiByZXR1cm5zIGVhcmx5IHdpdGggeGVfdHQtPnNnIHN0aWxsIHBvaW50
aW5nIHRvIHRoZSBmcmVlZCBzZ190YWJsZS4KPiAKPiBUaGlzIHZpb2xhdGVzIHRoZSBpbnZhcmlh
bnQgaW4geGVfYm9fZG1hX3VubWFwX3Bpbm5lZCgpIGFuZAo+IHhlX3R0bV9ib19kZWxldGVfbWVt
X25vdGlmeSgpIHRoYXQgYm90aCBwb2ludGVycyBhcmUgY2xlYXJlZCB0b2dldGhlcgo+IGFuZAo+
IG1ha2VzIHhlX2JvX3NnKCkgcmV0dXJuIGEgZnJlZWQgcG9pbnRlci7CoCBCb3RoIHVubWFwIHBh
dGhzIGluCj4geGVfYm9fbW92ZV9kbWFidWYoKSBzaG91bGQgY2xlYXIgeGVfdHQtPnNnID0gTlVM
TCBhbG9uZ3NpZGUgdHRtX2JvLQo+ID5zZy4KPiAKPiBbIC4uLiBdCj4gCj4gPiBkaWZmIC0tZ2l0
IGEvZHJpdmVycy9ncHUvZHJtL3hlL3hlX3BjaS5jCj4gPiBiL2RyaXZlcnMvZ3B1L2RybS94ZS94
ZV9wY2kuYwo+ID4gaW5kZXggMWMxODMyZjYyZTU5OC4uMWIxYzM1NGU1YmZhZCAxMDA2NDQKPiA+
IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS94ZS94ZV9wY2kuYwo+ID4gKysrIGIvZHJpdmVycy9ncHUv
ZHJtL3hlL3hlX3BjaS5jCj4gCj4gWyAuLi4gXQo+IAo+ID4gQEAgLTY3Myw4ICs2NzcsMjQgQEAg
c3RhdGljIGludCByZWFkX2dtZGlkKHN0cnVjdCB4ZV9kZXZpY2UgKnhlLAo+ID4gZW51bSB4ZV9n
bWRpZF90eXBlIHR5cGUsIHUzMiAqdmVyLCB1Cj4gPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoHhlX2d1Y19jb21tX2luaXRfZWFybHkoJmd0LT51Yy5ndWMpOwo+ID4gwqAKPiA+IMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgZXJyID0geGVfZ3Rfc3Jpb3ZfdmZfYm9vdHN0
cmFwKGd0KTsKPiA+IC3CoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqBpZiAoZXJyKQo+ID4g
K8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoGlmIChlcnIpIHsKPiA+ICvCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgLyoKPiA+ICvCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgICogVGhlIFBGIG1heSBoYXZlIGRpc2Fi
bGVkIG1lZGlhCj4gPiBpbmRlcGVuZGVudGx5IG9mIHRoaXMKPiA+ICvCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgICogVkYncyBvd24gZGVjaXNpb24sIGxlYXZp
bmcgbm8gbWVkaWEgR3VDCj4gPiB0byB0YWxrIHRvLgo+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgKiBUaGF0IG9ubHkgc2hvd3MgdXAgYXMgbm8gcmVw
bHkgYXQgYWxsOwo+ID4gYW55IG90aGVyCj4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoCAqIGVycm9yIG1lYW5zIGEgR3VDIGFuc3dlcmVkIGFuZCBpcyBh
IHJlYWwKPiA+IGZhaWx1cmUuCj4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoCAqLwo+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqBpZiAodHlwZSA9PSBHTURJRF9NRURJQSAmJgo+ID4gK8KgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgKGVyciA9PSAtRVRJTUVET1VU
IHx8IGVyciA9PSAtRU5PTElOSykpCj4gPiB7Cj4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqBkcm1faW5mbygmeGUtPmRybSwK
PiA+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgIm1lZGlhIG5vdCBhdmFpbGFibGUgZnJvbQo+ID4g
UEYgKCVwZSksIGNvbnRpbnVpbmcgd2l0aG91dCBtZWRpYVxuIiwKPiA+ICvCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqAgRVJSX1BUUihlcnIpKTsKPiA+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoHhlLT5pbmZvLm1lZGlhX2FsbG93ZWQg
PSBmYWxzZTsKPiA+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoCp2ZXIgPSAqcmV2aWQgPSAwOwo+ID4gK8KgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgcmV0dXJuIDA7
Cj4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoH0KPiA+
IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoHJldHVybiBl
cnI7Cj4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgfQo+IAo+IFtTZXZlcml0eTog
TWVkaXVtXQo+IERvZXMgZmFsbGluZyBiYWNrIG9uIC1FVElNRURPVVQgLyAtRU5PTElOSyBoZXJl
IHRyaWdnZXIgdGhlIGZ1bGwgR3VDCj4gYm9vdHN0cmFwIHJldHJ5IHRpbWVvdXRzIGFuZCBzcHVy
aW91cyBlcnJvciB0ZWxlbWV0cnkgZHVyaW5nIGhlYWx0aHkKPiBWRgo+IHByb2Jlcz8KPiAKPiBX
aGVuIGEgUEYgZGlzYWJsZXMgbWVkaWEgKHZpYSBjb25maWdmcyBvbiBhbnkgU1ItSU9WIHBsYXRm
b3JtLCBvciBvbgo+IENSSQo+IHdoZW4gdGhlIFBGIGRyb3BzIG1lZGlhKSwgYSBWRiBwcm9iaW5n
IHdpdGggbWVkaWEgYWxsb3dlZCBydW5zCj4gdmZfcmVzZXRfZ3VjX3N0YXRlKCksIHdoaWNoIHJl
dHJpZXMgZ3VjX2FjdGlvbl92Zl9yZXNldCgpIHVwIHRvIDEwCj4gdGltZXMKPiBvbiAtRVRJTUVE
T1VUICg+PSA1MDAgbXMpLCBvciAzIHdhaXRzIHBsdXMgMiBGTFIgc2xlZXBzICg+PSA2NjIgbXMp
Cj4gd2hlbgo+IHRoZSByZXBseSByZWFkcyAwLgo+IAo+IEJlY2F1c2Ugc3Jpb3ZfYWRkX3Zmcygp
IHByb2JlcyBWRnMgc2VxdWVudGlhbGx5LCB0aGF0IHN0YWxsIHNjYWxlcwo+IGxpbmVhcmx5IHdp
dGggbnVtX3Zmcy7CoCBFYWNoIGZhaWxlZCBhdHRlbXB0IGFsc28gY2FsbHMgeGVfbG9nX2Vycigp
LAo+IGxvZ2dpbmcgdXAgdG8gMTAgU0lHSUQ9MTA0IGVycm9ycyBhbmQsIG9uIENSSSB3aGVyZSBW
RnMga2VlcAo+IGhhc19kcml2ZXJfY3BlciBzZXQsIGVtaXR0aW5nIHVwIHRvIDEwIHJlY292ZXJh
YmxlIENQRVIgcmVjb3Jkcy4KPiAKPiBVc2luZyBhIHF1aWV0IHNpbmdsZS1hdHRlbXB0IHByb2Jl
IGZvciBvcHRpb25hbCBHTURJRF9NRURJQSBkZXRlY3Rpb24KPiB3b3VsZCBhdm9pZCBib3RoIHRo
ZSBwZXItVkYgc3RhbGwgYW5kIHRoZSBzcHVyaW91cyBmYXVsdCB0ZWxlbWV0cnkuCj4gCj4gWyAu
Li4gXQo+IAo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS94ZS94ZV9zeXNjdHJsLmMK
PiA+IGIvZHJpdmVycy9ncHUvZHJtL3hlL3hlX3N5c2N0cmwuYwo+ID4gaW5kZXggZDM2MmU4MTU2
ZmNhMi4uMzNkODM2ZjljZTNhNCAxMDA2NDQKPiA+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS94ZS94
ZV9zeXNjdHJsLmMKPiA+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS94ZS94ZV9zeXNjdHJsLmMKPiAK
PiBbIC4uLiBdCj4gCj4gPiArc3RhdGljIHZvaWQgc3lzY3RybF9tZWRpYV9kcm9wKHN0cnVjdCB4
ZV9kZXZpY2UgKnhlKQo+ID4gK3sKPiA+ICvCoMKgwqDCoMKgwqDCoHN0cnVjdCB4ZV90aWxlICp0
aWxlOwo+ID4gK8KgwqDCoMKgwqDCoMKgdTggaWQ7Cj4gPiArCj4gPiArwqDCoMKgwqDCoMKgwqB4
ZS0+aW5mby5tZWRpYV9hbGxvd2VkID0gZmFsc2U7Cj4gPiArwqDCoMKgwqDCoMKgwqB4ZS0+aW5m
by5tZWRpYV92ZXJ4MTAwID0gMDsKPiA+ICvCoMKgwqDCoMKgwqDCoHhlLT5pbmZvLm1lZGlhX25h
bWUgPSAibm9uZSI7Cj4gPiArCj4gPiArwqDCoMKgwqDCoMKgwqBmb3JfZWFjaF90aWxlKHRpbGUs
IHhlLCBpZCkgewo+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoGlmICghdGlsZS0+
bWVkaWFfZ3QpCj4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoGNvbnRpbnVlOwo+ID4gKwo+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoHRp
bGUtPm1lZGlhX2d0ID0gTlVMTDsKPiA+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqB4
ZS0+aW5mby5ndF9jb3VudC0tOwo+ID4gK8KgwqDCoMKgwqDCoMKgfQo+ID4gK30KPiAKPiBbU2V2
ZXJpdHk6IExvd10KPiBEb2VzIHN5c2N0cmxfbWVkaWFfZHJvcCgpIGxlYXZlIGVhcmx5LWluaXRp
YWxpemVkIG1lZGlhIEdUIHJlc291cmNlcwo+IG9ycGhhbmVkIHVudGlsIGRyaXZlciB1bmJpbmQ/
Cj4gCj4geGVfc3lzY3RybF9tZWRpYV9wcm9iZSgpIHJ1bnMgaW4geGVfZGV2aWNlX3Byb2JlKCkg
YWZ0ZXIKPiBhbGxvY19tZWRpYV9ndCgpCj4gYW5kIHhlX2d0X2luaXRfZWFybHkoKSBoYXZlIGFs
cmVhZHkgY3JlYXRlZCB0aGUgbWVkaWEgR1QncyB0aHJlZQo+IFdRX01FTV9SRUNMQUlNIG9yZGVy
ZWQgd29ya3F1ZXVlcyAob3JkZXJlZF93cSwgdGxiX2ludmFsLmpvYl93cSwKPiBnMmhfd3EpLAo+
IHBlci1DUFUgc3RhdHMsIGFuZCBTUi1JT1YgUEYgbWV0YWRhdGEgYW5kIHJlbGF5IG1lbXBvb2wu
Cj4gCj4gV2hlbiBBVFMgZGVmZWF0dXJlIGZhaWxzIG9uIG9sZGVyIGZpcm13YXJlIGFuZCBzeXNj
dHJsX21lZGlhX2Ryb3AoKQo+IG9ubHkKPiBjbGVhcnMgdGlsZS0+bWVkaWFfZ3QsIHRob3NlIHdv
cmtxdWV1ZXMsIHJlc2N1ZXIga3RocmVhZHMsIGFuZAo+IGFsbG9jYXRpb25zCj4gc3RheSBwaW5u
ZWQgZm9yIHRoZSBsaWZldGltZSBvZiB0aGUgYm91bmQgZGV2aWNlLCBhbmQKPiB4ZV9kZXZpY2Vf
Zm9yY2Vfd2FrZV9zdG9wKCkgbm8gbG9uZ2VyIHZpc2l0cyB0aGUgZHJvcHBlZCBHVCBvbgo+IHJl
bW92ZS4KPiAKCg==

