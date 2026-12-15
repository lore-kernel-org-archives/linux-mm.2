Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CE4A0606A32F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 15:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=cRnBDynk
Received: by kanga.kvack.org (Postfix)
	id A7B0B6B05B3; Tue, 15 Dec 2026 10:38:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A527F6B05B4; Tue, 15 Dec 2026 10:38:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 941C76B05B5; Tue, 15 Dec 2026 10:38:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 65A366B05B3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:38:03 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id F03A4120735
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:38:02 +0000 (UTC)
X-FDA: 85546623204.24.D312D00
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010019.outbound.protection.outlook.com [52.101.84.19])
	by imf19.hostedemail.com (Postfix) with ESMTP id E221F1A0012
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:37:59 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=nokia.com header.s=selector1 header.b=cRnBDynk;
	spf=pass (imf19.hostedemail.com: domain of stefan.wiehler@nokia.com designates 52.101.84.19 as permitted sender) smtp.mailfrom=stefan.wiehler@nokia.com;
	dmarc=pass (policy=reject) header.from=nokia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797349080;
	b=gkg+BIZ5VpaG1KFpAaAw6v7PEgD+SDaOU62UWWD5HsCGn09V1yXIDjt0pAvhy0vkOaT3Xd
	f0fdvyyd/s2V+fkhrz2k4W2gPrH8ug8Lk5W+8AMSQI8kZUhWD3E0S2r/xFde9uIABJY7H5
	KLBSwxPEwpu44539IYnxeU1drorpEeo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797349080;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rjSNwnBFmCVilg/v1vuTJIAgZ84KDw7T8joK6M7ryuE=;
	b=MHwYTfkrhejQuAIhezCRXTrWdDidjEG/MCrUGBq3+4eOeT8ALDDMT3ABfjFMMmES9CPHFr
	PZ3fU0G5M9dqmczE86w/9STrmJDmzncGUDZIx8SRIUAdx1RImiQS+2SP8LGKeqrYc/iTEY
	PlTJGlBWPVVC15cmgHE8Q97liIJaSzc=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=nokia.com header.s=selector1 header.b=cRnBDynk;
	spf=pass (imf19.hostedemail.com: domain of stefan.wiehler@nokia.com designates 52.101.84.19 as permitted sender) smtp.mailfrom=stefan.wiehler@nokia.com;
	dmarc=pass (policy=reject) header.from=nokia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vzIWuk+MlhEPbfwOBb5IHdpzgqKMqrnEU8TdT+apdOaqUPl6kLtcAMd6nPFuAyAfGpo6Bz3K0c5RZB8NtUqkiUFOgt0eo0xzh1q9jJa7rzHaG+O/JpyFvyfpDWxIE8W0rcyWw+ihq+rH7oQn+3VkxE7pwc34EnKHHXGIwE3g7YS0o4FNCdiXx8JiPAQSk65YdQ6TH5Yf/yR5FXrXTiu/tvnp+R/ky96Sxb4muwb6dd6V44nuSwMfiYt/w2Q9BSiliLYBTrzkTiqSrrZ0YFigkZw3Xn/Bf3W+JJavq9IEFkxVmCvc3NzBAFEudwthBPyK2KEngV5XQ+Nqi11SYMwh/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rjSNwnBFmCVilg/v1vuTJIAgZ84KDw7T8joK6M7ryuE=;
 b=KPko4QjsliLt4x29GqPMMauqGywRa4lSyKmeOoLEIe4zV+Km5te3jhIuK8wdrHeaMjhlyG6UffSExOiHGEmtPHQCHy9EEjh0uFogQF2qsjMJZMUhMueunr3qYvR43x9tgYQdUfl/AQM4i+BqdGZJqKE2TgiNqDBtKcGw5JbBdCjJz5dgnIeX3ZwxrmvVCBCOTZnF8+O78eyHEN7NpNRfD5gADggUVmzX+Dw28/TQ5CJm3CcwSxDf4Bo45/NYfnHmf0KzT2QhB1guI+GjL3OwQqF1exRY65pyISv+3s5tPOf/6Ohtv5J4AsokDHcZYyj/GaQcpMCO4BWV9wSb1OE15Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nokia.com; dmarc=pass action=none header.from=nokia.com;
 dkim=pass header.d=nokia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rjSNwnBFmCVilg/v1vuTJIAgZ84KDw7T8joK6M7ryuE=;
 b=cRnBDynkACkJkEG8ZGxAKkHhK/Bg9kJbn9+Wzfdwhlh8bbuplMvj4cQMLiNkcqSu0fTumpYUbBdB9EjeFcIi2z/2fMWOU73A1GLoMb2PNA22RsIkAQXWFxGH387O+jXJeDSSxrnehpIwD1n9mi3A1PfCFwNHXjHoc7Wjx5+eowWR3xdnjxGBwxEYMuedsfWb1O0GNMZGlIpiRh3GKj5HU7AwK6M0cyfYJLSJ01defvnT8eJctLqkDSnQ8O5fD25f/mI0mYwnK0kg8cFCRAnqApSI+VQqxlrLGYeeiJt+wtw1Tpnq463T+8IJ8/QqRi+NItBPC2tibVQnRni9TV6J+A==
