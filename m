Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A74E606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 15:25:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=akamai.com header.i=@akamai.com header.a=rsa-sha256 header.s=apr2026.eng header.b=jMkJWg26
Received: by kanga.kvack.org (Postfix)
	id 41A6A6B064D; Wed,  2 Dec 2026 10:25:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3CAAD6B064F; Wed,  2 Dec 2026 10:25:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 26D4D6B0654; Wed,  2 Dec 2026 10:25:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E3A476B064D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:25:43 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 7AF6580370
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:25:43 +0000 (UTC)
X-FDA: 85499417766.07.09AC828
Received: from mx0b-00190b01.pphosted.com (mx0b-00190b01.pphosted.com [67.231.157.127])
	by imf28.hostedemail.com (Postfix) with ESMTP id B2FA6C000F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:25:39 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=akamai.com header.s=apr2026.eng header.b=jMkJWg26;
	dmarc=pass (policy=reject) header.from=akamai.com;
	spf=pass (imf28.hostedemail.com: domain of jbaron@akamai.com designates 67.231.157.127 as permitted sender) smtp.mailfrom=jbaron@akamai.com;
	arc=reject ("signature check failed: fail, {[1] = sig:microsoft.com:reject}")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=fail;
	t=1796225140;
	b=sswp3k7xg1q5JveDVX9iW4ZiWsvZuw6pAyPYOC/Ku7DmbWcove+0r7AOOeEDQGG9kkq4x+
	TdlLcvxoJ4QOO9IA5VAlS2P3SQRIAY9K+sX1+Gdg6zy6hhkrZSBgIjjipUi/BnxqW6klmI
	mg+URF9UPBw1vnAGqUxOI7v+KOmTP3M=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796225140;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oEeIAVZPy74uCxd3xlMeE7XwHO0jvfHZ/n0YRXlduZQ=;
	b=rY5fq8PodMlmCy1YAp1NC7gtW7FJGOtD9S36nYXzY15SCPzB4Va5/N6ZBvu9Por+CZGkE1
	KFUlSqY1FbnfvGLwM74SvXbTM3TK/iMfuYWNXCAvRey1H9n5j2+WxlLuBzkB1ZP2TRz2cJ
	xZROCzQKHR+5RK9HbKT3Eh//gLhYN3s=
ARC-Authentication-Results: i=2;
	imf28.hostedemail.com;
	dkim=pass header.d=akamai.com header.s=apr2026.eng header.b=jMkJWg26;
	dmarc=pass (policy=reject) header.from=akamai.com;
	spf=pass (imf28.hostedemail.com: domain of jbaron@akamai.com designates 67.231.157.127 as permitted sender) smtp.mailfrom=jbaron@akamai.com;
	arc=reject ("signature check failed: fail, {[1] = sig:microsoft.com:reject}")
Received: from pps.filterd (m0050102.ppops.net [127.0.0.1])
	by m0050102.ppops.net-00190b01. (8.18.1.11/8.18.1.11) with ESMTP id 6B2BqJuJ1741859;
	Wed, 2 Dec 2026 15:25:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=akamai.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=apr2026.eng;
	 bh=oEeIAVZPy74uCxd3xlMeE7XwHO0jvfHZ/n0YRXlduZQ=; b=jMkJWg26V7cp
	61LNOA9ge6H6QV1gAbimxnggc2fTPqt3P+Gha6oWgSRjLMAl5NruKApee/x6epgc
	IhDkAqr6QM64gV/rxcgN/J8tsho2on/PMXBvELhh86RVyi355F2kB0dmMEzcWqVe
	I+d+r84/+PHhSP31gA6m0BQrh24OWTPlQ1KT1KsPtx6XqNAHE9ex50a7mTPpe6Af
	F1ix22gLLmDd/d7GN4jFptbd1tzItOVJRGFgf5nqOLzysMZTJON5KeJVWVMbUmmO
	kRaofTtHvRwPzHjOfMhjRVyCbVKqXh9CThS+P/kvGT242UkA9rTL4IPRTBYcUbqa
	+07fHWUhYA==
