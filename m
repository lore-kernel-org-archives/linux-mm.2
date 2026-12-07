Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 79050606A689
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 15:40:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=LI2eHCVt
Received: by kanga.kvack.org (Postfix)
	id 93AE66B05F4; Mon,  7 Dec 2026 10:40:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8EC1A6B05F5; Mon,  7 Dec 2026 10:40:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 78C996B05F6; Mon,  7 Dec 2026 10:40:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 3517B6B05F4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:40:52 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id BA2B3A09DA
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:40:51 +0000 (UTC)
X-FDA: 85517599902.02.15D7E66
Received: from LO0P265CU003.outbound.protection.outlook.com (mail-uksouthazon11022140.outbound.protection.outlook.com [52.101.96.140])
	by imf06.hostedemail.com (Postfix) with ESMTP id D1E07180009
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:40:48 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=garyguo.net header.s=selector1 header.b=LI2eHCVt;
	dmarc=pass (policy=none) header.from=garyguo.net;
	spf=pass (imf06.hostedemail.com: domain of gary@garyguo.net designates 52.101.96.140 as permitted sender) smtp.mailfrom=gary@garyguo.net;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796658049;
	b=3HrL9BVuIsT3kWUZ6/3ApEDAAZteZq5KCMlpEl+xWwNmVF/HADltln/yUjPm5ERTJwbjs/
	bwqrwuY4f5/BCf2gUUH2hzvxf1TOQMebX30h+o8lnbWrCN1aPCWihM160TP3Ah0N6qpaLC
	bMcrcS8r9jyZAl9hK/yiL+EUzsqzpXs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796658049;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4n67MfhmLtnrfXvnoTgfyG1zG6AofBgGA9mrxGAEYXs=;
	b=pGgQFNkX3bpQ5bWdJApnLGQ7OITjqhBB6KKpnfnSgYU8FXpx/Uso2jdO5VuOnV6Hvh9TWD
	V5H3SXdn1rrZgCUlIinqO28jWi9YfPkBc+8/bkifr1ClECJ5ICa0GtKcfrqUw8s9mL0NX7
	2d8Bn9alVRH8gYIaUX73GhmZYSBkNQ8=
