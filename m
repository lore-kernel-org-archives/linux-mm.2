Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6FA1D606A681
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:39:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=C8q7BHfJ
Received: by kanga.kvack.org (Postfix)
	id AB64F6B05B4; Mon,  7 Dec 2026 16:38:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A8E476B05B5; Mon,  7 Dec 2026 16:38:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 97C8D6B05B7; Mon,  7 Dec 2026 16:38:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1DD426B05B4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:38:52 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 534224092B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:38:51 +0000 (UTC)
X-FDA: 85518502062.09.48CA0DC
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011038.outbound.protection.outlook.com [52.101.57.38])
	by imf20.hostedemail.com (Postfix) with ESMTP id 86AE51C0002
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:38:48 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=C8q7BHfJ;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf20.hostedemail.com: domain of ziy@nvidia.com designates 52.101.57.38 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796679528;
	b=Le38u3w3rBXv7J86EvlXmL8Zyw7xk+nVfrshHNgN4fg7RkWVawmw9NA5yTxhoWtGCSow+0
	kUPgCwxrsGa/FoHy2RpoX6ly2VQ3VpI4TJMz+SFvKHkMiASFFgxaeaLL2JC79GuIb+cwcH
	JD1jDeBDkuoUQuTTs/E6MfzKP6fQaKk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796679528;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=6IojX7owmgyyiRbgbeetgN4g2xPbwZWS2NxZF356ALg=;
	b=rfhWn9dyMqAgrcksNkDUS3RaFBX724UJfMkcCX9xl9J7KZY2hm4wf+bDz/1rqfS7NTjAQf
	zBAS29KrMHrETeuXIDSNVx6J7Sc3K1sDhm+BdBC5CPe3bxpRWgCImiRIGoCA2MeVAaedVV
	rA+2Fhhnx2Syq9LZ5AnE80EFeKB9nZs=