Received: from prod-mail-ppoint7 (a72-247-45-33.deploy.static.akamaitechnologies.com [72.247.45.33] (may be forged))
	by m0050102.ppops.net-00190b01. (PPS) with ESMTPS id 4ja8sbhacw-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 15:25:19 +0000 (GMT)
Received: from pps.filterd (prod-mail-ppoint7.akamai.com [127.0.0.1])
	by prod-mail-ppoint7.akamai.com (8.18.1.7/8.18.1.7) with ESMTP id 6B2FMWOV012279;
	Wed, 2 Dec 2026 10:25:18 -0500
Received: from email.msg.corp.akamai.com ([172.27.50.220])
	by prod-mail-ppoint7.akamai.com (PPS) with ESMTPS id 4ja83771y1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 10:25:18 -0500 (EST)
Received: from ustx2ex-exedge3.msg.corp.akamai.com (172.27.50.214) by
 ustx2ex-dag5mb3.msg.corp.akamai.com (172.27.50.220) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 07:25:18 -0800
Received: from ustx2ex-exedge4.msg.corp.akamai.com (172.27.50.215) by
 ustx2ex-exedge3.msg.corp.akamai.com (172.27.50.214) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 09:25:18 -0600
Received: from BYAPR08CU003.outbound.protection.outlook.com (72.247.45.132) by
 ustx2ex-exedge4.msg.corp.akamai.com (172.27.50.215) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56 via Frontend Transport; Wed, 2 Dec 2026 07:25:17 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vAiSEAZ+SsYaI94Gu5TgbmXIwLlKcMFHreTEkCgStFoksQDvJQtL4CGpYSMZF+UpaxE+/erC5Kno51kcUzAq5Pdyg+OvhbpF4gbrbA+dRt8TkV+Ealy72e8lY8IGpGyFPoY+0uOg3hqzTivo98eIZSE38senJg+vqKZ9UfFGZsP45H0BCxsUgTCSXqx3aUzivb2+OWFwC419OWeP5hYm5gQR3Q/sv7jB+8kZGnq2ZqP5aorBhxtIGIl3/tBtux+ZYMNNsBuUzDOODuvc4uhN7S93D2s6HnIfWijYXRDqTVA/l9YzKOZ0qHiCO5/UtKXGqR81vl9+9GPLj65Z+fo6nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oEeIAVZPy74uCxd3xlMeE7XwHO0jvfHZ/n0YRXlduZQ=;
 b=VJaqEq+JgUu3bhmdEI5IVDOIiEZL4oc0gd9Rp0h4uJFo4RqSViXTNH4b3YIuSKyduzAJaoOf94mWec/whjpfPGL+6BXnipDTkWjascUv83wC40TveuH233ucfSo35I1hUcQz0G43mtiG/LtBKLNpg40iYZTdZb3tYN+/FuaFm7mSEnwZcpdUlX0z7W25DFZhAP3mwKwVH4GlSpa3kr7IYxP7WrSA8iAMFVzmQK0CSvo6srhM9NBFkWtVe9PMYU/A+TqkQC2BCMB/2RNxIgu8WJA99OlBO9MXcwNRrOoC6c77kjKx/+4sMkQcRIcj4+b9zNZpG5IdVBaFIxhvvdDXmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=akamai.com; dmarc=pass action=none header.from=akamai.com;
 dkim=pass header.d=akamai.com; arc=none