Received: from AS1PR07MB8901.eurprd07.prod.outlook.com (2603:10a6:20b:480::5)
 by DBAPR07MB6632.eurprd07.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 15:37:57 +0000
Received: from AS1PR07MB8901.eurprd07.prod.outlook.com
 ([fe80::66c4:2505:f3d:9e2f]) by AS1PR07MB8901.eurprd07.prod.outlook.com
 ([fe80::66c4:2505:f3d:9e2f%4]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 15:37:56 +0000
Message-ID: <f7dce4a8-8c40-4815-8cde-f9f1e16ef727@nokia.com>
Date: Tue, 15 Dec 2026 16:37:53 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm: kmemleak: Keep full physical address for
 OBJECT_PHYS objects
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Patrick Wang <patrick.wang.shcn@gmail.com>, linux-mm@kvack.org
References: <20261209184201.2577149-1-stefan.wiehler@nokia.com>
 <axwiSPjQXBY1mQHs@arm.com>
Content-Language: en-US
From: Stefan Wiehler <stefan.wiehler@nokia.com>
In-Reply-To: <axwiSPjQXBY1mQHs@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR3P281CA0036.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1c::18) To AS1PR07MB8901.eurprd07.prod.outlook.com
 (2603:10a6:20b:480::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS1PR07MB8901:EE_|DBAPR07MB6632:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8d364779-8bd7-46ec-aad1-c19361ce796d
request-id: 0c7d99aa-bcc8-456d-8caf-08df5ac16443
X-MS-Office365-Filtering-Correlation-Id: 0c7d99aa-bcc8-456d-8caf-08df5ac16443
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|11063799006|56012099006|4143699003|6133799003|22082099003|18002099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261021121427099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	rHyrKDuATJ0+X8DtJmQGJhh3FPC4cRoZl2pFYYcAcxdP65jKWf6D6iAnJFQlstMnAmLGdxqZsc4w36/DNJXE6i8/jCJD/MCenoT8rub33u/T/hpiXDdXKf+FE6AMlTDvB7/wSGkA7u4DsSHyH1SI3HvRtFiRYGPedOc6tbdP9NiYEOfAb8c5K1sVQZXgct2B4RjMoanmSJQeiHvshwqMuilcjCnFomoe4F4T49rMU9Ceb76kaweqG11uAyhVIq8RxjYUCQUGLNErFqjx4GU8OWmqKSAZ8NtsqrRetfPrhlBNK72I7XybgvEynKqhj4kkJMQx9ChxingJmCby4h69xEH/Ay1VW6M4+j+IA9ezkoCRqdVBbCjzMjW3XSbqL3HT/SbSVIpT0gb0d9NGY4Ok5m7veJvhEUhGmG4Fev054QyjNgVAuA/os0dEkItU9L7B5eoaNboSMAAgTXoQDuAWpd4qMNnNsK0J1VMVoT31oVciExGedlPgpKZP1BuXQhDNMCHXA3UI+twDlPItcELbp/c1oaPQlhYlo2U3dPDkLLfOXQKCSjvvGwNNUXXvG2pvrWNxLrKRCsqkXhm+yU0ax6+EGBdrJnFAYpoQBo0eYp3UG9tlVebHwkO9r9sSmgvRIkR8yYJIBtpCXKwNvONgTSPx7ATUUoeXAl6wca5edFI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(11063799006)(56012099006)(4143699003)(6133799003)(22082099003)(18002099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261021121427099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ckl3ZnMzbmdKbjVJYXBiQ1pTcTFYK0UvU1NoODNjWU1lTFA0Q3M4YzQ5U2lu?=
 =?utf-8?B?ck9pZDNaR0V3dmJNa3hUSldaVmhOM3BEN1JrajFVakljRkRHUWhlek1MYk1h?=
 =?utf-8?B?VWpLVzhjR0RxUHdub3lQc0hpQTdEQ0tkTUxuVjVUbUdQWkRMZEs5cTdjRFFu?=
 =?utf-8?B?R0x3WHNHekQ2UUNCL1lYUUtFY0ltT1hmZzI1LzdTTE94ZHVuTHZwaC94UitK?=
 =?utf-8?B?QVpnYjZHVjJHREtYNFpYVGZBUE01b1dMM1BzT25nUjdZNFFubkZ1bzF6Q1pX?=
 =?utf-8?B?QW1iZlpVTU9mcmJkaUpOT3lWVkZ0NEh5SHU1YmpYT3V1UmJ1QkVDK252UVB5?=
 =?utf-8?B?bXRrdkYzNUUrODcwSEhWV1ZjRjlleTJMblVyL0hlTW1YY0FhcXRvZ1g4NkIy?=
 =?utf-8?B?N3ZpZTRHZmJEM0taeUFWcTFLNklZVFU2RURwWlRGSnVQT2FqVXJ3SU5UQ3Uz?=
 =?utf-8?B?OGxScEVlOHlVWTdlcnVncUFMRjd3SUFydy8yQ0hWelIxZTVUM2ZoLytaYlBP?=
 =?utf-8?B?RFg5MUFmWnV3cUdkTnYxNkJEQXFUR2VyVmJIOGV6MWdMNWZUeHVvaDNib3Bm?=
 =?utf-8?B?TTVQeG9yekNWd0h3MWkwUmNEYmpRQ3lXc04vSm01NUNRNVB4WXdIRFJwMjBq?=
 =?utf-8?B?U2RlS3U1eHZZM0tOVUdzZE5WaGxTTUxoYWNBbVM2WjRUV25GZVZLU1dQYUt0?=
 =?utf-8?B?QnZVYTV2MWZyd3ZMNjdQZkNYWUlhWDlKVzdzZHR0R2VnSURSSm4vU3NESndI?=
 =?utf-8?B?azZDOVFMTmhKWVJJWEtVQzU5ZUFWZmJNMElRYkhXYXc5ZFRzc3pNNVJYcVBX?=
 =?utf-8?B?RlZ0RTBycDloWExJVXhZMnJENzhFMndsMFh2VGF1aUhQVjdGQXBBRldacWcz?=
 =?utf-8?B?S1J5MXNZNjBqNkNabjV0a1VkUEV0dzVyL3hBRjdBNy9SYmVObTl6VDA3R3o4?=
 =?utf-8?B?R1Zaa2xHYnp3MU9yZVQxZC9EbFN2ZVdYM0hKeUplZ1Y2TkgxK2RtVDhXelBv?=
 =?utf-8?B?bENsSkEzMnpTVmsraW5MOXR4WTNZNCtKc3l3WUFYZHY3UlZrSURUa29lTWZE?=
 =?utf-8?B?Zjh0citscGFqR3FFL2xFYnhEUWZUU2ZsUFRQc1U1ak9GNFQ1TEdYWFpvS0xh?=
 =?utf-8?B?TXB0SFMxY2FKUkI5QmNmbDN4Y0djS3ZkN0FBcmNlcWFNSUJXeFRscCtNNUsx?=
 =?utf-8?B?dVZTRW54ay9ycUlWQU5GUjQxckg3MWRwRzNoa25NUmdlRjAxUERDT1V5ZUFE?=
 =?utf-8?B?RldPNk1aeEMwbUlpNzNjcmVCeUNBcGZKcGZkVFk4cWx4a2lLVS9GaDZ3Y3Vj?=
 =?utf-8?B?SFAvOUFvNlkzd1ZIckttREt4S0xZaXVQblhwVU5uOGFkcFBSb29JcHJyNzNu?=
 =?utf-8?B?b1BkWHYxUHRhbUNKSGwwMC9yaG1NaHR0S3c1MjJkZ2VRU2tJMUhEOVIvbVNv?=
 =?utf-8?B?b1BxZVYwdzhCOUFZdklYSVJPeGFmTWNoMDF1MVY1M3RKM3M2SS8xSzZlK0pJ?=
 =?utf-8?B?L0ZMaWg1bE1nV1BQZUhWZzFYVDdFeGNkVkk3cHRpaFhZVkdrKzVRclRPd2xk?=
 =?utf-8?B?MWs5ZkFjL01zcTlibXR2MEkrUUtuZU1hemo0UEtySEg0cVdmZ1VmRmhtVTZr?=
 =?utf-8?B?ZnZKTTI0RnRBTUt4elFSYm93WXhCMzlCaHlJTTc5MW1COU5lbjlCMVBLMHF1?=
 =?utf-8?B?QTBibkVrYnU4UFovU0FKeU9yQ2ZKa2owQU5oQzd2UWhnWHJpN2FNSlU4bDlF?=
 =?utf-8?B?T3pYNURZRWxVUHl0QjlOUmpFNUZVeVUxYVVSWEFVMmZCMU9TbUo2K2EyV29K?=
 =?utf-8?B?VHptWDE5WGt0WGtvTndkL2NUTFkxcTdXZk9FZWdPWWo2OXJpMkNscnlVVnlC?=
 =?utf-8?B?QkVMOGp5aGNXRWdBMG1vSDhvd2hVOVZzaGliVWdsR3JMUmJvZWRQMjhGNGNE?=
 =?utf-8?B?S0hYQ0FBOWpMbFVmQ0NPSTZtZDE5QzJBMitDUnB5cS9SV3VzZUNUN3lFQlRS?=
 =?utf-8?B?QjIvcVRBN2ZObVkvVW42UGJ0Y0h0cjBxVHJmZkM3RUVRUkorbXhnbENRTy8x?=
 =?utf-8?B?Q1BTKzh3L25vWWk5bElFUGdDemZrR01FWWV1STN2bkVNUlN5VFFYNlp6cVFr?=
 =?utf-8?B?TWZOMVZkVlJ1b0srbGxHL0FCQ21mcWJuUXdzNFhWdEVCMitNditaNElrdTdx?=
 =?utf-8?B?QW5icmgvaGsrd0UzTG9vczMzdWZva1hYRjBzM2FJWXRPb08wWjZRS3ViVHpo?=
 =?utf-8?B?VHpORTZNVEc0aHNpQ0tJUER1K2ZISUhOSnNyT2RGSjQvMGc3RTVoSGpyZGJ6?=
 =?utf-8?B?NVJVQ01Zd0pIbVE2S3c4cldrQWZyb1RjRjBVc2tlYnVTejFaSnpYdz09?=
X-OriginatorOrg: nokia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c7d99aa-bcc8-456d-8caf-08df5ac16443
X-MS-Exchange-CrossTenant-AuthSource: AS1PR07MB8901.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:37:56.8275
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: J4wcfmaYkc2sNAjfvnH9Gr5U3ta6zm/9C8zlVGC19KPFOStaqRM9jAO/g+OXmmoEd1i3ziOc2vb7NluFBiLumDXIrefeKemujOCQY5l+1qM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR07MB6632
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: E221F1A0012
X-Rspam-User:
X-Stat-Signature: yo8nojf43wgac6bjrby6uba135u3gpra
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797349079-537791
X-HE-Meta: U2FsdGVkX1/e9noscNzZlMrZTnSJi+6VJxRl3eVWaetk3tNGrsdWZBEIbg7wotHGn2wYT7n3j2ipXBQwgySe+dZArp06NtlM2HybrkEJrdjTC+JYilHDpqavYpu0sgR6Dl8NeM4HunuDn0Tprfeq3MJW5OXvPuwXj1dbBND9dKJrTkeeY1AQJqZqjFpTDahEkeoawen9MrBZdeuLvBAaK1W06kGP3wWtdLpByKZjcycfXj+7tJsQPXj+6siLi3CpF0Wyoq7bpv7hw/is2IWBkjY1lfA+Fl7Kt3GjgvFbp4nHoNwVtDqpprJfq9crlmIk++yTkBdvNU6PCSB4Ogm9JJ0a2t8L5qWI8wkd+j6xGFpDHrSoZKwFzJd2x+ll1gG9oiRAjjlsOr5TMxQwBvz+Y0svLnFqVLdeNWxIHxirUHLtzc4cN8sM3HRlRxNHhI3VDoe71FLdD+7qLz89225u693Fr5pZj9A6CdvEoPYZ0QqSwdp8yeSYT0y9bkJBicj9BKvSNqyuErZGG0VYne9SyFSMlNfL/po1mYHVQSR3H3V9asvAT3TFF5I97vsZ7kHGNuahVEbWDlvCYIKTzV/dxzYCZ5riGTbOMTUp2r3UTuMxPR/OKkRUcj3MHqPVtn8WIWrNSxZzjD/r7F1XaUXnldcoKM8hs265XRzDDMZ++X9kMMcBJke8aRvSwZL48JPTc45zcH3iJ5g9esPizuPXuLR7OHN6xrRwptUt2ihsyJ+RdFINYzmsnx9cgdYqybwZht8AEsZUoN84fEkeGej/overfioJLbuhmgQMtWNVkNqX+UYHfa1M/8A9z2ywM2cVvROphbJyshWc0DV12FbkHeWn9FEBftvaE/zQXo1I0NmlA1ifHe25z/ndeoOEH704OFJRK1PX7imAs7pt+/rKktaYcjACWfi+1dK2IrYZhe4lDvgkcRHdFp+f2Okg9LDc8DgNxfu2F7fEWuZ/qug
 1vdIxD8z
 JFj57lD9oecai566don36ekVQ1hcLw+TUbmWHu6td1edlHBkALrYS7lOy1wYcfjWpOC8/MzgN5dEXziKCiSoY1NuR49bdEwlVB3AsUW1MS5KXtqileJoJPEojKJlVnvYpt9VVXyT/sa9bGzeYkyvXb9n7dddIsf7TwK2L7ZPIcIkdzF5JKZf8cfB6c81k6Xfqk3gl1HaUsfF/00NDXw/HHkuYeKgaWkm3hPM1mCLMwRyN4wE+YxEziiCWwB6oGnwUz/TzOb/7s+G0J/Q0wyOq5IG9ypi1fNk5tzViyC5S7p3hGySqgY2dkTedyFXYN2UGtw8eD8zWStDCPJXYHFi3KVAn0Op+MNnpIRKuNS3H2DhV/O9tZZnyyNoI8V8IRulmn8ZAFDNdMTaTwYPJ4mlYYo9NcqIr7bJsg0ajUuBh1+9t+7E0bcBF7iwhaTndMKgmw4jDx1FvO4PmSbesOi0hi+kmGiZO++AiU1BlVYGV0LiRfrSqj7J0wKRYrs37ban1samAH7pzC6KfeZ4MhFSCg6Vj5A2kqIb4caOEsg6jA8vnF/5BQXKQEY5ufNeMMrOTSilPefOFhm7T2NAptBG9t8JwK5pIisuOMbKlTKd3CzVpfeH8KGVxEinsLy+qYnSkpbWKij2ZUCO0pDX5tsECgrM2hUcxKTJkM6Lp/pmW52fgdnkgGO5o18UE/S4LuELz/2x4GSUu8pdzS/RnsK+FfXi7JUTw6biG1kU+cgm94QWfxOkP5IExw/blQ148xtgIJZvWmMbkp/QAdEQSvuIqWS+yZTBRZm7FUyHZCTmJy6td0Ux/oBW3jXugZ+8bHg4KM59fauvpa6tSVTCu6uk2KR/uHAwl7YvzCJbXJxOaltvlJkdNvh83OJwk9A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Sorry, I haven't fully thought this recommendation through. I realised
> we need all the functions taking an unsigned long ptr to handle larger
> than 32-bit values. A u64, while it is correct, unnecessarily leads to
> 64-bit comparisons on 32-bit architectures.
> 
> So, could you drop the union and use a single kmemleak_addr_t pointer,
> with kmemleak_addr_t defined as phys_addr_t (maybe with a comment why)?
> The helpers would use it for their address arguments and local variables
> instead of your current u64. That keeps the tree arithmetic 32-bit on
> kernels with 32-bit physical addresses. It removes the per-node
> object->flags read as well which I think was safe but something like
> kcsan may complain that we read it without object locks.
> 
> Keep parsing dump= into u64 and check that the value fits the
> destination tree’s address type before narrowing.

Done, v3 is out.

Kind regards,

Stefan

