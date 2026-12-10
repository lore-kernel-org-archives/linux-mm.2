Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EB0F3606A33E
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 17:45:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Db9zgLWj
Received: by kanga.kvack.org (Postfix)
	id B5F8C6B08F4; Thu, 10 Dec 2026 12:45:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B10106B08F5; Thu, 10 Dec 2026 12:45:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9FF416B08F6; Thu, 10 Dec 2026 12:45:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 391A86B08F4
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:45:00 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B0DC91406FC
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:44:59 +0000 (UTC)
X-FDA: 85528799118.04.E16D360
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012070.outbound.protection.outlook.com [40.93.195.70])
	by imf13.hostedemail.com (Postfix) with ESMTP id A70AE20011
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:44:56 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=Db9zgLWj;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf13.hostedemail.com: domain of Pankaj.Gupta@amd.com designates 40.93.195.70 as permitted sender) smtp.mailfrom=Pankaj.Gupta@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796924697;
	b=1DG92QXGwvaNcxFIMOoC+xcRdcWKM6wVTGrruBZD8ic+FQ9WISBpsOPAUq2RZY9st1p6kZ
	XBhHh9ws9b6Gyx0REjoJJxQGBGwq970DG1LDH9/nv5O+gRL+TESZMwW2TtQHzQf0RrgcHF
	mAra75O1Ljj5+gMKHTxpFtPZN6j3Zak=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796924697;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ju1GLk+n7HBdeROcLu6NfN41yFtveS5CnfchVgTrLnE=;
	b=CvL+izFXTRs4Cqpd/8/Tx3C81Lmw/l7RY86QbSRDaEpZCPgzQcX02GoivVEh+iAXF7SRt9
	+MoI8FQUojeN1/5HIZ6vKgD/35t09AwHJQcp5FiTamA/KOcFAEuXMkDNOKLy2PcOqkbXrK
	kNIGhHL/pBl5v2dfxuzibyDiXZbw0vU=
ARC-Authentication-Results: i=2;
	imf13.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=Db9zgLWj;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf13.hostedemail.com: domain of Pankaj.Gupta@amd.com designates 40.93.195.70 as permitted sender) smtp.mailfrom=Pankaj.Gupta@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ReTM9rqRCGnXLjk7Xu6B2B5qL0HgluW3n3HiiXxoc27iBaCwoR8jdGh/TdFvN+Hh6e+bkFcz3JjOHloQhrempf2qSpq9Yx28XU3mNdEOgY7DD+7qWGNwpCFZlNusoppWt3HLtS1FamOlhVo67RTxOBm/lVIZAyEUzsLk0j/qw+3JEkpjIdal9X5dnMMaWyuw+gq5Zg9snrxvNLy6K0TL3Fql+KghYseXL5v4SIQ0Hkh7pp0g/jwv4cHsgM8Q4L+GH+fx6w1wtruuK0h9uEanW4Y8vmqfUcw1ugXRj2PkxV9HM5vz/odcnpqkY7q3yxiiddIhDv0jsshbIM4G+ayr4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ju1GLk+n7HBdeROcLu6NfN41yFtveS5CnfchVgTrLnE=;
 b=rg1mUOau5oXWXV6VIBRioUxl4nyXknJoaz6m44sQOJjG/UBonQxtMFCH5jTVZ6fbWC2CZJ55e6P0dHOZDeEpYMDh6cXlUpusekDG+Y0IKf8f/GRW8x3YO2b3l25RsMkW5MoSRaUZ8QIhIUQgy/CjlMYzAqmk8CmtFDCCTHOchU6m/+G0MvIOV+FT9o9Bdjcr/83/mp7g/fZ5iBbJi3K6BBsS5K4ngdoaFzUlLqD+OnqRn5EMJOW0R6PMlDIcRqNBI5AEpnnfBVU8F467GeavM1Ht3uzRP3qJ5BC3ubl03BCDxhZTf8fPIpjg0Jc0XuaRcuCZFdIkKA/3salYyq1+Rg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ju1GLk+n7HBdeROcLu6NfN41yFtveS5CnfchVgTrLnE=;
 b=Db9zgLWjOKeQ2IbqMgIJcULBJ5WFOupiCMPcDu3DIEHSKJ160vkVCHleJ6wCzmsPGcwl+3vBNi1eaZQ4YSG/NDg0YAG1WgfhuHwG1Syv6Uu07vI4pfu7Nq5REa0U50QB574ukk8CvqsHeZvM3AxnCgAFjOz8s9FgX4y0YJvzkYM=
