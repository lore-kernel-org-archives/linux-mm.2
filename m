Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B34CF606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 15:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PwjVnFjQ
Received: by kanga.kvack.org (Postfix)
	id C6C546B05B5; Mon, 21 Dec 2026 10:17:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C1C7F6B05B6; Mon, 21 Dec 2026 10:17:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AE4AA6B05B7; Mon, 21 Dec 2026 10:17:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 86DE06B05B5
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:17:56 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 074731A1552
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 15:17:56 +0000 (UTC)
X-FDA: 85568345352.04.BEB88A4
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011032.outbound.protection.outlook.com [52.101.57.32])
	by imf19.hostedemail.com (Postfix) with ESMTP id 1EC7C1A001E
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 15:17:52 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=PwjVnFjQ;
	spf=pass (imf19.hostedemail.com: domain of jgg@nvidia.com designates 52.101.57.32 as permitted sender) smtp.mailfrom=jgg@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797866273;
	b=en8AVQV62yhBZ9NTMoR2FHKoL3LueYyr6jHrFbXAltWWaqK8fjVfpE9n1RtB4jMASMsu9m
	h8ChwEVZgq7EbcLhAXWwYgiLcuYxDdxGWQ700GQd6Psu0fAHSKGt9NYmTOX3okthoCwZpO
	lDvnojigeHi0j6y8DbvAKl6o4OaJcg8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797866273;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Gt6sWl9FvhiHB3UlpbHCsNTb4/RD+Ua0c7gzY8+39l8=;
	b=QaOAScRe3FrBkAkHdvBmvxv2elsUmYzB4rJFRGschXOBhYohuT+GHMd9BwBiQqxT88ziZu
	FXqKiLHfTeSVTsR57X1a74ZlMLGdRyRQYcbur29HeEi+kX/ZI4qf3Dy1KH0r/SGtrVO3uG
	kpbY8YcMsVgtLBWdmX1+MUb6V7/dzV4=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=PwjVnFjQ;
	spf=pass (imf19.hostedemail.com: domain of jgg@nvidia.com designates 52.101.57.32 as permitted sender) smtp.mailfrom=jgg@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WBqLOOFelSc124KefYeSJ1JdqNqmlb9cttJdnLSmjlpG1PN4qQOWD4+Jzw+V9Nh+KNe9OoZnZvqlBJcbonX6UwJe9Od97OPivvp+SrtO36dHzoOfD5izjhh79/mG9z2lPsCmyDV/jRCyKYi0JfZQRzDeAv2b3ADeR7FBPi1lmDKrlUvIYZcOT6wkhi6KhLG0DnAGsy0r7OFfS3ZtWOhFt4AtW6u9PFxvBXvILSDslWXKh9uUIiBu1YMFiYywVqpCzI6dWXqN4MRaz1IhM6he7HNOxhSa2vXoFNJlqQJGy8HsA9QZrXpXvLc7WuqZAb6aKKrqZkkZEIQ2T4VgGDwhvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Gt6sWl9FvhiHB3UlpbHCsNTb4/RD+Ua0c7gzY8+39l8=;
 b=ILMDwBQC39UxU7EhKfXL7GvXgMKhIOmBgDAJgbXycu14dRpVkhu84lOGPfyhJVqqOJRpWXXjF9bYFCGF67K2aSxUGun5b5DBuNraG7E+7uHS3OE0hYrZ1tjU0H8rvNwY9ztpqCBpXtUe5rsjZQ1HgQGOf2LyRQgR33HYoLQQwbdfa7zpIALm0hGNp+EQ3sJwFItW1reZ+M2T7Mo9WEgF2Auso5MOFugl4S1pwDWZxeRtpH+8RZPiqu84RA7KNvaFzn2eHSgpGIXbL2uofA8z9hhuxsGGyORGOwOEtbEuXQnFWNkb4tvCzvB1U3a75jB8h7fTxDqVVDlwCj86pWRUAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Gt6sWl9FvhiHB3UlpbHCsNTb4/RD+Ua0c7gzY8+39l8=;
 b=PwjVnFjQL0LJF+OqV8UzMAie49Be2GLf/JHLxDLsWltEURH934VSH3Ukx3V/9F1FHFRA0OM/Mdm83vNPrlpZ29ZNfHs0aHTUb5+Vb7WXaQiBvNuOsXnckDWvGMRuPiLaBxzfNBs/D5S26Dqq5om7FJGuqDD3CIvVn6xphDQMsxkTCB+aLY/82cNs6CJNoAc1HhSB6cn8VnUytmGW+rBcLq7Qj5dS7qZzlJfXmmmCPdm0lQQNjG/GSltE93062m2JOU4NTHb1vk+d+CIX6+/MAX37OaNe2jC89Rmw7+gXvfHBguXUFEqMQUdvzWd8PKrOpxxaTKO8PCxAv+/Hx7in9w==
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by CYYPR12MB8962.namprd12.prod.outlook.com
 (2603:10b6:930:c4::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 15:17:45 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 15:17:45 +0000
Date: Mon, 21 Dec 2026 11:17:44 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: Dave Hansen <dave.hansen@intel.com>, Borislav Petkov <bp@alien8.de>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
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
Message-ID: <20261221151744.GD130723@nvidia.com>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
 <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
 <785450e3-7cd0-4ed2-99d6-85abb82d4b9f@intel.com>
 <bb45d726-52d9-47c9-ac91-9083bd88bdfe@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <bb45d726-52d9-47c9-ac91-9083bd88bdfe@amd.com>
X-ClientProxiedBy: YT4PR01CA0439.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:10d::12) To CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|CYYPR12MB8962:EE_
X-MS-Office365-Filtering-Correlation-Id: d561d89b-09d1-4cb8-6ae7-08df5f7590d6
X-LD-Processed: 43083d15-7273-40c1-b7db-39efd9ccc17a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|18002099003|22082099003|261026140227099003|10067099003|261022105027099003|261022075727099003|261021121427099003|261102123227099003|261026121527099003|261028144727099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	Qb8cyMAxzimRKjj4ASRPmF2ZhnmWhU6/Qk0E0Ce0Zp3ROIyuOM5+1UnGhMYRTIGec715done2i57eix8xTuvDd0wKDq0ugFjbTZgezq9f2nxk3YwPuDV0pjFWdJ5IHfDHCVe8CDJBxZVl1O5LZbXGnQQzt2ucNyQqLIHewiRwjbjkgSaWaGa2LGEMHxtIBSnZciqLPl8QmadUfFqqpX+BNUvYIusj0RVKyHVNX8h/0vTVoicjsWXrdcrijBYFd/ZjgAt40tGwPbUX77W3Q17/fsulS78BnG25JYB0mebnxamimN2KR+K1lbX7k1yPIPP2ydwGWGEAYN+ZDrr7/V6awI18GBp+GkEbypzI9GMPvdB2+8qOCsZdus5Q05dEI6PkdYvoHXVV0O9AgJSu3UousNx/4wB7nNqd+7nr7b104F9gqQVrohhFgOOVq1Qmls209jmlHRochoImLEqr1YKV0b1+cZvIeCJeCx1nrU3SSMCc5qgeVYkhHhLsCo8Oja/RleydWQk3yASS/XSTRHsZs+PArXySpQZINEPjKWcKE+yngOQiPj0QN8+O6OeSLj7TG2JuOb9SgNRm4et+A3jRVIc31HFyTj5dsTJ6PgKS/kRcrAaLzWxFlFcenzXANa6yv+1ExlJ4ZRJR0mCnK9nhCGEYLJKabzq9qJtACFJS+A=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(261026140227099003)(10067099003)(261022105027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261026121527099003)(261028144727099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?UVY2jIx/vnJzp2OrLsXqgQ3836tWJ2ImWEc9JuXUU2yFKRzHdLE0f4Y1vhUM?=
 =?us-ascii?Q?66oWS20/r8Ge3wvhyk0yHqml32YlmmX0Ge4pDikq9WFc5e/DDzFO1uJM32QO?=
 =?us-ascii?Q?EzKUqN21JnQPrVe1VdqFouin5sPVj51ZRdfB7IAjj83CI2UN07atqHh0dHsY?=
 =?us-ascii?Q?BFK/+7gC9lp8vjWFXsdHW0PNPTODok8fVhmQqopR3U4PcA+/G660CXUUobVP?=
 =?us-ascii?Q?GSrVO53p54eBrkwnj7A9zmOlh79S094gzd9AtM5N8WDV753SupORWMVqVDXr?=
 =?us-ascii?Q?K4QSFmG7rs73YMOw2Jj9sIZZz+0lNalvfjw7T0SxtxXP7ttSwbT+Ghbch5nP?=
 =?us-ascii?Q?3KWJu53Gd0vdSoqOSmWSL9srxG5em2KYWLTISjTKF0BZaPElu4GlER7RXTwb?=
 =?us-ascii?Q?BTq7hRNSOAeP1V/tjTFvPihgvon0TqOVm1ABYVW6GTMredC5eAb4Y5+OHhxr?=
 =?us-ascii?Q?pdP6RBmR81hFqkVgirNk7RNs84d9aWiQ/VGE42Di3/nLUMo36GPmSfnqkRaJ?=
 =?us-ascii?Q?8fjZphv0fKPxYl+IBE1GRbLJoPUGTDl0gZeSfdJ2JgonY2RxEVXe/CWwwKPc?=
 =?us-ascii?Q?asAtMulGpT+5Ama4ikKaT25c4DzTZ78VjU2HPStu9DBkh9NYSiFckfsgwDkx?=
 =?us-ascii?Q?TIES2kimSOfuRl52APKEpMMZOTNowa3E2U5NPfJ7zRKWKL+I5EBRfEeNqdmO?=
 =?us-ascii?Q?UPkDZES0d34j+H6+RTzjvD0mWbLHkcaJdi5R6Qtl20lcp1y+/G2VYTFdykZe?=
 =?us-ascii?Q?jU0iNMCYw9fYw/QoX5bcpM1fZpOBDr9F6CzrBt+gc6YdTtWCNTWR+nlk3TSz?=
 =?us-ascii?Q?tBxhrZdYnFIRHRQKTcA77+o6GXUoHPOz+3FqdS0in4BZNGWnQlfxv/iTSsYf?=
 =?us-ascii?Q?1B7CsDSi9UW8mtAV5jXCqXirCz7hDPxOxpZqI/X59izv7UqLYDIY8EVB2tNa?=
 =?us-ascii?Q?+DztiJL3d7u/Ou1FEKocSXQIQ/uL1uR/WQ2XSW7IApbmGnxQDV0aD3wMLgEf?=
 =?us-ascii?Q?zsXhGKiMnq9s1LOuxZuu5lA6dmDAMUObwp1O81ec50XY/qaQ6RDk3kIxGUaF?=
 =?us-ascii?Q?6yDtxSkuSUZDuXdjY7E8eMZ57vfWTa0i2e1I79LnIlqjjr7oEdof6AWCfxh+?=
 =?us-ascii?Q?9zsmUBSKIl4XQQ7kBC+CrSoosz7Bqx+h32uYrrMfwQJAYT0+f6bVRHfikvey?=
 =?us-ascii?Q?kspdrEcllrAG8Dc6b+2cZ3GVl4L7au+pKLuqjSndqRSkLa08ALCUtjNFst8W?=
 =?us-ascii?Q?eO1dUifR5Ve0rhxyJlGzG3Gggs3skuYRVih8dOAaOZRKmOH7/pLw/OOuYeop?=
 =?us-ascii?Q?P0Y8dutNTRuGjpXXnL3fnO6bMQEUoklHvC19eIFWxzf+0rG8lX44/ZQt5gGM?=
 =?us-ascii?Q?muZpu8sUVqn6/5tG6vhpTZmyG9n+Qi8vizo0PCTPGvV0DXBkQzA44ftT/oN7?=
 =?us-ascii?Q?Zc/GIJDZq7tlFxmu0DpFs0Nq0y47QuEWTX5dbBrBdwDdeLWLENksUXs14+UP?=
 =?us-ascii?Q?S3VXRzv80fLGaFt45+Y/fxsWMVYNQIOm/bqx+g/uiP/0ccb6gnimC51kP3AF?=
 =?us-ascii?Q?ux5OV6zWBA7C3wIE6ODsVOCk+OyDy1konrYCiGV/EeLgD0GD3I1tm9GVKxbc?=
 =?us-ascii?Q?abC0K/c4H/3Yul8WrZgs+UBxzSQzZ3BgZ2W1uOLMD53gslRY+XPul41JH0NX?=
 =?us-ascii?Q?DLkLORlwQlxUcs7M28/W/oepLDn/WxPkKxYrvZOySnFf/Mfc?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d561d89b-09d1-4cb8-6ae7-08df5f7590d6
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 15:17:45.6864
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: v7thSSuuLaiu3y9ZoK+XgJNHGfE5hLLgqGH0L6n9HjQvCcoOvue0ssEocuKGon1o
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR12MB8962
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 1EC7C1A001E
X-Stat-Signature: eay7mych4f4u4gpuymajzs8tyfigx7w1
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797866272-922812
X-HE-Meta: U2FsdGVkX197Ycokh0Kn7WfbJHHTaF0iFXfpRV1ms1gZvHR+oTmSxpKRRArP88AO4zDeGGbdEIbsw4Df5EpxDzaAgDEYgo79dFaby7DRuEc/p5q9S1EPkoxxpd8AySBW+UYTFAu+NpTXCqehBo8fxVcTPCr+3yD/s3dpg7sDeHZCXNHZYniBSRKDC2ChSyJiPaO43OvCBdihVsRvBXv5DSjd0siG5mHuzx3M2o0nh6lrU8iy30e5Lv6PmR4XwI0CMMkQY8t9rqbEoLbtbyc4xBrPI63fwt0i0VCf1kWf8yL8yqRnFzG1g6HIvwsTDckFsISKDg9tAR6KTaMBXgkIpk3pKGFvBjxMK194Umu3Tv7kOeQ5iDkPeLGrwp+SGDpWaagpplEoK/qf0xRfkeiP9O8yOfUnHbzE5JEqncUg81tG5Th/MhROEI2tYzTKH3ZhqpWUO1VRYRe0vOtaVWNmSu66UKrFGoFbUoT1o8ytLNpcbie60mS8I61g1e6ul3Y/4wubs6Xn02gZNQZZqw87l16/2hxglthpPHPnVOyepTunNspishke+YUE0YqROVvJTAdbfRymIMRg4mAOoGtkK7d+9LRhbELyWCj9gN2YeF8AHfL3Ki5drvmUz3NMOy0TbabOJRR0sXqmbus+wZNBVxehiKXaVhuulWz8Svgxsr9wcliOf4vHxYG+9LXhoVzkChQ4yUdcKYrVeBsN1//gXevMkIxG4wk+Qkcj8WMV2a6i+CEFfSTGiS5Bdd5q1AdPMGkCaUp+ScliW2KTmHuP492oHbKoI9PihtpG1HjwacovJdcuo+Z91vJhWTmQmq3VFDkLF5qFHKK1/cynl5BwfC/6dbZJWPhCxqXHcD7uwKCEZJahmhve3lWQKmq0Gr5tg9IFptRuRLua0WlhvA4Yh1/BjBGRE4umTmJY9KKLyG5oYmlFn7QeGFm9Dnf5ac00ZpGA1oGGaC6NJlxq4MT
 jxFGaePE
 9W3gesBoGnwjkS+C51JmFq6DblrnE67L2pJ7lD0uOJKQepXCfWQtoiPAAXmEx006uRROTzoypHXokvovbZ/vkr9kzgYKFXHvYQi08JWbWI3FOh0mS8OueKNYH+94IuYpj1Oj54bEL3ALgmcuYnIUATQj0MM45Yqn/z7eXtiQ4Qz9HX31g+DeduH/EqdlezAdoIDaU1MH/IY/ZBjBi1UMQlPD1X2manlq7rc1r0kEyqhfOZTMGNew9bV/2fhYWj6mLmZspMy4W8Ib/mzd61DLfg+1BrQY7W9rrMN4TnZkGA/cRHKPdgWPH8vQ2TyJpIJ+Kn8EB9FGC7n6JlncRyU4tU0zNE8p1UNyL50RnK3kWvrXbvP/GyXIJr5f2XjEMcjb742ntqS9X8XYqmjY6z2pc7A3ylkkyexZfkJmL1kWY65u2AsRhXRyivrVY0pI0mIcN3/FotMHcI+6sk1COW+eYpxbozqlwlCX87hgoPUZEfIFtYlAVgQEAZVnFzk/cvdfi/L36hofkAUFbA3h2ahOxU8uXPeG1ilg3mriI898tcTKeAJ9ntMObxy5uBKNz4+lgVRgWVsoUsIo7Uxx5X8giq2sMIsMXVHBBN0b+APn+Pc1mRolgRkU0gpe63YvzV+fUdXPEtwIgmuDGmSo+FUyt5/O+Vw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 05:27:28PM +1100, Alexey Kardashevskiy wrote:
> I'd add that there are two distinct cases for zeroing 1) hiding
> secrets or 2) getting guaranteed zeroed memory. And 2) did not
> really work but everyone knows to not trust __GFP_ZERO so we have
> memset(0) right after conversions all over the place.

What? That's not true at all. GFP_ZERO works in the kernel.

When we have an proper allocator API For shared memory places will use
it with GFP_ZERO and it better return 0'd memory back. We can hide any
arch optimizations here about how many zeroings are required inside
the allocation. For now we should zero during allocation and zero
after set_memory_decrypted in common code. Does TDX require zeroing
after set_memory_encrypted too? Or is it safe to read from that kind
of memory?

DMA API as well, I didn't look at what Catalin was pointing at, but
the end result better be that GFP_ZERO to the DMA API gives back
zero'd memory too.

Jason

