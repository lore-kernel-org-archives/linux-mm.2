Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A180B606A335
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 15:12:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=ivcW8x+B
Received: by kanga.kvack.org (Postfix)
	id C09616B05DC; Mon,  7 Dec 2026 10:12:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BB9EF6B05DD; Mon,  7 Dec 2026 10:12:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ACF7C6B05DE; Mon,  7 Dec 2026 10:12:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8B6056B05DC
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:12:07 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E3BD01C3BEB
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:12:06 +0000 (UTC)
X-FDA: 85517527452.05.3F83027
Received: from LO3P265CU004.outbound.protection.outlook.com (mail-uksouthazon11020081.outbound.protection.outlook.com [52.101.196.81])
	by imf13.hostedemail.com (Postfix) with ESMTP id F35B62000A
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:12:03 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=garyguo.net header.s=selector1 header.b=ivcW8x+B;
	dmarc=pass (policy=none) header.from=garyguo.net;
	spf=pass (imf13.hostedemail.com: domain of gary@garyguo.net designates 52.101.196.81 as permitted sender) smtp.mailfrom=gary@garyguo.net;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796656324;
	b=peKLg6ohNVAxmOZqV62SjOxRAfptw3QW7eDZ+FwXomTZPSXdlDl8PZooM9WiaDAFZ11+YG
	vRCM/JUjbHTVj5fTu+bPq+WuvGDaR+Dh9xQ1zYiDsEbSdE4RuAeez/5bvEVzY9JwA5RGcW
	NFrOKkaqNjQL/d2GSCt6pdngF5+NaQA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796656324;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=H3hwgPrvBwDB2mYkLnBeCNqZ0AVQZIz3AGiA8VTPTvc=;
	b=2l1ugiA8GozfyA88b3VJhOaY8oDXUhI98F8iECSXJgd6a/VF+n7DGe18zBWtcO50rPAfg0
	j26Vdeebxg5z/pXz15iMu5x2jTB1hJ9boBgfhb2GyhmcT0t//cuh4hnmvx8X5Co7o88qX4
	/r6UYUMRVUZa85mtiXatZEuNPGTGBdo=
ARC-Authentication-Results: i=2;
	imf13.hostedemail.com;
	dkim=pass header.d=garyguo.net header.s=selector1 header.b=ivcW8x+B;
	dmarc=pass (policy=none) header.from=garyguo.net;
	spf=pass (imf13.hostedemail.com: domain of gary@garyguo.net designates 52.101.196.81 as permitted sender) smtp.mailfrom=gary@garyguo.net;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EA9jveUQx+ylQABvM+lgUtc/DQ9++6TZhS+Ydb/L6WPELhE9/sn4wQjjaD2SLzai8Ft6/9wrUNNDNF7RAh7J7eoTzwxnbsfDVM+WyAzfmthjtvoK9heBVBFG46K4AfXvdntTUa9tkQUqfIKT944mMvtmszqzFq/jftOkq/gUyrNv1JKQlNTV4h27fOl8OHiVJVaHpyDpYWyY4rSy86mQiD8ziCqhNWQlvXCv1gh74mZ3MyL4GeW3dEf35wTdE7ehO93IRTDcb6yukrvrWshAllJ7cJvHL2qg+z79AB4c6hOnjXO4K4a/28KIs/WwNf16wcBJNKscK1T8B0QUjzW+4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H3hwgPrvBwDB2mYkLnBeCNqZ0AVQZIz3AGiA8VTPTvc=;
 b=j2f1QE/hVDlWX9sVjVdcdIDhUIy5ybb4+G8aKmClSsmJLASKoEck+PlA65BtpBIlxR4wAEwMBcoF2pC/ZSiM0BC7ZxrIt6CtyOYsx4TRyESpqKQFtyJX8EvvopPJFB+JiKJoxp1/lY+bQjJ25DPVFtB5lYEtmA2EAV2e3CwJPePHrrY6PumCm75Tiji/4DHuN/3e/H+RbAD/cOmX5yr8SsshrcApRWEhjouyU1yxtWDfw6RLuRIWmfV8uiic5U4t0HGKPRlhE6MHIPTNwwh3cioNtIsYXTqFiGNKGV+xraxWJ+T3U5endBRCGa66iW8b4i6HdvsSduyl6inIvRMmAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=H3hwgPrvBwDB2mYkLnBeCNqZ0AVQZIz3AGiA8VTPTvc=;
 b=ivcW8x+B8417rMIQQxr8m+RjwZRXy4x8timfAk/5aiES0evtCNm5K68lKIDo3J7rt9be/dyBxm6Rx5xmpgivoRQChiqk6Wa/hVBqpJEuFkR6NiOtGWFtG2ARFyyfz2xm6WQiXo80Qn2BNmRj6XNsDi/5GmXYsZfo84iHNztN7h0=
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by CWXP265MB5830.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1ac::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:11:58 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:11:57 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 15:11:56 +0000
Message-Id: <DNELID5ZT1UD.26E0982C7B7ZG@garyguo.net>
Cc: <alex@shazbot.org>, <jgg@nvidia.com>, <yishaih@nvidia.com>,
 <skolothumtho@nvidia.com>, <kevin.tian@intel.com>, <airlied@gmail.com>,
 <simona@ffwll.ch>, <ojeda@kernel.org>, <alex.gaynor@gmail.com>,
 <boqun.feng@gmail.com>, <gary@garyguo.net>, <bjorn3_gh@protonmail.com>,
 <lossin@kernel.org>, <a.hindborg@kernel.org>, <aliceryhl@google.com>,
 <tmgross@umich.edu>, <jhubbard@nvidia.com>, <ecourtney@nvidia.com>,
 <cjia@nvidia.com>, <smitra@nvidia.com>, <kjaju@nvidia.com>,
 <alkumar@nvidia.com>, <ankita@nvidia.com>, <aniketa@nvidia.com>,
 <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
 <boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
 <work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
 <kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <peter@colberg.org>, "Liam R. Howlett" <liam@infradead.org>,
 <linux-mm@kvack.org>, "Lorenzo Stoakes" <ljs@kernel.org>
