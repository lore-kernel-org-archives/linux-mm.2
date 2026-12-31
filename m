Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A9880606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 07:17:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=juwI0weS;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=KC9msD/o
Received: by kanga.kvack.org (Postfix)
	id A4C126B05B2; Thu, 31 Dec 2026 02:17:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9FBFA6B05B3; Thu, 31 Dec 2026 02:17:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 89D406B05B4; Thu, 31 Dec 2026 02:17:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 55A996B05B2
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 02:17:57 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 6E3C7A0BBA
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 07:17:54 +0000 (UTC)
X-FDA: 85603423668.13.9ECAEA9
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	by imf16.hostedemail.com (Postfix) with ESMTP id C4EAA180002
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 07:17:50 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=oracle.com header.s=corp-2026-11-19 header.b=juwI0weS;
	dkim=pass header.d=oracle.onmicrosoft.com header.s=selector2-oracle-onmicrosoft-com header.b="KC9msD/o";
	dmarc=pass (policy=reject) header.from=oracle.com;
	spf=pass (imf16.hostedemail.com: domain of partha.satapathy@oracle.com designates 205.220.165.32 as permitted sender) smtp.mailfrom=partha.satapathy@oracle.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798701471;
	b=Sw2KpNkrVDvodxZ7NLatOG5rSrUJCmC4swlPX1oR/vO/FAypA42ZbhHwng8t8M7Vsu9QfI
	CD+dwVyNwzq3NEoWbp4gIjU7p4oN+2nPOgifDj1/5gekIYE4yo8Q4esV0whJxDDGycruCv
	bpXzbQZEdU5ulycgDLeXdyLKrvFCpFk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798701471;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bip9oRGm8SH2QlNdkSwIrSAaCmB8UbHw8SgCutoe3rk=;
	b=zD/oCIR3vgfpQaSMKQ1x7QZCKiCXNoP5A1hZR1RNVvzJF/PQa7GMoUeZrCO6r3ovSG/Q1G
	76vGDlmty04az5sDPg+/YrG4mULURxNt1XskhOSETzEh7bBxOqWmPxTkXEMk2LaLwGxIlv
	VJFZrs9Ekh4HVP+7FRioPZkb+2Jmi3A=
