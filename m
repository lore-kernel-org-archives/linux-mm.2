Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D7945606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 18:54:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=E0iefnjd
Received: by kanga.kvack.org (Postfix)
	id 01A506B05B4; Fri, 11 Dec 2026 13:54:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EDE966B05B5; Fri, 11 Dec 2026 13:54:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DA7786B05B6; Fri, 11 Dec 2026 13:54:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id AA2996B05B4
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:54:54 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 65850160B0F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 18:54:52 +0000 (UTC)
X-FDA: 85532604024.06.0CBA5B3
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11021073.outbound.protection.outlook.com [52.101.70.73])
	by imf13.hostedemail.com (Postfix) with ESMTP id 3D8362000D
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 18:54:49 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=virtuozzo.com header.s=selector2 header.b=E0iefnjd;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=quarantine) header.from=virtuozzo.com;
	spf=pass (imf13.hostedemail.com: domain of khorenko@virtuozzo.com designates 52.101.70.73 as permitted sender) smtp.mailfrom=khorenko@virtuozzo.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797015289;
	b=JORCgRojz/xrmdjTEcPFi7lx29f0SCuDk44tUxFtkyOaMoPnAK6kAAdBGiq/rK27SOhwrP
	LCL/aFtiCadqm8eRxzDVD2AwmnRlXdd1+dY3BrdJNH12pw6AW9g+6zCXj6NXZ8huSJiZ27
	ROWuZSKrNOhGczA1p4GmvTsjMeBkB+s=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797015289;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=y4/9zzs/Ty0oKgd86biEqidtIkHqZjF6LGmiuco3rBY=;
	b=RYH+PZ9z8i0yca48J5RncfuzqZiUcKEfZDa2zE4k9FTdBLBbA/6dAWMsYs6S9vJveFPUiV
	2BJmruPzQPQLWBCX0G1VBwxFoqmU1z1kzLr9uVdJU0cWnreVxrLxxVv51dcD4HTYebED7R
	Nh+b+WBaATQ3UyEIRVbZ1uzlUW1Dfuk=
ARC-Authentication-Results: i=2;
	imf13.hostedemail.com;
	dkim=pass header.d=virtuozzo.com header.s=selector2 header.b=E0iefnjd;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=quarantine) header.from=virtuozzo.com;
	spf=pass (imf13.hostedemail.com: domain of khorenko@virtuozzo.com designates 52.101.70.73 as permitted sender) smtp.mailfrom=khorenko@virtuozzo.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YtE1jrAZBVoDXhXb5SoOtfyGn0LfeHT+tlkyCH5Lg7qTLOs9aC2dIIQcvs37QPYclJJkPQfMeYzh6pEasd96+p6Nb0OI1SqTgk7YUpKQBPq8expEPtGAy94We2cXzgsR6vPL4AVaW/XEBYMmd/j1GtquEvw77dGKmxIEkg+5kdV9Z7eWWPBku9W3LI2zJSKGAvFeCZ7z+Xqfgok5YKoY2F9UJeJZ8kQof9NNDK33kyeraFB4xciiqPOhc4E9BXNw3gBU3sCRiNAdu5icS9XdqtTZATLutPFAJ9ReddHsXBXN0i4ZNAtsiNhBtrQO2FP/ks62+x7JgyHQMLb1+PdIMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=y4/9zzs/Ty0oKgd86biEqidtIkHqZjF6LGmiuco3rBY=;
 b=h4zRU56mL2986/Tnl+zBQPv8VbmI2QNTubkLlS8uz1rgHXuSzl8blMEwPUCj8edE0FKl8eNzV3OL0Oee47QA815ryGsFiE+pJ0Ldwf9g01/f2sJsVgb0SKKDzlkA+iAQi4/6tlvQs67NVpq0LfaQzKBD+Nj7PWU3wl8vCOeDh5y6LMEG2y7ByJXYNMek/XPXeDDBnQd4B6bgUh8tBgl33FxlH5IRmJLzg1fK2fUylDwp3YVzotKGAOZpOK/ouPVBkGHNn5BK0DR+m5OZbCEuQgKJixI57u+DYFuZzi6zPKbMwPkQCY8lVr5wrXuep6TnE7B9xkzykTJTpi8cMG639w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y4/9zzs/Ty0oKgd86biEqidtIkHqZjF6LGmiuco3rBY=;
 b=E0iefnjdqNYGSTXh+cb3y6V7KF7LztoM9G03FbxqwgMvyehBNoNKA59b9gfDOEEc2o1tKhovmdAXVorpf2GMtWNIS60VEhY/+nv7uB8T8F8TyzrE8IFvaKtd2BO4gzFxyLa9xX+H5m3oZFs/8VAixa/z33lUjijd2vTO+DjuvRpKrqzeGCkbzK+4fkfGo1R9jhM/5e7+dpCWrC0HMrS7o8GiQonYKf+LFN9meq2mEA/9BtNsiOPFLpnwpQKArWH20fiId15zEYsTCuMrK4+rRLxKteyNqMHOar0CKNSOvekMAX4rJ25vfJ8tBEcIri0uCDQ9lnCM1ftG3FZ/LzGG1Q==