Received: from EA3PR17MB469859.namprd17.prod.outlook.com
 (2603:10b6:303:30b::15) by SJ0PR17MB6497.namprd17.prod.outlook.com
 (2603:10b6:a03:4e5::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:25:11 +0000
Received: from EA3PR17MB469859.namprd17.prod.outlook.com
 ([fe80::5e6:9cf9:9ca6:ea34]) by EA3PR17MB469859.namprd17.prod.outlook.com
 ([fe80::5e6:9cf9:9ca6:ea34%2]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 15:25:11 +0000
Message-ID: <fbf6a8b3-5e02-4661-93c7-eec45b243f16@akamai.com>
Date: Wed, 2 Dec 2026 10:24:43 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] 6.18.y: HugeTLB vmemmap restore leaves stale struct
 pages since v6.18.51
To: Sasha Levin <sashal@kernel.org>, <stable@vger.kernel.org>
CC: <regressions@lists.linux.dev>,
        Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>,
        Kiryl Shutsemau <kas@kernel.org>, Muchun Song
	<muchun.song@linux.dev>,
        Muchun Song <songmuchun@bytedance.com>,
        "Oscar
 Salvador" <osalvador@suse.de>,
        David Hildenbrand <david@kernel.org>,
        "Andrew
 Morton" <akpm@linux-foundation.org>, <linux-mm@kvack.org>
References: <20261201180905.2170289-1-jbaron@akamai.com>
 <2026-12-01-1-daily-reply-0019@kernel.org>
Content-Language: en-US
From: Jason Baron <jbaron@akamai.com>
In-Reply-To: <2026-12-01-1-daily-reply-0019@kernel.org>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH2PR04CA0001.namprd04.prod.outlook.com
 (2603:10b6:610:52::11) To EA3PR17MB469859.namprd17.prod.outlook.com
 (2603:10b6:303:30b::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA3PR17MB469859:EE_|SJ0PR17MB6497:EE_
X-MS-Office365-Filtering-Correlation-Id: 97c6d866-d624-43d6-6620-08df5088747c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|22082099003|18002099003|261009223027099003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|4143699003|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info: pln2TPcDWoMFK/W4v/ENsUOgDBKmKEwadkds0sV3/emxPScIBuwLQIJsJB9RtqkJsO/kcaehqkuOvlk/yqrkk07eUtL6vuPQl2u5FMib7+muKkN4VNQxN1lZzQuaXSWCWB6H8os9bmeou3+5k8QEa7JHNyib+bJivKaSY74eGI5Be7k5JVBBzkzQdnL2GRT2mFGyCwmaMZadOlb78U77Ez6EIEyHSD88mU7oBrsEDzqmwBl6PamO/qtPZGvmQOZ18jU/tQntlG+bxiJvyGzJxHKM/tRBGk97NPGocDoSq6J+vVqwZVek0wX7AP8TSP/1hzm0FUtcmj5YIwG9DQQ99mihs5i2pLLcJdX7uGWDvQT1/VlK61VDdRDOwEarcM8ParJJumh1AMfqmLVi8TyvwAOBZJQYQU1fb8hBgLrOnpdm6g3H1nBZ1uGBnfAZtabLYEpDRA83w9LwWyHNfWEDxTBONLZBbKAWszuhYrKhSQ9/0GlC9nBSuOV/CnkQbukpRiIUobx+/h2QZOHifJ1bRWk9ot9DOgTsQMEtnTG4GzQsiptuWX27V64Mc7UhNq8RUFQhSpaSmH4G4JhpLQNRIaoOHmP9ReIzFZsHGJ9vUqSscDE87H1icWAD6bZm15Ut2D7Lz6eYXOnoFOwehIuA5fcF1a2Hpf1Nj/Ay2ns5U44=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:EA3PR17MB469859.namprd17.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(22082099003)(18002099003)(261009223027099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(4143699003)(56012099006)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZmJub05qTnFIQ1h1TUxmVjY0M0Q1K01DQUg0TitMT2lFRGNuL3REdDY5OWJk?=
 =?utf-8?B?RXE5NDM3QTZnN2tPM1ZCYXhHUzdkSnNGcGovSGk0WTBFMzB3MDh4d2tjRDNs?=
 =?utf-8?B?YXVHS1k5bi9yRmJMRTh0L1liRDd3SXhGYWU1WlV4cGZEQlVFQnJGOHVObll5?=
 =?utf-8?B?S1dIZ084ZjBFbGthaG43RHR6Sk1LdVI3TElFZjcvN243SzZsUld2bXcvYmhD?=
 =?utf-8?B?MWM1cmJFaUhFSWJMUnN2ZmZTcExRVlhqNHpHY3B4TWFpZk9NaXBWVDdHSVpZ?=
 =?utf-8?B?TkdEbFE2ank4UXliaVhHdEo1QnAwQ0NoWHZIM0M2L29mb1MwSXdEejRUc2Fh?=
 =?utf-8?B?dStYNHB6TGR5SHZHS2JiQ1EraUloaEttWmZVSkMzRGg3YTdjZ1lWcnJpRE9H?=
 =?utf-8?B?aUxoV0h2bHpCbnF4ZWFmcWExenlrQlZMNkpyWFUxY3NSQnRCZHVoWHhSZXZM?=
 =?utf-8?B?MGxzNFl0QnpSdGRUelIrSmFBR0xTUEd6S1dGMFNGckFWb0wzSHJhZ25sQXcw?=
 =?utf-8?B?QVUxbHZMaStQQWVPTlNxTUhuZElFUmJkNEpjUWU4V1Q1YUdFcTRhbWF0NkpP?=
 =?utf-8?B?NzFDK2RBRWlnUm9hVDhsdG5VQVZYMWMrMXE0UXg5K2sxbmVJZ0h0NmFTSWJk?=
 =?utf-8?B?azl1cHowQUt1U0d3S0ZSUmhYckRRU2hadXVFWVdzWkdWNm1Eb2ZZQy9YUCtS?=
 =?utf-8?B?R2JFMEhuUjkvZnZ2eVA2aGFsV0VacjNjRkFRT0h3ZUxMbENnS0xQSDJxRUht?=
 =?utf-8?B?RFlqbXBqbG5YNmJhbWFrVmx4eHFqVjdvUGxVaFprZkxGcmN0V1gzYmN6L1hG?=
 =?utf-8?B?TmhNMnBuVVBiUVlPd2cvU1VicDFzeVk3elZlNmt3VUdjVGlNRUQxT2plZUZ5?=
 =?utf-8?B?dCtsWnNrTEdkQ1J6R2dxd3RabkZ6Vk9ZRjVMRGhJNFFSVDdjTExubDRYSW9L?=
 =?utf-8?B?dnBOQmpMQkdUWGgrdCt0aHVjK0Y4TmV1L0dZWjN5blNhMmJ2TlAvaWV3RVVG?=
 =?utf-8?B?eDh0V3hXTlY3SER3Y1ZpS085Q3lBK21ia0RZcUFsSjVZWmlJSWtjaXJlM0I0?=
 =?utf-8?B?Q0VBdldONG9FWFhaVDd5dCtJUmdwaU96WEF5UGdHQWVFNXhDQmxjTDBYYTFB?=
 =?utf-8?B?YjV1ZzZNbUV2OSt3Zi82N2JNRjM3Rlo5YmlObk9RYUozRWU2cjJUc1oxdkVX?=
 =?utf-8?B?c0ZPM3JNYXBETkc3SitDaENJWjArOFBZYXAwaVZob21RWEJMS3hnYUxCcXJj?=
 =?utf-8?B?WE9nKytGWWVyZDJOaG9ZN1J3K09LMElNcWV4MW1MWE9aaVVINEhBUlZLVWwy?=
 =?utf-8?B?ZGR1UkZuZ1B5SWZMMW5tQzg0RVBzU1VITG1jL0ZVZjlSakkvUWtRekFRODBC?=
 =?utf-8?B?UWRGbFhXb3JKSlJGTUhEKzhCaHpYZXpORHgzRmErdWx2NzdZdmZZdnduTXQ4?=
 =?utf-8?B?QkFJdW9ISVoxK0RML2tmQmJDMEZUSEx2c0JZOGRJS0pFTmt3Y29HemdUcDk3?=
 =?utf-8?B?T1RpTzdCN2ZiU0g5Y0xpZlByZHFhMUVjUXRHSTNScnNOVDZvakFlQmo3T3RE?=
 =?utf-8?B?UUxOSHpGWkNsUThHWGxxL2QwdFd4Ny9zNGVub1hGaHBhMXFRRy9ZSEowOU5J?=
 =?utf-8?B?OXpkVVJNSUVBMG85RVpwYXF1MnFnZnhoZHVYRDhqNk5VVjM1VjBJc3ZNTXgw?=
 =?utf-8?B?enFDdWhPR0RLYm1YYmpyWUR6a2drZXJTSk5xR3E5LzdteTQ4OTBNV3pnOENv?=
 =?utf-8?B?bjVvMVNIdHpqYk1ra1NURXAvdHBZZ0tMMHdjOTMxVzdKdVdESjcxV1NvZnps?=
 =?utf-8?B?Y0h2QmpQcVl3Vm5CUWRWZzVYcTBmanplSE4xY1lGdFpCK0ZTeFJ2NW1OYmUw?=
 =?utf-8?B?RGtheldFZi8xYk5UYkNiM0pFME1XVW1XVTYzbWxZdTBma2pZaDVwNUdWSjVk?=
 =?utf-8?B?UjVIOXJ6eWlEZHBNczdRb0VWalRTbEZ1SWRGa0pqK0F3YWxad3JEckFtdUtq?=
 =?utf-8?B?bWQ2U1ZyaGN5bUw1QmZmNDdWMkVjUjRSSmJqdUpkdEtiTmk0aitYK3cxRENo?=
 =?utf-8?B?WkxyRHVDcHFLdjhZd2M5YVY0bVN3d1BRVHF1ZXVaRG9PQlRmb2dxeVZiWEkx?=
 =?utf-8?B?NlQ4NEtuYjZ2N1ZjeVpQY2doVFJuUldvTnZBVWlvdHFhcWswVUgyTkVOWXVI?=
 =?utf-8?B?UGp3dVlwTWtLSkM2WFZ3eTlkUitRaERKVDlqRWRjK1FrRHlocnhwTWF1RFlV?=
 =?utf-8?B?cDFZZmpydW9XcDdhTHhOZ3Bmc2tPRFpDa3VoNlZ4YzFtdFQ5WjZUREdyR1ly?=
 =?utf-8?B?dFN5cXg4dzl6M2tObXpBcDlTdGdPVGVaZWZWQ2Y1UWI1OXVyY0EyUT09?=
X-Exchange-RoutingPolicyChecked: op2Nl0JuW5CWRnlc1ExtYCYUR5/RUICN2v5pCzr/boi8qcy9L1/XMBrKkh9r6rsIvidasZ43GXv8QE1g12XXZBihX7KBi5HGzCKQQAEEUw1ZD2bhIFdU4uhO3tLHToyE6W9DPmDTnzju9RGgFRtzf0lmu6AskzhiKKCbVoX+s+bTCB98OCazHNwfnY7jtdC4KvEL/Gf6BnE5mKMkDM/NMgFg/dv88N0Ei5NjppJZelPsz1I0rOs6eKPt+kGBXdkE0KmPLn0xR5ItrzDlBDldMJXUp+34m1c95lSE6O3pWXK+Sgsdz5et58xPwhXWtwvdADxYCa3QT7PDZYGokE2qaA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 97c6d866-d624-43d6-6620-08df5088747c
X-MS-Exchange-CrossTenant-AuthSource: EA3PR17MB469859.namprd17.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:25:11.1182
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 514876bd-5965-4b40-b0c8-e336cf72c743
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MglAybhSqoQkiREQ4UHOjjVEgBVn0aldlK/NCX7Ns4A1d+/iBTsuoxMOQEqX0UIwCIicBYe/X6d4FmXQJRdFgQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR17MB6497
X-OriginatorOrg: akamai.com
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11984
 signatures=596817
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 bulkscore=0 spamscore=0 malwarescore=0 adultscore=0 suspectscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2611040000
 definitions=main-2612020061
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfXy7WYmSJT+zay
 dC1rnHmXmjkVyl+Q3lzXD2Gaviq/9Vt5zyeEJRwxIQvyvwRFEVBrJzq40jH9lKUGwz9tHtucRSe
 mSlChZJkFKz5JSr2vvvM/T4txBed6bg=
X-Proofpoint-GUID: v0ci1WqMt3x5_PJRybG_p4bqsKHLydKE
X-Proofpoint-ORIG-GUID: v0ci1WqMt3x5_PJRybG_p4bqsKHLydKE
X-Authority-Analysis: v=2.4 cv=ROcmjIi+ c=1 sm=1 tr=0 ts=6b10385f cx=c_pps
 a=3lD5tZmBJQAvN++OlPJl4w==:117 a=3lD5tZmBJQAvN++OlPJl4w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Ifg-1AOnLHOf1gn6spyb:22
 a=Pq72nHwyFlvh3xMh7ENp:22 a=968KyxNXAAAA:8 a=zZ1lGP458JNaOKxFhD4A:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfXy18y49Rc0gr1
 /LkLyA39JM98Y10DrPB7Tw0RLnZfA5Qd/KYSo7i9/IeXa8+t9e+LfftTAPvcepsIuBBDz5u8ewd
 1Tt6KZZPE0Qp4QTRo04H5EHeUWAM6RH34zXU1rGkRMbBSInD88hzJ0KWQkMJzvwnAB3qKyaCK55
 TKuLMmXcDmCTeE/AJ8WakXWD3klaPVOVOssZgQmahqj57QrFAfi47Wt4OFqoDFWqRmrBZT+v/yy
 EnBZWK8XGnZsecuQ/+RHzkap2LDQP5eO6z/p8Bqn1Lxkdm8NcG80kg5ODcoKxJTgTl1M81xiLGA
 vnJ+hY0cvcZ/eUaQ9e2XYbidYmGDNzD0/wm6SpfcW2C6qDE481bXC1mOS2/NijlQptlJoTgSmJS
 o6H1o3V2P1N3VK0Jzy5ovS6+YboCMwu19Ppv/dGuMieD1XxE3Ei7g4dUdanI4fqspvvsRBPsWaf
 4bpSLS4xvfHnzWwuzKw==
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11984
 signatures=596817
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 bulkscore=0 suspectscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612020061
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: B2FA6C000F
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: 5pb3gi68x6jnats1fdhxr1nsdua8t1du
X-HE-Tag: 1796225139-963451
X-HE-Meta: U2FsdGVkX19s/mPrWkNYALmIqbgrQy55PsryXlYjf3TM6kge1SQxRKN86Q4kREnqL33bqcDFZbcXF04Vj49FN9OP5v/UtFR0Pld+bLPoUe/APi87XrKRn6yIix4MFhoMpQ6VXXiNxZj3o2A3YSG5o2rodEKbKQ51u0XhHAfk9ZGdwfN5GXuWzrcn+Odd9yrw3cN0LMomHN1Ht4pFuwuK/sgxnN4aT3qTu+1J9CK+qM/ubVuTVOuoh1gn2jO26re0bSC0JMKC2Gjzf+InrOjSTveUEoP4MzWhuS5m7eAkck0p9TvelINcl9EdzGoD+vR1I3emEEETyYFEdpvyh7l9DL+xn5XFSaZWJWEEjfBvZoVhDfs2SlXU/Ynvg+Zv5W2+wPSiC6BQa7g5GmpF4kLbSm8+nAMXUP4ayrjK26uB3hmWBUaxReN2c6AUcBkS456v8+KiGnSSVyxxktxABNcjrCPxUm+EDLbfQK8gXp9yC0qebO7NsCRcmNoRDMzqKnI9WxL/EkeAG70Ou0r1H4TpHG18e8wJvx1fvEkaW7mLKEzwncqja180un8f1t1E7R4lVWfiw1PchtovzKyWM56nAL35ImENE2oh85cjZn/XsFJBQuB0l4wBj2rp8wa7m1N0UmNlZ9v8Eh50xj1LAdM1hmrUBctytt9HAqiv610HlpCkFT47o7UculN18PsUzzR0rLh/H2UDzWJ4NYSJ3oh2t75JzSMe07ajmg9dFhvYGSNo/XA2/L8fefdcogFIBj2dHVPHOlsjFZD3BDbLWZwkhJ72cnYdfkjQTiVfraZNWJMWGqX9CUXS2mIpJYXDpkJH3t77VLs0xcaGhPjkQ5ENRVlMr1V9NKjiVQmCq/S9wMNmRyLek0lyBAbGRxnHmc28x/w72syZs1B3wr5/FWOaBYGOPOQwh/Pz8eHjRnHiIZ3LQhx6zNWOojuzqorOcYD8BqJ5/tRKPqNJczFKg0x
 8nr9ah66
 pdBXhJGRIgdZEKKRBDbW12118E9B+vNhSQ9l0mf6aZfSkues4VpDguFolAgXIdO0wsSGLgJ2quS8GFBV6jNFbmuVsMsxRXMKwBJEnlvAOKi0i0DE5VQfjBQPoHlCLNHoGBkEJikCM+M2CqhSeQAjfS/nTsaxGJlj2Nqg3sStYuC/widEP4HB3owMYHYxQgZge/GMtvNqTTkTNOAQv/a4CLroYK6NBDzM8pm0HoFfea1yX8k+/YwheI58GCA56N6I/9JX8biIKEmXyoRB35LFt9KW79yy/1h0QX4eaQcMrqlKjJwqJQKEFJOd8Tm+MPSzYsqxVPHy/VeJLJ7jremI9yYMUrauneyQ2DSe86egIBOE2pC5W6S4hVntKY0f6GqFvLD8X7XW30HUlGS/+MCigAljRJKfeOam5Ib+CKL79+S84s3gHvcKYTCfStCDUG6XvLvlmildb3F/m5BEdUwm4rJY0xfeLt1xI7N5VU6AKvQlU7sHABi4E7uTYl0xUCMZxWPYSfE1ku44ldiYpuvc9tCpw8LxfF5fACp7jMGA9Q9l9GrCv93h/eBrAh4noOoTs+XU10O27SxVFNZftKIGPdE5a8TyoEmcMgokByfSPpbCIQqDY5vI6wkbgOjUk4u5it5j6RwqR2uSojJ+p49QvQBMlrkqcrJX7jCWdBvG9NEdQtvK82UMTKhIF7w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/2/26 8:48 AM, Sasha Levin wrote:
> !-------------------------------------------------------------------|
>    This Message Is From an External Sender
>    This message came from outside your organization.
> |-------------------------------------------------------------------!
> 
>> Reverting these two commits on v6.18.66 fixes it:
>>
>>     git revert --no-commit d73f79d1a2c2 daeffb841bb9
> 
> The revert of the c7bde43f6daf ("mm/hugetlb_vmemmap: fix incorrect vmemmap
> restore in rollback") backport is already queued for 6.18 and 6.12. Could you
> test 6.18 with only that revert, keeping the c0b495b91a47 ("mm/hugetlb:
> refactor code around vmemmap_walk") backport?
> 
> Once you confirm, Muchun's adapted fix
> <20261130035130.2441486-1-songmuchun@bytedance.com> will be queued for 6.18 and
> 6.12.
> 

Hi,

I've tested v6.18.66 with only d73f79d1a2c2 reverted (git revert 
d73f79d1a2c2), x86-64, CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP=y with HVO 
enabled, booted with init_on_free=1 so the page sanity checks are on.

The reproducer from my first mail now exits 0 and dmesg has no "Bad page
state" reports. Unmodified v6.18.66 reports on the first run.

I only exercised the normal restore path (shrinking nr_hugepages). I
did not test the vmemmap_remap_free() rollback path that d73f79d1a2c2 
was written to fix.

Thanks,

-Jason


