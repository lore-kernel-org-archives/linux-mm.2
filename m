Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EFAC1606A32D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 19:07:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cxUcLjQw
Received: by kanga.kvack.org (Postfix)
	id B0E826B05B1; Mon,  7 Dec 2026 14:07:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ABE446B05C7; Mon,  7 Dec 2026 14:07:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9ADBA6B05C8; Mon,  7 Dec 2026 14:07:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 64A096B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:07:17 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id DC13C40AEF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:07:16 +0000 (UTC)
X-FDA: 85518120072.12.C1B99B7
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013071.outbound.protection.outlook.com [40.93.196.71])
	by imf26.hostedemail.com (Postfix) with ESMTP id CF19D140014
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:07:13 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=cxUcLjQw;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf26.hostedemail.com: domain of ziy@nvidia.com designates 40.93.196.71 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796670434;
	b=6neIgelXvAT1x1mKiQirXm+uPDEgZOOD1J2hYhXYgJ740mkHm4sZowfNLVCTKzkTcoqCF8
	QP3FeO2OWxd0eOzpvUrUjGlGu1jop9EHneL+sspawwyrbeyvcqPBiqZA4Ay2e2MOdRwdwe
	PClQeWYRK6kc7jtYAIQzpQylx9BTC84=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796670434;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4W3EHvshkiA8/AzHdEMPZJKrsAU7tVdgnGlpXKJ/OQk=;
	b=rJHOvW2PRPJbb2WJTN8/MPxTeVNfnbIjL9DwYmstFdpNo32iiG+eC/8Q1BSdmMDnJtKwK/
	AMcoG1BYTv3VMJFNz42AJcah7tkrNhz1R45m6P5Q9XStRxyrYC4a/gh5QOwz2LXBJuCU/y
	seQOOopFF7mVUejtg2p/l12r9/3w0ZQ=
