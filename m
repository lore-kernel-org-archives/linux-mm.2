Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 817E1606A697
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=Gb/L/LJt
Received: by kanga.kvack.org (Postfix)
	id 91EF16B05B4; Wed,  9 Dec 2026 09:20:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8F6FD6B05B5; Wed,  9 Dec 2026 09:20:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7E53B6B05B7; Wed,  9 Dec 2026 09:20:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C1BEC6B05B4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:20:24 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 4D36A4041A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:20:24 +0000 (UTC)
X-FDA: 85524654768.25.7549C01
Received: from CWXP265CU008.outbound.protection.outlook.com (mail-ukwestazon11020136.outbound.protection.outlook.com [52.101.195.136])
	by imf24.hostedemail.com (Postfix) with ESMTP id 18C13180010
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:20:20 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=garyguo.net header.s=selector1 header.b="Gb/L/LJt";
	dmarc=pass (policy=none) header.from=garyguo.net;
	spf=pass (imf24.hostedemail.com: domain of gary@garyguo.net designates 52.101.195.136 as permitted sender) smtp.mailfrom=gary@garyguo.net;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796826021;
	b=o304aLvr/T9thzH2R9Sc9PA1B8VkbrIcXkfDJajOQWCWC+QKOd+3hdwusUkCPTFyZQtMoy
	AfGTkxHSZg18kLMmb3w8zG1Es2SRSKek8NQL4e0cKb6lmLU1y3+gMrMza/NFaaqiLsA1qN
	v5sP9qLOAOU2E0Bu4FebvNwEUlKAuFE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796826021;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SMnaXF5p4wCxAlK8iaMnC6AUBc/ctfYmsVZTdEzg1Y0=;
	b=7hQjpgAQUaM1Ix5eqeYsA5WT4kuv+1d77ueTGjbs2oAtyYE4jqSYU/wmpoozGSbmL/n+zs
	vjBk7FYbJ3CKiak3iqVX6JTa8zNF9A9OGzXJ4gxbXsSkcBDjqvlaTAI7H70JlDuUtL2YOO
	/Ak7reG/M3LfaCPCifTzojv6DpGmJO0=