ARC-Authentication-Results: i=2;
	imf06.hostedemail.com;
	dkim=pass header.d=garyguo.net header.s=selector1 header.b=LI2eHCVt;
	dmarc=pass (policy=none) header.from=garyguo.net;
	spf=pass (imf06.hostedemail.com: domain of gary@garyguo.net designates 52.101.96.140 as permitted sender) smtp.mailfrom=gary@garyguo.net;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yWK34X1bKDjesizpF066j3YbB5OpmmoR/hbKJM/PXUldWbcP2RhR8elAMPe1J0b5+LFrxcdVeJxqC08JcL0im1c+C8ABnPzkzx2hQNYL3kIcblP3f+dz/4MTX9QNWpuLL05BzclOg40PJKaWn+yT+c9H2V/HOG0au4PCJUQMsJOdFkAljhb80v4hfrKYYPoWxKKOSpcaK8ILijuo3589GuKJqNLHyR8hjf4EdbWUye53NZvBeN/dDaqE2mTNsfX4SOlkK933gCgJpVtKJYW0xhqQEsnMAAKBuTaEnSThzPpnTqwb2bSAsGCtXmMIrQGq3QoF5/gYnMaGZ70qEK5NOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4n67MfhmLtnrfXvnoTgfyG1zG6AofBgGA9mrxGAEYXs=;
 b=wAV4gNLmXaSC+fcAaNUZtv8iUVgqeIBnliQr9oTBfFUTmi6mP5Yeu9NOKZRt2QTPJWO4nNPLAvDOYFAgVmTepIugH/kUSCixiXA/QQ+wh4yQ1CbFV/SLzacnTYeuEFqc5fHOYZv8jTYLB7FARuRBZUkhQpTHoy2DYF0QhSKP3onaToEO7gGW+9BDMb/gGCWLwOoZuHOs1rWQrNw9TQDXMv9b+8vqbwe43PqcYiIs2VUeP0GjfPkAnnAqkVgyrHqBrjKYrX+Nu4OF6pc2szP7yXPw7Oj9XLhY+EhoVG/UcyY2h2W/JbqpYjGyTEc3SUAS9TH9C465Mjp7ZWCWsxosPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4n67MfhmLtnrfXvnoTgfyG1zG6AofBgGA9mrxGAEYXs=;
 b=LI2eHCVteKcSizBH8PPjgHQvyEaW3B+YpFua38xU1Dvqe8TZGNitEsI/hj4HhPLn47qsSeZkJf1vGrfs+uEm4B34HAH6EW71XctEnHJFFsKE4Nfwe6MhUDzWc1nT0OSJdfOUUafvDv14HU53I3z/O1Kro6PPcsJC5+xHPdOWm+U=
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO2P265MB3547.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:1b5::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:40:43 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:40:43 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 15:40:41 +0000
Message-Id: <DNEM4DWRHNGF.3GR53MYIVPCR4@garyguo.net>
From: "Gary Guo" <gary@garyguo.net>
To: "Danilo Krummrich" <dakr@kernel.org>, "Gary Guo" <gary@garyguo.net>
Cc: "Simon Song" <xinmengs@nvidia.com>, <acourbot@nvidia.com>,
 <kvm@vger.kernel.org>, <rust-for-linux@vger.kernel.org>,
 <nova-gpu@lists.linux.dev>, <linux-pci@vger.kernel.org>,
 <alex@shazbot.org>, <jgg@nvidia.com>, <yishaih@nvidia.com>,
 <skolothumtho@nvidia.com>, <kevin.tian@intel.com>, <airlied@gmail.com>,
 <simona@ffwll.ch>, <ojeda@kernel.org>, <alex.gaynor@gmail.com>,
 <boqun.feng@gmail.com>, <bjorn3_gh@protonmail.com>, <lossin@kernel.org>,
 <a.hindborg@kernel.org>, <aliceryhl@google.com>, <tmgross@umich.edu>,
 <jhubbard@nvidia.com>, <ecourtney@nvidia.com>, <cjia@nvidia.com>,
 <smitra@nvidia.com>, <kjaju@nvidia.com>, <alkumar@nvidia.com>,
 <ankita@nvidia.com>, <aniketa@nvidia.com>, <kwankhede@nvidia.com>,
 <targupta@nvidia.com>, <linux-kernel@vger.kernel.org>,
 <zhiwang@kernel.org>, <zhiw@nvidia.com>, <boqun@kernel.org>,
 <daniel.almeida@collabora.com>, <tamird@kernel.org>, <work@onurozkan.dev>,
 <jgg@ziepe.ca>, <bhelgaas@google.com>, <kwilczynski@kernel.org>,
 <dri-devel@lists.freedesktop.org>, <peter@colberg.org>, "Liam R. Howlett"
 <liam@infradead.org>, <linux-mm@kvack.org>, "Lorenzo Stoakes"
 <ljs@kernel.org>
Subject: Re: [PATCH v5 4/4] rust: vfio: add PCI variant driver abstractions
X-Mailer: aerc 0.22.0
References: <20261204041727.4021092-1-xinmengs@nvidia.com>
 <20261204041727.4021092-5-xinmengs@nvidia.com>
 <DNEJSKBMT41Y.3VPGE58EAZW8L@garyguo.net>
 <DNELYPQW9PSO.R54RDG8332UH@kernel.org>
