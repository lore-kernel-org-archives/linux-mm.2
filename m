Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B6702606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 14:48:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SAIniaow
Received: by kanga.kvack.org (Postfix)
	id 792DF6B00EF; Sun,  6 Dec 2026 09:48:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7438F6B05B3; Sun,  6 Dec 2026 09:48:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 60C556B05B4; Sun,  6 Dec 2026 09:48:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 305BF6B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 09:48:20 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id E1F6D1602DF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 14:48:18 +0000 (UTC)
X-FDA: 85513838676.19.F4C544B
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010002.outbound.protection.outlook.com [52.101.61.2])
	by imf23.hostedemail.com (Postfix) with ESMTP id B3F07140006
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 14:48:15 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=SAIniaow;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf23.hostedemail.com: domain of shivankg@amd.com designates 52.101.61.2 as permitted sender) smtp.mailfrom=shivankg@amd.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796568496;
	b=yEm9k50ugPaW2BjGPzptWee9QoZnbVkZrnR8voh/qQ8rEKBHwzlJtC6UiRCs0TAeT3r1UM
	seLAycQoqPJfTFM/U+8aSj1+ukW+3h8XFGy2X5Mia1YzhE7caBAgUfBCaSGrCx+NdIg4Z7
	OWVV4NafswjvfPfK/LBP6QSI0p1igcs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796568496;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LbROpgK0ve8LqsgdOc1clJT0gio52cA6dX8728qAHXE=;
	b=eGoTTBrr9sygaOOLlfO6flChC/cxodFhMupcKJYjlAGdKxZ0DQuKhonONyHy6j2LJ5pCMh
	+1EIhG2q3NgAuTbevx6Vtr4h1bPHmJFn8uGv/NWiTyRSvhzhgzXJsaXeN0FhNwFomBSUAe
	j7VTIPp+0YwMvteblJi6kiSEq+YuLMI=
ARC-Authentication-Results: i=2;
	imf23.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=SAIniaow;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf23.hostedemail.com: domain of shivankg@amd.com designates 52.101.61.2 as permitted sender) smtp.mailfrom=shivankg@amd.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mHXCSWaakM7tibTkst7XWnEQgTShYAr0SE3SkiV9y26UUv9WHrNq4a+B2i8D7/WH2XMGW0n1ovQR+TJtFss4u5cvpziEmYNBvfd68z+vtDJskYBP4Rpp9dSO0RVaJiRaTxSCLf/7h5hI177sdqku8Se4I3eh/58IYCMk/FYH8UOw0tv+JsQ111Q+G+Kcxps5CLdNQyl8DrwHmPhZoO4/BPgrfkzSUZDStIb9lB3DA3EciAkOrpfHjFnpo9j60rKkIvgSclYIE+j9rp40J4yTZq/7m5lRt8S00rfBtn0ukXdV+aFgRdxAmza14RewBxp9JgBgVeOPaq5sjLav8y5ARg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LbROpgK0ve8LqsgdOc1clJT0gio52cA6dX8728qAHXE=;
 b=LbW8uRWa/7zaTHmiqTX05fRid41GcvtQ+njfKdmoxQL3zWPTl4KO/OuBPdBiFf7ucEYLKBPLaAMBjpHfIRqjomiv5ncnIubHmPoL5SKaW73icakCWfuInLkOeyedgVlLHjBWZbt5LSnf7BN45Y9tWJkUr4sSAFSWqiMEj+8iY+/ZxYKWQ/W7X7scfY4QhSCDUBOXggd1Ize2mEUdlAw4Wj3xG811uj1XLL9wVXz9Kmt9boKK0xsfnq+0vbkwdS2pbQ5l21WHgsNxfbN9zGp8OfHFVfcNnSNCe1gDFHKl+yMzevQw+gKGlnLIYfEsVFOdGKzv+s/yykkkVFzHVxuL3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LbROpgK0ve8LqsgdOc1clJT0gio52cA6dX8728qAHXE=;
 b=SAIniaowY2Hx/r3Bq/2HWg2sp4FqriMiv4us05E0mnUMtMhg7WLe63okNbxPKoXyau9Lnw3f9I1Dzw6dZKHl2LsVsdiAJC8zIf65awTHLZlINmTEjQ7LyTk9oSERT9Y62diP1JsCxCPtTl6yfD4TfMwVKRCVxFu0Ox39k1b4c5E=
Received: from BN9PR12MB5259.namprd12.prod.outlook.com (2603:10b6:408:100::17)
 by SA1PR12MB999085.namprd12.prod.outlook.com (2603:10b6:806:4a2::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 14:48:11 +0000
Received: from BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed]) by BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed%6]) with mapi id 15.21.0688.013; Sun, 6 Dec 2026
 14:48:11 +0000
