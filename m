Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9721F606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 19:23:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=jngoEPvF
Received: by kanga.kvack.org (Postfix)
	id 74D9C6B05C6; Thu, 17 Dec 2026 14:23:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6FFEB6B0604; Thu, 17 Dec 2026 14:23:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5EEE36B0605; Thu, 17 Dec 2026 14:23:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 34F056B05C6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:23:25 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id AC471C043D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 19:23:24 +0000 (UTC)
X-FDA: 85554448728.15.01BA2CB
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013050.outbound.protection.outlook.com [52.101.72.50])
	by imf09.hostedemail.com (Postfix) with ESMTP id 8519F140013
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 19:23:21 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=nokia.com header.s=selector1 header.b=jngoEPvF;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf09.hostedemail.com: domain of stefan.wiehler@nokia.com designates 52.101.72.50 as permitted sender) smtp.mailfrom=stefan.wiehler@nokia.com;
	dmarc=pass (policy=reject) header.from=nokia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797535401;
	b=xymDZ5qcO8GjXrXViXnUfeGs5sNSo5/jdvRlZ4RxZLxRJxrlYFiDJkLYAU1uu4AEe3VTnN
	3+hBUBmXf9GE03pW6yWkovFn2mkX8h3F4r++BC3Qpl3G6KzrPiM8XJ59AUJAlKNQpNeIJ5
	l58Qa7S0qzIcbln3wucrqaJ+8VRuPmA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797535401;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9UYO5pWOqaoSh6qAnPI1+26Scq5RPZRBmFcTt7cKjeI=;
	b=VoTuEuZ3Ajx1pfD0dsD+X+Dwyuso3J00zlYPTAgcRruQUFsCSf60URuVkpnbCs9cJZxJcK
	STXOuluO9lLzxwVCcjwAvgPlFraqmF5ZZ7Tu4/1eI8zK7gv6jEf78gfO9LEwS9v/Y+6D7C
	IQYGkt4/wFd6tI0G19iPcTCecsdNKM8=
ARC-Authentication-Results: i=2;
	imf09.hostedemail.com;
	dkim=pass header.d=nokia.com header.s=selector1 header.b=jngoEPvF;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf09.hostedemail.com: domain of stefan.wiehler@nokia.com designates 52.101.72.50 as permitted sender) smtp.mailfrom=stefan.wiehler@nokia.com;
	dmarc=pass (policy=reject) header.from=nokia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ysikacuWAjvVXwBoAGu9Fz6jQAbJQVmlzc4gVSIPuDagF6PMYHADQY9SU6Milu83PZv2vPapp8LBez1/YROHA8r06Y43qzIRyQTdPMJkwg5bTHgTfUx4sS8SaiHZzl032uJ5tL96Cao2pcwxSbOivuwlBjk20ssa478ExMqjdw1VKhSzoBepy/I6JFzkK7iQXN+VPr75a9wput5f/z2cFcmxydqJMSTfneDd39r04BeFlDcNumhTzRX0k1Nk2Fd390uESaayp2Nlkt9R9DuUOpK2/kHCUzc7ZSeMq8+ovyfpQVak4xWaC16ZQlUukaW1Iyl2rRABvAbmAPnf/Y2mFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9UYO5pWOqaoSh6qAnPI1+26Scq5RPZRBmFcTt7cKjeI=;
 b=ACwejRz+l5anNu4a0AWG4JWNwPBFezHfWQJTXKYF4tjM+EtAy7L4OcY33NvymwqLOg+5u+9SgPa2PjknRK6VlJNbIAf7vV24ia0F7CWto9n5/PgMOxNQaF41aVUl2u98a7tPaxyCnW5CPxUX+WHVGxTwmOXkquWv0Ud6Wl0VSTVPmi7yZ8bTuT712bsQ0h5a5QbgOyDix5mzw35giigeocmhCYxamAnl8hSCtOhJH77mGvH9DITmChDvxFge904n+8L96US+7rNGp/eMEk3TRZOwYHrP+YuDQMLtwfwJoi1txjOPwZymMgu/8iZHFUITUwkvYM3g/PTwZl3akN8BMw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nokia.com; dmarc=pass action=none header.from=nokia.com;
 dkim=pass header.d=nokia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9UYO5pWOqaoSh6qAnPI1+26Scq5RPZRBmFcTt7cKjeI=;
 b=jngoEPvFgqjz0pB62c4KjuHeZRVNGPsqxZ9LsakuSDXBJnVRH/7AvMVHJRUIKds/fuXj4MRnciXIritt4iTkpee2f/uty3pCjPu+zCPUB3F6cWzLo2c0/r598PcBlAN7zYkLelCS9fzVRl+c64VoOIrUqikihaViai2STCJ78V/mBoFg5br7HlOvwxtWYfUdWHA7SERWYNPRFcYcyYm4IBZt85RU2VtI+PRuO4VQ+bkan1ZGn7kCs2vAKZUM7D8Le+tyx+yliZurHSSfXT5ld9pO5iVg6H6pdQ2V/SRyj3+RxPtWcIbIDpZwKlOSmy3/TbH1SO671/womW0NwRODAg==
