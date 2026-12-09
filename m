Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5497C606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:37:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=iII3xgQk
Received: by kanga.kvack.org (Postfix)
	id 6C8F76B05B2; Wed,  9 Dec 2026 13:37:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 678E66B05B4; Wed,  9 Dec 2026 13:37:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 567DC6B05D3; Wed,  9 Dec 2026 13:37:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 32D886B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:37:19 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C7831A04DD
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:37:18 +0000 (UTC)
X-FDA: 85525302156.23.CE1A6AE
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011062.outbound.protection.outlook.com [52.101.65.62])
	by imf10.hostedemail.com (Postfix) with ESMTP id 9E5FCC0018
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:37:15 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=nokia.com header.s=selector1 header.b=iII3xgQk;
	spf=pass (imf10.hostedemail.com: domain of stefan.wiehler@nokia.com designates 52.101.65.62 as permitted sender) smtp.mailfrom=stefan.wiehler@nokia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nokia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796841436;
	b=3E5RyJf8/m8PrQyck3ibcVA43p6U8KDn3Elc974xIqOd1gYmkuIWyDmUYXHA3JiKJ8P3Pr
	pLUW8coG/05q8L/UjqcatY4y71eP17Ybr/8dhGRDcJ032EWsB4EiByQFbnUbbGs7ygBLoh
	tYLiscdW80Op9DSd9mqDKZk9+PfEdWg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796841436;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XQAHjssa6pdmuATnVp93KHQIe73jKLY/0r7SooBUxaE=;
	b=kEihCZ52iMyb+RivJLDAWuzlOvabQngOozl4idR/fuDlkKu41FHY9SFZTT+dK254+rcenx
	Iu2WdWw0SbA5s2UmPmtK1CHIhA2AM1eYijTGLQbPx2mh+9AemUC6jN2GsvcLDpivIahkiT
	pEVyikKIxVHGQQZzk71e90zolCZ/5WU=
ARC-Authentication-Results: i=2;
	imf10.hostedemail.com;
	dkim=pass header.d=nokia.com header.s=selector1 header.b=iII3xgQk;
	spf=pass (imf10.hostedemail.com: domain of stefan.wiehler@nokia.com designates 52.101.65.62 as permitted sender) smtp.mailfrom=stefan.wiehler@nokia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nokia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kvKrM+QSHyaJiF10uromrIgSdjdnM6ImZlf8Rv6A/D6tv8aGYSODYty06uCu5pn/MYsINQjhAiJBHf8qznvCwkzk/K5hOA8E9u0PSz3sD8upmmYfKU5I4xdiwXtPVxXe/gHLbJ/dtWPiokz9d0Il16EGRP0e4tMWBNG2+jo6Q/oGv3bZnjYC7ornLMFTL9eTCsVXLrsqHjGil1huFZ2NtNrnBrcZtyUmGMUbE3hr+Fvngk6zA4FvfJo28PxJQzlutthpeQ8D7nADdsLVvZrSSSYSSRalfUE5mlZ/CtvACJGDrdw+LCfLFf+bnhk+B9uJMbW+CvYLcIpIVgS2t5J5xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XQAHjssa6pdmuATnVp93KHQIe73jKLY/0r7SooBUxaE=;
 b=LybqW0FepnjHKR8DrNmdAAHcWfOkQ7cNCyfos6aYMV4X6bs2JuTkmcOOzU4cINzKnSavj5ACxL+9ZDgxMwcYKiQ1Hpp1zxsoacsi6cFiXVd8WazUKfb+nrpOKjIO8KJJsWkLe6MIm73PIvRLc95spE7gvPFrarZYIXYdfGT9YdL+JPbNbEp08jZzCJO9fOqyZz1TqSXwrgrZeq55c2ezWA6mC1N63yfWdAH2f/MZE1HV3x55ivjIjAh7+JO7tMViQcbVAzW/+uNJzZGE8DNtmv15FNAEsQ/CHd0Kc2DGMWeKttbnFIRZuWmlwg3hEQ1yP3KknyRCi7E9sTv9T3PlQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nokia.com; dmarc=pass action=none header.from=nokia.com;
 dkim=pass header.d=nokia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XQAHjssa6pdmuATnVp93KHQIe73jKLY/0r7SooBUxaE=;
 b=iII3xgQkxGmYYOIY6h0OZqNA1tkoMo6ZE1JQvfhnjy4JRnNjwJkdESKqzqAlWrQ24Chv0jh2GOEmkqS0LniTzPyw10Z2F3JNLq/1VRXlOvZ5KQLiqxf9QO8AJaMKSogzC4+QFQr6rUrSY9Ge3mWfLm3+MR4wOWZYEHTCs0QnoWn2NJZ3AUTkERjfuc/0lxGgVj5dhzb2zYwnaT+jlG+LQV9crkb4v8rXG29QnA+WLv6g9xu+uRoYxZY0tCh5wL02CL0lrl0SnAOd6bNs3FopzP4VpJnrzxpVluDuYvYtOBW/HW/Wp2Rus90K2uIoHwdo3IUWKb09tweol3nmbAMMhw==
