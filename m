Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4ED86606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 04:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ocphXeWg
Received: by kanga.kvack.org (Postfix)
	id 5E2CB6B05B3; Sun,  6 Dec 2026 23:58:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5B8876B05B5; Sun,  6 Dec 2026 23:58:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 481746B05B8; Sun,  6 Dec 2026 23:58:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1DB3C6B05B3
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 23:58:32 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9E4B11608B3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:58:31 +0000 (UTC)
X-FDA: 85515981222.24.1DBCC09
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012052.outbound.protection.outlook.com [40.107.209.52])
	by imf29.hostedemail.com (Postfix) with ESMTP id 7B480120005
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:58:28 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=ocphXeWg;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf29.hostedemail.com: domain of shivankg@amd.com designates 40.107.209.52 as permitted sender) smtp.mailfrom=shivankg@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796619508;
	b=BaOaPHQINWKcyVlR+lI0aU/OjonckUFNc2N1NZefpSiaCJ77O2iSTuAbsxs8pNlxwbQB57
	j8SVyv9v6sblGeIfRfIJIp4AByo2mVOyeEIDelU46YfDUxaToGEwtKJ4PZJWPLNBKXDW+J
	q5VhLnap1X6eqcNAIop6o69tQoJ2HE8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796619508;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Vyam4ejEPug9Z7mqzlTTeLZcDLqQ03Ut0FPdlDUK3+0=;
	b=ggpkwAHrv1Uh/fIL2xZ8GEC0GM/laSbPnhinPTwlOSiq3eqDloV4lt3rNjhpsn4UADrbC1
	aBrWNcbap7P0x3lBppgpV7f1ZpGzhG9p+3PkJ7DApCoJw4YLUJZ6WZkrd0ptJcoTpFYNDH
	AQ8u3fxPjM+NbgZYbfFQaGC4UehwPw4=
ARC-Authentication-Results: i=2;
	imf29.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=ocphXeWg;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf29.hostedemail.com: domain of shivankg@amd.com designates 40.107.209.52 as permitted sender) smtp.mailfrom=shivankg@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ylYh79uiWEihHGBWeJFvj8fmGtrhr9BynwICwC+P0+a/yEZEAWm1lCGKLsFibe0WNNydu8qJrCDc+iBxkmrWfLQtBrwWY8gUN6aqsHHtcQlqVvZ60MJP9RNyJaLRT1ZBumgZz3KCFt6jQRZk6I7TWRR8qXNGSqXO9L6IgGcrrsgAPv69HuuSiJCOeweHO3lkLWenfju2UkA59E7g2FtZi1YGXNVycp1Dd+SfU594DQdnMXVvCnTvGdnv7b43xpBjQo8w6NlVQiOhP+r8eH4T2vKVl5B9hwQQ8K3D7VvvDBWyTs4472QN1KauYoVWqr8D/yT9syDUSgKk7wYZnalIsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Vyam4ejEPug9Z7mqzlTTeLZcDLqQ03Ut0FPdlDUK3+0=;
 b=qZs/HqUmO6Tt7aoXtNteDqewcK+jpl7wn1C+yezSVN3PBPPhaQDZQ+MmpE0oDR58yBKzHGiSs8oS9tHsPBLGcOyU+alVq7xbZ6IbaC1iQKkOK7keBDcTq9wgKi5zkNf6GssfyX7xY3ZJp2IhVmZB7WPE9a4vhLmBnZa30UrB/gHVqNGW2fJarsfimayQvCoX00Smq6qXYBkBYNrDYB4MBEIfRCqrnvEhkz6VjhjvrM+KE8/wmpsNoNfcAKBwLjGiX+fhCaLBFYv1Dnq6iUPuxWkZXmI0IdzMs6dziVwGVL0UBd+xEjd6/7B9HFeHTPFGboLtRPy1Du5u8RHo4DOtow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Vyam4ejEPug9Z7mqzlTTeLZcDLqQ03Ut0FPdlDUK3+0=;
 b=ocphXeWgvDGlt7wSOKNBltN3SEexrKRQ9FMtZ0iIGIamxfFfvpENj6yWaSWtH0QTDao/FAKqiC04MhV5wPglughdj+/Bgx6MtONLJD6e6sdimiT1cg74KfQal235cY5binbpEUPbeRg9ZZp7P9pKxOAQkaKc1QVp9pIzbE4WwG8=
