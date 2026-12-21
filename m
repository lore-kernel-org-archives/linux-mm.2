Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 706F0606A333
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 07:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=PJ88xvRP
Received: by kanga.kvack.org (Postfix)
	id 862006B05B0; Mon, 21 Dec 2026 02:33:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 83AAF6B05B1; Mon, 21 Dec 2026 02:33:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 727AB6B05B4; Mon, 21 Dec 2026 02:33:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4CB7F6B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 02:33:18 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B3F73141454
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 07:33:17 +0000 (UTC)
X-FDA: 85567174434.13.46B8DD4
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013045.outbound.protection.outlook.com [40.107.201.45])
	by imf31.hostedemail.com (Postfix) with ESMTP id A268120006
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 07:33:14 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=PJ88xvRP;
	spf=pass (imf31.hostedemail.com: domain of shivankg@amd.com designates 40.107.201.45 as permitted sender) smtp.mailfrom=shivankg@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=quarantine) header.from=amd.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797838394;
	b=jzBAZF3/MLPKAbFfhlLc1myojclliPoB6GSW4G/HuiAp1POsiXvzsV5QLTWelBi/o/T/E2
	E3D3WHzTpndOSNgSp+d19EMNl8hACVxdPs09UHUIZTGTLijQs0qjwBfKRDXysfoz/5NvnX
	fCK0KU4ntqknxBFIrqJe9otutom0ags=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797838394;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sTaWgFq2nz2oH3n2ANSrjgzR46YZXrrR0ha8cmsJ6iY=;
	b=F2a69D6/LPUwZHoiFFcdQLIlrKufgTj7efmp8xChPUVP5ozClRdA/YxK+j2Y3o6jCJIPGx
	kDhLrRFna4zynYvMpi7/zMxGzUN6+VYaeof+4YAehW5bykL7gBLWRznaLhmSS3lbwKRRnk
	HxF3+fQ5Y6D3YccsV9+Ag7nxO5c6qGA=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=PJ88xvRP;
	spf=pass (imf31.hostedemail.com: domain of shivankg@amd.com designates 40.107.201.45 as permitted sender) smtp.mailfrom=shivankg@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=quarantine) header.from=amd.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Fk/0VMJLYXjqKcIFA7iSduiVD10UebvEntdFlUSQDygKsrYShWtiuYuqaJpnY34asVjB+r1aSOUM4HzQXGX6oRgUcn2lu9J0gRdhE05goTI4u94Q2QfjRWgDHMnUQDnpl5Iqk7JINM4qfccV8I/pBwAff/H83Yp00H/GvHJ4AYhD7j4ICnh59YF0RxFIJKsn7BhjlvpiQ3B0+CuNtRRSMvTZvLBM7arlha6WYhe/GtOKF+4C5pfCcy5WjT81ARlTOF63acDdY7Rni8lt409AyCdmybIJX6Oqv/ldMyxhkn1F29dEwk5pKAD6+d9g2Z8blOB7slkUHBIaB9qK0CPQhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sTaWgFq2nz2oH3n2ANSrjgzR46YZXrrR0ha8cmsJ6iY=;
 b=oZIUI5ZoCegIRjaMJcvecYFCdm9w0219+i8kq7JL+zoBqKGlv79mJuqov+u7fp47tqQNWfe24xpXA2z6nKUm+vU2BsubKshOKvjvoxP69dc/6ovqNjtyZqun8HNDJSoxZotdxMwWDpXvzN3SQKkOmTmUZZfEA2s/GZmNxhTvYC/uz0H6oXUsW0Sg+Iyv4Y0OsejZRq+pSpk9flGkZBlQl+9GabYdWUj2DLTVAHONseT09ytaDQi+A3B5Hj3gbKPTFJGyhlNKi42slhXL+Jh6Nf78fm6Yssvq2v6iy10daJb/wlZRpVf8n9Ca92FARnhXF5AsmAMBGOBJzBBweEmcYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sTaWgFq2nz2oH3n2ANSrjgzR46YZXrrR0ha8cmsJ6iY=;
 b=PJ88xvRPtofUJWjC+pBpNa0Abye9MBStRasHc7S+huKcz2tE/7E3StNhSRuTwrX9kupP5I5NH88atIwEaoxw4WUNCyXRv/s+dZ+XawuXM/Epb56H4bv3nLo6Z0KvbUre9I58wyhwgjeSzouWpa1X7HLiepbmytul3k2CmRKT9Lo=