Received: from AS1PR07MB8901.eurprd07.prod.outlook.com (2603:10a6:20b:480::5)
 by WA4PR07MB691530.eurprd07.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 18:37:11 +0000
Received: from AS1PR07MB8901.eurprd07.prod.outlook.com
 ([fe80::66c4:2505:f3d:9e2f]) by AS1PR07MB8901.eurprd07.prod.outlook.com
 ([fe80::66c4:2505:f3d:9e2f%4]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 18:37:11 +0000
Message-ID: <b9cdd806-f7be-4774-a5f6-8f582849a1b3@nokia.com>
Date: Wed, 9 Dec 2026 19:37:03 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: kmemleak: Keep full physical address for OBJECT_PHYS
 objects
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: sashiko-reviews@lists.linux.dev, Andrew Morton
 <akpm@linux-foundation.org>, Patrick Wang <patrick.wang.shcn@gmail.com>,
 linux-mm@kvack.org
References: <20261203115429.2383861-1-stefan.wiehler@nokia.com>
 <sashiko-outbox-249738@kernel.org>
 <3b70b677-cc33-4b18-9e4c-725d4d87ddeb@nokia.com> <axhJlezd0M06BvR-@arm.com>
Content-Language: en-US
From: Stefan Wiehler <stefan.wiehler@nokia.com>
In-Reply-To: <axhJlezd0M06BvR-@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0023.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c9::9) To AS1PR07MB8901.eurprd07.prod.outlook.com
 (2603:10a6:20b:480::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS1PR07MB8901:EE_|WA4PR07MB691530:EE_
X-MS-PublicTrafficType: Email
client-request-id: fc8a0fb9-3df0-408f-887d-c04def70ad18
request-id: 07c41311-4346-4887-962b-08df5623701a
X-MS-Office365-Filtering-Correlation-Id: 07c41311-4346-4887-962b-08df5623701a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|56012099006|11063799006|4143699003|22082099003|18002099003|10067099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	LCFs57VQRrMLSg8Y4qsNDl4w4myyHKq0h2Ginjzig+bRxFpSLFP0VOZ/voNswayhwex5VYEDjMq1FfxxznuQM+E0+m6zs5W1YpTOo1/Zui3mNl4l/7BMzlNz3fhXPpU3iCZGhp2pTGXynYsXlgL/Ya1SuNRQDJyLykK9xZyXpMsL4TVzmlbkcwXrT8beXtlAKtPq04iyo0RpK0VVr3Le67Op+VCWi60dKPHa+cHBl/LIa4i6X+yL+r9zbHlqA4ONQLXLTsrBIcX44/4qnDERDK6YLPLHdnSZp8ZQU5g6cSGQvH2usFd4/Va0ROeT2k+j4z7eI86BUBdlsBmvRR3ZwnQ05YVLXQltJffHHiwa5zZuxxt7RHyAAIwdWznCQyC49GjLbrMV0XFKwcpJEPI4NEixmhCiY/tYk7RvXELQyl+ChYF7Mx6I1FCz0FZC/VcdyE25p//ENHNmJH1KuPX8yxVdkyKcZa5tNA013IuWUMJK73GjZEOBqs/6PQdOZ18/qb/GA3QWk2LreerXL1AcewTe61nNpb+tiNu9bTK7mHpbDVcdOdDVBIi4vi94MLdqB83oNJyO8/y2IAJOMJq8o0vw7Ioih+CsGHAv+9yg10l8DsFqd7NRxcq3Sg6497jd/vhqgxzfCH8o6SQxgv506kClNqppZruOo6qrUe6bReU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(56012099006)(11063799006)(4143699003)(22082099003)(18002099003)(10067099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OUtxdGdUeGJsZWNDSzRVY2NjcThnWlVDZlVpSGlYQ1c5ckRsbkJSRFU5ZDRB?=
 =?utf-8?B?STRPU2F3N2pyYlFEWTdWMDZpL2pZczBuNXlVb1pOZmVUOWEyM0QxbnVEbGRn?=
 =?utf-8?B?cnpFdGRacjN4dk56SWFRenF2Rm9zUmQzdlNHK2ZxNnhrZDdLWVZHTFZnSFlC?=
 =?utf-8?B?YkhhYmcxdUE4bVYzZU9HQTRyU0QxejF6UldkMHk4YXRMWWlIMmphM0c1OU9D?=
 =?utf-8?B?VnZra0pyOGwrSk05OGh3QjN3YU9zcFpuckFpZG1BQ3pRTlR1RGYyam9WSGh3?=
 =?utf-8?B?QmdsOTBocHlYOFphZWkwVGNxd0VrbUczWjlOMHNwbHdzNWV6alhlNGdqeVg3?=
 =?utf-8?B?VWVsWkdmVWtVQ0R2TlpRRVUxQjZtbi9PdDNhWDhRU0kxLzBXWENwbkxWZDgx?=
 =?utf-8?B?VEJYWXFOYUI1TVBzQ0R1VXBvQ1ZtbDRSRHlpM1d6WUllN0JLVVNGZU9Ya1JH?=
 =?utf-8?B?OFpCN09SSjBablVTMSszTXlxNHgxTC9VeE16Z3B3REtrRUQyM25oaEtiMUYy?=
 =?utf-8?B?SjR3TzZDSVdUNXN5V1I3amxNNGJlVllEcUJVZ1JPeTgwbFZLUFZJeWVTeDFv?=
 =?utf-8?B?TDBjNnJPeC9HVmdlaVA3c0xRK2s0a0lSREhSRS9VZ2tTNUx1NTIxdFkyK1Jo?=
 =?utf-8?B?RWFrdmFyc01ZNlRVZVc3cFdiWTZ2aUw4bTJIMjlNeHduUGJ1bThSZVJaNjR0?=
 =?utf-8?B?OEF3dEZkSElSU1ZCU1lvNXk0ZWZUUzFpRStIdnRwZk5neUJIZU9FRnBpYVVH?=
 =?utf-8?B?UUVzZHJWOFV3b3gzTm9qZFEvOXZzNjJzeUdtdVlnaWlUVEQxcGRZN3ZXTEVY?=
 =?utf-8?B?WXc0NytJUVBld0dyb0dvRjZMWWxqbFVLMXR3WGk5ZVd5aEl0dU00VTAwaEVC?=
 =?utf-8?B?QU5pQUpOK3JsMVZiS01uQjM5SzZnY1JndmdVNlBSYkQwZlVEYnZwZlIrQkE3?=
 =?utf-8?B?alZsTi9ENGpwRllWYi9zS292b28xcURqSG9hN2NiSGNmcXlsS2toMUtUTmNN?=
 =?utf-8?B?Sm9KejRtdjZldTdUVVNWUk9OVnFOcWhlT2Y0YjNVYnRPbHBxbTRiSzE5MURK?=
 =?utf-8?B?ZEI3Zk83NEYyWVhnb25OcFBtYkZCbEpmZURUSUN4dFNZTkF6bVp3cGU5K1JE?=
 =?utf-8?B?ZXR4LytXVkVucU1vWllCK1pLdnQxU0paZXVKdjdFUE1oVXgrKzQ4SnNrYUhW?=
 =?utf-8?B?NlJxSm83QzcxeXo3MVM4Ri9ockx0Y1dyQTlMbmNTWVp5d05JNzhkVTZvR1dG?=
 =?utf-8?B?dDBPTEROMlcwVlVBWEdYK1ExUG9KTUh2S01TRjQvVkUzL0dROVRucDZQdWhE?=
 =?utf-8?B?Ym9sNlVQK0IwM2NxR0IyTVhYL0xpaXJqeGcvanh4bGF6RFVNWm9oWnk0MVdG?=
 =?utf-8?B?dVFjZ2NpelpqN1I4RGluTHIzVnlFd2taT1NHeUpFbWJsdGNqM1dBWFhxUENY?=
 =?utf-8?B?UW9ubTZabkhycXM4eGhHbS83TjllRjFJYW16cE1ySk51eUNZWVZkak9pWks1?=
 =?utf-8?B?aG42aDArYUp0SnllOWhnemZHZDQvZGRsZCszVVlMdldySXBQbER1K2RyZnZi?=
 =?utf-8?B?VXJ3MGlkVXUxSlM2bjV4aDlvc1FuVU0rY3dObnhNbFp3amNMRG0waGNvUkht?=
 =?utf-8?B?MXpNRTJyVmtiRWd5ZTFPalUvUjJxbVNaOEZKb1VHVFczS0hlNTBWMEl2SGhL?=
 =?utf-8?B?L1hGdHdCMmpCalZlQlFVUEtUVnVVd0IySGtIZzVCQUJjUXd3MitWR2VTSFlY?=
 =?utf-8?B?QjdSVUc5cDB3S1htTzlBSElGSHFKTTNqVU1zd3lTR2ErZ3N0QkNVbjRZck9C?=
 =?utf-8?B?cHRLV1RIL00wREw3TUVIOU9Dd1lTMFdWQ1lQRW5QK1UvT1d0a0FvQ04rbGJ6?=
 =?utf-8?B?N3krY3AvbjRMSG80YjVJNXErbmxDZVltaEsveVk3M1o4TWo0azNJa1FiUHUw?=
 =?utf-8?B?bDVkWHRKYkZlL3BtVU5yYndFbEMzWkQxMHQ1K1V4WHYyblF0VG5UT1RBeFhC?=
 =?utf-8?B?RWJhKzQ3L0UreWFZTXZrRDdsakRTVzV5KzFoZCtpQW1SNjFXS01DZ0phOEVS?=
 =?utf-8?B?UllzRG1vaW1CL0hIK0c3SFN6R2pXWHlUeTdwa09oNmxYMlBpcGp1WkpEMUFt?=
 =?utf-8?B?Mjc5UHdPejFFZFBMbGtIUTRFV1ZyaGwxakZwSnpSbjdxajNxS0lyQXkzQ1A2?=
 =?utf-8?B?bjNrTGRsbjVVMlE2UmtMMHByem94TTFjbnBEdGNBRTQ5QUxTS3BITllMMm5q?=
 =?utf-8?B?dlllVmtZT09STHlSV1V4S0Z6YnFZak9QYUIwZGsrdElpL1VQWXFmZjZLUXpw?=
 =?utf-8?B?bExMZkpNNmliLzVMSWU4MnNqZ05OdW9ISE9IaStPSFVpOXdtRlV0QT09?=
X-OriginatorOrg: nokia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 07c41311-4346-4887-962b-08df5623701a
X-MS-Exchange-CrossTenant-AuthSource: AS1PR07MB8901.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 18:37:11.5958
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZECf22z0r0Ot5gPW2xqpefc541HJJDpTzJAEH9e9W6EJMRlUqne08JEJblopNHbKshgPxtfICk9OmpND5gLMndG5TQX+Y7Gqkoo0SDOcgco=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4PR07MB691530
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 9E5FCC0018
X-Stat-Signature: 8x8ytjwby631h5w4nb9t4woiyc7qy6as
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796841435-837182
X-HE-Meta: U2FsdGVkX1+jA0ub7hsBfWL8TH5SaoCT/1RySSS0Fug/l7B9vpxrBwAH4LBp7/RmSzsyY1YlZK71NogEhixeyUDTHjuTW3t2Ban/W0VK+g3iTniizDcn6Crd3f28Kr2Dg+O6J7cZs00TkJQtiGJT9rG8pck9siH4Ink/16Vkob4fWw4i+lYtX1O+oGchSHcyL7FXdxOqiiXnYwqkqN7hGriAr26RGvHrYxmIUQoxI/35dWAOxvQ+UWuJ1ol18u3ReDFVR7MOkb4SG/+LWY70RB/e+QQh/+7TJ0GwT6C5YJCkunY8hB2R3oILC4pynk8dlvCBI7VKSnxcky98CaHmZ2klT1dhk9csvnOPH/d2//pLwbjAxtL/eBmyEGEAnBsiRrMzgeRcqmTD+IGFDzpQRbaze83mVP2NP7qJ4iolmHyDvwfpwRd7+RJwDfNzaD6ICOJnPPN4iHjFUfUAn9RrKBb0PGDAp7uAJyZu4ALt+hN6+YuN9r4xJCKpEY3hMe2Md4NH1jw1bhIkBt8iTAHjEVGZ4q7fg60Ct3tFMahqeJqLBsfFaGV7pQQVtJcKGWJ+B2zu+yvjVv2XPg8fXfQJqP+O/pfdY2e91Vh30zHvecyOSe61P9YjHrLmPgx5Ro+Vk/haFR+EIECW0jFJmmbkQHl8qi+aH7lC/lBCLebz50VCSSHj7GhgCwTmTOHL9U87KxFqlw0IapgVkX5eJeX8D31YB55Liin1amVnOLKPEco+futZAbGCk4KLhz+mEY38Lxy2EbVz1+uILseHhhH5JjRUPKg2KVTW6K4k3mDVULvgJwBp26ZKX/9j92cqiVvBecjTkB4vBSvSIxy+wRDHY2k97jE/3yABacEbIJYPnqmhrpUFNXyEdIeyXgOuYCywLNzxnlY8Fcsa1ouf4L5Dx+V8dH34d54mzcvk2Dva+Bzv7lJG3xU4/7B8rfFaG+6pNkuni9HSVGwefXXVdEX
 V0IovnIj
 oOw2Xm+DjcBN3+Cp+b6PmGpqEsxUFVUXh+rJe089ZCMd3NIDtZDlYoyRLlWaDVpE+VqRIC23vuGa8X8FIbnuj/rGWFUeDYDQwcbxw7NlB4a2A8cLRpULC6tyubnbFwBWCqFmR/FX65toIrDF09pTWIXZ7p+37kr7/IzVxdwEjw7s6garyFEp9XXu6hEWWiq50166oREXEEEFrA2gBkzuvD4sJ7yuW7p18t+NvxMSJJDzQ2vuHhhBQRH0AKZQ/OQsTBdtJxiais+1tSpYyk5Plib1xHTJql4JWS+FfIUJwbjQNRsuyqB9jqE0akrMD/1Ibmw5W/Y+jVv6vooun5tl4lOtkaU/h1gjd8SAaB/OuN6lbUv2iz8UOZ++eOfbCiJk5hXfSrVLSLjnqRoyJD5BsJuz3QVoUr08wW2nUnmOMM98qY7A0BP8ODctl4h+7YznCtVuW30huAuZut/isU0LaZ1+Du3kSR3p4LCpAZLQl8+9q61bgmJeCOZMlR+TmxwJWOdKaN97XipDVN6jOuasEIiSC+/ffv3rdB0ECw00rHYi4DA80XqUpk/taILRn72ApfgCj6W4tHMmQzPS2sXTm/wlhMBatwWmJov0hI3zmfZZbkmtqSUupDNx1hod5n3k8e2bo1O9L8GJy/gb5DWmMyzcLcT9oyY/xhVjmwh2hZnrY56WNpgELFk1VqnhPFsbqGv4q1W1dlDj47apQ59ueT1CLTQyiI0N7iED+9Z0TItrzzw/PDxzFUDI703VWoPk5oR1wsldaGU/IupsHv6xF9poDVo8NIkB/UJww6Lxp5lP0LcpJkXJvZKjNc1f2vLrActJgYfM7IPX5dh1zj+J+7SG6Mg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> I'm not too bothered about 4 byte saving for a debug tool. But I don't
> like Sashiko's phys_addr_t point either for 'pointer' as it is also used
> as a virtual address. Can we have some union:
> 
> union {
>         unsigned long pointer;
>         phys_addr_t phys;
> };
> 
> I haven't looked how it fits with the rest but on most 32-bit systems we
> keep the current layout. arm32 with LPAE will have a gap of 4 bytes. The
> arithmetics on 'pointer' remains 32-bit.

Thanks, that is probably the cleanest solution; v2 is out.

Kind regards,

Stefan