ARC-Authentication-Results: i=2;
	imf26.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=cxUcLjQw;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf26.hostedemail.com: domain of ziy@nvidia.com designates 40.93.196.71 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OxKsbQCP8SL+ESdt8sr5WermVnQ+YeIhZ4hJNWzBfkJ5A07YILZ/fPaFqdLFKx5dvVg2NCdgbsTm5LCrMSspk7jgwKxtCj+WZQo7NKtyDceMM3oWQoZLnyNaMA5WPQC42xWaCfSl4IMfWZ18PG03oYOrIBvyTd8JPAmtIi9pKgRi61zrE2p/c2RrtRXU/FraqrsJAzCVTrdW/avF0cEifgZHVhsXxnvhpkDNFr7NDg7HQW7VcM5G+EY86UsZQXaiXGgEN6jBL8URKIhpTjPFDo9TE/NPb7+F7JVzJLdP3nW2RLF9wHvZIUbn3Av7DENRq55KtszK//Yxxg0MliqwNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4W3EHvshkiA8/AzHdEMPZJKrsAU7tVdgnGlpXKJ/OQk=;
 b=dR6d0skUvS5Mm6U3bw4AYGyYrvACXGYl5/56tfnvEpSlW5Zzd5AaK4Ovwr1nGKqxi5KFzdCcvpF0hSN5YlOWu1RaLB7O6QLiPNYsPiSEXqhj4KYu52fhdBUWWKZ05Tv1HSY6vaMeagG8O9vtdTcqDAEd5KmYIIUpX9kPxLvWqolmNB693WVquweI6xhAB9v99upvwm+h7iOzhEx9CMT9FUSnT74vaOA+CKCsXSqBgWKEjHI/iAeuWCu7f7KGZTtxfuohXxbU5TK74lQue5QV2B216HmRdeF2OsU5bbzhKSBr2If9TisXtMFQ8cldQ5ubUKa5g5+aYAX3qTZ5+/wgtw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4W3EHvshkiA8/AzHdEMPZJKrsAU7tVdgnGlpXKJ/OQk=;
 b=cxUcLjQwpVYdvfnuWG8c3VJ5PnbxylJxefYU19JOtVcNUJinBI/OHNfZLeXqslipTEZHSUMPcXznTtIiqG+fn4Ve5x2h24ndNiGrKCUJX8c6mVAuiRbmvSJjsuWLtdDFAAYOsSgnYvfT5EFZHei7LcHmzpuH6fBECUVg1/NHW4yIU54ZIxSy1JqKC0NG7Tr8kyl0XCOBbpPLxvrgvIghHPEzFhPZgoK/SrrM1V4EJH9h5uiiXncrhUp+TRlNMuBIJGhjiYwAIBnyJQr1SbABY/intaPi7efcKspFgFuIqSWC0DcI4dVgwqO8yn4hkMMeKmgW1HSYcojIhdY10DfTzQ==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by BY5PR12MB4241.namprd12.prod.outlook.com (2603:10b6:a03:20c::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Mon, 7 Dec
 2026 19:07:04 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 19:07:03 +0000
From: Zi Yan <ziy@nvidia.com>
To: sashiko-reviews@lists.linux.dev
Cc: David Hildenbrand <david@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Kyle Zeng <kylebot@openai.com>,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
Subject: Re: [PATCH v2 8/9] mm/rmap: re-enable discarding lazyfree THPs at PMD
 level
Date: Mon, 07 Dec 2026 14:07:00 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <94B71521-B127-431E-955A-3CD51670D29C@nvidia.com>
In-Reply-To: <sashiko-outbox-251076@kernel.org>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
 <20261203-anon_vma_uaf_fix-v2-8-3d4c746e8839@nvidia.com>
 <sashiko-outbox-251076@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: BN9PR03CA0796.namprd03.prod.outlook.com
 (2603:10b6:408:13f::21) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|BY5PR12MB4241:EE_
X-MS-Office365-Filtering-Correlation-Id: 7d359f1f-b09a-4191-d4c8-08df54954737
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|7416014|376014|22082099003|18002099003|56012099006|261026121527099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|261021123027099003|261022075727099003|261102123227099003|10067099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	MBbijDs88rxpjqWtnBtimdarTT1Zsp8O5X/VM68guGCoyIlpNgrd6jJaGf0DFwttm0kcKhyAf/R6xJMAn6lUZAMW/8zVC670/xyUvYNkvc+X+dyT3SGav07IXSduPpWBE+0mksHfjU1zrokxiqq4841wrPNVCTmvREssR8Pk0ETH/bfnnZoKgKeesyCWr/wfgqquOryt+SHwt6n2uwiO5N2UK+8IMLDiD/mc7mapGewR153oKd0XBHqD8Vvo2oC2phXqWchFznUTnFBjjcMjzTQNAaBjsQRVCSe8nKpmkrdE2tEVQzCuyhF88/1nwTGfcZPCD2sC6sEJf6eebnqq3yOGPlMNWvUZ8XFgGx8f/WaFIisNLUEsPpYTQBAXas7r5A3IR/ju1sh901EpxNYcwSZFKcbidZLleLf9pPnwic95kFdFg6UhrLszVT8KO0nS0A2mbW1kp7knTjs715C5ibji2zWv0fu032lPwM/uAgmNN0DvpxL+gYVG8pux9eaNmWqnME6D2MrD/jhqujt6ef9GkR8uk17hfk2KA/y/H3yw5Ad2HQ1GrFOfnC4MPN3uJUUF5OvoCzwe6MmjumgiiwQHb6WfDl5Jr+vAW1JFDfyzmX/BU3p0GrQ+06DJ26bW3ITjqCAueCKKO+c6P035yrMEM/0bfc6+kMIKA6AL39w=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(22082099003)(18002099003)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261021123027099003)(261022075727099003)(261102123227099003)(10067099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TitHNWIvUnJUUjlLUW1rK3B4RFVYb0ZETWw0d2xsNXVRM2cxSENOSVcxUFkv?=
 =?utf-8?B?VmVBK2xCNzAwYUtFRVVXUHNEMFJqc2JCcHpwaFRSN211NW5ZWEpwMGFlQmVw?=
 =?utf-8?B?c2trMUg3c0wxNlMzNDZzYXl1aDdyQ3hlMGZPanNwdVNVd2dDM2EzUGdpQUp1?=
 =?utf-8?B?QUo3S2E4NTVKcWRXMzY2L1RSSnhBNE9jVW9sRXdxQ1RUa2JHRXJ3UzE0djZJ?=
 =?utf-8?B?NGxEcW1QT0pnamVPREdKSmhqR1dDcGEyWi9OWWs0Qnl3UEpkNER6aWdKYzdk?=
 =?utf-8?B?UmgzNTdnYjhrcm5OMFo5bTdTaGk1NmI5YVd2SWVlbUdpRlN4ek96TVJudTFR?=
 =?utf-8?B?RzkyNnZ5K0NFUm03cVJHaHVrUHhNRWxmQUFJc2xBeVh5L0gyRmxPazB1VWV2?=
 =?utf-8?B?UVBtaWx3WkM3V3o1cmtMZWF6dTlrU0ZTMHpGYU1lU2NHc3dTa0RVU3RobUdy?=
 =?utf-8?B?V2hxL0VzTVE2RUNtamhuZjdoMDU4YnFmVFBkRlBMZ3djMGt3RGNKek1WallD?=
 =?utf-8?B?SlNWWGJ3VCtFamh1Lzh2Sm04cW5aVHFXT0p0NlpMM1dQaHJocG9yZEl1VndO?=
 =?utf-8?B?WW5udmdRY084clZ6eStjMC9lVWs2azFFUFQ1ek5SMThUM0kzTENncm8zUkRP?=
 =?utf-8?B?K1lmM0hnc1I4ZVd4YzZ3ZUVwL0ZIOURiZE5BTXBWUjhka1FnalV2eTF0eGRP?=
 =?utf-8?B?L0h1TWs1amErVlBtL2RIT0V0ZmFjeHZoTC9RclFJUDk3Wm41UUV0SnZwczlN?=
 =?utf-8?B?SjN0T04xaTdQSTJPWDl6SzZNTUtuQ1p5RFNxNUR3QzN5YWxZSVFnYlFDdjNm?=
 =?utf-8?B?Q1dpc3M2aDU5WVozaEJtb1dLaGVXaHVoeUF1VEV6YUdBa3VwZjNidFI4UUsv?=
 =?utf-8?B?aEFWTGRSclVGUGpuY3NOQlp4TGtybmtKRFo3UGk1ejZPTU1WNXUyM2FYZTdX?=
 =?utf-8?B?cUlBVThlaE9GN0VmN2htQTQ5anhLT25zQmxMY1BieWRZTGlVaURwYzBXcEln?=
 =?utf-8?B?L2s0Um94WXphVytpU2ZjcUd1MGwvcElPNmpGSkUyVFNKSkIreW1kK1ZvckRH?=
 =?utf-8?B?aGpCSEh4VU13U3BTMmJ3czR0ZUc1NWl4ZjdlOEFaUXRuNzZYb2tLd0dtSC94?=
 =?utf-8?B?MGZqQk5Sck5RVlhCaDVaUjBGb2NoQlM0NkxHbXg3Q0tJUHE0ZUt5QUdwT1hs?=
 =?utf-8?B?TG5xWVB1TXBJU0p5eUFXK2Y1RHVweGNmcGRpQnJhNHNEMFozRVRYZWsrTlJr?=
 =?utf-8?B?enROdnJMcmtkQWpkbkFaMFdWWUU0Rll5U1pFR0lYQVJVZlpFc09LNmFyVlo3?=
 =?utf-8?B?U2IwRys5TFJmdlpvSHFPVFN5UDlUbjRaaEtoUEFVTlVCbDdCeXQ5WjF5aTdT?=
 =?utf-8?B?M0tlVklWdm1TTFBDUmFQaWsxc0tIeVF1ZlF6OFRtUklvbFpEU2RNVElPb2JU?=
 =?utf-8?B?NTJEdVd3RTZFSlZFakVSaEdxdWk3S2NVN2JLSmNlSFJ1UVRaKzNmZTVzTkFM?=
 =?utf-8?B?eEx3bHMzdDRsNVQzMVB1Z3VUWVYrMy9pM3c1eDY5ajNMdlg3UktURzU0Q0ps?=
 =?utf-8?B?WGdDbU0wMjJJSTViajdNR2ZXVEN2QzRtVGYyQW1mNXlkVDZyZEIxcWs5MVRB?=
 =?utf-8?B?ZHVmQldacjF0bzdKb0lBRFpKRTk3MzZzL2NkTVFWYzBQSDdNOFliRzM4TEdW?=
 =?utf-8?B?aGVZbkdBRXlITkpxNk5hQkxaWmJpU2ltR3BveDJmNFZjNzlSZXlIUU1xNTJM?=
 =?utf-8?B?UWZLd1k3WllwQ3Jkb2IzT1QvQm4yK2RKUGJZK0pTVEIyWFR1M1E4MU8vaERi?=
 =?utf-8?B?TExnQktyN0lvOXA4cnBiRSsrWG9yNVJpdnVTQm5heS9tck8yYk1DU1N1Qk9l?=
 =?utf-8?B?b3dHUFhTT2x2Wi82T0VQRHhmZmptaElOUjM3NFFjUWZnNHF1cGdwS1J5NUE0?=
 =?utf-8?B?eE9VTytGTkxGTjFEZXVLS2MycW5mY3dCVGFCd2FPN3FRRUErSkFRSXkxdTFi?=
 =?utf-8?B?U2R3L0lPV0JTcHp3SWFneGYyNDBCQk5nenNZZ1V4cTByQjNUMEdsRGpFaHAz?=
 =?utf-8?B?V1VmU2N1YWtWaUF5QWkzY3N5emQvTENJWTdzWk1tNFE2YTY0S294eUY5dkFy?=
 =?utf-8?B?MVVuYTRvSmFPZzdvYnpxcXhLM2FWeHd0WWpQbHNPdmhMSFZiWjlNbG9zOTVF?=
 =?utf-8?B?RTdTekNjOVJ0SkVXQzdrTCttNEs0V0QrRk0vSzV3ZDlWWDMxREp0OFVlQnhE?=
 =?utf-8?B?WDZlOEU4RjcvR1VvblhTTEFYakUwcnpWQVZkczVRSWc5NUpycmVid3k4bmhm?=
 =?utf-8?Q?UQNxROC73FUfvfxmfE?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7d359f1f-b09a-4191-d4c8-08df54954737
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:07:03.2744
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: s4q41gwo6MYSrVT0bso//QOsnRzY4QIqkRVUOuSKNMBx9vCkrcypRGhuRXjvpZl7
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4241
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: g7oj9bcs4jco47m1tittpbyuu6bpob61
X-Rspamd-Queue-Id: CF19D140014
X-HE-Tag: 1796670433-666380
X-HE-Meta: U2FsdGVkX18hrPCyS0XE56BBfk3wAdcubAUeAZ+Rl3DnZieftLdjqRJkDr3R44LNXvE1scyLQqO7YKkRLa5lfjd0irmZKUditObNxyqswr+I1t+PGGYZX78DvJgkz7IemEFhGwa7lJ+gc4WCprWAQXZQ0nbTRih8Hm4/MLqwnsmeXiBxf89ptf7Wp66xPVrkJvo/CLqmN7Qot3XYXE8wJjq1iVQi+Wq6r8jG9IKce1kWVK2hAh8Y7mqAfsHmGiRuN5+pjndJ5vD/N0BXyRSbZMm2mGU5KfPFVYHRqx+4eaJtuOen3MyK62wahtXz/mQbpqJDbVPjU69WiopW4MkcQ6FOVcJK0zIYY3BmDsoa2mXsLiOWmZuVnQ+gWp36p1weS0C5NcVHHyPeetVvzC22zq1jgMknSy38OBijunN1z4I9S1Sz2Hm00/YA+NFwUnhddg445b4LZSUkJNRwcKkzRWjDGhu7VZ4Ww0N573R8zqqTi8YIpChJui1LEo3rHluBzHM15r2vPPBTVfbGZskc9/3dnwjDhw+iIc0XOvmbLIVp6DkKErAF/SGduOP/Ls7pNFI7XGgQY6yrVyIDbGHqheknVG0rpp2nJj9UMlADaR9HEyeiJWcL+44DvM5As6mGQwCs4bB5NScEypP4Me5GUfW5brzUokKoH2utEKbOGixBUuTRjCO+FE+FXrfIGGfyOFgCHILXsykwH3htV3ro4y3XNJXmVcgHPJxCvJ4ACYwVU5DuZ1r1odxUrnS0ZHGW2z8C6jTY6s7D47Z6KpMTSo6oRdBCxzxgqRm9lR+fsKZh+iUmbRI1pA9aUn79OLXFoRLUbSGENV5x3IPzdZdT7fI4hWptnfi3Kau4vEfEzw4fWvWfWQw9PckApvIoVnQg3TPKtk+u2gpCdqjlBdCSeOCob8EaS1Yb76mno/dtNVPT0SJ0uXw7oyXfA2O8gG4anliUktGJ9tIdalKInPG
 tdWHRQUx
 8s/wMH2ftI23DzpaofF3Lir9ZUbAFp6tuFwwzgFzqB2cgbEgaCi3xqBO6gR5NaQDM7wr3fLMRXByWRw6+8+ENIQgCdFkC5yyD9rhRWePz04z/bhjnnw1OoQs5Jp5htb0Xc0Jt6lzN9bOjeT+qvLLyjFt+GPTHAx1oqSkpuBNpU/HPcHO9s92GbqcN3JLvqxyKLDXn1rSmCSE3xQ2ggKpwYFhaDVKd9if9JYIk1+RutVh/16FKBAZaTpjlCu54+k1ymlUvJCkfRBngrpn/XSqn4fKtgitNSFaC+JCW5PfRfsu75HAcy7vThWZg6ALEWnAL6M9vZoe0ntqnSv2kpgl8trdtN6yP8fOnRF12/hYZM+j8ekMXa1SUTakJjzASKvyn07ByNBTE4kqlSjIfIGY3IfQQaoHytoZc2c1+KVVjh0Wvc+nvrkQ06ts0Nse42eMhavzMfZ13AKw0t/aXtE7gHjcDV+5G//0K/I+RL+SeSzZU3lN0VJXuDlUfMDvnPJjW9ZxWjyWHBlrlBIKurUALOyH91QMhqam4BQ0UapU/OUCj2lj4QptSq1q7P+ywm6xs4DZwNc7evCwqvTjsJfi/KvFY/DBpKrL+V05xKNh2tOYY2bJ343B0PxMAAMRf+iR4zNqv/U9fEJDAQVi/wHchz8Fu+w8EVMsJeDb0o6IFe+W7M/Bz3NQXtozgmXg40UZtTvBTcs3u2OcSc7VUcvo80eXYrSK0JpSQA8nN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 4 Dec 2026, at 23:19, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] mm/rmap: 32-bit MIPS GUP-fast still follows invalidated THP
>   PMDs on discard
> - [High] mm/rmap: lazyfree THP PMD discard skips flush_cache_range()
> --
>
> commit 479154fc094b2551853b0d7d30d7d879d05e867b
> Author: Zi Yan <ziy@nvidia.com>
>
> mm/rmap: re-enable discarding lazyfree THPs at PMD level
>
> This commit re-enables PMD-level discarding of lazyfree THPs in
> try_to_unmap_one() via unmap_huge_pmd_locked(), and calls
> update_hiwater_rss() before lowering RSS.
>
>> diff --git a/mm/rmap.c b/mm/rmap.c
>> index f0c17d2e04847..32acae9efc313 100644
>> --- a/mm/rmap.c
>> +++ b/mm/rmap.c
>> @@ -2285,6 +2285,19 @@ static bool try_to_unmap_one(struct folio *folio,=
 struct vm_area_struct *vma,
>>  		}
>>
>>  		if (!pvmw.pte) {
>> +			if (folio_test_lazyfree(folio)) {
>> +				/* Update high watermark before we lower rss */
>> +				update_hiwater_rss(mm);
>> +				if (unmap_huge_pmd_locked(vma, pvmw.address, pvmw.pmd, folio))
>> +					goto walk_done;
>
> [Severity: High]
> Can 32-bit MIPS GUP-fast still follow the invalidated PMD during
> unmap_huge_pmd_locked()?
>
> __discard_anon_folio_pmd_locked() keeps the invalidated PMD in place
> across the folio_ref_count() check until pmdp_huge_get_and_clear(),
> relying on GUP-fast to back off.  On 32-bit MIPS with THP enabled,
> pmd_mkinvalid() clears _PAGE_PRESENT, but pmd_present() ignores it:
>
> arch/mips/include/asm/pgtable-32.h:pmd_present() {
> 	return pmd_val(pmd) !=3D (unsigned long) invalid_pte_table;
> }
>
> Because MIPS uses the generic pmd_access_permitted() and has no
> pmd_protnone(), gup_fast_pmd_leaf() still accepts the invalidated PMD:
>
> CPU0 (reclaim)                     CPU1 (GUP-fast on 32-bit MIPS)
> __discard_anon_folio_pmd_locked()
>   pmdp_invalidate()
>   smp_mb()
>   folio_ref_count() =3D=3D mapcount+1
>                                    gup_fast_pmd_leaf()
>                                      pmd_access_permitted() -> true
>                                      try_grab_folio_fast()  <-- grabs fol=
io
>                                      pmd_val(orig) =3D=3D *pmdp -> true
>   pmdp_huge_get_and_clear()
>   folio_remove_rmap_pmd()
>
> Reclaim then discards and unmaps the THP while GUP-fast holds a live
> reference or DMA write pin on the detached folio.  Later faults allocate
> a fresh zero page while the GUP-fast caller reads or writes the old folio=
.
>
> Checking _PAGE_PRESENT for _PAGE_HUGE entries in 32-bit MIPS
> pmd_present(), matching arch/mips/include/asm/pgtable-64.h, would close
> this race.

32-bit MIPS cannot build with THP, so the issue does not apply here.

>
> [Severity: High]
> Does this path skip flush_cache_range() before unmapping the huge PMD?
>
> Unlike the PTE path in try_to_unmap_one() and other PMD unmap paths such
> as set_pmd_migration_entry(), __discard_anon_folio_pmd_locked() calls
> pmdp_invalidate() and pmdp_huge_get_and_clear() without calling
> flush_cache_range(vma, addr, addr + HPAGE_PMD_SIZE) first.
>
> A MAP_DROPPABLE THP can be discarded while dirty without madvise(MADV_FRE=
E)
> ever flushing it.  On MIPS R4K with cpu_has_dc_aliases, flush_tlb_range()
> assumes flush_cache_range() already flushed aliasing VIPT dcache lines, s=
o
> delayed writeback after folio reuse can corrupt reallocated pages.
>
> Executable mappings on MIPS and 32-bit ARM LPAE and user register windows
> on SPARC64 also rely on flush_cache_range().  Calling flush_cache_range()
> before pmdp_invalidate() in __discard_anon_folio_pmd_locked() would match
> set_pmd_migration_entry().

Will add flush_cache_range() in the next version. flush_cache_range()
was missing since the beginning and the scenario, mentioned in the
above, is pretty narrow.


>
> --=20
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-anon_vma=
_uaf_fix-v2-0-3d4c746e8839@nvidia.com?part=3D8


Best Regards,
Yan, Zi