Received: from BN9PR12MB5259.namprd12.prod.outlook.com (2603:10b6:408:100::17)
 by SA1PR12MB7037.namprd12.prod.outlook.com (2603:10b6:806:24c::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 21 Dec
 2026 07:33:09 +0000
Received: from BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed]) by BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 07:33:08 +0000
From: "Garg, Shivank" <shivankg@amd.com>
To: "Lynch, Nathan" <Nathan.Lynch@amd.com>, "ravis.opensrc@gmail.com"
	<ravis.opensrc@gmail.com>, "daniel1.byrne@intel.com"
	<daniel1.byrne@intel.com>
CC: "dmaengine@vger.kernel.org" <dmaengine@vger.kernel.org>,
	"vkoul@kernel.org" <vkoul@kernel.org>, "kmanaouil.dev@gmail.com"
	<kmanaouil.dev@gmail.com>, "dave.jiang@intel.com" <dave.jiang@intel.com>,
	"linux-mm@kvack.org" <linux-mm@kvack.org>, "vinicius.gomes@intel.com"
	<vinicius.gomes@intel.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "Huang2, Wei" <Wei.Huang2@amd.com>,
	"Kodamati, PradeepVineshReddy (Pradeep Vinesh Reddy)"
	<PradeepVineshReddy.Kodamati@amd.com>
Subject: Re: [RFC PATCH 04/10] drivers/migrate_offload: add DMA batch copy
 driver (dcbm)
Thread-Topic: [RFC PATCH 04/10] drivers/migrate_offload: add DMA batch copy
 driver (dcbm)
Thread-Index: AQHdgZ74ONcGqfCKHUi0DosPTMRnE7dQnySAgASo/4CABH8ngIADDtyAgAphpoA=
Date: Mon, 21 Dec 2026 07:33:08 +0000
Message-ID: <b5149e1e3c53298d022bf31ed12ef3b1f0fd32a6.camel@amd.com>
References: <20261201141259.2124188-1-daniel1.byrne@intel.com>
	 <20261201141259.2124188-5-daniel1.byrne@intel.com>
	 <o3xmy4vlnvij5zd7u3vbhnep5eiot3hwvsg5rgk4qxo376oiyc@ri4emqe6o2if>
	 <20261209213855.246931-1-daniel1.byrne@intel.com>
	 <20261212181903.34551-1-ravis.opensrc@gmail.com>
	 <cfc55ee0-f8a8-4f42-9a57-598607608289@amd.com>
