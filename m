Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5AC2860C4A62
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 17:42:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iMlA13RO
Received: by kanga.kvack.org (Postfix)
	id 241C26B05BC; Mon, 21 Dec 2026 12:42:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2193B6B05BD; Mon, 21 Dec 2026 12:42:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0E1806B05BE; Mon, 21 Dec 2026 12:42:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D3A976B05BC
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 12:42:40 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 77A85808D4
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 17:42:39 +0000 (UTC)
X-FDA: 85568710038.12.C5E6883
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013062.outbound.protection.outlook.com [40.93.201.62])
	by imf20.hostedemail.com (Postfix) with ESMTP id 8CF7C1C0004
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 17:42:36 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=iMlA13RO;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf20.hostedemail.com: domain of jgg@nvidia.com designates 40.93.201.62 as permitted sender) smtp.mailfrom=jgg@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797874956;
	b=ZLMAB/tJaeNa/mUbQVMbuBEU2NJUytmBsWcs2qKwRXDQgH6vyzizEQPeKkUtvHSEiu2kT1
	zLXuQ+jFGwEHdXiGCN9FFo4ajNSXR78zaqjPzn3HOwpJyXtRkvGB7CG8vR2q4DavUA3RK5
	3IYDC3fT+BFpZ7s8r7/MeRexs5cvmOg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797874956;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HWclsZ9FWnr6Wg3wq9h26Ny+e4WmKo9N74vN5D7KsBw=;
	b=sWX513MReDXW3wcPiy+ItbnS0TPQnOGeDYzJGXDrAfnP1qp2ZP0S0IZSNeQGtFMfCGpPGp
	y3ubohc3mj+GBXToKx20kLevZ5b3KCFHCP9CG+OuxaMiEpKjLivCCCLpZ5ry3w/7C0dHjC
	u1JFZCfWuDjVNgFZALcFT3bwOAqBhi4=
ARC-Authentication-Results: i=2;
	imf20.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=iMlA13RO;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf20.hostedemail.com: domain of jgg@nvidia.com designates 40.93.201.62 as permitted sender) smtp.mailfrom=jgg@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a7TPY1JdlDedk7aGOpHOWIIl61PajsEovPbn2+TilGj+M4tdja/tKbzg0HS0HT1kYo0vjEU2bIXtqjZ657yQcGdkx2HxEU6UZhKJU4RbUmJ6rm6odm7wv996X/TlTQpq7zbuhdjw9/+KiG1PASkdjjZJjEuJ2e371b7EPNXGJHR6IqQLWeasWWtEB+H2Imi1EG+Ovx5Hi8NsON2/NXM5GULc8ir+rSuJhAfu9dHFJ1+OWhtk7tfCgsgPgl6dCGk4/IQZnZTX3c+33gqqgann9GUivZWQRFSd0rWoffeytVZhO9HyBU5Xea0w2PwTsLA43Bz7N65Xd2U1WnZXDgetcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HWclsZ9FWnr6Wg3wq9h26Ny+e4WmKo9N74vN5D7KsBw=;
 b=OswdK3toj3AFFxKJU6IUlsqbjxjf2aPBh51I4OOQDce6KilDBVPc1xYuK8YzsuNwIRfAvgQCkMa9dq8h758kPVs+syChjlEyuJ7MZfaNQPjotekcPyLH3P44+jq2QpQ+3COFW/7tmMnfEZK9nxly4zSd3CcEaIZObSOIZvBT4dBJAOoKRFV0xNQTHJfxPJCOerQN5T0j4hzySlPqA16pZfZygVifN5T7MvHJ3NOyW6e9Jh+ZWotMEjiJFiPFhd3bwDpqUCEWs2ouR7ej82sjFF5nPrDGGV+p7RdWlDcWCLGYHyODtPbRyq8SM/3FpltieUD+UHOLODe7C2oHUtYo/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HWclsZ9FWnr6Wg3wq9h26Ny+e4WmKo9N74vN5D7KsBw=;
 b=iMlA13ROAC+Gsn8oh3I26gSgbbGHsGkNRWH1ccse18NXxrJbn+sYD24ivJsTS9+iYac/BGXaDksAfsRqZSS9A1TatPob2/9XUuBChc6bCRj3l2Mi2s9zoi2ioow5whFc5u5ckZoL1RU4QZ7uX00PXHAM/7i5EAL/wN0oqYETQ8tCuXamVf0v55MqBYyWZn2nVyDWWiwb26l4sogAzQE/z3GlmXJ6I5sw6YCHVbH/muuhXcllwWw70c5bHHA/fkiKJ3NKYbXzd1xkE2B2TjYfUoG+RAmu3wVPqTeBA84Q9egLZ9AuRYl37Hn3iR7jIiVUlBd/LVSVePcMfP+wgm33TQ==
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by SN7PR12MB6689.namprd12.prod.outlook.com
 (2603:10b6:806:273::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 17:42:27 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 17:42:27 +0000
Date: Mon, 21 Dec 2026 13:42:26 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Ding Feng <dingf3ng@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Yiming Qian <yimingqian591@gmail.com>,
	Keenan Dong <keenanat2000@gmail.com>,
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Gerd Hoffmann <kraxel@redhat.com>,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Philipp Stanner <phasta@kernel.org>,
	Kevin Tian <kevin.tian@intel.com>, Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	linux-mm@kvack.org, iommu@lists.linux.dev,
	dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] mm/gup: check write access in memfd_pin_folios()