Received: from BN9PR12MB5259.namprd12.prod.outlook.com (2603:10b6:408:100::17)
 by BY5PR12MB4164.namprd12.prod.outlook.com (2603:10b6:a03:207::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 04:58:22 +0000
Received: from BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed]) by BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 04:58:21 +0000
From: "Garg, Shivank" <shivankg@amd.com>
To: "rppt@kernel.org" <rppt@kernel.org>, "byungchul@sk.com"
	<byungchul@sk.com>, "rakie.kim@sk.com" <rakie.kim@sk.com>,
	"vbabka@kernel.org" <vbabka@kernel.org>, "harry@kernel.org"
	<harry@kernel.org>, "ying.huang@linux.alibaba.com"
	<ying.huang@linux.alibaba.com>, "riel@surriel.com" <riel@surriel.com>,
	"david@kernel.org" <david@kernel.org>, "akpm@linux-foundation.org"
	<akpm@linux-foundation.org>, "matthew.brost@intel.com"
	<matthew.brost@intel.com>, "surenb@google.com" <surenb@google.com>,
	"gourry@gourry.net" <gourry@gourry.net>, "ziy@nvidia.com" <ziy@nvidia.com>,
	"jannh@google.com" <jannh@google.com>, "liam@infradead.org"
	<liam@infradead.org>, "joannelkoong@gmail.com" <joannelkoong@gmail.com>,
	"mhocko@suse.com" <mhocko@suse.com>, "ljs@kernel.org" <ljs@kernel.org>,
	"lance.yang@linux.dev" <lance.yang@linux.dev>, "joshua.hahnjy@gmail.com"
	<joshua.hahnjy@gmail.com>, "apopple@nvidia.com" <apopple@nvidia.com>
CC: "Rao, Bharata Bhasker" <bharata@amd.com>, "kinseyho@google.com"
	<kinseyho@google.com>, "weixugc@google.com" <weixugc@google.com>,
	"linmiaohe@huawei.com" <linmiaohe@huawei.com>, "dev.jain@arm.com"
	<dev.jain@arm.com>, "fvdl@google.com" <fvdl@google.com>,
	"usama.arif@linux.dev" <usama.arif@linux.dev>, "kmanaouil.dev@gmail.com"
	<kmanaouil.dev@gmail.com>, "linux-mm@kvack.org" <linux-mm@kvack.org>,
	"rientjes@google.com" <rientjes@google.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3 2/3] mm/rmap: split try_to_migrate_hugetlb_one() out of
 try_to_migrate_one()
Thread-Topic: [PATCH v3 2/3] mm/rmap: split try_to_migrate_hugetlb_one() out
 of try_to_migrate_one()
Thread-Index: AQHdgYOe9HhS0bhXkUOpO7GSdltKyLdJzJcAgAARDwCAAALggIAAAzmAgAcoYIA=
Date: Mon, 7 Dec 2026 04:58:21 +0000
Message-ID: <bc13863f02e595c464545af3a2c8ff09c349b03a.camel@amd.com>
References: <20261126-migrate-rmap-batch-v3-0-4112998fb472@amd.com>
	 <20261126-migrate-rmap-batch-v3-2-4112998fb472@amd.com>
	 <d9be1276-f380-4413-a27c-076072d2b2f7@kernel.org>
	 <594ab821cc50fa7d54010c2c9f8e447b3d9a23a4.camel@amd.com>
	 <db48abaa-b48f-4e9c-8b88-3b6fd64dd9ab@kernel.org>
	 <7c566a3d793dee253be6c17ec01c9b732d5b3a9a.camel@amd.com>
	 <d749c281-9494-4cb3-9cfd-2f75ec1e37fb@kernel.org>
