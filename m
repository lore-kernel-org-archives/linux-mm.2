Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EE506606A327
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 18:57:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=coeG3mZT
Received: by kanga.kvack.org (Postfix)
	id 16B696B05B9; Mon, 30 Nov 2026 13:57:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1428A6B05BA; Mon, 30 Nov 2026 13:57:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0315A6B05BB; Mon, 30 Nov 2026 13:57:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D17D66B05B9
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:57:18 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 6DE07A8733
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:57:18 +0000 (UTC)
X-FDA: 85492693356.12.2CA2821
Received: from YQZPR01CU011.outbound.protection.outlook.com (mail-canadaeastazon11020102.outbound.protection.outlook.com [52.101.191.102])
	by imf24.hostedemail.com (Postfix) with ESMTP id 71408180011
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:57:15 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=efficios.com header.s=selector1 header.b=coeG3mZT;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=none) header.from=efficios.com;
	spf=pass (imf24.hostedemail.com: domain of mathieu.desnoyers@efficios.com designates 52.101.191.102 as permitted sender) smtp.mailfrom=mathieu.desnoyers@efficios.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796065035;
	b=bmPlM/N0zdchQiITi48oUYz8FL32vWSq+E2t1oFpKLjVUEXIIESsArFkOROESm9tVRnpB4
	g5Le24EH+lDQRJIxpgxF6uB5TmAtBAUpjWgwjCTI5fMVF/ytphW5MbFVNMFAq1B6HAvMY9
	JIAKw/77ORxerz/b78PZJrxFjwV40jI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796065035;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HQBZJ8np7+BzNhq4esyq/RMrqH30h8W2TABYPS5jE/k=;
	b=nTeMiQ6WXdX/kOIdgVqREkcKxVY5765mNx7kDrdnPD8WBaY5dC/SqKC4bfQ9MfxNIlyUG0
	RK9GX8fiAT2+vpOQxeBT4VCB7lp0BVLL50h2AiTVh0oKpfrKNGVTFtVFsx08vVtx2JnppL
	u4v6+eiqMr8tdzGpTFdi3r6ot+uwlHk=
