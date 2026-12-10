Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 269EA606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:37:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=L5u2SHRp
Received: by kanga.kvack.org (Postfix)
	id 0C7046B063B; Wed,  9 Dec 2026 21:37:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 09F7D6B063D; Wed,  9 Dec 2026 21:37:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ED0616B063E; Wed,  9 Dec 2026 21:37:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C69DB6B063B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:37:22 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 61E974054C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:37:22 +0000 (UTC)
X-FDA: 85526511924.01.E2E4CED
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010044.outbound.protection.outlook.com [52.101.46.44])
	by imf25.hostedemail.com (Postfix) with ESMTP id 4FE43A000E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:37:19 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=L5u2SHRp;
	spf=pass (imf25.hostedemail.com: domain of balbirs@nvidia.com designates 52.101.46.44 as permitted sender) smtp.mailfrom=balbirs@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796870239;
	b=Diw7IdGC8gCF2yVPb3nHR4gAcY3zIuNvjRW1MUg6ydEKElZ9daeUeJ064Nh54XPbvuyI0W
	gi+kUd1t552wl/bAjFPI9bSmmsPh33f0ApPhU8XpGzqrR9iqy1njsA90h/493aaGXbhqyK
	navg2bkT1VH4WxgLluFBIWc6ZN0MTig=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796870239;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Sie4JW4ZYjTc6laRd9V8MjEVhMTzvnCna1mMPdMbDaA=;
	b=vtiixJcy4pZNlR5nYpJOj6qojPTAxmT/hKFdWOq+DRSakFDPqfSrQqzHXNjrzzE2c1ROFP
	Ili3d5ai7T7jasHhBf587uxo8aszES83HkP5mgbTtAQas2lz3T1Jf7Vhui4XwK4kCTUKrA
	4PoRlsucZsd7em/nr+tUN91AhMbQ4iY=
ARC-Authentication-Results: i=2;
	imf25.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=L5u2SHRp;
	spf=pass (imf25.hostedemail.com: domain of balbirs@nvidia.com designates 52.101.46.44 as permitted sender) smtp.mailfrom=balbirs@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b6jq4Y4uc/vUl3VppDu0QhFwQ9X9a1wGjOy39yE1UOpqwUIF8khXWu0Ijpvo9hkaGDEPWw42ywif7585lMfGD4j6MFXrDE0+SK8gzqlQCvDaIgtF8zI5X9nd5kVudJsj5v4SJk/yOihj/skScNGirH1w/kIdZjraxQ7/s28g9lN1TT35aCmiWDd7S7f3zz1Yk3qawUlOsWv054Dfpi1JtheL9O5KUSZQudCGjVJjPDtOuyy5m9bMlP66Bsoge9GhGb9u+m+Ncz+EUrdFzJe1BAi6qSmKvYoVMh1oz/5+UwT7J4Z2LrtTCMQsZOI7PslgOOHz+VVzIAJWeIbegkUgtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Sie4JW4ZYjTc6laRd9V8MjEVhMTzvnCna1mMPdMbDaA=;
 b=aOydCfZTogPgUti8gVC7Lgg+GcS9/Gd+zk0BoVte3sbR676G+pwNReKULHetAJl6jTNVdK4ydg/WMYn1VMMShkQk/J74lHqTWjmd/dkH/EXW5oGVea8UBACx+gLWMT98AVc2xNvEow9JK7itD0hNdRn9ye5CyL+TJscWOO7Kqv7cn3OsNXr8z6OoYMGtqK8tBR25TRLs7VSqjL3myNAbnyEwJ5Go6O+bbEBbdTgaCH3QFLGkCM91lF6y4Ygf5hCyuFxFV+x6EZEBmDHv3n8NtoV8hvq0Ra6wanXEITe34MO6Vs7Z0ZW6klTRTg9AQ6cqNJnNCIcvqlpFtLPQ2ahXLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Sie4JW4ZYjTc6laRd9V8MjEVhMTzvnCna1mMPdMbDaA=;
 b=L5u2SHRpfk1vkO67Ux5MKd6ihVEABfL4e41qfryPUJ490eC71lfPSI2YZiwcD+lyNGBosPmClPWQGgDGsqGlOg9MJW8d8aXsmd/NwuixRj7OazvuAfvBWyQuXRFzOJchHizlhfQa9IJLoTjXuFpx8QJ69vvdK9E0Unhj1d9kGAiKnFQYlRnOpCXv27572DDNMOu292QIvQiOIXbiY78GqOJXLtW1M7VdshwAiwqv5TKJD8RrLdM67iDbk6foDG939lPoEmWikH65RbkToDjfIqIcBDnInKotKmYs7UgCQX6AEyS9Q8CtZEtWFm4NWa/5YorBvl9LL9LBtyYBQ1ODDA==
