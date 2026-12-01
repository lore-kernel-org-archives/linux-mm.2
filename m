Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D1C1C606A33B
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:46:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=YHV6ngqu
Received: by kanga.kvack.org (Postfix)
	id 038246B05B4; Tue,  1 Dec 2026 04:46:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F2A816B05B5; Tue,  1 Dec 2026 04:46:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DF1F66B05BD; Tue,  1 Dec 2026 04:46:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 6E7906B05B4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:46:12 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 076A5120DC1
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:46:12 +0000 (UTC)
X-FDA: 85494933384.04.D6261A9
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012028.outbound.protection.outlook.com [40.107.200.28])
	by imf05.hostedemail.com (Postfix) with ESMTP id EB6BC10000B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:46:08 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=YHV6ngqu;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf05.hostedemail.com: domain of shivankg@amd.com designates 40.107.200.28 as permitted sender) smtp.mailfrom=shivankg@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796118369;
	b=liJGxtfuInec2ooglU5CYGFl9EDLv1RlddOTgr2VdV1TONpqJtRJrpxxU+wbNmdzqz4H4k
	LXLyWOugug8ZX4UN+zcePxU3V7F8HxUcZAvHDnr1OmZtJyTqCgspm6Nk4rcNvFDU2883nQ
	DNKav1DDrOerMBsQUj+duRnpQaB/qtA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796118369;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XHwqxFuM05sj+Mgp2U3en6D1692ZGddj5YTqc7BSudI=;
	b=fqMexa/lY+WNRSJNpUpsylNp6C1KhXfGG4NcKOnUDoge/ba1VzJVWQEhKWQ/P0IEY+NUr7
	ksD3q94DqVNVVykhaLtw/0f1mFMfOdkC5rSbQ7/XgxIKeQvi7RAq4zgcPoB6WGFKYXtur+
	v7Lxl7I++/WHLunXVE2doqVPLiZHzAc=
ARC-Authentication-Results: i=2;
	imf05.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=YHV6ngqu;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf05.hostedemail.com: domain of shivankg@amd.com designates 40.107.200.28 as permitted sender) smtp.mailfrom=shivankg@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ujdjh/8SLlCXpH8ncfwI0KtcXg61VUY8yitel/m5d25SGC2mkDQ0gphJvTQdFMTkgHzIkul7qmnYVo7X+Vb/QhH3oDOSWCD0gLCwkhlwbkwHAmADLeIT4jp3BTMZ4E1giSWsa+5/JfRHcKpom2LfXvzQ8+77WRbhq3mGuLyRDHGLzjMN/g6PKMuztNEAQiADqVVFs1YAwLrQwypmMcnokDqQDa73lcoaYmS85Fopytch6qEgkQwIGesummhlkEhHVR5yJKZKtAO+Y7pgh24f+zZkGZgLcMi4/CVa45cb0jRwYRYEArLdhxV5CxlI11K19SkIPfVNY1wW+wz7v9QPjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XHwqxFuM05sj+Mgp2U3en6D1692ZGddj5YTqc7BSudI=;
 b=SZ6yaxs3Udlp8qErl1NLS3kmw0yJXzK7N13dBOyy8s+cFEox6NgjcmHc9PBFZpf5IB88VrlwYgCITuKy6vtyEDIizXPxx7qVX0874Aa9rtubHqQe6eROm8waK60xC43akEZYabPqVbJqJ1xCnMHRA/owvjN19xLiD76lr2jeGSppo4+giZFk/N2Ca2/ptIPlUZIe/IbGZKeYJDtOy053BFOwN1Xk+/iX5B7zSH9JShO2gvQR4GJheNmzQDp9/NoQhm7PtyFAqU+O8TwXc2PjV3lqsHiWtCSy3rGtUkn9oSkl397YsSJ/86qImS/VJ2YzVsKovDUjUJ5T8Mf/G2YXUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XHwqxFuM05sj+Mgp2U3en6D1692ZGddj5YTqc7BSudI=;
 b=YHV6ngqukzgNfy7/B+Nz3tuoGUUKhoV1liuHE+0oTk7ojX0h3oZrBmGE8DZ4FawuBXj/mcwKb4TAfHULv+m4xQgUtrdRRBlLht9U7MlJWC6qzx0D4EQSkFQvwnjUEAsR6XqGBERgEWa2eMAuOmoCTcuPnwjhn5L0Z9puffgh/Xs=