ARC-Authentication-Results: i=2;
	imf24.hostedemail.com;
	dkim=pass header.d=garyguo.net header.s=selector1 header.b="Gb/L/LJt";
	dmarc=pass (policy=none) header.from=garyguo.net;
	spf=pass (imf24.hostedemail.com: domain of gary@garyguo.net designates 52.101.195.136 as permitted sender) smtp.mailfrom=gary@garyguo.net;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wZjT+qvlsV9i/WF0siu/r7m+/5gVMBNAzWC0sYw7nUT1jGdHDifIMOqC+C1n6Zf8hqpIYMM5lPfEy6gXaD4QIt7ORYMdZLj1MYWpPFqglXm2oW8kU6fKzM9eZCMlTEmmS/PFQYOcWySHU3lU9Pwcae3x44GLg+OJy+D4l+j9Pw2gBjcsiT1QiNL8vJvoAR0o/1nihW0okHPx9NB7nrQrmudoULMN2VgeHwlMUvf2UhogKEDy1heYNAe/jVNnwt1+Kh/u4CHBkerHjFg36JnDZUeZMRPhYvgUx/aNRz5y0QFJBHHeL2DIuj10L/tagom0eTebkApz87zJc/yBQV798A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SMnaXF5p4wCxAlK8iaMnC6AUBc/ctfYmsVZTdEzg1Y0=;
 b=KfNIkm+B3kRu4W8Bbf6KA2cdi8/GAcZC/PnbfZ5pKKZOERSA06Z3Z5+x3iMIaaIs/rabIc847embt51/5n/XJeieZpGtUKchW8hymbSrHF+FqId5V+xV9cxyztXivaHQS1Ht1daUOXBOQ6bOHgni+vxxapzJrRcDmzNa6pMGI5GOKtsXOgd0e6+qcZEsxzBoB2SQLmHhWN/SUR3wUAkQ0TzUuTZ3DgMan9RZSTtD3q/G7cJaG/99o7VeNZ+pWNLFav1QIWB9L+wTcpa1p1IWete9Wh7tmCaxSRYRahaDfDnyozyaxLzsMzR54AS+M0AItqTz5ldB1XwVC0hohbVx/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SMnaXF5p4wCxAlK8iaMnC6AUBc/ctfYmsVZTdEzg1Y0=;
 b=Gb/L/LJtrc69ZmiZo8Fgp704iwmLQfVz8YtdBSrkpMuwnILIGEupyd7EzoLmppedhmhxzTFZHmsNIMquBfof68p8hsQwFIhehBrYCzbedw29usyex+Hmgc+NynmokC8GvyuwtV07MwV7WeQFbnd3DwyzRKYUK8ZY2n28NIUyVJc=
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO0P265MB6440.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:2cd::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 14:20:14 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 14:20:14 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 14:20:12 +0000
Message-Id: <DNG9NUJ3ZBEQ.29F42R09820FS@garyguo.net>
Cc: "Philipp Stanner" <phasta@kernel.org>, <rust-for-linux@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>,
 <driver-core@lists.linux.dev>, <linux-block@vger.kernel.org>,
 <linux-security-module@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-pm@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <linux-pwm@vger.kernel.org>,
 <linux-usb@vger.kernel.org>, <linux-media@vger.kernel.org>,
 <linaro-mm-sig@lists.linaro.org>, <linux-serial@vger.kernel.org>, "Oliver
 Mangold" <oliver.mangold@pm.me>, "Viresh Kumar" <viresh.kumar@linaro.org>,
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Subject: Re: [PATCH v22 4/5] rust: rename `AlwaysRefCounted` to `RefCounted`
From: "Gary Guo" <gary@garyguo.net>
To: "Markus Probst" <markus.probst@posteo.de>, "Andreas Hindborg"
 <a.hindborg@kernel.org>, "Danilo Krummrich" <dakr@kernel.org>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Liam R.
 Howlett" <liam@infradead.org>, "Uladzislau Rezki" <urezki@gmail.com>,
 "Miguel Ojeda" <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary
 Guo" <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "Trevor Gross" <tmgross@umich.edu>, "Daniel
 Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein"
 <tamird@kernel.org>, "Alexandre Courbot" <acourbot@nvidia.com>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, "Lyude Paul"
 <lyude@redhat.com>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Christian Brauner" <brauner@kernel.org>, "Rafael J. Wysocki"
 <rafael@kernel.org>, "Dave Ertman" <david.m.ertman@intel.com>, "Leon
 Romanovsky" <leon@kernel.org>, "Paul Moore" <paul@paul-moore.com>, "Serge
 Hallyn" <sergeh@kernel.org>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Alexander Viro" <viro@zeniv.linux.org.uk>, "Jan
 Kara" <jack@suse.cz>, "Igor Korotin" <igor.korotin@linux.dev>, "Viresh
 Kumar" <vireshk@kernel.org>, "Nishanth Menon" <nm@ti.com>, "Stephen Boyd"
 <sboyd@kernel.org>, "Bjorn Helgaas" <bhelgaas@google.com>,
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, "Pavel
 Tikhomirov" <ptikhomirov@virtuozzo.com>, "Michal Wilczynski"
 <m.wilczynski@samsung.com>, "Ira Weiny" <iweiny@kernel.org>, "Matthew
 Brost" <matthew.brost@intel.com>, =?utf-8?q?Thomas_Hellstr=C3=B6m?=
 <thomas.hellstrom@linux.intel.com>, "Johan Hovold" <johan@kernel.org>,
 "Sumit Semwal" <sumit.semwal@linaro.org>, =?utf-8?q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>, "Dave Jiang" <dave.jiang@intel.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Saeed Mahameed" <saeedm@nvidia.com>, "Zhi Wang"
 <zhiw@nvidia.com>, "Jonathan Cameron" <jic23@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261116-unique-ref-v22-0-12029383206d@kernel.org>
 <20261116-unique-ref-v22-4-12029383206d@kernel.org>
 <e4c77581b1c09f8e0c8be570283f653a2a7e2147.camel@posteo.de>
 <87tskm4mjw.fsf@t14s.mail-host-address-is-not-set>
 <f5adae1d6a9bf6339264f95754fe6430b281dbfc.camel@posteo.de>
