Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7ABAC606A339
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 15:57:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qvJ9ZvX0
Received: by kanga.kvack.org (Postfix)
	id 393EE6B05B0; Wed,  9 Dec 2026 10:57:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 345246B05B1; Wed,  9 Dec 2026 10:57:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 20D6D6B05B2; Wed,  9 Dec 2026 10:57:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E9D446B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:57:47 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id DC339803EA
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:57:46 +0000 (UTC)
X-FDA: 85524900132.20.2A9B2BC
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011065.outbound.protection.outlook.com [52.101.52.65])
	by imf23.hostedemail.com (Postfix) with ESMTP id ACB5A14000E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:57:43 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=qvJ9ZvX0;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf23.hostedemail.com: domain of shivankg@amd.com designates 52.101.52.65 as permitted sender) smtp.mailfrom=shivankg@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796831864;
	b=rjzk2nerFlpEJaaNQzNtg26TYQmZuMNimMY1OB42oPr3iOg3VPJM3JploBmouuBdiuOEeX
	69rRKzfkHJ621c89RShVdlOEaJNY0yaDqWCkExIsWwARqIHmob2TSX65QC6S8GWbuoZe7t
	ySnXE4UGkOsdnrTVxLd3cGKb17JbbjM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796831864;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hVOIXZa466VMlORNkSd4LRMn6jxfJ24Gzz3omwO4728=;
	b=KMNfCPPJuckRrpLgvfVrYw8oLU31x35EvY9KXD8wg0e4ywzG2xqbY33kXqmeOxYLuOhIrx
	czBoFO4jIJU+5QjAYvsz03bLdzzVsXV+KnV4NUwQge1MNnuGalln1O7uF/+jn9V1rSfXzu
	TVK3z15wT2PRrD2k7MC27J/WT3HoU/s=
ARC-Authentication-Results: i=2;
	imf23.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=qvJ9ZvX0;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf23.hostedemail.com: domain of shivankg@amd.com designates 52.101.52.65 as permitted sender) smtp.mailfrom=shivankg@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fQ9SB1y6IljwjEn6IaJ1Y8IeL9vwjH53Pv97RzZGe2hCjvitZzyroDcP/Rc5x+iq5ohsc9UCN5nfXyTAhdnXo9U24UZoeS+05B8a+spVDrMuV50miEQdNCyLVDDFqVE/1ihqDqiE9HW49x+MLgLadZSY9wggsn3jtrVsy5P2ABpkR9IR3Lh5MT1bIoHHJEaHHaIm4IZ9U0EDbcMzfEzCvL8XohkAhSr5i4fig+qqDBqS39SUM/CQJ40KWkP7BM4YyV3ciG6uqrCcVgPw88Id7WwRsM4gjkF80mgDnd0vFe9cOSHZMn9iCcWzfFMwSeOCVjlk6I+1AlSEb3b0yP18UQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hVOIXZa466VMlORNkSd4LRMn6jxfJ24Gzz3omwO4728=;
 b=qK4nLvV5cWl5EOPL2Grgd4nsOb9E3x1C21ivEmP26ee303meHYT/rsUj5ScOgXdPphcwbZwxyMQR29S/5yZ06LPGdyBl/Gx8BAosu4M0xEUnxNNr6z0Qe/n5UbSuz+mK5AD+wZ7yaIHSYmxNaesVmZ8fR2qdLqVDyB+ioe0XSKy8X1QN9MAHoo8d63yzkCtZh8AdUynntcXnELw57lb/k4AOWvyoUZb2rtTCwGPsdDShWn7C8Xl9gyvElBD+GAQv7b26yGIhfN86EnAnLZ4xyB4p1kq4eJncuzFtPRJDBtK36k4QUJBAXed7Yo5N/HPb6nhpUBRBUsMMUD94PwMy/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hVOIXZa466VMlORNkSd4LRMn6jxfJ24Gzz3omwO4728=;
 b=qvJ9ZvX04LkHVtxlgDdct3/zTovtx1n1CefcpKlS3YUy7Xocprz+1Wy+JE0rA+3fo2B79qGBdSy2lGk9bR1VFw300vISs7QSaeykvXfmrrGWmQSkkH4M8sE6BthfLBDzCq4BCpdjW+54rBsBafhDRtv8eH5FFciT7w0c8YoafNQ=