From: "Garg, Shivank" <shivankg@amd.com>
To: "jiangtianfeng@linux.alibaba.com" <jiangtianfeng@linux.alibaba.com>
CC: "david.laight.linux@gmail.com" <david.laight.linux@gmail.com>,
	"torvalds@linuxfoundation.org" <torvalds@linuxfoundation.org>,
	"ying.huang@linux.alibaba.com" <ying.huang@linux.alibaba.com>, "Salunke,
 Hrushikesh" <Hrushikesh.Salunke@amd.com>, "usama.arif@linux.dev"
	<usama.arif@linux.dev>, "ryan.roberts@arm.com" <ryan.roberts@arm.com>,
	"david@kernel.org" <david@kernel.org>, "mhocko@suse.com" <mhocko@suse.com>,
	"pfalcato@suse.de" <pfalcato@suse.de>, "tglx@kernel.org" <tglx@kernel.org>,
	"rientjes@google.com" <rientjes@google.com>, "lance.yang@linux.dev"
	<lance.yang@linux.dev>, "peterz@infradead.org" <peterz@infradead.org>,
	"liam@infradead.org" <liam@infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "catalin.marinas@arm.com"
	<catalin.marinas@arm.com>, "Rao, Bharata Bhasker" <bharata@amd.com>,
	"tianruidong@linux.alibaba.com" <tianruidong@linux.alibaba.com>,
	"x86@kernel.org" <x86@kernel.org>, "bp@alien8.de" <bp@alien8.de>,
	"rppt@kernel.org" <rppt@kernel.org>, "baolin.wang@linux.alibaba.com"
	<baolin.wang@linux.alibaba.com>, "dev.jain@arm.com" <dev.jain@arm.com>,
	"surenb@google.com" <surenb@google.com>, "nhuhuan@google.com"
	<nhuhuan@google.com>, "will@kernel.org" <will@kernel.org>, "hpa@zytor.com"
	<hpa@zytor.com>, "mingo@redhat.com" <mingo@redhat.com>,
	"nico.pache@linux.dev" <nico.pache@linux.dev>, "baohua@kernel.org"
	<baohua@kernel.org>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "ziy@nvidia.com" <ziy@nvidia.com>,
	"vbabka@kernel.org" <vbabka@kernel.org>, "tejavojjala@google.com"
	<tejavojjala@google.com>, "ankur.a.arora@oracle.com"
	<ankur.a.arora@oracle.com>, "linux-mm@kvack.org" <linux-mm@kvack.org>,
	"akpm@linux-foundation.org" <akpm@linux-foundation.org>, "kas@kernel.org"
	<kas@kernel.org>, "dave.hansen@linux.intel.com"
	<dave.hansen@linux.intel.com>, "ljs@kernel.org" <ljs@kernel.org>
Subject: Re: [PATCH v4 1/6] mm/highmem: introduce copy_mc_can_batch() and
 __copy_mc_pages()
Thread-Topic: [PATCH v4 1/6] mm/highmem: introduce copy_mc_can_batch() and
 __copy_mc_pages()
Thread-Index: AQHdgW5Nnh0dp5rib0qD3HLSIuRHC7dMQOoAgAPd14A=
Date: Sun, 6 Dec 2026 14:48:10 +0000
Message-ID: <d070009c356f7c7093555f1950efff19197285bb.camel@amd.com>
References: <20261201-batpagecopy-v4-1-dd82a573e573@amd.com>
	 <20261204034522.302814-1-jiangtianfeng@linux.alibaba.com>