In-Reply-To: <f5adae1d6a9bf6339264f95754fe6430b281dbfc.camel@posteo.de>
X-ClientProxiedBy: LO4P123CA0046.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:152::15) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO0P265MB6440:EE_
X-MS-Office365-Filtering-Correlation-Id: 59b3ab0c-9ab5-463b-8edd-08df55ff8a73
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|7416014|23010399003|366016|376014|1800799024|921020|261022105027099003|10067099003|261028144727099003|56012099006|261026140227099003|261026121527099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	umHxjb6q18wi9FvK7G0cs7zuRMp3oDQ87x89jr80UG3Ujch3tYYf4Il+gCP09q4j7tp+Z+2BMI+flkhHlPMSSlc7N+cy/taF4koaglADqtGe4cOQZEYfbaTK2dVCzF5nAN0DC78mbj6HL2YPQNSE33/wu+TD0A6utiNNEFsdCnDc+0OIcytXEge6VVeRSOlQwCWmrhyGcMcJufnZPYKOKfXtc9oN5gwq8W9kUQFOJtIGlWKFiSd20+ZfuZkg9BiWFAwwhrlDnpnYNNzU8OCUTCEzRXacLNy7Nbbjc5vkNLfRqQmT8dzOh9wZnBziTy2KcPjy5TVJEgb8UVJ2cEQ/RFNd+CGr4ikz+iT89nigjSGofgpdFDaoWgQP+8Iaf+22V5yVvYnZHgb6g3Xy2EmyGU1gyYOu3bklGZnR8u37/H3GMlgBrvFPtq/dzH/VXS48bdY9JTPVNYEOZAIModRMh9mca/3I6t6tMEwtuUN2oPwKHmpdK2fCG1CeFehxNcepcTlFkMlng+KybaiMXHG49OsiV27DL9DEa1HzYNmUz/HoXEIKAkvbxkslCV+4WF/ofaFo7mE3SKsLlGtbFXXtAPjNebJ4aa6OmObY+pBQ0tla7uxHwlM++yfZSzXmqApQOAdGN6/w+9y0/6Xb0LzpwOpmZQprpCEbMbu7DUUkld6UEEvqZaVu0j3lB9WiefhM46068y0Csp4XHDMOmRVdHw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(7416014)(23010399003)(366016)(376014)(1800799024)(921020)(261022105027099003)(10067099003)(261028144727099003)(56012099006)(261026140227099003)(261026121527099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?T3U3YXZxMldFeC82SXBCc09OamNDcDB5dWVEYXJxQkRDWmIyaTI0VjNRMWtV?=
 =?utf-8?B?Wk44U01sMkh6Y1V3R1Q3VUxBdytNTUdNaG1vSDB2WUtqUmtoUDlxMEV6TExO?=
 =?utf-8?B?WWZaWlpadm5DZU1CVXIreXVsbDJEUmNWSmd2MXIrZ1VHaFdQbSs3UzE1aUpC?=
 =?utf-8?B?T1k3SExhN21jTTZuZERBWnhodHh0WGU0YmM5dmRhUjZ4TnFIY2ZuUWdoS3RU?=
 =?utf-8?B?N29wZlNvdDFQR3RWM01YdCtTWFJMNkFUaUxmaDJnTkp2aTc5ZEE4a0FjOFo5?=
 =?utf-8?B?elcvVkZYUS9Ibm9BbnJTVzVvNXA3TVlmMGIyemZxTENrOXlVRUgvVEtRSDgx?=
 =?utf-8?B?WWxWbmtEZUZkaVNKMEt5bGVsRVBRWFgvaUVjdWFLTUh0N0p4d0kwNGtIbW5H?=
 =?utf-8?B?NEJMNEZFODAwR1hDMWNZQUlBYm9mL0FlUmo1WFluR1pqU0ZaMGN1QXV2R0dh?=
 =?utf-8?B?bFI0UVJTYitOSzNOVnpBV0loVXpwK24ydldXRE5UMEozZFVVRE13b3NURjNm?=
 =?utf-8?B?NHJJLzE4Mll6YmZZSEFXS2dlK3h1aEZPbFZHb1MwcVlrR2R6YTFranEzY0FC?=
 =?utf-8?B?VW1Ic2oyTmFyT1FlbW9jTW45UXZSZTFjcFpNVXhiZmJvRUZiQXdwVFJPbUdE?=
 =?utf-8?B?SzlVRENkRFlGbHQ3NGRVN01xK0pXazhnTW9FclhDSklZUndOakgwaEhPays0?=
 =?utf-8?B?a0orVnVUamx3emRpUnlPSnU5R3J1VzlwaENKb216dnR4ZTZRVENDbUNXMUl6?=
 =?utf-8?B?Y25BKzdzUkNuMmhpZUhhVDhsTUcxRk9ZbjA1bUpNL0lxT01FcmtZSnk3TXZJ?=
 =?utf-8?B?VDJXb3dQK1hnTnptaHBsS2hWOFdFWkRhT2pDQUtFa1hHOEY5VWFqM1lIR3lT?=
 =?utf-8?B?OE1DUm1RTDB2RStKU1FNdUZIQldiZHR4QnNzZ2xkUnRjTytIbkRXc2xBSC8w?=
 =?utf-8?B?amJOSmdKTS9WRlZpbXk3VTNhd1NnMThkS2FialFCRCtlT0tURVZPdUM4YU5E?=
 =?utf-8?B?c2Y0UnQ0QkRyMU9PRDVYejdmWmVVN0VYUlBQV2FRdyt6Q0tXL1JtbGFmSW9U?=
 =?utf-8?B?bW1jcWlCazl6MDRSTjJyNE1weXUvVlN3WTYzS3hIcnJLZmJteE5vT1lPUHly?=
 =?utf-8?B?WW15by9uUUFtaXJaL2dKTEIwM1BGbU51SkdseUtrTEpNTzhiYUxjY25ZTXdU?=
 =?utf-8?B?aHlQc0lwMHRteHVxNU4rM0FISjFTU09uckt3eWp4b1EzOGMwYnVRcUQ5Lyt5?=
 =?utf-8?B?aWxkOWlyb3lCT2N6c28zaDNMOG1EZnRqM3pWaVY2bUlESkFFM0xEOWVVdE1x?=
 =?utf-8?B?em5nMWpTc1A1YS9rNDJSQ1B2YnE2VmV4LzNrZnJqcjFTbjdJNjlBRE5oNGd4?=
 =?utf-8?B?d0J1cGR1R0E3dlUzL3lpdEhvSDdiNmMxbjhabjl4TUE0WEhPNUNhZjdYUUZy?=
 =?utf-8?B?dGtGbTN1a2xrWUZGUnU0Qy9aVm1RYU5NSVF2RGZ5TGtrM1Y1cjJNVlFDYU5L?=
 =?utf-8?B?VXJoOC81SUJDeTQ3bGt0TjJhMHZDUGdnVXgvbC90ZjlaQ3VzS29XQjB4NWpt?=
 =?utf-8?B?V0RBSkhFL2h4ZEkwWTBYdk9ZaXlwdnppNW9xb1BER0hDeko0TExhdndzbEFa?=
 =?utf-8?B?M2dOZDBDeGJLUFZKdjBxbjlyWnpaK3MvMy85SFZqeE11RjBjaFhZMVp4SUNh?=
 =?utf-8?B?QXdVMHh3amtITG0vcC9nNng4Q3g2OHMzWDJERzk2VzVwSThMckVGZWNCMk1u?=
 =?utf-8?B?cmF3OVdaTnBvUjNURDg1NHVKdWJEVE1laDBHd0VoUVpIZTZQSmpldlppc0R5?=
 =?utf-8?B?WlBaWm1TaFNWRDhwUkdHTlg4dzJ5eTh4UHB1Yk1kNlo4NlpyMnRxN0N0cmpB?=
 =?utf-8?B?NFJuNzVOTmhoZHJoRktKcC9ZOWMvOUdMaEQ1Yng5Y3I5WUQraU5qYnVrTnpr?=
 =?utf-8?B?bGw5T3lmUzRLalVDUWpKWldXWSszS05Zdi9mSWtvbmV0R0JUT0V3ZmhNOG42?=
 =?utf-8?B?dEh2dHVvczl6Z1NLNi9LQkxIN2IrWGM1Y21tNmpzaW1Pb3NWaGdRbEhsWVht?=
 =?utf-8?B?WUs1bDZhT1YyeWJuSmJKRi8yL09pdVhHOFBDSWhRa0I3SjlaRFJlVFpKOEVN?=
 =?utf-8?B?WUkya2tibWF3Qnl0bGhxZk9SMUY3MWZrUHdlcnNPazRtOWtBZnZtenVuQXBX?=
 =?utf-8?B?dE1HZDROSUtkUmE4REhUb3JSUlIwWGN6cEJqcTIyVFpHa3BVSmpxVy9RYjM4?=
 =?utf-8?B?QTNUcWpFbUxNRS9Zbmg3dHJpWjVaUGxhK0gxRk1IOWVrYWcyQkVwMWJyNUo3?=
 =?utf-8?B?Z2dodmJVWURLbDRFVVh2ZWZIYldwQnNUSUpKS3N4dmVsU0JkYnRYUT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 59b3ab0c-9ab5-463b-8edd-08df55ff8a73
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 14:20:13.9880
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 60r/FqIcVMNzH6uiBFfziDELKpKWgGWQYE1BirKtSX+h81tWTV7F/EwCHIBA13zaKjfeCv1u/89qzB/Tp/8xnA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO0P265MB6440
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: tcasz7wbxwao5yn9n33mr9pgkxym74ca
X-Rspamd-Queue-Id: 18C13180010
X-HE-Tag: 1796826020-770913
X-HE-Meta: U2FsdGVkX18D1QLa+HGkgWE5QRlPi/FZWbljH22vtK2cagu1TzCLsPryMptlSmH/JnO/WBoNE6bItjZ40j1hxajalF98RS2ISNLSuuCbWnSxCiKkcrYwbHwVm/4CCPqDwrmxBx2W1TywDsP7yzN2X3r3xIeE88TIYobOAaqAWlmIYPfaMrDauVJHJ1Z7qkmKxGXX/X7R5uUHNS7tMNW1ShSs0l4PbgrksSRNmgKb2lMJJWfR6IgVQrqL1Im3SD+a2PYGhHfUgdMwfNxCxHsT7XNsyoxM+hiYwJ8+z7pGyKDEatHmruYFYocWNh5VHKtndl8IAZzbkPE7TYcbs3iBtoNxhFqJ8k6WfHjoUxAaK9sWzgi5bb5zMmvxBpWHdB2KQFU4h0cUaVAHCOvgE/V2hMSjzqrfacNonPXLO7CZhQa+LHShZ5phXD5zGW6WMO3ECk9TTwHJk1+Fh2sqUf/bKU0EBnclKx0Bl3vY301mBPSzb/kp2WUwPYz3ryY1RUUh7zuGw0um1epLtd4nK6Ch48lPjVp6+KkYIleec3nfacIVuVCTkYZcnSSgA7ZLNpZXRmU135F+TJMTgx0Q1SCXXJYNcjrXsFPUREP5WRkjdwPxGdhtQ3BVx5j/4mOPhvD7sjCimpcgSiT7Zh0bhnpq6o50dinGo8TvFmRHRq9o9dE2qgavx8JrSTOCknLnf2PT/rvx+d0NGkP5twfes13g2ZboLgUITsjT1/xKTMhsBK5sGry9YSJXCDVn6U1rg4KdCkcQnQrbbukDoF3NSF0AaFiMEXMPz/yAhFMy7e/Bx32inL1CCxQ6XplKKX6qx1jNoI9umuy9IlkqqBNqQi1KTEjFY9U+wRU2R6ruUVezm/fulsS8/uYB+4bG9irbCFRK11ouel44zwIjNWLlrpEf8mBmyNECXpNKwtum6T4/VgB9B1JiQ09rODOBv0THCbLcCdtr/ujysyDZBnP1GA2
 pzz4a61I
 gj3AZPqp0HzNk44a7eVK+vRysUBnBBPWA/jOrogUVsSyJKpEn98kS0t6hZGQt+zS7z0S0tJHwKyYL8VwviCfnzfF2j5WZv/eJdAxYhfh6YwO5Kk/2RuPKBJgIexsjsCxoVSFlQ5L7lkV8Mdf20UyNyy9xLsfxZUxHG7nJJj0rNadi1kkZTRbWnpAEIrm4/mJheOGaD2QZjdTN7FWO0vLwqmIsftxBkb0Lzkmak1oWz3PcezOIW9TVZjBAauXMrhtLEyeKPuvD2jgoOoExRL2KZF6cvgMJ7S/VWzQf5eaKXLM1+Sw9UqI5u50gHCg/Uyu9W5Rz3fOtQ/cWZ1RRv4qfYBQRNAXg0Psz15KzKoteLZ8uzptVDeNsefVncbMUmu2ZXzZr2Lh7W1mLXsv+viJU6K4rk18j+cwSs2MN2rexnEvmqLO3pu24uiZVRYuz3++aNF7JR2/R9eY/CziYJQF3eezhToxeSAeZa9gVCdwYv8u30Ytu1u9TrPloYsYaXkS9zeVD7YR8Gwh271kH0o7GbZPb5E30JAECJJ5crvbsgnCTkPEYQDb5TvPOOSsEGWyEsTG2OC9Uz56DA8DnVGVFdRBlsLTK5LmviC986i1jpDhOz+TslDgNf2YBYjyPhZt86fjLVQiBtABogaefQUK4TS3BhlVo4h9XqwLpCxzbstAlCokZvGOC1GYAqTiOndv84ZQgtwk6stFLWDI4QYgua82X9pIrnQYQBHQ4muAgJQHqhl4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 9, 2026 at 1:29 PM GMT, Markus Probst wrote:
> On Wed, 2026-12-09 at 14:21 +0100, Andreas Hindborg wrote:
>> Markus Probst <markus.probst@posteo.de> writes:
>>=20
>> There are types that may be both reference counted in some cases and
>> owned in others. For such types, obtaining an `ARef<T>` from a `&T` may
>> be unsound, as it allows creation of an `ARef<T>` from a `&Owned<T>`.
>>=20
>> For instance, in block we want to have both `Owned<Request<_>>` and
>> `ARef<Request<_>>`. The `Owned<_>` variant represents unique ownership
>> in this case, so it should not co-exist with the `ARef<_>` kind.
>>=20
>> Before applying this patch, it is always possible to obtain an `ARef<T>`
>> when holding `&T`. As `Owned<T>` derefs to `&T`, without this change it
>> would be possible to obtain an `ARef<Request<_>>` while holding an
>> `Owned<Request<_>>` via the deref on the latter.
>>=20
>> So we split up the trait to allow types that opt in on the `&Foo` ->
>> `ARef<Foo>` conversion, and types that do not. To do this, we rename
>> `AlwaysRefCounted` to `RefCounted` and add a new trait
>> `AlwaysRefCounted`. We then keep `impl<T: AlwaysRefCounted> From<&T> for
>> ARef<T>` for the new trait so that only types that implement both the
>> traits get the conversion.
>>=20
>> Does that make sense?
> It does. Thanks!
>
> If I understood it correctly now, `Owned<T>` is an `ARef<T>` with the
> invariant that the reference count is 1, which allows it to be safely
> mutated.

Conceptually yes, although the reference count doesn't matter until it beco=
mes a
`ARef<T>`.

A type `T` can have no reference count at all and thus implement no
`RefCounted` trait, so only initialize the reference count to 1 when
transitioning from `Owned<T>` to `ARef<T>`.

Best,
Gary


