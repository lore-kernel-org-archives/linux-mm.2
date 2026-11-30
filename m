Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 61833606A333
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bQrxQLpz
Received: by kanga.kvack.org (Postfix)
	id 5AE086B05B1; Mon, 30 Nov 2026 12:12:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 584156B05B2; Mon, 30 Nov 2026 12:12:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4732E6B05B3; Mon, 30 Nov 2026 12:12:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0FFB26B05B1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:12:36 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 21DFC140AFF
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:12:34 +0000 (UTC)
X-FDA: 85492429428.21.5675940
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010036.outbound.protection.outlook.com [40.93.198.36])
	by imf16.hostedemail.com (Postfix) with ESMTP id 26499180016
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:12:30 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=bQrxQLpz;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf16.hostedemail.com: domain of ziy@nvidia.com designates 40.93.198.36 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796058751;
	b=yP3Pj6U8f3Dv84bbDpHrqfsM3o8zJeOHE8589E3u3oge2Gi8lRXx87nYlpV5Se4/EozGHv
	QkzJENPKRGEVMmSNaTiENbRd6B7/R0BvailUqZvBBgQSTd2aMSTcHPgqJ2H1g6z/etuiDu
	vZW3AU1AyBfSU8do3Am/gRHZUtwgqd0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796058751;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FO2uvNuqCO15xZEuaoisqtMSCuK0mCeY1sp98yDTM1c=;
	b=69cNzCpP4BD/PcXA62wEgTgzYLIuIjUeh1qEbfUR1yZZI1qmm8V/ZBUasah++sq6G1jtxo
	BJkqfuZVckLCb5VHx5DYAoyflK03DwZSE2mmlg86RkqIxfVwUDZxKuH0YP4mvCGtPPjbUf
	I2b7O3yrLDibzf34qfFHj+Eb8kPB2wQ=