Received: from AS1PR07MB8901.eurprd07.prod.outlook.com (2603:10a6:20b:480::5)
 by WA4PR07MB761498.eurprd07.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 19:23:18 +0000
Received: from AS1PR07MB8901.eurprd07.prod.outlook.com
 ([fe80::66c4:2505:f3d:9e2f]) by AS1PR07MB8901.eurprd07.prod.outlook.com
 ([fe80::66c4:2505:f3d:9e2f%4]) with mapi id 15.21.0731.009; Thu, 17 Dec 2026
 19:23:18 +0000
Message-ID: <61feebe7-6442-4b19-b291-94cd43e1d899@nokia.com>
Date: Thu, 17 Dec 2026 20:23:11 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] mm: kmemleak: Keep full physical address for
 OBJECT_PHYS objects
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Patrick Wang <patrick.wang.shcn@gmail.com>, linux-mm@kvack.org
References: <20261215153650.3108345-1-stefan.wiehler@nokia.com>
 <ayF3HfucgDDSo5sX@arm.com>
Content-Language: en-US
From: Stefan Wiehler <stefan.wiehler@nokia.com>
In-Reply-To: <ayF3HfucgDDSo5sX@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0382.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f7::20) To AS1PR07MB8901.eurprd07.prod.outlook.com
 (2603:10a6:20b:480::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS1PR07MB8901:EE_|WA4PR07MB761498:EE_
X-MS-PublicTrafficType: Email
client-request-id: f9cb73da-eb80-4b23-8ea6-77c6f910f01e
request-id: 8950e38b-05ee-4d30-48c6-08df5c73347e
X-MS-Office365-Filtering-Correlation-Id: 8950e38b-05ee-4d30-48c6-08df5c73347e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|22082099003|18002099003|261028144727099003|10067099003|261021121427099003|261009223027099003|261026140227099003|261102123227099003|261022105027099003|261022075727099003|6133799003|11063799006|56012099006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	acIGcOFfgs6MEOSMjMnoN5mVRQXhItPYA1zb/BzcftO32yr4bFo6GSrmjvNkkkmcAKtQo9DVQQ/aShcWmwnZsyI30POw/ROWR5T0tmHtxhBsIF5DgmLw0ZyWeCTKhqk8WXACdggC1GghxNLko6Hcf8FJtlb0VCaCXwaqYwrTTOaDHMoPelmWxZfckNrTy4mJxODbXR5+J5hNDmN69+1vqNddo7imLUW0wqndLPSvHSJLcvqIGDNQNpo8FRPZd3fZEgPfP/H8X3Z5Iilncwe+QILuBBFsgQJLxrrufh6mCZC/VwsA8stkUNfa051uG5G7HyOjZgDJo1aFcQknV/JWDbyr24LVp9BtHNGoJqFvXJ7XMIPkiPtRNZicMwKiuAy8Y8EuzsNuHCwRhczl65BWnPU0Uh5L60eu3wgf416pzQZ1cC5KiK17liypuYtONeqRXq+zLPblud8oVfRPY7CArQeH/OfNUDujTO/syVxttDC5WOwxTUEBePHowX/AHVnjrN5KhFESa1JSvXsSVyRuFz60O6AnEnkDUYrnwpaFXbCVU63K9Lyw2aFvoTwJpKKQ4muEt34IQHBYPvEEY6/F8JMuhuG7pUuVOLKbv4mj2ACW+NO58gvjL80JnA+TgOkYYWiPYFhRqM7djTtxbjgFL/nI1IsXndkBMskOE31n8NU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(22082099003)(18002099003)(261028144727099003)(10067099003)(261021121427099003)(261009223027099003)(261026140227099003)(261102123227099003)(261022105027099003)(261022075727099003)(6133799003)(11063799006)(56012099006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TzlhSXRsYkl1RlRybzUyRWp0cFVVZTEweHpqeUwxMys0TnFVaHJISUtUeVZr?=
 =?utf-8?B?L0V4Wlo1NjNKc1pSdjd2TERucTdMd3dzd21VeEFFaWxEbTlNZGJxUHRJbUc1?=
 =?utf-8?B?cWMyYjk0QUNxcnZOL1RFUnhmQlVqTDZSUTFRZUpFZE9DU1haWDBFUi96L2kv?=
 =?utf-8?B?RXpkRmZnMmwzcCtOckgrRVdjM0wwZHZJK0plV2tPTFl3R0V6UDJ5MGZ0UDJj?=
 =?utf-8?B?TmppMXZidnZGS0dIczlVRkRlaU01VFZ3d3NyYVpqWlRUMVBvNkJ6Nm0ybXpq?=
 =?utf-8?B?Zmx2clg1aXovZWhZRGdxemc2emRERnFNTklCbEt6STNFSWIxS3JWYStQODJm?=
 =?utf-8?B?L09NUnlXM1BlQ0ZOY0lhQUp0UDNmbnUzY3A0enVpSk1vSW9ub0xDSnJzQXF6?=
 =?utf-8?B?QzNlazUyZnJlb21EZGV0TDM2WXZXbnpjbjA0UGV5ZjFVcGgrV043VTlBRWpp?=
 =?utf-8?B?ZEdZSHZGN08vLzBuNWhNMllqWXZtbUFHYWpTSHo5V0pVeWxmV2Q5cHRDTHdO?=
 =?utf-8?B?QS9rTUpRZU92TmFZUTlpVEcxRUVIRkRwSlFkM2NMV2RaRXFXZmlkekVDc0t2?=
 =?utf-8?B?Z0NqS0VlY25zWUhSOG1mTkZMTUJhNXRYRTFnN0NUM216WTd1dm5IZHkwaktp?=
 =?utf-8?B?UmlZT3grT2ZWeGQvK1k5V2x4eFBaaUtxUWpTTW5MYWhMUi95YTkzdVl2N1hu?=
 =?utf-8?B?MFVLMXRJMjNLQVRKcTA0cFd6S1hZWFc0RzFsak5rOVFMbnVzZ1d4cUJsTWZU?=
 =?utf-8?B?aUVYdmY0UTlGNGdHRFNzcUVnRnhhQSs2cis2SHdFQnNnMDJ0YTFoRml5ZFph?=
 =?utf-8?B?dmtNZk5veWxROW4wcTlZWURSVnduM0lQYlBxUStYMERKd2ZJd3pEWEtTendH?=
 =?utf-8?B?c2c2UklvYXd6MjdKZGNMZjZNZ2t3T1hpbXVOS3RWVzF5di9sa3FsQmtpNjBm?=
 =?utf-8?B?YjNhTHFqalJIc2NWNllXQ3FzcGZtVkw2YUs5S3BlSHBxOUFjRUUvZXlFUnBu?=
 =?utf-8?B?WkZTcDE4RHh5U0FESm4vN202MVc1OHVwdzlqblgzSzh3ckVCRUFRV3RFZnFi?=
 =?utf-8?B?SmJKY0VzWTRWREl6MC9IQlgyS2c1MmhKb1RPd3ZIbXNKaERKdXFTWWVnQzN4?=
 =?utf-8?B?R3JRTnkvODJqV1RIelk0VTFLcElzanJlaEJiZk85djlFaDY1QlNEZU9CcVdB?=
 =?utf-8?B?NzIydjN1T0kzR3hKenhXWHJhUHRjSEdRejc3dHgycmZCVlNGN3dzN2M5QjVT?=
 =?utf-8?B?MEJrQXl5WHJHT0U2cDVkZ2ZzSXkwd2hDa1BjdUEvYzV5UGllZ2pla0NKUnRQ?=
 =?utf-8?B?RnpHRHBBQmxianlaamd6MXAyVHRNVzUxWlVuTUhQSWJhRXIrd2VNVE1zak1G?=
 =?utf-8?B?U3hkUFpFZEVXL1FOUVNVaXZPdzlPTGsxMUMyT3hYVnJzYVppYkpjSlVGOHN2?=
 =?utf-8?B?ODYvWGNwbkJiQnBORGd2eXRHQVd5ajBORW44cithR2NPeVR3WEtnNWlPb2Rm?=
 =?utf-8?B?elRaVnYrOWFhbmVsREhpVEVLaldYeWd0KzErdkd0bzdLWkE5RUowcEZSSkJD?=
 =?utf-8?B?MHlicW5za0pFRzdRTUgrSXI1V1ZKeHRxWnlBUnpVM29MRmQ2b0gxRlV6Mkxk?=
 =?utf-8?B?YzZSaDNjY3M4c1VqTlRWejl2Y1ZEa0REOGl1dEt0S0xuTlBZQ2VMRHVxSWdz?=
 =?utf-8?B?bjQ5SWZDTklQeDIvc3pRVnhWS2FIVDMxcjByZHBBNUFIbldkV1ZUZmRxKzZV?=
 =?utf-8?B?cFIyaFJXdjViZmdvUUdjWjdqMkdhaUhBR3hNeS9OaXNDajEyejZ5VC82S1hZ?=
 =?utf-8?B?eStFZkpWR2NOaCtxdW5aczNCaHVtTUVXMzZDWTBBWmFuNTIwOWhBY2hQa0da?=
 =?utf-8?B?b2V3K21kUDNERDFETEMyVCtpNXcvVWIyNlAvdXF6d2ZRNytqVXJHWmRoZlFJ?=
 =?utf-8?B?TUlPU1RlZGpEL05Kc3BsN2JaSk94QVpmcWRvMk55ZlhZZTU4R0x5Z2ZUSm11?=
 =?utf-8?B?c3JvcFp0TVlIZGdEWHNOckpCOFlBOTJSbEdZRDY2ZWl6L0VET2puNHVPWC9L?=
 =?utf-8?B?OFJ6S2tYZ3NCMzZ4eEQ2V3VJZmFKT1B2THBBQklHUnJmQ2JZeHc2ejlRTHNm?=
 =?utf-8?B?ekxNbWVTdTRuUWdXWkJWWnl6YWpnVXdlWU5iL1VvZmxZZERDUE16bDlXWUNa?=
 =?utf-8?B?R1Vlc1NKZUtjYWkrYlVKRDVZazgwaTVUUkJkT2pRZDNzMkFIaTV4ZUFsVU8z?=
 =?utf-8?B?V0VJZmZpeXFMaFF0Sm4zd1NhUVBqYkdNWFR6VHpJckRqMUtYUnhmN0d0REUx?=
 =?utf-8?B?UlVyeDFIckZMa1dncUpYbk9adUhIVHBoeEpWMW5TU0l6L21DcUMzdz09?=
X-OriginatorOrg: nokia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8950e38b-05ee-4d30-48c6-08df5c73347e
X-MS-Exchange-CrossTenant-AuthSource: AS1PR07MB8901.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:23:18.2506
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5k0lFR272hyVf41kH+Pl9vR4FfpTSviCbFPYI9YtM8tCUVj4gjgUNE9ZfnjQFNeMaqePcaMPJ48hAl1JsPqb+yxMOUDxT57JMaAMPDw4m+0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4PR07MB761498
X-Stat-Signature: cajoucedpi7kax13idq5kaxff4y63mzz
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 8519F140013
X-Rspamd-Server: rspam01
X-HE-Tag: 1797535401-135639
X-HE-Meta: U2FsdGVkX19y3CcIpTY0wENE8gLYwAuyVZPCO4us1Z46M9Yok9CYm0pL66AUq83GlTs1lST/ZV2Rv3UqtL/SARmVx9B/56kvCNhaLItlam8Paw3jWoyktC/i0M650kXg3qpjCnDIY7KI2f/zMroC/+ihrYq9ZRU1L4ah5A06/REarNzF00JrFt3JaHuiaDIliUHLTInubv3oYAbzxgJLg2BsfL2KktfNANGo7Tx7qm/X2Z8EyKsZNoB+MVYjr1SrBBH/WndaSNWQ3ZZZGAEJHMV0/meR6v99YOV1CKljXxPjdaHGDgwsUjdt9N3U08fNKoBbyh4zz/Lbo+RUicuBPRki8siWd4yb7fXLZT53yeOnkGQVSuWJooZMH6McIgbgkbvFj42Ewbt4ldHhWqZzqEjmYhTqLZ8z9E2Wd6acTrxvFDcEAbGYDxcHzlis74+/a8ej4drvvdrMTTe+vF1jzRRxCyJRihG9wJtyH44ScdlyyeNvLsBzfVylKDnIv62F1HdaQi2P7tJnJIgda7QIdXkXgzaFMTWEHFxmf/fMZMeCsFz7YYHD4mrs1/MGJOrJPtig7HkZzEGCNlgajHfJ3+aK6YzWWMOd0U71AOGhF5NtsP49tv8dxCke126w1GFr7rJLKcTy2ow/sTlA+cuX7IArLvKUu2ICz6xys78rZ8rA9rMVkR4QE85o8n5wUs75nvGgY207lfXHmfB5Bbp0uJmtRZjSVm+6pBkVCJnhH08xizXkuth9VF+78IZoBkcNr9sHqzWMNQX7Z9A64IvBtDVdGF4WsioQnREKpUdD2yJ0Ye19dyUSjVsZwogtF4AC/vKcZKsujkON1HcCmHRCtM0YhfbONysxjrA+GAXi7p7c9kmK5cRrwCwipqsgIfbB29nM5+/qtgoCkBOAmVBut8BLPrdTg1Isg+NSnqSIiYbUtlLosNnXkfYn7hs1rnwRM/fvq7p+jdIpq7l6zcP
 Rf2m+slQ
 pY3IYiDTHbg12rrds8MIxho1ALpnaEv3kwc3UTanuDk43DD+YAZOi6OhCvSM0B55vAyb+ScBEmmb5pJxr58gV27yTj61/jCRptaAaN8hBsx7HU8TEMKBYWZ2Kb1zFUJEg/uJ3n+eHzIMcKK5jzdvDVsjssLzHFjIf8wopbw32rw+lkzXrwcmkImqcWbC6iOQChBsvZX0QmoI2mHRqMJqoPiqz+pLqGwSLL1FieLXilSJ2G8GPAdHkl7Rzu0tdLFeKETb2TMr8bLtPhpdY7g6Bu2i+PB4m4IzctLwrt0Ns6SNwYR8GuMas+nt4jW2XSj3+yXdyZK0/OLO8RpeTrR570xsO98PGQiLlyZMSPvNAJimGmNYoM/gViUl98zJlhtCiGCeIZUgsvk3PjZP23N1sSaWLkPZ1NYferaYu9emB6zg8sarctX/T52G0HSOT0rPsjJrZ4WupdPn3IhDzcZkWKTpUdi461/ufFPAplapGg9xRxiCkHQv75wwmavEtItQ+fynHFsvbZt2upNqpxWF3HJfHFHC/uskqMRx5k3NZ8+H6fkuDhE/8TVtSiLO2oqgeCD+rJ+OKueRECwXJ0g1lnCQEpCTc3k1pW/HyVP3jYDw9Dq6k9kqgc8jyJhwncbMe4JRP5yqE4GVnIj6jO5sUBw0M0kE6kF/uCcOqtvOdLliTADCgoIgkFKDCFzVzB0H15yqulb/uV8adXN1top1uRkLrHC18qeTirq7O8804Hfc4RbJAziPMM4y0u225OEQb+1dkUBScAQ+oJCUQmA6N9OryMcK6DMY+o21nbmHW21J/h+eBuK7a+x1t9Njm8u2g74HKrHm6tD7qE1rZEkc/3cO4ZZgvTy1CK/2gHyZiG5lXmyja2AMTJsm3n5pv1nUBt7BmpiqOCyuqYAzL9eRU6U+4Brzq56PM8ByvANd7HaB+AKA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> It looks good. Thanks!
> 
> Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>

Thanks for merging! Commenting on the remaining findings:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm: commit message contradicts diff on print-site address casts
> --
> 
> commit 254b87418dad64d0160963e76071c8676c00de00
> Author: Stefan Wiehler <stefan.wiehler@nokia.com>
> 
> mm: kmemleak: Keep full physical address for OBJECT_PHYS objects
> 
> This commit stores kmemleak object addresses in a phys_addr_t-backed
> kmemleak_addr_t so physical addresses above 4GB are not truncated on
> 32-bit kernels with 64-bit phys_addr_t.
> 
> > Virtual addresses are still untagged and cast to
> > unsigned long where they are dereferenced or printed.
> 
> [Severity: Low]
> Is the "or printed" part accurate?  In __print_unreferenced(),
> dump_object_info(), and the other updated print sites, addresses are cast
> to unsigned long long and formatted with %llx without untagging or
> casting to unsigned long.

Sashiko is right, that is a residual, it should say: Virtual addresses
are still untagged for tree lookups and cast to unsigned long where they
are dereferenced.

> smatch warnings:
> mm/kmemleak.c:2430 dump_str_object_info() warn: always true condition '(addr <= (~0)) => (0-u64max <= u64max)'
> 
> vim +2430 mm/kmemleak.c
> 
>   2421
>   2422  static int dump_str_object_info(const char *str)
>   2423  {
>   2424          bool found = false;
>   2425          u64 addr;
>   2426
>   2427          if (kstrtou64(str, 0, &addr))
>   2428                  return -EINVAL;
>   2429
> > 2430          if (addr <= ULONG_MAX) {
>   2431                  found |= __dump_str_object_info(addr, 0);
>   2432                  found |= __dump_str_object_info(addr, OBJECT_PERCPU);
>   2433          }
>   2434          if (addr <= PHYS_ADDR_MAX)
>   2435                  found |= __dump_str_object_info(addr, OBJECT_PHYS);
>   2436
>   2437          if (!found) {
>   2438                  pr_info("Unknown object at 0x%08llx\n",
>   2439                          (unsigned long long)addr);
>   2440                  return -EINVAL;
>   2441          }
>   2442
>   2443          return 0;
>   2444  }
>   2445

We could avoid this warning with the following idiom:

diff --git a/mm/kmemleak.c b/mm/kmemleak.c
index 589b18656f2f..b80867f53f43 100644
--- a/mm/kmemleak.c
+++ b/mm/kmemleak.c
@@ -468,7 +468,7 @@ static struct kmemleak_object *__lookup_object(kmemleak_addr_t ptr, int alias,
        struct rb_node *rb = object_tree(objflags)->rb_node;
        kmemleak_addr_t untagged_ptr;

-       if (!(objflags & OBJECT_PHYS) && ptr > ULONG_MAX)
+       if (!(objflags & OBJECT_PHYS) && (unsigned long)ptr != ptr)
                return NULL;

        untagged_ptr = object_tree_addr(ptr, objflags);
@@ -2374,11 +2374,11 @@ static int dump_str_object_info(const char *str)
        if (kstrtou64(str, 0, &addr))
                return -EINVAL;

-       if (addr <= ULONG_MAX) {
+       if ((unsigned long)addr == addr) {
                found |= __dump_str_object_info(addr, 0);
                found |= __dump_str_object_info(addr, OBJECT_PERCPU);
        }
-       if (addr <= PHYS_ADDR_MAX)
+       if ((phys_addr_t)addr == addr)
                found |= __dump_str_object_info(addr, OBJECT_PHYS);

        if (!found) {

Let me know if I should send a v4.

Kind regards,

Stefan