In-Reply-To: <20261204034522.302814-1-jiangtianfeng@linux.alibaba.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN9PR12MB5259:EE_|SA1PR12MB999085:EE_
x-ms-office365-filtering-correlation-id: 39be70ca-f08a-4cf4-ec21-08df53a7f2e9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|7416014|23010399003|376014|18002099003|22082099003|20052099010|38070700021|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261009223027099003|4143699003|11063799006;
x-microsoft-antispam-message-info:
 L1lSA4mx5ys/doIEcRYmRVZW32dyL+rBBWWKJsuasqB7OYgR/HFDArqPcS441vfc4jEvDIE1KK6jTb7VusfwntZqsi5PMIqibDEdnY0IiE+b1Tg16/Wfrzgs3Cya7afntc2YjPXACzj8+Nv/rvtTQWjoRidk8ywhHqourDu83pN5Ts7kwGu8VLUpddWvNNarOSbmfSawL/3arFxpbQfYLJ0fbQaecz2PD1v2SuWsPA8o9x0FOUlQ2K8epp/uwvP3Wce3wXcCz5ncp5GQAYIg3D1ZEHx4JceYmM26ccLOKUkGJsiWDZ2c2iXXRAQcZSR6OJtjaxjwEMvIkIwXAbxl5W/tBqnc8FfZ4ixUK7L8NHYcILINmdFqBwn54yz+LDBcT/P8o6gVcQYzzNMELSKp4UzVNWOryRrBR95bhOoObu3a4ZUDV3dOO360g/u7CVAljjh5drNfNP2qf6dD+AFkr+yJKL+mwPR/u90rQmLA+6FQ7zdzzARjUJ9uhN9BuppfllrR3nenZTL/CLcNonN2SsQnTE4szL663iBRQ+LP64L7mjbL7hI3mHRXwmK7FjthixhN+8eWBjO7mbr87a3d+QhEn10DO82K/HTJJaii8SPger7APt2ohsI4Eyf82rn3xWwYvieP/eJ5Jso277wqiFYWe5M3utc0DvbQnOOKiio=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR12MB5259.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(7416014)(23010399003)(376014)(18002099003)(22082099003)(20052099010)(38070700021)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?cFJEVkpFaVdKRHY4RGpIU2lDdlJtdTY4RnFURkZsd2gxVm5SWnNGV09MMzYx?=
 =?utf-8?B?NHhvREYzbmVtVU5NZkdqVks2NG4yN3VNZmFPMWxIempGanNtNGY2ZzJVclpQ?=
 =?utf-8?B?ekRuMEs0M09KUzBpQllEeWJaLzA3dkttMFZjT0pNaGRHRm03Qi9Qblp3R2pI?=
 =?utf-8?B?K1ROMTRrOW02bVlybU04RitnMWp3cGpRVjYrOStXc0FkSkJCdU9FMWNUYm5v?=
 =?utf-8?B?NWNlN3dxbTd4V2NadjVHeGp1RzVPRE9zSU5JR3RmUy9aTGlPZXVpN0hURWpM?=
 =?utf-8?B?cGJIeXNqVGJQeWY5Z01ocUNMbnE3OGJhL25CODMrYTd5WTlBeE9BWW56TzlI?=
 =?utf-8?B?RDRYSFNmTTJNZ3BnZ29RSmxNcXdERVZLWnRPSVQ2SVFMUlhZeGl6Rlg4aDEy?=
 =?utf-8?B?a0JlNmtzTm1GL1gzdUtZRUZDekVYR1lUY29vcU95YXBzMGFvcVlLVVc1REVY?=
 =?utf-8?B?ek1zQ1hidU1zLytmY0V4cnFjNG5tcmswSEhWMU5xUlRWVFRrdXRiQk12T0xZ?=
 =?utf-8?B?am0rVDF5Tm5ZVURYUFU5NUpFRktqZU1YZWgrOUZ1a1FhUlBXcVh0TEwzcjM4?=
 =?utf-8?B?N1lMUCtqL1lCcm9aRUw0YVFqbENhWUJ5dFZ0ZC9nK2I3bXcwazh1S1hkNno3?=
 =?utf-8?B?M2RmUVpveDBzVVFYTGMvTDhCdTBYc3VxTlh4MWdjWkttcmtLKzZoeW8rcWtR?=
 =?utf-8?B?ZmFadVp5cWJ5RjdHOHRCaXF0bXpURUJ0SWVleUVyeUVPcWFWSC9FbCtOUmFL?=
 =?utf-8?B?UjNCNGFmQ2d3OUJsQS81MkUrbE5wNnFuS1hnZnpMRmp0YUtpeG5qQ1BsUFNE?=
 =?utf-8?B?L3FPVm9xSzdPKzF3RnhHVGNSN0hJdXduS2FRSlJlVXY0SHlobjFvNXBjTHcv?=
 =?utf-8?B?bWtPL1VkRndIS09WUTdVV1ZLZ1RuRFE3NXhPRFBNZTc0UGFWS25QWXpiZENH?=
 =?utf-8?B?blUwTnFlWWk3Slc2N3ZRYzVvTUg4QVFlUDI0OWpHYi80MGpmQSttSWhMS1Zs?=
 =?utf-8?B?SGhxaFhhWTdIbjU0MnZRK2RxQkFnM00rUVExUC92MkZBT0lwYW9lWDdIMGFS?=
 =?utf-8?B?NXI5RHJiVm9Sd0hUNzM1R0thWGV3MUJMd01BTnpydTZPT3FoVnA4WnJpbVlD?=
 =?utf-8?B?dWo5SjJMTk84V3ZCeVNGNkNUVUZmcmhPTTFrb2gyeEdzdktQS2piaDI4bjdy?=
 =?utf-8?B?MDJlYVh3bFlJR1pGa3RlRlZWRW5DUFE1bXhmOUtwZi81eVM2MG5DT2F5RVBz?=
 =?utf-8?B?V3hnN29EQ3pXZFV2dFp3RW0vbmVlZ01xLzZKcUJ0UWJvcktubXVUVlRZb3Z4?=
 =?utf-8?B?eU9NTVVDWVA0TEt3R2J5dzBhTklUYzQ1c041UHpKdVQ3dWtVUDQ0dm9aZFhW?=
 =?utf-8?B?VlRrQ3h1aEt5cEE3dk84c3M2ZFliRmlBS0pLbmNBRm1YaEdnaEN0UVFvMm5h?=
 =?utf-8?B?MWdzbVVVeE8vdERYZm5mdm5SN1dTZVl5aTZKd0xyV2JsR3RzbjJJZVJwMmJu?=
 =?utf-8?B?dDV1RkxuZ1JtN2JUaTk2R3p6SWxxRGo3NWZEK0ErbG5aOVI4MDIyKzBnTzZO?=
 =?utf-8?B?UFdaR3pFdUw2WWZpNEFzR21Sbmh0RmRhdW5EdG5nWUMzdi85K3RteWNCMWd1?=
 =?utf-8?B?cHAzNDNlaUw4dnZ4Y1ZSbzhGcmJqTmV2bVF2U0lwVmwvb0ZQU0p6MHVYdVVS?=
 =?utf-8?B?TC80Y0pmY0tYYlU0STlSbGxqMlRoZk93dzV1SmdodGsvcm5KcmNQVCtyd2o5?=
 =?utf-8?B?WHZYckNvY0I5eHp1OHVHbWNkNEZuUXJwSGlNM3BtYjdyRWJEUGtxK0MyMEpO?=
 =?utf-8?B?cWUrcjloM1lQd3RrbUJ3aWRQTEE5MWQxY2l4cGRaNHIwc3IyWUFpd2NjS2dX?=
 =?utf-8?B?VlNJMjV0MUx0T210ckh1dXdrQ2crN29ndHd6WUMrMzkvVUxBRlpIaGk1MHlX?=
 =?utf-8?B?bDRmTGpqeHFDU0YwR2lRcUZqZFpwL2IzNzJYVGZaL3M3UHpaTWJlK1paU1c3?=
 =?utf-8?B?eUxQdlk1UHp5eklXRVZxNEIvQlVzemVHelpsL05lQ2tMaXk5N2tDMnNLaGox?=
 =?utf-8?B?cHFEVzNiWGwwdWpWeW1xLzlscUhIMHRnUFRIajI2SUt6OEJKM3dlT2RwQXRM?=
 =?utf-8?B?NnhCY1VHaFg4MzlhbitpczFLemplcnlLeDNpUWJMNWNvZ0tQOGQxU1RsY2hL?=
 =?utf-8?B?K2VpSzJaNXNRaFp3aSs3OWVnTFhMR3IxQVVmMGV4RURpV2w4S1l1cEFibHl5?=
 =?utf-8?B?YTBCeCtrS0loUEkwc281OTdtcWZTM1JUTUhmdS9lblo3MGwrUzRiaGhpSlpX?=
 =?utf-8?B?M1NiSXo2QStLNCs0UjBwcWNNTEdIQmYxdmJFNjNJNmgvOElXMGlhZz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <9CF804688B0C9B4589B2B6BA7DDF5CF9@namprd12.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN9PR12MB5259.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 39be70ca-f08a-4cf4-ec21-08df53a7f2e9