Received: from BN9PR12MB5259.namprd12.prod.outlook.com (2603:10b6:408:100::17)
 by CY8PR12MB7217.namprd12.prod.outlook.com (2603:10b6:930:5b::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 09:46:04 +0000
Received: from BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed]) by BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 09:46:04 +0000
From: "Garg, Shivank" <shivankg@amd.com>
To: "ravis.opensrc@gmail.com" <ravis.opensrc@gmail.com>
CC: "ying.huang@linux.alibaba.com" <ying.huang@linux.alibaba.com>,
	"riel@surriel.com" <riel@surriel.com>, "usama.arif@linux.dev"
	<usama.arif@linux.dev>, "david@kernel.org" <david@kernel.org>,
	"mhocko@suse.com" <mhocko@suse.com>, "joshua.hahnjy@gmail.com"
	<joshua.hahnjy@gmail.com>, "rientjes@google.com" <rientjes@google.com>,
	"kinseyho@google.com" <kinseyho@google.com>, "kmanaouil.dev@gmail.com"
	<kmanaouil.dev@gmail.com>, "lance.yang@linux.dev" <lance.yang@linux.dev>,
	"weixugc@google.com" <weixugc@google.com>, "liam@infradead.org"
	<liam@infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "gourry@gourry.net" <gourry@gourry.net>,
	"jannh@google.com" <jannh@google.com>, "Rao, Bharata Bhasker"
	<bharata@amd.com>, "byungchul@sk.com" <byungchul@sk.com>, "rppt@kernel.org"
	<rppt@kernel.org>, "dev.jain@arm.com" <dev.jain@arm.com>, "surenb@google.com"
	<surenb@google.com>, "fvdl@google.com" <fvdl@google.com>,
	"matthew.brost@intel.com" <matthew.brost@intel.com>, "rakie.kim@sk.com"
	<rakie.kim@sk.com>, "harry@kernel.org" <harry@kernel.org>,
	"apopple@nvidia.com" <apopple@nvidia.com>, "ziy@nvidia.com" <ziy@nvidia.com>,
	"vbabka@kernel.org" <vbabka@kernel.org>, "linux-mm@kvack.org"
	<linux-mm@kvack.org>, "ljs@kernel.org" <ljs@kernel.org>,
	"linmiaohe@huawei.com" <linmiaohe@huawei.com>, "akpm@linux-foundation.org"
	<akpm@linux-foundation.org>, "joannelkoong@gmail.com"
	<joannelkoong@gmail.com>
Subject: Re: [PATCH v3 0/3] mm/rmap: batch the unmap of large folios during
 migration
Thread-Topic: [PATCH v3 0/3] mm/rmap: batch the unmap of large folios during
 migration
Thread-Index: AQHdfYv+t6pVMGPrNEeWmPwbbof5d7dHEFqAgADmGoA=
Date: Tue, 1 Dec 2026 09:46:04 +0000
Message-ID: <ce3acf3fe914950ad80fb66e14b3f2864f405cd6.camel@amd.com>
References: <20261126-migrate-rmap-batch-v3-0-4112998fb472@amd.com>
	 <20261130200227.82773-1-ravis.opensrc@gmail.com>