ARC-Authentication-Results: i=2;
	imf24.hostedemail.com;
	dkim=pass header.d=efficios.com header.s=selector1 header.b=coeG3mZT;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=none) header.from=efficios.com;
	spf=pass (imf24.hostedemail.com: domain of mathieu.desnoyers@efficios.com designates 52.101.191.102 as permitted sender) smtp.mailfrom=mathieu.desnoyers@efficios.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r6HPXtiPUOcAHvjx/EKM/m+vtabr/lrqAc+TKukJ27gN/hrUKAMq29NJg7vKBDnHSDi97mQaaBjPsvP8KYr5nUA1edl72G6s16hI9JoMr6Y5gh0bDcNVlEMRHzLj1k1tzitazmYPJIKYM9t0uEEa4htr8UPS11635mCsKe019Q3vg0M3F5rJ3W5oJl4CkUbpMYLFSJ/cgUleB8nkIzty6dZITAa4EcMhWYaIcA35YzP504JfqBX4ZkGHRtDhGkIHjxukV5Gv/jZYmqGijKNZHHl/t5jAA9/RqBDl6EK+ZEz6jeu0J7ibSytN/b/P++eP07XvBUmTyQOX5r1NNFm/eQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HQBZJ8np7+BzNhq4esyq/RMrqH30h8W2TABYPS5jE/k=;
 b=MWCyf83L4QBJLv24Vbx20/nvRGSwHrHRgd3Qbp0ds5B8GMj2y5Gh/c7EVW28v3mK9cK+qPjeb6ATpBJXh8LsD12NkAAu71ARCncUjlMEALcuCt4vDL2dx3lYSKnEYvUJJcICCaeQf1rtNsvbreWFtyzzg4cfhrVNA8yLG2yYd0Ov3o81k9PWGrxtpoueQgTEchRS1L8GDe2z2+PladWcLPqsFE0D7HIrtm8Jc3FPjwl5Y8U3T8Kac6FvqcDL4PtnRGnKawt0B5UlUrVFx/iXK3yXQZ/zpPuVjg0BvydPlynTEzzcOmaY6L+mTGylHG0gUFspEO449YIAx+IAvRJbQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HQBZJ8np7+BzNhq4esyq/RMrqH30h8W2TABYPS5jE/k=;
 b=coeG3mZTo77pMUY3PIWHfjY58XYbunTYK4yO4PArZfMbmZtRtma1w4geP7rY/rWV750q4uh5Oe+qo/Bsn8DiONoX30k1hqTYIHc8GxtbTUqngiHVoP56qesPobBDD3kj/65qm65q+HtS4J5Mk1AyqS4m4AE8yn0EJvQipNY0ibtdErVMvaWccHCUw6A17XpdIUoB6r3Aq9Mbf2JJrUeFuvvdQO0gSPABwC+ss2v4FdsnrqjnKjPH2fS1N2kyC/i918wgim8wydpILSQEBCX+OwyVY2i+jEQ1D6A/a3Lxc1TIec0fsfEcJ7WpDr3Zc0b6H5Iit78m7yx5JFKGfZJCww==
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YQ1PR01MB447994.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c00:10e::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 18:57:10 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 18:57:10 +0000
Message-ID: <e2238131-dc9f-4799-a853-f43cc00bf37f@efficios.com>
Date: Mon, 30 Nov 2026 13:57:09 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 02/17] sched/mmcid: Give no concurrency ID to user workers
To: Thomas Gleixner <tglx@kernel.org>, peterz@infradead.org
Cc: linux-kernel@vger.kernel.org, mingo@redhat.com, juri.lelli@redhat.com,
 vincent.guittot@linaro.org, dietmar.eggemann@arm.com, rostedt@goodmis.org,
 bsegall@google.com, mgorman@suse.de, vschneid@redhat.com,
 kprateek.nayak@amd.com, paulmck@kernel.org, boqun@kernel.org,
 shuah@kernel.org, kees@kernel.org, viro@zeniv.linux.org.uk,
 brauner@kernel.org, jack@suse.cz, oleg@redhat.com, bestswngs@gmail.com,
 xmei5@asu.edu, xujiakai24@mails.ucas.ac.cn, linux-mm@kvack.org,
 linux-fsdevel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 stable@vger.kernel.org
References: <cover.1794932121.git.mathieu.desnoyers@efficios.com>
 <11039c504295ef6ee0eef55981993d8f5d1f40ce.1794932121.git.mathieu.desnoyers@efficios.com>
 <87y0abqp5f.ffs@fw13>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <87y0abqp5f.ffs@fw13>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT4PR01CA0366.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:fd::11) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YQ1PR01MB447994:EE_