ARC-Authentication-Results: i=2;
	imf16.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=bQrxQLpz;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf16.hostedemail.com: domain of ziy@nvidia.com designates 40.93.198.36 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T9aNOL03JV1cpIA0w0YXpVjmNCJYBUw9yDro6GC5NbCkrTA1g3upmBnl4p37z4rznHkDlQAMp2MGyP0xf1OXjMeMvIogpqNz3Cmrb6872rroQXxCscBrgneZ6jeCXNInsxoW2YhsYXGyTIkPRoRHVvqQtVLJp1si5tR3Vanv47J0CI38fJG+ROcJ7fZJCzuDbraROyZYfOLCssU6NoxHBa8rStKLJoTBOgacm/TR51PP0WvxgQEwtZCX15iK0YKJHNfEc6H0Y7eoLHgD3lVjM3bFy4StKWC/YYrfs3vg5x3PeEvQIPN3LMHNqAX+yLmwaarnws0IVvws7Nv425V9Gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FO2uvNuqCO15xZEuaoisqtMSCuK0mCeY1sp98yDTM1c=;
 b=SKb6fC775N7M7d2ZIfHAt1YxnzmnRHXEmhW3IPJvrONeylKbo8xLnU9fLhvjUSfyK9SfephKkVxwJvNgSkDxOT52XyJSQXy0hngVP3Yt6JFVHNJnmQ1zRkGn1ZC/H52XDOCp2BkFohLWsJRrcj5uqL9XrrJmb+CBmH3hGoqlfVgq6R0akwyXdbCQfozq1s7kG0WGDY95C29k4SIMyN4YEtscti3v/xs6lmLL0+dYgiBydHrePntm4Hb9RtsL0BlADJr5OXvSO6kAJ/ul/qhMONVPU14karhSVMg9B9x0vrFz0W77rfP9LDmCJEgYGFLaYKCcXtswNUXGp8sUM02bRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FO2uvNuqCO15xZEuaoisqtMSCuK0mCeY1sp98yDTM1c=;
 b=bQrxQLpz959VmMBwFi3NInG3Qu/pmDuviVnE3bmtIByFoEPekkxG/6E+aiREJ5yRvZZKuX0FsjVFIgpj07kXt3B9OP43Z53l438k9cFqrgHe0pWsTuE64u+6AEfk7MV8Tqrlk79D+bLxORO/dz5OFn0mVl+LqkG9FNPVqghrt/PNaZ66Bh8VJDbstdDSYmfp/jc3gJ5Meix0xvsky92JlxJZZg9EaNbtnxTBj40H8ySkODlpN+Vqq20BJzobRkYnvl9KD0BF7YgAII8rnS18TuGRQUx0UsK8TmKkJE1lplLmHjFLgJH8u9YLEVDzgy3qohyAsydp18pT7jZ0ebheeQ==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by IA1PR12MB6532.namprd12.prod.outlook.com (2603:10b6:208:3a3::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Mon, 30 Nov
 2026 17:12:15 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 17:12:14 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 12:12:10 -0500
Message-Id: <DN8POM5PSWBH.2W7B5GYSZVE1T@nvidia.com>
Cc: <linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-cxl@vger.kernel.org>,
 <linux-rt-devel@lists.linux.dev>, "SJ Park" <sj@kernel.org>, "Chris Mason"
 <mason@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>, "Hugh Dickins"
 <hughd@google.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Mike Rapoport" <rppt@kernel.org>,
 "Peter Xu" <peterx@redhat.com>, "Michal Hocko" <mhocko@suse.com>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Manfred Spraul" <manfred@colorfullife.com>,
 "Davidlohr Bueso" <dave@stgolabs.net>, "Cyrill Gorcunov"
 <gorcunov@gmail.com>, "Liam R. Howlett" <liam@infradead.org>, "Nico Pache"
 <nico.pache@linux.dev>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev Jain"
 <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance Yang"
 <lance.yang@linux.dev>, "Usama Arif" <usama.arif@linux.dev>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Rik van Riel" <riel@surriel.com>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Harry Yoo" <harry@kernel.org>, "Jann Horn"
 <jannh@google.com>, "Yang Shi" <shy828301@gmail.com>, "Zach O'Keefe"
 <zokeefe@google.com>, "Song Liu" <song@kernel.org>, "David Stevens"
 <stevensd@chromium.org>, "Kefeng Wang" <wangkefeng.wang@huawei.com>, "Alex
 Williamson" <alex@shazbot.org>, "Suren Baghdasaryan" <surenb@google.com>,
 "Dave Jiang" <dave.jiang@intel.com>, "Matthew Wilcox"
 <willy@infradead.org>, "Miaohe Lin" <linmiaohe@huawei.com>, "David
 Rientjes" <rientjes@google.com>, "Shakeel Butt" <shakeel.butt@linux.dev>,
 "Jan Kara" <jack@suse.cz>, "Mel Gorman" <mgorman@suse.de>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "John Hubbard" <jhubbard@nvidia.com>, "Gerd
 Hoffmann" <kraxel@redhat.com>, "Vivek Kasireddy"
 <vivek.kasireddy@intel.com>, "Dave Airlie" <airlied@redhat.com>, "Matthew
 Brost" <matthew.brost@intel.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>,
 "Byungchul Park" <byungchul@sk.com>, "Gregory Price" <gourry@gourry.net>,
 "Ying Huang" <ying.huang@linux.alibaba.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Hagen Paul Pfeifer" <hagen@jauu.net>, "James
 Bottomley" <James.Bottomley@HansenPartnership.com>, "Felix Kuehling"
 <Felix.Kuehling@amd.com>, "Alex Sierra" <alex.sierra@amd.com>, "Balbir
 Singh" <balbirs@nvidia.com>, "Kairui Song" <kasong@tencent.com>, "Qi Zheng"
 <qi.zheng@linux.dev>, "Axel Rasmussen" <axelrasmussen@google.com>, "Yuanchu
 Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, "Baoquan He"
 <baoquan.he@linux.dev>, "Oscar Salvador" <osalvador@suse.de>, "Muchun Song"
 <muchun.song@linux.dev>, "Dan Williams" <djbw@kernel.org>, "Rakie Kim"
 <rakie.kim@sk.com>, "Hao Li" <hao.li@linux.dev>, "Christoph Lameter"
 <cl@gentwo.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Sebastian
 Andrzej Siewior" <bigeasy@linutronix.de>, "Clark Williams"
 <clrkwllms@kernel.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Alexei
 Starovoitov" <ast@kernel.org>, "Xu Xin" <xu.xin@linux.dev>, "Chengming
 Zhou" <chengming.zhou@linux.dev>, "Shivank Garg" <shivankg@amd.com>
From: "Zi Yan" <ziy@nvidia.com>
Subject: Re: [PATCH 11/32] mm/khugepaged: store new folio before adding it
 to LRU
X-Mailer: aerc 0.22.0
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-11-f66094116801@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-11-f66094116801@kernel.org>
X-ClientProxiedBy: YQBPR01CA0145.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:7e::6) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|IA1PR12MB6532:EE_
X-MS-Office365-Filtering-Correlation-Id: 8b10f858-8f3e-4907-9eae-08df4f051475
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|921020|10067099003|56012099006|261102123227099003|261026121527099003|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|18002099003|22082099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	7fiqlhzAB47kRzFIb0m3ZI/zA/dZhhLsbl1I0CTm1v1smihzhDHTkPSU5RvVyDJb+136I/rp6+eU6KjFTNBx9dA5PmBQdb0g9fFt7TeSx90JWCQ6SvIFaphWJg2I0ijM86QpxH73KvmXXe2yfjLGaVRG0z5nJSOQPW9GkYKBcJFQ6i2P4K50fqpFRvxwr+NT5c+e35QGkwTl3GtqWmKsgJin0aFgnMj0a+95QG3uXSPo3SEPuIDzXAYKonQE1LOamvdN2ydeTF0sFyES3uTcTnG5B54cSsXk6gWnRpMNcJFgo/LozaVyq/uurCcAipYKz+Y4d/TShS/gKJsc7JS+aj0kjJYipfdDt8VnvAhpJdiCX4OwG3diILh7YuE9X7FFjQJKnXDCczq8sRpbIn2Iyb8LJeNbgfLuW9mbj/7HmyPYBbYhgRVPTENw6YNT0V0Ha7mv4Y92s1NwK5ldk0MJysVbhOafALWe/dSHFMMgt5bH3y4bcGQiU/TcqIsCXKzlCgTNK080dbhiIfcdyXXPEcUmCAvoExSEx/OWVxVeqeqOrnDL/X7xUNZUFDpESMMwK6NBQwuxhWJzzbZRtwTuj8LL85ro2eKBR7sPvvd7TDIe3AuuyOijCbEB0XSYf3KsfIRjmFrrCxHgCRLjohCPga+ULBM9TSHya6p3L1l9yaMjwVBxpPknphUfey80C4pA/4c6N6KOh8Rp3HtId43UOg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(921020)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NlgwcWcrYW53YmtNVzF3YW1KZUpvNldwWHRpOVVPUlI0YmZEcWpSYlQ2K2wy?=
 =?utf-8?B?SE1PdmVZZm51REh5Uno1S0ZwckxQc0UrWWhzb1NnZVFidUxJV0xjMlFtS3pL?=
 =?utf-8?B?NnJKSmNUNCtFZ0hHYVRrWngwK3cycUk1YjFaZkU2bTFyQXYxcXBxL1Myb2RB?=
 =?utf-8?B?aHVaeG1uOEd3aVY1RkcvNVBTQklGaGxTNndmRE9NVVN4V1NTTFNZK0JRUzZj?=
 =?utf-8?B?bDBtVDYwYnFybEcrM1V0M0I4Znk3cGk5Q29lTlVhazBwNHRWMEpCWTROZjVR?=
 =?utf-8?B?d24xYjB1M1JPMWFJTEZ0Qk45VEZiekdmT2hOekthNVc5Q2t5Z2lWa1E3SkQ1?=
 =?utf-8?B?Y2x0VTkrNCtJTVVXeXZHWmtNMmVjM1lJSE1PL25jTzNqdGMvQ0ZJYUp2eWZJ?=
 =?utf-8?B?aU14OFVYbUVzQWk1eFZ4cUVsQzBySFlFYUY5cVdBekt0TVVDMngyUlkvOWVw?=
 =?utf-8?B?SzV2QlY3L3U4RXRCQi9xck5neG55akxxL3IrbWVSYW9VM2VRK2k3NmtIczFZ?=
 =?utf-8?B?MmVad1V5UHlEMndRS0V0TTFyMGNEZjIzYzdyWjlDWWt2aWJrNGdFOHdta2dj?=
 =?utf-8?B?TUlZc2tPTjlaTk9XamdRVU1TeFNoaUhjaWowYUR4Um1TcGNhRFBXS2NNUGxa?=
 =?utf-8?B?ckg4c1NkcnkvOHRTTEJmckhnYkNsQmFONUZreStxbU8vRXZYb3dzdVRNWlcr?=
 =?utf-8?B?NXR1R013Qk02QnVRd0FwZE00OW5VUmtzSG1nM0lscjlMMmtvWlRHckxJQnk0?=
 =?utf-8?B?QjllcW1XbXhzMHlITFljOHVnNWxZMjlMbXJoZit1VUcrcnBoZS9IUmFLSG5t?=
 =?utf-8?B?clN4aDhkcHRBSmYyandMQ2htM0pWU1h5Mi9zUGM0REdpWDRQTU5RNWwzYjZ5?=
 =?utf-8?B?elhjRlV0NWxmZVRGbENvcDhGNWFneGhuK0h4ME9XdUE4K2JnNXhoN2IySnBi?=
 =?utf-8?B?MmNHRjRKMHBBNEh1MUErNEtLaEs2cVFQNnBpQ1lnUTdUVFUvTTZXVHRkbDNF?=
 =?utf-8?B?djlNejgrSk9NR1RNRE8zZWJiUlN4dDZaMVFaRXR6MmFiQ015VXFkUzZMZ2Jz?=
 =?utf-8?B?RFV6OFRwKzhpWmhCSW9LTVo2U09hT3FSRmxlUFVTNE5lelFJNVlEaVh1Vk5J?=
 =?utf-8?B?K1phcHo1TmM5MGRkWExrS0hjOVUwSVRUd2pzeWlqQWtsbXRTbXoxcjFuYWNH?=
 =?utf-8?B?cHNQZ2dTRGM2MG8yOC9HcVNEVmdTWi9NOE1HQWp3aTdsMDFXVTkyN0FNUzJ1?=
 =?utf-8?B?eG5rWjE0WlpnaFJBYWkxL2ZEYVFRZnJCalNxalVrUVR1cEdYMFJtdGtsSEJX?=
 =?utf-8?B?NlVvYUxYclM3NWtLaUJwNEVJY0lHaXAvYW54ZzFsdzA0NTkvei9LdDVSMEhw?=
 =?utf-8?B?dDV6U01WUlg0VHNBeUZleURVZXMrN0RiUzhncW5sejFTU3ZTSTdSQjhqR1k3?=
 =?utf-8?B?RzlKWFdFanppR1Y2cGpWRGFmK3N3TE9vNUdCQWZKVDdjK2IyZDRkM0toT0Y5?=
 =?utf-8?B?d2lJc0pxWW9ZTm1zNmVFUFJxVEhxQk5sTlNWK2pOV203QjN5VEgxSmNjNWkv?=
 =?utf-8?B?NHd5QU92dEtjblpKYVN1MFlBNFUzK0lNU2dLUGplMVZqOEV4dEMvWVZpZXVP?=
 =?utf-8?B?STAyYnl0VTRMOGM4NmxSNmlBSW1FZ2xVV1dDWWkxZzAzcnl3UHB6elkxOHVL?=
 =?utf-8?B?Q2RvVmgzdmx2WGRVOWM4b3NVK29Gd1BsY1pFakQxUFRvclNkTVpBbG5aMXI4?=
 =?utf-8?B?MDJSK2poU0kweVJiY2pRV1ZrdWM4RGVmMy8xbWlVTEcyOGFTWHNtOXJSTVYz?=
 =?utf-8?B?UzBkTjdYUVV4aEcwOTJmb0x1NUNQcmxMMjF3dmo2WTgvYWlVY3g0Vk1lN2x4?=
 =?utf-8?B?a2Q2b3NDZ08xM2tWMFM5SFVXWnVTNE45NlpFY2JTZSsrNDZGRlV4ZW9rWUFv?=
 =?utf-8?B?Znk3ZFV2Y2lSZ2dEM05RMlVZbTQzcjUwbkcxdVhuSGRQYlc2RVJRTWg1Nzda?=
 =?utf-8?B?eCtIaFplUUM2dTduNlpCUzI5K21IUnVpTUhmWHA5UVllcm9WcTdmekg3TnB0?=
 =?utf-8?B?dTIyUFR4a3RVeWJlMk9lV1dYSHdNbE4wZGVJT0VyVEU2cGhZdWRwTzdFQ1Zl?=
 =?utf-8?B?MVFScGhMTm94ZnRCOHZYVVZHRUVKOEJ3QUJvOHlWNEpaczB1MzQydDlNU2xy?=
 =?utf-8?B?MGRkKzBOMzVvaGN6MGxicUFZZ0I5cWtEVXVIUzdqRVVRbG9qRWo0c2ZTMkNz?=
 =?utf-8?B?SzBUVDZHZU5saDYxUkcrOFlDS0hocExqMDEvM1Q1cnlhSC9jdjFVcEUreW1F?=
 =?utf-8?Q?CMKZdqnKzwdF5fKgwy?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b10f858-8f3e-4907-9eae-08df4f051475
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:12:14.7968
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZgdHLZ/AEELatMm6YPUHqvLsKyP7TNob3h24DYsezGoAfg2qKWJwRWl78b2hCWXv
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6532
X-Rspam-User:
X-Stat-Signature: 9id1nmaxke4egnmbc7rz3g4wdy4us146
X-Rspamd-Queue-Id: 26499180016
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796058750-312679
X-HE-Meta: U2FsdGVkX1/m1AxqMXI3PPlNTzb2EL/4mvWAHcDidKMZYVb5nKxv5y4VN0xOCEIXfZC52rD+Q5cFEa0l7dVHbRVT09kPqLcU2JHkbNlczkYbfyf6BtjdBi65s8WNRqIL0XL8MxyX3GLChpbyOIey0/QaWF5Q5LeDqCktJrwbWxAM+soSGgZtMX/ojF1m/C00O26TONg9FSjpteuzbiQq1EYAPpaDU5ZRz6FfzRw6/BC6/fvBCcnc4UoI5FmP+tplLrOyZemjFXno9dG31BoirjgN7jNLwm6qZVCxz3J5pKvi41HoQl2gQW2O4F2CZ+fTcpQPfCWKmIuGOxV3lp8cJinNHr+jaCwVpWEvTesS6O3Oz4f/xW3gCazo7jkrO7JJcgq5y7JwUZjY1Mr/M//lAUJ5FKTfJCbpqYNJyaT9mWjyiwJldFbkYZJHkutS17xYSHOkDpiOJT0/sjJPNr6UsV5vM9GYwf8BjEOc92RGKcR1ioP1k08801FZxmX8ZCK23yeQJzERM22hMUKbAGnLDc1QnhltkwRDNTDLe5K05hYPCvzQYnaeJP8jXr4DwGffP3CTZ5cmtEibt8RaObVznarR2RsLASl+jokyajM49EZFWpDsyG9QDctJNEZm3kIDcfnGOQLEX8ekj/dYDCttg+DKwLCUTWvhWW4Az0dUC/DjvT6Pbu8pGVMIunPfbWQnqSqit9T1KizAykWPjJlKXswbagiFT/gUKYa16H3mHifQHKvoSMbI8T4SmSro1ErmfZTW1epkLVA5D3NIBaBGMzHT/dlF3kDzCZYkuY3lRP6JfcQKA1K8jeyQiAzqg0U9RZftWM5dxDg/CvmY4rPjWE0BFE5wBZ4rv2xG7uk+QI7Tq51d19mV22Cxeh8qwwlSVJKwcQdPFhsL1h96P06IBw6zRdtV5NV3+Eb04xmpoHWIYHCeTmKWk8gvsbEI+qcGPN2tMRmugYvdy7HbPbF
 bazMPLA4
 FmHpdc7WZ0DaLDTXHSEnV2hz4IFh3ZonYSInQhhz8OMFEPtoUKJAtaliQ49Im9yuIKlrr4kmK+7dQ9GOhQH3OVTmCRbzNqEyYvU+jZt2EkOd8y1aRQ1UsOnE+IZ4xwJv/+J/44w8GtsHyeVWL3cSvv6R1D7JTU99wVjioRD3yPPc8LXyNUyax8zZDLS2ZB8QutV8ZH7Qv9YHTwSO0Q7WWkA9kLU9LfG4K3MmkPyf5B0RphcpsQoAihhhuEd5gf4dO1r79VCzLkqxhfXl4HLhOTEFXf1M494yfviGo2yUgElJ/46yN1sSl7hyclJfa0zn4bg8SOekACHt4UVrTuXvQhbRFh3TO/vUZl1C7rBOYBTM0t0gKtia/OUj46WWbak6hn6+2CYIR7dIBzT8dOpzex2hki9tISX9J49vsTGVrBRVioL3rVZgPmHbBduN5SpvUL7gQQQYiEt4RdkRSH9K8PpQm57Mg2xgRlrj2M8O1OsUA0I6Kpg6qpiL4CLNMTa7jnXT+MGDERCcNi9RtnGiD0Yf+92JJw4r6/Nky7nj6gkV6fF0JMryVyMbTzzDR89Vdg8J48oWZHPQ2idkVMBzGxLwKzAFO1yrUHPplCnfxQskOZ3WJ19Jq1EioJ6hEY5FU3TojfQg+EoVXij7GmFt94ZZMSQOfojlIVpujBuVjyufiBqk6NMy8DB06ln0iE1jmwvHlgaowj6Uv8FQvNNBlIBx3CE64mjHH0276zNIcDeuZZ5+n2DM9YZY1Gw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun Nov 29, 2026 at 5:06 AM EST, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
