Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9CC1C606A325
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:13:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BPKXC7UC
Received: by kanga.kvack.org (Postfix)
	id 560F26B05B4; Mon, 30 Nov 2026 12:13:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 53CD76B05B5; Mon, 30 Nov 2026 12:13:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 427866B05B6; Mon, 30 Nov 2026 12:13:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CDBAE6B05B4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:13:37 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 6C0F2140B07
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:13:37 +0000 (UTC)
X-FDA: 85492432074.17.C1CA1BD
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010027.outbound.protection.outlook.com [52.101.46.27])
	by imf19.hostedemail.com (Postfix) with ESMTP id 7C9441A0013
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:13:34 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=BPKXC7UC;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf19.hostedemail.com: domain of ziy@nvidia.com designates 52.101.46.27 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796058814;
	b=gTmMNsx/32svyORNPVVxVyL8t0wNQ5p0feY4Km8H1UI9tfTlquj2PMw2GTTARPMoAZb3DW
	IhyQLNNqkrsG9oMvx7smPxR2a8X1Awim+Sj/D3lVvYWbcJvcnHLAFfazVtBcUdIAUY4/h2
	hzthSxZlCPzERL7qCn9omaDJYTqXc7Y=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796058814;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ep22+HI+7gq8BqxNkLEPm92lIgJ1vy34M/abwpY8bhw=;
	b=Pnq5wMaxZ/7DF6veqQQpcBKe6XqzUYG1c+OekKCD5rqQn7uooGhMHaq/b/7JI0skagE9RZ
	1DGHkR69donQeWyu+eY/72iFTzUlREeAa1EVQqb/XaHcfp/PMzKyNFgcXoINnfxNFcfod7
	kA0rKlAocjoBWOb0cpTM75iv363isyo=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=BPKXC7UC;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf19.hostedemail.com: domain of ziy@nvidia.com designates 52.101.46.27 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ksIguSTmrEoGwATLpMIuH4O+ZLXr1D2oymA/duYmPhL5r6HWgR44M8l/6/N5KVECIqW8NXMHD18jy9T5DldS9cFZ/cE7fSSZeBILO7SBa/IhVDwPG70fAYNS0+TRRVAKTpTBXbh5FRRtcyrUhry/sktQazmXC/i06DXQhZgawYYnt8+UOREz3oKmDdutRGYQc68netJ4bB/2d+7P6BNe18Urw/ZJ9BLGHT+Oz40hJZ3APjjXyHDi08rY31EkL2RVejNJnPBX3uCZtiaRyRLpNioGE2SFQJxtGFgbuuZJd8HN6+inN4uNKxR5hppCiumQjvBFbyyZm6TJlRovxQWEVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ep22+HI+7gq8BqxNkLEPm92lIgJ1vy34M/abwpY8bhw=;
 b=cWVxE8bckO7AAi4tfZAX15dJnsrIQ8W95j1d5KEgnmsLlGow5EFMEySJXKgtKvQFW3helTc36zddZrGjFA34HZczYRS7pAGkjYzb86FOcKuInJUDiWDT942O/ZfKfxdWoS3FJ/zvwLjxILAA7HZQcYfMfonSraDUlTTTkx/ANK5J2h9wSCwFXbRruDP4VD4QbDDNxm0WxO3X5S3aKefkNIH4oIjrzCoxaDkI5BctX7tSirYXNtINUC/4aPXfKE+jIRk2RuvZa0zSrmkXkvoBjtud8Y/NQecczJbAmb4XL19rbOf7geCBPUcNgWh4pglldF/B8cd2Zb6h6ykljAevwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ep22+HI+7gq8BqxNkLEPm92lIgJ1vy34M/abwpY8bhw=;
 b=BPKXC7UCEhN8f8gVV94qhcwi7irmJXimtCiIRCNXIIlBeRn74b5XUcTVTPaZIKQWEunrGGqDkb+VF1PvyI7yWF4/yccsOvRdGb64LWjLoFO0tp9BV78VUgaHnVdLPLV16MEL8vE0MNxALPItKVg0JFmBNYDte6UBviFZ+iuOR9fk2WVb3xIW5KTLLoBL4b7nrxyMJu3k3SM1Ues+a1Zo44I51L0Bkp1TG59VesoBhD84q7PmZJwMIZV0N39bUw5QNThNYi/uDgBmbbZFZ5jkDTpibMC48DWhLfXU1dsSgwyE8dDlsT8Hn0D1gr7zrhNzEbBDHSxq8rfGljMciI+aPw==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by IA1PR12MB6532.namprd12.prod.outlook.com (2603:10b6:208:3a3::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Mon, 30 Nov
 2026 17:13:22 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 17:13:22 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 12:13:18 -0500
Message-Id: <DN8PPHHJD1UW.6QK2948C97BN@nvidia.com>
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
Subject: Re: [PATCH 12/32] mm/khugepaged: check PMD support with the folios
 locked
Cc: <linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-cxl@vger.kernel.org>,
 <linux-rt-devel@lists.linux.dev>, "SJ Park" <sj@kernel.org>, "Chris Mason"
 <mason@kernel.org>, <stable@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-12-f66094116801@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-12-f66094116801@kernel.org>
X-ClientProxiedBy: BN9PR03CA0564.namprd03.prod.outlook.com
 (2603:10b6:408:138::29) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|IA1PR12MB6532:EE_
X-MS-Office365-Filtering-Correlation-Id: 9a286102-58e4-49b9-6e69-08df4f053c82
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|921020|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|18002099003|22082099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	PwSNK1gUZa9lzyRNt3ZnxUy4Mf7UZCAPM9Yf8RgomkScQ9bfQ5aqIi4aYydpLxHPKyX0kETtXRJXFZxvQF0ba75ooxunc9tyPlOF6xcAB21/59LryshGaUJxs6N4YZsv3R3Ees2ulNYuTfSYgQPPpOqcafu1xzbodrr4I34o3Wss3NQ7bRV6oKkrA8xo4HmTkAtpOWihGomqUOqtbcFqgHN5jJ74bwKlaylqEnmlPZSTLDo3RAIH4TyAya3PoqIa/wQXF8eO/5b5Sx/WEloGSHAunFP4t+/22GH0M2spmHrBBTaZ7WExzRoZ0iPHbyKNUJrsHgzMcE7pGwZRKVbKaDCOURhl55hXagQOEkKoVzTX43G2NBhO7roiFXeWwuJpSMuFJjipvpiopnka6rTjQYkRIhhUPiJw8lWZHyHxUrsypVt49SvsIBaNQxrP2tf8bSLbmtm/GXF3DBkZdOfWB9oZGz9LoKfGXF3izti6vfzVdv3cl7DPBBpMgp9Vy1oG1l+bGRKUac7CXbPi+P96nlCtFj5h3Vljq4KnFk4yl7kWbvWu9nK/I/2cHWtKMOFepSXOmXYZyQttm21NdxvJhY0t4NhT1Mnfu7SvyWNh+sZbFatqsbb5a0giFxzXZShWSMRCO5AmqPpeh+UFEPRz4kMRC4hMM2nREoO7U2YoPkU+32W/3wN1lYVXmJOU/4/kb/4F/L5J7e3pDc28qC1Mfg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(921020)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RTh4bVFqRjJXMzVNWDF4WEE3b0pKSmE2cHYwbTFYYjFuWkpRangraVV6bVlB?=
 =?utf-8?B?akN1c1dsV3dHNEx6QlZjK0xtNHI4VzR6U1d3YmpWREllRmxKc3F4S3U4czdt?=
 =?utf-8?B?TVJjc2FnQkJSWTZEbG1sV3QveUtQeUcwSVo0YkQ4aWdTL1pMa3V1YmZaeW9s?=
 =?utf-8?B?Y1VlUDE2MW9jVE1LVmZ6em5HRXdFQTcxQzJVbTRicnFPUW4vOUF1cktxS1Nx?=
 =?utf-8?B?dVI2MU14S3ZMdHVKSGVnbXVTb0xSUlNPdytSL2N2R2FFOUl6bmlVSWtCdEdY?=
 =?utf-8?B?Q2lpeHlhSVhjcVVTNndKd2hyTkhEWnhPTDZEVnJUYnJFdWhlbTdpZE1DWjI3?=
 =?utf-8?B?VHhydlRGRGdmcTRmMFM4UnJEaGZtL2VIb01Fb1dDd1pHY245QnU2cVRDOXc2?=
 =?utf-8?B?QTFXQTQreGNZZSsrT3JMU2lQQWZuNjRhbTVNV01UdUhhcC9NSUVHMWlvVkIv?=
 =?utf-8?B?MElYcUxrL2szaDRtNHV3a3R2bHllbDU4Y3plRjA1S0xOSHVNalBSVmdSRElk?=
 =?utf-8?B?ampqQm9VNGVlOHprWGZJUUx6ZE5RTUV2Y2VTSzNoRWQ4VDVBa3BTSWFraWox?=
 =?utf-8?B?SDNNTGdnejBUdUcvMDhrOUZnenpxSldxcU1YMXhCdWVtcXBZR0daVG5GVXV4?=
 =?utf-8?B?MzBtMkNCOGQ0aDRwUjVLbm41VEdjSzJkT25aTXpSczNVMFFpK2xOSUdvY01z?=
 =?utf-8?B?TEl1SVozRVMvZUJUdlpMeEhxSWZ1UDVyZGwzMG8vZUVBVlhtMU9rSERGTTdY?=
 =?utf-8?B?NktnajEvV2FRdWlKSDFFRG9NUE0vUUd3TWM0bE50TFhvcjVUUU9waytGcS8y?=
 =?utf-8?B?bTlRTHdNMmVCa2VZLzgycnpqSE5YVnRxQmg1a2FvT3NsN3k2SmRucjZkMVRD?=
 =?utf-8?B?cEl4WjdOOFhBZzlRS3g5RVhITHJHeU9jekJnaUlHcm1ieDlMalRHN05YS1NB?=
 =?utf-8?B?c1hIYUt3Mlk4VWY4aXZ2VkM0SDVTUTM5emxXbVU0MGw0dXgxSFkzenVpc0pp?=
 =?utf-8?B?Q3Q1dUI1K0xNbTlGQ1FHanVDWWcyMDdYa0dSRFZBVWNhSkU3MlNPK2ZzSG42?=
 =?utf-8?B?Y0Z4YjQ1ajdQZXk4Y2VrZEZLdE5wRGk2Z010ckp5TW9RbWFKVmZ3OGFsT0Fs?=
 =?utf-8?B?a1V2UTFSeUtYWEl4QVFGbHNRNnh5RWFzamhVZHoxWEtuL3F5bG9sb2xJWEUv?=
 =?utf-8?B?SlZ1dVVuV3cvRm5ZazhPbHh0Y2RSakVOK2J0ek8vVjZFa213RTVvb201S3ds?=
 =?utf-8?B?eWdJd3hZZWU1akV1OVJNT3ROWkl3Z0crOEo1cHZ1ZFh4a1hRSW1KT0FYMDZu?=
 =?utf-8?B?SkQrV3hmUnZVYnh5R1k5UUxhc0JPUjJsVTlicDh0cUZJbmFrZ25pL0U0ZnJr?=
 =?utf-8?B?eW40U0wyVEM3U2VsNWlCTjBNdnVGeHNlbzdnWm9kQlNtZVNBamV5eTErc2Yx?=
 =?utf-8?B?Y1VHem9UZytpb2ZGaWlBdEZLUE44c2hsS2hhcHVzQnBrZXNRSnFrV1ZiK3li?=
 =?utf-8?B?TjVFczJTU1JqaGd1clgrWFFmUCtBRGdvZ0NqSXpRK2NEbDBMWVpuSjVJZnhJ?=
 =?utf-8?B?c1czZlhIWCtyTVIrczQ3SDM5ZFg5L2JkMnJWZ0xnMG1OV3phVjQwQmZHWTJE?=
 =?utf-8?B?ZmJMYUNVOHVWT2hST2hDTllNODZpemg5NUt5czhrQlJNQWhwTitVNngrN2Zl?=
 =?utf-8?B?UlpOVVM5aitTTUZDdG1hMS9wa2RCbVFFZUZCU1ZCekRpNGhBd2pWakJiOWkx?=
 =?utf-8?B?ODYydWZ5dWo4dThRcW50TmdmRVlCMmJTb1FUWC9JS09KUzVGeWJGdWt1NTJN?=
 =?utf-8?B?bFcrWngvSU4yL0xGMFQwMXpLeTF1ZS9ycEViSzFyejhBb0wzVTdXUkk0bkhl?=
 =?utf-8?B?Z2RsVisrc3JYeEtWTVYzR045TFF4NWtvckhpMzZjNkJoK0JRZ3JvYlA4RUUv?=
 =?utf-8?B?bG9JSEVPcTYyMmc4UjhpZ3RXSm1oVktqNFZUajRpWmxIeUg2OVdtU0xaT0M1?=
 =?utf-8?B?b1JOWmNJanVOWVdNaW5ZV0tMTENYai9GejJIODJYelg4TlJrL0ZpUytTQ09m?=
 =?utf-8?B?cGxwOWk5SENmTUlNVThqWEZhNlIvOXpSYllSUzVEdERVYTQ2N254bTY4Z1pW?=
 =?utf-8?B?aVNjWHlyWG5ZMTAydnRYTzdTWWFjTmh4Qjh1cTVkNG1tS21HczE3UEo3bHhr?=
 =?utf-8?B?U1FuZ2Q2NkNQK24wSzNDS3RYRnMwTTJPM2tRVyszcTlFNTJTMkYvNnIrbjRv?=
 =?utf-8?B?SkRTTTJnQlNIM1ArVWp0dFJDZTlBZjhFYnFHTVVneW16bEFNVmZsSnl6RHpP?=
 =?utf-8?Q?/kp0aFtTaRmO3tr86E?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a286102-58e4-49b9-6e69-08df4f053c82
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:13:21.9572
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qUQtYo60FFfez4nk98EAVKruHdRnaPLn2M0Gd7GlJliw7ZY7dZ1xbfYq8rFhTuyw
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6532
X-Stat-Signature: y7cu7x8f3cx4wxaez3eazhh5jab4tsme
X-Rspamd-Queue-Id: 7C9441A0013
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796058814-795544
X-HE-Meta: U2FsdGVkX1/cr5r10dViXJVHFo6YLQ13HjQwc+ceOPuj8xI5IzOVTTazYG4z7GAtVxH5rMbmtwnkpMU6G41IfrOGA8B/P38YyQgyIy0e9EszLDXPlWyCmtI0GDetlurMLJ+kRpUdVsSYpHdL6uva5aRo0A2902bUxANqkRRbFrCGqMtxT+XofqNA5/1aYZIMVw0gbyJg3SJVLodT6qedyB5seuNHwiZ0GYLLL9HYscO4DGAdZRYrhnSESUsd717g1aPMcBbBheXDMJcZ6bqKFI0t+kFdByEhF/oW5v7YfTG2V3LxCnuaw7oroC1ZfByo81xrO9qFjDm0kcHrdZcMOiKZo0tjYPkMeUCwSgzm+SnlQc36s/PSu5lv4/LCW+BFsvNkQaTDxnsEQYqdrZiTyqRVd639FiaR/HAnVPtb3db2/k89xnNbpqMZ4dKgRIbp4pzaOY1OgxTA4x12LbF9VGOZ9Y8T/ECe0C10XnwRmhrorxQRp7sTRKpWC8gbje5TOIwTLYRz5pY/aBo3nTn6+bWSZHEnT8lLbxI1G3HeH7eeqwiRGN/SUlvXo+e8TaRA/YTVQJtaMofmGtdgp6i/Dg6WByxoQpNRzCCzNLgoMe4zcR0aDbZt37FfCyxkOIHrlDwvFoujj4UYJX2MxTvDnKUDgrv4SaJqrZsWETbL5qtjjqjahcbia52zR3S3aVKaSZH3Vw1Uk4tdag//ubjFCjaq/W6F0QSHMJMn152kzMZ7RJOvc7L0oVOGmFUJbPMx/Uy+UyZDf+6Y5zda9e4YeZfE6jq1/bSslAhViUWmZyG66dEtrcwr6UtLkXNY/9Vxiv1icP9JGad6iJvD/rVyi509WvJKW1xYZhnK3is2vIzlchgiAG8UAvDN+hBshXycM2ShWfu9VRnEOby2uj/f1rfX3ndv6Q2q8XnXkD5eCyyoz5w8vHd8mUZBuTZW8SrQuVDUoJqRZ4ZaEukBXul
 ZZ01Sn8E
 qJsu9URRoEMiOGiKmT+kQKX1uKZ6uy0nrmiStgjveVWD/XDTeyFB3MqB5q1X8DMJNTD56WJU2mUukizcOG8dQ4iUJETwqZORjF9C8ozt6NqMhamWt/rTf4tDiwB6G0d8m1ePtBbtBc0vJfeDsyse5dxnCAlkiMez9Oecn5uC3fikF1L/IzzPS2HxjAkpdCeas0tMXMQsiPlO0n1xM5NALp80/LVMAXq9ozKPoU9PWwSAw+5B2JyJT8jILAhpysua5AQ2JHtmlsTpJBk0c19cue+XVaYfZHRY5NOPHLguGoaB/L39ccMI2GKrNJsWRkhJJ1maR3J3rcrfIjZbGzqkucCNBRPQ70fA9IKPjUA0/xDB/FtpqNWin9LSh17RJm7HkjaxPRNI8LeZCy98dj73SQXTSeUA/GEV0TBQNB4cVDSCKc8QpDJVF8HoGGZ4QFKO4xRVN8q5ffz/oEC1TbZ6WEqAzxrbCnp6MuHRuUYFt2vdj+qgs6ZIhxeIAQC7GD47TWQuySklv6nP7r6lrjPIdlgE/rjl98TYopzLAtBYss+2IrcC5c3EO700NKSeNNkqxJwKmX0eN/wKL3BX7nqWdmfCx7ETg/Z8wkMAzjchwK+rsRgj4jtcnWV1F5Ky1AJ5ZzFXX4phYkX83j6rWss0SHnouAOfRj2ofTonf+PIsJmLHNG+s7gq2HCBb0KeVqNwCMEfRURm4l8avSu5ESVQX/Y+9UU93CVkpZMsgBy2Uyrn06yjC1NSoXng9mB7r45wELLoC2jL2dEkFIR78S7ug/cx+/IwFDZoK6MZtTEgwi6ePclZ+t5Cc1lLnIQ==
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
> A collapse that races with chattr +j on an ext4 file can store a PMD
> folio in a mapping whose maximum folio order no longer allows it, as
> the maximum folio order can change once the page cache is empty.
>
> ext4_change_inode_journal_flag() empties the page cache and then lowers
> the maximum folio order under the invalidate_lock. But collapsing only
> checks early, in file_thp_enabled() under the mmap_lock, and
> collapse_file() merely has a VM_WARN_ON_ONCE() that the same race
> triggers:
>
>     madvise_collapse()                ext4_change_inode_journal_flag()
>     =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D               =
 =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D
>     mmap_read_lock()
>     file_thp_enabled()
>     mmap_read_unlock()
>                                       filemap_invalidate_lock()
>                                       truncate_pagecache()
>                                       ext4_set_inode_mapping_order()
>                                       filemap_invalidate_unlock()
>     collapse_file()
>       page_cache_sync_readahead()
>       xas_store(new_folio)
>
> Consequently, on a nodelalloc mount, a write fault on that PMD folio runs
> out of journal credits, resulting in SIGBUS and an ext4 file system error=
.
>
> Let's fix it by checking again once we have the page cache folios locked,
> stabilizing the maximum supported folio order. A MADV_COLLAPSE that loses
> the race now fails with -EINVAL, like one that starts after the chattr.
>
> This has low urgency, as chattr +j requires CAP_SYS_RESOURCE.
>
> Fixes: 8a088263a097 ("mm/huge_memory: remove READ_ONLY_THP_FOR_FS from fi=
le_thp_enabled()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: rework code; adjust comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/khugepaged.c | 26 ++++++++++++++++----------
>  1 file changed, 16 insertions(+), 10 deletions(-)
>

LGTM.

Reviewed-by: Zi Yan <ziy@nvidia.com>


--=20
Best Regards,
Yan, Zi