Subject: Re: [PATCH v5 3/4] rust: mm: add VmaRef::size() and VmaRef::pgoff()
From: "Gary Guo" <gary@garyguo.net>
To: "Simon Song" <xinmengs@nvidia.com>, <dakr@kernel.org>,
 <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261204041727.4021092-1-xinmengs@nvidia.com>
 <20261204041727.4021092-4-xinmengs@nvidia.com>
In-Reply-To: <20261204041727.4021092-4-xinmengs@nvidia.com>
X-ClientProxiedBy: LO3P123CA0019.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:388::15) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|CWXP265MB5830:EE_
X-MS-Office365-Filtering-Correlation-Id: 347e1c46-2432-4e91-0cf1-08df54746f58
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|10070799003|366016|376014|7416014|23010399003|10067099003|261102123227099003|56012099006|261021121427099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	AUl+BNrQLf6PQV+YzrFgksk9h+ELlBdOtUVtCd0BK4XI6Caao8nYwLu0M1HuegVOOc5QovO8xLCAufEO/5zKCWbhgL1NcP+0A8szNX0HkuCPMLd2Q1xffEDlFUx4dl1CJMEPB0Lo07Yd5hIM1kn6HxUnpqtRVsVYrVf1VJoSwScBSQy1ZbJ7vo850KF4/tLi7ek/7tJmdabNQb23mG7cJ4q1MYLzq8p0K51rtejvr61iLXQM6AUDOVszpzdlP9Fmy2PX3Qv1tr1nXsMhqmVqfmGrwbvJDAot4ZGHUXUPP71KtMXfm9/l+RYf1m0mUIDe4FgLj38JINZ2hyT1yWyky+CEn/0b+4MaqNdUgVVRID5kftvrGqQjOaDEIsWB+gGiPenkx0SJUOTvzTyDWoOc2wtAXJwvJhU/8x9qU3BzfHVBdBpVXKiHmhowhgsMJ0GtDr0MWm51j3IF0R4TuIWbd+Q3rWAU6Fe+bosJSZQoBdC7ACRVmAKTU9dms5g/3dcO9LeL90gqyfs0kk3SwH5D6DflFFb3BOozvJmHuAVm5/BRhcRlgt7kTEvr1aDe9ZFt3rWvDAhn1pCADWRiAPXyprcmcc6WW0of8NyGGLUuPY0VDIZHSd/QTpupS9jYUroFnwkJHTYXYpsd+uGhseb3I1bsHavIxkRHjf1leUaSsLE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(366016)(376014)(7416014)(23010399003)(10067099003)(261102123227099003)(56012099006)(261021121427099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Z3dENHJCVTJ3dmtWSFp3ajRyWE1odmVjU2NpN2paWDM4VysrbWZ6OWV2U1Qw?=
 =?utf-8?B?bDZvbEwxekllVGJ3bmVHSTJmVS9xTnJtbVp2bllwQzJDRTRYUnhRaUg0T0E2?=
 =?utf-8?B?U2tYSlRRc2p3c1YxWGRRYjJEdXdoYldjN3FpSHlKZnpBYmIySUNDTHU0N3Mr?=
 =?utf-8?B?YlRlMVh5Y1lFVk9RUzZnSTMvYVAyalpkRzBFeFdHOExUVlB2SlQ5b2dzWTNY?=
 =?utf-8?B?VXpGYWNGVUpnQXBnOXRSSG15UEJpSTNYWEpJS1ViY0JvVmJ5R05SZlV1MDYv?=
 =?utf-8?B?cFNBRlo1YUlIdHhyRkVWTlVDN2ZLcXN4R0EwVzNFYmQ1WVJmRHZXQm1QdmNk?=
 =?utf-8?B?cmVLWkFvcHVwbEJvQ1dZbndmZEh1Ui9XMGZxU0FXeUZMWm1iR09oSTBYbDdv?=
 =?utf-8?B?SVB3dkZxRDFxTSt2RXFsL0ZnbXp1dFBnaGUxckEwT052dG5Bc3JUdzhoSVVP?=
 =?utf-8?B?RU1RdmN6TkkrWU1FbTU0ZXlOSE9oaXJaeGhsUnpUVFQ3ZCs3YkcwRENDZXB5?=
 =?utf-8?B?RWhLaVI1bU1IMWtSWnFxdTJoaHNUOG1HS29TTzlySGsvRThNS0cxQWxhQXY0?=
 =?utf-8?B?Ykl0elhVeSs3dFlkTGtxWXNsQ1d5bSt1am9PZGRnQ2JoUytmL2tOQjA2aXRy?=
 =?utf-8?B?Nzh0eEVwTkNpSjU2OUwxR3c5VFlHMm1qcEdDWWlVYmVSVklKOXZVQVFHMlM0?=
 =?utf-8?B?YUVwdDhZRHhCK2NQdnF3UlpMeS9WNWZPZmZ5blMwMFJPbC9DT2xVQk5hR2lZ?=
 =?utf-8?B?djdMQXVueHlLT2VBRG0xRUs3U1VyY2dFQWg3TWNyWTk0b3ducmVnNlRIY3ZT?=
 =?utf-8?B?a09GOFlEZmFJOGVwWDQxOHl4eTZyVk5JK2pwVGtlaWl1WW9XVG9pTlgra05S?=
 =?utf-8?B?ZTcrRWdhTTBzK1RKUkpsSmo1SHVpaFV5eStyVXR0N2JrSzJsdUZaREhVNFRk?=
 =?utf-8?B?Rzh5Rk14U05hcEJ5NzVsUnI4eXB2ZlEzejc3ZEsvc0V5UG9nM2RZNGl4VW0x?=
 =?utf-8?B?YnVjcFZScDZTcThuZDRRRWxJV296SVptbC9WNlhTYTNjVmg1TFdIRGpkY3Vy?=
 =?utf-8?B?aUd4K3ZZcVdCbDl0RitTTDhJUXk5c0tjTVhKNFNSdmE2VmRBdGZpN0FJc202?=
 =?utf-8?B?N2tTZkkramtRcDR5azZJU0xWT3JKWDVwd2ltVDJ3NDU1RTRGbmxRTlBxVUM5?=
 =?utf-8?B?eEdRSnRFQ21HRUxLaUlsZ2NJZTQvNGFheFp1S29HMjdkRlI0VzlPeVV2ZDNN?=
 =?utf-8?B?K0psdlZhYU1ONjF3YmNZVkIydzkwOFowZlhBdkxibDhMRGFkbmtWZC8zejcz?=
 =?utf-8?B?NjVnRVAvSUVSb1NJRGg4UXFLNEdWMTRZcHBUdVkvblA3Q2RMMGpqUWpkdkpp?=
 =?utf-8?B?ZEtHYlFBOUxNMktKU1gyKzJxYmdwRE9RaEJCbWE1a2RNbkFjSWJlSm1YRUZp?=
 =?utf-8?B?b05BblgvODdycExmVVErUkFTUWhiTVB4bEM1YkNGdW9SSldwTmRtUUlyZnF5?=
 =?utf-8?B?VlpLY0xtcnJSQjVBWUVMQ0FjUi9TWE10UzNqSU0wV1J0dTcrUnZoR3hxanN3?=
 =?utf-8?B?alY0VUdYWTd2MHp3cEp5T2EzU2VQVFo3czdCUUhGeXR6SzZPc1NBNVhDRW1O?=
 =?utf-8?B?bDNHcDhQZ3p5aUd1WjR2RDhaN20yZ2hJcGtneCtXclRHZ28zV21vL29jOU5p?=
 =?utf-8?B?ZXFmRnhtcVY1ZzRZb3IvK3M1T090UmUrb0FEMmtFcG1sbWx0UDdEWGJCV21U?=
 =?utf-8?B?aUNicTBIb2tuZC9ab0xqVm1yTllzcElHMDRYQWpaald0aDA4NjNQcmdiVmZ1?=
 =?utf-8?B?MFZLZ3VicXRtNUcyZjJwam1YeEtOWFpLdG4xdUxqZUZPTjVzM1dnSU5Qcldm?=
 =?utf-8?B?MjlGaWI4SHV6c2Rza0xwMXVjNUozOTVyRWVKUDBHbEp2RXV5WCt3NXZiYjV6?=
 =?utf-8?B?OFNIZm5OWUdtdzROOHhnRXFiVWlONGJxdTVyenZ0dS9KczRibzdlR0NpdGQ1?=
 =?utf-8?B?MDdSTUxJM3prQlExMUhVMSsySTJRTXZsWmlPendhNmlJelhwYlQ3cmVaMklD?=
 =?utf-8?B?aWFwMUVYM2JHaHJMbHBZU09jaEVML044U2x4NWc0V1dYTGlMK1VlQU1rcThE?=
 =?utf-8?B?MWRBTDMyUmt6c1F4Vm5mT2hRVUl2UHlPZkxrTWR3QkRLOUJVVjVrekRob01T?=
 =?utf-8?B?cTBEUlEvaHNjMU9qcFdMUEwrbGdvcVpFNks3NFVsRzZLdmZrblF5c3NXWjk4?=
 =?utf-8?B?MEhjbjQ3ZExHUlREbzdmeWMxMHVCTU9HcGxLVlN1NXdpdXF2R3pTNzFtSHh5?=
 =?utf-8?B?UGhpQWllWUJHVi9XN0ZnTmRiWlZhckRwRk9MVHdNSnU2aGZRUTFoQT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 347e1c46-2432-4e91-0cf1-08df54746f58
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:11:57.2396
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wW43LkgqRsZ8v8Payx+DfuYtkfRowDOeVn32Qd4a6IUXKeDyb65NJXuv/pdX6LvY/UwkHzgZdxUlayJXpXoaTA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CWXP265MB5830
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: c8m394ccmcnyhg45b4qj3yuiz1yuewp3
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: F35B62000A
X-HE-Tag: 1796656323-304323
X-HE-Meta: U2FsdGVkX1+9wSaMvYHD9ntbRw+xpbNsEQzDsiNBFZgPF1o9AHbuVodxCE9CY3Km1K/hb6y+QstsD5m358yfwaGxhW+SF+ho0lQwiyx3OQVcXFvHY3OZ2sHhFjBZoBEyl59rhZ/BXpauSN3vJ33BRhxsuj/iHoO9mHO1I+Vnag8IPOrt4w8UZl30tYxgoolXKv9pws5wEkF4x14lYZ1SPosjPnt2bfP9oxxZVHAzw4AuT6VF8IMXOWs6My2QZ+SL25RQgnuzoLXm9qdgLRqwMEipmuqOSxT2BLS9hqRqu/jGC/kH/lnKsoZ/Z5tWI5+D1b2vd2aCm+Hq/eg3DpSVdohMIohdF9ZAGPUVROOCAWKRmp7F3Xl8w5Lkm9bXufp8tSoNnNDZHgfUeXuhgJ0Ub2oxRt7W5N8sFGJuZM+Z97zMQuC7kSBA9qNCo2hYleq0GL3oT59wLp0WMSb+7fG1DDQN0jFXIFbW0x9u9xw26q8Lv7+BkIwP6V+eOkgQBP7FiazSPCGvi/NsRvxIZleiJyX1h/eFpM9Znv20lSnKtXcQytGJ7EbSUM/qJAmBZx93piw2yWZ5VqJTHY7b831CvvSTehx6W/aF2CvH+HiV/h9UsFhumwya0p26dVg2HiIKv6TZdem7kmjKQVURufWTZpTuSYR21YNUBvBZrR+DDyehc8t6Vp+TQfqfianBdbUXNKb5L8kAldou4jl1fVx7TG4kknoef8qz35Xk47Jnw9y3dqv5JaOvLNcparb9tG3yxJEx7xRtkFO9OmueNWfzDDOhO0KfWI03AXFRTqJQ8z0NrThYv5svKfBbKQXHk+4nsQpGhfWhXrQWbiPlao7tU45GPculkyh5eKnhprPBYRDfDP98y8qhgdQ0vc7y3bFou33J0ucmSinwmRR/cR/BuczfxRtUueeLQI0jns3Rg0Uflrr4htjwrWuezB/PEwlLY1laZ4lrvcSWjwO71s5
 qhOyic0i
 fRELlkCkDgPmRFe8v+rSHteLUNZ55s/67pamTT+4hfCY1eSZALX02qxEOFLgLTXVxCbzBD0aR+LeVrDYHOWRGy1p0NosfXVRcTFQC4ZXKo/6XxCckSklpGAWv0El5QMZBUai5Ml/0yNSX/6MTi8K+GIIfxKKe0lCZitu/hbnTxdFVnforLrWxglG8kkFKHl11qUfu3BrjTmNsFLCElWXDrs3VjW5V2FWSffs+LjYf9CkBTM7bpaSDsbRDewmU+YsgNYa6Vu/a7iP0PnsawHy7DOmirVmTIhIEMQuZPiJ7BCR/r6HHcUfTASM8v6CiURO3/s2dWtsGs9fwKW1ufHf0Qmt4eLl3I2tezHcUZFeOOmvlwXaB79/h+EjvgWkpnXR8OfojnhJiLEpcl+tkQVtNZk41WuLdXoTJEfYXHxfuUTsBxNIMX/yNRSDjnYCCHVXKGIc0YkJpBv84C9VOWJz2pZPt+oxma1Lhhuz8PDi6s8xOUbmFUs3t4jJZAMq3LB4Tn2GwLk+WG8yselmPP5ehSpB+Vpg6Kw32+EE4/m1thlQC1FgGmIDU8i2V2qm3UQP811+gG4kNyUsy4rzPLROmxOdjbzBvHGt4plZO/71WghyQn1R6dvtirz2GOeul4+Q+3CjKjAWVbWRyutsarCzt/rFtvVdr79zOHslF73F5s9hUoGuju0BcHD6lk1HLatQJ+Q0ucLUCzWBQNL+gk4mWGwMCWUXzFseQ5P/j+gU7oQskFI8TzjZPIAzqDimzU9ar5wax2XORvgf6ODsvJj5gsbm3VUA3OXMl/0+OvXQaOxTKJOLIaTLk2WHBYvdQhDCyM20/SlMY/1p5Acr/OJ8GFYKKvRMzhDKvV3RzkiqaHPuqOXM70+oq1n5b50LjdsuEnfswBEOcgQwqnBKmuCOhYlT1sDWOgq5nx8YWrNZlRD1DyeY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 4, 2026 at 4:17 AM GMT, Simon Song wrote:
> The forthcoming VFIO PCI abstraction needs VMA page offsets and byte
> lengths for mapping bounds checks. Keeping these queries on VmaRef
> confines unsafe field access to the MM abstraction and avoids repeated
> length calculations in callers.
>=20
> Suggested-by: Danilo Krummrich <dakr@kernel.org>
> Acked-by: Alice Ryhl <aliceryhl@google.com>
> Signed-off-by: Simon Song <xinmengs@nvidia.com>

Reviewed-by: Gary Guo <gary@garyguo.net>

> ---
>  rust/kernel/mm/virt.rs | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)


