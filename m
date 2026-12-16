Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 21A4B606A338
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 19:00:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Ib3sfYnH
Received: by kanga.kvack.org (Postfix)
	id BF9476B00EF; Wed, 16 Dec 2026 14:00:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BD04F6B05B2; Wed, 16 Dec 2026 14:00:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ABFE26B05B5; Wed, 16 Dec 2026 14:00:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2A0F36B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 14:00:19 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 9E6BE1C44A0
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 19:00:18 +0000 (UTC)
X-FDA: 85550761716.04.09BEBE2
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010007.outbound.protection.outlook.com [52.101.85.7])
	by imf12.hostedemail.com (Postfix) with ESMTP id 96EF840003
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 19:00:15 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=Ib3sfYnH;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf12.hostedemail.com: domain of jgg@nvidia.com designates 52.101.85.7 as permitted sender) smtp.mailfrom=jgg@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797447615;
	b=g64BIYpBW+7q+XMBQd09+12sqqrcagVyW6Ji0zvn1KVW1AmiI8x9xn/0S8IuuQkAdpJOu+
	XsLSQW+Ydq6ynvZbgle7js+Xw4t6zTMKtk/SNMJeA10zx3IXDldzeTgNbfBqPIpIqkOXuy
	UnN82PmgJcjYV3u/LZyTngnwIcJdmXU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797447615;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ULa0XzBA+KCSlwLoYq0tbvIgHfKXwPOh1vTPOeT5zzw=;
	b=2RH8I3RCMtSLBMQMUlgYV2Solf85pjUEz5I/7i0VjxEEk/B+ciIWaIDnKt93B2tyz2/GaH
	WHmDbUNFQTtWzwv2zJ/Tnt91GNB8a2cPdJWqRS7dr2D/dem0RXyeQOSUCndgQ32nRxMYZl
	fB0tkCXErzH3mSplRZ5YWme2EwMxd0M=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=Ib3sfYnH;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf12.hostedemail.com: domain of jgg@nvidia.com designates 52.101.85.7 as permitted sender) smtp.mailfrom=jgg@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K+JoUPsNjGxK8++aUbsoZx7m7Kau7UVtTTFcwlHjFxO3N9gACJUODMjpkDRc7IR8NyFA1rLHb8/Ibcn0FLxjb57Ix/oS5HzBXUMFO3Wq7NgAw8NteGyJMo4pJeEbxW/4ocahv5v9CPGj5SGAj0sKTTrRzkLryDD45a+kV+2FWpUCiSPdjzsLtW3Q0TOxs1HjFfyUAjgdbHZ89zPMjJ7EHAGhLUCm+5HKA4uw05yCuZHiLz1LQ7Bb6JrK/ieqzppnrlWxhZL1fponWnT0h8ItAdGDo3RgxNVSD4YuwuqqOpNqpjMB/gbSJvVFYRtJ+4TIeA6sMS6BFpTrtex5dDiE6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ULa0XzBA+KCSlwLoYq0tbvIgHfKXwPOh1vTPOeT5zzw=;
 b=C99CqLjzDdCV7dogPrYWGyp+YjIxGSgsLKM0C0psIKZ+jsZo0qKEhPA6QL2Jm3sb9g1qbY6f4vgCFvtRHMcvUDBfONdDTEHRMiW5R41uLNTxhLHgpxAS0pvyeYMgC+fC8r6fyYTm9TWcq6+djjStqHEso0k+FhgydNPsvRO92bVaFQj9lb+MqeV8MRPdgQBl5uB6DSqXRv3Nysvh+mZMAFcBGGGRm3LIm42NBb2E2E2BNgQs6caZxhnUmYiLSZOTulc9xDnVtRPcqiOuNDAqI6cq5qrbguGyizsKx8KxssF5PhSPJ9mnFsFuz0utzarXOXJvzTqD6op2ExbTt11s+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ULa0XzBA+KCSlwLoYq0tbvIgHfKXwPOh1vTPOeT5zzw=;
 b=Ib3sfYnHpeaELOFFWwrDfntYlD77yNyZrGOZMgGzwk2QwA5URQNtT47+1/LEW+UYLWSMAM0aUiziJaHTAdGUhemwAt30uGehzNixJI/3Ell/D56GYQ8saWJo+BuN/hQXg/8/uOrAWlGWjSpefmX7F3cqcgPdy0QvddkfSeycWO5NRpZt/SxBHOUJVD5tjzYoUdLiLZ7/E+e4aDoCP8ro5/i72mCGkkai2zgD966vlbJyy1z0NVu0Oo8K2Gs03kX4L0pTngxzU/PTPf03wIYb3r/Iw03GhlMzIb3xUA7XcD6VFXWUWrHoHVrtAct0V7+ChwVrgkBVb6xSUcSusGu0ng==
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by CH3PR12MB8533.namprd12.prod.outlook.com
 (2603:10b6:610:159::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 19:00:01 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.015; Wed, 16 Dec 2026
 19:00:01 +0000
Date: Wed, 16 Dec 2026 14:59:59 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Dave Hansen <dave.hansen@intel.com>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Joerg Roedel <joro@8bytes.org>, Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
	linux-mm@kvack.org, kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
Message-ID: <20261216185959.GB4979@nvidia.com>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
 <c099624c-0337-49fe-8cff-efecb3d03f58@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c099624c-0337-49fe-8cff-efecb3d03f58@intel.com>
X-ClientProxiedBy: SA9PR13CA0120.namprd13.prod.outlook.com
 (2603:10b6:806:24::35) To CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|CH3PR12MB8533:EE_
X-MS-Office365-Filtering-Correlation-Id: e4366926-d23f-4ee2-bc35-08df5ba6c945
X-LD-Processed: 43083d15-7273-40c1-b7db-39efd9ccc17a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|7416014|4143699003|8126099003|11063799006|261021121427099003|261022105027099003|22082099003|18002099003|56012099006|261026140227099003|261026121527099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Izo5Tqi9NCfhwn6dYg1tXRufhe9fWJ9acYNouQbaYlBbuwmqyfuCYaXfycdFCEjYrvtfhJqnyBcF3j5T+wNMJSMmLN+ilSONFAbk0+OC5wusJSDb3Wp7GSROxF8jlczrawHreOxEasxPDcDGAqNAlckiClzXQkZfO7RdxiHKmq7Fqf4GSHXbuvyh4D6VurU5NuS/x9fniO0KCSCsR2ncLdWQAioZwEmT91wU+CM1+j/GMjRI2Q4mk7OCsCcWWcXk338gjjLO7cUDPg2bXnhIGzGLg4GcyP483qXJ8RzHMYvha7TfgrZDrqXH38Yg50cVkVIgmqCWmsg4X1EVrffHx0UZPtWGXCxB6c0bMkOQ1c2+WvJcE80hp6uDicTxlfMvqYHvfeYp8Hoyrb4NnxVCyHo4XKcCAvLeZui6JGtM8kNo1KwVXiDyXz15+rNZnjPI8+332kjSVa6dPXAolKCH77dLUF7hr+C9yclrngGJsH8L7lQenlv150a4DVA1FJQZi3NCsqIWk/GDonWsjd+WXd3wIum4AqykljxVOAVlvRoiAtqzOB5IbyMm3hJsqNXrLTzgfn8sCrvWGKWuLVXiEBlrXEv+We2Ir7aYk9L2WLcqaRFf9nLTBlKshwVlD6u0yDrtEvYnHB+bQJjXwYs2b9cBxJpObN/QSzRTmyMvqjc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(7416014)(4143699003)(8126099003)(11063799006)(261021121427099003)(261022105027099003)(22082099003)(18002099003)(56012099006)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?cbMP4qikuaz4ldnhMVBw8TF/iPUKtEgkc57disuJmlHO1oRAxJwg4eXN4Ixk?=
 =?us-ascii?Q?DPqBTOdCLk86Lr7vKKDeZVEtnjXkh8/Upnp8xeSSbhUXsgY6/lpdIfxkZZBf?=
 =?us-ascii?Q?2CdYIPeuhnfYT+g+tXuqMQs4JII5dHuobceAKHvMGW9Z+kwEYiaJBYL0aHcu?=
 =?us-ascii?Q?0AyA8xOnsm09mS9eK7oepWPnKRAdmexypGkq+S1meg6RdWui8h/mv27BltwV?=
 =?us-ascii?Q?zHs4Nlz+xqQvNJ2pkYMPmb6tc1mYDx3SxHLM9cBYj2wAkDvYDrMOpTzdf/FA?=
 =?us-ascii?Q?ApuEps/dpHIR1YqN5yxSiGKDsQofvkVxBzQ5dHmVSSBNyAk+Uh1r21VgZwMf?=
 =?us-ascii?Q?E/Ql4iU0zq6j6PmjntWFgiHVsg3eIosUCCS7zRjY+KkF3Ch8iQ5dgvK2ymdM?=
 =?us-ascii?Q?X/gCgKOj+DD12Gdimna6bzNce1HkIUGsvugf0vnW++ZqjCeScLv+frf7sc1j?=
 =?us-ascii?Q?LamSfxxmBBlHzsCGze+RcYIR7UFsT9V3r/I+4waPCcnVMWjR3Dg80HxP/Dqh?=
 =?us-ascii?Q?AYZ6uCPfMoaNuq0v9/WbM3hUoG/N5lWfSCXV5tMUd+RUHfEJLR3lOGOPyeis?=
 =?us-ascii?Q?b6OuPtjSxiYLQ/PhPFPPX4NvUFRh0C1/HFnuguhTKW3FH2jkcVpOE1PIy6sh?=
 =?us-ascii?Q?l19HlCBHNEYvwdmiG/As5CMIIWWBYLvPVD2Xvgdi/W5ZCfA85pzfd7xOtnqm?=
 =?us-ascii?Q?2qOJG2+4KDuVIAmGdtyvrNAhIR9Udzc2JWdjRQPhw305LY3JjoXpQHlrzxVs?=
 =?us-ascii?Q?zfZ2Kn3dze39t9/fPhUpqz/2g8/5N9xMuaqis995+t+8Uq7QtCnTsLiem2XB?=
 =?us-ascii?Q?9bj69Tex5ANrfZSRGIuKCrVziDCgLcbWFcxQsXFhFL84v31pQog0wqVP43X2?=
 =?us-ascii?Q?Gwz7/gUYM2f/FZlYXc1MQKH0J7TQhLNKONHJ/kLFPo3TrY4cT+jAxGxG3qEB?=
 =?us-ascii?Q?mcKhMewtuudmb4ht2QaBzCdhjnU0l+0S53x6zcN/BhOeUSi/7n+0INM3mdoS?=
 =?us-ascii?Q?/2pcEj/A3Z9x4qPSPQ0LEmqz4YzsvfErjuUH5ES54vosigb3SRb4PFGtCrn/?=
 =?us-ascii?Q?mbsVl3SYKphfNH9eoiGxv4wu6d7640QHqPuetOSKmolCsYHySck9yYs28ASm?=
 =?us-ascii?Q?V8HCAB2HixjixrvokNb/fg6wVDYxKTHyFfVLcyO3PzIfX3/TvjcnmN624KQt?=
 =?us-ascii?Q?KMltNCL+fxoMBDT6ZTY2a9BQf+N174TPTTje+uRz381x1mfpYlZn3lVfxQL2?=
 =?us-ascii?Q?Ur6jHIfkXW9r0sm6QhreSTRgl5z/R7jQHMLA3ZjRLgDMhJsc2L6cde7yewP4?=
 =?us-ascii?Q?dSGaL5B5hBXcBqh/X4x9Pch2AyjcBrSplvxWq0com4r8Vs5oDalkpPwPrTVD?=
 =?us-ascii?Q?Cdg3BbAXd//tPxQ+8VSLGIoMvXq7xPPROSNm5BUf7u6exghBsXAkVYT82OsZ?=
 =?us-ascii?Q?eu4CG97Tlq2i5QiRIzLCwq4rM6uTKuMdxTv8OJJ4kn1w06MkBd+6SnfQtlQi?=
 =?us-ascii?Q?WZMoVQ04gMhvQIvTaQePG/AeVZV1LXhh84WPytyFynV01lIuyUAm4sONwquH?=
 =?us-ascii?Q?51LP72f8G/dNVUxTm1RrLJ+NPW6xm40xq1r1dLXvTvJOTfgKEn9pYdyWza+z?=
 =?us-ascii?Q?UpFd702+w3xnRlthCCLa2ROtabX3A946p0oM+PfgXTeS+ovJAZDCTqUWGQP5?=
 =?us-ascii?Q?eJGW8olrfJYxCa9qArkqHcur1C/V7MdR0/K2k+q6Kl9KUFUj?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e4366926-d23f-4ee2-bc35-08df5ba6c945
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:00:01.0393
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5fza3sn+u4CKlRP4iSGad4JRno4YOHzEms7QJwElBrSBGSE0pwNAKirTKpfbP3MD
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8533
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 73hjgg73ydj7qym7hhs6833eyqf7df5n
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 96EF840003
X-HE-Tag: 1797447615-508238
X-HE-Meta: U2FsdGVkX1+xRgRp//ip+XnfX6nmD5VVOO1Wnew3kDWGJm2jA+mg9qxBxZQs+zGFvZeg9vOxZSRcF0K4ha2KB6VRmHws8J2nwvoLDj4YAKdWSOFHnDGsLWA1qqc3vmM/us5NiSvtPrPj4JceUaFTxxONqXCx6YH99Wv8N0fMXlAEkj3wPgWQMN1V1tcnKF18uZjgZcwVd6EL4Xeh8VR0IzcDGEZ0fYbB2wm9B/Lyg5+m1JyyCuMO3oO56ROv4FmcqxP7RMF1dDCXacun4Et+hN54Wcudb9Aq/INkMu/IHpHmTSRL0i8gr57qAXNcgy01X4FEisGN41vjDxNIekf6g5rcyubSTaVJw5NiVPS5vL2wci10bTaja2JjCByXAb6M0LEInkEHma4dMKZjaCXNVwV7gTOBHgJqtzvhW/plGmnYvzBjVLXHT8KlOuisnVULE8JC1tQ8mp1oP1ZZ0H/zKRZg3IuTdyQ2OXEXoZJzVq5Z1RX5wy34vp7XEg1FL9KJ0QrvV2EzwslIASvFIWrlouGZgy6EJID8uCUemhtCa6n3JGiOttGCzd9aN/wGJRKPneFch4jvSAsPiY48/ayqCrJmriVKZmITVzM34lKI8Vva3m/AHDtNXGIAmdwSArq9mIxP52kyXxJLF1yTYi84N0B5oD0MMaVyIkFoviC15khP2cm7BrdUrsctSdiHq/9RB60pFlpCBqTOTiEPvV6YuS2aNNx3xGHLFPy34/Ex7tA0Dd9xorJKnQd9lIofLiNiGJ9opD5jQWT1tUIPqKHq9UEtpmHejTQ7kjrIPlZLol/EBGr+rStnXn60gjeDxWbljsy1WpAqHzb2SqR8nIbbXmBDvAgUbjcsVJ508xSZFBBmBsAjuIWLPXvDzr4cN+K3ArgZko50OpvgvtljmOyS536Xz6txLgliLnCjHxMzv/btfo/0ItecjaKBYgt5VqBhYF113QFCkROAuohF+3m
 ZiGGZBPY
 A9tzEJ1Wz38AyJ68J5JE6fFna5v+yqWRFq6TRRNCeUYsxL3ksnsQ0B81qD+YO2rZROjCEBTDQLy405/7wg+ByQv5QgO6xG7Z1uex38dg59JrCifWvquaXIxHi9Y2tXU4vOZYrYa9hN9Ek17WWnQXvE87Qp3dzXgoiKGcr/nwI1h81ssSD0j/Wu1jHEc54W6L5TjHFSm65nD2EgzsLnX8jmdyFlbHGSuU1Gbt6BmqfzdSjgXN/SNBCuBQ1XDdyWOEvmlYstb11NjA3nR3JlcqIHxB4a3sE1rlfASf6HI+Gsre5WvFmdEyaLd2hbye1QOaBUeWdkHca/rZtjD+dstQUfdm0jSvGs1yC1CZ+FnXE8DDMSQKCFlwLCNf7d/F/xOTsgal4LBnYROv8Lpm+erzc80IHTJbZ0Ah0omfy2FJRNf9XgMdrreWk/M3ii9tOV7e9P/Db8kfkiSyx95g+wJmqyo+v7ooNjBni5iODefffYk7oJEzVaEg8rDskFXLJ6UmLhi+XoLXIjR4fl1Ui7KMWGQEdHjxpMNCyTJiqTes49tdOcbqN49YIrh47JCOCkYLd0jIFBXC9mEoGuAiXUbqF6NBVEaB2Wp96x8ZykHFQb6selvb1BG5FfBIFsvA2qnftKokuOjiz0IpUe5pPvmSvve2tQE7j5v/Zmc9vdNTBYABFKvwOEgbEg15lpw+ml7CXjmpa39tKhS+XqqQU5jrjuWvKSxQF4B2f92Wn
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 08:33:35AM -0800, Dave Hansen wrote:
> On 12/16/26 00:35, Aneesh Kumar K.V wrote:
> > Catalin/Jason, any opinion on adding arch_cc_make_shared() with this
> > zeroing guarantee and using that for CoCo private-to-shared conversion?
> 
> Aneesh, something is wrong here. I think it's because this series is too
> big and trying to do too many things at once. It's at v12 and on its way
> to v120.

I think you should try to implement an allocator API and come with
*simple* conversions in one series to consume it. It can be
ineffecient with extra memzeroing.

Then do the DMA API in its own series when you have the allocator
primitives..

Lets not loose sight of the goal, we want to remove substantially all
the calls to set_memory_decrypted() and move those uses to one of the
allocator based interfaces.

Try to go step by step to get the new interfaces and then things
converted.

> A _simple_ implementation might be to do the pKVM-required behavior
> (clear before convert) universally. It wouldn't be optimized for things
> like TDX, but TDX also wouldn't even notice.

I'm pretty adament that anything that needs this must have a dedicated
special purpose API. I don't know what what looks like and I don't
know if we even have a user, but it should not be abusing the very low
level arch helpers and assuming pkvm semantics..

Jason