>
> collapse_file() adds the new folio to the LRU before adding it to the
> page cache. If SHM_LOCKed, the folio will be added to the unevictable
> LRU. A concurrent SHM_UNLOCK walks the page cache to make all folios
> evictable again, and can miss the new folio:
>
>     collapse_file()                  SHM_UNLOCK
>     =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D                  =3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D
>     folio_add_lru(new_folio)
>       /* unevictable */
>                                      shmem_unlock_mapping()
>                                        /* misses new_folio */
>     xas_store(&xas, new_folio)
>
> Consequently, if SHM_UNLOCK races with a collapse in a SHM_LOCKed SysV
> shared memory segment, the new folio can get stranded on the unevictable
> LRU.
>
> Let's improve it by adding the new folio to the LRU only after adding it
> to the page cache.
>
> There is a more fundamental race that must be sorted out to fix this
> completely: check_move_unevictable_folios() skips folios that are not on
> the LRU without taking the lruvec lock, while lru_add() checks evictabili=
ty
> before marking the folio as being on the LRU. That affects all folios tha=
t
> are added to the LRU, and requires a more generic fix.
>
> This has low urgency, as it only strands a folio on the unevictable LRU.
> No need to CC stable.
>
> Fixes: a2e17cc2efc7 ("mm/khugepaged: maintain page cache uptodate flag")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify description and comment ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/khugepaged.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>

Makes sense.

Reviewed-by: Zi Yan <ziy@nvidia.com>



--=20
Best Regards,
Yan, Zi