In-Reply-To: <DNELYPQW9PSO.R54RDG8332UH@kernel.org>
X-ClientProxiedBy: LO4P123CA0540.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:319::6) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO2P265MB3547:EE_
X-MS-Office365-Filtering-Correlation-Id: 26c86577-5e70-4b0a-9c63-08df547873f3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|10070799003|376014|7416014|18002099003|22082099003|10067099003|261028144727099003|56012099006|261026121527099003|261102123227099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	tSxf0DejPj+flkbk0fCsHUkJ5MxKftwstav6s7kIhfbDyLo/5CpeYB1YoLj/u0w0GnGDlrJEIU8zCy6HZPUUnSZvJMp9jkWtjsClQOXp2VtFgiC75OaJ3soTmljWowPwo5erRRoz3aFZlJOZWRagIrOwKTx6cY/PbgNBR61yKS6PbynPtKIeeI3iNrpmfj1G9k/gsY9PudLXjwUWEdludMgoO2UPklG+XRCJVZlXlYOXdMgscNK6EsZjr2dZtYWNwfi8Ld7IOnPMsuSta3kZewfj4DrNp6B8LyYSYlPVN6XbBOfpySbU5XlrV/9ZyCT1OMwU9fskjQsrPj+hIE4xIjBYD/jSfltaJDZZDxVxlIaN/PSF4fSU3CdJWG2yGs9D2cIeeMdII+EAwH+oVIvYaugxoTcBnQAptA33lAEEN3/folmRSDUwq/A+adrYskAlDlfT3QS+PywHVu2zA7Pvt8u9Xuko82Ez8hcj0bR2VfsqfS5AwNT3+pO7MOvt6RRlM29HbnFDudD6EGLk5wj4S+FK1kkpAoiKiAwq6iYQ1sh0s6vYJMESdOg/eVFUzPbm2JCZTBfy0tP/gAsaPypvK1MTmjVr5wG29/CDVAKm7oVG7m7YdQhTVPxRYZRFTZxBjZrBG7VuK0NifInQfQsBeb+R7YFt6Lwv/VqCSGEgJA0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(10070799003)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261028144727099003)(56012099006)(261026121527099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(4143699003)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OWZMNm5pU3g4OTFoS3UxbzhEOUVJSnQwODVSWVJ6NndTK0EvL2sxVGVaK3dM?=
 =?utf-8?B?d1BybDQzN05LWmgvdlFVRWtrTUJIZTNSdHdOZi8yL2dqU2xtOVZGR1VNcFpI?=
 =?utf-8?B?clFjVzF4UHJJOFJNR1ZORWdLNzMyN1hZZDI5dkRzclk4NDY2Q3VpeE9Kb2kx?=
 =?utf-8?B?Y1F3TjZNVURHK2dJQ1NYeEtUS1crWWYreUhOWFdsQUxTa0tRYUFqR0VJeWhi?=
 =?utf-8?B?Q2N0MitpK0xaUEhobjhsRUgwbHp3dytZMmkyOGRWNVBzZTZNM29DRk45Qzl0?=
 =?utf-8?B?dWdTL0haQmlibXQ2VEhNTll2ZmZweE5hOGIxSnFiekRSS2dCYzRhM2dqd25D?=
 =?utf-8?B?eFE4SDlBQ2NmRzdKS1RldW5vemNMMTQ3VnlwQVV2VU9VeXpWVDAvVnhkd29Q?=
 =?utf-8?B?MGg2MnEvZWxlcHNVT2NTb2dyV0pwTGZmWkRybGFlU0F1NXdQQ3pMSU91WUtL?=
 =?utf-8?B?aG9rNmxhbnJtUnFrK2E2U3JIRjdtRStzSHdWOUVNWjNiQmg5THJDd2luR0c3?=
 =?utf-8?B?YkZ2OXk1Nm5MT3Urc1FDQ2xxMzE0YTVuUDc0QUZBT0djTW92cm52L0JDcXEr?=
 =?utf-8?B?dFZPamZnQWMvUVJEU0JMV3NzanQzUUt3N2IxUXBINmZScTRCdUNTOE5nZkhm?=
 =?utf-8?B?d3JrdXNUUkJBM29INkI1bEVQVFR4VG53cTR1NVVuOWZnUUtHTHhMNUxpcEFF?=
 =?utf-8?B?aS8wQ2VkZVJFN3FXZS8zWmhXRUNPUEhENllTd3ZRK1RhdFc3YzNUNWFYUENK?=
 =?utf-8?B?b0xYcGxhcnNPVXBsWkNYM29TLzJqT282RGl5NkQxNFhBNkVUTGkwZ0RQdnVY?=
 =?utf-8?B?c3N1Uk1na2lLU3UrcVpuOWRib1dCN1N2YndaOU9kc0VPaWhsZVYwRGxMaS9i?=
 =?utf-8?B?cnpMcGZ3N0NWMjNRaTZUc1hXV0pKMkNIKzhseFNDaXJQMmxhRm5rQ1p0TU92?=
 =?utf-8?B?c21jM0lNMVVGcXh5dGVYOXhJalRnbWM0T1ZzaklXeUJtMzd1d1EzVHdIMFVK?=
 =?utf-8?B?Mkltb0hxVWl1TDB5cWRpVWNCbWhlbk1xTnIwYjNOcmRLVFg1OWkxd09jZ3V0?=
 =?utf-8?B?SnZWc2E0ME1ScWRtRlNZNjBKNmhsdTRsS1doTzBPNlkrdE1WaFZ1TnN4cGxO?=
 =?utf-8?B?Y0V0aEZQekkzK2JTMU41VUxTbFI1WEdxelJId0ZlZWlqUnRoUEM1VmNuSTR6?=
 =?utf-8?B?Nm14SmpzeDRyL2ZGR0pjcnVSck9YOEZFUWhaOHh6Q0JtNk8rc21ESDd1TnIr?=
 =?utf-8?B?Z09pTnZ4dFVxeEZUV3hBUG9pQ2xSRFpIYmlVU2xEak93WkRuQXZGVEVxLzd0?=
 =?utf-8?B?b2ZIelZ4VmRXZGFOeXV4bWIxMHE5ZklGZjBCTmtFaEovQTk3SnFlR1pBdll5?=
 =?utf-8?B?Q0ExZXIxQzloU29sNEFudmxWTlRtWU9lMXM2VDNvZWhIdVRmb3hGd2xiQnlX?=
 =?utf-8?B?NGZBVFdpVzNsVy85cVNUSW42UVZKaEtsYXVxSlJCVWlCK2hHS3BEVXlvUlQ0?=
 =?utf-8?B?RG5qZkE2R0dubWRuUjczTGg4OHE3K2VkbVVHcEtiUWRZRUdCOTdGMHV2Tndo?=
 =?utf-8?B?bE8vdkJPTXkvc205YnlaZXh5RlZNLzhKZDdLdjB2NHlsOGZXZlU5SEZLcFpL?=
 =?utf-8?B?aTZaeGlST3gwem41YkdheWdnVmR5TmRmRkp3SEN4ZVlxRnhBTHZNaWZkUDlt?=
 =?utf-8?B?YkpGL2RFbEpqYTkwV3RIVXBQRkhhOGtJTFZGZ3Iwb3FiMXh2R2pCR3JZekFv?=
 =?utf-8?B?VWJjMVZseDFVbkpMSktIUmFtWWp0Ky9Ec2xJN3A5anFUQnhuOXNqWUtqOGQ0?=
 =?utf-8?B?d0NBVFRoLzBEWnQzUWVuWmZmS1VieWZDdVF3VEJ2aXljOGdOR2dUVnlhSUZ5?=
 =?utf-8?B?VytQQ2Q1ODJmekNzWUJXcWFnN1JZUjNHYU91d1FERnM4WHI3eTlDYzZUTDhZ?=
 =?utf-8?B?NnBwMlovd1I5SnhVdkdmcFAvVGYwOC8yd2NiWjZlMm4zWFI2MEw2Y0Y0VWRQ?=
 =?utf-8?B?dTY2b0hWRlpWSGtaV0owRzJFcXFIcXJub3NhcDNHOEpFcjArQW52VVladUlu?=
 =?utf-8?B?Vlg4aTBTVkJmd2ZQTkdkVE1VMWNSTk1RRGpxZzdCak1PdFRsY1NJRmRvWU5t?=
 =?utf-8?B?M0Fnd3pGL2J6SnJTTkZuc2VPVzljeFlZa3N6UC8wWno2NFFiemlYU2gzRXdW?=
 =?utf-8?B?cmpMeUhNSHdXdkp3bU0vTExodmtxM1p1WUQ3RzIrbVJvMXN3MGtVQVJqVjBm?=
 =?utf-8?B?RHNJRHg3K3FON2NDZWpjSjZIT2xzdkErMDBRT29iMkdZNE5tSTk1Zmc1WXNC?=
 =?utf-8?B?TVpBN0czMVRhMERSZFA4YlI1V1c2MG91YkErTGRzQUNTd0NwWFV0Zz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 26c86577-5e70-4b0a-9c63-08df547873f3
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:40:43.0608
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lgXENtvFQY6aiuPazl7onYM4umO7poSSbWWbqLkDr4TXfDNiJ4ed0+O2dbksUWVmNmmUzmE+8rdsib7QoC/aHw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO2P265MB3547
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: D1E07180009
X-Stat-Signature: w1uebqfojw37g6368jjobnuawzcj4tcy
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796658048-393159
X-HE-Meta: U2FsdGVkX199czWhIgeFp+NTFdnMEIC5iGMsx91/dKMhA2suYuliq8iLUrbsUQ0rvw7iU3Hlvj+XrpE8g2yyqS7N/cJIh1saoTqrZ3um62iM++6w/C2DJnGmmsvZjYxC8FOqvOK1fYPpxaSCHNbIn9yiPPiBM8mq5gC9gAhcSs1jrV8S/5UWCC+naT5F6VUZtcOx9BNnMGM56c7xgjAc/ngm3leqI4alxRr1+YcsjR4QWSEaKIMPb9pjKw3+pnOiG9jkac6p3UJmwHA72hhl1nHW0nO8qpXOW5e5rtV7V6Mhj/UKk9BU5kxATh4SjoXzGkEt9yBE/aL2L3CGEqglGzRc5vd/K5EwR32gXfYcp+RgBm0yFBQMS0AyzXbFcpqs9fixbkhbrydk8xBldc0vJzopkSMN5EC2QtTi3Viw/PwSyfD8nReH8Ty0S+02rg7/yYVylbaQC5qxbs6TCG+nkt4iyvDnbtwgHUTrs+a0/MyHnCrFoY0RJPkegmSDTkhzVjs3+sxrlG6ge2h7MXDnTFVfuG6jV+rA74NhlnU+85ejpm2Wr3Gjf7DbteU2yO2Bl/6iANRaw0mh5lneJU6nYPvzXw7876a1Hgw4HqCNri7FWdA7yadKsSIjDjoyhPqmsc9RPPOSL00YJQ7cZ12jUtDspPYG7MkRCuuTeJKqCyVJs3eMSNEpcv0S9QG7LKsSF7x1bto+PM/gz/1flS1JmzgwapQMNYPYSF3e99G4Uo31Ms8ko+eZNUROwWb1FjLSoq4DLzklzdFh2wMgd5GbP8PCFpxAuA0PHZlk0MBrmQXwkqY5sUOgr/3FJB8aEv5sCfOtEoswdi3iRLWrhzNvsURsouBPuAZW/NpmT+jNrQekOrnVr/g3Sz4r6dyxBFWkaJ4sf761Y55QGWXlKWmUajcPzUMuZTo45mi5ZMRCTFMlHhC2nPryQm4RggPpRMpVgcPEJTEKRoz9gyErpqF
 k6xlGI4J
 U/1BW4QJusDo9UoTgoAxSfVT5b1MOT0Gz4EevLWnU08neUAbjYm2NDUHNUSaOVplRXOqXwrR87sEDx5t8myWsittiShqj2MAusCjpwHxSA6tXQmNl0Dm9MX/RNt9UX08CbjEgsfF5zK7GmKKXSZEtNnTu9SnLYxWPAR3KDE3YlTul58nX/1F2VnwBkarGxtlY3pKH9sb/Et5AU0h/knKTr8q6UZB3ZGshMq4WeSbUBJR+X7PcNAn8Gk/ZeU+ZuNWMnWcrOm8jn2V41t7JfeYMSb9kW8ys81RLM4XsjnCexpUwxwNQfuhMpJo2IfolY3S8uOLTsDuEE+vpKdGSsFyhkaqKAMf0Z8TMvwaCDkxNPpUlOmEI3fpv4BUD/Dd1UDNwlbCg6wWG5NZlgaVfIX1fqBLuUAoGwBfm/g+03Azi5SL7gu4dL4yQDsb2HgQEb2wOov9blT0djmQRO3HAJ5tkC4EdFNjTqLp4SSDhvGAFj12Y3fX7W6nYgigN+PtO+ckD0hZBhYRVFAhrCZNGgfCpkcF6sUE5nSVzGs+LN1bTfGTgrFkwWo0PRHyItG6G9MyBcFOEFPDDKSHfbT/JJImbpkpGObUXnjqjlb+KyRCRz5FL3gCpIar9VVJ0tsmFcnSaizaQq/WyzYHZ1OdWW8e4NG5e+of9PyXCYyziciwVdTnjhf6MVwqnPiOs66+Hu37y3CpFFZ99WLjEyGDZZvG/H/GRf/hNlCx6Af8eRtIUcK4hB6rDYzrTGCMQyVzWQLgKrJLt6OAvX6ApJKw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 7, 2026 at 3:33 PM GMT, Danilo Krummrich wrote:
> On Mon Dec 7, 2026 at 2:51 PM CET, Gary Guo wrote:
>> On Fri Dec 4, 2026 at 4:17 AM GMT, Simon Song wrote:
>>> +/// The registration of a VFIO PCI variant device.
>>> +///
>>> +/// Owns both the VFIO device reference and the registration data, tyi=
ng
>>> +/// resource lifetimes to the PCI binding scope `'a`. The device is re=
gistered
>>> +/// on construction and unregistered when the `Registration` is droppe=
d.
>>> +pub struct Registration<'a, T: Operations> {
>>> +    dev: ARef<Device<T>>,
>>> +    reg_data: Pin<KBox<T::RegistrationData<'a>>>,
>
> This should just be T::RegistrationData<'a> and Registration should be
> #[pin_data].
>
>>> +impl<'a, T: Operations> Registration<'a, T> {
>>> +    /// Allocate a VFIO PCI device for `pdev` and register it with its=
 callback data.
>>> +    ///
>>> +    /// Returns [`EINVAL`] if the PCI driver bound to `pdev` does not =
manage DMA ownership, or if
>>> +    /// it provides an SR-IOV configuration callback, which this abstr=
action does not support.
>>> +    ///
>>> +    /// # Safety
>>> +    ///
>>> +    /// The returned `Registration` must be stored in the bus device p=
rivate data of the driver
>>> +    /// bound to `pdev`, and must not be leaked: it has to be dropped =
while that driver is being
>>> +    /// unbound from `pdev`, or when its probe fails.
>>> +    pub unsafe fn new(
>>> +        pdev: &'a pci::Device<device::Core<'_>>,
>>> +        reg_data: impl PinInit<T::RegistrationData<'a>, Error>,
>
> This could also be a generic error E.
>
>>> +    ) -> Result<Self> {
>
> This should return impl PinInit<Self, Error> where Error: From<E>.
>
>>> +        if !pdev.driver_has_managed_dma() || pdev.driver_has_sriov_con=
figure() {
>>> +            return Err(EINVAL);
>>> +        }
>>> +
>>> +        let dev =3D Device::<T>::new(pdev)?;
>>> +
>>> +        let reg_data: Pin<KBox<T::RegistrationData<'a>>> =3D KBox::pin=
_init(reg_data, GFP_KERNEL)?;
>>
>> Eh, why does this need to be boxed? Actually, why do we need to allocate
>> separately at all? Couldn't `Device` just hold the registration data by =
itself
>> instead of having to hold a pointer?
>
> Yeah, it shouldn't be boxed, but it also shouldn't live in Device. We do =
access
> T::RegistrationData via Registration (see below),

If it's part of the device we could also access it via the device.

> plus the registration data's
> lifetime is better represented by Registration having explicit ownership.

True, but we also don't have unpublishing methods so the `Device` will alwa=
ys
have a reference to the registration data, so whether having a dangling
reference in the `Device` or having already-dropped-data in `Device` doesn'=
t
look like a big difference to me.

The only mechanism that prevents `DeviceBase::open` from touching
`RegistrationData` is the assumption(?) that it won't be called after
unregistration?

Best,
Gary

>
>>> +    /// Prepare the variant driver's state for a PCI reset.
>>> +    pub fn reset_prepare(&self) {
>>> +        T::reset_prepare(&self.reg_data);
>>> +    }
>>> +
>>> +    /// Complete the variant driver's state update after a PCI reset.
>>> +    pub fn reset_done(&self) -> Result {
>>> +        T::reset_done(&self.reg_data)
>>> +    }
>>> +
>>> +    /// Signal the VFIO error interrupt and return the PCI recovery re=
sult.
>>> +    pub fn error_detected(&self) -> pci::ErsResult {
>>> +        // SAFETY: This owner keeps the initialized VFIO core device a=
live.
>>> +        let result =3D unsafe { bindings::vfio_pci_core_aer_err_detect=
ed(self.dev.as_raw()) };
>>> +        // The VFIO PCI core only returns results `pci::ErsResult` rep=
resents.
>>> +        pci::ErsResult::from_raw(result).unwrap_or(pci::ErsResult::Non=
e)
>>> +    }
>>> +}