In-Reply-To: <20261130200227.82773-1-ravis.opensrc@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN9PR12MB5259:EE_|CY8PR12MB7217:EE_
x-ms-office365-filtering-correlation-id: 36624467-05f2-44b3-9817-08df4f8feaa1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|7416014|376014|23010399003|1800799024|4143699003|22082099003|18002099003|11063799006|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021121427099003|261009223027099003|261102123227099003|38070700021;
x-microsoft-antispam-message-info:
 0hNOogx9sFZIK+cv6N7zJw5Cz2Xw0WYbuWoZmY5hEbL6CdjMoVEKAEdlCFh+GP3V6tgbIJ6zGZLtC3qrn7FzSRd5LyO+BboqPzxbceUcVEgHIqLzfpfzkoRoXy5Ylhn76hyAM6+WRETPSlOpS8BMEQ/7/n9VhkMX2biQPWj5Xi+d1mCvizyhz4cHIv5+JTSdWmMpppgDRJS+qWcai7A0hBCRLIsALJSgHAdhgAKQmvvjfgVd6rrQIR/MIySxDSdulR6QbF7nAbvHhFSNeO+GGl7phMrxKx3jj7vjQsXIaZ0sCqKGwJTYL3vrop2QQTZ4QAziBimUWF4xBM3J4GQHeZqRbRGGbL9Hudke8pBp/KeC5dL8bn26bI+3Od6k52aCOs22PqUNr7FXn6T/j04X7l9PRafxZZFzGfsKGnKI0eC1r5SN/mITE+1IzHC2GoiH4J1H8zr2nwpGkDMKloDqafHBW3t0nZCisI2kFPaiuqG0cneGpoAatlz/7L5Esq8lKiRBSkgl9JRuUYezPIk8av9i/v+wOoDf3GfZqKCcQAzdZvE75Iao3XqtnFSH3wPoO9Lgv5yPeGELj9VMGgJtvHb1GBoVHqjUR37oVwrMppKy0AOYL6ElXJtUyJhFzFsixi+t6fXZOMhxxLKPME0ag1OmdUtfpIeRRcDO/TbD9I6AirAGTel9+4slT0ZOq/MVJ+mNJQpxNlRkVYJoSarqIlsJhvBM9MdRegPwFfc+XJg=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR12MB5259.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(23010399003)(1800799024)(4143699003)(22082099003)(18002099003)(11063799006)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021121427099003)(261009223027099003)(261102123227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?bkVRQnlRYnlwa3FGV2VWdFFjalBIS2J5bk5BaXJXdGJXUVUxR1FSdlJSbFlN?=
 =?utf-8?B?bThhbDhSNFFzbEZlaGQ5OC94UmttejdJcEpHcVVyTXpHNnJDNWZSWldldmg5?=
 =?utf-8?B?MFJPYm40dHFqcGNnZWo4Z080NWJJT0VTQ0ZLK2VhcTVNWXZXZnUwemZlQnNn?=
 =?utf-8?B?cDFzUitrNHlwaGVkWlBJa2VjcndXSTZKZTg3RXJkWDhva2N2OU1ZUlJzUW5j?=
 =?utf-8?B?K2ZiSVdKWis5elh0NHBIMGs4bk5ramdkNXkvdGh4SHI2MmtMK09UNVJxSit5?=
 =?utf-8?B?ZnVhMlRXUjhQckViZmZvRC8xcDlDb0Z1NWgySnBkMjlTbVVrQWZhRDB6VVpB?=
 =?utf-8?B?bEwwb1c2bDQxeVNaWVZjTlNLeFJDZmFNUytpL1pkcDFEc1BndE1tcS82QzNp?=
 =?utf-8?B?WHJSd3IrK2FqeFJTUW4zcS94Qitpc1NITFZDMEZPZy9QdXJUcTRkNEZUbnhy?=
 =?utf-8?B?TUxEaTlja01vM09mU0ZkeW5GbG5jOXJmU2YrZTl0V0NuV0lPcFhCSGEzMzBH?=
 =?utf-8?B?clBjclQvWGIreUlrMEhlc3ZyeEkwN2tqREw5RVBaZzJWT0RzN1pvQnhadm94?=
 =?utf-8?B?OC8zd2JOTkJwdUY4QS9oNDRteDd0TU5HWW5VS3lsZUY1emFzMXpBMWVJcG9Q?=
 =?utf-8?B?NGJyeVlPZ2gwSWJCMk8zVTlWUmR2Tldra3ZZWGVCOGt6cXc0M1FlMm1nMlpD?=
 =?utf-8?B?aHV0MmtkS0NLRGM2YUc3emR0VitKN09VZHo3WWJFMTNSOFRDSjlkNThsRVdM?=
 =?utf-8?B?QU5JQng5WE5IOGU5bWIwSTJDWHpDdVF1SlByYU11WFVOY2NaREFlamdXTHlF?=
 =?utf-8?B?Z3Y0UGpBOFpMb2Q3UWpNWERhL2dsUTE3cVBEeWIyc3JRNDFzZGtwcXRvSmx2?=
 =?utf-8?B?YWpmWXE2Nmp0a0dMUDJyVm9SVkpndU9JelRMUVR1eWw5WXVTTXJDMFZmZlBN?=
 =?utf-8?B?NFBPNjhSRXhDdlFkOW5qWkk5S1NJdUpxNkRPNjFlMnc3MFdvWFh1QjVKdHdw?=
 =?utf-8?B?cENNYlMzOSt1NFo5SThLTVdkMVBUUmRLTEJHV1ZOZnQyNThOckovZEorUmZZ?=
 =?utf-8?B?clVaSGd3cnNKTTZSaTBBSlZ4clU1MUVqVlBVbTlQQ2NDTldYejJxL2l3UzBN?=
 =?utf-8?B?UjdKQi8rU1d0b01KemsraklCOTNmUitSTDNaWlo2di9wSzBrQUkxRUlqS3lC?=
 =?utf-8?B?ci9YYVVUeXhwbS8wSTlNbnBsV0xORVkwZjM2Um4rUmIrL3FpTnFNM21FQ3Rq?=
 =?utf-8?B?SzZIYXZmLy9aWHM5R3UyUjgvbVVIeDc2QlBHRU9Sb1F1dTQwS3hkenlIdkJJ?=
 =?utf-8?B?VGJNOTBWb3IrSFhPNGNlUXp5SWpqM1JTYkxxMExobExaLzNFMGdzZlBRK1Aw?=
 =?utf-8?B?MTNlNnJicEdiMHNnV1BrK2pPMEJ0ZmxZNGJFOVprblp2YjFBOFJEa2NoZUdK?=
 =?utf-8?B?blZYeEZPUzBaNytPRFZtLzBFd05tbGcvNWQxMWxHUlQyTVpML2VqWTJPM2h5?=
 =?utf-8?B?TGwrZnUzaTFUWm1nRDlhZVBvaVpRU1QzV1ZjdWMxQm5lazBHV2kra3d0K25J?=
 =?utf-8?B?NUFZdGhNR054UklaQll4dW1YbzdpMis4RElSQkZhV2hXNmtJZXlvVVE4dVpl?=
 =?utf-8?B?VEpEaE10eFJJUUcydnlwbkl2VnB2ZzdlZGdYOC9vWDIwSkdZUDZ4MlZGWVVp?=
 =?utf-8?B?SXNKclBmZjNCSDZlTXZSM2gzUGFPelh4TGpBVTltNGJXOTQ3SU9tRFNreXVG?=
 =?utf-8?B?SW95UGpYVFpBNEc1dDlwTW9KbHlyM0FTaExoN08yZ2cvWnY3RjFpOEw5QWlk?=
 =?utf-8?B?Tmk1ZEZKRU5hbUFZdmRHMml5dmR2MFFaWW5WWW9NRzVoUDBacEYxeklsTGVH?=
 =?utf-8?B?OWpIYmNVQkNaRHhBOWwwQmZweWREQjFOd0NPeHk3bzdXRFlrMWRONGZZTVhk?=
 =?utf-8?B?S1BaUTlVbCtBaDJHMmpKZG91RFlVMGxMeVRNV1VlcFEyMXorRTRxQkUyajlu?=
 =?utf-8?B?ckhWRXZiQUEvR1QvMmQ3VUtzWVRCUHNjKzhSYm5tUGRxcklYcXhxSCs1Njkz?=
 =?utf-8?B?OHpCU2ZuSmNjZFgzREpMR0JsczFYcUY5SVBmcitHR3BWUkFMQjU1Z3ByRDlX?=
 =?utf-8?B?cTBaMzVHT3gwOWtHK0NBcHNPNDhUTmJiWXRmVXlEV01wUGNuV2RxenFrc2l3?=
 =?utf-8?B?dFVEeUVjYjQwejRDQ3I3S1QyMzNiR3VacEwzM2t3dzB6TXJjRVFEOUdVMkxi?=
 =?utf-8?B?Qy9zcTVvcDFkSEdISHFBUlcyMklNSHV3Z3VDUnpQVXlScmthaFMvU2tpNmZ3?=
 =?utf-8?B?cmtqMEVpUnhoNUt0aklpbmVtRTN0d2JRcjhDQWViT2ZoZWREY2hxQT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <3E01CC400D8A2B4BA630376A498D99B1@namprd12.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN9PR12MB5259.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 36624467-05f2-44b3-9817-08df4f8feaa1
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 09:46:04.4712
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 2J3FVhngnuRywz+W8Nd+F4NRysN2e3otnx7Q+Ln5aPoVx16uM6eW1Z1lEK2+NwOLcPsBtF2j87e4YOTLQcgYFQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7217
X-Stat-Signature: q4irfqfy39xwpt5n9o15wyarxyijhjw6
X-Rspamd-Queue-Id: EB6BC10000B
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796118368-186549
X-HE-Meta: U2FsdGVkX1+QXplZefnlGJgn4NuxXYtx3D+2u26iu92ahFx9lu4iNrGJJNF0t2DMTTLg0IV2YxU4Blpn5sNNbhf2GxtdSMWYhZ/7wQNyFQmg19+VJZi4IAYxtYpfAb6K3IVB60jeJUdeXO4varyZSsmy8Ub++miDd0K4f5X7PUCPJkGZqKpPZvl8sVr0LN5H1iHH0NcKsB7LQKFcTAfEZzAMOsQOBlb9EFz3kcPjfLo/D5UI3PZvoa2LiaLzCvegIRM0Ym/sekhpgaRw+qmkqPHLIMQT8Bu59mqbyIEKc2LMmNZ6wucIHPId8VnF5ZuHKIF0r+/ruoYgN4xznTtfqANg77UIxNP/yd0uFr8wokG6rdo7sfB4XMPe+NLR6qurL2hZ5fYwapJ5DEE4OHU7ZpWv6WZAxmnDxs8YIhbTb9afM2N1eGPkHVMmLL+z8GKpOKmuo3pUn4qLBjb+VeOBW5TgWbt9b9tTBLNmsvJxwPXhEhsUDdg8/Iby+uJKzXAVl34So/xlpwNSoGJ1Kq6z9fXrYp42C8BI9g1Nify6orpoOYgQ3EGrFDYl8452zcohaSoUcn62yA2k2VLaohLGuTh0UewUtZvIB142qzPgTJKcAtLu2wiFKESW7yS+QgPS+b1PP0yh3vlqKoCdNL5F/pzfT+Rby8fHO/bCrWWeOoeOJl8gWledzf+tYiEJ7lz4383uFyvXHl1RAJx1yKBL982cAwUrdl+vqz3tA9xjTviTgNEHZe6yhQwKDhjeD2lQ1E8JcKaVii1o5tZf7JYwUuFgJyv7qwJI0/40RoCe/sNIKPLm812XPL/wH6dc1eEBX2/FXRON4LtuHUvxge8fXytEfWavnOrYq4bdbfZhMvtsa2s3VtxFje09YxoVkBx+sA6zEFuoQOTgmI1k89n/zN8SPZHkdTxL+J4DSig61IuGw8Xye3iMP87vM6QeuHuGqHlvSFlJss74v3yg1bu
 jZEqpYoS
 c8uKH1MirtvG5mnZ7DZHDrjOTiXb1BbjLbKvMXgX2B3xasn1mQheyIVuSEmLRQTdh1UNk9wv/McBkKQ89Bu8Gii9CdOy/8+Je/byrzYnJap7nc1w4qGk0UTT8vpJjUuvnaBPn/oR4qX//7wh94w4Ml0qhFhkY3wPIDufOj6Wl7nRKQTfKdPdO2jxN3tL3OQV/r2Gt/PucR7fx7RUBLemrLrtbV8KSQKrLG6GZqlDya9C85Tne3x0aWFMCvfUXYVs2xhj3oql2mqs5NVbVM3laYmmbDUXPChtJjKv6/GQlJZAm+Yy3ikukqzZU3AQE/DFfIjD1G+N6iq//M9co3iRdLp15H6XdnyhYdnj8lOLR6npaTEAn4uxgqdaNktgT4KdLxXsiYFVtcEbp0PWyOpAlRqOpGoJgNLIsd7Bj5B6hDuwa0jkDVYnG9B/5+u2BmQbaMaf2VOKc3dKNo3jWi4jUE260REejnnM2pwukx07X//PXisdxBDpAux8IN/5Qt+8LG4bOGH2qFfHk8semAqug0mmSR+sP3cd8hBIKzZ+cpNQKjNmDiKEmwa0iw9K2kDCYlmsWrM/6GNy9NemNX3UXUJO7nhb6zVf31kvTtPeOb26XIXeDO6CnsbUyyqT2WU++rOL93o2Q7tPoB2BpquYH/fyXHO+Itkn9Ao0o/TkUsF2G0XQ5GxE2jVEqjnFUaq07RY76yx5t9bAOIiZZl7wU3zILVdQpIW2p8lGBmQyoPta8k1+nHNSNLNH2GqInL+5WBm5+Gbgbz1vsdxa9D/lIbnv1r0gpS7Jk8rhZO6sDvRtTXxbe8vQE1bMXjFO2dRliPmvPq/LyzCdAv1I=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCAyMDI2LTExLTMwIGF0IDEyOjAyIC0wODAwLCBSYXZpIEpvbm5hbGFnYWRkYSB3cm90
ZToNCj4gT24gVGh1LCAyNiBOb3YgMjAyNiAwOTo1MzowMCArMDAwMCwgU2hpdmFuayBHYXJnIHdy
b3RlOg0KPiA+IFRoaXMgc2VyaWVzIGxldHMgdHJ5X3RvX21pZ3JhdGVfb25lKCkgY29udmVydCBh
IGJhdGNoIG9mIGNvbnNlY3V0aXZlIFBURXMNCj4gPiB0aGF0IG1hcCB0aGUgc2FtZSBsYXJnZSBm
b2xpbyBpbiBvbmUgZ28sIG1pcnJvcmluZyB3aGF0DQo+ID4gdHJ5X3RvX3VubWFwX29uZSgpIGFs
cmVhZHkgZG9lcywgd2l0aCBzb21lIHJlZmFjdG9yaW5nIG9uIHRoZSB3YXkuDQo+IA0KPiBIaSBT
aGl2YW5rLA0KPiANCj4gSSB0ZXN0ZWQgdjMgb24gYW4gQU1EIEVQWUMgc3lzdGVtLCBtaWdyYXRp
bmcgYmV0d2VlbiBEUkFNIGFuZCBDWEwNCj4gbWVtb3J5LiBUaGUgZ2FpbnMgaGF2ZSB0aGUgc2hh
cGUgb2YgeW91ciBaZW41IHRhYmxlLg0KPiANCj4gSG93IEkgdGVzdGVkDQo+IC0tLS0tLS0tLS0t
LQ0KPiAtIEFuIEFNRCBFUFlDIHN5c3RlbSB3aXRoIERSQU0gYW5kIGEgQ1hMIFR5cGUgMyBtZW1v
cnkgZXhwYW5kZXIsDQo+ICAgYm9vdGVkIHdpdGggbWl0aWdhdGlvbnM9b2ZmIGFzIGluIHlvdXIg
cnVucy4NCj4gLSBCYXNlIGtlcm5lbDogeW91ciBiYXNlLCBtbS1jb3JlIGZvci1uZXh0IDUxOGNi
Y2NiNThlNCB3aXRoIERldidzDQo+ICAgdjUgWzFdLiBFYWNoIHJlc3VsdCBjb21wYXJlcyBpdCB3
aXRob3V0IGFuZCB3aXRoIHYzLg0KPiAtIG1vdmVfcGFnZXMoKSBvZiAxIEdpQiBvZiBhbm9ueW1v
dXMgbWVtb3J5LCBvbmUgbVRIUCBzaXplIGF0IGEgdGltZSwNCj4gICBiZXR3ZWVuIERSQU0gYW5k
IENYTCBpbiBib3RoIGRpcmVjdGlvbnMuDQo+IC0gR0IvcyA9IDEgR2lCIC8gd2FsbCB0aW1lIG9m
IHRoZSBtb3ZlX3BhZ2VzKCkgY2FsbC4gRXZlcnkgd29yZCBpcw0KPiAgIGNoZWNrZWQgYWZ0ZXIg
ZWFjaCBtb3ZlLg0KPiANCj4gV2hhdCBJIHNhdw0KPiAtLS0tLS0tLS0tDQo+IE9uIHRoZSBiYXNl
IGtlcm5lbDoNCj4gDQo+ICAgZm9saW8gfCB3aXRob3V0IHYzIHwgd2l0aCB2MyAgICB8IGdhaW4g
ICAgfCB0cnlfdG9fbWlncmF0ZSgpIG1zDQo+ICAgLS0tLS0tKy0tLS0tLS0tLS0tLSstLS0tLS0t
LS0tLS0rLS0tLS0tLS0tKy0tLS0tLS0tLS0tLS0tLS0tLS0tDQo+ICAgNEsgICAgfCA0Ljc3IEdC
L3MgIHwgNC44MSBHQi9zICB8ICswLjkgJSAgfCA0Mi41IC0+IDQxLjYNCj4gICAxNksgICB8IDcu
MjggR0IvcyAgfCA4LjM2IEdCL3MgIHwgKzE0LjggJSB8IDM1LjIgLT4gMTkuNA0KPiAgIDY0SyAg
IHwgOS4xOCBHQi9zICB8IDExLjE4IEdCL3MgfCArMjEuOSAlIHwgMzQuNCAtPiAxNS4zDQo+ICAg
MjU2SyAgfCA5LjY2IEdCL3MgIHwgMTMuMjIgR0IvcyB8ICszNi45ICUgfCAzNi4xIC0+IDYuNA0K
PiAgIDFNICAgIHwgMTAuMTUgR0IvcyB8IDEzLjU0IEdCL3MgfCArMzMuNSAlIHwgMzIuOSAtPiA2
LjANCj4gICAyTSAgICB8IDE3LjYxIEdCL3MgfCAxNy4zMCBHQi9zIHwgLTEuNyAlICB8IDAuMzMg
LT4gMC4zMg0KPiANCj4gLSB0cnlfdG9fbWlncmF0ZSgpIHRpbWUgZHJvcHMgdGhlIHNhbWUgd2F5
IGFzIGluIHlvdXIgcHJvZmlsZS4NCj4gLSAyTSBpcyBQTUQtbWFwcGVkIGFuZCB1bmNoYW5nZWQg
d2l0aGluIG5vaXNlLg0KPiANCj4gV2l0aCB0aGUgY29weSBvZmZsb2FkZWQgdG8gRE1BLCB0aGUg
YmF0Y2hpbmcgbWF0dGVycyBtb3JlLCBhcyB5b3VyIHYyDQo+IGNvdmVyIGV4cGVjdGVkLiBGb3Ig
dGhpcyBJIHVzZWQgYW4gb2ZmbG9hZCBrZXJuZWw6IHRoZSBiYXNlIGtlcm5lbA0KPiBwbHVzIHlv
dXIgb2ZmbG9hZCBzZXJpZXMgdjYsIHdpdGggZGNibSBob2xkaW5nIGl0cyBETUEgY2hhbm5lbHMg
d2hpbGUNCj4gb2ZmbG9hZGluZyBpcyBlbmFibGVkIChyZXN1bHRzIGluIFsyXSwgY29kZSBpbiBb
M10pLCBvbiBhbiBBTUQgU0RYSQ0KPiBlbmdpbmUuIE9uIHRoZSBvZmZsb2FkIGtlcm5lbCwgQ1BV
IGNvcHkgYW5kIERNQSBjb3B5LCBlYWNoIHdpdGhvdXQNCj4gYW5kIHdpdGggdjM6DQo+IA0KPiAg
IGZvbGlvIHwgY29weSB8IHdpdGhvdXQgdjMgfCB3aXRoIHYzICAgIHwgZ2Fpbg0KPiAgIC0tLS0t
LSstLS0tLS0rLS0tLS0tLS0tLS0tKy0tLS0tLS0tLS0tLSstLS0tLS0tLQ0KPiAgIDI1NksgIHwg
Q1BVICB8IDkuNzMgR0IvcyAgfCAxMi4zMSBHQi9zIHwgKzI2LjUgJQ0KPiAgIDI1NksgIHwgRE1B
ICB8IDE1LjUzIEdCL3MgfCAyMy44MyBHQi9zIHwgKzUzLjUgJQ0KPiAgIDFNICAgIHwgQ1BVICB8
IDEwLjA4IEdCL3MgfCAxMi42NiBHQi9zIHwgKzI1LjUgJQ0KPiAgIDFNICAgIHwgRE1BICB8IDE2
LjIxIEdCL3MgfCAyNS41NCBHQi9zIHwgKzU3LjYgJQ0KPiANCj4gVGhlIG9mZmxvYWQga2VybmVs
IG1vdmVzIHRoZSB3aG9sZSAxIEdpQiBpbiBvbmUgYmF0Y2ggKHY2IDUvNSksIHNvDQo+IGl0cyBD
UFUgbnVtYmVycyBhcmUgbm90IGNvbXBhcmFibGUgd2l0aCB0aGUgYmFzZSBrZXJuZWwncyB0YWJs
ZS4NCj4gDQo+IFRlc3RlZC1ieTogUmF2aSBKb25uYWxhZ2FkZGEgPHJhdmlzLm9wZW5zcmNAZ21h
aWwuY29tPg0KPiANClRoYW5rIHlvdSBmb3IgZGV0YWlsZWQgdGVzdGluZyBhbmQgbnVtYmVycy4N
Cg0KQmVzdCByZWdhcmRzLA0KU2hpdmFuaw0K