In-Reply-To: <cfc55ee0-f8a8-4f42-9a57-598607608289@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN9PR12MB5259:EE_|SA1PR12MB7037:EE_
x-ms-office365-filtering-correlation-id: 34880725-aa4a-45fb-052d-08df5f34a8f8
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261021121427099003|261009223027099003|10067099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261022113327099003|261022105027099003|261022075727099003|261022115727099003|261028144727099003|261102123227099003|11063799006|56012099006|4143699003|38070700021|18002099003|22082099003;
x-microsoft-antispam-message-info:
 Acw7ai45/yfQGh1yQIDcm1LPSxoNcyBc2P2Ra8sO+PZ49CXIlbUN7EJ10OzOQYc6FxsVwLEw4KUCbIbK9Hz1KGp7s3TVay9tfiIcUCcJJg6nQTnhbBbO13mNy2+SaLz79tzkPQFHRNyuTMb5BcMioD2LFeGBHlxtx4OpLbFktJYE5ueltbo21x9axnV2JE6UcaktaBlFxNYpYo1Qr/YN6n7FyfFf9TOe7cYoxHE1GI3qlP3DoPJ7NCnduQ/iMSn9CMycrSgWK3a2li+BXwWrAJC5bR5sO2nQZCENJXj85q3mKLE4HmjOC5FWjJG1oPhf8717/M+HgjWYPyhkSG+YpWMRAKji0kR+0KcSIMF2ohmkDymcYsjOTIO2WMyhbCTX17olxbkTaDFpIp2vx3KTLruTOrPz5eDJosavDXeUZLXRM/8GQmcK+q4UPyZJjRj4sBQ6bUH87ny04k+rugD2vCehWB6ZSz559MPI5/wDGhDHNf/QsEQHVYrqb5NVyDkQ5tZAD1dLVVHGPlW8dl5+TX0bgd4SuuRl7X0Myz16mqf+gBVAGoD0KVhLSkqi/WBrNmP69CmYVBBk26shhJx/Q+LbwZqaeM3edD5+jB+6GxOhYjTBb1DE1FxOAIPy0dkm+TT76s7DNcMJV4izXXNyh3NAymFdKk7FuUt3x75MjrzFl0akIA9dvhFKAxU2YWfXWqBftzdpwId5o0JsfxqiQLCOSiwgd2XDFfL8q0w8lXA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR12MB5259.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(261009223027099003)(10067099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261022113327099003)(261022105027099003)(261022075727099003)(261022115727099003)(261028144727099003)(261102123227099003)(11063799006)(56012099006)(4143699003)(38070700021)(18002099003)(22082099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?ak5YeU1CbFlhN3hOREpoZWMrTUEvdE1EcEVQU3U0dkJWaWV0Q3VnT0tMTTBE?=
 =?utf-8?B?L0ViOERDOUp0RUFHYmxSUE1keXd2WVFFTnFCM2daNXFCVjE0L2RrRVVLbnFn?=
 =?utf-8?B?djFRYVJMRVdEcVhJemVOY21iZUhwY1lEZzZ4aWpVTll1MHRhODl5SWVqVjdZ?=
 =?utf-8?B?R1p6Rko3Ymg1MG01TzdJeHdLU0tGSTNkRWVvN1ZLVzVhdzJtL0lmTk5FR0sv?=
 =?utf-8?B?eTA1Qnl3Vm4xbjl1NjJwRFlaS09nYlZna05Gdk5NSDZFWUFtR2lwQVNJa3Vq?=
 =?utf-8?B?R00wY2pNSlgxc2JNR2JycDdkaGZVaUpuZkhyQmpkdXphOE1xVEJPK1psUUR2?=
 =?utf-8?B?YnRmb0FSaWNaekdqWDJoeVkrV056bmhlUGpvMGpVVzd2aG40SGErdlhDZGQz?=
 =?utf-8?B?MXNYa0dWV1prNkRxQk5RYWlvZWozSWZkYlJOYWFCQm53MVFYam90YnlncjFQ?=
 =?utf-8?B?a2tkYkxCcjYxUkZKUzZkb2V4VGxCSWVxRGRhY3BlS3VyRjJmdUtKYkVGUVh5?=
 =?utf-8?B?RnVRSjlwTk1TZEJ1OGZHT25BQ2RONXFzVHZOcTZLeW44dnlKUGNKR1RKTXNp?=
 =?utf-8?B?TEEwNHNtQ0JYVUxwK1puRXJsNUVUMTQxa2ZuY1pCUlpqaUtTS3F4MEV6Uzh0?=
 =?utf-8?B?dGNObTFPSnNpSU9JZm8yUmNlV2VjOWpRTGRNb2JkbTdES1h0VkhvK0xncXNN?=
 =?utf-8?B?dDR2VC9IWFRlOUVWbC9EQkZ0Nkk3VDh0OXRaaFFTemw4aUFqVUp4dXFTalJh?=
 =?utf-8?B?VExQblVNZEZvSjR1Qnc1OGMzMUZmWXZEOXFkMGI1WmZjcitJQkgzODZuTmJZ?=
 =?utf-8?B?cmFpc1ZhSzNUWGkwc3BGYzBkRVcyT3VaK0oxK0hiUDM4UHZBbUxMVlQ4eWQw?=
 =?utf-8?B?b0RGejYrcUhaN3J4UGhWVGczdkc5U0dNVmdYSHVaSjlseTZzemlremNqMXhh?=
 =?utf-8?B?bUcrSldkOG5JVnNDQWRGWFlXVnJLOUZvZFpvSURpMzVqMzVvNFRVdDhYZXM5?=
 =?utf-8?B?aXdwQ01ESXRMTm9Xc0ZpRkNjdVdzeDlPaFNjU2JTeGlQRUxGOE5Tc0pIUG9G?=
 =?utf-8?B?RFF5dkRXOEd6VENpU0U5T256UlFsSUdoVkxjdU01dEk2Sjg5RXRaeDUzNkZq?=
 =?utf-8?B?eno5M2VscnkrM3NQSlNGa296T21TcENaSDFHZFFVbHR0dVFwckNsSU9ISzdH?=
 =?utf-8?B?b2NJUVM1bFlnYnZjU05CMkxoSnFnM0pKS1NhbWhRYUVVLzVoNzdXUjBZM0JI?=
 =?utf-8?B?Ri92TU5HRmYxZ2JGNnBsS3VxaXlvbThoOVJuSFQ3bGttMm4ySmdVYU9zVElj?=
 =?utf-8?B?THhWdWlTZGM0SE1qSngwejdOcitRMFB6T1VveFJsMWp5MFBkZE9HdVoyNS9G?=
 =?utf-8?B?WEM1ZUNCYmE2RWhuaURlOUR2RHYyYUVhS04rVVJrVmdpZEd4bSs4cmREVzEz?=
 =?utf-8?B?SFJXdDdrNVprL2hXSjNxVjZwNnVzcEdobmpCWUtMT2RQWFdKYzNEQzBXRko3?=
 =?utf-8?B?ZHM1WXZQd2cxaVV2bjNMSkc4QzBObmNMclhKcFJZYUREWGR3TEI4ZnlOaEI3?=
 =?utf-8?B?UExRbncyVG9aTjlMcmJyUnkyYVU0VytWNThpc0pPTk9zeEhFVnI3L0Zuak5k?=
 =?utf-8?B?czJFQVFwcFgveFV6dXpTS3BEWDM5cmRQQVZGTkxqNnRxTDdtS0VXbHhCQUFn?=
 =?utf-8?B?ajczS2NmMHRuaEVjUk9rREJ6SHFXYXFVVjlaZzZmSVMwQkd6ZzNuT3N1c3lj?=
 =?utf-8?B?ZlJvOEdDbGVGUUR6L3N4WWsxTG4wV3Q0aWRtT3pjMWpBK0JrZzVoSUdZT2Zq?=
 =?utf-8?B?UTdoYVAvUVZNeW5CUGR5T05FVUUrR1BVWlI5OEhFa2M1NnBYSXZtaVAxckN2?=
 =?utf-8?B?M0liY0d2UE9mTGZOai8venJIUnhOU291anJ0d1NDNkpRdW5ycXc2UUsvY3VK?=
 =?utf-8?B?ZEFJbHJ4MVYyYmVUR0xWS1lWYzZ3SkNUcFcrL1NsYU1vL1kybXVuc3VCaFNm?=
 =?utf-8?B?TUlaR1VHU1JMWDNtb2RUUjZ2alovaENsaitIaWtaN2tzUncvVzRSZEowVmZT?=
 =?utf-8?B?emlQeit0SnBTN282ZVZmTTNnNzFVWDV6UUgzaFo5M2dtRzBBKzk1c3dBVVdx?=
 =?utf-8?B?bHFVNERVZ2FTUWdHNWo3M2R3eWdJakJ3SkZyc1hNdWFpZW5Na0lVWEdyd1Bv?=
 =?utf-8?B?SkM1WU5ML3BUMTZyYndRUDhJN29VOGtuZWpHMkVrSmRFN1NCNEpJY0JzZU5M?=
 =?utf-8?B?Tm5OOEkrZ2QvRFFqQWpjOVc2NmRQRDZqakxBZzFrOGVTQ0pmTzUrMGZpU1Q4?=
 =?utf-8?B?dVV0aWFVWi9CejNkZ3VRMHlmcG5OZDA1dStIS1FBeXAyWUMrZXIwZz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <D257A33C02594E41B902E2DA8B612CC9@namprd12.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN9PR12MB5259.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 34880725-aa4a-45fb-052d-08df5f34a8f8
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 07:33:08.6922
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: SPMohjrHi6Cw6zmqlstac2koWbMKYodCKYR9UVNZgG7kN+3zugBcbXndUUYTKifWBiFPNbIairoiL8uMQieQqA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7037
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: A268120006
X-Stat-Signature: hzqwmrbyhqo68xbqsyjbz588pidt7dts
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797838394-932575
X-HE-Meta: U2FsdGVkX19s2Kudyf453ii4VpglGkaw3q3TOWTMAIVRaitrVxvQyKsVFJ/fxhSumkwJigK3+9BJSsJWHcXpJFRnFiyktaCQAM1xpl8KCuh9Woi7XYOUkI25BT4nzfrR/gfFGq89Iq4z5pyV23lJOzqwTiwdcZl/KFvUZ9eyzWtVe5pqJJo5Qd2628NAQOdNFjHgMF945fpysScRrRIGRCp+E2psYB18T9PTGYusKfQUMSnmF+GqyZHiVxqSnA+aeiQp1s9PcCuKQRgGiePbumur21Insa0GZwvMGLThfD+urse51t4JWS07gSN8qAMFDRWETrDSAv9XpEAmnyFwnqkzchaEMOCI9JuudUP61gSGb79EEPD01Wd/SU0WSe+kJb/UFvkA/98o+RaHJ0GUqfvOM2Eqe4ycen1cvzPsNlx0HDKqT6MbNUD9Ybdek0IAQ+9LHSdpLgujsOHb/VhulcNmTPgdxygXhNGXB0Y+HijoNx58CR3vhXSoyp4NdJxHztNAabMlcx+bLyvyjhRIIiVz0ZxykglSQFHCzXxSZ0cnsMqvPW2qacRUmNXHtRPCdR8UmF7HfWqXt4Ha6MPFNwJdUvN3tKxP3qyioOqsdEInUAi7gJLvwXnEhyYNMW7lyCrgGNgfi07P+5ZgWOxrmWSVcZjHLh3zQ724NBcDpWLY698zJEBFVZqC0BuKqvubZFGN5aRcF8Pqa1qdM9PMAB2pf+/YQpBHG7fyk4vXhsdBTEY3yBQphLMcXQENxPpyAi6rDTke4tn00zsy8HyaFD3mCyvXm5L94Jod2yRzBeeZO+PV1huSIprvWPrBXbpsrutLTtBwmC5WfrvCM1XT6bSVyBtaWUTmMrN4eWUb8okpJM85GC0dHFQelA+5z0ZnnVlIIid2dhw4GbNmWXIMQFajc84mAvcBr+NIbuRu5s6KdtmwLUYYFWt/BfeJGeSpo8/WoC8qGDiTvylQhOh
 34Fqg/mq
 9SCNd/AuBtwl28HjXnBY/KMV5KINxDs6u9Y0J0jLa1sk9CA4Ts3lMzV4UcO5QmqdZ1ZAYrI+eJRuAQPKHYUUzdOlC45bNLNMwvM3JApRUEHfzWSXNZ5XVhAk5h194dHY1DnMN8TrHXrUooNNrELbZclcWyK9+CYolveoeON+3WWdO2+9ufDtNuaklKTOPQpUh7FfoneGYuYZqzz9kqyrYYoFsHhfBMMCObMIjHd21QCP5PxIO6+INcjq9Rg10Jkt+c130eGRl4QI/zRx9zs/XlrgcBloc7LsyCqI0gwjP8vMWLQYl++Ae34NUXv5WM1ac0Xh0rjrmbR0qWW8B0APyRzrk5hniQc17jgOgj/aizwOUH3+/LnhkQUlojSwXmI8CYW9xbhz4CB3iWuUmgbZZ9rVoNwV4QUfQ1euFsWniEo0vnIZiwY/kfFpbMDDtxdBCf9GafQxx0avwE96ZJAsVbLH+YcvEdb+jHXDaQShs1FLKs4XbNInAeYSxLc5CEff5iaVPGAXCARTDkFHzbwzToSgiSPal6sf01SmZrqB6FJWI766ffRXC4lwaRAb7fZAR9UXDvd/KjaT5COGtdrtOqb5cGtO/DOCw51jdBsBtiVndaf21VdjZSt9NkYG0q8ajQVAiW1Cp45xvCTs5LWIxwm0+/dDp18iYVPij5Wbr9SPAkr92HfAByHzelBr/+unTkMDNzx5O/ee9HxUtW2Dqi6T7fDD9ly2sypJOYCGqTKVFCoAegkRzSF2Ypjxss4HRnt0IwfDZWsI2U245V6UFrWmJY5jCVOp9eRejY/49BkOnQqNqpRlWuNrqMVcp6XMpC1AefR1RI49n+XgXWfLle6DBHIsKaUCpPkFB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCAyMDI2LTEyLTE0IGF0IDExOjAxIC0wNjAwLCBMeW5jaCwgTmF0aGFuIHdyb3RlOg0K
PiBPbiAxMi8xMi8yMDI2IDEyOjE5IFBNLCBSYXZpIEpvbm5hbGFnYWRkYSB3cm90ZToNCj4gPiBT
RFhJJ3MgRE1BX01FTUNQWV9TRyBpcyBub3QgaW4gTmF0aGFuJ3MgdjQgWzFdIHlldDsgdGhlIHN1
Ym1pdA0KPiA+IHNoYXJlIGFib3ZlIHN1Z2dlc3RzIGl0IGNvdWxkIG1vdmUgdGhlIDQgS2lCIG51
bWJlcnMgaW4gdGhlIHNhbWUNCj4gPiBkaXJlY3Rpb24sIHRob3VnaCBhbiBTRyBpbXBsZW1lbnRh
dGlvbiBtYXkgc3RpbGwgZG8gc3Vic3RhbnRpYWwNCj4gPiBwZXItc2VnbWVudCBwcmVwLiBOb3Qg
bWVhc3VyZWQuDQo+IA0KPiBGV0lXIEkgYW0gc29tZXdoYXQgZGlzaW5jbGluZWQgdG8gaW1wbGVt
ZW50IG1lbWNweV9zZyBvciBtZW1zZXRfc2cgZm9yIFNEWEkuDQo+IA0KPiBJIGNhbiBzZWUgdGhl
IHBvdGVudGlhbCBmb3IgYmVuZWZpdCBqdXN0IGF0IHRoZSBsZXZlbCBvZiBzb2Z0d2FyZQ0KPiB0
cmFuc2FjdGlvbiBvdmVyaGVhZCwgYnV0IGF0IHRoZSBTRFhJIGxldmVsIEkgd291bGQgbm90IGV4
cGVjdCBtZW1jcHlfc2cNCj4gdG8gcmVzdWx0IGluIG11Y2ggZGlmZmVyZW5jZSBhdCB0aGUgZGVz
Y3JpcHRvciBsZXZlbCBjb21wYXJlZCB0bw0KPiBpbmRlcGVuZGVudCBtZW1jcHkgdHJhbnNhY3Rp
b25zLg0KPiANCg0KSSBleHBlcmltZW50ZWQgd2l0aCBtZW1jcHlfc2cgb24gdG9wIG9mIHRoZSBT
RFhJIHByb3ZpZGVyIGJhdGNoaW5nIGNoYW5nZXMuDQpXaXRoIGlvbW11PXB0LCBJIHNhdyBhbiBp
bXByb3ZlbWVudCBvZiBhcm91bmQgfjIwJSBmb3IgNEsgZm9saW9zLCB3aXRoIGxpdHRsZQ0KZGlm
ZmVyZW5jZSBmb3IgMk0gZm9saW9zLiBIb3dldmVyLCB3aXRoIElPTU1VIHRyYW5zbGF0aW9uIGVu
YWJsZWQsDQpkbWFfbWFwX3NndGFibGUoKSBjb3VsZCBtZXJnZSB0aGUgNTEyLXBhZ2UgYmF0Y2hl
cyBpbiBteSB0ZXN0cyBpbnRvIGEgc2luZ2xlDQpETUEgc2VnbWVudCBvbiBlYWNoIHNpZGUuIElu
IHRoYXQgY2FzZSwgRENCTSBhbHJlYWR5IHN1Ym1pdHMgYSBzaW5nbGUgbWVtY3B5DQp0cmFuc2Fj
dGlvbiB3aXRob3V0IHJlcXVpcmluZyBtZW1jcHlfc2cuDQoNClNvLCBGb3IgU0RYSSwgSSBhZ3Jl
ZSB0aGF0IHRoZSBhZGRpdGlvbmFsIGNvbXBsZXhpdHkgb2YgbWVtY3B5X3NnIGlzIGRpZmZpY3Vs
dA0KdG8ganVzdGlmeSBhdCB0aGlzIHBvaW50Lg0KDQo+IEkgd291bGQgYXQgbGVhc3Qgd2FudCB0
byBlc3RhYmxpc2ggaG93IHRvIGhhbmRsZSBsYXJnZSB0cmFuc2FjdGlvbnMNCj4gd2l0aG91dCBz
dGFydmluZyBvdGhlciBjbGllbnRzLCBob3cvd2hldGhlciB0byBjb21tdW5pY2F0ZSB0cmFuc2Fj
dGlvbg0KPiBzaXplIGxpbWl0cyB0byBjbGllbnRzLCBhbmQgZXhwZWN0ZWQgYmVoYXZpb3IgZm9y
IHBhcnRpYWxseSBzdWNjZXNzZnVsDQo+IHRyYW5zYWN0aW9ucy4NCg0KSSB0aGluayB0aGUgcHJv
dmlkZXIgc2hvdWxkIGJlIGFibGUgdG8gY29tbXVuaWNhdGUgaXRzIGxpbWl0cywgYW5kIHRoZQ0K
Y2xpZW50IHNob3VsZCBzdWJtaXQgYm91bmRlZCB0cmFuc2FjdGlvbnMuIERDQk0gdHJhc2FjdGlv
biBpcyBjb25zdHJhaW5lZA0KYnkgTlJfTUFYX0JBVENIRURfTUlHUkFUSU9OICg9IDUxMiBiYXNl
IHBhZ2VzIGJ5IGRlZmF1bHQgY3VycmVudGx5KSwgc28NCnRoaXMgd2lsbCBub3Qgc3RhcnZlIG90
aGVycywgYnV0IHNvbWUgbGltaXQgaXMgZ29vZCBmb3IgYW55IG90aGVyIG1pcy0NCmNvbmZpZ3Vy
ZWQgY2xpZW50cy4NCg0KRm9yIG1pZ3JhdGlvbiwgYSBmYWlsZWQgdHJhbnNhY3Rpb24gY2FuIGxl
YXZlIHRoZSBhZmZlY3RlZCBkZXN0aW5hdGlvbnMNCnVubWFya2VkIGFuZCBmYWxsIGJhY2sgdG8g
Q1BVIGNvcHkgb24gZmFpbHVyZS4gV2UgZG8gbm90IG5lZWQgcGFydGlhbC0NCnN1Y2Nlc3MgcmVw
b3J0aW5nIGZvciBjb3JyZWN0bmVzcyBhbmQgcGVyLWRlc2NyaXB0b3IgcmVzdWx0IGlzIGVub3Vn
aC4NCg0KVGhhbmtzLA0KU2hpdmFuaw0K