ARC-Authentication-Results: i=2;
	imf16.hostedemail.com;
	dkim=pass header.d=oracle.com header.s=corp-2026-11-19 header.b=juwI0weS;
	dkim=pass header.d=oracle.onmicrosoft.com header.s=selector2-oracle-onmicrosoft-com header.b="KC9msD/o";
	dmarc=pass (policy=reject) header.from=oracle.com;
	spf=pass (imf16.hostedemail.com: domain of partha.satapathy@oracle.com designates 205.220.165.32 as permitted sender) smtp.mailfrom=partha.satapathy@oracle.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV4a0aq2305393;
	Thu, 31 Dec 2026 07:17:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=bip9oRGm8SH2QlNdkSwIrSAaCmB8UbHw8SgCutoe3rk=; b=
	juwI0weS/slMNjdMardFAaeUWnZ0cihhe7y5/QrD1ATb4xJws4PhrBT81UThNG9x
	6xYSHObETq0D0EYlD2cgi1pk7Cn8+pd3BJ1otImPKMjN9m4jAAPUTOjn8orQQU9g
	QX1UK7Gk7FOtOveAI8HYUMnHs5X0ZBICopAVZFGpWmt3ssi+gIBRHvuJDJozVSr/
	eX+gIZZNFUYI+WFtjktYxp7eDiuxqRWdUlf6o+qPG7f3u0qnkLRGrCk6j6tJ7wWK
	iB8P+N0CFBWMsR+y+b3Wi2LIVVE23eWUuYE+rEzz6iIyjlRk8dlo8SN3aijK8gF+
	TvqIIjONEdVUL+j/V6ww1g==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jt5f7c9kk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Thu, 31 Dec 2026 07:17:40 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV5xBTF1278173;
	Thu, 31 Dec 2026 07:17:39 GMT
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11010041.outbound.protection.outlook.com [52.101.85.41])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jwf7gkub6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Thu, 31 Dec 2026 07:17:39 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JL5TF+quNYBBX0OFjG+A2iplmiI8Zno/9qnGlud0iqKzqCivfLX4CGwNGtlxuNovb5Y75rvjqZoWkhTeGrw9CoAKYdULr9ramUYs9NMhynxAlMRUvm6rT+YkXJCpeUpZLOL5gbuCzeH/93DiUN/cg0Rle2oVP1qZSfuHRaEI4FzE6FehmK0CcAtvcJ1Eiw0ykoabsC/oUBzgkn74EBhkUVM/F9V5UedLQbkoNj770KTwIiKxfc6+4z4qCPd8Hk2FD6OG9ZXs8y34ZuYAZi9/rBk5VGgNZev9OoMFKFvo1GayYamv32yV7af41S9QTUriyPddor3l8CjVkMJZd1rAbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bip9oRGm8SH2QlNdkSwIrSAaCmB8UbHw8SgCutoe3rk=;
 b=OPErv2tYBUUxUtThRnd/UxO7iPiBXau3aQ5HrC7vv0OH6GYvD1bP0MAgZ2RiUwLUUudKewwLKitUKQBp6IPRD/VWej+Y+ZmWtuQbaTmn960GMXmOH0lKfaxKxpIGVJfsnSyn8C2tGOUu7tHPaKAPdBkoGtj1HWpsYlvVa1s6UmURovKKDxVqMaPdIlnPM4T2xeMTg+44s95B+318EdKFpusph7+mv50NatArcfvG3/s59s6dBu7WcHrtMbBXAoESl7OXZKvaPEoxV0cKGQ6WWCP+3ClLDkDvCdb+yP40WZANRo2CMnldz1FLDgZdmxBKcKpmum7rRBqCWMK2q8Idrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bip9oRGm8SH2QlNdkSwIrSAaCmB8UbHw8SgCutoe3rk=;
 b=KC9msD/ojrw7qjCk3gxm50U/46yMOWj5Q+AMXJbBxNmu8TLlXfiXo1WlUzqvYZ5ATRoUErhFSgPbKyzaLP/fEQchF5YaoOoxv7CzN/5uMl59yEZGlBa8JcGFoXiOx27Z7YE76zMAA+a+Z9W9PjsYKr+9h7L8iZzFpyn5d/YcP2M=