Received: from BN9PR12MB5259.namprd12.prod.outlook.com (2603:10b6:408:100::17)
 by CH3PR12MB8996.namprd12.prod.outlook.com (2603:10b6:610:170::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 15:57:40 +0000
Received: from BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed]) by BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 15:57:40 +0000
From: "Garg, Shivank" <shivankg@amd.com>
To: "qiuzhiteng@hygon.cn" <qiuzhiteng@hygon.cn>, "david@kernel.org"
	<david@kernel.org>, "akpm@linux-foundation.org" <akpm@linux-foundation.org>
CC: "huangsj@hygon.cn" <huangsj@hygon.cn>, "byungchul@sk.com"
	<byungchul@sk.com>, "dave.hansen@linux.intel.com"
	<dave.hansen@linux.intel.com>, "ying.huang@linux.alibaba.com"
	<ying.huang@linux.alibaba.com>, "matthew.brost@intel.com"
	<matthew.brost@intel.com>, "liuyibin@hygon.cn" <liuyibin@hygon.cn>,
	"xhao@linux.alibaba.com" <xhao@linux.alibaba.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-mm@kvack.org" <linux-mm@kvack.org>, "gourry@gourry.net"
	<gourry@gourry.net>, "ziy@nvidia.com" <ziy@nvidia.com>, "geshifei@hygon.cn"
	<geshifei@hygon.cn>, "zhongyuan@hygon.cn" <zhongyuan@hygon.cn>,
	"wangfengyu@hygon.cn" <wangfengyu@hygon.cn>, "wujianyong@hygon.cn"
	<wujianyong@hygon.cn>, "joshua.hahnjy@gmail.com" <joshua.hahnjy@gmail.com>,
	"apopple@nvidia.com" <apopple@nvidia.com>
Subject: Re: [PATCH v8] mm/migrate: don't batch the TLB flush when there is
 nothing to batch
Thread-Topic: [PATCH v8] mm/migrate: don't batch the TLB flush when there is
 nothing to batch
