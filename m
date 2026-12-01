Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6E9DF606A330
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 10:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=V6cCtv79
Received: by kanga.kvack.org (Postfix)
	id 7FB106B05B3; Tue,  1 Dec 2026 05:34:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7D1B86B05B4; Tue,  1 Dec 2026 05:34:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6E7F36B05B5; Tue,  1 Dec 2026 05:34:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F17F86B05B3
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:34:12 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 8232A80DCA
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:34:12 +0000 (UTC)
X-FDA: 85495054344.05.A658E28
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011056.outbound.protection.outlook.com [40.93.194.56])
	by imf24.hostedemail.com (Postfix) with ESMTP id 9CE28180005
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:34:09 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=V6cCtv79;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf24.hostedemail.com: domain of Pankaj.Gupta@amd.com designates 40.93.194.56 as permitted sender) smtp.mailfrom=Pankaj.Gupta@amd.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796121249;
	b=RMbsRBgiYBPebaJtgLFqFEln+iAMF6rKf1F46eEJpMlr6f+DB1yg40jHwH6fkl8EsFC+n4
	N+jW0P+G5yX3LxU2yQ/fi3pJYsTRmf0b8ialYOQRrM8wYbcTIxhyXBu4Zb64/qHTaAy5be
	c6qvCDP6upYpcVTW3+RhrVSiFqHbB4Y=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796121249;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=j5chBgjD0lrpmf20ciX6/O0LOpCUzv293QulZopLKT8=;
	b=cMdbIbg0cYkpFM1vdcoCAsjS9e53WgJDLBvL4HGeysiZNt0aHzCwhhZ+hMDuV+vdg/wTih
	B56xrE/lf82PICM56622SGsUkEP9TUHVKglZiCx/1PDJ/G6Yi2+4a/0ZzlxXAqqD8QGjd+
	CZQbMGE7ePgaQx/zwGaVRimshKqo5ZA=
ARC-Authentication-Results: i=2;
	imf24.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=V6cCtv79;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf24.hostedemail.com: domain of Pankaj.Gupta@amd.com designates 40.93.194.56 as permitted sender) smtp.mailfrom=Pankaj.Gupta@amd.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YvWhDvt147ZSUD3BDX+AvVZ7Y5QTrNg2JxRvh9xpPKC6Xd/mWMOqtj/zESnYPQk5i/CXFnYFYHQAWqfcASmOpzFYmujZXByCQgjZdU9Z+fB42SNOelaVQBBR4fGqbLZwYfUO8mzAit0CcetXwa0q3zgRYoRfrgvfWXC5lJyHghbnegTqDjwZLWsSpf66B4hx8R1FKbOcC/WJXemiO3pCL9GBWmLzw1/fMtMSga9LEobnucZMeNhBYZJTpWuKSe5uP9AUCJDI9wOCnlrsBZ/+0mwxsulIxeVFA27xsVFa+2S3HUnMoHR9rDqf5EudIz7fEoZGknOS84koG5ju5nqLfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j5chBgjD0lrpmf20ciX6/O0LOpCUzv293QulZopLKT8=;
 b=uwb0YoPz/s6CIcOTtWu1l19GZAQIjN6FCKPyI42CmXGjlPoa8O/PUYBBLIqS/SSfOm0Webw7fjQBevq0XwsNLafLrEECma/CF3/G10OC5g2Etz/LSmQJGfHYWlxEPQvjHOgfc3WeqDn5XHIwtD3Jvzr6Z8mvxTtsjsdzhwMcHp6KOOb9GO6/DiwfxNKzHuawsx9SFtTcAg7n7NczhFgFk38nRoiawheKHe2M3t8tABTZ/HywEw23ow63WwYDwFC/hf73Evi7APChERlOJ6R912QgLVoxTa66qMlP2Kn9sfBk+VeTHCD0gDKjoTd8GDhgxt6hfLaip1uAi1yvEBN1wg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j5chBgjD0lrpmf20ciX6/O0LOpCUzv293QulZopLKT8=;
 b=V6cCtv79zJ0CdK4j8BfDJfAIkEPDry0bEM4v+oBTfIh9PLzmHSj8u3NqMj++32E1J3PY4nbDo7RNLFNEmlMkIbpkiXxi7afrCq5YbfI2TDxzeZs8CZYRczHkVOWwA2BgvQBXTDrEupobJ5cimxQi4UPQtOpdlNRd5IgSxgXTDHc=
