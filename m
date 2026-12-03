Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 62D2C606A33A
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:35:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Qn5SlIdL
Received: by kanga.kvack.org (Postfix)
	id 85BF16B05B1; Thu,  3 Dec 2026 06:35:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 80C346B05B3; Thu,  3 Dec 2026 06:35:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6D3E86B05B4; Thu,  3 Dec 2026 06:35:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3A7236B05B1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:35:49 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 2F02C140656
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:35:48 +0000 (UTC)
X-FDA: 85502467176.19.0DA4E83
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010038.outbound.protection.outlook.com [52.101.61.38])
	by imf16.hostedemail.com (Postfix) with ESMTP id 3A214180014
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:35:45 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=Qn5SlIdL;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf16.hostedemail.com: domain of Pankaj.Gupta@amd.com designates 52.101.61.38 as permitted sender) smtp.mailfrom=Pankaj.Gupta@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796297745;
	b=D2XlfhnYCxB1bRwNejzSWkgxYfq6RlvtAZAWZnqrVDk6miTCx/UZYj8R3RnVmSMTGGU0kd
	W1RAnrcgx72+8EtwqeFgv0KLUsR23JSutRynLSB4ie99jt0+oKa/huu2T8Tz3qwlwTC04N
	EYngzvvy/4q3PuQA2aZNNZoEi8Xhipc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796297745;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eao4GNfx2YgsRfgStTZOtJe2kXEefy1JxWXPpmbdn3w=;
	b=AtNaYZwnGBiyOSLgLGm64qEjzNBEdA2Cqq/eLl2w09yKFw4pRmUxldQz2PlIYEmpRxqzk4
	OwL+gG2feV9+EVU7th+P08rmtCxusfASm/xbtEfpRCFrOUbwFfbg/XBjGj4nhOLJRWfG6F
	kONLS5OGPaKLkGwAEavcoQxX/3vS4no=
ARC-Authentication-Results: i=2;
	imf16.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=Qn5SlIdL;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf16.hostedemail.com: domain of Pankaj.Gupta@amd.com designates 52.101.61.38 as permitted sender) smtp.mailfrom=Pankaj.Gupta@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OrlqSvVjhDIGTXUbqzfZQeNG5MAancHp7FZqh4ncWtVgjYN+hOJoTPxKntmVjREDDtwrLNLSxU+GZmeOX2XrefcvFwKbtiRzt19XRGSrbGR6wHKu+TlE0pDGjeYvmOPU566MHcYik5aNhgUwoBCK/G+0viknHQEfo5gGP0eO0YkN1A/9kxNYXrp1zihWsmooEHIsLsBjAr5fJuavdabRZgV0xnk3WrirNAVYDHpnrfaKkTs7bIE7MWGrMM1bKikbI7JeV7E2QyL9CCsS3mTc0hMd7DLnTOMEee68RGmYy4QJhGRxONBYN2Rfnd5On48M1d+HhgRxu5BSYyWAvZ7ufw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eao4GNfx2YgsRfgStTZOtJe2kXEefy1JxWXPpmbdn3w=;
 b=cImLds3REMzB/jff2F9vXljn2/+CuDMKm8c9H3VjUGhYsKLFkVWF6JJfeYrlMbCIOaV9RRfGFQAn6EICFqGEIFkxlr6ZKMEK6AHanaP5YfSdL2jWNa8fels0TulehqeQ9GK3B/zJEmWRYhaJ4PvF5cZNFvDHeU2WVTgO2lydlrbvv8ckeo79oADFNbYIrdSR7+EPZzawysV00TgZyxGRIJbLF+P+3vDx6ls29hjg/3bfJpyLsI1uy682BQAXdzJt6tgaKQZn+QXBb1AgluPx2QqtzEOlO9IiCTSB6ecVnAOEST2CT1Pn2sHlUzkosIH/rpNTiqOWyXsN4xoONXFZYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eao4GNfx2YgsRfgStTZOtJe2kXEefy1JxWXPpmbdn3w=;
 b=Qn5SlIdLZleKcPlL1ErIJx/Vu96F5OQUJSlNuKA1qfyWtfU6XJjqDNlBo3QYwxky0FVNVf5D9WSKWkkypXbZLNZzU3h/1i0SZydRK91vz202XSCh3H1+sxavU2pheh5dwYMA47B3669+0AAAJfF1Uwb4B7YWF7kz33Iliy7/wXw=