Received: from IA3SPR01MB72172.namprd12.prod.outlook.com
 (2603:10b6:208:715::11) by PH0PR12MB8776.namprd12.prod.outlook.com
 (2603:10b6:510:26f::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 17:44:48 +0000
Received: from IA3SPR01MB72172.namprd12.prod.outlook.com
 ([fe80::9da8:db43:9b9c:5aab]) by IA3SPR01MB72172.namprd12.prod.outlook.com
 ([fe80::9da8:db43:9b9c:5aab%3]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 17:44:48 +0000
Message-ID: <f4a344f7-417b-424d-9d14-55e34f1d6b33@amd.com>
Date: Thu, 10 Dec 2026 18:44:43 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] Documentation: kernel-parameters: memmap= and mem= in
 confidential guests
To: Mike Rapoport <rppt@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, rdunlap@infradead.org,
 linux-doc@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>,
 Dapeng Mi <dapeng1.mi@linux.intel.com>, Marco Elver <elver@google.com>,
 "H . Peter Anvin" <hpa@zytor.com>, Tom Lendacky <thomas.lendacky@amd.com>,
 Ard Biesheuvel <ardb@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, linux-efi@vger.kernel.org,
 Pankaj.gupta.linux@gmail.com, Ethan Nelson-Moore <enelsonmoore@gmail.com>,
 Karl Mehltretter <kmehltretter@gmail.com>,
 Dave Hansen <dave.hansen@intel.com>
References: <20261204105341.252273-1-pankaj.gupta@amd.com>
 <axbjJir3exX238tK@kernel.org>
Content-Language: en-US
From: "Gupta, Pankaj" <pankaj.gupta@amd.com>
In-Reply-To: <axbjJir3exX238tK@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0343.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ea::12) To IA3SPR01MB72172.namprd12.prod.outlook.com
 (2603:10b6:208:715::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3SPR01MB72172:EE_|PH0PR12MB8776:EE_
X-MS-Office365-Filtering-Correlation-Id: e7e164e5-50b0-4468-8468-08df56e5493f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|376014|366016|23010399003|18002099003|22082099003|10067099003|261009223027099003|261021121427099003|261026121527099003|11063799006|4143699003|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	JMvzMbiLL7kSfztzlO5GqYagOKmHlbhliWUrxttsseSDuNY13rWRTtk0eoenmLdcfAvWj4RayqM73IkhHRPDlxJaWyyXTdKGp4zW6879o4Od9CA4cs5RXVDZKtULDkVfaWz5hmEYkDrD/OhBRnuiHXbVA9f+F0IF4jJ6zLlB+KVpo1TkfVchd6/OhPD9pq8Teno/TfUXfJ0lSQ9Axm0YRhFhsqUvaFHE4/7WrzZ3RMwahSugF2IgQOnQGnS6F96/PfxJ2yoOVyKJgQhfJ3ykbQY2MnCnhj2sCo6Zll4CFiZB+1HwVBUgO8DndQi85p4nsRcZzVRV/qDLgzBwyjfAL1dVKDU7Eqq+8qN89YQ6ltM5gsGtI/E6bbgclHfnhE7OptqiXo1lQoU6E0zmrVTQ7c6e3kigSFxIOs1czDeRlRxvbCbFrfHQuOpXQ8MkY5SYJecGqDrOqzhL8RJEaNfA+7a9Lb2EZ/zHv5l8VBc4y2XVWWoeAjNj0vLX/sP+2pxVl+1n0eQoXJWIaIEwfsFssYNmirEMC2iyhoo0AqqRRMUsGM3531xvRP5UqKxQHKhpHoQMHl72tzpyT3cAuRdxMSyqd6rWUdbz6IzPU5uzTgs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3SPR01MB72172.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261009223027099003)(261021121427099003)(261026121527099003)(11063799006)(4143699003)(56012099006)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QkdHRkVaNWd1YnRyR1orczdJa1R6bkJtQS9iNkl1ejNYc3A5MzNQbjZLN3hs?=
 =?utf-8?B?dm1rdmJtZlNBMkowYWZvTkhtbXlDYTFnUmtLcXVydmFXSkYyYXlnbFJLL1dH?=
 =?utf-8?B?T0daN0dGQUR5OFBycDFOT0Z1ZTZyR2hJdENzTW5sZytOSHAvRCsvQ21lZ1Z3?=
 =?utf-8?B?ZHl4TWcxNSsyZFZqRmtJVnVCRjhaa296ZzdKTTNtcUVOSlFwNzFGRGY0L0ZJ?=
 =?utf-8?B?NlAvRWpJQUxlYXc5dG9PMS9BSk4rbWFiYmVjaDA5RVpmUDQyZlM0TmVPTUtW?=
 =?utf-8?B?S0xNaXN5YzcrWnIvbEczb2FVWElvVDhlQ3hITG5DN0xuQkJxdWE2NzBmQ20r?=
 =?utf-8?B?MjdRZDF6R1U1U1owdkZRUTd1T0FwbTJXaXhjT1FPTkdoQ0J5UXB6bXpRK1hV?=
 =?utf-8?B?RXdZQ2ZET2I2QW1ObCtVbThJNnpGaWh0aS9ZNE1uN0lGcWsvZFVYdVJ4ZWsy?=
 =?utf-8?B?R04yNG1rMGxSenJuTlhHZVNrM3pWcUJ0Z0dRZ2F3bmFsMnpIQk10cm56QXRZ?=
 =?utf-8?B?cnNOT01WUE9QcFM2ditjT2c5eFhqYUJnaXRzQVVVcWIvS1lvOVFXTHg3YTF0?=
 =?utf-8?B?bmU1b3cwQ0tNRXB6VUFiQXZRa0FZWitUMlhvbUNDejFJbE5sV0FvOTN3WVVh?=
 =?utf-8?B?eXF3clRiZHNCYmZrN0RJVWNjYjdDdnhWbldsYjFMY1VnTVNnV0ZKUjdCK3Vo?=
 =?utf-8?B?ZkpsMXpES2ZZMllITlFKU0RXRHdoT3B0eUhzWTNUNTJrcE1yWkJGbE1sS3Qx?=
 =?utf-8?B?dUthblFwUEsyc20zTERnZS9hS2FYU0xhdHg2TERNRUJ2b0pFNzlOdGUyajhQ?=
 =?utf-8?B?SmFQZzdYRUt3Um9ibml1S2MxZC9IcmJ6SFhkVTBGYWtaS0RYeW5FNUlXaTYr?=
 =?utf-8?B?V0I2bkZERlU1M0p4T09tVkpYSWtwUUwwczc3ODRPVnBuQ2tySFRpMHRmL25M?=
 =?utf-8?B?dmlrd2dKOHVhaEREdUh3cjVlZ1dsQ21LdmZUYmZldWJ5Zi93Zm9QdklWa0d6?=
 =?utf-8?B?M0V3WkhHcE1SYW1YU3RWa1l1Y2hXanJ3NHl6WWZ6ZzJtUEpOSEJiZ21KTUFZ?=
 =?utf-8?B?RzViOXp0amhVOU5UcVU3NlZKNmVMUU14SDd1RlcyU1lEQ1YwZXJjQzhKWTlw?=
 =?utf-8?B?dit5bHpydUVQaGtjVzNVMEEwQlkxSnVBYU1GUzhOdHBSRzhGTHVnNXhHV3dx?=
 =?utf-8?B?MlR0NjliMk45cjU4SE5IZkd2eUxhakk5bm4zV3pEZyswakp0VFZmZlpxWHRi?=
 =?utf-8?B?L3lVNTVxUWhXRE9SUzlGMm9QcVhKbjZld0Z5OEtnL21BY0lFekIvZTR6TXJY?=
 =?utf-8?B?cHRpWTRpK2JnemU3dW1vaFBZUFUvUDR3VTJVay9OZFQ5R1JRb2tYTnN1dEtL?=
 =?utf-8?B?aWV5ZHVtTGh4TlFEOVhtNkFSNGt4ZzZ2Vk8vbDRnNE0weWtycGxobFQ4Zzdu?=
 =?utf-8?B?Z3hOb1pvSnUzQkhpOHdHZjNCMGd1ZUlFQm5YQ2RRSGpBeTh5RmFYMHhnc3BC?=
 =?utf-8?B?aTI4RmNMWXZQNmNSYjdYc0JXbVVFcm9rRHpZUUhLcktFdy9IRDUyN2VqQis2?=
 =?utf-8?B?NUZOZGU0cndKUkI0L1R1dllsQU55MGR5VGk1SFgveVJmNFhKNkovN3ZmTVVy?=
 =?utf-8?B?bU8rblNtZUhaR2M1aHk0Umk5MU54aHlzSzJlcmxTbjNqZmovaUtYd0lhdWxj?=
 =?utf-8?B?QkluRlBBcThPQVFMN2VERmh4SVl1dks0RWpYajZwSFc2U1J1NUlCbS9JNm5p?=
 =?utf-8?B?TFptK0xaS2xyQnZPTjc3cmw5VTdwQXZZZ1c5aE1zQytwYlExTjR6dkQ4OERJ?=
 =?utf-8?B?eWdWY0sraHh0YWtUUDBFQWxVUkhlT3RCcXp5Vk1nZ1FZdnNtUFlOdVEyclcx?=
 =?utf-8?B?SHhJU2liNllseVBNSmhZemxYN0VKYkJla2ZBVElYWVJlVkMwdmQzamFqdDhR?=
 =?utf-8?B?eE50OEVvOFhISFpDeE5TN2UzaFc4Q09UTEFKQ2t0NlN2K2JBVDF2dmh0a0R4?=
 =?utf-8?B?WlJpMzRldTU2bGpEa0xnVTZvLzc5T0VBY2pvbFFTNlM2ZVJQTytaMytoZFZQ?=
 =?utf-8?B?eGVYaFBZSFNVRU5vL2Y3dmd3d3FlZEkwaXJJWnlMeW9jVHFQdW52eXBnVys0?=
 =?utf-8?B?T2VhMno2czFjSVB1OXlTRnU4YUt5WVZId3pPalJFYTFiRi9TZ1ZnMXd0TXJ1?=
 =?utf-8?B?NzJ1S1BmR2JPOFNFei9XdU9tNWxBWHI0QVBjMG1BcldqV3dEUW1rUWgvdFBJ?=
 =?utf-8?B?YjZhNHA5OGFITm5kenQyNkpLRnlHSXVBV3kvQzNTVE1DaUhBLy9OdmlXSTYy?=
 =?utf-8?Q?USlDmsQ4cxoUcS6ERS?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e7e164e5-50b0-4468-8468-08df56e5493f