Received: from DS7PR10MB4990.namprd10.prod.outlook.com (2603:10b6:5:3a5::8) by
 BY5PR10MB4372.namprd10.prod.outlook.com (2603:10b6:a03:207::8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9; Thu, 31 Dec 2026 07:17:34 +0000
Received: from DS7PR10MB4990.namprd10.prod.outlook.com
 ([fe80::48cd:32fd:985e:239e]) by DS7PR10MB4990.namprd10.prod.outlook.com
 ([fe80::48cd:32fd:985e:239e%2]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 07:17:34 +0000
Message-ID: <12830222-b966-45d9-a947-a2e1d22447bf@oracle.com>
Date: Thu, 31 Dec 2026 12:47:24 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [External] : Re: [PATCH 0/4] ACPI: prevent memory onlining during
 dock undock
To: "David Hildenbrand (Arm)" <david@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Shuah Khan <shuah@kernel.org>
Cc: Len Brown <lenb@kernel.org>, Oscar Salvador <osalvador@suse.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        Lorenzo Stoakes <ljs@kernel.org>,
        "Liam R . Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@suse.cz>, Mike Rapoport <rppt@kernel.org>,
        Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
        "linux-acpi@vger.kernel.org" <linux-acpi@vger.kernel.org>,
        "linux-mm@kvack.org" <linux-mm@kvack.org>,
        "linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20261229063605.3697802-1-partha.satapathy@oracle.com>
 <8efaa3e2-e73a-44a9-a27f-d08128aba088@kernel.org>
 <DS7PR10MB49900CDE3540B09EF55FDE9BE020A@DS7PR10MB4990.namprd10.prod.outlook.com>
 <e72d26ce-db55-42ba-876a-b69832661485@kernel.org>
Content-Language: en-US
From: Partha Satapathy <partha.satapathy@oracle.com>
Organization: Oracle Corporation
In-Reply-To: <e72d26ce-db55-42ba-876a-b69832661485@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PNYP287CA0012.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:23d::17) To DS7PR10MB4990.namprd10.prod.outlook.com
 (2603:10b6:5:3a5::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR10MB4990:EE_|BY5PR10MB4372:EE_
X-MS-Office365-Filtering-Correlation-Id: 30f865f5-24dc-43e5-5d2a-08df670e23e9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|261223233116899003|18002099003|22082099003|10067099003|261021121427099003|261026140227099003|261022075727099003|261022105027099003|261026121527099003|261028144727099003|261102123227099003|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	pxGLib8HlANV5Z42nKV1vrcjH/0Vsp66qEBUMDL0NUXDIrn75djSr8c+K6/F2Orbk0/nUV6fzvqu3W3iL0/gxCxX9H5ic9Q3ahU+I+KU9TCuGWSM29+3QtjDukFShvZU61NzP78PwMNAqfBnLizRirIML/ODmVmb35EA7qambeetF4Yk+9yieVhwEfpIpyLgWJgTbwnVGJ7q/zVaJNOpLeCnCMXFex4sykpvX7KFcXC/S6flCrsA9fO/NhNzj6v84PJExH6m3Dijws787nwK1ZUO4Xa39JSOprgp3S1Ol6ZLUPj9tYNSQoj80+rs5ABSU9qVJ+UT3LAAmqgD8zRxVQpu9McWiZ8JGlyc3goWlZZUYML82UMZJ3dm6CAr9tjFmSRjegyPV1d6ulJ4Hj8llhLg22GfCXfTxaAMsEsy8b2Qi7X1i/GwFhCzNnQ9ID5NBPe82ylcshD0jPmic/bLBDQH0sG9M8eDWzTLeqahkAMaVBFsk7QWX90gLVLSJB2Mme/9QRpVNWIXBkLJ/lxbyhYMRjAuWre0VNmOhmi+MesD5d2C6wSPc/pVsPA1TEfgZhR6i7ai+0MbsGDgQz4g+Gt+tE1EbmwQAyrXmQO30Dq26EffqCAfUvEDrnTljM2UccQFYLjrw8v7iwkxyiLek/g/zkivReRpzsPtxbqi/n4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR10MB4990.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261021121427099003)(261026140227099003)(261022075727099003)(261022105027099003)(261026121527099003)(261028144727099003)(261102123227099003)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RERjWXZnYUpHR29MWi9aQkpUT00xZ1RpSmZpMjBFdmtocjBGcHVPWTIybCtB?=
 =?utf-8?B?N1lFZTFHSnhEcGtmMDJvbmRpaE4wNENlUDhFdzdVaHlKTzRBbzM5UDJUbktx?=
 =?utf-8?B?NUxrdm9Jd0NEQTU0YXlWK2g3ZnRuOGNCaC92Q05vaVdKdTFDTXNsOWtObTFa?=
 =?utf-8?B?TnJkVFJMVksvaCtyMFIwZ2VPYzcyZ0hwUHVoeU9nNjQzY1NqamhnY0xEZ0lh?=
 =?utf-8?B?d0xlMW9GWGdCK3ppVkVIalZNY1VNTkZGa0t3Yjc2cFg1UFFwMEFralBiN3dD?=
 =?utf-8?B?NkxsK2xBd2lRaHZ5WExYZUsrNjRYYTRad2FnZ0dRMVhud2dEaFgwWDhQZkND?=
 =?utf-8?B?b0lZTmNiMXRJQjhtOHlFRXkvUkxxdFRYSklscnhEWjdCN2o4SzZaSEM2clVh?=
 =?utf-8?B?ZTlGenZhQ05FWmdOVlA3bkhBZkxlZHNYUTRtajQ2SDBLRXZvcmpUUVlZVmp4?=
 =?utf-8?B?M3NTN0dvVEJWWFczYTUzdTllLzRlWDVwby8rdjZPdnpUNWZtYXVBY28zMHAw?=
 =?utf-8?B?MnN0NFRKYkJ2ZkV4Vmo2U0lHb2pmSTIxMjVEUkdBSzRQYnNoOUM2R0QvMEs1?=
 =?utf-8?B?ekhBWllBMGd4WWowMmoxZWdFNnY5N1grWGFlQUNmWEhISzgxM2hPUDNYQ2Rp?=
 =?utf-8?B?bmxCcG9xd0FGSlJKZWhSNFB4dFJuZ0ZpYXV6d0VzcDFaQnd6RCtwd3lrY2Jk?=
 =?utf-8?B?UGdVVGVsWnN1WEp1SnJ6a0prejVkUzFxYVU0Y0dEamtDSFRtZE1DaFhxYWZB?=
 =?utf-8?B?T3g3eFFwcHlpeW16Q3RGQ2ZwaWdINmlNSHc3TkthR0x3U3RkTUdxNTZFaXV3?=
 =?utf-8?B?RUlZMis1L2JFZFNZUUtrK2dzeDg5LzZoK2F5L1JSYzNsQXVxMWEwendJa1U3?=
 =?utf-8?B?Wm4zOHpnMVc1VVl5aDRrOFFPMTVQZm9kV1dna1M0ckFtMjl5aitKQTZOZ3lp?=
 =?utf-8?B?V3VQYkZhemh5dkt1dGZacy9Ibi8wcVpNNEdWbFNzUXZMeGlCNFJtOU4zOE0x?=
 =?utf-8?B?N3M5WGVmdGoxSng5aE8xTVE3cWVTZjJJSnlPQ2tRdksxQ0tsd2ZzSmFRcmJG?=
 =?utf-8?B?T24rNkpxRnVTQ2dnSEtyMFNFY3pqOG9qWGIrbm8xckJMZzl3ZmJBa2w1cnp4?=
 =?utf-8?B?RkM0RUNuVDNGYU9WRmdWVVJLaWt6bnRoREZFaG14amlRVTVRVVdnUXdCZUNt?=
 =?utf-8?B?cXg5VlhOdHo5azIvWjlUMzhscHF4ekZtVXJLTzlpVjNvbnlRYUp3RS9PalI5?=
 =?utf-8?B?dktUUE5IR0NOYXhZU3hYaFl2dlllb0dNUy9JR2hJdFluMEZMQ2VOejRXVW1x?=
 =?utf-8?B?c0d0dWtNZ1kveGVZN253YlVIcVhpaUFNY25uWDdBQlBocGlPTUFES25WL1RT?=
 =?utf-8?B?VUxqRUIvUG5CSTZ2SUh1WHF5WE9ISFE5a1E0N2RuNXlPRXhHcG1hbEhWeHF5?=
 =?utf-8?B?U09FQlczQUdIeitNR3JaOVZhbHpGdFl6R0lUbnQyMCtrL0kxYi9vOWhBWXBG?=
 =?utf-8?B?UlNqUmNzZnhnUHhKS1dHVmVPV2prWnBwWEJHRzdaOHgxWC81VjdYcE5mUVhJ?=
 =?utf-8?B?Tmk3YXB2NHdBZVRaRjN1dmMzSFNtS0xPK1pGMHREYW5qODhmZitCT3ZLWk5l?=
 =?utf-8?B?R1pSYlVzTUZKTFJqY0p4Q1FIOER2UzVtY0VsRWQ5NHp1c2JNL0JRZTk0SWps?=
 =?utf-8?B?b1BnOG8yYnJFWUwwdXF4dGZxemdCbmk2bXFCS21kc2ZnVWlmL2pkNnhQOHdK?=
 =?utf-8?B?bEV4S3lwb1UvWDU2ZmhUTEZ4RFlzeXExZ2tvbEFUY0p3U2VQN3hOZkpzcDUy?=
 =?utf-8?B?VGtUM2g0MDV4VkNuMjNHUklURXNZdU12RUFJU3dWTEg2dE5KTjhxaXp3WUZz?=
 =?utf-8?B?MlA0cjQ0VmV6dzl5TEZoWVBoclBOdnlIYkNCUThvdEtQMU1wM0VHRzhxSk53?=
 =?utf-8?B?eDI1Nk9SMmduM2F4RS95UWI4akljWXpLeUh6aFdTWXNrRXVvYWI4bmYyL0dL?=
 =?utf-8?B?dzBDNHZYd3RBVmtxMnJ1bUpINzVMd1VSa1daTktTb2NFRWQ1Rk1LT1U5NTRH?=
 =?utf-8?B?U1NKcldYWHRjbFo3WmkrcUcxQy90VlZtd3dFVmRSNmpiVkpsd0JoU3JkSUR2?=
 =?utf-8?B?bDFHaTBTSm8vbUhTVFJ6dmxFWWJKZndlZnZEQ0V0Mi9wSWplVUNnZnhOc2xH?=
 =?utf-8?B?SVZTeHRwRXVmbDk4Rm15Z0dERWMzOStDc2E1bGVlTkcxZ1ZkblFkUTBFZEc4?=
 =?utf-8?B?MWdpU1dHRXdRQVZKa05OVFJCQ3YrZlhOeXFuZlR3VG5zbG1DWXpMN3B6SHZH?=
 =?utf-8?B?R2Zla3lpV0FWSWdYK3pOK0owdkh2b1hMVWhUZ01tSGJySFk0YjUwQk1DVFRl?=
 =?utf-8?Q?40Eof0sE3OYlfBYk=3D?=
X-Exchange-RoutingPolicyChecked:
	iNceyB5FtMNmCAcXdLPaPLPARy2zPnjQZ5M30nnPJBFHy+e617TmoJ/xKtLSk536r5ksk4tHjpQDyBBrmbNaQJjMy5TN9nMrdu7hjP2wjU/3TUQ8iYnSu2swProX/SJoZ9x9dPLUoKDe37rPTpvalKBV45ARoJg6P+MsP+OTo8y+iNUL5J5zSsivpxD/loUAnKoyexjSTjrBfOhFl9y0wwCt09ZhkNcFDpvmt77N1t+lA2gibhyPDO3iPGBFDrbYzrTDKy2NeM2LcZXPg+2JZp/z8+MUMJgvqVSdK7DLyUi2LitwubarP4PR5yPMSxnjgKJPnIJjXGyXJNfb2lG0ZQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	Na2vHLCER0UrFv5B2oZTbgQfy+jql5cKexzgsJr6lefeSZr/f+8gdbW5Nn87PLD2wL5bu1Y6zXVh9BQxGjNMPyVAZXPMflcIbW7IJ3rYXdfxvB8nonT4+W7a43Hf9zxpKiAMECsP0FJlVVwHpChptQCbsuQor4oyU6pXdg+C6F10NgakT79RWFVFA6jp6uctsLHmXSe/XzOogUNlr+6vwl3/T3zUK+Tx0103cfcnsF5TcK6w6qa1kWJjRB9p1jWn4Y39p21NmJb1bVL7i8ZodXBtBZ26YNPl36pAmzz8t672vM8deFBqu4NrvX2idKdZ1NbRQqjnsZiBAaC7HsqQf//vHp6w0Y3CX7WunOjvSIM/2GtEVpL6ggeQiwr1sjp/H6/In/9qoJboln6Ou6li/3kKjVM36R5ORwKKxLlf0GhmFnMzR1DhMX4cUhDXzFxPgVqYJiql+QorqP5doSPujbjoH0Nmfqr9cTg/Eh1cnleXshbXL5XC3znrZGpYze7CGmilHkSdzSwItEllecJcTqCviK83p2ua+ppfZBhKmBpsKO+NPf96+hxULc06kJs59ZXaZRhomGTUeSWESA6ofmtn59ZCYEdfS72AF8qaDaU=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 30f865f5-24dc-43e5-5d2a-08df670e23e9
X-MS-Exchange-CrossTenant-AuthSource: DS7PR10MB4990.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:17:34.2808
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ix6p5yCaAgzVHaCg/z3IeTvev+3kLVvJ/WpeyC+zUKpNQH7uaVr808rkIi76ijkZ0ipM0wdg5n1IP/TZw5yQpYjUvnn1E/pxFF4M8oyPDMc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR10MB4372
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 lowpriorityscore=0 mlxlogscore=726 spamscore=0 bulkscore=0 mlxscore=0
 phishscore=0 adultscore=0 malwarescore=0 suspectscore=0 classifier=spam
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310028
X-Proofpoint-ORIG-GUID: nhGOtyCwdrToiIzk93MV-23-oojdOSXK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAyOCBTYWx0ZWRfXwbMRlHSSdDS+
 vVe0bEO9TOTWEdowOdQm+5r754rbbqrwfNkHY3JOqyjyAWBeMrnNx8XdzsU+9BFOKeDwauVPb8a
 3JN72Y4z5F5/Pge0rvg4p8OX6ehmucr42mgILWshUvALU5yU1l7JpRApzVPgjhgEMy+HAw7uSSe
 peU19/K3VwPSsXNNntMtBaumZjgbrgeF9I/KpajRwSB5rDXdp2hF8wLHzeVZHXbG/g65Ee5Emgk
 KOBiFzFgDhqCJNgwkpUR40Rz+a8ui2sxAyo0tIQBGSeOiUeiGVMGiqmFakUgWYQ0ddRu2ssbuGg
 NovkOETKSHV/+T8rHJYCnDtPTznvbn16g84AvTHkCYPiZtnt+gGBCZ2sPOsyOplVjCdiFTh4hLp
 jtZOPN2UbMdK2fT5Xu+NcxCFh6xxweuVfyJdaUtomcAnMX0DV3LGdoeScwiEt9knJhec0aEgZNs
 jd0OmlLo07S4TqHaM86b5HEhL2TO+wMHwEDTWwh0=
X-Proofpoint-GUID: nhGOtyCwdrToiIzk93MV-23-oojdOSXK
X-Authority-Analysis: v=2.4 cv=MKH1C8Zl c=1 sm=1 tr=0 ts=6b360194 b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117 a=zPCbziy225d3KhSqZt3L1A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=EIcjfB9IiI4px24ztqRk:22 a=Nl6KYLssKaoDKH2gxMAA:9
 a=QEXdDO2ut3YA:10 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf
 awl=host:12035
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAyOCBTYWx0ZWRfX28xP/398cmDo
 BilcfS/6X0DLNMLQPLJLHHSeW7NvP/aIt5m/cZGcYGJcAr1b/8rzH5JGj4FgCYzYSl89oyar0Qc
 8OGs7Kt9I1BS9r2f89IzyRfQrG/Jl6NOI9v+u2Tmc7EaABLkA/ry
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: C4EAA180002
X-Stat-Signature: fnmee1o9f1pnoo8tz6yyj83s46pqukkw
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798701470-485625
X-HE-Meta: U2FsdGVkX1/OlfWhh11EK9FPIfHBZvan+xLQ3vA28TzcNqXJmr/6+1tbUZJHgQx2fgls3r6lnsDGmFxkQgPgNdQnchYoBhKAdO5zZ6dQ70I2CkfbeqnmoLdtJy3XgtBYBDazRb3AxGBj57cWjXAHvrPTRP5fJwQqRUBh484bLTrua8aByuGUVtqjioviUSOyeVJCRVIIfHDiwxai1jlUJiupEKtjyHpfydObka93Z4iPFws6qt3Qs0X9Gmak/1ZPvpScaIdz/jKa/Jq5qnIpWZIxFoFLeADdJWKNxLr9kd+CKGW0hx4W60k53R0V4Uh7W1nkPUaQAWJ/Fn/9ZKdxvcpqZzvKpnrSzPn2zB22oKOvv0uTyCJfziLK3KNQLDPsOIEdhApyPRlG76Grc5hD5LoSwRN9yHWX/2+SAdPmBR0uDXe2zmH+QmcOXvoTkxt/VpLcKOkYM1AXCvo8U3Ej0bQ7vjWlYErsToaElN5jX9BnPBm6IiONNeFew6+2S6KUdb0mnTMQNL0jRjRUrQqo9S6fY9shMDk/oGZV0tUeciPnOuk07qKfbG4khMK/k0kW/hVO2mEKWdoTVhy4eD63jZxk99a2z3YuQfseWDHPHRThERQo5AZEbj25NCJkh8CfvR8/XjDQ46PP09Q2J3ZzAeq+zLS3//QFjuFlBGy3jYokwLd3XuIyLBi1azfhHbQPJ0cj3X5ibmD0ZEIZLPuFK+q1CUrCvPwk2/9JLQwswRmNSW4nC3h2WYXA73yLpHUYns+7qvlTMGmspqGhqy4XlY4L485i4GVt0JF9BdWBmEC3b0nD/E5OXJUazf4YUg29u/vW1rGACUvotYCzY7BLSHjUUhusgajEOQyAunV0F548eGyGsrgK2Jm5glkEupL4av1HtiMYsRHh2N02ChrbmLDJCPGM3lzAasjWJPXqt517kPT67FN1nYP9hJWAL1ipqJ4IUtw6A4GIBNKEFOu
 TINoxdym
 S6DamerI+nnhBNUbWbqkv0LAZ3JdXTYX3idsy+AflhAH8uosyyRpQKNWi+6EW5Ssqh2xTW8q5igqzF4MhnICq+1ibweNDkPhgweANmx3V0vHQVVMzoL6dukr06BW9L6poFKy7vf+0YRL2OUpTorDnGPcXA8amLECCo2w1y6ThNooHaB/niFH8HUCrV3u6e1hzJHbNUcc26gHjAZoBeAopALM0vN0gqCLMnS7o89GyafZAKJBcYZAtAz6udlmbjdhZcizxIFJY2+1CGzxa+rN2BHMQsZ21N1pgavN/9hBKeH2TN6mFIzMSu66QisMd7wgEowpxU6keXJc3W03MvvwZkgr8urpEbgK6X4ujegHQ3NNqYet0Yc1BnItTSIA1WdYye2Q2OZkEf21paPKE3E1mp1leDc10i3YaL7PvKSEVS6lDwm1TjesLFN22uxaflFbfCNOEi7OVAlFPYfAK26t4pA5wgg9O3yhSHwTLg9pbQ4jcctd2Qmces7sNnrDKeSpUgVIdJ+el6QjfVgLL0pbYpIF0bDGawHb0bOcZgUYDaLv+YCJ3DnXIpZxRbcPKr6PLVdo89rhhFgseObYPUHaPbjgNpd46h18XPUuwtwL3U6Y3NTLxypHAOv+B+4x8zaQY9Yu4Idk9SzgC2oKDeI02/MT69eTKnCtg6b3v61X9q95xmSIeo8Ni1yAFZQtrpW43ACr28z90keUOvcnZC5rgylR9z7q0RQOYrZrrbS/+lCCtxua/8t3sJWT+eFtp979IsN2dP58btUvLwtzdWlRAX7oz9eEQQyjgLiprPRXI4A3K+Rak8jEQcpGV009jCEtNsRUOA49MzhxHAnc3PvQhiVFrui3ebM+g3qswoGvLSFuAUd5PcdHBkIrPzxhbe/cl+WJGO8zZPiFwPb4B7cR/zKdWvY/l971fIxqu73WfabeVXcZ2tUt6VmSS9g8pYegalNcpb8VnEjqhsYoNHNwqd7/f/A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 31-12-2026 01:29, David Hildenbrand (Arm) wrote:
> On 12/30/26 12:38, Partha Satapathy wrote:
>> Oracle Confidential
>>
>>
>> Hi David,
> 
> Hi,
> 
>>
>> Thanks for the question.
>>
>> This was reproduced with a synthetic QEMU/ACPI test fixture. I do not
>> currently have evidence of shipping hardware that implements a notebook
>> dock containing a DIMM, or otherwise makes an ACPI memory-hotplug device
>> a dock-dependent device.
> 
> Having a DIMM be part of a dock would be horribly broken hardware we wouldn't be
> willing to entertain.
> 
> If there is no sane use case, not even real hardware, why should this deserve
> any reviewer+maintainer time?
> 

Hi David,
I do not have a known sane hardware use case or evidence of real
hardware using this topology.

I agree that the synthetic QEMU fixture alone does not justify reviewer
or maintainer time. Please consider this series withdrawn; I will not
repost it unless I can establish a supported real-world use case.

Thanks for the feedback.

Thanks,
Partha