X-MS-Office365-Filtering-Correlation-Id: 6611b959-e8fa-4c17-6383-08df4f13bccf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|10067099003|56012099006|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	6+RRfSiLQ5ZueCAOKE9MBVtL2GfgVqxa40qt1TKaz0tZrofqtEgUTmvNojHFdyL/mno5t4qnyqvaLi27FWANrLBNudwDtkTts4pP2Pph0weOopT7G2jxGYR5dG6TXxRibn5Qq8m4Cap4ATGbPv44LNo9jyJFJKupc8sSCDjD/ieJnMNWu0rNVioYKZNlIKpDlaTDI0bh9q1rravkiDU+1ctvgPnTq0T6ehUrEP+r/MA8kBH+tPOguxpEt2nCi3BNZXcpncdiJrfUp7uY1WQIw4hTKBJBhDxmf72uVtcQVH8hvsDaSL8FWT0J8RZ5YyHd2fNxOSBT6wHYnpUJ3MQUQn8g0CNVOmhhBQVdcgwLGdZXPW+615MUc29KCRQqKoRAsl59Gm2L9WS19Y99zVDKC6pu3T5n0BYmoN7gF/Y/BklO8Ugy3iNhReHMjZjP0oDJ4RVHHiV9etCuMWXpLucOBV4z9v5B3FJ05wKjMDVV61UI0zqPjYFGxesmHpCQTWBcmolFuOoczBAcGjEEzsve4T/gDyNNYAxCXz13Zwtrdj8vgQowCUv4tCoIrV13tcOn/eiiUafR2VWLDUrhQProNsT+Y+W4+zIO35W3TRLyKCk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(10067099003)(56012099006)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bTJqa1lBQTU0RHRndXR6WVRWNEVGd0U1MGdEMWx5dFNwNjZYQ1hodWpjeE1J?=
 =?utf-8?B?V3J4TUtvTktsa3lGd0ZaMkpqOFh2SXA3RVpCUXVXaENKTDZORmtuc3NwemlB?=
 =?utf-8?B?dXRRZmo4Wk5JRURtRXFVVmpHS3VpdXdWME8vWW1jbjNGQWE5S3lxQW5BbkpZ?=
 =?utf-8?B?UkF4ZXpjdkUrdndWazEwOW43c3NJTkhZbklrSThYOFAzK3FxY1NwNHpqRmlv?=
 =?utf-8?B?M3ZtU21TT1BqYm54WFdWUDBMejJYZ1dnVlkra0R2VjZJelVjRFhBVHJyZXg1?=
 =?utf-8?B?MXd3Y25Ic2RRMUhCdjRHa2xqZXhUYUhWMEpXS0g2OGxZUGxqQ3F6bzgrRkFC?=
 =?utf-8?B?US9QcStYNHh0aWpwVlV1SWhTZ1dqZ2tlMWFISVJ0Vk96OTNMWFBoSmE1L2Nk?=
 =?utf-8?B?VXBqdDJ6SHNVaGM3cFNiTEp0OXF0dDk0aUgxTU9teGZRcExuaVF4MnZwSmhh?=
 =?utf-8?B?TCtGTnJNVTVtL2x4RDlPUVJVaWRsYzcxQXJrMGl2eGxCUnFPTG9EamM1NFhU?=
 =?utf-8?B?RmFZZU1MSkpPNHQ0a2t0TXdUYXdKYUJ6OGJYVkk0Q2xpaWhQdjZGdGIySEE5?=
 =?utf-8?B?M21JL1R2elBjeFQyRzIxbU9iUXc1L2FkZnJnb2NLMDkxbU1wVlJXNFRWamNi?=
 =?utf-8?B?Q0ZQYVlNa01wK2F5OEdqK3NpRWNhUU1reDVYMzB2a1JUaXFYcmZYd0ozVi9G?=
 =?utf-8?B?NHM1MXhnYUpaRkpCZFdUY3BwdHVYRzczeGpmUWdQclhtdVpaSG9mSkFmODNy?=
 =?utf-8?B?KzJEZjk2ME12NmlMczZLOWdMNjdBRURvWXV0d1lpU25VQzhLUWErS0xMVzJw?=
 =?utf-8?B?NmJ1RFhieS9vQVRZWVNLYUs1ZnVkRUhhRE9sS3lwTEoweU5VWWxkcC9QbHBs?=
 =?utf-8?B?TXAvRmgyYjhpaEdtQ1VwcnViamxURGR2dWI4RUxLekwxSGRXQ3YxQ1dZaDdl?=
 =?utf-8?B?eVR3YlpsUVNpYWVycDlVcXAySFU1WjBHdmdEb09PUmVmSCtPaWVRNExZUzRo?=
 =?utf-8?B?eGZvUi9PenFvWVgvMHJBMFJTa1l0eURvT2NITEQyMXJ0Yk9HQ2ZCTDlQVER5?=
 =?utf-8?B?RzRyU1o0Z0VzRllRU2pVZU1CdmVJWE5EMk5QQmQ3N0hCcTBVRG5ISHNMdlg4?=
 =?utf-8?B?ZXByRWsvZU4yUlNkRHRSMTZnMVBoaS8vWXF5VkdXZ05aYThHcHhKMURkbmcv?=
 =?utf-8?B?cHVaeG0rSFc2MUwwYWwyQkpqSUUyWURJcWRjUjlXbGUwU0ZPTit6RnVOVjZI?=
 =?utf-8?B?cWk2VEpXNXBTaCtvdnVwTGJVUExJcXIreWdSQjhQVm5PQUU1QzZaaWhseVVV?=
 =?utf-8?B?K2xJSHFvVkRMSll3ZmVwMXY5cWtRWFBKOGY4VlpRbHBTL2dGOFNFdWw2WkFh?=
 =?utf-8?B?OVlKbnFOWlAzbEZXTmNmN2tCcjdSNngwaTR3VGdCSWFIUUx1am9qZFhsTXRO?=
 =?utf-8?B?dkpqV1llbkZYa09YeWhEQjBONUthQTNoS1h1emtIcUdVcldMSlpYcEZlUUxE?=
 =?utf-8?B?cUk2ZzBKYVBXU1VqU2tBNUx1TGdJVEZPejlUQ3BmN0tuM0lmbXFuMEhhUVJV?=
 =?utf-8?B?SG9VNjZNbGtiUlhxT002cmJPZHRjbE5YYzlSZGRHL2xwaWRzb1ZuNGRYNGM3?=
 =?utf-8?B?NnhJMnBuTHF2UG51VldRZ2hOdlpsd2trNUw0U25zVS9XMGhLejRqTDhzYkdU?=
 =?utf-8?B?WTZhVW50R2FnTUJhT09pSUdjc2l1M2V5YnErTWxlVVhwbWRQc3JuL3BPdkRm?=
 =?utf-8?B?SmRMQzEvUU4yZ0VjWDRlNGVQTTRYWkpIU25Gb1JYYkVBcDV6N052TlBDUE9J?=
 =?utf-8?B?M0lUeC9lSFJRL1NQZTcxK3ZqUTVJd2RoOGlMKy93VFRpaGdMQ3diZngyRTdC?=
 =?utf-8?B?MnVNUmpLQnlxL2lqdjhCUHlkbEJhTWJhZkMwYUx4YndoVlBTa2RDc05Ta1Bk?=
 =?utf-8?B?d0lXcmdpUVZnQmhoU2p1REkzWm9xWldtV0lOcHBPQ3JjaEgybHd4Q2lUVERt?=
 =?utf-8?B?bTZsd1V6Y296eFRJWWNYUVF6VjQ4M3Y2NG1jQ29oRTZUR1hRVG0rd3BDMnl6?=
 =?utf-8?B?MWhZdXUyRmtseFl3d01RMjJ1Nno3K1BaYXFJSklDRmlhM0JCaEkreUFPckFG?=
 =?utf-8?B?a0hMeVl6cFo1S2Z5cDhvRWhjbFBQWmxIZXdHWlFCVS83ZTZUZzdjN1dwbnls?=
 =?utf-8?B?UnVlK1FBWjhEbW9mbWtDZWVUajBDUERSc2haUTd0cFRVaGVXZ3UzODBPeVBq?=
 =?utf-8?B?am5Kakl3VGdPSzNqWWFaVE1VNTVydUxjOEpCRXc2NlNTM2hOdzM4TEJ1eVc1?=
 =?utf-8?B?a3JNZHAyZ2NFM25tRm5OcXNjYlVvRUpkUlZzaG9SOVRDMEVtSVNtQk9sazMr?=
 =?utf-8?Q?Z8Q0Y/xyhb7cSPgTh+LbrDByl1+wy5ChzBrhc?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6611b959-e8fa-4c17-6383-08df4f13bccf
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 18:57:10.1590
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nnp5F7lt9UMnoWeoDHbycGzPK78d6Xv+q8JsEEO1b4fetGCoKzxgobimPr6jib7fYVoyxgZWgjWuYD2QtFnwEZvZoeZoO+qiglAIb3SCxdQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YQ1PR01MB447994
X-Rspamd-Queue-Id: 71408180011
X-Stat-Signature: angypqfsmgzym8ue8bt3giqz9sxnuk4i
X-Rspam-User:
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1796065035-983578
X-HE-Meta: U2FsdGVkX1/yqa0FDDuLWOXEd4ruwMq1TYOcjSw5zK/ywA9pPttSXzqKYjrlXxnG8RGMEhq3UCN9UROXDGxgh/lpZIeX9mPD0CXssKVDw75l+GWPWkLPf0oORNCMGQPVLqYv7ivJd8vtmikH5g2ZIOGCGEZUhDmnZsksYNBawYp74icA/tMjJKOorvn254/SwFe4xw822GT+Am0togOGWLvdob47Fp77xXlV9209nNrLRphtjwDLD+IVdWWNPdtHYD0a/+pqo3B6Vsa/ewjmpDUOIxaOb1kt7diSPhQi3BysAnqFrK5keT4LkSimHVGZNFxdrdnJBtOiVqj7t5RgfBGRpwc9/4CVtYTMyN5cs1+xy6JX/Er/qRoylPQDwhzg51H3ZErqds+cASYy4fkvcWGjeysayQwqPrx0drmpa5M8tBcvLwiDcWzGpNXgE2D0B6fA2RzsF8YRMiDAfkXJujuw3842fO5xi3K/Mdsb4EFyZNW/QbBinsK4tIOAUwimmvqmacCUxFpysfqZOItNkKtIMOL24bQHbgvtiHZhank+qTiqqniuZn+sNx8DQDXypOsRMLAFjIuj2DoNdIAUsg4lKCMRsfMTEC4Lh5ijwlUqY6yksxxs4nFwRE3kaHp6ACRB9INzGDOlFAtiSCgVG2gTKCtC0h4wJxL7gjVDMEl+ZZe+VAa1bc1Vk1Gz7j3uh3y89qUQn10LhfGG1WwmSvuZKIzg2kna7DyEkN3iRGxDdJo+YX2HATWjMYUpZfjnLpLMbicGK3f44NCsdWzrVU+Ge5De7tVK/mG2iS3e+bZQSOdUMBPXzlkUQz6TxzE4e7fRAfb44IvEFzoNyQtFPSUOpHUzr2kzSZi7EyStpe8GUFUCLkX7AsGNTr5MzjbrzEG9d68+NN4FhjCvTgu2Y+TSRour1EuaLXdyXbB/Z5UEOghTxQlg3PLGLdonJ57PzUTmeg9Qc0JVBGjez2D
 JvNKE8Xo
 vRXiHmbkCflHAtfjDeyxV/Z5kAytdqM9Knba8mTdOe4A/Dq2c9KXUT0NnfKT8fwKXdhYzRMQN2RUZX2S34iwEWuzc9qk/l1tnXiJkgUsLygYuHtjiIMoftNoUbOfQ0LUrxHd93I3uViy8t++QPyrng1HzXFyTiD1XOtJkWfaWcAy+6vZbRV7tOyWeEfrprxhh0GrbcW3se8QWaiIAk8bqM6YtGk66/zmZfSEzhDRBhQJIb/tXZt9DFWKQSoxgAT2MtnOCsA4WV/dQNd9vp1LgDr5yDkFq+c5IYjzY2NVNGp1a4F5jin8EkiuTlyD/OPFnT1isKKlT9DEu7DTrB3CD2yEGMFzGCXUBHdIANAmZ6gMdHE4ATgSLWCqlWLTsuwjBboJYb3PqpeLZ8Q0YF6S8tCuUfVsVYT9wIL8eyO+hIDt1FoqEfac4jSaSyVAJPTE1r332J0ZDWoL5tMzL4t7fO8WqHd5a2GlNz5Kj1R2qf9UTUNpIMZoID5yAbS0nzQ03ooETWEgV+CAQI4wzZo+B+TbKZC+0E9LFnO1H1N3+FGVAD8KR4r5d6n66cOxAH5vALy4lyuObndgkjsV8gTczzSGSyi4ALz/A1MRop4eX9XdeLXPXPpuUnsxeyqP9I42Yjxo96NcQkcaRr/k4OAxArdtTqoTc1Qpel0JNUWbhUEeLGCuV7e9T1mO1Dy+1rx651+ajyYRDXgSIfzhxUK+lesr6I1v/H1RzqrysAXWcW4l8l3nw7r2SwGrPGGH+TEGdNSRNQKRMhhRwC6qThlz175Rfsx2ULQ2U4WSO8z7xaFzQZSA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-29 16:54, Thomas Gleixner wrote:
> That's not a fix. That's an optimization and has zero impact on
> correctness.

I agree. I will drop the Fixes: tag and the Cc: stable.

Thanks,

Mathieu


-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com