X-MS-Exchange-CrossTenant-AuthSource: IA3SPR01MB72172.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 17:44:48.7975
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9FlzpKE05RzfOlwvTClD1bWlGfDqZGJgzMwN8Y2Urq1uns+15ETWqt/zH/ZPU3feiF2+F6QuKsy7zFuAnpA/3Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB8776
X-Stat-Signature: dhcru7snq5rzfnqhprpuqu6m5ccja73t
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: A70AE20011
X-HE-Tag: 1796924696-457775
X-HE-Meta: U2FsdGVkX1/aHH885+c9PbM/55RvYOBloA/ifK9rYD3KD2qKytw+5GHg6hQyHGtWzKLl3mZwVcBDZoWawOGsfENai/TdJAvJ7gMXKlEV9hgbxfi/7hYv5O08HxI+XjXLsRVE1pMoT+5QzGlFzQ+KjYYu0iOiepEvWMt64QxgUl/AW8u0tVRhYELTYYSG2tBJbkm49ANiUnJwF2MTdtbig6ek/kC2KOlgx9m9WqScgcuw59z73LxnDrpkldnNCdfneengX3TVxpREwJf3DDVd+bi4u0XEMgLHj11b0edsJu3taCRSK7ih3YdpA43k82VJv17ZlZsn0B3HLKwcow10sd6cqcrOxtxgwRJVl9/xggogtmgwXQt8ffYmQkqwYKBBqaDfmrVCpWpZF6kIz9YOLJsx00V3bdgtyvPfhT2SP9A7tqBCzY1AyTOzjmN1i9nJ9bl8oBiaWcNsHJINjaO9QVMOmOsb3j0M97zlYLuUjspgHigWwMYnP/LkXD191E7Hr6t0IgMPursAdbF6ADBT71Pk7ucSj/tRsZT0sxE/vC4V0kvVbEx+Lo4fNEWLqJgL6fnZwl5dOIt2r/Q5HAScepAlPJJ5AZ3KCYubuSltGsl6fcIkLnNkXldSrM+VBesKpbgHhIzzw4y8tW3D1W+YcDlXwjhqjI4b+JqwAEmFMvGydZSNu4QCZzsOY1vgFlFrUPL18pFTD4z0VfkUtxK80nwOsgx7VF9fQ4BLZsN/ZwUGC6SG+Aan0R4KovJJ9tR3v6UXMOJEyjN5cq2wRpDzUZ+Ggu2GbjXtE+jRQvpVxb+4XzGDV7k4pOol6gq9wcasthQ8KAtvWcnDz3EgjGfdiflEi89goJVljHa+U5BBieKW1m56BAJw07x9j3TThTKLi5ObmbtU5Sp77vtx4cdDiS2KHT99qOROBhHdrWtCIIamTRURCphg6wEevXQt4FA2Kp3d+q87bsGt/E2H0aZ
 vh+1Y0yy
 rXLmD5XbGbzRHmsBcDjexCHCLVqqfuS5/diXsLZ2nuu36O21jKqk1Q10sfrg4lXhcNKwycX6BRzkT4E65PPzdl2QRUYcHpvDveNM9zFyiz+ykVbvCGcNl+85sQpCqtC6SKhlATZQp9MevE6HDj1ukJ4yeagTEkhrfAek+xYCRvbcMqkcj+ximyh/6wqVDPNNWuXOPVtiBHTOKAWLg/LTySfaUmQP4IJCByJ+iVBPR2hhS/akNasz6ya+6EhfptDHHIUywyF9g6u6FZwWcbq6pCeKuADKqiyd4i5C5VKFtuUcurjhK4hE+93iPO6k8uo4lOPukDGEzpgxt3q7V1olLfjiJQ+SO40dSg2kxxvy3XzamuCY6F0LSnGxC2nytDmi3uIuvA8R6ODjAIB+4P2Vi64JG1r6F3OiI1MVV3RFEldA+jutqXYedy5W1K8ROJf+gC2Vazs+Jec+w2slyqcLAs4HqANfyoLoY++kCfRyFvqV8cNBDoFZTYhnY43Vqc8A+ehIcJ+im7XjAU/sz6a6Wu7/akBmstFNxdMV6f2p3L4DEQt3nWSY1RoQLc+piGzPvK6myzD9f+kD1ExJwFZIm2UQOb72Uc/Zq7tVsuezZExNRtZCjF4oZmX7q126YuTMSf73rmBMwQqwT8ElYt6kv12RClwJ444Sv+HH3QHUS4/LTQat0VMqgjHoukao1GjbJukax4/MCpv9De6Dyy/0j8I6q9bMsWPh2GxYr5H0k+kezn9ASSFYuS+xUnRSRXUR1Qv3wjp6c+4/Ir4MGh4fSYJGFvzqBE2xz5DEf9dqaTyaTxI81sQUZcF3E9eNRgoL/yEmeiODrbmbb8Ejiep+YVkwcArO6GXN9+0i055ROX8YfEmAk/wLIvJff6g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>> In a confidential guest (SEV-SNP, TDX) the EFI stub builds the unaccepted
>> memory bitmap before the command line is parsed. memmap= and mem= edit
>> the E820 table only afterwards, so the two no longer match.
>>
>> accept_memory() accepts whole units (2 MiB on x86). On SEV-SNP this can
>> touch a memmap= hole, which is not mapped, and crashes the guest early
>> in boot. TDX accepts by physical address and does not fault.
>>
>> Making the bitmap follow these options is not feasible in the current
>> design, as a unit cannot be half accepted. So document that these
>> options can and will break things.
> I'd make the changelog more general and bring coco guest as an example.
Done in v4.
>   
>> Link: https://lore.kernel.org/all/96be8f5a-8f65-48ff-8263-1d5d5f706354@intel.com/
>> Suggested-by: Dave Hansen <dave.hansen@intel.com>
>> Suggested-by: Ard Biesheuvel <ardb@kernel.org>
>> Signed-off-by: Pankaj Gupta <pankaj.gupta@amd.com>
> Other than that:
>
> Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

Thanks!

Pankaj