Received: from DS0PR12MB7771.namprd12.prod.outlook.com (2603:10b6:8:138::6) by
 SJ2PR12MB9088.namprd12.prod.outlook.com (2603:10b6:a03:565::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 10:34:02 +0000
Received: from DS0PR12MB7771.namprd12.prod.outlook.com
 ([fe80::9a3e:791f:33b6:3d8c]) by DS0PR12MB7771.namprd12.prod.outlook.com
 ([fe80::9a3e:791f:33b6:3d8c%4]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 10:34:02 +0000
Message-ID: <fc0be86d-78e8-4aef-8b20-dbbcbeef62ec@amd.com>
Date: Tue, 1 Dec 2026 11:33:53 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Documentation: kernel-parameters: memmap= and mem= in
 confidential guests
To: Ard Biesheuvel <ardb@kernel.org>, Mike Rapoport <rppt@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
 Arnd Bergmann <arnd@arndb.de>, Dapeng Mi <dapeng1.mi@linux.intel.com>,
 Marco Elver <elver@google.com>, "H . Peter Anvin" <hpa@zytor.com>,
 Tom Lendacky <thomas.lendacky@amd.com>,
 "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, linux-efi@vger.kernel.org,
 Pankaj.gupta.linux@gmail.com, Ethan Nelson-Moore <enelsonmoore@gmail.com>,
 Karl Mehltretter <kmehltretter@gmail.com>
References: <20261125120301.223907-1-pankaj.gupta@amd.com>
 <aw6cebqic5fw57Uv@kernel.org>
 <57eebbdb-6ef2-4bc1-94af-20d36eca005e@app.fastmail.com>
Content-Language: en-US
From: "Gupta, Pankaj" <pankaj.gupta@amd.com>
In-Reply-To: <57eebbdb-6ef2-4bc1-94af-20d36eca005e@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0245.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f5::9) To DS0PR12MB7771.namprd12.prod.outlook.com
 (2603:10b6:8:138::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB7771:EE_|SJ2PR12MB9088:EE_
X-MS-Office365-Filtering-Correlation-Id: 8db82daf-8b73-470c-1966-08df4f969dce
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|7416014|23010399003|1800799024|10067099003|56012099006|11063799006|261021121427099003|261102123227099003|261009223027099003|261026121527099003|18002099003|22082099003|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	fu+s1Lkkd3Gsro/qe/tZoanMvPLHy90in2kQa66KDUG/jQeTL4ZiEjqqhF+zwzLourbfvN6kKjc7P9ZD/vO+rT0uqo5BeKJR+RhECQnKOt4roNzKidluGPS0K/YQDEDEddyi8elFYgPjUSygkHwEZ8WdyoFYlTIaYtkZUqwQVjvRTLzH2NF8aeiesw88uDTCY7kJVlBjTWHAiiUgEh75wEOnfrUd1m9H4w9p4pAKulIbZ2YuwzvbLkyuOV3JlEtJ0ZzE6F3L0ZP0W0sjP7a53fodpcwIRAnnjR/xw0K6+vPvuYgksTCdf079IpY0GiOtJrL5GnzznCdAPkqKqnTqSi/0IUqdVOjLTuPInR4ZhHucPrBeh90f1l/FJNiE2KAJHFrg72b3So7rubko3HsUTwugICxEc6kUCqChOvPEZ2OmYdodIgkShFSuLfspFgZw73opDjDMcRnuHC2jOyfiivArZFxpIxXgS9gLsguklH3s4UgMIuC3YHvyuxMz1dZ2MQ4As/OEXsIAxX0dJLWMd5c1vSlPWsLPKnqSbGzM0l7NaxHS0CrSoDNBWGR0R3HPOJEqSAj5P6aeUczvAgEWaqo1kJNtRd8tOKkRTqQnp5+sSo5ylN0VcBsN8I8IZqw8bjwcmLpYAkOh6qQlkzWwWq+VLTHkpskr8gQigS1E75o=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR12MB7771.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(23010399003)(1800799024)(10067099003)(56012099006)(11063799006)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003)(18002099003)(22082099003)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cUVEWkdpVC9nV1UwcFkzSlVEQkQ0cXZENWlMazM1NHJQQUZpQTdHdnJOa1VP?=
 =?utf-8?B?eFk5R2tiWjRvUUdBazVjczMxbnhSU2t6d0pmK2ltVjVud0c0b3lySFdqT3Er?=
 =?utf-8?B?YzR6S2Fmb3E3amN3ZzB3NHlJbWtpUDFOOTBhK3R4amhVNXJRVzc0M0pudGQ3?=
 =?utf-8?B?ZDZOSDhscWFzc0V0NExhMEFHOS9wVzR1RGZiVUhKQm9VcVdnT0hyQWNkV1ZU?=
 =?utf-8?B?VjBuQ0k3OVNPWUVOSjBzS3NIbEZHWkllZG91SmxXVjJSRlRhZ3FZOXhlellN?=
 =?utf-8?B?TDVrUUErYm4xM1p4R1Zhays1MHE2WmtzdHJlbVU2ZnZzSmh5SXZVMWl1ZmdP?=
 =?utf-8?B?TFJmNU9vcGNYME1JaU9rTUp3OGdhMElFVGJnYzM3Mm1PUlBneFUzYTIrV0Fx?=
 =?utf-8?B?cUpRem9GZDNEZy8yMkx1SG03UExqeDlDaHp6V05UZmtxd1E0VHo1Qis4YUQz?=
 =?utf-8?B?aXdxeXZ6M3U4dEVnS3cxTjZFY3dwbE5SdFRIRmR0K0FZeWs1dytIdG9vWGxt?=
 =?utf-8?B?MmRMeEJpeFM5UC9Da2dGTTM4aUJ3WXhVZE1SQWQ5TWZjdkxUT3lYTGtlS0x1?=
 =?utf-8?B?TFVCUkxnTjFLTkduYjYyNkY1aE1ZZXFKeE1NalFaNGJhNHFjbVNJQXdQNkho?=
 =?utf-8?B?VmtIVTBtWkQ1c0d2TkFNa2lxQncwYjhCa0E5Y3JiOG1OekZhQ1M4czUzTE8w?=
 =?utf-8?B?TnhDcWhlRkc2NnpiT2JVTWVBelNUdmVRampDYmhZV1YwVW5oVEE1K3dQZjZ4?=
 =?utf-8?B?dzkyb05sTzBON3J2VlA0bXZoYk5IWFFDR2NMakdYNC9NWndlSW5waVlFVXhr?=
 =?utf-8?B?K1E5ejRBTkVwcVRaVnJaN0M1SWxzR29jNXBqWDV6VGtidDdDWi9zRE14anBT?=
 =?utf-8?B?MzV0bmgvS2hBK0VtelE5akJlK3JMRVVmL2lHSFRjSUZiMFVNTWdMNlY5aThF?=
 =?utf-8?B?UXNiSjVZdzRXeUtmM1NuMmNtSDZkMjF3NkpBd2dIVGF5U2RIbnlmeGh4UFFy?=
 =?utf-8?B?OVVwbE5hdnZ1aHRkbmgzVTU2QlFoN0N6c2liQzNYeFdYNWJhOTY0M3lYa1ZF?=
 =?utf-8?B?V0xpSUxLZEJ4cmZQYzlpRW01TGNHL1IxSlZaVkNBUHRGdDVzNmlFNWRzWXBX?=
 =?utf-8?B?bjdvaGh0KytJcmFIMkRiTHlXQ3VvRzg3MVhrM3pyTFFUKzZ4c3RGdlhheG91?=
 =?utf-8?B?YWU1SGtMRmVNRVVYSFFmcHFBWSt1NjBLYnB5T2d3NExqOVE4Z0xaS2tMSjlq?=
 =?utf-8?B?QSsrWFNJRis1Vk53UmxQZEJGUlUrYTZPWEsvZnRjQ3FqZ2xiWVB2OHlhMG51?=
 =?utf-8?B?b2J0aCsvaUw5Ui9hcmNoa1M0emZ0Vm5qOHloUDNXMnNDSjAwSzVBM0MvcDdW?=
 =?utf-8?B?WWVOUnNpNTUzL1BVaCs4ZDkvTHZWQ0lGL0JKZ1JmT0ViTlNkNytId3pvVVQ0?=
 =?utf-8?B?bU4zbDBpZVZXd3lDMDFoVTdnN2p2MkFJWGtFTFNONmh6aWUxZld5N3d1R3Q0?=
 =?utf-8?B?aXZaNzNQcTFnYzhrRnV6cmRqUUUzN3U0d3RVZXRoek9BeGZHbnIxMkxIeUh4?=
 =?utf-8?B?U0xIVTFLMVc5dHZSeUxkOUFVeEw5ZFNQby8zZGFZRDd5Rk1QY1NYaUh1dmdW?=
 =?utf-8?B?dWJuSUI2bFFSL0UwanNmaE9GQm5MQnRsaUpqUnRhLzJZRk9KRGFsZXlzRVF0?=
 =?utf-8?B?QWd3SGg1ZnpGSGloV2l5VnVseVFNSTVtMHlPNVdTSWtvYnlWSzY2NDBRUnJD?=
 =?utf-8?B?d1VianphT2tCdXE1eHEvakluem5UazRPaklQeWcvYnQxaGVUVHl2S2thbzd6?=
 =?utf-8?B?eFFPZGJFYUY2b2djZXpuelNDVXRWTzIwYkpIUlVkKzd2alpsenRIWDgxZjFD?=
 =?utf-8?B?c2t1eGMvMURIdlAyOUxWVmtTdDZmSFduaG05YXhvM2lWVnRPOWEvdjFTMG5F?=
 =?utf-8?B?NS9wa0xCSUFMOEpwSXpoQ2tueDRLTUpMTThUdnM2MmgvQkcrR2NxR3hyZHRC?=
 =?utf-8?B?WWc5OUJtK2srbGhpa0E0a3Zxd0g2cUhtRFB0NUk1em1SZmZMVllIOWwreUp5?=
 =?utf-8?B?THZ2NHdOcHAxL0RoUlo1Y1F3WENlenA4bitOQS91UUdtSGNFbDNkRS9GbDFN?=
 =?utf-8?B?VzIzc1pYaTBZYS9OTkE2NVpSMENNV0dxSERlNG93ejVXRWdlMjkvbVFkYlV0?=
 =?utf-8?B?Y1pueTVvWWh4NWkzYkN2dWQ4K1dOM0h2WW1kSitEYUtvWmNzWUlwODJvNGNX?=
 =?utf-8?B?cTM3WFdhbHBjSkd1WXRxK0M2M1o4Y3JCTVh0dU83L2FRck1OOUxzYUcrMk5v?=
 =?utf-8?Q?Wfbfwjnt8EvuUbKvif?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8db82daf-8b73-470c-1966-08df4f969dce
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB7771.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 10:34:02.2887
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ErYraxlBqoWkSuKhv0MWUpZJsc6ZZra4XkIvf7EONgW3D/b0YhH4YdLbok3pza3g6BKf3WhbiEzWeb/p6YAyMQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9088
X-Stat-Signature: i7sw5uresg9dhkrwzc4huo15i65zcc9x
X-Rspam-User:
X-Rspamd-Queue-Id: 9CE28180005
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796121249-648451
X-HE-Meta: U2FsdGVkX19PDjt8w/2Qv0r6Aqb+DP0oRv+Xp0DgTbHS0+iEqSr9z5orA2dggNa1tRs3RYOITKT3RKieW0PYD+zBvkfU7ATCUxRSj42IALw+/gD90GJSZGkFVmuz8ig8iSMm+Qc1IrIfy6mzigpFov6Rbm4TiBs/OyE9d/jfDfFmfaGaTfUFMqADWmuxMFFFa/5jeTxhh+h5UHo/2LLZ4/8RQOrfZqDk3FambMFC6T/aqqPbw3MhKS5Ag9Q5/qLycZ3ae5vcXcK3OeQTOlmsdp+TfCATOISgVvBjPoLPnPCl0BC8gk8w+cC1kTVw1uOpWIWk9OCt6lczZ7ZgEXELAG3nfH0jzDzvvBerDcJ+i9OqWHx3IPNhuXP0wul4t2IXo4Sseupk56AIIWj59MbPpb1vzn+qAXk+WztGXWXn1L7K2zXdYPYfTxCXIagu0qgpeiqszZ82EaLierz+f53rg/061FbkGkFu3roPfvxBEsSyBZob/Xww3enzMpK/IiW9ZLsG/GTTOP3hLHRcSFy5i/skuD/e+9519Z81b9eV9Gq86U8Kgww6J3WmzXnOpuOfQzLQjRjSRJ3dbdAEOnYaE6YZ5C0VcRMPzkhHlNitIJhvtcldgDUQ9ZgWREwz1bX+dZg4sqfHW4Zhar4b0XbgDo6C6V7fEqTIv3WRh9ZXVUj6YfR84Hs5D0hwlcCNXJismVXxWQvEzcVu/NLMQQPcRE+RQw/m+a4RsHsxXt/4ULdpbEd+KVZ/j4oidpiKwLL70jEbo1SpipiH7Ggu9ELfrkAKBF+/0sT1/6QV2n5jFEJ56Fnen9HKkGhsS5zgaIrf9/nNL+2aER2mVWAZwKJ3PQiwgut8MysExCMJ9CgEJ2VqLtvBMUqLEMXMZO9Aw3IPcfVbxPY+fNSrFn7HS4njCmZ5+v/Uuqhtj32iMFv8ghuzDmYSUMp+mspFRAPc872mXOqDkIcJVqJS0LB/+Ry
 W0qfA3tk
 UgpkCygQ/DDQmq2g9nN6mCIRxKJfqJc5VxD1aIdhZK+nbYUlmu1Eo8vUp9wKBWxApDVy0mRKD12HKnmEHykHMmN42tkFGw1HUWzxTdFbnxhr5yAuJtmFXJAL0GFNxNiUC6ljf9etS/R+3DAQtFTDaoDWfpKg/nYrykh645Qp9z7Xajfg1D9V0uAR2xIm7e7rucBcJEuTiMAr61+ROZJz0yXiFkr6HOfjI2t0+PwJMozNu59MpoThsXpVhiRgQp+CdQCOqGJqjX6OAgD07fL7/9ipUIpeWKqnKrv2V0lEJyw0GePNztJMIHfFDd7ZzJTkShe47PGJArvkN4vcG1FhK2W/Vn9Iyrj/EVa00Rg6XJ6vh+yHuMZofpjZuWhd3dqrN/0tBCjL2du3JjSbFK0pj6McTmA+sksXgxYHQqVP1qwufUYWa4nvDlzN3YpUWZO7whwKsCInVIPL097OE2lD+7F5nUXqq+3ACY3B49RE3XFdeIvuKQ0onSvXglcw8lL44Ax8YdUPbaMM6G5ZLp/Z2n6gYWGs5AZjBATh88L/+x4WrQcMWPB53fcJc4bbhgqnsE6IC9Kr34N4ZaXuVYB5qhQqqIsRku/TLZT7tsC81c8UCBWkIcNKKp6bc1GvxcLP0gzk9orv8xWxNzxKtyAJKWKIqMX/B+VyusUdhm+77AimLP7PNYJllSsiBq8q6vLXjz+riDFNmqPdSYyHJyvpNLPwXjS6UH1yB0zGML8ZHCF9pebqx1FUQY0RNd/+2ApbAh4NvBg33wcCwXcqK3dr/qU5kgUj/Y2OsgX+j2fgvvRbKr7Q=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
>>> index dce9b8f3ae98..d0e9a2c7dddb 100644
>>> --- a/Documentation/admin-guide/kernel-parameters.txt
>>> +++ b/Documentation/admin-guide/kernel-parameters.txt
>>> @@ -3930,6 +3930,12 @@ Kernel parameters
>>>   			in above case 3, memory may need be hot added after boot
>>>   			if system memory of hypervisor is not sufficient.
>>>   
>>> +			[X86] Not supported in confidential guests (SEV-SNP,
>>> +			TDX) that use unaccepted memory. The unaccepted memory
>> Pardon my ignorance, are there confidential guests that don't use
>> unaccepted memory?

Will remove this part in v2.

Best regards,

Pankaj