X-MS-Exchange-CrossTenant-originalarrivaltime: 06 Dec 2026 14:48:10.9771
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: l24N0rZMh263AfwLLCI6Q0OnW7IjZ8w/ZYlvPMXWtdcDXMkyF1ORc5fkNg7eCPMW0BEN98vvSgQnFi4U1pMO7g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB999085
X-Rspamd-Queue-Id: B3F07140006
X-Stat-Signature: k1c3ya8rm8yj8if65k9sju8ofx647y3c
X-Rspam-User:
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796568495-16717
X-HE-Meta: U2FsdGVkX1909SCcAxSqV+8UD4pmIPzg3OWU1TIT5lEtUkX0PJ9sPos/xCoK/QpHjwso0vR8KILmSzWW+f4a72EsMEa01GleSEazCJrRVV8wHlWuUmK2fNhOrOa6kfrZdE/AjiGQhHPMlzldtnqGPJd25rV8sS7RBk9f+rDEQeUXky2yigQzl4gb5NwKEvUmgnBBK3C84FKQYHQoCV/EVEm3T7RBLFlmrLZGOBWSQt+uyOqUykv95+QGhGkw7pvHHlAfXUgKsckMeldIx9q3DppJv5yTQDILsQfmkQqwyUr+Dzi11uTU00+qjmDwCdTu+InXGTPicokzNwCBbHSx5PRMTKmvUfVcPqFcNZ18fRlu+PbwbYKQUU3NmrY0uDilSZuejmUz+zoptRsF+W6aQZzFFXF8qeXlNDTFXieTGry9jkumMh2i2vw+FcKft3qxThwGQMZu4aNQSshVKYLVyOpPQ9cHZ9MbzrCjeuoA9GqBUsSHdnDH+oqMBl46YMOA0ZTq5oFuqu64Ef0VjtD0cP/RdWepzAzvifwvUNScu8G/ajedKeGmf1TLvoBueX0LQKt0iThOhKdeHkXBv0z5BGeh2Fg8Yc4up5IqjArpJmjf33Hx6WhNu3MOzNWZcufC/3k0IaWj++Qz88kTK+4zFiy4Zd6m01ypet7C55Awr7cHKjNTYiW6OObdR5ppoqlbufP+RcOA8eICKLFbcc7uZcqFMs+hV6kGHD3StklQ1j3fOiJ5UXyLWamoV74n6LVVxkurjfdVKDYBDXU4pawapIfpE3zQcvNY925AQmORuhVo+zqIL2fZfxUKnib26ZT1fj3Iq0T/aq3Y4V+wYcFbUCnuhWcFwh94IGOWIySG47LCo19WYVfRKXwpl7Wo6fN2Pvqez0bPq2f9qsllDW9IqjE7IW3siWc6meQW2D8ZtfwC/qqFOB9VuaZokHmiNLWlbFedb42V+CVRm7aqLdD
 Hh1BLwpO
 YK2z0EFAscHGwP4u512lUF3VPLB/f9OBt2pgVAWulOsd1t8HLHoMaZoS4+XsBZQ6AGjRMrgkXwJDb5rFVdsEB0/0WOnTITg7BVIb6TXPetwBtch3FvvhWBrRwJrgyAxAKjL7FSLASkJsTaUPHJ+ydYiX+gjN/J+QF4lkzK6ibbb8V8NVdS/Wr/ncH6k9Y4KEe33dD0rIJmudD8e7ndgJIHJqPdZ4YnXFx9GiL0ZJgxgEfVj2cjQZ3ydFV0znaaL1rMP9+m1nZVz3SA8hktvnlJfOLKtn+qCD0F97Z/LoEOBT4cned6Dm//BnsSv3vXorbYnU5C+PuRBbrQyjq0+x1ofMZ4rjp2MddkIzbOlVPABNtOc0sXi5vZ7Ol6CmdqliBF8tUuRfPtnu/7xm6hXi5QHO26wvX3Q5kSyJLjzUi1LX/qR4I4uwwF5E7I8zFQhWv26BxOanF3/C7xjNym8P1joOqgsFJXEpA6lq8gp29W39PKuo2hIcZ/8Q9Y+zIxg95QdhVijzYkBWuUxQ7KTTuTCYZQzZdu8hBcd6ixfluGfbO0zGjO3BLI3LhYUo6SHX8y2mwQlSCZnBNFUHjm/Ugt2OCpAqOoUQ7jmbT62KlrtOlQcv6qn0bB5+9qOXitPQNvI+q8Ju+CzCvxNbHat2/pw60uG9F9fy3CVpU1X4PUpySQHus68KapGJGyb8BUdaIzzyK1ipAsIWZYGz8waiq4joshnlwvQsWDNk/drPgLQwLQZBu1IeQPjyrQphnISZ1DL4Ttu2yACtmkhYtFjOT9PaEIlGPEKyK+l2nhARG17EVNRfF9aAmXaSA0aneiHhdFkfnVgZTIm9xQXwrEw4mKKTGk2uS2C3XSGgK95PjvBqUviZIX80lXZq+KQNVP8kEB8C2X69jN3Rl6fPF12XJMCC6KnLpiLO6hgOl+qi6+pGajh7/MK5sT78IzwpxBStvirbx0B9ZGrx24BEvMV2QhnyY/TVZ
 7GLCKO72
 /Wa50iVWS6c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCAyMDI2LTEyLTA0IGF0IDExOjQ1ICswODAwLCBKaWFuZ3RpYW4gRmVuZyB3cm90ZToN
