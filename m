Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DD055606A687
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 18:41:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GB3PcYsX
Received: by kanga.kvack.org (Postfix)
	id 0CC1A6B05B2; Thu,  3 Dec 2026 13:41:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 056676B05B3; Thu,  3 Dec 2026 13:41:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E11B26B05B5; Thu,  3 Dec 2026 13:41:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A4F256B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:41:13 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 2D7D3A0884
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:41:13 +0000 (UTC)
X-FDA: 85503539226.06.6E8332E
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012024.outbound.protection.outlook.com [40.93.195.24])
	by imf09.hostedemail.com (Postfix) with ESMTP id 3003B14000B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:41:10 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=GB3PcYsX;
	spf=pass (imf09.hostedemail.com: domain of ziy@nvidia.com designates 40.93.195.24 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796323270;
	b=LJcJR0Bml8uJNl3fGrqTn8HbW+xhEn6sYjPt+jg382GPfat+jdPtINO11NufjJRwf4fcf4
	e7az9elBRj8M+x1Q7BYuWRmSXukrJXuccdb4aR2wfOyU3V9g8g0DL4s+O7taYGKINRNJWm
	R7rzjA8gtR/TMqlvNoXkListF5ACLwQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796323270;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Fdt3K3FSGI6tQ5CG4PswvcBpW7KJq4+OZgKhModgC3w=;
	b=rBgjBkX61tIPXZhEnIQhCtwBPg2MDxg18XTrO9LPA7st1PJ4GuCi5loc2qULf37Hz6yNfC
	mL+/O9i7O9qcYUnEkVA3wThYZv9heDoHxWH60zQfp43ItoTerd74NevobnYrMWv4vYxxD4
	e/U14HLjUXgZd0pTpqn1eMBdDU36ieo=
ARC-Authentication-Results: i=2;
	imf09.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=GB3PcYsX;
	spf=pass (imf09.hostedemail.com: domain of ziy@nvidia.com designates 40.93.195.24 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mEEc8QnjAQtl2whAeDDWyb5wrDoOQtPBmkeTSdTyno0rOD7QjdlOPQmRS/5nipHko0b/MooGG3WkUk4QK9ZpbrJidBL5BSygXSUFuCudJmEs/KwfL6UUJvrcmqTZCLaysYac1GdyLOaHIlfv389vQTJH3qcAvYkHup5RvRXkuhunrT51fcnY3A8tKOUtujodMB5LEHvoVKVj1w1U3CbqJbe2k38X0gz39a9qJ7W/Jd8cZTQOHhA/Yd69SAZ0/qJeqDxoVR3PxJXF/ulonXVEq9yJlhjqOjjVVklaf9OJnjl8hkA/jCPWAghGSd1z2f+i+8H30wtIzEjn4aHailkVbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Fdt3K3FSGI6tQ5CG4PswvcBpW7KJq4+OZgKhModgC3w=;
 b=Gbc07ojbl8XJ3zxKM5VmyDRmOvkuTd7k/c99yQukPtB/glfFIDYVaTqvqVOucU/dudanO3et3Mv5gBjavybvZ65dc18HHpNQb2FeOxldh8GD3F5qKbLDOAozK3GxDIAXAos4nGl9WAAkLoJCqtzqPY2rjh0oBipacCd+1f3Ys37QhEiA3aKw7gzhtSHwu9cPOG0L+m4F/XMtfhiMRJXr95FgjmjY5dCY9a5kxp47H+wf/JzGoDQqzq+m0Nw9QN5+wI/VpNpo9U0mZrACVt1fpTKwfgm6hRDIKrG1/ikh1JFV4dTTYpwr7Tj+/f+uhEQ2fo5gt+v8f1eEgRdUOm3/Ew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Fdt3K3FSGI6tQ5CG4PswvcBpW7KJq4+OZgKhModgC3w=;
 b=GB3PcYsXkpiKrFypS3r0Rur4F7OJBTDFCnhdRBm0FjkZQsoTjwWhxoV0Hfnlug9InYcFDl6X/OGSBaWLevl4UaxBwDKMGLbC5RxW2i3jcs2/D2mbfstg7Q425uHAVHcONC6VGT4ZwLZuoUj9rDq4qPKhiKRGpTKcqeMrEaoL8n8giTf9izhS7Udl2JqTbYXIBUfJeW+vzKruPaWBmTzl2EhC5tl4XKraIYSr2zGnh5y/eqkw4wjtPgZ3zJrAX/yHTk4Eo9Tnfb17ZmL2bqtIGArKrU0J4NLsswvV7EW1tWE0sNCah0pRpQfLM6esmu76Shv65j7GyiAJKuo8B7IoBA==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by PH7PR12MB6955.namprd12.prod.outlook.com (2603:10b6:510:1b8::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 18:41:03 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 18:41:02 +0000
From: Zi Yan <ziy@nvidia.com>
To: Andreas Hindborg <a.hindborg@kernel.org>,
 Matthew Wilcox <willy@infradead.org>, David Hildenbrand <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Uladzislau Rezki <urezki@gmail.com>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>, Mike Rapoport <rppt@kernel.org>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>,
 Danilo Krummrich <dakr@kernel.org>, Miguel Ojeda <ojeda@kernel.org>,
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 =?utf-8?b?QXJ2ZSBIasO4bm5ldsOlZw==?= <arve@android.com>,
 Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>,
 Carlos Llamas <cmllamas@google.com>, Igor B <igor.b@beldev.am>,
 Vitaly Wool <vitaly.wool@konsulko.se>, linux-mm@kvack.org,
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v22 0/6] rust: page: add page kinds
Date: Thu, 03 Dec 2026 13:40:59 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <879166BB-179A-412E-99C9-A3570DFA6890@nvidia.com>
In-Reply-To: <87h5gxs2yh.fsf@t14s.mail-host-address-is-not-set>
References: <20261118-page-ownable-v22-0-d63ff73f4075@kernel.org>
 <37B6D4A8-288E-40E8-9214-EDABBFE49C39@nvidia.com>
 <871p8iue5y.fsf@t14s.mail-host-address-is-not-set>
 <3C3421E5-5B7D-42B8-ABD2-185375693D7A@nvidia.com>
 <87se0vu2ul.fsf@t14s.mail-host-address-is-not-set>
 <C1137621-6CF4-4C52-A40A-C2875D37EC6F@nvidia.com>
 <874id3vqd4.fsf@t14s.mail-host-address-is-not-set>
 <513DF0BA-DC37-4A90-ADD7-9FCCCFC00623@nvidia.com>
 <87h5gxs2yh.fsf@t14s.mail-host-address-is-not-set>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: MN2PR14CA0009.namprd14.prod.outlook.com
 (2603:10b6:208:23e::14) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|PH7PR12MB6955:EE_
X-MS-Office365-Filtering-Correlation-Id: c763e4bf-e101-40a2-940e-08df516cfaf9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|22082099003|18002099003|261026130827099003|10067099003|56012099006|261028144727099003|261022113327099003|261102123227099003|261022075727099003|261022105027099003|261022115727099003|261021135927099003|261021123027099003|261021121427099003|261026140227099003|261021130227099003|261026121527099003|11063799006|5023799004|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	uSVwMMfQWAlinnEJFfJqnbNh5TrWBHa1NDumK2Au4z54iviGqmnAk2LX2K1ONfMHhIZfjfE4+IvjKRk8GKTdtS5PF5u0F9OemkP3JmQxnwUVvvVlNc7FmhV/Pho9/0rzggg0OWmpoNv4WPQfgcRafj7JAirtqg5EdGqPPOb36XOOUPfW/IxihO0IcyBRzfUmLvAu5FgZQjuQ20ueRmxpzGgWjt2TNl60MX6JN9OrFwxy8IrLn8T6Bp1OXAxAyx/nAkKWoSnKMgcU0g4/Uzf70Xf0qZpIfoEUeb5Ij2UJLgt+cOyHivAWKkwEjpKJCBYrYyIUUq5SLxnobLroz72tlRH0eE+mQcS3J7/enLRLfGJ6BKwG7zxXmpC51aSW0vIY5QLpPtZltXS7LgvEl5iv+ilFNB1wbFN3JXaWNwxVIJdrNcjcFOZhpOWZpq56r/fY3K/TgjfDUUplkwbMUDvsAp/uVWr3CdmUzURQHATvApGED5GJz1fOYGGmXsg3UvTrjnPYt+2evWppyX0Cn9o060V0KK15i9os50L946txvy2mY4SDYVzg+7b8PmWEg5JcN5M0tTfLUiKLJZ0OonCSTRFbwmZRPIGg5PhZm4+gDa2CPDPQDxMdd+Hn+v+ai7qTe5Jt1+hjGbhoH7t6FF3GXCV8grgienoLGN3iSD4/mmY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(22082099003)(18002099003)(261026130827099003)(10067099003)(56012099006)(261028144727099003)(261022113327099003)(261102123227099003)(261022075727099003)(261022105027099003)(261022115727099003)(261021135927099003)(261021123027099003)(261021121427099003)(261026140227099003)(261021130227099003)(261026121527099003)(11063799006)(5023799004)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WHFsbGhHMVl1Q2s3NzF2Z0hCNmdCbjlOR29NRnpQNlArd1hGUGlNUmhSdzVN?=
 =?utf-8?B?TTlyOXZ3Y1ZET1NrMnJPOEgvdkJMTDh5TTg1YythaVZIMTI2RE9nKzFjTTNu?=
 =?utf-8?B?eWRKaW9FNHdxWUFDYlZZN1RtZXVleVJVcEhtVlR3RnUwT2lnank3RU9id1hl?=
 =?utf-8?B?RGl0SkhIUWsvWG5SdEdQcXkxOUhiaEQ0SjVnVmJrS2UxK3AxZGVjVzVBay8z?=
 =?utf-8?B?MUJzVXBMY2EzQitXQzFyZzFpM2RuTDNvRXhoTExBcEtSeStibEhrNm01UlI0?=
 =?utf-8?B?TnRiS1V5NTA1OXlLTzB6UENUSXJ0YTg3MUVuT3VDamlXaklkYmkyRmFJZklz?=
 =?utf-8?B?ZjJkbk9yOEtxNWxOY0hnQjFvU0FXWWxWOE9YV3ZVMGF0QUZqOEl0S0xTQ1dX?=
 =?utf-8?B?bmFUM0MrMWZiVHRBaXhkZEVjS09NTHVRazZlYUQvaFIxbFhVZXhPRk5YaCtB?=
 =?utf-8?B?ZHEweW1uZkFmditRWXZiWDhsMHI1N1hlQi9IcGxNL2xDUFp3dnA0OGp6NWFU?=
 =?utf-8?B?VHhhejB6RHVHVEJUa00wak5CQ1JqZXNobTAxOGM4MGFpM0pOYzJFWThnc1NG?=
 =?utf-8?B?dkZNSEJsRnNYK2ZRaUJPYmZpL2YyOHlKRlVLWXpDY3Q2VFBJbmdDVHl3a2Qy?=
 =?utf-8?B?WEVzakRrWTN0YjdnUmdTMTU3RmY2Tk1lL0V3OGpLcjlUVTEvVWlzM0hTdGcr?=
 =?utf-8?B?OERlbjBINWRHNHlxd2NNUHN0ZEZ4emN3N0dxZjJGVFVhTHpmWFNkbFJDc3dS?=
 =?utf-8?B?cXpjLy8xcDE0RVVSV0lBVitXQmlWVVZkTUcwZkVWZFJlcm1pTlpUMHNMZXQx?=
 =?utf-8?B?bGJPdGJZYVlhMFd5amhETjdBSWl6V0c1cFB6bVhJcTMyRGJBUGZER1oya1l0?=
 =?utf-8?B?V0tha0p3eStxQ1FKVFJoU2ZwdVcreDdXRTRKdEM2czh6RWJPR09iN2ZPYTJs?=
 =?utf-8?B?TFJaWEhuOUZmYTlSYUFHeHkxWlZORm0xMnZ2OGF4ZEZId3RMSVp5R0NTQXJB?=
 =?utf-8?B?Mk9DbTVpRnF1RzVLSnRQVkdiRWVpMml4RzYrZUFZeWZPWitwS0hzdXUrZ3Fi?=
 =?utf-8?B?WlFpWEszeWVKUUgydXVDQnJ4UjR0blR6QlQ5S1BuUjdvWnJrZGFlUEhRNFZU?=
 =?utf-8?B?UTBzKzJITmhId2FmYjZFcEpaOFlKKzFjaExVTjJhanMyMDYvRVBXbnBHY0pC?=
 =?utf-8?B?Wk0yalZRUTJzYm56NFVRVlJFYXhxendtN0hnR1M4OWdVZEJQU0hscHdISko1?=
 =?utf-8?B?T3dnNG1EWWtTOEVwUkxRWXFNTUdZUGY1NEZMclB2TDMwQXVFK0s2a3Frbzkr?=
 =?utf-8?B?bjBvNi84WG1hWnU2RXo2ZkNBd2o1M3Roc0JDeDE4UnRIR2NPcjh6VXJqTmVN?=
 =?utf-8?B?eVNIMUJjVUFldVZqMVdGZUhXSCtyTHhFaHpsZGVvajNQeHVCeFJGSUlOOXE2?=
 =?utf-8?B?TXUwN3ZmbkM4OTVJYzFvMElZalZ1UmIyaUl4MVJ4Nlc1eU1NWHROcEw3Smha?=
 =?utf-8?B?SGlLei9SQkVabC9SUUNSU1FWbXU4ZHpaVjFtRjZKSDdPd3VxSU81c2g3OGxX?=
 =?utf-8?B?Y2kwQ0RpcytpN0FzLzAydkhmSTkycERiU0VrcXIrVFBXblQ5eU5wenloV1Y0?=
 =?utf-8?B?VHpuSVZ4ckFiTTBoeFVUV3JoN3pNZENhVnlZVjgyQlYzUFhyY1pTVEs4WXg1?=
 =?utf-8?B?dytadG5WTnhJaHQ1RGFyR25TTWZBd0ZBUEFZaFVPWHp4Sk1DdW1qRW5RSnFq?=
 =?utf-8?B?Z1VTQmRObXlDT1k3OU9VeEVLbGo5WVEzaER4TVNsSlc1RlBQTkppQXVIM0hK?=
 =?utf-8?B?TGlqVEl1Q3NVOC8rUHQ3VmMvSTQzenNHQkZNYkN2aXVLNE5EWjFnMy9xNmpZ?=
 =?utf-8?B?L281QXJYbFVTVWZIL3FheGJ2eGQ4WXBJRzRzYUk5REpWUGw2RDg2Sm5UWFZn?=
 =?utf-8?B?M2NmU0ZqUGExbjZaY294VExYZFIydXV2UWVWS0FodExDZVpHSnZGbkpxdHYr?=
 =?utf-8?B?d3Q5S3pLcStpaTdUNmZFOTFKVnU4L2VjaFE5N0MrU3cvOHY3a3NYcCtaMktV?=
 =?utf-8?B?S0czRlFiSmdSS3pBOENROHZFY1lmMG0xZUs1Wlo2NjFGOWVieGFqaXFCRUsx?=
 =?utf-8?B?ZWFkb29FeFNFdy90N3hjSzJBWjVMUmErYnFsQTEwa09JS2lUc2pGbHN2aUxV?=
 =?utf-8?B?ZXA4Y1RVOXFFM21iN0s0OGVDL0xuWUNkdk5XOC9ia09UcVlUQUFOQjg1NFAv?=
 =?utf-8?B?RzNwNzEvNkwwK1U4WEFpcmhxaU5HeXJ5Vk45ckp4T3BHQUlzN094VkJuZnZH?=
 =?utf-8?Q?9cNKEQS8mJWLn5LXMp?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c763e4bf-e101-40a2-940e-08df516cfaf9
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 18:41:02.0126
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Y9Cy1YWHJ3gRrVe6K832x5PVSxdC9ZgBE2FZ/EVvE9i3C0MxOrM0L98AozI3tfDB
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6955
X-Stat-Signature: hxmy4amwiyao6weufasrj9xdmamo55to
X-Rspamd-Queue-Id: 3003B14000B
X-Rspam-User:
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796323270-22711
X-HE-Meta: U2FsdGVkX19eRMvdzKMD7wcYKltCVRHGbIDLq9q4ajMpaI906oLnnyP4wnHLki1v6c6ewM5JaYSfR0HvdEsqDkdssxDlC5JiKKEF8mIBREpUD8wtPHkndTWWEHaHXioElDDQ27Od/dG6TJ7jig3UrxHwXx0ZanRaWLGSYEHfjNrb25FQAGkzvd0dT58jgf4rRNP/clCPPl6U/8svgREk9T8q7d8aRwySDfe7noMiiWmiopTdvR67uMzlBHS3Dt6xKRccQf6a0ezoAaSU0OPgob0cf20opACIlOMSreYIJ2D/mBQXD5rTbvatfMmJ/gXrwRaRa1u7fvdglBmdBMG07KsWXfBSYmPQSaRnSED54UCPkQlKYtxKkskiWzbUGl7zRRh6Fmz8kJVv7jMcddfKhVEG6QH+dyMvo6deoYiYFr8ce+CQ4DqgP9E67rZ/wumS1Kstzq2eZuiTeNsI0vsjlDsTMOPHRfmoXU9nQtLG9SK5Yx1IyUsxghHS5PjVGgAcNVm6MjYoVBR7CQmZiryXOTSmatuQEi0PQs/Ic88dGMSwdIAkw0m7DCy0Eyv1OuZhsl4tArzzTAUna6OXuCCL+qJ341R4o5L8Xbyct5YGcOeIlRTX4EKC4Fs44QtmxMWl0aAOU5kE7GLOfegL15RzJXxYuL6uwppVLoQiikWtTbS5oAJcQw1lkX5kuShKYbvntrP/QLByzAc06YjXsYy1wCFylQ/dWee4EefD17KKOktdeF2ZLaKlRfJhH0pEOtrE80ZDxT+NoxZk8Us0XhPD3wnaptc5Bpp3vZd9DGBencmnEEuAlnL3uTOhU2CX+Fj1QluVigb+bidtATFz6g2uw7MHnh9Z8VH3+AO43DFWHAGFGmvuDhUqN0C17HD6IB0CfvlxFp8o4CBTfl5g1bB+sDk301SBKZnrt7Y/X6CmXW+c6PoKGBj4HxikWjco+NY/0tc4f2DJ6Je35gxbUF9
 X5aDuHZl
 AnD32ltbh0L31yldAaqsZshhqvqn4XsEn4qy8akrj8+dpRft6NflS5mjsPFz69pod3hyly8jwKLl2sbx0TBORx1fYBrj5vJbqc9G1EC44pK2vIyuHNy7WWzv1+3UAuBwVKTo2sLjUxY0kH7/w/NVr5guzuffkqlC5qLHOe3vKNBR4RU97xwVcMy5DwFlL4iq/pCGDg8rvR6taOIgOnLcUVU2PHqwVVaQ1DpSjxoc32bnv+MMlkl45yGGRqDrk1o9KFtAmv6PsMK76Xh2JKTYVhwlaSyccdBkHLJWeIL/wpwC9Y/EwdrBqcffHJezqrDQh5vll+70nUcOEo7RkDquWHHPqWkxuU0RY0tSw1pJUBHW3PVMixg1/lgMVnE0mGJpfBkcU4Vc6pldDT5FlvI0aoKKbr9EPjjeQZMKMVjnT0fVED7Qmzby28JnrZDKlKXGnaiW0A8TKvSias1X4jObFKRGGcSQxWrwprwBq5uM3RhuTwYW2mfXMSDo2QdfdxQlJGA79THj4gSytj+0y+1A571F9KOi5BfhL0sGPtpChxZPX0VC0C1HUtWO1Z6TlJA8zfkzAMRut7trU4cYW1cMzjBM5tmh9xHFfY5+yDZinX8+qHaTHniTqKkWrD19FssxaIqD2ORcFK7gadS3SIGwxaTgA7rDhYSnz9RxgZ2fGK1ZrjuJ/TFBF2Z+EyJP+hfdl5AHJoQf5moWaoe7PEygA0zdQopCvTcZ0Nii+v5t2EuKv7dwInMq5gAz+M8gjq6/DboYljziFbfgG4x8QSY0qgnWDn8uZQhSCCj5/0JUB24PvdKNEl5ZA/jRKFFkz4pGLvIn3qqAc6F3Fewb6Cj5bDtVcy5DIeAsZ7s+OcGWI2XwzmtTbqJP82izaoxPxuupaPq+G
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 1 Dec 2026, at 5:35, Andreas Hindborg wrote:

> Zi Yan <ziy@nvidia.com> writes:
>
>> On 26 Nov 2026, at 5:28, Andreas Hindborg wrote:
>>
>>> Zi Yan <ziy@nvidia.com> writes:
>>>
>>>> On 20 Nov 2026, at 7:03, Andreas Hindborg wrote:
>>>>
>>>>> Zi Yan <ziy@nvidia.com> writes:
>>>>>
>>>>>> On 18 Nov 2026, at 14:34, Andreas Hindborg wrote:
>>>>>>
>>>>>>> Zi Yan <ziy@nvidia.com> writes:
>>>>>>>
>>>>>>>> On 18 Nov 2026, at 11:18, Andreas Hindborg wrote:
>>>>>>>>
>>>>>>>>> Note: The page patches were part of the `Ownable` series [1] unti=
l v21.
>>>>>>>>> This series continues the version numbering of that series, and i=
t depends
>>>>>>>>> on v22 of that series for `Ownable`, `Owned` and the split of `Re=
fCounted`
>>>>>>>>> and `AlwaysRefCounted`.
>>>>>>>>>
>>>>>>>>> Not all pages can be treated the same way. A page allocated with
>>>>>>>>> `alloc_pages()` is managed by the page reference count, and kerne=
l C code
>>>>>>>>> routinely takes its own references to such a page. A page owned b=
y the
>>>>>>>>> slab allocator must not have references taken to it, but it can s=
till
>>>>>>>>> show up in places such as a bio vector. A frozen page has a refer=
ence
>>>>>>>>> count of zero and is exclusively owned by the party that allocate=
d it.
>>>>>>>>>
>>>>>>>>> A single `Page` type cannot describe all of these. This series ma=
kes
>>>>>>>>> `Page` generic over a sealed `PageKind` that describes what is kn=
own about
>>>>>>>>> the page:
>>>>>>>>>
>>>>>>>>>  - `Page<Base>` is the base kind. Nothing is known about the page
>>>>>>>>>    beyond the validity of the `struct page`.
>>>>>>>>>  - `Page<RefCounted>` is the default kind. The page is managed by=
 the
>>>>>>>>>    page reference count, and `Page<RefCounted>` implements
>>>>>>>>>    `AlwaysRefCounted`.
>>>>>>>>>  - `Page<Exclusive>` is a uniquely owned frozen page whose data a=
rea
>>>>>>>>>    follows standard Rust aliasing rules, so the data is available=
 as
>>>>>>>>>    `&[u8]` and `&mut [u8]`. It is handled through
>>>>>>>>>    `Owned<Page<Exclusive>>` and is the first in-tree user of `Own=
ed`.
>>>>>>>>>  - `Page<Frozen>` is a frozen page whose allocation is uniquely o=
wned.
>>>>>>>>>    Unlike for `Page<Exclusive>`, nothing is known about who acces=
ses the
>>>>>>>>>    data of the page, so the data is only available through the un=
safe
>>>>>>>>>    raw accessors.
>>>>>>>>
>>>>>>>> Why do we need to allocate Page<Frozen> when we can allocate Page<=
Exclusive>?
>>>>>>>> To me, Page<Frozen> is an observed page state from a non-owner poi=
nt
>>>>>>>> of view.
>>>>>>>
>>>>>>> I'm not sure we need it, which is why I added this note:
>>>>>>>
>>>>>>>  This currently has no users, but I add it here for completeness. L=
et's
>>>>>>>  discuss if we should keep it or not.
>>>>>>>
>>>>>>> The difference between the `Page<Frozen>` and `Page<Exclusive>` is =
that
>>>>>>> `Page<Exclusive>` has stronger invariants. Namely that the (physica=
l)
>>>>>>> memory region of the page does not incur data races, and that the p=
age
>>>>>>> not in highmem. From a Rust point of view, this allows us to obtain=
 a
>>>>>>> reference to the page contents without jumping through any hoops.
>>>>>>
>>>>>> But access to memory region of the page is associated with page tabl=
e
>>>>>> mapping or IOMMU mapping (for device, and I assume devices are acces=
sing
>>>>>> data via virtual addresses instead of physical addresses to avoid fu=
rther
>>>>>> complication). It seems that you are trying to use page refcount =3D=
=3D 0
>>>>>> to infer that no page table mapping exists for the page. But how abo=
ut
>>>>>> kernel direct map?
>>>>>
>>>>> `Page<Exclusive>` has the invariant that it must not be in highmem, a=
nd
>>>>> as such is always accessible in the kernel virtual address space. As =
far
>>>>> as I understand, this means we do not need `kmap_local` before access=
ing
>>>>> the contents.
>>>>>
>>>>>> Anyone with struct page can use kmap_local*()
>>>>>> to get kernel direct map and access the page content. kmap_local*()
>>>>>> does not reject frozen pages.
>>>>>
>>>>> `Page<Exclusive>` is a unique handle. Nobody can get a hold of the
>>>>> underlying `struct page` to perform mapping operations on the page.
>>>>>
>>>>
>>>> Right, but if kernel direct map exists, how can you claim
>>>> =E2=80=9Cthe (physical) memory region of the page does not incur data =
races=E2=80=9D?
>>>> At least, =E2=80=9Cassuming no one is accessing the region via kernel =
direct
>>>> map=E2=80=9D could be added.
>>>
>>> I think I see the disconnect. Let me see if I can explain.
>>>
>>> In Rust, when you allocate memory that is not reference counted, you ge=
t
>>> a handle to it. In safe Rust, you are the only one with that handle. Th=
e
>>> type system makes sure that you can only write through this handle if
>>> you did not share it with anyone. All this is ensured statically, and
>>> the handle compiles down to a pointer at runtime. `Page<Exclusive>` is
>>> such a handle. Assuming absence of unsafe Rust and C code, the allocate=
d
>>> memory is race free.
>>>
>>> In the kernel of course we have C code and any thread in the kernel can
>>> access any piece of memory mapped into the address space, including all
>>> physical memory via the direct map (assuming no highmem). But that is
>>> not how we generally write software. If we want to access the contents
>>> of a frozen `struct page`, we will get the pointer to it from somewhere=
,
>>> probably an allocator. Probably we will call `alloc_frozen_pages()`. An=
d
>>> assuming the allocator is correct, it will not hand out the same page
>>> twice, at least not until it is freed first.
>>>
>>> So the page backing `Page<Exclusive>` comes from `alloc_frozen_pages`,
>>> and since this function will not hand out pages that are already in use=
,
>>> we can claim that the page contents is free of data races. If this is
>>> not the case, there is a bug in the kernel. Pages handed out by
>>> `alloc_frozen_pages` should not be in use.
>>>
>>> And because of the type system, users of `Page<Exclusive>` can only
>>> write the page contents if the compiler can assert that the handle is
>>> unique. This is called an exclusive reference, or a mutable reference,
>>> in Rust.
>>>
>>> They `Page<Exclusive>` type makes sure that the page cannot be used in =
a
>>> way that would cause the page contents to incur data races. It cannot b=
e
>>> inserted into a vma, for instance.
>>>
>>> So the guarantee comes from ownership of the allocation, not from mm
>>> preventing direct map access.
>>
>> Thank you for the explanation. It matches my understanding. These Page
>> types would only concerns about Rust side, assuming C code respects
>> the exclusive ownership.
>
> Yes.
>
>> My point is that this assumption should be
>> written in the comment for clarification, so in the future when a bug
>> appears, one will check C code directly. Or this assumption is implicit
>> since Rust type system guarantees the correctness of Rust code?
>
> Yes, the assumption that C code does not break Rust type invariants is
> implicit. Calling C code is unsafe and requires explicit markers (the
> `unsafe` keyword). The kernel Rust style guide requires safety comments
> at such call sites, explaining why a call to C code does not break
> invariants.
>

Ack.

>>
>>>
>>>>
>>>>>>
>>>>>>>
>>>>>>> I do not have a user for a frozen page without these invariants, bu=
t I
>>>>>>> would assume there are use cases?
>>>>>>
>>>>>> For the above reason, everything is Page<Frozen>?
>>>>>
>>>>> Pages that are part of user space process vmas are not frozen? We see
>>>>> these in system calls for IO.
>>>>
>>>> Sorry I was too vague. I mean Page<Exclusive> and Page<Frozen> should
>>>> be Page<Frozen> given that kernel direct map exists. Strictly speaking=
,
>>>> Page<Exclusive> should be pages allocated without kernel direct mappin=
g.
>>>
>>> It is OK for the pages to be direct mapped. In fact I think they _have_
>>> to be, otherwise we would not be able to access their content.
>>
>> OK. Should this be documented clearly in the comment?
>
> For `Page<Exclusive>` we have in the invariants section:
>
>   - The page is not a highmem page, so its data is permanently mapped in =
the kernel address
>     space.
>
> We can make that more explicit, maybe:
>
>   - The page is always mapped in the kernel address space as part of the
>     direct map.

This looks good to me. Thanks.
>
>>
>>>
>>>>
>>>>>
>>>>>>
>>>>>>>
>>>>>>>> In core-mm, a page is frozen, when its refcount =3D=3D 0. The code=
 looking
>>>>>>>> at the page knows the page is exclusively owned by others. If the =
code
>>>>>>>> allocates a frozen page, it will not check its refcount, because
>>>>>>>> the code knows it has the exclusive ownership of the page. To refl=
ect
>>>>>>>> this, the code calling alloc_frozen_pages() should just get
>>>>>>>> Page<Exclusive>
>>>>>>>
>>>>>>> Is it always the case that users of frozen pages will use them in s=
uch a
>>>>>>> way that they can guarantee no races to the page contents (physical
>>>>>>> memory)? They cannot be mapped for DMA access or anything like that=
 -
>>>>>>> that always requires a refcount?
>>>>>>
>>>>>> See kmap_local*() case above.
>>>>>
>>>>> Right. Both `Page<Frozen>` and `Page<Exclusive>` are guaranteed to be
>>>>> the only reference the underlying `struct page`, and so nobody can do
>>>>> mapping operations from under us. The difference of the two is that
>>>>> `Page<Exclusive>` provides guarantees about placement out of highmem =
and
>>>>> no races on the page contents.
>>>>>
>>>>
>>>> Sorry for being pedantic, but IMHO =E2=80=9Cno races on the page conte=
nt=E2=80=9D is
>>>> too strong. LLM tells me, let me know if it is wrong, that DMA map
>>>> code does not check page refcount and currently gives a dma_addr_t
>>>> for slab and kmalloc pages, which are frozen. This means a Page<Exclus=
ive>
>>>> can be mapped via dma map C code. What is the plan to prevent that?
>>>
>>> `Page<Exclusive>` cannot be mapped for dma with safe Rust code. We use
>>> the Rust type system to ensure this. We use different types to express
>>> different capabilities.
>>>
>>> (Future) Rust DMA mapping APIs may not take `Page<Exclusive>` or
>>> `Page<Base>` as arguments.
>>
>> Does this imply that Rust code does not and will not hand this page to
>> C code?
>
> Yes and no. Rust code can hand out a pointer to the `struct page`, or to
> the page contents, if it can guarantee the invariants are upheld. In
> practice, doing so would require an `unsafe` block to call a C function,
> and this would require a safety comment stating why and how we guarantee
> that the invariants are upheld.
>
Ack.

>> The claim should be restricted to Safe Rust.
>
> The claim should always hold. But the compiler will only assert it
> within safe Rust.
>
>> Especially for
>> =E2=80=9CA Page<Exclusive> ... Thus, the exclusive ownership of the page=
 is
>> upheld by the kernel, and not only by the Rust type system.=E2=80=9D,
>> core-mm does not uphold the exclusive ownership of the page, since
>> a frozen page just means no one else can take a reference on the page.
>
> I understand. I agree this statement is wrong. I will make sure to
> correct it.
>

Thanks.


<snip>
>>>>> - Pages used for backing storage like in the null block driver. These
>>>>>   are modeled as `Page<Exclusive>`.
>>>>
>>>> null_alloc_page() uses alloc_pages() and gets refcount =3D=3D 1 pages.
>>>> unless you mean struct nullb_page.
>>>
>>> Yes, the C null block driver uses reference counted pages. The Rust nul=
l
>>> block driver implementation will use frozen pages. Matthew suggested
>>> this approach.
>>
>> This worries me, because
>> 1. willy, David, and I have been talking about a new page type for
>> device allocated memory to separate it from rmappable folio (anon
>> or pagecache folios) and this using frozen pages is different;
>>
>> 2. it introduces a new long-live frozen page (exclude zone device memory=
), whereas existing frozen pages without a page type are either transient o=
r
>> marked by PG_hwpoison. The transient ones are
>> a) PCP pages,
>> b) compaction=E2=80=99s cc->freepages[],
>> c) temporarily isolated free pages.
>>
>> I am not sure core-mm has code properly handles this new long-live
>> frozen page. At least, page_is_unmovable() used by memory offline
>> needs to handle this kind of frozen page, since it assumes
>> frozen and untyped pages are free or about to be freed and can lead
>> offline_pages() looping on them. See commit 213268869301f ("mm:
>> page_isolation: do not take slab pages for free") for more context.
>>
>> David and willy, what is your take on this? Either we assign a
>> page type to Page<Exclusive> or still uses refcounted pages.
>
> If this is the wrong approach, I can just as well use the refcounted
> page underneath. I picked the frozen one because of Willy's suggestion
> on an earlier version of this series.
>

I talked to willy and David in today=E2=80=99s THP cabal meeting about this=
.
The consensus is that in the memdesc world, refcount should be only
used by userspace memory like anon folio and pagecache folio and
other kernel and driver allocations do not need it, unless there
is something special. But we are not there yet.

To get to the memdesc world, we need to understand why drivers want
to use alloc_pages() instead of kmalloc(). kmalloc() can return
up to MAX_PAGE_ORDER memory, the same as alloc_pages(). And why
Rust chooses Page as a data access abstraction? Maybe we should
discuss this in LSFMM.


Best Regards,
Yan, Zi