Received: from DS0PR12MB7771.namprd12.prod.outlook.com (2603:10b6:8:138::6) by
 SJ2PR12MB9139.namprd12.prod.outlook.com (2603:10b6:a03:564::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Thu, 3 Dec 2026 11:35:39 +0000
Received: from DS0PR12MB7771.namprd12.prod.outlook.com
 ([fe80::9a3e:791f:33b6:3d8c]) by DS0PR12MB7771.namprd12.prod.outlook.com
 ([fe80::9a3e:791f:33b6:3d8c%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 11:35:31 +0000
Message-ID: <181a5fab-4dbd-4e8f-9b00-eb9150869744@amd.com>
Date: Thu, 3 Dec 2026 12:35:25 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] x86/unaccepted_memory: Do not accept ranges that are
 no longer E820 RAM
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, rdunlap@infradead.org,
 linux-doc@vger.kernel.org
Cc: Arnd Bergmann <arnd@arndb.de>, Dapeng Mi <dapeng1.mi@linux.intel.com>,
 Marco Elver <elver@google.com>, "H . Peter Anvin" <hpa@zytor.com>,
 Tom Lendacky <thomas.lendacky@amd.com>, Ard Biesheuvel <ardb@kernel.org>,
 Kiryl Shutsemau <kas@kernel.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 linux-kernel@vger.kernel.org, Mike Rapoport <rppt@kernel.org>,
 linux-mm@kvack.org, linux-efi@vger.kernel.org, Pankaj.gupta.linux@gmail.com,
 Ethan Nelson-Moore <enelsonmoore@gmail.com>,
 Karl Mehltretter <kmehltretter@gmail.com>, stable@vger.kernel.org
References: <20261203113224.250498-1-pankaj.gupta@amd.com>
Content-Language: en-US
From: "Gupta, Pankaj" <pankaj.gupta@amd.com>
In-Reply-To: <20261203113224.250498-1-pankaj.gupta@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0210.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e5::11) To DS0PR12MB7771.namprd12.prod.outlook.com
 (2603:10b6:8:138::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB7771:EE_|SJ2PR12MB9139:EE_
X-MS-Office365-Filtering-Correlation-Id: 323f6517-643b-429a-cc42-08df5131898c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|376014|23010399003|366016|10067099003|56012099006|11063799006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	8s1ljwII08TkdOMKgoqef2aGISBp2RJUkDX4Gdj5B9KXPwdSWKSqIE6MTZJP3KQCX/OeWZbohlRpdMR7x88p+eWYuOIqCkZoG0QAtp9yTOZFBp05dNLKbXh4r73Z33c2cYS17xEhP4K+MGcCvpaxJvcmQEM6ChEwCgyOBpVv4wl98zwkIlWWr+P1tlJIMhtrCnIz2bKqibKxlWm/UFXvoTuh2+ecBgIIm9BT++78Z4We5VtTwyv9yjNiZayiI5tgxdco5onPlEt4o8ibEshmbrD9IVcfzUg+rfJlySNpuiIfJLozaM0YcRliplkRFtA1AbrrJV0hHVvipiVMJZ/GFQqYUNZku09GbQ2C5CWfSrx7wRWvXv3XFR8jBSG9RCUahSOHKwZwj10DYceFZZYreBDebwWx5AFs+prMhjNRl9nvJEBOg22K9y9pASVxvzwAWdlRXX/67nWglEMvE26XF/lz3tk/H2z1ZziVdS/cjWFMoaEFZrifQpZMkIhsPIUgh9Vdy7Z3a3UX1xTUpCkXI2H/TYbM7RpGFbXTVzSi3zPioXXMyf2vFwkpGe3IiW/FIxuDSF8mEegyX4qoxAmgePFjHpdyJv2jHaAvJV0D72tX7YfGAEdbvKuy4+DmXaSCCUQP3RvWUTHCn1PyC3RldKo0KGtALMBCeeartP+PSJ0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR12MB7771.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(376014)(23010399003)(366016)(10067099003)(56012099006)(11063799006)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?M1JJaFpaZHcwbzdNMjBNTHc4eDJZT3lpZ3FtUUJkRHhGNnNDcXhpd0w2OVJq?=
 =?utf-8?B?SmNBTkpxSklHYmRSNEhBUWE1RVJnc0t2ZnltMS8xS0o3RWRHVVBiNEY5d3ZK?=
 =?utf-8?B?N1ZiMjFxVnJQcmtUZytPdGFXRDh3L1BZODZ5S0kvdzdFRzRCdEczdUtDbVMy?=
 =?utf-8?B?bW9RTWJzdW5Zdi9BMjJ1VndOVkNqRDBjdXR4TDhtOGt6OUcrakJpZTJueUZC?=
 =?utf-8?B?blJUdEhIcG13cTlybGJsU1pDb1R5VEFnWUpOR3FRcEg2VHNiaWVXaEJvZ2sz?=
 =?utf-8?B?b25xekh4Vmc5MitKTnNVYkRwVVg3bEczSkRuazFQM3BNT3dWTEJuaTBDWXk1?=
 =?utf-8?B?OUM2U2xKUzhRdWN1TXNGcFFqUmFnY2Y4UmxLRUdEalI0WjFCWnFOYUJjS2lX?=
 =?utf-8?B?dEtxZXRQWk5UbDZGdkNnT1hpb09xMGhqVEtHT0dsY0xabWRTZnpZT3kyVXdM?=
 =?utf-8?B?OGw5Ym5ydDgrTks2ZzZlcGlNMUxGVzIyb28yT0F2WURBSThqYTNjT2N6UXlG?=
 =?utf-8?B?TlZEWHJWaGxyV09LU2FIU3lIQjBrUm80cXI5NVRqcXlHbW9pLzB0ZmRsTFEz?=
 =?utf-8?B?U1hQbU56Yng5Z05VWTRDSk1idEg5MGc4RnJSWjhWeEhZTit2em9qaDdvVkJ0?=
 =?utf-8?B?N2F0T2RLd21TQWZpK3NhZ1UvenRidkRGZGEyb01VZGR2cmROY2hLcXFrQmRZ?=
 =?utf-8?B?T3dhbWMxeSt4NlA3YVVlUzREQ2FWNy9qakUycjdzeUZ1K1hHMXVxc0NIZzZF?=
 =?utf-8?B?aDI3K2RhelB5Rnk0cFBQM0I5ZEN2dFpqNEpVQzRsQW5SSVBJVVl2RjBrRzVQ?=
 =?utf-8?B?RVRjUldHRWhYajRyYmQ5QzlwRURrRWV0K3ZvL2JyMjZMZ3FjREtWSURwT1pq?=
 =?utf-8?B?bEprQytZZHVNSSt5UFRzR2MwaThWK1JjWGFJc05JaU05VmcrdGJQbkdtRGpZ?=
 =?utf-8?B?QXFRR2pQTkcvZkdrUVR3Zm8vQlIzRmUrQXg4NXpUSkowbWZTYWtyT0VZTUI0?=
 =?utf-8?B?dUhnMlBsbUlyOE12Vk8xRmhhMzBrN010ZHB5aStDRm4ySThZSUVJbzlySDFW?=
 =?utf-8?B?WjZ0Kzc5ZGNCQ2g2bUZiaDk5WEhKVG9nRTJsL1E2VWx2Y1lpQXFoNjRrU1Nq?=
 =?utf-8?B?bThHTzdSOU9QQ1lONUFJYklkb0kzMHh2V3dlZ1J6OHdpdDNJa0lXakhoS1FM?=
 =?utf-8?B?MytJNWtjd21DQlF1Ly9HaFVXVElnRThaa2hUc3hJdXFDYnZQRnYzYU1EZUZP?=
 =?utf-8?B?ZUN6QWEzMGhHYTlJbnF1Q3VteXEyeGcrNk5YQlVKVEJiZDVEK1FUQU95eVc0?=
 =?utf-8?B?aHRUblZKNzZCVmtJQlpkNTBVTEl0REwvTjFZYStndWw5LzJKZFNiTlhFaGVj?=
 =?utf-8?B?eEtZZDdCSmlnSXJYVWtQbkdVU3g2b3JLSlVZUXdVSU5IUXZHcDZaNlczaGRV?=
 =?utf-8?B?cFg1WUMwbWxlSkp1ZEdyVHk2d3dIR1J5ZWhrYVFNNURZOU9xSERCaFJWS2tR?=
 =?utf-8?B?NWZYZW51Y0wvUWtTNStKK1h2R1pGQUI4NG5FdmFnQ3ZLVUpJWTdyb293TE5S?=
 =?utf-8?B?aUtCTXRoVWdMS01Yb3FSZXN0MlF4c1VNd0lWTnRqZG85RmhSSkxuVlhZU1dI?=
 =?utf-8?B?Yk5Ic0xtajZ4eDNhNHFWVW9GeTB6eUxTWTRDVUlkS0UxL3Z1cWRCVGx6bFY2?=
 =?utf-8?B?bkFTKzJOaGpsZDZzVWFXRHROT1AweFU1MGtwNDQxMHJnRVZYbDZtczBSd1Fz?=
 =?utf-8?B?YnpFUkZodUZEZlBaNjAvL3Z4QWVsclhNRkNvdzVmaE1iaTJ6UmdGYWZodGhu?=
 =?utf-8?B?TGk5TitDNVZhQzRtWmZVWEc0aGk2eXFnSVFZb1ZYSFpYOFJqT3JCdndBMEx2?=
 =?utf-8?B?S3Awa1Ria0ZCWmhjZzNPcXo4MHNlNGhiYmN0bTlWKzBJVGVyMGsrRGZFTkpT?=
 =?utf-8?B?MWJSdS80enZEd090WFFoWk56K2tnMFVJYjJlLzRNWHZ0OE9KWmpaQzZOaHVX?=
 =?utf-8?B?cSt0clk3R2hQQk5WUDh3NW5vNStWbkJJbUY4RjljRGZIalRjV3M5aDdUeWw5?=
 =?utf-8?B?ZXVIeTRidWgvYWVaUStWSlZuNGlEVFdOUnFwMXhOeFFzT3pPNklJdlo0QkVi?=
 =?utf-8?B?RzN0QVNmMEtpWUZZdVNnazQ5dno5MlAwVWJaazBaUC9oL2N6Q3ZwQnIySlhp?=
 =?utf-8?B?eFFCdThWcHMxTzhoVTkyZnJUME9RSjFZZHV6TlB4NW5Cb0p5VFNTV1kzdVEy?=
 =?utf-8?B?VlloNEJYRVJuOXlWSUplbEdaZDd2QmtrTGtRbVpLSHBleUJUakFLQ3ZPcEMx?=
 =?utf-8?Q?8THQqEKAsfH5j0HSor?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 323f6517-643b-429a-cc42-08df5131898c
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB7771.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 11:35:31.5861
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7HupdPAnSJsasu8djEDU4yxGqcq1fI+1HslGSrcuAIQS1b04uvXTOZnBzH/yUqNYuCEsEt6D0qMvOuzKhLkupw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9139
X-Rspam-User:
X-Stat-Signature: xztwfcsf8gkcd1j8qo3hou6cpg6wkk74
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 3A214180014
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796297745-348620
X-HE-Meta: U2FsdGVkX1/sIZQjoQq6tRXFEuC06HvBNuIcD0QQ6HtW/FfRas39s1xkCKBBUaVZm2BSMrXOgPA4UqGy3Rsx6nXY56U5DVdwfo1iW3FquW5izDusHP97vTq3OutJVPeAItm6ETpJB1LhSOI1NLoRpAgn3m7heorGrWzd5gG9NYJJvGJuZpt5/9L/I71ufgB8G/V/A6lRpfVeLwIRkE8R6nYbHcoLjXQOkJhv+Mq9D/9E74tDdvFwFCVzRPAL8Bc14BIo1lJnUy8HxsTj+xkMoD2hlP9/EQACzQA7LZu4B4kOZLRSYvfsP7v5B6KOvIiCvjt6fZd/UK617DSkzOASZGvidB0PcGPsdoTukgoCXmkZAMo9VAD3ZWSnugOa3ADth8fi8nVdCC1gFRIiD+s/JGznGWar2HovRcQTrYclF16wyGqPlRuhWbeTAkOxiTJpERsbLLtkO5cZP7krYitxneX54F6befCf9NMWWMYZ1uEhXzJhVyNZqitys5jqszIKTkvuzFVMFNSVBNNV1ASzRYNwB/xFidZWf2Y3UGiF6QvzrEwxkTRg1CEBO7VWWni0aU6co98DDGT9QSoFzBWt3qi+eT66Y5KFvY9obOQfoDru3oqTFMm7OwvJjrjDgrYHxHKe470cUevAM+yV9ERvKkxVfTsVZ4R65OSImLxGErsCH6BLQ2BxwLIZel+1amkIAiD0SCd2XzlOmljo+BdI0ixW0SUZy8LHMyj1lYD5sJaSYWgJAk8W4UArxDNrdTwC8Zjy25vQkFyBIcvbP9azhjmKQ2TfwMmZ8UxSZoTIEhugSLjfAuYTlyEENihxgWfYu1IzSMc3qGQ/GO9vaLr/WoZdHjeD8jElzEpuKoGpGabKvvGDqzGJrcS/8ns8rCRopr8x5rNv8pwa0sYrpwdOrsoJ6VushnWkWBiU6aFgqwiEpjlHGbJRBjFASHzjZM5ck9Xh9VDPzyGgYr+YBt0
 P38OoN+z
 4Q+hHhfu7CDREvsbUy7eMsIAWsPW/KX4jYAPsv/RRpNJTB0loFMuyzHDU03nPmrVaK5f5PLLY4DA3jISnwG6+XFTWARdPvRhFS9CW0kqcMkiyqdtxASUWlE45JSUVNe37VjZRedj1WNOkqsN9sixV053iLayb4h4bkcJEMnJ3j06pLI5B8prXHFKRt6EAtJOKErTxJY3XqhoxhyTsFeKL2ownUwDZ3cg3GRvg52W+0hFp7c9Ne7dBEJrxIW8j5l2sQURfRVicqpO35YwbsvIRhqLqLEhJ7KVVz42L8f3hnJ0ULitASf+UQTAd/dDLJD5TZg9c446vFeuq89EFZmIhwzhQf13KcequWL0tkai89V426vhr9MY1o8fFgbVLekuC7PdavDv0DLSgxllX/WC1T1EBQ/BAQka63kZ7BLZlI/15pl87/Mw19cfymMCBH9gQ48BX+ZrEohfYbvy44YKFVDqFqMx3IX7xmDRme8bB8MoB7s0HZROvKldlYtz0jVQ06ThKJMwRJHgjgE35nIBWrLnA1t5x0ChNyZnbMDvamj8SzZRVxOopCnElljn1Jds0ZvtGXmw1yycesJ41DdnbaSqXPYWNISlLh8xiUTPWdrG24MVOZOdU3MdTmGEXFiUAbuZ/fZTFuYHwpdvOG+cqYB01k6+f1gybk0F+/C/LRtu2tQahVh4XROPjGZmclOQbyhWut9OQUFvueE2amp4b3ah/0YmHIplfug6BeQs2TNHilW7RLZNCzgvaJVaMb88ASXTHuUANoROhPUR4NlKwwh11fErQZDjoXUTrbLYxcFGDyszYl5peVeh4w4etCb7EZ4ddETg/XoMnHLe7ZzDnfr/gbT/kK6w7UxIYPaBE9i3AdOS8YHtbHw7n/RfwzjWKI2my
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Please ignore this patch as sent by mistake.

Thanks,

Pankaj