Cj4gW1NvbWUgcGVvcGxlIHdobyByZWNlaXZlZCB0aGlzIG1lc3NhZ2UgZG9uJ3Qgb2Z0ZW4gZ2V0
IGVtYWlsIGZyb20gamlhbmd0aWFuZmVuZ0BsaW51eC5hbGliYWJhLmNvbS4gTGVhcm4gd2h5IHRo
aXMgaXMgaW1wb3J0YW50IGF0IGh0dHBzOi8vYWthLm1zL0xlYXJuQWJvdXRTZW5kZXJJZGVudGlm
aWNhdGlvbiBdDQo+IA0KPiBIaSBTaGl2YW5rLA0KPiANCj4gPiBBZGQgY29weV9tY19jYW5fYmF0
Y2goKSwgd2hpY2ggdGVsbHMgd2hldGhlciBhIHBhZ2UgcmFuZ2UgY2FuIGJlIGNvcGllZA0KPiA+
IHdpdGggYSBzaW5nbGUgY29weV9tY190b19rZXJuZWwoKSBjYWxsLCBhbmQgX19jb3B5X21jX3Bh
Z2VzKCksIHdoaWNoDQo+ID4gZG9lcyB0aGF0IGNvcHkuDQo+IA0KPiBUaGVyZSBpcyBhIHBlbmRp
bmcgaW50ZXJhY3Rpb24gd2l0aCB0aGUgYXJtNjQgY29weV9tYyB3b3JrLiBJIGFtDQo+IHByZXBh
cmluZyBhIHJlc3BpbiBvZiBSdWlkb25nJ3MgdjE1IHNlcmllczoNCj4gDQo+ICAgaHR0cHM6Ly9s
b3JlLmtlcm5lbC5vcmcvYWxsLzIwMjYwNjE4MDkyMTI0LjM5MDEyMzAtMS10aWFucnVpZG9uZ0Bs
aW51eC5hbGliYWJhLmNvbS8NCj4gDQo+IFRoZSByZXNwaW4gc2VsZWN0cyBBUkNIX0hBU19DT1BZ
X01DIHdoZW4gQUNQSV9BUEVJX1NFQSBpcyBlbmFibGVkIGFuZA0KPiBwcm92aWRlcyBhcmNoaXRl
Y3R1cmUtc3BlY2lmaWMgY29weV9tY19oaWdocGFnZSgpIGFuZA0KPiBjb3B5X21jX3VzZXJfaGln
aHBhZ2UoKSBoZWxwZXJzLiBDb25zZXF1ZW50bHksIEFSQ0hfSEFTX0NPUFlfTUMgd291bGQNCj4g
YWxzbyBlbmFibGUgdGhpcyByYXctcmFuZ2UgZmFzdCBwYXRoIG9uIHByZWVtcHRpYmxlIGFybTY0
IGtlcm5lbHMuDQo+IA0KPiBZb3VyIHJhbmdlIHdyYXBwZXJzIGhhbmRsZSBLTVNBTiBtZXRhZGF0
YSwgYnV0IHRoZSBhcm02NCBoZWxwZXJzIGhhdmUNCj4gYWRkaXRpb25hbCBzZW1hbnRpY3MuIFdo
ZW4gZW5hYmxlZCwgdGhleSByZXNldCB0aGUgZGVzdGluYXRpb24gS0FTQU4NCj4gaGFyZHdhcmUg
dGFnIGFuZCBjb3B5IE1URSB0YWdzIGFuZCB0aGVpciBwYWdlL2ZvbGlvIHN0YXRlLiBUaGUgdXNl
cg0KPiB2YXJpYW50IGFsc28gbWFpbnRhaW5zIHRoZSBkY2FjaGUtY2xlYW4gc3RhdGUgbmVlZGVk
IGZvciBsYXRlcg0KPiBpY2FjaGUvZGNhY2hlIHN5bmNocm9uaXphdGlvbi4gVGhleSBxdWV1ZSB0
aGUgYWN0dWFsIHNvdXJjZSBwYWdlIHdoZW4NCj4gZWl0aGVyIHRoZSBkYXRhIG9yIE1URS10YWcg
Y29weSBmYWlsczsgdGhlIGxhdHRlciBmYWlsdXJlIGhhcyBubw0KPiBjb3B5X21jX3RvX2tlcm5l
bCgpIHJlc2lkdWFsIGZyb20gd2hpY2ggdG8gZGVyaXZlIGEgUEZOLiBUaGUgcmF3IGZhc3QNCj4g
cGF0aCB3b3VsZCBieXBhc3MgdGhlc2Ugb3BlcmF0aW9ucy4NCj4gDQo+IENvdWxkIHdlIHNlcGFy
YXRlIHJhdy1yYW5nZSBiYXRjaGluZyBmcm9tIEFSQ0hfSEFTX0NPUFlfTUMgd2l0aCBhbg0KPiBl
eHBsaWNpdCBvcHQtaW4sIGZvciBleGFtcGxlIEFSQ0hfSEFTX0NPUFlfTUNfQkFUQ0g/IFRoZSBL
Y29uZmlnIGhlbHANCj4gc2hvdWxkIHN0YXRlIHRoYXQgc2VsZWN0aW5nIGl0IHJlcXVpcmVzIHRo
ZSBhcmNoaXRlY3R1cmUncyBwZXItcGFnZQ0KPiBoZWxwZXJzIHRvIGhhdmUgbm8gYWRkaXRpb25h
bCBzZW1hbnRpY3MgYmV5b25kIHRoZSByYXcgY29weSwgS01TQU4NCj4gbWV0YWRhdGEgYW5kIHJl
c2lkdWFsLWJhc2VkIHNvdXJjZS1wYWdlIHF1ZXVlaW5nLiBUaGF0IGRlc2NyaXB0aW9uIGlzDQo+
IG9ubHkgYWJvdXQgcmF3LXJhbmdlIGVxdWl2YWxlbmNlOyB0aGUgb3JkaW5hcnkgY29weV9tY190
b19rZXJuZWwoKQ0KPiBjb250cmFjdCByZW1haW5zIHVuY2hhbmdlZC4NCj4gDQo+IGNvcHlfbWNf
Y2FuX2JhdGNoKCkgd291bGQgdGhlbiBjaGVjayBBUkNIX0hBU19DT1BZX01DX0JBVENIIGluc3Rl
YWQgb2YNCj4gQVJDSF9IQVNfQ09QWV9NQy4geDg2LTY0IGFuZCBwcGM2NCBjYW4gc2VsZWN0IHRo
ZSBuZXcgc3ltYm9sIGFsb25nc2lkZQ0KPiBBUkNIX0hBU19DT1BZX01DLCBwcmVzZXJ2aW5nIHRo
ZSBmYXN0IHBhdGggY292ZXJlZCBieSB0aGlzIHNlcmllcy4NCj4gT3RoZXIgYXJjaGl0ZWN0dXJl
cyByZXRhaW4geW91ciByYW5nZSBoZWxwZXJzIGFuZCBjYWxsZXIgY29udmVyc2lvbnMsDQo+IGJ1
dCB0YWtlIHRoZWlyIGV4aXN0aW5nIHBlci1wYWdlIGZhbGxiYWNrLiBObyBhcm02NCBleGNsdXNp
b24gaXMgbmVlZGVkDQo+IGZvciByYXcgYmF0Y2hpbmcuIFRoZSByYW5nZS1vcmRlciBjaGFuZ2Ug
YW5kIGl0cyBmYWlsdXJlLW9yZGVyIGVmZmVjdHMNCj4gcmVtYWluIGEgc2VwYXJhdGUgcmV2aWV3
IGl0ZW07IHRoaXMgb3B0LWluIG9ubHkgcHJldmVudHMgYnlwYXNzaW5nIHRoZQ0KPiBhcmNoaXRl
Y3R1cmUgaGVscGVycy4NCj4gDQo+IFRoaXMgc2VlbXMgcHJlZmVyYWJsZSB0byBtYWtpbmcgYXJt
NjQgZGlzYWJsZSBQUkVFTVBUSU9OIG9yIGRyb3BwaW5nDQo+IHRoZSBnZW5lcmljIHJhbmdlIHdv
cmssIGFuZCBsZWF2ZXMgcm9vbSBmb3IgYSBmdXR1cmUgYXJtNjQgcmFuZ2UgaGVscGVyDQo+IHRo
YXQgaGFuZGxlcyBpdHMgdGFnL2NhY2hlL2ZhaWx1cmUgc2VtYW50aWNzIGV4cGxpY2l0bHkuIHg4
Ni02NCBhbmQNCj4gcHBjNjQgd291bGQgcmV0YWluIHJlc3BvbnNpYmlsaXR5IGZvciB2YWxpZGF0
aW5nIHRoZWlyIHJlc3BlY3RpdmUgcmF3DQo+IGZhc3QgcGF0aHM7IGFybTY0IHdvdWxkIHZhbGlk
YXRlIHRoZSBwZXItcGFnZSBmYWxsYmFjay4NCj4gDQo+IFdvdWxkIHRoYXQgc3BsaXQgd29yayBm
b3IgdjU/IEkgdGhpbmsgdGhlIHNlbGVjdG9yIGFuZCB0aGUgeDg2L3BwYw0KPiBzZWxlY3Rpb25z
IGJlbG9uZyBpbiB0aGlzIHNlcmllcywgc28gdGhhdCBhZGRpbmcgYSBuZXcgQVJDSF9IQVNfQ09Q
WV9NQw0KPiBhcmNoaXRlY3R1cmUgY2Fubm90IHNpbGVudGx5IG9wdCBpbnRvIHJhdyBiYXRjaGlu
Zy4gSWYgeW91IHByZWZlciBhDQo+IGRpZmZlcmVudCBvd25lcnNoaXAgb3Igb3JkZXJpbmcgZm9y
IHRoZSBwcmVyZXF1aXNpdGUsIHBsZWFzZSBsZXQgbWUNCj4ga25vdyBzbyB3ZSBkbyBub3QgcG9z
dCBjb21wZXRpbmcgdmVyc2lvbnMuDQo+IA0KDQpIaSBKaWFuZ3RpYW4sDQoNClRoYW5rcyBmb3Ig
Y2F0Y2hpbmcgYW5kIGFsZXJ0aW5nIG1lIG9uIHRoaXMuDQoNCkluc3RlYWQgb2YgaW52ZW50aW5n
IG5ldyBLY29uZmlnIHN5bWJvbCBBUkNIX0hBU19DT1BZX01DX0JBVENILCBob3cgYWJvdXQgSQ0K
cmV1c2UgX19IQVZFX0FSQ0hfQ09QWV9NQ3tfVVNFUn1fSElHSFBBR0UgY2hlY2tzIHRoYXQgeW91
J3JlIGFkZGluZ1sxXT8NCg0Kc3RhdGljIGlubGluZSBib29sIGNvcHlfbWNfY2FuX2JhdGNoKHZv
aWQpDQp7DQojaWYgZGVmaW5lZChfX0hBVkVfQVJDSF9DT1BZX01DX0hJR0hQQUdFKSB8fCBkZWZp
bmVkKF9fSEFWRV9BUkNIX0NPUFlfTUNfVVNFUl9ISUdIUEFHRSkNCglyZXR1cm4gZmFsc2U7DQoj
ZWxzZQ0KCXJldHVybiBJU19FTkFCTEVEKENPTkZJR19BUkNIX0hBU19DT1BZX01DKSAmJg0KCSAg
ICAgICBJU19FTkFCTEVEKENPTkZJR19QUkVFTVBUSU9OKSAmJiAhSVNfRU5BQkxFRChDT05GSUdf
SElHSE1FTSk7DQojZW5kaWYNCn0NCg0KVGhhdCB3YXkgYmF0Y2hpbmcgaXMgb25seSB1c2VkIHdo
ZXJlIGl0IGlzIHRoZSBnZW5lcmljIGhlbHBlciByZXBlYXRlZA0Kb3ZlciB0aGUgcmFuZ2UsIGFu
ZCBhcmNoLXNwZWNpZmljIENPUFlfTUMgY2FzZXMsIGZhbGxzIGJhY2sgdG8gdGhlIHBlci1wYWdl
IGxvb3ANCndpdGhvdXQgaGF2aW5nIHRvIGtub3cgYWJvdXQgYmF0Y2hpbmcuIEl0IGFsc28gbmVl
ZHMgbm8geDg2IG9yIHBvd2VycGMgY2hhbmdlcy4NCg0KSWYgeW91IHByZWZlciBhbiBleHBsaWNp
dCBBUkNIX0hBU19DT1BZX01DX0JBVENIIGluc3RlYWQsIEknbSBmaW5lIHdpdGggdGhhdA0KdG9v
LiBMZXQgbWUga25vdyB5b3VyIHRob3VnaHRzLg0KDQpbMV0gaHR0cHM6Ly9sb3JlLmtlcm5lbC5v
cmcvbGludXgtbW0vMjAyNjEyMDUwMTI0MzUuMTQwNjI1NS03LWppYW5ndGlhbmZlbmdAbGludXgu
YWxpYmFiYS5jb20NCg0KLS0NClRoYW5rcywNClNoaXZhbmsNCg0K