Received: from AS2PR08MB9075.eurprd08.prod.outlook.com (2603:10a6:20b:5ff::9)
 by DU0PR08MB8229.eurprd08.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 18:54:44 +0000
Received: from AS2PR08MB9075.eurprd08.prod.outlook.com
 ([fe80::3f57:9ced:7a37:1bd8]) by AS2PR08MB9075.eurprd08.prod.outlook.com
 ([fe80::3f57:9ced:7a37:1bd8%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 18:54:44 +0000
Message-ID: <07c92d44-8592-453b-8d1a-02f071c23f50@virtuozzo.com>
Date: Fri, 11 Dec 2026 19:54:42 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/4] mm/shrinker: keep the per-memcg shrinker units in
 an xarray
To: sashiko-reviews@lists.linux.dev, Andrew Morton
 <akpm@linux-foundation.org>, Dave Chinner <david@fromorbit.com>,
 Qi Zheng <qi.zheng@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>,
 Muchun Song <muchun.song@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>,
 Harry Yoo <harry@kernel.org>
Cc: linux-mm@kvack.org, tj@kernel.org, mkoutny@suse.com
References: <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-0-3681ba9901b2@virtuozzo.com>
 <20261211-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v3-1-3681ba9901b2@virtuozzo.com>
 <sashiko-outbox-264268@kernel.org>
Content-Language: en-US, ru, sr
From: Konstantin Khorenko <khorenko@virtuozzo.com>
In-Reply-To: <sashiko-outbox-264268@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AM9P193CA0011.EURP193.PROD.OUTLOOK.COM
 (2603:10a6:20b:21e::16) To AS2PR08MB9075.eurprd08.prod.outlook.com
 (2603:10a6:20b:5ff::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS2PR08MB9075:EE_|DU0PR08MB8229:EE_
X-MS-PublicTrafficType: Email
client-request-id: e86e0f9c-5e74-4fb1-a0d9-f3590ac17ebd
request-id: 87535f99-bc1b-46e4-4b16-08df57b83844
X-MS-Office365-Filtering-Correlation-Id: 87535f99-bc1b-46e4-4b16-08df57b83844
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|23010399003|366016|1800799024|376014|22082099003|18002099003|921020|56012099006|3023799007|261022105027099003|261009223027099003|261021121427099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|10067099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	IyQvaGY/NQJTPcftO+ab3fFJvUHD2eLoYdIPFnClm5EOckUrKybis+DRfxewKKhpWZp46IRu+YTSlNv0l4igLpL4/vEmOpUhZ4n81AEQKK04wclau5whk/oFngnQhU5dDdkMRKBaNcrYC7OoROwRe+StxPBaKYl96K1FleP61GApI9Lmlbabe3YIzf2aiA0pcFGHwdTyTCXjWCEppulDaZs7UcB3Mnq544CBPPsUXDpKrgExjLsWUxF1AlJwLpNgvoKs3qgDDFusTI4xd+C/MzUbF+ExdfxSckUSp7HtND2uTX1ord3CzddZCXhYF+pRyk8uSwxO4Ly7fnnE0euobPN4/7iEFuLOK6Qp6SqD/BvPZ4WfBC8QB48mtWD9m2xBNEPuH0C42p2lHHpe5/skI3BhHICC6BJrZBMRWa0FAVeVW1fjsESrzFbWIBQ3e/Atmw183PEdq/nUfniSkDSKeEgeXmER6058y1yGMaljpi5I1kLiJE9537KrCbePDx+kEQ7+mt4k57fgas6oKtpLULEtb92W1KPH6swlmpOUFtsYHrUK3ml2W0e12xfcp1F99RrYCCc0k/fGHljeAtdS6SwkpcXVfl1jWNWiVlCFBqcT9nDlLC8FERlGUQY498pmQIlCO6s4sU/cdn+i5k0NjdB5jzt6lzzLrH8EJL3h+/NQm+hqeZZ+uJc3GBtaG6Ph5AyTftHeiama73oqaJA+Tw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(921020)(56012099006)(3023799007)(261022105027099003)(261009223027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(10067099003)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QlNHSEJGYnFZY2IyRVE5eElHUnpTTWlkMXpSQ3g1cG8zSXdmSFJRUm85TWlO?=
 =?utf-8?B?dm1nY1NsTkNWb2d2WG1oYklhTTRUNHBmTkoxSjZyczhkOWlNQU1wVWxSYXFO?=
 =?utf-8?B?ODhrUll0eVZnN1hFRGovNDArMmNReTBoZ3VhOVltcWJGOHVsOUpPN3RrdG1E?=
 =?utf-8?B?RE5iN0lnQVdTc1NiaEJMWmh4N0Qxam43WVBvTXViTGY1T1VLUXNiQ3ZiMjVZ?=
 =?utf-8?B?eUpZNjcyQk84RVdrbWdrRmVtdXNKL1ZaeHpkb1VFMURCSDd0RW01M1UrMnZm?=
 =?utf-8?B?SjQxR3NITlNsTHFEZ1JzZlVDMVpGc24ySWJZRGFpZ3h4ZlROUWpSQWtoNGdj?=
 =?utf-8?B?bm1KY0o0OEt1aDR0Zmp5elQvUU5mMWNEK2Zsb3o4ZjA3TzdCOE9HdmlvRkYr?=
 =?utf-8?B?bUVwL055blZyR0pleTFkREpnQlBCa2tIMjJOQnU2ODRQdGtRZy8vaE5Kdjlo?=
 =?utf-8?B?KzlZbW41RVpxVU01cWNBUThvL0ptemxuaS83bFlnRW5xbzRYaG9Xb0NjSG9j?=
 =?utf-8?B?MGFvVGhFUlo1c3JnTG9DRm1xYjRsd1htSVdjSncvMng4bnlBTHVjWWVCSExm?=
 =?utf-8?B?N1lDNWptUEpnMGMyZEozbmRMeXhIbnhOazI0Ym9aanpXUFowWHBCMlJDa25P?=
 =?utf-8?B?VXBTb3RYY1RrK2ttQXUvaThLakFvNmd2Q2FybWpaU2JQUkV6dnkvaHA2S2VZ?=
 =?utf-8?B?VTRjTStwQ2tZNVZVcmFRQ3Vnd1JvU3FJQ09YcVZkcWplWGFHcVZFUERWVjFu?=
 =?utf-8?B?RGl2Q2lPd1o4NlUxUWk4cVp4SnN1TW16Zm5ZRllLaFh4YzE5QUNKTnFteFpp?=
 =?utf-8?B?cDlSWE1qMjhEcUwxSG9zMjlKSVdyNTVIRlRtN24wM3JUV1BxYTdkUUxFcDRz?=
 =?utf-8?B?LzlMaGJ1ZUpmZ1BTTnJwdVJpMkt5QmFUOEljWXZEM0NETzQ1S2JTTE95UUxT?=
 =?utf-8?B?aWpNc3pvbnc3NVBWeUZwbkEzYURNWmdIV2VUMFZwcCtVRDA2UmhvT2hhMGNO?=
 =?utf-8?B?OWlIWGlCMENQUFo0ZDdFM2xKS2FXKzhWQU9NYjdkekhmbTU0cXlpdUdISXc3?=
 =?utf-8?B?VXRJdXpUVXFKYlNkMTdqc0QrbGE1bmcxeTZ4R0d2Q3MzUDJDWE5OdGdFWnZS?=
 =?utf-8?B?VjQvZ0Q0SlIvb2MxdDV3T240ZHVzbEdJNUtUN0RHTjlUMnN1ME5kNjdqc1BC?=
 =?utf-8?B?VlNHSGtyWGpwV0tDN0dkZFloYjFtWTAwcWJ6ZW96ZzJmMFE5VENZa1Q1RENO?=
 =?utf-8?B?SldkUkJmb0tGOHo4YTdmVW1KTElzWlNLZEJhSW1YRFRoRy9NNjc2OFpWRkQ2?=
 =?utf-8?B?LzZYelRzcTdwc1FZdTdqMlZIN0F2Y0FTT3JDZGx4YXhVZzJZbGNycjM1Q01s?=
 =?utf-8?B?b0FObGFRWGRjVjVub3ZOSStRa2xtdFFySnlBcnJKZDRNT2ZScFlBc1VWY3pB?=
 =?utf-8?B?QU5TL1hwVXVmL0FyQXUzdVp1QTc1cGVNaFhMZE5ocExJZVUzc0Z5N3NraDQ5?=
 =?utf-8?B?dnJCbzVnbXY1bXRvVWpKS0NjQTR4bVk4ckxRSFhxaG1CMnpTYWNrekppN2lR?=
 =?utf-8?B?elBHWmVOWVZRaTE0K25MNU83MkNUdTY2TzNWeWdyV01vdEpwYVNJZHlncTB3?=
 =?utf-8?B?eStqa2dFdGE5UmdudGVIWWtYV3VDQTlEYitEWGlEWnREVFkrbWpRNlJJTTBW?=
 =?utf-8?B?RkpneE5ZR3hHNU9qVXdrUFM0MHRwSVdvMk9XOStqYk5uZjZ6ZjU0VFVEZVk1?=
 =?utf-8?B?QUZ0SWl2a0lmdlFaWXVNOHJzelJFd0tLTkl4aWdEc3ZPczdLQ1J6Yms1VkIy?=
 =?utf-8?B?bjRIelJiYnBQSDRmYlRzWkRreS83ZmhoY3I4eTVOMmRLRWJlUkZXQkdiUVRt?=
 =?utf-8?B?Vnk1WXVvVzEvSjVsNnRhVUt4YVQ3b0lzU0FKOXZVZi9NZ1NDc0hUaUllWUNv?=
 =?utf-8?B?K0Rlczc4M24yVFdibGdiVUw2emVCMzQzamRmUG9CZndKSndLLzVDaWRXWFkx?=
 =?utf-8?B?bTBIcU10bTlHMTNXa0E5ZldyMldadEsxaWJsMUxpWlh1NmFQYmxxWW9OQUxU?=
 =?utf-8?B?ZzNrUkd3OW5GMzNTcXdGRzczQVBRVXdja2hzeWlhY3dWSkVyUStOdFQwYmVD?=
 =?utf-8?B?NTVGMkJBZGY4TGp2VUkxb0pkcmlFZDN5QzFuQ2J0aklUTFJIU0VKRERxWExL?=
 =?utf-8?B?cHk5ZEgyTU80cVdBTi84UFlyYXUvbGMzRmxSdzhIWFl3QkFucm1CRlJDK2RN?=
 =?utf-8?B?TlFDdVVnWC9ZMGNsMGM2WEVhNk9PSGFqMTRBeCtlbXlkUDhNL2toOGFnelNy?=
 =?utf-8?B?MGsxU205clpuZm8vak1kbnAwYUhidVdBVUQzMExQYk5iN0IvOHppQT09?=
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 87535f99-bc1b-46e4-4b16-08df57b83844
X-MS-Exchange-CrossTenant-AuthSource: AS2PR08MB9075.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 18:54:44.1103
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XGRf/FaAaIy/htSDwDJHHZ1hlJj529NxW7JiQuyn5E1H5lZ4zgZQjKsSYlnmnPyll3dcZAqMVdN/DLIf6jmCYw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR08MB8229
X-Rspamd-Queue-Id: 3D8362000D
X-Stat-Signature: 4tuctg6xzmey57mem6wjii31bg9fx7k1
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797015289-206451
X-HE-Meta: U2FsdGVkX196p2X0UFTbczNZspmVd03CqBHT81OIILxsdXnAwfIkyjjUhyqmwStTDtWfWHGdRF/OelXBQYrzd9J9E4nYpqDilJ00VSmSoEr/gXvaACJ2f6vVwbDEZWYmVPI9fyoZKSesTjHKmCmjNBKl5riSHSTHvjuVnZMIerZ8+BCSsrTsjQ41pY2xvWNl7k4rghuXJTh6am50nNriNwBgCZVv6ktHsmwX7FAXFXIELum61YkxMqlzapKzc+qGPepbgnjKvIS8B6ZZxqI2xVNFCBvO46UIsuXlziZhQKgs1kTawK5Of1gT77XuJsPORogkMI4ZFsagP0drXTTsrqv1Mf6PvIVbQ+EqG8opligOrOJGPlMCVPFpqG2G32NOcY0Bc6VfD9oNVnw5pfEEHTBducevPWIK3VEdSK5sDMIy+BX9xYzF2hiUSacaA9yotsFhOH6zQznRVNtFr07EBzhmJd+7AOynx/D25ogk2xguIaORX1zk7joiKqX4B4HTZgDPy2wSS1c6Os7cgTNwnR/iQDwqcg5KEib0nZtJQIijKF2bBKVlvzT9K4QwdwGHz64NQay/eO8oq4b49BzzU8WuF1yyWftO1+wCxaS64ATWAv5J2rzcHnYJmcFa7+dneOn6bpBQVs2Bcgy4/ygtg8R3tE5urzAukZLHPG/CD2D5xiyy0PrJdlF0R4W0qtZSa6+tUsK7eFeZsTJSW2fWhj535lOD4v8m+xWAdSXRpqLBrftf5cfE2/h1p8AVYfIKeEQ42oesPnr1gW+mq4b9tCElmdtmVQtKm/qCKBm+316eEO1maCsufrobb/arL8b/L/Jv/oSgXRRzBEdNFdPehAbXhoeUjKTeiKvYDwGGCZiPTEbJ+BLKNsGkJdsZ1OuGMn+PsCOSbJAY6STV053f5CuCO45nFagk8IpYPQVlFp0/iipmaSKid/ehDoqqEAkc2Dv/lJ/2DTIAsFVtf0d
 j5tnoMaF
 c+hf+sqS0nNuGbwg7nG+Awc3lVwH3OvIY41f+e7sOdC4XUoDS2ie7CeWT6Si8vfhthmd9+Pzyiwe7R8A6hu6mixsvZuHx4bUURaEcQNhHA4YGKsUJgQRhR/2XCkvodcRVbEyN7O2ZipdEgsf1vELEezWQvknFtGpZZ7FgjfxBD/npnm702zNepH2rjw1CJ/2gYDrahMXaPrRfK677MF/FMNDHZC0tVCOVmJbsnEw8btIzm9zw9Y+aqkA5RlAOBukK51He3nCK/abu1s7CK8VKxdrQYttzCjs824BFs4H7FKQltrs1OiU4QM2/hx6UG663mzff1YNNaHZfxzMCzZuYkZFqRUVg9fsGNl92wNTlZuoF2pJIfRvU1fL6N1uCXq2LzuvwNja8WN8rnTSqOIgYMOqgf5FKhhdV+UfjfTYT+gE3bnXNq0Wp8jlaQ04u+CpnyVdByHEDnXwB7joSSjsL+xZp0/0uN8PiJ4wnXGV0tzngTWiIY23I0rvUzhGcdmzM9auaJb9eAgDBjku833WUBpIpz0++EmPR+FNjE9Ta9xnUr9dzKDe1aBNJDugUmZjSWPlPc+S1sSAtJCWGY5ThME93vwUBimKudBuz1OCDeaEJ/+hpwUttLBv10Ig/GkKGdaWB/4vp2XbLwCAgXWmEHKgu+QtT13yVuJUOlwwCe9mAWmODJnuQLFF5ihi5LOD0K2VbPYmtlz2dhu2Vb7Uxa0j9KRua63/Cb7/V4+fsW2FYV751BpZ0ujTIJYt/TRZiOwzSvdyk9wVTHc727opIaApo5RCX9EeVZwDmKqCYD489mPjMeqDwL71FifLkU5n3GI1Cz+NLq8jn0bk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 19:19, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm: shrinker_units before objcg spills memcg_pn_read_mostly on
>   PREEMPT_RT
> --
> 
> commit aaa1bfb2ce070ffc610a85315402da799d0535d2
> Author: Konstantin Khorenko <khorenko@virtuozzo.com>
> 
> mm/shrinker: keep the per-memcg shrinker units in an xarray
> 
> This commit replaces the per-memcg, per-node shrinker_info pointer array
> with an embedded struct xarray in struct mem_cgroup_per_node, while still
> allocating shrinker units up front.
> 
>> diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
>> index c0833d853da1d..1835c5ef63f31 100644
>> --- a/include/linux/memcontrol.h
>> +++ b/include/linux/memcontrol.h
> 
> [ ... ]
> 
>> @@ -83,14 +84,14 @@ struct mem_cgroup_reclaim_iter {
>>   * per-node information in memory controller.
>>   */
>>  struct mem_cgroup_per_node {
>> -	/* Set when the memcg is created, then only read. */
>> +	/* Set when the memcg is created, then mostly read. */
>>  	__cacheline_group_begin_aligned(memcg_pn_read_mostly);
>>  	struct mem_cgroup	*memcg;		/* Back pointer, we cannot */
>>  						/* use container_of	   */
>>  
>>  	struct lruvec_stats_percpu __percpu	*lruvec_stats_percpu;
>>  	struct lruvec_stats			*lruvec_stats;
>> -	struct shrinker_info __rcu	*shrinker_info;
>> +	struct xarray			shrinker_units;
>>  	struct obj_cgroup __rcu		*objcg;
>>  
>>  	__cacheline_group_end_aligned(memcg_pn_read_mostly);
> 
> [Severity: Low]
> Does placing shrinker_units before objcg spill memcg_pn_read_mostly onto
> a second cacheline on 64-bit CONFIG_PREEMPT_RT?
> 
> Under CONFIG_PREEMPT_RT, spinlock_t embeds the 32-byte struct rt_mutex_base,
> growing struct xarray to 48 bytes.  After the three 8-byte pointers,
> shrinker_units starts at offset 24 and pushes objcg to offset 72, doubling
> memcg_pn_read_mostly from 64 to 128 bytes per memcg per node.
> 
> Every folio charge reads pn->objcg via charge_memcg() ->
> __get_obj_cgroup_from_memcg() alongside __mod_memcg_lruvec_state() reading
> pn->lruvec_stats_percpu, so this adds an extra cacheline touch on the hot
> charge path.
> 
> Placing objcg before shrinker_units keeps all four hot pointers on the first
> cacheline, or moving shrinker_units into memcg_pn_cold keeps
> memcg_pn_read_mostly to a single 64-byte cacheline on CONFIG_PREEMPT_RT.

Yeap, looks valid for _RT, so i can do the following instead:

  @@ -83,15 +84,15 @@ struct mem_cgroup_reclaim_iter {
    * per-node information in memory controller.
    */
   struct mem_cgroup_per_node {
  -       /* Set when the memcg is created, then only read. */
  +       /* Set when the memcg is created, then mostly read. */
          __cacheline_group_begin_aligned(memcg_pn_read_mostly);
          struct mem_cgroup       *memcg;         /* Back pointer, we cannot */
                                                  /* use container_of        */

          struct lruvec_stats_percpu __percpu     *lruvec_stats_percpu;
          struct lruvec_stats                     *lruvec_stats;
  -       struct shrinker_info __rcu      *shrinker_info;
          struct obj_cgroup __rcu         *objcg;
  +       struct xarray                   shrinker_units;

          __cacheline_group_end_aligned(memcg_pn_read_mostly);

I will fold it into v4 after v3 has been reviewed, so that the respin
also carries whatever else comes up.

Cheers,
Konstantin