Received: from CH3PR12MB9730.namprd12.prod.outlook.com (2603:10b6:610:253::9)
 by PH7PR12MB5807.namprd12.prod.outlook.com (2603:10b6:510:1d3::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 10 Dec
 2026 02:37:15 +0000
Received: from CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128]) by CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 02:37:15 +0000
Message-ID: <8214d1c2-7127-42fa-8c0b-4bb1a9e24b51@nvidia.com>
Date: Thu, 10 Dec 2026 13:37:07 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/3] taskstats: complete TGID accounting and a
 lifetime task counter, v18
To: Bradley Morgan <bradley.morgan@linux.dev>, akpm@linux-foundation.org
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org, bsingharora@gmail.com, oleg@redhat.com,
 cyyzero16@gmail.com, thomas.orgis@uni-hamburg.de, shuah@kernel.org
References: <20261209162423.843454-1-bradley.morgan@linux.dev>
Content-Language: en-US
From: Balbir Singh <balbirs@nvidia.com>
In-Reply-To: <20261209162423.843454-1-bradley.morgan@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ME4P282CA0009.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:220:90::19) To CH3PR12MB9730.namprd12.prod.outlook.com
 (2603:10b6:610:253::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PR12MB9730:EE_|PH7PR12MB5807:EE_
X-MS-Office365-Filtering-Correlation-Id: 76c9ec1a-82cc-49a2-87d5-08df5666806b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|11063799006|6133799003|18002099003|22082099003|261009223027099003|261022105027099003|261022075727099003|261028144727099003|10067099003|261026140227099003|56012099006|261026121527099003|261021121427099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	8wE81E3v69sKox2QE801KkggnKqp1XfKB4NYRPQrFDcdsKSSu8vuzkDgPnh+POO0dSG1tfgwtMr69inE8zpNSOw5xNG++qKDRvuJQd7fylaGuKvTCX+mkgTxohEKTt2SdOh9bLWNraBmgCfl+XmHwBFUKUn5rzaL/qQHGmGUg0o8aQa/2924+VR4vQU3GYetv8Zq5LdEMv0dGBHvmvNdTXY1j+5h3KPEZgL1LBha+ddki59UHR5lqPUDlqfIJldYoy7N9wngpf+OA05eNBGOpwbZ+99AykZcoHd2rQjbC6/mNZNiHoAGU1kL4sBXKuSzwoRpDgfer3g1CCr7eOWEzw9CAZWMcrqciAfCNWRb0foHqV2jAPqgg/URbB4BkWtBI8I8n5Tba1rgxxiH7pnF1ARlR4SOe2NRlXqc6ht6/S4FlcZ/ySLQhrhbkVbOF8HRe1ZJBb5YN+M7ezvUaJlz5ULPU63AwDOpVBSyQQbDI+756jflUDvWI7f7VcQ05HE4A7QVX9XK3IkCRLfRp0lxqimQM7Xe5Z9NW9aIEiCMeWS7uaB0eCx2ZwGBPDOlkD3CNvSOQiSKQ2sxpVADmbMxzi3C2b7sTFabPQ7IoUz6s0H9wpujD4P/cXNBGz1UQU4k4zJBPXZo+rFCDvDw8PbjJ6slEJAkrMpSk6FH5y/PHoM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR12MB9730.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(11063799006)(6133799003)(18002099003)(22082099003)(261009223027099003)(261022105027099003)(261022075727099003)(261028144727099003)(10067099003)(261026140227099003)(56012099006)(261026121527099003)(261021121427099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?b0E3Ui9Zd3ZuN3VsSWFQQkpXc1JvTmhCbE4zZm1KTkxab0VIeUlBUSt2NUJz?=
 =?utf-8?B?cmhaMWV2VXU1NVUzOUpocGZoY1B6RHNXMEhxdmpjM2hpdDAwdHVyeTkvWSts?=
 =?utf-8?B?SEQ3bng2VVBFOG9HU09PaXZ2amVzTjBtNkIrWlVvSjVpME5VeCtNVkpCRklj?=
 =?utf-8?B?OUZFeFBIWG1zcnJCNDk2RWtxNXkyMjdIQzdHS3B1bW5haTZublhCN3VKemtw?=
 =?utf-8?B?MHNoK2ZWN0pIaE9HcjFwYkNrNC9oWVZnRU56ZUhHbTY2bVBLUHJ2Y0wwQkVN?=
 =?utf-8?B?N1RpSWN6ckJwelgveG42QWFwK0kwMjJUR1AxaUNUSTJOZGZoNTJKZ1F3S2xC?=
 =?utf-8?B?dW1kOG5uazhodUUzRmxlVTlBcWJYUG15akRiOUpzeXI0c2o2WjNwanBWRUMx?=
 =?utf-8?B?NzhKM2FhTGprSnNsbHpmTHRVblIweFJXVlQ2RWJYSmpncWRnUW9oZm1xOWhr?=
 =?utf-8?B?eWswelJMMFpucC9yTld3ME5LaTUvVSs5VTN3TzBGQzhBYzRtRlRrY1hRU3BK?=
 =?utf-8?B?ZHRGaVJIL0JJdktTQnU5RnpFS1pqNXpXcTNNeUN0bXhQbjZ6bStVcGdVZ3do?=
 =?utf-8?B?blR6OENTWHNiZUVpemc1dmJRUDJWYlRudjNldDc2RlRpbGc5VVVZNHpjNEdo?=
 =?utf-8?B?OHNhSjZPb0hRMGM5UGszbks0aEhOeDhxNmdaNUtVR0ltUmtHU0xEcXQzUVNF?=
 =?utf-8?B?OVFDYnZjSnR2QTVXazlQeVB4QjFudUNFWG0rZnRDSUpqV0xydG1ZRmdUdy9l?=
 =?utf-8?B?Y2E3S3ljeXoxYnRvcjl6eDRKM2ptVnVGc2tPbHFxaWJUOUYrSGNWL0F1VzFS?=
 =?utf-8?B?ZUdrSHlRNU9TZ3orSFZxMUdDUWtBa1kzT1RLV0VtRW96N2Q2azcwN0k1VnRI?=
 =?utf-8?B?S3dKdk52R3JXSDdtY1RWOSs2blgwYkg5RW5WNk1nMndnSysxQzYvYlpIQnNZ?=
 =?utf-8?B?UXUzUm85cDJQYXBsNEpsWXpja2JkSjBldERCdFY5MFFPN1REL0dYdXBUemRI?=
 =?utf-8?B?R09nQTh3RzNMb1cwSTJhdWJpcEtibW51bUZmWUFneXFabjd2WmYrWko3Wktz?=
 =?utf-8?B?bnhqVEhUV1MrN3FWMElXVVYxbGMraGJ2SnQ5Uzd1OU4xZE5wWUJHTUE5UXNk?=
 =?utf-8?B?am92aGhVV1JuL3c1QUNqZTU1aGZMdSt4UkNRTVprVGRYeFlwNkI1VGZVclBp?=
 =?utf-8?B?ejkwckNTa3NDY2JkaE0vRXhKTnMxaVBDNHZWOTNvSStFZ2pVaVB0VFFYQ1Rz?=
 =?utf-8?B?M0FuRDhpeGZldllldWlVNXFRWWRuQkpTeGp0VEhaT3Y5eW9zeU1peDNUbGk4?=
 =?utf-8?B?d3Y5dFpTVk1zN3Uxa0xBc1N6NWIrZElNa09HMmYvUkhoZ3Q2Z1BJODAwOWFF?=
 =?utf-8?B?ZHVnTi9Pak95am91YWVMV2pLUmZKYlY3SFplRVdjcjVoSkJTOWgyZTYxWUtq?=
 =?utf-8?B?MkVSZUlRN3IzeTZCa21WTFp5Y1dVNWtBRmdaTWtDaXlLbTdFSk1JaFV1Lytu?=
 =?utf-8?B?STh2OEtmMG9YL3B5K2g3MlRFTHlaS1VSaGlaWldVR0R0dXJrYjNlRHpFOHdn?=
 =?utf-8?B?Z1dzWmdiM01QYUpQOUNHcHVFdTIzYUEzdVRJOTBiMlVNQS8vMUxEL2hIeDFq?=
 =?utf-8?B?cDZMQVlUQ2ZBNURMUXRObDhTYjBpZUU0bEhHcHBCMjFRTzdlUHc2U0dzR2ky?=
 =?utf-8?B?Zm1CdXFOTXpFK2lSSkZXV2FDaUdrUENEVWJzYjgrTG14Z1N1dDd6ZjdwbUR3?=
 =?utf-8?B?eVRPaERnVWFuMWJka2kxZDRDbjVyYWM3M1d6WW5waUdWdVBIcVB3VE5oRTVY?=
 =?utf-8?B?Qnp5dUJjUUFBajZ0c1lvV0l4S3hmUnE4RFJIaTcyc3UwYlV4aENjSGwxMWZj?=
 =?utf-8?B?cHZDaGErN2Vyay83ZEZkNlZFWERtOEJMMG5FNGVFM0tva3NWMGI4ZlFVQ2NJ?=
 =?utf-8?B?WUpZYXBmeEV6bDFPUS9aUjZmMlV1ZW5wMmo3cDI1OTBqRTkya2VZT0MwTGx3?=
 =?utf-8?B?dWdPUEdhQ1BESGMwTzJwOHFjakw1bHlURDdyVkFReWVra1RLYVhVSFJ1cllq?=
 =?utf-8?B?cTlFb0p1ODc1M1NIWWpEbjhZT3JwMFdWSXl4U0pXeGNCeUc4QTlKbWZ5RmdH?=
 =?utf-8?B?Y0QvbmV2bmlWS09Qak9RMDIyTEoxcnU2U29oUGtJdnVEeGFuc0IrQ1M5Qkxk?=
 =?utf-8?B?VGJnZXBmUFlzc0lheDdUTzhnbDdkYjZpOXNpd1F3NWFCMDR6akZZdmMxZG5W?=
 =?utf-8?B?SXA1N3VuWDZCUWVGbTVacERacWhKU1VtTjZ2ck5PdDZSRE1wVUxaZm0wUHZP?=
 =?utf-8?B?cktsTkJHeXVlSDBISTdVWmJWS1FZR1lqMTBaRVJnRy8rdFRYYy81QT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 76c9ec1a-82cc-49a2-87d5-08df5666806b
X-MS-Exchange-CrossTenant-AuthSource: CH3PR12MB9730.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 02:37:15.1837
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WS6pmb/X7/NrASJJ92b3mTaP3cMHTszxuDCUEtoG8Ndx2Ep8X2uc246YvyBalwdbVRtS33sjCpUpRoruJYzx9w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5807
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 4FE43A000E
X-Stat-Signature: ukfep5rgeenqckro8cmh8xomc4normb4
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796870239-42761
X-HE-Meta: U2FsdGVkX1/mRraXofarzF3SOfxgylFDk7lbpIUxX+Sfx1uyBAHw4chLuTDkJjp542ebx7hozqxv1aciPfmmbODKo8kkiD0YPTaLV0DZsplu1M+U48RzBsnlwjUdBGXFr9DExy5ELgBOBqr/k7PMq6bEVwdCy05IEzyRKEAiG7yKNRFDqAMzkycVC5hCjyksKD1aP9VKsIS7LYhBZkQWIsD/SZ7cO5+/kWe1+nKU8UlL3atrTuPMafSynON2807q/tkSKO5oIXpQbM17SvJSUVe6XK8ZwVbD4Mbgkv2iuFNA/WrNToebILdR3M5/6Ihs6QDprwLUAqRMHPIkDKNv3mKQWurgMjmbV0Ka5wsR9YJcO78wXMuitqzLWUvyFPl/s9p8pyGKo7FpWfW9VqIcXnX2Gd54ya4Hu8dMFipj3gShuOlH2rz/2ZNvobEojojZn4RDzUDj/Y5/TJS5b97DWWfB4jlsptqbNKHcAGIvJocTVYTF7K8Sp/O2b9gkZBtrz9KYPBI6b8VjtEWeG87UqmsZxpHp1XrL6vIojp7SXknkeoSGb37tB2Ab/2xG9WozbTmbr2rL1MEWGoMKHvdxbNWcAp1UbMGhxEzCNYhO0wfgA58gWIpC/dOCQ7i9rgrIstu0n04ULc1nanmb7EYalxVNbzEaArmxKT9viJqvBTHZOMdao0maPkhskcRd5gl41JKGCDaKtJDEnNsPUmIbOnOGsq6PLefOXtNRgj1wVRcwMETvlj2G5ieeRgJz068PgKT5hkFw9xvflE1EVV52A9ELc+kbBYIbGA08gcMG53yerNb2BecuQudPgMBuOmi9SFmTvpGfwMMaviLoTrX4QWk5Iuoc/d+nLp1tyY7uH9Vhd/zLs6ZkkjlYopK0sR5GWefUP7vmHAduWycrbYcurb8JavDo5BiFQaSbMwjzlygg3S5AbAoqIRcvVJe3GZXBQq7f5vSXYbDWTi9Lk8p
 oWGI4mO8
 lYwd2ni8yqlCMfKfNCQ9ISBYkXK9uZOVnfcNiKVEPXAc/tdYUtg9T5vxEaxBGfvPEzYCSJ2AqOMjqfvdt+KkawyM7ukPPKlWZOYq5BRDpQBzNRrLDnPV+5fmPrDYvd66gRfo/3nyZLcCz2Hi7fGKmS2UfhLNwp2+4xl+IdL8Tlk53sjJ1Tos9zMkWhhdcipDc09E903u01i5jke1KVAHKL8d2LF/9sRe3Vxf6TDRV3hWDQqxJx59ecRCMPs5BZLLeFyRTSIraOE4NGPOXLayErbT0aL7KkdmOf66WvS3xEF97mHq3IGazD9UIufER51eaXgwzvP+2fEQo3vDCyoyOnQz7Imy7M4SIFIV9EKdwEE0fhe/eL8OCkwvkkXWQusLOqmiAazErWI6gJO+4VMSCoo7IbT5/K+Va3tAMye8vuLszCsAncpdJ1yKj5gvYKjSSo1Ma2UQsI+72QSCMC3XeEdhQBZ9fkhS6szgi1kHyXKyQZI/ZWbm43IdpewCbmkaM8BJ5Hfo4a4jdc9dbpybxeP9IWQS40E7H4Uz0ZC0GeWIVRseeLDH1uTnYZiXXAaAW1SY0njREr2srIF1eNg8fDTWsg9rcokiLC7Vm8B2D3WIkU+G+u2URQPJWyhvAJ9v75PBbWA4C8tm/TTsQemXRyvNQFsYb5RIbM9E/imwRdsGQvPN7D4Z2L6YQT2Fwf25kRWJSFCc32sNpqC0mfec+pcefl7kuYTa/r3n+dODtZXb7w6HLvmOoXKdxeNNghZlUTXJ1OvA03693oJBoFjZh1IHU5c4Br8NeoLd+1YZ9V+M/BMM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 3:24 AM, Bradley Morgan wrote:
> Hi all,
> 
> So this is a RFC, not a PATCH series yet. Dont apply it as is.
> The semantics are the bit I need shooting down first, before
> this becomes a real series.
> 
> It picks up the March thread from Thomas Orgis and Yiyang Chen.
> Thomas wants a counter for total tasks over the group lifetime,
> plus the missing fields filled, so he can get per process CPU,
> memory and IO from TGID exit datasets alone instead of counting
> every thread himself. Yiyang said in March that his retention
> patch only covered ac_etime, ac_utime, ac_stime, nvcsw, nivcsw
> and delay accounting, and adding the other fields makes sense as
> a follow up, with a minor refactor to reuse the PID accounting
> code.
> 
> Link: https://lkml.indiana.edu/2603.3/10973.html
> Link: https://lkml.indiana.edu/2603.3/13249.html
> 
> You would be wondering why the TGID record is still thin. Right
> now, in torvalds HEAD at b83b037f934ea2bca81cc159e11e6814bb435ac7,
> tgid_stats_add_task() only accumulates delay accounting plus
> ac_etime, ac_utime, ac_stime, nvcsw and nivcsw. The PID path fills
> a lot more through bacct_add_tsk() and xacct_add_tsk() and
> exe_add_tsk(), and none of that reaches the TGID record. So a TGID
> query or exit notification still has zero in ac_minflt, ac_majflt,
> coremem, virtmem, the highwater marks, the read and write stats,
> and ac_exe_dev and ac_exe_inode. TASKSTATS_VERSION is 17, and
> there is no lifetime counter field anywhere in struct taskstats.
> Thats the gap, or something.
> 

We intended tgid to be accumulative for time/ctxsw stats. The core idea
documented in taskstats documentation was

"When a user queries to get per-tgid data, the sum of all other live threads in
the group is added up and added to the accumulated total for previously exited
threads of the same thread group."




> Patch 1 adds __u64 ac_tgid_tasks at the end of struct taskstats
> and bumps TASKSTATS_VERSION to 18, in include/uapi/linux/taskstats.h
> and in the tools copy, which is identical to it. Patch 2 fills
> the missing fields in tgid_stats_add_task(). Patch 3 extends the
> selftest in tools/testing/selftests/acct/ to pin the new fields
> down, version, counter, and group walltime, on top of the existing
> CPU non regression check.
> 
> The semantics, so you can shoot them down now. Counter counts
> threads ever created in the group, not threads exited. That is
> what Thomas asked for, and it is the number that lets him get
> tasks per process from a TGID exit dataset alone. Highwater is a
> max across the group, a sum would be nonsense here, and it
> matches how the 2007 code treated it. Coremem, virtmem and the
> IO stats are sums, same as the PID path does per task. Exe dev
> and inode come from the group leader, that is the process binary,
> and it is the only exe a thread group has. Group walltime in
> ac_tgetime is set from the group leader, not summed, every thread
> in the group shares the same leader so the value is the same
> whichever thread sets it.
> 
> One thing I cant work out, and id rather ask than guess. The exe
> and highwater reads use get_task_mm() and get_task_exe_file()
> under the siglock in fill_tgid_exit() and under the sighand lock
> in fill_stats_for_tgid(). The mm is still alive at both points,
> taskstats runs before exit_mm() in do_exit(), and the exe file
> ref is held by the mm, so neither put should be the last one.
> But is that safe enough under those locks, or does the capture
> need a different point? If it needs to move, say so and I will
> move it.
> 
> I left the identity fields out on purpose, so the series stays
> small. ac_uid, ac_gid, ac_pid, ac_ppid, ac_comm, ac_btime and the
> scaled delay max and min handling are not touched here. The delay
> max and min assignment in delayacct_add_tsk() is already being
> looked at separately. If you want any of the identity fields in
> the TGID record too, tell me and I will add them.
> 
> If this shape is ok I will send it as a PATCH series with the
> selftest first. If the counter should count something else, or
> the highwater should work differently, say so now and I will
> rework it before any code goes out as a PATCH.
> 
Let me review the patches, how do we account for threads that exited the group
in the _tgid stats for the remaining bits?

Balbir