In-Reply-To: <d749c281-9494-4cb3-9cfd-2f75ec1e37fb@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN9PR12MB5259:EE_|BY5PR12MB4164:EE_
x-ms-office365-filtering-correlation-id: 00285e12-bcd0-4226-65ee-08df541eb77c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|23010399003|7416014|1800799024|11063799006|4143699003|6133799003|261009223027099003|921020|38070700021|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026121527099003|261021121427099003|261022075727099003;
x-microsoft-antispam-message-info:
 CfNxJk8BINzd9FHt7VYm2b+dT0afOHNP28UCIH0Rw5mUIftfmPmqxzMVCTh6hYlsvaYSlRgUomqZvC/bF4KiDy4jiZr8Wg+8XfZoBy/ZRuJ2bO7SqSWdlIblsEQ6MpS0mA+zhh21fDXkhRknqq+yEUv4JeezQG7waWfxOItf5+gjCvX2PKM9DU/RnVatnuTpnGMNolVjSAO8yWG5uCq7BLf9si0/HO7v8qk2zHzDzO0RCSRM4qlSM8Y2ckUy+hLsM1QVDmEIdKpB6h18JRtIQIZOo45QmkPrw5su4zJbFANwI/Zw9KUvSsZshZCMo3bAtpMC1Api9cF/VuirRgugrjYkSUUGcFTSKkbztF0EaJFboz1xjoTZ0Hkz2Pu4s+PFTO+lhqbq1/Kg7k+EHcnWdyJ+gIS7xp3u60K5BgZxWlwpAkIftpRrVza/bvFKjgwbp2fV5dlRNiybsHO0Sb8HH9DxKu22yjZY9foliESGKN7JlevRB93mttilN6xEtZKZr3lp0lSem9qH6ULiLE29y3smu6n1JXCAkH8r9lijplPzfn5b9spqHUEnWQW9r9JjcejSxuw54ZEVUiYTOK13NfwFJN6LRgYFnDku2mi1G36kypUH2XjJsCK6mwHx1rZLBbSgIIrG7ABv3NkGrHC2E8yKJsYQjrhQQlM4TO5gv1QNwFyNMHOjDiyK552Xt1Fgr1r7rNzDuSkm8sbjfDSsZbv2nD2GKU9GmtKBbNGTmr0s0GwFCAfPdjj2RvWrEbr6
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR12MB5259.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(7416014)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(921020)(38070700021)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021121427099003)(261022075727099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?RFJ6cEo4eFRycGphd0EyKzdpRlg1QXNxM3d1ZUpNM1JkMkkxc2lNWWoxbjM2?=
 =?utf-8?B?RkN5d21uRnpyaTJFc3U4MEdYK3BGMmdNdFdjSmZEaXR0enp4VGI0SGViWDBL?=
 =?utf-8?B?bWc2MWhEd0R0cWtXL1U3RUtlMSs5WGdKWVR1VmVwQ1ljY0EzOHdxUURKWWhG?=
 =?utf-8?B?ODFkaVJqQzQ1emNmY2VJVlplYTY1V2hUOXF2WlppWXNvOWFIOVVSSVVrd1ZS?=
 =?utf-8?B?VFRjdkJNRytyS1o3SmQxWFdRdVBoNU10L2VsWGJ6cjFIaVluTC9oUFkvWjJC?=
 =?utf-8?B?aUZ6TFlqc2dPMTdXb2h1WkRSRXdPL24zeDN6QmxhV1BmdElvWjJwckN5QmZR?=
 =?utf-8?B?bkU2bmRFZDRaWWFPL3pNVWZ5L3ZjcHNaUEowa1ZCMkFpMnhyalpSNkhVZEVr?=
 =?utf-8?B?RTRWeXVPQmJMYy9RTmY5alQ1Z2pkY3E0aUVIb0M5aE8yR1FSTlVzYUs3VWNx?=
 =?utf-8?B?MU53ZVg5cXRxQ1FtL1VDckV2MElwVy91ODZaUWhzbkpDSm15QWRQNnpaTTBs?=
 =?utf-8?B?dzB2L1ZvcnhEZlRhcCs2ZGYxd05JeHh4L0FzVW9yU0NUNHFmaUpSMS9lTEhD?=
 =?utf-8?B?U1I4aEkyTFBuSE5hRHVjdXo1Z2JhcGg5TFcrbVc3ZWFneE9VRE1rZ1JET2dL?=
 =?utf-8?B?dm5mMDFmTTBDWFlPbWhiMTJmVld3TEhUcUlDYjNBQ1ovenZUd3VIVmdNK29s?=
 =?utf-8?B?bkVMZmF5UGVuV1Q5dVNGYURTNVI3Z1NaQnd5VjRnem1TN2x3UUN3cGJMbytD?=
 =?utf-8?B?NHJ4Vi84UW5OTHBmQVVjQkNCdmdCRnFRTHZWZUNodE9EbE5RR1N0emk2eTV1?=
 =?utf-8?B?d05QcEU2Y3RrTEVLZ0dMSnNQeGdwaWlUbW9NRmE5NnlicjBXdnlHU0FpVkZk?=
 =?utf-8?B?cXh4Vm1ZSWdmT0N6Ukc1eVYxYU55U3ROZzlwU0phQ1JodnViRjF4TzNQZ3ha?=
 =?utf-8?B?WGlKblJ6NUpvUlliSll5UlNOV1pUdFJxaXQzcW82cEtrTTBucUhsanJRY2ov?=
 =?utf-8?B?VlAwRk9Ca3BzR2FpRTJma2I1TzFzZE5MbStyb0haQVhyZ2dmOEprZkYwNjRt?=
 =?utf-8?B?RTBTUXpNRzJOaC9XME00aWVXdWk4NGpPQXVJU1ZtVWowZnFCRE53ZnVEbmdz?=
 =?utf-8?B?aFV2N3pxRXNqNlNXbUN2WnVPN0RyL0F1c3hvWi9WQXlwVWRSZUlMRnZsWUNM?=
 =?utf-8?B?eUVqUE5nT1ZhOVNuTEJsdEptMGNCVEtHdTRMLzlqVDhLNXJKTk5rVFphZ3M1?=
 =?utf-8?B?U2p1U2cwUnRLYjZhUE9hKysybUxyN05rRjhNMEE5dGZLaXJFV2IyUW1yWk5P?=
 =?utf-8?B?K3Z6bnppTmNGRzJHWjloMTYvUkt2STJxZ3M1VjU0TEVUK0l4eG5PMzIxV3E5?=
 =?utf-8?B?dVdwTDQrZXMxVTBwV3l6bHR6d2k4L2EvTjgyODUvS21FZUxiZFRtMHZEc0Zv?=
 =?utf-8?B?TDgvWjN5R29LMURBcksxc2IvZXRxUy9QMElMeDh0SFMrRkx0ZWE5dk5QemhM?=
 =?utf-8?B?YkZsUmJVS2JFczAzZVpiUkRwd0E5ZUhidnpsRC9yYXJDSVd4bG5lQllBalla?=
 =?utf-8?B?ZXhWT2xGVEU1aWpxeHBCL1RoSGloTVpEMUJiNC9helVNdmRQcVVCQno3cTM3?=
 =?utf-8?B?U3pqQWd1OFNpRFVRUGI1bk9ZUGJ5QjZzQWpUWDBTcEZmMkR6S0lzWjlrTVIz?=
 =?utf-8?B?eTg2MW5udm1VRmF6dCtCL01pcDZoVkJBWUU0L1Q0TlM4VklCb2xIU1VDSUNy?=
 =?utf-8?B?cUFUOHY5VGFKcFY0ZWF1d054Zmg1VGhIWUJReHNxMTlJdkhBTEd0YVExYmRX?=
 =?utf-8?B?cStNZkRYQjRjVnNyMVR6WWtmRTBNQXluOVB0dnI0ZkxybUZ0NUFWWUxPZTRt?=
 =?utf-8?B?bnJtZ3dEa2d0MzJWZWdSYkU1RFNCV29pcVJwOGZNRjd2QW9DTG9lZGpWOCsx?=
 =?utf-8?B?YUNqNCtGVUZBZXFKZ21VQUZnb3phV3N1clU4alVEZEthSnpTdmJKWUdSWWJ2?=
 =?utf-8?B?Z1hVNU5PQ3F5MUtDV2VDSTdTTDd4VjNxU1VrNDJCWTlZVnpTRVRTTXo2STdN?=
 =?utf-8?B?My9mSXN5aTNPNWgwQnBNZEg5dG45M21VT1o5bk1NUnliVzRGelFhVEZYR2Yv?=
 =?utf-8?B?Ylc5MWN3Qk5welNGYUg2R1ZST0JTMU83NExJODhDcmJYbkNsUENXVFYzZFdG?=
 =?utf-8?B?ZEtCMkFRa0hzUG1yU1RQTTd6aUxybTdjWDBYa3VPN0ExMlByNjN0ZDRUcDll?=
 =?utf-8?B?VlFoT2V0R2VMSThBRWxLZGNuMkZsYmF6ZEJ4Nk45NnNLZnZaak1UMTVyUHVh?=
 =?utf-8?B?SnpYMXl2UExveHRYTUNVcGRlbnZISkV4b0ZNWHBOOTJSeUtkWU9Ldz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <959C9603EFD4534598206CE047F07BCE@namprd12.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN9PR12MB5259.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 00285e12-bcd0-4226-65ee-08df541eb77c
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 04:58:21.3829
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 2F5TQYzpRJXRP/MVbbxhW/Td+FgTv4BkBaVkSLhwxz+JU1kt5IMf3L9Q/w32GWzjeLKVAJyKftRbep+0mzcEdQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4164
X-Rspam-User:
X-Rspamd-Queue-Id: 7B480120005
X-Rspamd-Server: rspam03
X-Stat-Signature: q794o3nijsnb5jiqjf5aanb7ikoqafcj
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796619508-743179
X-HE-Meta: U2FsdGVkX18URz1JlioFP7KalaqkdTjhGewId+x0zJwj5K01r/vFvC9mgnAgmqqHRRvli3DWUs59FZ5D2gs1FAjkOywzGjkHjbhldv6g48izXIdMI8VHCQXbSj4+eJx0Wzl2wi6Qw9+sl965Z5i6o9EZzn/vk+IOkd4M0FhdIQjS78YZbHgCZI+bh1HmTrVn5Watxi9yLWGUixKeQL7PL/gehXk/dnJ14ewFyAoQa07MfYijYPP6ymKGI46VL3b6iGh4BXmH7ozDyvtPWh7pGCAhqgn1+qk+xoq1NvoELzGkiw1IDyDqaKJibRSEvJXMUfKSzsY4tWuZ2fTjh9nwZsRObbH5Wv0JZkqygikwGy+Ez0+2XxltnIeuBEEDrJ7IsH4bEkmm66Zxifx8jZeOq3nwHrPs/JmXVs0V96JywZJpA1Z/ODj0fbdSIMkIOI9v9Bvfx8y3LTkwjR+IqnPWpdpl3HspuMNzmQlsWnP2iin0y8fM1OciylI+NmyVJRGIMBdSCPN69tEV1eHikJ1Wg41Q2+bh/vu2QeFcsdGAYCkX6RQIk99xGtM/agsxJ+RmZ+0AhZHDQFI6A8/L+kpqDS9/KjA+RjuYqFlNEi9+tJd7kMQD3fQUXJYs9dp4kNaj8h+5uupema7OQMygXJreiwIszpeGd9o+ZCFlxhMxpCaeJ/haJUcMpz8dokVz9amzIfp3SIT20lBbXUaDEWhKUPdgqafoUaBSugjkQscXuu8+DeDRh3oFPmycps4MqEJRL/q23LCE5MI/mNPrr6uRAau+ibt24XYpKsN6qadTi2Gry79t/omFTZ5x4ASeQSY1Hwdd8/Jenzz7ZT/zRZVh57GebsTLudGyqhkhptQuOt5L5dqsrZPbltw+24CfKu5q+/Oa7X/3QfGLjVwccLCTNAGzaGk2qr/PQtxt8EddsuBiDKfzEceg5jg6kFRdtcsHePyzc6qMYwXQuOxifBB
 1GfaJg+U
 61VVpH0rGZcTflzFYCAagc8J30uJpszaN+FDyeYOxeFUBTEuET+m/ukoaGK4Hn3Xtp/gkMgtOufS7Omn48MuBIjNWCj4EDWeKJdWsgN+jAd3UBQbEuiECdhlOh+uQTNaK9I8fRV/Fd0i4Ah9fI6XZEfhdqBuC2t8Jqc5yVQDfd7kKT0JPlFHq1zCQfgUhXuLF4SQUlBZj1Qd2K6m/2CLGHMpSec4biVZ3vvNyRQUWwIguoz3PczcpXNxKFDcFC2JpCti8w0+jKBEdwjzC8YZ8uVtCJtIxAl/tYmaTYafx5WrceTG6gvBPIX7uCY1rpbnV+nku6I/jC/dSoVydH8uUz/ZZ4L3ZUBDetk9m/o2iAFLZDqxNiFIO7eNMgedljk/eD7OnsDmYzhZ/I22RT/jX9RVXsxPwT3xZvrYX3o3Zk4LbJSgZSGaZauT/jctwpehf6qQxdmN7V7orui2WUDIL9jTChuLAAO7u/J9JX+BehxcGN28Gr1QcxONXgOjeHBEHf5jOCL0zmHq4FVr7qNdjCX2Pl80wVGUaBBFC6/1UcWOm/hfCwteTbSHzC5OPd3tJ1HbhvDVKecKWb1LbNf/8X+XCAskwWoElHFIzf+Sp//201xWdg0eD6RwjnAc8OnJFtqs7q/JQeLh0M/0baW18zuZnqEHObF5S+3zWWh1yA4wQDe4kS+iQIp5IhiahnlRKZ5AJ30LvXwJJyD4GNuKtNC1Rk+Z1NFvuC41Wivn6FnAdTWN4m5kz5/kqdzCqGdkRfLGiCFhdZqtm8Wdi4Bey8CPqilMLF/jPTIWLjINmTc0R2fHZNgkF+uj9gMtgEet3ANExknnu8A+HMcGN9rws3D76HkYBllU0/41M+jdVguyYYsI2jbgJMmiwix6Ym59im70l+fJhdzc22qZGNyTie4knB1WhqnBh+XHWxK77JUl4/fE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCAyMDI2LTEyLTAyIGF0IDE2OjM5ICswMTAwLCBEYXZpZCBIaWxkZW5icmFuZCAoQXJt
KSB3cm90ZToNCj4gT24gMTIvMi8yNiAxNjoyOCwgR2FyZywgU2hpdmFuayB3cm90ZToNCj4gPiBP
biBXZWQsIDIwMjYtMTItMDIgYXQgMTY6MTggKzAxMDAsIERhdmlkIEhpbGRlbmJyYW5kIChBcm0p
IHdyb3RlOg0KPiA+ID4gT24gMTIvMi8yNiAxNToxNywgR2FyZywgU2hpdmFuayB3cm90ZToNCj4g
PiA+ID4gDQo+ID4gPiA+IEFncmVlZC4gU28gSSBjYW4gZGlyZWN0bHkgdXNlIGZvbGlvX3BhZ2Uo
Zm9saW8sIDApIG9yICZmb2xpby0+cGFnZS4NCj4gPiA+ID4gDQo+ID4gPiA+IHRyeV90b191bm1h
cF9wb2lzb25lZF9odWdldGxiX29uZSgpIGNvdmVycyBib3RoIGNhc2Ugd2l0aCB0aGlzDQo+ID4g
PiA+IAlWTV9XQVJOX09OX09OQ0UoIXB0ZV9wcmVzZW50KHB0ZXZhbCkpOw0KPiA+ID4gPiAJVk1f
V0FSTl9PTl9PTkNFKHB0ZV9wZm4ocHRldmFsKSAhPSBmb2xpb19wZm4oZm9saW8pKTsNCj4gPiA+
ID4gDQo+ID4gPiA+IHllcywgbWFrZXMgc2Vuc2UuIEknbGwgZG8gdGhpcyBpbiBWNC4NCj4gPiA+
ID4gVGhhbmtzIGZvciBzdWdnZXN0aW9uLg0KPiA+ID4gDQo+ID4gPiBJZiB0aGVyZSBhcmUgd2F5
cyB0byBoYXZlIHR3byBmdW5jdGlvbnMgYnV0IGhhdmUgdGhlbSByZXVzZSBtb3JlIGNvZGUsIHRo
YXQNCj4gPiA+IHdvdWxkIGFsc28gd29yay4gQnV0IGxpa2VseSB0aGVyZSBpcyBubyBlYXN5IHdh
eSB0byBnZXQgdGhhdCBkb25lLg0KPiA+IA0KPiA+IEknbSB0aGlua2luZyBvZiBzb21ldGhpbmcg
bGlrZSBoYXZpbmc6DQo+ID4gDQo+ID4gdHJ5X3RvX3VubWFwX2h1Z2V0bGJfb25lKC4uLiwgYm9v
bCBpc19taWdyYXRpb24pIHsNCj4gPiAgICAgICAgIC8vIGFsbCBkdXBsaWNhdGUgY29kZQ0KPiA+
IAlpZiAobWlncmF0aW9uKSB7DQo+ID4gCQkvLyBtaWdyYXRpb24gcmVsYXRlZCBzdHVmZg0KPiA+
IAl9IGVsc2Ugew0KPiA+IA0KPiA+IAl9DQo+ID4gfQ0KPiA+IHRoZW4ganVzdCBjYWxsIHRoZW0g
bGlrZToNCj4gPiANCj4gPiB0cnlfdG9fbWlncmF0ZV9odWdldGxiX29uZSgpIHsNCj4gPiAJdHJ5
X3RvX3VubWFwX2h1Z2V0bGJfb25lKGlzX21pZ3JhdGlvbj10cnVlKQ0KPiA+IH0gDQo+ID4gDQo+
ID4gdHJ5X3RvX3VubWFwX3BvaXNvbmVkX2h1Z2V0bGJfb25lIHsNCj4gPiAJdHJ5X3RvX3VubWFw
X2h1Z2V0bGJfb25lKGlzX21pZ3JhdGlvbj1mYWxzZSkNCj4gPiB9DQo+ID4gDQo+ID4gVGhpcyB3
b3VsZCByZW1vdmUgdGhlIGR1cGxpY2F0ZSBjb2RlIGFuZCBhbHNvIGVhc3kuDQo+IA0KPiBSaWdo
dCwgSSB3YXMgcmF0aGVyIHRoaW5raW5nIG9mIHdheXMgdGhhdCBkb24ndCByZXF1aXJlIHVzIHBh
c3NpbmcgYm9vbGVhbnMuDQo+IE1heWJlIGEgZnVuY3Rpb24gcG9pbnRlciB0byBnaXZlIHVzIHRo
ZSBuZXcgcHRlIG9yIHN0aCBsaWtlIHRoYXQgLi4uIG5vdCBzdXJlLiA6KQ0KDQoNClBlcmhhcHMs
IHNvbWV0aGluZyBsaWtlIHRoaXM6DQoNCnRyeV90b191bm1hcF9odWdldGxiX29uZSggIC4uLiwg
KihzZXRfZW50cnkpICguLikpIHsNCg0KCXNldF9lbnRyeSguLikgLy8gY2FsbGJhY2sgdG8gcG9p
c29uZWQgdW5tYXAgb3IgbWlncmF0aW9uIHNwZWNpZmljIGNvZGUuDQp9IA0KDQoNCmh1Z2V0bGJf
c2V0X21pZ3JhdGlvbl9wdGUoLi4pIHsgLy8gbWlncmF0aW9uIHNwZWNpZmljIGNvZGV9DQoNCnRy
eV90b19taWdyYXRlX2h1Z2V0bGJfb25lKC4uKSB7DQoJdHJ5X3RvX3VubWFwX2h1Z2V0bGJfb25l
KC4uLCBodWdldGxiX3NldF9taWdyYXRpb25fcHRlKQ0KfQ0KDQpJdCdzIGEgYml0IG1vcmUgaW5k
aXJlY3Rpb24gZm9yIGp1c3QgdHdvIHVzZXJzLCBidXQgdGhlIGNvZGUgc3RheQ0KaW4gaXRzIG93
biBmdW5jdGlvbi4gV291bGQgeW91IHByZWZlciB0aGlzIG9yIHByZXZpb3VzIGFwcHJvYWNoIHdp
dGggYm9vbGVhbj8NCg0KLS0NClRoYW5rcywNClNoaXZhbmsNCg==