Message-ID: <20261221174226.GI130723@nvidia.com>
References: <20261215142008.23424-1-dingf3ng@gmail.com>
 <e5f06147-a710-4a11-8ed5-b743835151b4@amd.com>
 <451c5832-5c09-4d21-bc1b-4f9b0ae31955@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <451c5832-5c09-4d21-bc1b-4f9b0ae31955@kernel.org>
X-ClientProxiedBy: YT4P288CA0036.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:b01:d3::13) To CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|SN7PR12MB6689:EE_
X-MS-Office365-Filtering-Correlation-Id: f403665b-6f03-4052-ae0f-08df5f89c7d2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|56012099006|4143699003|11063799006|18002099003|22082099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	cR312hk1MPPVYdX9kxw98Tj2wiMlAi7dZy4IVVoq/z9a1Er5Z4GhwfP5s1oaF/rhrhz+lkbsKKUtGXzgXKbEuq+omHBRn9RUaJzrh05eUKC8tx4BfbXUmz0p76IkwR6Ybl6YmppkONaX6nBSKwYKMfijsJFi3TjLAELXtBMCXyluwjgos7zqAnnfHV1RwwV2/CFv2FrW8FSIKCw32l3syQfL3QwiDcA+jdL/R7EwlPJO6W8lovQjqWv21xLrD+nOyzycd2bioieHBU0//Kpft+UYd7zx9cZfpm7b2+j3WqV1aQK+uikxC2BdL+qf2W1xKsX3IhYaHD3MC0hKAbGVJoIRkMWzclWeMOeYMY9t8kOnAjCN/o6Ez5mLz9JAsYpj6mO1tXVoG+PSR8sRAmJmpZfsF6m2/R7wk/UwDps6exq5ZBGdfoaQ4Jy5ilZzdK+FLS1E2iGH2ugc3uzP3HyIFiDuaCOyzASuS0Nwmb9IJHGUgOH99GxiX24phXWMriSVMJQ7lD7/3MYEWrvzPp4ZKPwLTJAhkUo7jvf8SEPWDE8IBwH/9prOUfqRJ4tpbUU+8M83I1LWhKyo26fbtCAJM/SbC44+qByIeLhpK1U3ZTX4bi417lovNetxCuCQ3Xd8R33CM+AmLsgIAm+kCU6jRykIIBBZ4xgfp+7Dnu1/p2o=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RTd0WWUzNlFGMW1oRXU5OXFqcS9KcmhPR2pRUUZKWi9KYjF6MTlDRzc0dFox?=
 =?utf-8?B?RlU1VlBwa1lmUEswcFpZRmxQRUxZRk9CdE85ckV1QzVTVWV0ZGVFSUV2TkpX?=
 =?utf-8?B?VDk0ai90VmxZTldEUzgxWW96a0NzdlpRNHRhOWE1aytqU3QzL0hHWlRPT2JT?=
 =?utf-8?B?WnI5OG1IWjNENTRNTnIvMDVKMUlaQlh5ZEhFaWtxNWU4cjY3UnNjY085RExN?=
 =?utf-8?B?QzZEdm9kYzM0b2w4WXJaQk1JOUV6d1MrQkh6bU5iWE4waENURWMzQ3gxYVJ6?=
 =?utf-8?B?WmNyUkFPeHI2M29YVjJVZzZVUFd5MlNBWG9aSFV5UE0rK1pJSktwN3FhQWM5?=
 =?utf-8?B?ZzdKK2NBdTNYMmVld25UelhXbW83RUpzdEV6a0JYU296MXFtR1kwYUpSaitz?=
 =?utf-8?B?dWI4TTg2eXBPblNrYTVxWlkzVzdBT05BUUQ5bEJkR01pMzl6V2x1U2RjYUNq?=
 =?utf-8?B?d2hIVllqZk5PcmFoNUpBbDFvTzZFSU1za0lBZisyczZRQUlDbml6K0VVK2xM?=
 =?utf-8?B?RWlHTUcvQkR3QkZDUWhTL1QwcmZ5cXhxV21NWlBnenQyVEpCSzUrTGgvTjNJ?=
 =?utf-8?B?TkVMVmUzS2RxWmhUNkJBcWJld042M2wwa05VZm5tNWpvb3lCek5zZXJ3Rk1P?=
 =?utf-8?B?ZkMxdEgyVFZXL05hVURZTUFpRjJUSXZhWExZQ1lzdzVrVVdMUnVXOUtoY1N6?=
 =?utf-8?B?dktnbmdHd0FYVUlHb3NYWjBxNElxZE9QNzREeVVTVEJlL3BZaU9Zb005Qyth?=
 =?utf-8?B?blA4RnB1TmZBK01ZK2NkWVdyR2I2TUFvY2VoTkJYdjZiTlBIYW5YVDdaMDlq?=
 =?utf-8?B?eUdkRzNVWVk5bmkzRlFxV0JqRWRWZFlZdGJaNW9mQjNKY1UxYk9wOXhmbWhi?=
 =?utf-8?B?L0NJdHFFMlE0M0ZyaWRhR3JkZEkyNUJsNHRMcXJVZmJRbEhzRGwxcWNxRWIw?=
 =?utf-8?B?dDNhdGNUdkwxdDRzUW5UOG9vTWFNcWZBdXIybTU5KzlWU3RsYzEzUGo4cDF3?=
 =?utf-8?B?cE5GaUlmZ2lML1VSa3pmRjBZSkR6cHpWVEtzQTNnNnpVMHFhQVZJNWd0Tm4r?=
 =?utf-8?B?RnFuTUhHQmVOL0ZUeWlmT1NFc3JyTVZzejZXZGJHTjZLMHBDRlVoOHNsTk01?=
 =?utf-8?B?Z28ya0EvSWZLTjhtQlEzd0tMcmx3RHBGTFJ2NlBUVkxsMUVTWE1Wb3l4OHh5?=
 =?utf-8?B?UHJUTzh2RVp3ejEyQThPcldpVFFTWHlKc2NNSkJmL3dRNm51b0RublRuSWN0?=
 =?utf-8?B?ZXhlbjVuS0xNSElsODRqSktjWkN0S2xDaVY0aDIxeDdEZVhmSXhoOG1lSEVm?=
 =?utf-8?B?ekRiM29UZmtQK0NJVUNTVnowdCtMeVpsUVk5T25zTEZUY2JEMCtXaysraVpX?=
 =?utf-8?B?b3JoemtVRTdGckNxMEY5anBITGdBZVJQL0ZEczdkOUk3YU9LTkx2NFJ0dGRV?=
 =?utf-8?B?SVo3VElVanhCYng3ZHJDWFVZM0ZJYU5uakI4VHVySTZway9yTVlIT3hUN2ww?=
 =?utf-8?B?U3FRUTlNYVh4NkdnZnF6RXd2dmwySkJxZExSbk1RbXByMW54M0ZmZzJRTUFQ?=
 =?utf-8?B?ZnJDQkNvTEx1QmpDNDhSbC85YlhJd2pnUVp5MGE1SDhWekdPcUYwaXpZSkM2?=
 =?utf-8?B?dGJEa0hsaERRazJjMUtrb29LOHlqUjBYUm9MSUZpUXdOVXk2eVFtYzNGR2c1?=
 =?utf-8?B?a21IcDI5SEdGMUw3SzJwVTBoUkFJOXhkZ09EbHVQZStYN2diRkRwVmIva3l5?=
 =?utf-8?B?MjUwWi9BcG5NMHhCSk9SeUNnZ29MK1VnV2xrWXpYaVZWbmUwa3FFTzEvdkJz?=
 =?utf-8?B?SEpaNERCRmtzbkcvbEpheWNUWVdXeTRPWWhrZW1WcGkwaEVQUUtiWCtmK2Vs?=
 =?utf-8?B?THhhR1NndWRJYXJkVEMycFQvNWt2d0FGbmxlUW5MU3RXczdwUWFiUXd6ZlFm?=
 =?utf-8?B?RUs2Tm5CZFl6bzRFK3ZRMS8reU4vZURzakJTK1c5Rks2YnYyUWhQeVJxcVo1?=
 =?utf-8?B?emhrZ0w0SDMxa1BIeVNEdmJGeTY0UVcydHFJUXJOaVlyRnRRbys0NGtNYlQy?=
 =?utf-8?B?YmFSU2toQVJqT1I5Tng0MTBsUmFuN3BpQllVZVRDei9Femo1ZXpzaVVRU2t4?=
 =?utf-8?B?c2JCaGhQVWE2Qko1d1Jwa3FSMjFVb0lZdXhuSTdWTGQveXNGRnFDa0d4ck9J?=
 =?utf-8?B?TE56U3d1U1FVZ0pJWVRQbTdqaU5UcUlkNlplbndURTNkYVRhVzZtNWVGeFQw?=
 =?utf-8?B?VFJLRGQzMDBnZXdFMzg4bWVzeEV1empOczJjRnJHWnhROTl6NUZGREJaOCtw?=
 =?utf-8?Q?P3zDaS6/IRb0jb/V3u?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f403665b-6f03-4052-ae0f-08df5f89c7d2
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 17:42:27.8585
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lk1tHM1PnGKM8DGH6B6xBNnrH/Pf8Ta+z2DTZyQCjwvwbMDc4RUj1pk69vbfL8Dk
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6689
X-Stat-Signature: xzusdrkzznaihzwo13gtchqerbx8md8d
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 8CF7C1C0004
X-HE-Tag: 1797874956-196422
X-HE-Meta: U2FsdGVkX19Ptmhj28m4juQ38NxRE+a1jreMRFqm7KmRnG+ywCiHzY9XuCbr8q7Jz/aSdBqob8So4eBZiVoAPTMlF51vVKwUhZfwg6BLAm9jSCOXvfvZPU88caEOTNHkDPxywxUHHx4VPushrRzfVpFJbf9Pnu/354zc1vPWxSCUx3uqjV83+OM8M1wD3zfn6X4Ue2rFFlFpb+PlNzpM+Udi88U+Ynv1yY6QfUq2NNF1g3MgNAr+RXpdLYhhZLst1dZ+NJVE8PeX5VDC8UTbWaZO4bwbtO0n8jdzUCAJe+WIieSJv5ObgHPiEU8oQgHd1LOU3fBVJDVX33Jvk1SbiM2A9LJ9Z02EnxYP25+0LM6kpXi/yBj9ogDSEl/RNi+wL8BYlyw0cW89zF+VaqpDXo6mOtwZp1+91UDai8IFqB6QGMnJxaEz3W1Ua8msLFzgD+clNbFNKIMIrGzVjzDF3kaxP8FVhlQs/SexxCY+jsjY7ixp0P0aYywozdqpx0tzBQJeBi8lVC6dNnQyVveLwYsCJuOFRdJPBZ7ygwTTwwhEKdmIwOJQo9GhX3Z69Q1vMHLPzNWiN2U2OU6Kx1BtEVXwGIVOdqWGuPo4nuvIp7XHzuT048EPoaeZTIX042uyP4iRWA+yaP6ce5tVD83UA0wocleJsNyx3eOptlpGMeuWfmHvijW6xo44NwrWftpMc5kmfjTyOyhtJJefr5kEfOmK9LqQbLbMbLKJjZV6uZc6J3OUn12GGNTG3XxcqIcvGnVFp0Y0Qbz3yKG5O4QQL3tMXkqhNtU2Cb2853ZlLjvwS4kwqzX8x5PlV6AkDCp4BuLlWPQxXFc/6Ow9NGiGOmnQPV+hTO73WzLzsFbU3q8o2W9aWM1LbixRuI/AW6tvd1IhkOdCsAWyUhXGl+QfMBE3A036kNWVPWl/FRMWA+8xxdxxcKR7JnrVa/S66lWqna87aaL0fbe4ql5pP5I
 drl1ENcJ
 ZbExSbLRf6KeC/m2RFBgq0QXMbOzBK5FHk49JJh2rLLPu9pTVrsngDpE9SJRGbcz+Dud7AFimBWRAY4wrgqx3Mpc2R8SO1FU5oDf+ay5N/3Lrk7UR5LH+zSzYKOyJF6ivWFhm5DG2zvJrb860573R0HDreqyzIEh+4IV2sAzn4Ull50agVJFZYtLt3SOq8YIQXC0DB/K6i70P62p9MejBWSUtx3apUvKwRR4iAjhFNWouwHEsh8YJJeJS3qn8dGlK7nav0K01iu43yMxyXYw6ib+BW3jkHZvz5M4/ZYgunRqPsPlhv3sVNcvz9MwcPmOznpZAnpyL8SL6xofUYuM+ssY3CzLAksmYDGFnU/usfZWARybakDfGeX5TPq4qtCmvwIFcywurVmhX1XIXoXYjS79OR7N0UQkshClLHWTgSonTWEcf7W+eKJEMdewRiLtwMUzNmFU0vMN57CjocZNeeAOtH3jfaCd+m+ddbi43Cn5R13CzK8zPjehqcfaOCXhcCiI4SaAjAf2fc3AYN8nGJxqsdUr9b48gTNu8vWHcQjLvEZmdyNtH1P4VqWO7O86cCLlrd6Ha+2YtOpAcatkJ5LQWAzfv58SCXvqi4YmiuSRS6bl3l2tAQdlJaf9YN5CEG6MYLbPq0uIw5yIw3SOdRIkR8iUM61hUdS6WSsGjss39zg2HPMao+Pl714c/+fbTB9qEtQKSWjGe4He6t1tU+vh0ImmZL8B/8MU/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 05:14:39PM +0100, David Hildenbrand (Arm) wrote:
> On 12/15/26 15:55, Christian König wrote:
> > On 12/15/26 15:20, Ding Feng wrote:
> >> memfd_pin_folios() pins the folios of a shmem or hugetlbfs file, but does not
> >> know whether its caller is going to write to them. udmabuf does, and so does
> >> iommufd for a writable IOMMU_IOAS_MAP_FILE. Neither of them checks that the
> >> file is open for writing, and iommufd does not check the write seals.
> >>
> >> Add a flag, MEMFD_PIN_WRITE, for callers that write. With it, the rules of a
> >> new shared writable mapping apply: the call fails with EACCES if the file is
> >> not open for writing, and with EPERM if it is sealed against writing.
> > 
> > I think we should just always assume that the pinned memory will be written.
> 
> Yeah, that's what I would want as well, if we can do that.
> 
> Does iommufd have weird use cases?

Of course it does :) It currently has uAPI that allows the user to
request read_only IOPTEs for anything that can be mapped.

It would be a regression to start rejecting read-only memfds used with
a read only IOPTE at this point..

Jason