ARC-Authentication-Results: i=2;
	imf20.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=C8q7BHfJ;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf20.hostedemail.com: domain of ziy@nvidia.com designates 52.101.57.38 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kwZD1RHc2XY2CMilkGH2UfvifpchMVilUwu2/vn7piFb6lqTVyjJ3YQOjQjc57RYyReo8VxqPbYr3WG8+MreiyI4XMs3ZCFY5TEd50dNHdEONAmXM0owhBaPa4/TSfttc6+lqqkszwnLSJD7EOWH6W3jlunokBDLZhtBiOAus9/zROuMj97YGxuMhIpe0Z41P+hU4Lt0RUg1pd8rpT4ok4TOYSCzjY/aVlI/3FjivYSERaZiKTu8DHwl/yITI/aNhEGk50XrWmGs8GVywKOgPuL1mhmNAw2Xdgw5AfqiIWJJ3499kO6JU4gNewQxL7eshFxhUC6yz7CwVa9oxPyPLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6IojX7owmgyyiRbgbeetgN4g2xPbwZWS2NxZF356ALg=;
 b=snfDAeTcXH5DTDaa24wH6O8kFIsJzgSi9hrxfJ/6nLwxTneQzUFDb/H44icXP/MieqGxwCxSgExzX+WJwwjpfhBS1dE5Ss8QjuNivBgD9jTkKeGMS88BJ//RaFACk4OsrDT1zCl/MetTcfOsgokmWIg0vOoXuU4Nhesl3yo6174RfpBB82PyUJ5gtKLebRFo8kFcpevRacwcuFkqNeOqx+u7gbpnXF0FERV+9ugebQjdumb/kQpjdxqbeuPpsJ8F+UtIVDwY81y6jlxiJC3PS2NCZYkaRXl5ZU4SMreiCx2OZke9TssYLsfhW+KCrEW03644494Yh7ghIYoJ4xcDBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6IojX7owmgyyiRbgbeetgN4g2xPbwZWS2NxZF356ALg=;
 b=C8q7BHfJf67FZCspCmQmnaafKKnC4hTZkRN12RIOQoVBPKpU6Z5xWsHPL3ZhTNzI3ybSk6kyGVfBKvne78Kf1BK4sssLfOdj2fzTLWlRSP8n5LpFJAsaDFBzIIWeRQk7qAJoW+qf8UDKBQkRgMld8hA2I2Tyy3P4DyicECkc0fnh2WPiCEmS+t6PIIKUdqZmq83dTKJhYGxmLrjTMX9io58yfi2V8BPq/6wEfrgxcYUID4FWoHZWln9op7Qdhn0s0GxZ3CKZrMknacLvEAK4iOZy5FW6X7sgu+DrGV8jFcdIHPTxHUTbV7qiEr9zbrje1iqntreXlZhHnd8FzsdfDQ==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DM4PR12MB5844.namprd12.prod.outlook.com (2603:10b6:8:67::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 21:38:28 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 21:38:28 +0000
From: Zi Yan <ziy@nvidia.com>
Subject: [PATCH v3 00/10] Re-enable discarding lazyfree PMD THPs and
 transient none PMD fixes
Date: Mon, 07 Dec 2026 16:38:01 -0500
Message-Id: <20261207-anon_vma_uaf_fix-v3-0-1f2bc85c5583@nvidia.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22OWw6CMBREt0L6bU0fSMEv92EMKe1FakLRFhoNY
 e8WJCFGP89k7pk7Ig/OgEfHZEQOgvGmsxH4LkGqkfYK2OjIiBGWUUIElrazZWhlOci6rM0Tg5B
 KaaoZAEXx7O4gxovyfPmwH6obqH72rA0HjyFu9VutMb7v3Gt5JNA5XTfp4XczUEywqAohOOFVy
 qqTDUYbuVddi2ZbYJuBEf7HwKKB61SJNIM858WXYZqmNyN9jjUaAQAA
X-Change-ID: 20261007-anon_vma_uaf_fix-e7accd1d2ee1
To: David Hildenbrand <david@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Kyle Zeng <kylebot@openai.com>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Zi Yan <ziy@nvidia.com>, stable@vger.kernel.org, 
 Balbir Singh <balbirs@nvidia.com>, Alistair Popple <apopple@nvidia.com>, 
 Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Andrew Donnellan <andrew+kernel@donnellan.id.au>, 
 Rohan McLure <rmclure@linux.ibm.com>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org, 
 Sashiko <sashiko-bot@kernel.org>, Jisheng Zhang <jszhang@kernel.org>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Zong Li <zong.li@sifive.com>, Deepak Gupta <debug@rivosinc.com>, 
 Palmer Dabbelt <palmer@rivosinc.com>, John Hubbard <jhubbard@nvidia.com>, 
 Peter Xu <peterx@redhat.com>, linux-riscv@lists.infradead.org, 
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, 
 loongarch@lists.linux.dev, Alexander Gordeev <agordeev@linux.ibm.com>, 
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>, 
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 Sven Schnelle <svens@linux.ibm.com>, linux-s390@vger.kernel.org, 
 "David S. Miller" <davem@davemloft.net>, 
 Andreas Larsson <andreas@gaisler.com>, sparclinux@vger.kernel.org, 
 Andrea Arcangeli <aarcange@redhat.com>, 
 Suren Baghdasaryan <surenb@google.com>, Jason Gunthorpe <jgg@ziepe.ca>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: MN2PR20CA0042.namprd20.prod.outlook.com
 (2603:10b6:208:235::11) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DM4PR12MB5844:EE_
X-MS-Office365-Filtering-Correlation-Id: c793a611-cac7-490b-2f13-08df54aa6e37
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|11063799006|6133799003|261009223027099003|921020|18002099003|260925022911599003|260925021911599003|260925021311599003|56012099006|261026121527099003|261021123027099003|261102123227099003|261021135927099003|261022105027099003|261021121427099003|261022113327099003|261022075727099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	4K5yrWhYOeuUfUBLrM3lli4qwTPGxTW6pVPVCcvlIC672U8VVpvDxOwY/dL9t5sqVRJoiemwjS3VK+Nr6pjiyyLN4ds9ACzIJ8DdL7aLx9HXMsZYXkbyvPZSB2juN5d6WRfiC0S3Cl2RQ8+MOd2DpHl1DTbQaargGy55XOzaZDrtsHQMIZQRNVertzwH+9DBTrLWFVkbagimd4tUqnLL7Fco/fJJDsAp98yOpw9jve3k4RwUi6ivximwGIA2CV7tF6JKYMk6GnoEZ7pYrVPLyJ/QCenJM1N+c6w4SSYOd9ZkH5etMdhq6VRL0s3aaQPkIh61utBJ3uLMWF7Zv8IShxPev3dMUXmGbmN3ZM9L/UYorlg6wvq9yXNOhqT0jAwY/GdOIYsghrNrGdUTRbeFvCh/mA6ylmXM8iQNuJH9HDH+V5evPbfnx4/j3TK3wppHsz/Wpth8LOJeV0qlI/N/UwAAGHAswSRvfOlEiWFNSeAgrEnnDnPxUAyUjzfsurl2+0saqsHqDucdjr29g51kwMiq9LxAQKv0pkQkxmKUC+WPPoZPZe0vlurJxYR7QmoCXV9oxSAoazIqo4t+gT4uyxeiJGNdZ7BMlPHPOBXUVayrM0C++SOkq/vG3/xket+qIABrWgcyTb3PAxQPnsVPIi5T5yEfXBdrsgXzU+Iol/SKQ7pzPGkMs2ZUfzc9eiriO6Tw7WE+flyiqfL0yK6tdw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(11063799006)(6133799003)(261009223027099003)(921020)(18002099003)(260925022911599003)(260925021911599003)(260925021311599003)(56012099006)(261026121527099003)(261021123027099003)(261102123227099003)(261021135927099003)(261022105027099003)(261021121427099003)(261022113327099003)(261022075727099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eEpTczllRGJoSkZnV25TTE45SEgwQWhZR242am9DVVBicFhmTnJPN25sRzg1?=
 =?utf-8?B?UUlpTU8xbkRQcjFmRDEvdkxjUGkyOVp1UWlzSktSbEdaWldSOVlNcWFob1pZ?=
 =?utf-8?B?ZUN2eEE0czN6NDFuSjc5TWMranVtcmdOQVBubHIrcnVXK1FDckEzYmo2K3Bv?=
 =?utf-8?B?UWRzZ3pDZlFTRFhSLzVXTTE5TC84K0QycjFIcitxSWZuUHlRTmVhRW9GMFlv?=
 =?utf-8?B?TEE3RmlYbUFiaWwvbXFMenhYOERFWGNvQzZ5anllKzdYQTdaTExsODlnajZ3?=
 =?utf-8?B?dFQ0eTI0V2dzY0Y5Y0llV0VEYmFUQ1c4bU03NjlpL3hZQVREM2FaOGJYRWR6?=
 =?utf-8?B?MFV3REh2Y1d0dDhwYm91V2pZTStPYzhUMG9iUnJNVGhmSHlRS1lWTlRJRW1a?=
 =?utf-8?B?ODJxd1ZvNGlMZ04xajV3YUYzRVdjQW1RbWhrdkdSbmRYTjQrdzJCUmNUcTVx?=
 =?utf-8?B?QVRBNXFEb29kK3JMOHBDZm1WVWUzT2pBS2hVdUJTUXIrY1JVVDN5dzJQem9P?=
 =?utf-8?B?L2J2ZkxFYW9NVGgzYlVuWEQ0Y2Z5TTl0VFJiSXhnc093aExQeTNSUkxNQjFD?=
 =?utf-8?B?Rkp4bnd4ZTh1Q2RnRmNzTE1xOHByQzZGMG9SbFNFeDN3R0s4K2NGUGFOaUJO?=
 =?utf-8?B?eUkrU081TWF1VVRBamFXbHlBZU5TZTZIS3ByaE5IUEV6OGozblNFMHNIVWVm?=
 =?utf-8?B?NjlQV3dRT1dqL25sRWQ4YkkrZFNuTGs0eERURVB1ZVRGVWp6SmJOUUdhL3A1?=
 =?utf-8?B?NGlwRkdrVTA4L2s4WVlyVXlvb2J5aERJa0p5NldrNHNjT1pXVWg2djBQdHp3?=
 =?utf-8?B?TVV0V01tcDNkSDVQZDVSanZUeXY5Zml2aXBiajgrbTRWZGNpaVV5Z1A3Rmx2?=
 =?utf-8?B?aUpudEF5Qld0ZDJqdytMSmMvUjhZcWtYcHhwSkxmR2hwWis3S0s5RkJTQ1Vu?=
 =?utf-8?B?bTZFYzJmY0tqSTFSOU9TMXVUejhFdnBUeGM3cTJFUHlEWjBkY2U3NzcvL0t0?=
 =?utf-8?B?Ry9OY3kwdElub0NoclE5WGJNTCs5UGtDVlZHME5SZENaQXlrMmpuRFZxbTVT?=
 =?utf-8?B?MmUzMEVxSmsyM2dKQUJvMW10aUxqa1AyZzRRNDcrN0VTNm1pbTZXa3VKS21r?=
 =?utf-8?B?V0RXZDNZRlFjQ3NCV3I5ZHVYRWRxTTl0QXpoZTFGZkg5bzVpMTB0OXNzbUZj?=
 =?utf-8?B?d1VSUlJ4b3ZTY3JjQ3dKdndyVWdXa2JTTmFFWWlqNzBVMldUU0lFZW44NmxK?=
 =?utf-8?B?NnZHYWJ6Mjd5SmgzVGs1M2hwdmQxNXNiWnA3Nm1kR2VqUFJraUgyUk5LWjhk?=
 =?utf-8?B?UDd5SndzWnRLanBwVzJFSE1WMncrTTliVW5mK1E0OUk3SzZ2eUM4cjZ6dEky?=
 =?utf-8?B?TjNrTXE2dEJ6NUg1VS9PNGMzZCtVZ0g4R01BSi9kb3BTMHppZ0NyTE1Pam9I?=
 =?utf-8?B?WXFQbXVjSVZFUHpjMVRFdmtqcUlwd09iaGFCMjRKWi9GNHpoS2IrWWVCTzhC?=
 =?utf-8?B?Rm9WaFM4dzJDY3p5bWkzblpkTGRYYXJmeUFSM3BuUVJUelVMeFlZL2Y2bjJ5?=
 =?utf-8?B?RjBGdGtobkxMdys3dlh2MkZBRGVZZzArVzZhR0J3VyswMVJqU0xSQmJDMXpD?=
 =?utf-8?B?Ynp6ZW54cm9tR1dCVWU1UkVKaGY1KzdNSTFCUFFUS0dGVFoyR3RFYkVXa2pj?=
 =?utf-8?B?UWkyS1psR2N2b0N3L2E0c2FKVmk1QnViSnV6am5uN1FpVXA3Ni9WRXphM3dS?=
 =?utf-8?B?Z0kzNWNyNENOeDY0MnR6RkVySk1IaXdvZ0ZnS3djR2t0UzIxak05NkNjcU54?=
 =?utf-8?B?MDlwVnROb0pjdW1IVXNONHRZQW1oK044LzFINjJ1MzlUbTVXd1V3UlBWM1Qy?=
 =?utf-8?B?UWE4ejVCSFJWLzZySHl1Qmp4TzY3b1lSOW1UZXk5bHFHRE50R1lOOXN5SlFv?=
 =?utf-8?B?WS8yVHFYWWFiNkxCU29FbjZoYjBiRTUxZGMyZEEzdDlHdGJoVDV6dll6MzBI?=
 =?utf-8?B?cmlQZUltY3RwT0VYU3d3YWljU1MxMy9RT0dwcVJ6Zm03a1EreStuZDlvUXI2?=
 =?utf-8?B?ZVhsV2xpSWhEeTV2aGltV29ja1ptWTdWUmRqRW5vejZJSW1rZ0dFbWFlaVNJ?=
 =?utf-8?B?dE1XRWVEVVF1eUE5RXhQN1d0dzJNbGY4UUowOU1rc3B5bDc5U1FESGpoNnhy?=
 =?utf-8?B?cWZLQ1cwVDdqWHpDQW8vL2pMUmI3a21WSzhVclBDU202K3ROQUIrOXFlSjdD?=
 =?utf-8?B?VlVDcVVOdlhXMlcwejhtK1duZnNtZUo5dWJHdlY4dE5zTUJ4TWFpcGlvWkE3?=
 =?utf-8?Q?PNT0OlNT4jTfevtvx4?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c793a611-cac7-490b-2f13-08df54aa6e37
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 21:38:28.1662
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lzR/uH4zaYmRYod11BVE/pe6gukvGzICbHWEjvSVkl8SFBp3qGT2tqggRk5PGesK
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5844
X-Stat-Signature: m1z3h5w4qfhgr3mf4i3poj1b3te9qa9z
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 86AE51C0002
X-HE-Tag: 1796679528-603446
X-HE-Meta: U2FsdGVkX1/r6OKjV7E0i0wTMy2oxy8cv57FeZZwyD9Vq6v/6TyOJNP/HUrjAECBXOyjxTs8cunBYV/8ev+cmTq9P7jN6vEhR4S+s3KMk4ZsBgkRZGpdZGcMzy/VcWA9qqZ1CfD6gDUB17JPE5mb/VeS77jbLIFeDkenQkXcp3HJpi3wsqvbFgsSODhkyuVqQSxe4rV55DyPNFSfqqWqaAMZYyeBYFecmvIut7O0M42CSydMdyZC6P0mvpTY8p6IFLYDg2fsM9HB3bRvMErS877epansZDNJMAWFjXsuiOCQO7Sfc2vlRGZN6v18dm+ghYXwVmzeVY3I6SI7IY5uU9VF91rJ+RctiD0XfEebFaoO54NUPsaAf4WPOaO3SeFp7gcHovTTXs2cuzYdLnpy8bLha0rHtoO177FF7zWbhGEUYjlQ87Ci3h3Vamj6voAZ07NMsXZofJIYRyefyALkkgX9kpKVRYsK1wM+cKd1GdjY4JXZidejzE3H5luj6VrShL/W5Yqd2eI0bGwDbFk0HMiq8ZTyk0E/WgAGpAl7k8JTVeBngQEn+6IRXPe60OycQZqXV1746WVQlfFl2Jn2u90zk/P0COp0t//OQBlpT/F2iGQl4vvGwRDzZ3baJgljETFFlMY9X+HUA9dwa768TlMVf8gUm5c4koAt2K0FuBKpeTk12SJFgQk5JPLZWHjtCpjWMjSF2EXspXwhr39RqPg6qlKr/3f6IvzMTPKfKxnceE1ODBvAlV6zyLEfah85J8JS6o92sFe3cmkyixaM1VognkR+FNozK/P3ixd2A91ksla01bKMEaM0CHploM7SXCIdQ8ksv7aQd2V8yi1Nv5Pj1eufaqyAhvCisCzTU4Xo1dkemGEc3IEHKErvOMfixGGbZpfKCr16/SB3M0550LCP/Qfk0Xn65ZiB6Q/nXbCZDqKC6ovcmaY1mB6+s7SRK6XDSSTdLdcT7Z7cz9W
 o3WrQToR
 i1zqaUEXbCRStHjszz3Txxc4D8RWP7pPEkS8/Xl2jiz8Qwse0w38ac/cAz+daCMZ0mqcR2OYR1Z3qQqb4UzgWoJqGsL+asz/KcxHjZpmDQCh8lue+YCNvWfjRfv0140pS1Hv6quvSiYmc4bOXtVEtaVd/7sjZ6isEi9O0p38GOZPLXCvHe3eViqXJWmJXSP2+hj9P/bQ8Jjy7+6n/gYqolzs86I+useSYmO89xBHY+MobVDuVus/cISalNP/1ln1WLNNOQOOpJQX/FbbK4uRQt9Tfh61JEioQtnwBJ410m8kWoEoEjl/qn911CgX3q5GXk5GnxkVuxl+VX/VePiZI7gIjVa1KLlAwcmbfWpUhAxvVC2au8FBoApAwKogsP23wg8n6hnpgpbAndbnGRJLbUcQAopMddDS0iJZGTfDGQA2v1PhQ5ekf/BUw3cH/PRpg8KY63a5a7J3Uz7iI/1261hVXHD6mC13Rq4vtUf5ML7aGjdYpkgBGjoliTT37oRS2F05p9IjmYSkKf4laVgGu5vOT6rqiZr2Myk4CpL1ytqBXPzNPMh7EFltldm2xtYXBnXWZMkxvawSImSlM95k0YiAOCUDlMwNP6Sa6awRQx1KFFWXUc3QzeTgidlXLyoOaKIMqAEG2a9W6ao2RyfZvW6Tgu7iGnpnFHqHrmOJ5VcgsqZXVRHoE8jGnm/jSsW5i8Q6y7n6uy0kGWqowURQxmOvQTDAVw3DulnPtS0HeOJxr+gpaaJ5+/23bD6d64Ph7eMvGfHnZWm+5BkYhYlKCTw1n4Z2eEng7KQxrbiZuwYgevh12cOqSreYeFtW+k8Z6NjTiC08m7/5lw7FSsEuR+9Chi6KsbwK2LBvTnogR206yn1mTgIDLcsCDD3xT23Mf/ElmjonZ0ag4WYsdgQgiq+TbsPrtPpAo1wNvGtQ6Bv64SONunYfEBdyHRQyryZ9a2F8oT53NIVYRrdw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Patch 1 can be picked up separately if more work is needed for the rest of
the patches.

For maintainers, Patch 7 and 9 use pmdp_invalidate() in place of PMD
clearing, so they need the arch fixes from Patch 2 to 6. It might be
better to get ack from arch maintainers for Patch 2 to 6 and merge the
series via mm tree.

Motivation
===

A bug was found in the PMD-level discard of lazyfree THPs [1]. The
proposed fix keeps the PMD invalidated with pmdp_invalidate() instead of
clearing it, but that does not work on every architecture:

1. riscv, LoongArch and s390 let GUP-fast follow an invalidated PMD;
2. powerpc/book3s64 page table check counts an invalidated PMD as mapped;
3. sparc64's thp_pte_count becomes unbalanced around pmdp_invalidate().

So the PMD-level discard was disabled instead [2]. This series fixes the
arch code and re-enables it.

The discard decides from the folio refcount, so GUP-fast must not take a
reference through an invalidated PMD, and arch accounting must stay
balanced when an invalidated PMD is set again or cleared.

Details
===
Patch 1 fixes set_pmd_migration_entry() when migrating a device private
folio. set_pmd_migration_entry() clears the device private PMD
unnecessarily and the transient none PMD can be skipped by a concurrent
zap. It can cause lost deposited page table, RSS stats mismatch, or data
loss.

Patches 2-6 fix the arch code, patch 7 from Kyle keeps the PMD invalidated
instead of cleared until the discard is committed, and patch 8 enables the
PMD-level discard again:

2. powerpc/book3s64: page table check counts an invalidated PMD as a live
   mapping, so setting it again or clearing it decrements the map count a
   second time and hits BUG_ON(). This is already reachable via mprotect(),
   and via MADV_COLD before v7.4, with CONFIG_PAGE_TABLE_CHECK.

3. riscv: an invalidated PMD still passes pmd_present() and the generic
   pmd_access_permitted(), so GUP-fast follows it. The generic helpers
   also let GUP-fast read execute-only entries and write shadow stack
   entries. Require _PAGE_PRESENT and _PAGE_READ in
   pte_access_permitted() and use it for PMDs and PUDs too. This patch
   was posted on its own [3] and has Cc: stable; it is carried here
   because the series depends on it.

4. LoongArch: an invalidated PMD passes the generic pmd_access_permitted()
   too. Add a pmd_access_permitted() that requires _PAGE_PRESENT.

5. s390: _SEGMENT_ENTRY_INVALID also marks an old PMD, so GUP-fast follows
   an invalidated PMD. Always clear _SEGMENT_ENTRY_READ in
   pmdp_invalidate(), which makes it pmd_protnone(), so GUP-fast rejects
   it.

6. sparc64: pmdp_invalidate() decrements thp_pte_count assuming a THP
   split follows, so setting the PMD again loses a count. Move the
   decrement to pmd_set(), which THP split uses to replace the huge PMD
   with a page table, and initialize the split's on-stack _pmd to none.

7. mm/huge_memory: use pmdp_invalidate() in the discard, so munmap() and
   mremap() wait on the PMD lock instead of skipping a none PMD.

8. mm/rmap: discard lazyfree THPs at PMD level again.

Patch 9 fixes a similar transient none PMD issue using pmdp_invalidate() in
UFFDIO_MOVE.

Patch 10 adds a helper for the pmdp_invalidate() + smp_mb() pair used by
patches 7 and 9.

Note
===

1. x86, arm64 and powerpc already make GUP-fast reject an invalidated PMD,
   and sparc64 has no GUP-fast. 32-bit MIPS would not reject it, but it
   cannot have THP: _PAGE_HUGE makes PFN_PTE_SHIFT exceed PAGE_SHIFT, so
   the BUILD_BUG_ON() in arch_mm_preinit() fires, which is why Ingenic
   dropped huge pages in commit 69b686ddd579 ("MIPS: ingenic: Remove
   CPU_SUPPORTS_HUGEPAGES").

2. A follow-up patch to remove on-stack _pmd in PMD split code can get rid
   of the for-sparc64 _pmd initialization code.

3. LLMs (claude and codex) were used during patch development.

Link: https://lore.kernel.org/all/20261009165214.40212-2-kylebot@openai.com/ [1]
Link: https://lore.kernel.org/all/20261012-lazyfree-stable-fix-v2-1-6387d6e30063@nvidia.com/ [2]
Link: https://lore.kernel.org/all/20261015-riscv-gup-read-fix-v1-1-8cf7f2504029@nvidia.com/ [3]

Signed-off-by: Zi Yan <ziy@nvidia.com>
---
Changes in v3:
- Patch 1: "a concurrent zap or mremap" in the commit message (Lance).
- Patch 2: also list move_huge_pmd() in the pmdp_huge_get_and_clear()
  comment.
- Patch 4: added Fixes: ddc1729b07cc (Sashiko).
- Patch 7: call flush_cache_range() before pmdp_invalidate(), as the PTE
  path and set_pmd_migration_entry() do (Sashiko, Lance); say in the
  commit message that the PMD-level discard is currently disabled
  (Sashiko); "paired with try_grab_folio_fast()" in the barrier comment
  (Lorenzo).
- Patch 8: cite commit 984c0700854e (Liam).
- Patch 9: reworded the comments as suggested by Lorenzo.
- Patch 10: new. Add pmdp_invalidate_sync_gup_fast() for the
  pmdp_invalidate() + smp_mb() pair in patches 7 and 9 (Lance).
- Link to v2: https://patch.msgid.link/20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com

Changes in v2:
- Patch 1: new. Do not clear a device private PMD in
  set_pmd_migration_entry(), since a concurrent zap can skip the
  transient none PMD.
- Patch 2: cite riscv commit bdda2887cbf39 instead of its subject; added
  Usama's Acked-by.
- Patch 3: replaced "riscv: mm: don't let GUP-fast follow invalidated THP
  PMDs" with the standalone "riscv: mm: don't let GUP-fast follow entries
  without _PAGE_READ" [3], which also rejects execute-only and shadow
  stack entries (Sashiko); added Jisheng's Reviewed-by.
- Patch 4: revised the commit message.
- Patch 5: revised the commit message.
- Patch 6: move the decrement to pmd_set() instead of counting only valid
  huge PMDs: _PAGE_VALID is also the referenced bit (_PAGE_R), so v1
  dropped old THPs from the count.
- Patch 7: dropped the dependency note.
- Patch 8: call update_hiwater_rss() before the PMD-level discard, as the
  PTE path does (Sashiko).
- Patch 9: new. Use pmdp_invalidate() instead of clearing the PMD in
  UFFDIO_MOVE.
- Dropped the Assisted-by tags; Claude and Codex were used to analyze the
  code and review the patches.
- Link to v1: https://patch.msgid.link/20261015-anon_vma_uaf_fix-v1-0-7b977303b42b@nvidia.com

---
Kyle Zeng (1):
      mm/huge_memory: avoid transient none PMDs during lazyfree reclaim

Zi Yan (9):
      mm/migrate: do not clear device private entry in set_pmd_migration_entry()
      powerpc/book3s64/mm: don't count invalidated PMDs in page table check
      riscv: mm: don't let GUP-fast follow entries without _PAGE_READ
      LoongArch: mm: don't let GUP-fast follow invalidated THP PMDs
      s390/mm: always clear _SEGMENT_ENTRY_READ in pmdp_invalidate()
      sparc64: mm: fix thp_pte_count accounting around pmdp_invalidate()
      mm/rmap: re-enable discarding lazyfree THPs at PMD level
      userfaultfd: avoid transient none PMDs during UFFDIO_MOVE
      mm/huge_memory: add a helper to invalidate a PMD and sync with GUP-fast

 arch/loongarch/include/asm/pgtable.h         |  6 ++++
 arch/powerpc/include/asm/book3s/64/pgtable.h |  6 ++--
 arch/riscv/include/asm/pgtable.h             | 27 ++++++++++++++
 arch/s390/include/asm/pgtable.h              |  8 +++--
 arch/sparc/include/asm/pgtable_64.h          |  7 ++++
 arch/sparc/mm/tlb.c                          | 27 +++++++-------
 mm/huge_memory.c                             | 53 +++++++++++++++++++++-------
 mm/rmap.c                                    | 13 +++++++
 8 files changed, 118 insertions(+), 29 deletions(-)
---
base-commit: c6952260203fadee8e9f96c3f999f03b301d6f6d
change-id: 20261007-anon_vma_uaf_fix-e7accd1d2ee1

Best regards,
--  
Yan, Zi