Thread-Index: AQHdh/YEkgxeuzfWtUq62F0NXUIy/Q==
Date: Wed, 9 Dec 2026 15:57:40 +0000
Message-ID: <e8bc564d1a274e97c8ad8d862f0d2c3b314c7e61.camel@amd.com>
References: <20261208034810.2845727-1-qiuzhiteng@hygon.cn>
In-Reply-To: <20261208034810.2845727-1-qiuzhiteng@hygon.cn>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN9PR12MB5259:EE_|CH3PR12MB8996:EE_
x-ms-office365-filtering-correlation-id: 51cb7fb0-39f6-4f84-8bf3-08df560d2726
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|11063799006|261009223027099003|38070700021|22082099003|18002099003|261026140227099003|56012099006|261028144727099003|10067099003|261021121427099003|261022105027099003|261026121527099003|261102123227099003;
x-microsoft-antispam-message-info:
 f7MbxhB24Nlt+G/ttlYJgiB1geDyaDasT5wgz0meGN+ADX2KFa+7XwLhkn5MiqllipJwSBUMFl+4vJCFEw0C5L+DX/Cr1HvZlzX12elrZRsWjw29pYqH8IKlxoS9SzKnmfOuIYM/A8GMPHFOeLkDJjkAJY4KqIXLwgMr7tkfscfuANDk1pPsKZQElJH6LKXPJpvhLR7JQnBMdV6KJPD5otLhZBqqmqC9SGZ/DD06fvpuMa4k4SuUY0nEoZjq9oPapas977ZirG1FgPFu7TW70F6oIR8AoOliSUYCRWQcSX5h3O/BemWzzxU2WKM8bZHskRGcdWoXc+5TOyNQQ2ugcvxEwKw7AB0zakjFyVqXta/OivKohJ0FBA3UQPHac4+7y6wX8wo5wS9pAk8ulAOO0cO3I+7vRcfyVqQyF+wSIPmEP8SmiFUjoWGob3li7VM2p+t2iSmSRrQDxOdYaqMDr9EArxQ4wz4B8dt9qkCGmhC3E8rdYsujs0n9z5BIQyv7yHbViYHYVvQoEDZ4uMEf3cd2Q3K/2pfZES1xMNPoNV39Rd7ww47beqUW4hRSDcBhjUGaEozS/dvL4ZUYStprYCJcVrRtIQznsfaghScsI7/jXPbbDkUQ1qFqz8XQw5iadJXka+Pn0GSwWiszArukJ2fjd3W1PwJSIJKnE9AgDvhPnfh70X/tY71xmGDwx6nlXD00MAKMxJdNzpUbadtO8figSb1M1yU/1rk9DTINzK4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR12MB5259.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(11063799006)(261009223027099003)(38070700021)(22082099003)(18002099003)(261026140227099003)(56012099006)(261028144727099003)(10067099003)(261021121427099003)(261022105027099003)(261026121527099003)(261102123227099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?L0tJTEcreU04NFFVUVExdjhnZFpLbWFsTHY1ZnRuZ3kwbExjVTEvNUlTbnNu?=
 =?utf-8?B?MGdIZmZQSnEvK0pBQit1M2NYRzFkL0V3UXE1aG9aNU5RZlorL0tMQ09ZcmlC?=
 =?utf-8?B?bHUwUE5FS3NKU1J5VlMzTW5pY2VCcXVVVkJHaUx2d3dkL0lGeFh0aEh2L0JT?=
 =?utf-8?B?NXd2STNza29oMWZCM0VQc2c2elEwTGpIa0l3RXhRaEk1UmozWko5cFhvSm1O?=
 =?utf-8?B?NXp1eDkzMCtJN1RyK05PVG4xUnB0cVhoQmpFcDhhWmRqRWU1Ymlqd0dlYldw?=
 =?utf-8?B?Qm40UnJkbDZJM0JoYXVpQTBsa2tPOHNxTE1zdGRvRUlTSC96b1c5ZVEzbzJR?=
 =?utf-8?B?WXZvQllyMmp2TDBiU205RmZERTBkUFRiOTZSNmZyZmQvSjRVUjZXWS9tNVFl?=
 =?utf-8?B?L29oR3c5dmNQZ2xtUnRwZHZZNEgrYWw2VGprNjhqU0xnVTk0U0dFcFVZVlQx?=
 =?utf-8?B?WUxHSG1RZjFwRHU2YkJISEJ0cGhBb0dzb0x1SkM3a00xV2F4SW9sb0FuOVZI?=
 =?utf-8?B?UEYrd2xLcVA1cEZrMkVzQUxFTEtuUURWQXNMNzF6WTZ5MFpHRjM1RGY0NnBU?=
 =?utf-8?B?eGJJdzRBanRRT1E1eTFZTUpiTUlGVmNtZ1ltTzJyWjdlc0ZVbDc4bVprdC9I?=
 =?utf-8?B?RHF3UGhOeUhCYXQyK2NUYWhyVVdsdllPZ3psbThpeXloTGJKOHkvQ2hqbGNB?=
 =?utf-8?B?aFdPQlB4WkxsU2pGRnR6V2F2clNEWi9haUFZZjgyRDJJbThNY3RCSGllMERv?=
 =?utf-8?B?ODRUU3pOME1zQWdvQUVBQ0VvL094Zkt4OVNZQnU3eXVuQ3haZUZ4ZElxVjl0?=
 =?utf-8?B?UnlSVmdNTUtMWlk0NDc0ZXVVRzcrcERBNXo0eExUWWFBQmo2bXB1N0trRDBN?=
 =?utf-8?B?eXNvanBqVUptdzRIMWM3ajZxRS8wVHFlbzIrbm1nMTRFYmhyMzkxRFNUY2ta?=
 =?utf-8?B?MnpDdHZqWWZNVVp3WVVUSC9nekllRVJJaTdHb2F3VjdIOFBoUTNnTjZvNUlw?=
 =?utf-8?B?Z3U0OGpiQXdWd3ZBbzFYcnFJNHdWbmE5cUlscE1sNTA1UEFSdFpRV2lKRHBX?=
 =?utf-8?B?Snc1Sm5wbHFWQkwxVW9NMWRRbndnWTBXRy9kR2dNVEdZcTZtWVJwQm0rRTY2?=
 =?utf-8?B?aWpad2VGem03ejU3MmpjRmdUSUEvNzBLaXluclppUHMwU1lJUkNUZFNPQTRK?=
 =?utf-8?B?NmpJaVl2ZU0rSnZEcTJFT0t5U1hBZlFkN2FIWlRNakF6MGFzeFZXd3gvK1Zu?=
 =?utf-8?B?KzFIdDBWZUpDYlFyVGROcytDYVh5MXZNVFdPT0F5cjZFTkZpdnExMy9paEdn?=
 =?utf-8?B?TkVNZEhObGhyOHRzSUcwWnl5bEVMTGEyV3o0QUN4SGNTNmdPRy9OcHl4L3hD?=
 =?utf-8?B?VUJkR1d6dHNKR3dNR1g0R0l6UUMrckJGSkErcmg3U0RQdEpFTjZSSUV3N3hs?=
 =?utf-8?B?TzhSdHlINGpvRzZyYzEvQk1nNHpvSFRMajJVeUdXTFhyUk10Sm80UzBqTVMx?=
 =?utf-8?B?aXAxT1ZvNlBMQjFhS210bHhrVmcxNFk2Z0JrdUMvYXg1RXBvUmdhMmxRRDZx?=
 =?utf-8?B?SzJ1clFHeDJLVjRPbnFwZXJkQTgyZUZZU1VDZGd5OGVHNDh2QmVEdnhSL2Rv?=
 =?utf-8?B?ZzNtdW1oanliYURjQTkyQzhjSTFXeG54UEcrajJZeXFZSmZmZDA2S3JVc3Mw?=
 =?utf-8?B?cm02cFlwNmdqcmI0SU1TSlM4Tms4UDNHU0ZxaGk3UXhOSUZaSGE4anBTQ3lD?=
 =?utf-8?B?dFFnMXNMYWwrdXB5alhDTnVGWDVWa0M4UFJ1akdPdEl2NFhXU2g2NFNienlZ?=
 =?utf-8?B?c3JTaEZESFljRjk3b3M5NnF6eWh0M0ZBd0FnbGp2VmcwZEE4aEM0ekpXNy8z?=
 =?utf-8?B?UnEydmxYZmVnYjJBb1AvTFJDenQ4ZW1IVjNGNm9mZVExMm9RTWErYUM0R3h1?=
 =?utf-8?B?ekN6TWEyZEpqaVVmZE5JTUhDcWs2Q1M3WDhPWU00N2pMd3poKzJxK2lwT1BK?=
 =?utf-8?B?cU5NS2w3WEZPdVlGODJiMng2YmNzRFNkbEg3K2FCNjdNU1pWYlJwOUMzNHNl?=
 =?utf-8?B?ZEhnTjRaZlFmU0gyY1l0cGMvdHg4aytqQmhkSWdqUVhhS2pLWlA1ZFNGNEM4?=
 =?utf-8?B?VGNOaE15NzIvbVpwTnlvVEp5Zk9CWS91VFVuZzRSckxkOGpWNHdGNUtCRzJY?=
 =?utf-8?B?czhKU1pFbmc1Qk9LUUkyRGtvaUlieitWY0FMZWJsc0pwMisrdlQ0bGRoVUUy?=
 =?utf-8?B?Mlg3dWxGV2tQbUVzR0tGOW5IVGRHdVluSmIwNU13WDBEM0c1MFp0eVJueC9q?=
 =?utf-8?B?aG5FQWJwZTFNUm5XWi9SUHN1Mk9UOFBjN0hNblF3ZGZ4ajdTV3lYZz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <0292E78AC6048844A6ED9D72CA05F8E0@namprd12.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN9PR12MB5259.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 51cb7fb0-39f6-4f84-8bf3-08df560d2726
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 15:57:40.1081
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: e9PNdtrXoIIvf44wB1AL0c3CSW6gZ9J/8kMAI0xikL2lHySnB0ay//S/3wvYkMDZ2Q0tlw5NKmJ14p1rTdNJfQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8996
X-Stat-Signature: rrqcw1gceasd1jrc1mo3hfiudepta4w3
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: ACB5A14000E
X-Rspamd-Server: rspam01
X-HE-Tag: 1796831863-213231
X-HE-Meta: U2FsdGVkX1/nbwD1SVCJaivKyjRTSMCsLjJ7s9qY9h0EQ+rq/IA2/rANl9F81nZIoGF9cJb9cVukZL+FUBRIrnwn4Ura5ulHEA3/wudzfmlfEMeZK5o/DMHicrwTcSdjucd7zp+4S838gQydpzXz+QZGF98a65TfJF8mgMR6PM2j1xTJ6oMY8CQZZ/iEtB+A7IlQ1I3TDpZBeeBkG8MoAaY3jEifqqZtmk5jfABZ00nO/WAlViOo/O37Z4shu9jeQXkcHUtsSdI7pAqCOmzRpNRTHohKYBvlkV11R+z0N+jd356Ny+PuvQqGXqMhbtj8AWFiy07LLNfTo4diNc6bjyeQqgKBGCfUrd9fvAr1Kx/fUXu2ctqsBuMlrIDoLotuiEp4dsKbjn5oZ8Sy2hn+0Tt8iQpd91p0j1NOmZr2Gm1H2q+9bStwiLEY91iREWS3hiWTZO4WKa9A1adFD17FCgZmE6XlKUteMbY1gcr70QKOtCUGMcCC12cQqiYok2Q724FiNM+JwhHJRF1Po5m3y2NrigA2OK+4Wrr1EfYLU1Y4v7R2IZqBa/eg4O/zHO29Js6Z07pu47anb+pfue01kvBkN0T8B3H6i5StTdQCC43UR46l7NuS8TzgluC6sb+ABkjeVEyNx7/Prk3c2DiZ9W5SIStZF/SLz/KTQlwnr+FhHE90oj9GJ6LCuXYX/C9SbtYmsmMjeqcCeqIAi3/U+Y8zAOotlZFmdKCa2D7Gw5zaK+fAk8kYlIi1c3yAILBQB/qzEhyj/34pgSSDcuIvAQszb5qo1GaY1dh8jD1w9OzhCv3iNK2V4dWuteATcBQkUZPw1+qiQjHH4uJLr6ZtF0nCbESQGvxyfPX221Ni7I/ApEKFGea97avjQDSWi2Z9kcqwEv5fijVYrqJoKiQbkJaCaOfMzbLD8dhTIXnX4YRv9Ibxtrbk+QCWufrAJbWc6X3stlfpAruR+rvGaDk
 p79v/hiI
 QXlnHEslgdqItWPhF/ILQjpXYnXG+dO6IAggpqt8Z/BW+MPT9QD8xdVstoeyTXrm0m3mveEgMHMD9/Nv87wAWnTGjqNLj0gCzl2kavVime53GSUN20JtYKOABqZx69eXg956BhgzMHfpRoc9bJ6xohGAswnnM2MEALW/IEZSEZjPVz3JUJoUSu8HY8G5Txu+aYBB4sbRIHormSL72kb7054bKlAEYo0L13OXNyfhxbpba07croa04lyUjAm+akNCsYPLm/5LgENkEo5WkusBUGRRnUBu8bVswrZqjJthwbhUK+p4PTnitT+RAmX4MODAHfI1KzJtKpDD91mKa+1VR8kmJeDjdkHJSKGhsL70mUmbDL7ac678rvzzgPw4IwsyvQl3yjnL1ZsQ2//ZudDjhbc4aI7p4EhVsEu1Emmgjc8A9xFCvuC8Tdg/Cryf3LadHQ9EPgoAx7ZGB6FrngkPwaD+L81yrMNDERM+SreV63AeaXStx+WE3VBA0S3slba0uSl/gyLf/xeFHDBtEEKG9wh95OFeVMesUgG1g+5lBfRC4b++4lNBaO5uT+G1F9LCYGAbunnJuluXm8tD9NO5pvBiOq7WKjlWlW+HHmR+NEG+uPtszGNFj/45Xycr6p6rZ+ijzIlGULFJaoLk5dfmFNFM9/QMQyNBoSEKmH+dZijomIm/7PkB28FNDqBPPSC2V5tOZT5kuo5RojmUpBlYiFaPOQzyhTf2++z/ve/c2TYLHsdsmLw6OwyNIUba1hXLygS38hGrxTF5RnoH3hdHUvnc6J028gDt9jIICLAy2f2bGPagXPdAv10UICdldDqcZH5kdoaerxNcZZoS7MpOlUMDqholXSdYlqkxHwDW7ku+EavyzslHdwl3QjpUTUmZAxgKMYUa4ojphKPs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCAyMDI2LTEyLTA4IGF0IDExOjQ4ICswODAwLCBaaGl0ZW5nIFFpdSB3cm90ZToNCj4g
TlVNQSBiYWxhbmNpbmcgbWlncmF0ZXMgb25lIGZvbGlvIGF0IGEgdGltZS4gU2luY2UgY29tbWl0
IDdlMTJiZWI4Y2EyYQ0KPiAoIm1pZ3JhdGVfcGFnZXM6IGJhdGNoIGZsdXNoaW5nIFRMQiIpLCBh
c3luY2hyb25vdXMgbWlncmF0aW9uIGhhcyB1c2VkDQo+IFRUVV9CQVRDSF9GTFVTSCBldmVuIGZv
ciB0aGVzZSBzaW5nbGUtZm9saW8gbWlncmF0aW9ucy4gRGVmZXJyaW5nIHRoZQ0KPiBmbHVzaCBj
YW4gbGVhdmUgdGhlIG1tIHdpdGggYSBwZW5kaW5nIGJhdGNoZWQgdW5tYXAuIFRoZSBuZXh0DQo+
IGNoYW5nZV9wdGVfcmFuZ2UoKSBjYWxsIGluIHRoZSBOVU1BIHNjYW5uZXIgY2FuIHRoZW4gZmx1
c2ggdGhlIHdob2xlIG1tDQo+IHRocm91Z2ggZmx1c2hfdGxiX2JhdGNoZWRfcGVuZGluZygpLiBD
b25jdXJyZW50IG1pZ3JhdGlvbnMgY2FuIHNldCB0aGUNCj4gcGVuZGluZyBzdGF0ZSBhZ2FpbiBh
cyB0aGUgc2Nhbm5lciB3YWxrcyB0aGUgcGFnZSB0YWJsZXMuDQo+IA0KPiBSZXBlYXRlZCBmdWxs
LW1tIGZsdXNoZXMgY2FuIHByb2xvbmcgdGhlIHNjYW4sIGxlYXZpbmcNCj4gbW0tPnRsYl9mbHVz
aF9wZW5kaW5nIHJhaXNlZCBmb3IgbG9uZ2VyLiBPbiB4ODYsIHB0ZV9hY2Nlc3NpYmxlKCkgdGhl
bg0KPiB0cmVhdHMgUFJPVF9OT05FIFBURXMgYXMgYWNjZXNzaWJsZSwgc28gbWlncmF0aW9uIG11
c3QgZmx1c2ggdGhvc2UgUFRFcw0KPiB0b28uIE9uIHRoZSB0ZXN0IHN5c3RlbSwgd2hpY2ggbGFj
a3MgSU5WTFBHQiwgYXJjaF90bGJiYXRjaF9mbHVzaCgpIGRvZXMNCj4gYSBmdWxsIFRMQiBmbHVz
aC4NCj4gDQo+IENob29zZSB0aGUgdW5tYXAgZmxhZ3MgaW4gbWlncmF0ZV9wYWdlc19iYXRjaCgp
LiBGb3IgYXN5bmNocm9ub3VzDQo+IG1pZ3JhdGlvbiwgcmV0YWluIFRUVV9CQVRDSF9GTFVTSCBp
ZiB0aGUgY3VycmVudCB0YXNrIGFscmVhZHkgaGFzIGENCj4gYmF0Y2ggdG8gZmx1c2gsIGV2ZW4g
aWYgaXQgY292ZXJzIGFub3RoZXIgbW0uIFF1ZXJ5IHRoYXQgc3RhdGUgd2l0aA0KPiB0cnlfdG9f
dW5tYXBfZmx1c2hfcGVuZGluZygpLiBJZiBubyBmbHVzaCBpcyBwZW5kaW5nIGFuZCBvbmx5IG9u
ZSBzbWFsbA0KPiBmb2xpbyByZW1haW5zLCBvbWl0IFRUVV9CQVRDSF9GTFVTSCB3aGVuIGZvbGlv
X21heWJlX21hcHBlZF9zaGFyZWQoKQ0KPiBpcyBmYWxzZS4gVGhpcyBsZXRzIHRyeV90b19taWdy
YXRlX29uZSgpIGZsdXNoIGEgcHJlc2VudCBQVEUgZGlyZWN0bHkuDQo+IEtlZXAgYmF0Y2hpbmcg
d2hlbiBtb3JlIHRoYW4gb25lIGZvbGlvIHJlbWFpbnMgb3IgdGhlIGZvbGlvIGlzIGxhcmdlDQo+
IG9yIHBvc3NpYmx5IHNoYXJlZC4NCj4gDQo+IFRoZSBiYXJlLW1ldGFsIHJlc3VsdHMgYmVsb3cg
Y29tcGFyZSB0aGUgYmFzZWxpbmUgd2l0aCB2NSBvbiBhIHR3by1zb2NrZXQNCj4gSHlnb24gNzQ0
N1YgKDM4NCBsb2dpY2FsIENQVXMsIDEyIE5VTUEgbm9kZXMpLiAgQm90aCBrZXJuZWxzIHVzZWQg
dGhlDQo+IHNhbWUgdjcuNC1yYzQtYmFzZWQgbW0tdW5zdGFibGUgdHJlZSBhbmQgdGhlIHNhbWUg
dHdvIEh5Z29uIGRpZSBhbmQgTExDDQo+IHRvcG9sb2d5IGZpeGVzLiAgVGhlIGJlbmNobWFyayBj
b21iaW5lZCBwb2ludGVyIGNoYXNpbmcgYW5kIGFsbG9jYXRpb25zDQo+IGFjcm9zcyAzODQgdGhy
ZWFkcyBvbiBhIDEyMCBHaUIgYW5vbnltb3VzIHdvcmtpbmcgc2V0IGJhY2tlZCBieSA0IEtpQg0K
PiBwYWdlcy4gIEZvciBlYWNoIHNlZWQsIGJvdGgga2VybmVscyByYW4gZm9yIDE4MCBzZWNvbmRz
IHdpdGggTlVNQQ0KPiBiYWxhbmNpbmcgb24gYW5kIDE4MCBzZWNvbmRzIHdpdGggaXQgb2ZmLg0K
PiANCj4gICAgICAgICAgICAgIFRocm91Z2hwdXQgKG1pbGxpb24gb3BlcmF0aW9ucy9zKSAgICAg
ICBUTEIgSVJRcy9taWdyYXRlZCBwYWdlDQo+ICAgICAgICAgICAgICBiYWxhbmNpbmcgb24gICAg
ICAgYmFsYW5jaW5nIG9mZiAgICAgICAgICAgYmFsYW5jaW5nIG9uDQo+ICAgc2VlZCAgICAgICBi
YXNlICAgICAgICB2NSAgICAgIGJhc2UgICAgICAgIHY1ICAgICAgICAgIGJhc2UgICAgICAgIHY1
DQo+ICAgMTAxMyAgICAgIDE3LjQxICAgICAyNy44OCAgICAgMjYuODUgICAgIDI2Ljk4ICAgICAg
ICAgMjA3LjUgICAgICAyOS44DQo+ICAgMTAxOSAgICAgIDE4LjQ2ICAgICAyOS4xMiAgICAgMjYu
NjAgICAgIDI3LjA4ICAgICAgICAgMTk5LjcgICAgICAyNi4xDQo+ICAgMTAyMSAgICAgIDI1LjU3
ICAgICAyOC4zMyAgICAgMjcuMDggICAgIDI2Ljg1ICAgICAgICAgMTgxLjAgICAgICAyOS4xDQo+
IA0KDQo8c25pcD4gDQoNCj4gYmFzZS1jb21taXQ6IDIzNzYyYTYxNzRmN2MxODczNjJhNTFlOTU5
NjkzYTczOTcwYzQzYjMNCj4gDQoNCkhpIFpoaXRlbmcsDQoNCkkgdGVzdGVkIHY4IG9uIGEgMi1z
b2NrZXQgQU1EIEVQWUMgWmVuIFN5c3RlbSAoNjQwIENQVXMsIDIgTlVNQSBub2RlcykuDQoNClRo
aXMgQ1BVIGhhcyBJTlZMUEdCLCBzbyBJIGFsc28gYm9vdGVkIHdpdGggdGxiaT1pcGkgdG8gZ2V0
IElQSS1iYXNlZA0Kc2hvb3Rkb3ducy4NCg0KV29ya2xvYWQ6IDY0MCB0aHJlYWRzLCBvbmUgcGlu
bmVkIHRvIGVhY2ggQ1BVLiBUaGV5IGNoYXNlIHBvaW50ZXJzDQp0aHJvdWdoIGEgOTYgR2lCIGFu
b255bW91cyByZWdpb24gb2YgNCBLaUIgcGFnZXMuIEFsbCBtZW1vcnkgaXMgZmlyc3QNCnRvdWNo
ZWQgb24gbm9kZSAwLiBUaHJlYWRzIGFyZSBwYWlyZWQgYWNyb3NzIG5vZGVzIGFuZCBzd2FwIHJl
Z2lvbnMNCmV2ZXJ5IDIwcywgc28gTlVNQSBiYWxhbmNpbmcga2VlcHMgbWlncmF0aW5nLg0KDQpU
TEIgbW9kZSAga2VybmVsICBNb3BzL3MgIFRMQiBJUlFzL3J1biAgVExCIElSUXMvbWlncmF0ZWQg
cGFnZQ0KaXBpICAgICAgIGJhc2UgICAgMjUxMyAgICAyMS4wTSAgICAgICAgIDQuNDgNCmlwaSAg
ICAgICBwYXRjaGVkIDI1MjQgICAgIDguME0gICAgICAgICAxLjU3DQppbnZscGdiICAgYmFzZSAg
ICAyNTM2ICAgICAwLjAyTSAgICAgICAgMC4wMA0KaW52bHBnYiAgIHBhdGNoZWQgMjQ5NiAgICAg
MC4wM00gICAgICAgIDAuMDENCg0KV2l0aCBJUEkgc2hvb3Rkb3ducywgSXQgY3V0cyBUTEIgSVJR
cyBwZXIgbWlncmF0ZWQgcGFnZSBieSBhYm91dCA2NSUNCnRob3VnaCBUaHJvdWdocHV0IGRpZCBu
b3QgY2hhbmdlIG1lYXN1cmFibHkuIEFuZCBiYXNlIG1lYXN1cmVzIG9ubHkNCjQuNSBJUlFzIHBl
ciBtaWdyYXRlZCBwYWdlIG9uIG15IGJveCwgYWdhaW5zdCB0aGUgfjIwMCBpbiB5b3VyIHJlc3Vs
dHMsDQp3aGljaCBwcm9iYWJseSBleHBsYWlucyB3aHkgdGhlIGxhcmdlIHRocm91Z2hwdXQgZ2Fp
biBkb2VzIG5vdCBzaG93IHVwDQpoZXJlLg0KDQpSZXZpZXdlZC1ieTogU2hpdmFuayBHYXJnIDxz
aGl2YW5rZ0BhbWQuY29tPg0KVGVzdGVkLWJ5OiBTaGl2YW5rIEdhcmcgPHNoaXZhbmtnQGFtZC5j
b20+DQoNClRoYW5rcywNClNoaXZhbmsNCg==

