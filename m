Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E102D606A32A
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 19:52:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=fovZSzxe
Received: by kanga.kvack.org (Postfix)
	id EDDEC6B05B0; Mon, 30 Nov 2026 14:52:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E8E326B05B1; Mon, 30 Nov 2026 14:52:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D56D76B05B4; Mon, 30 Nov 2026 14:52:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 4BE396B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:52:39 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C5F2EA0C22
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 19:52:38 +0000 (UTC)
X-FDA: 85492832796.07.7652C5E
Received: from YT3PR01CU008.outbound.protection.outlook.com (mail-canadacentralazon11020139.outbound.protection.outlook.com [52.101.189.139])
	by imf27.hostedemail.com (Postfix) with ESMTP id E7CF840010
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 19:52:35 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=efficios.com header.s=selector1 header.b=fovZSzxe;
	spf=pass (imf27.hostedemail.com: domain of mathieu.desnoyers@efficios.com designates 52.101.189.139 as permitted sender) smtp.mailfrom=mathieu.desnoyers@efficios.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=none) header.from=efficios.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796068356;
	b=CpRT996efdHFQBqAU/kV7mflmAIfNnEnTmFAdE6/j3oHdBzd5FkTWxkyXUG2+8CuBSuw2t
	VqFdhHu/fI1e5gBg9LyQevarlrKg+2+bCSeYflFMeaQDKiv0AW2wZ3vNdJkNPm9YL1Gnot
	fRDu1+OtU1VPtUzM4ciwIUrsn2e/zik=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796068356;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9dNSIZoEf119m3qF6Gqg3ivwxSrNIGG5288biiGEHQ8=;
	b=8ZbPQtwq07owQvd7O3s+I1nbxBqp9ixugWRiEiPfM45CNvuYRwP1TDbxKrq1NQzPDcjH5b
	se/zBd9/9CJeFlnaCeXrhSwqzav/Rkh7sYgIH/bwgxNUsL9yzRO6CPzePbbHZZPZdcZW+5
	jZqg9yMdPUxbpbrbJhMk0kq7MEX02as=
ARC-Authentication-Results: i=2;
	imf27.hostedemail.com;
	dkim=pass header.d=efficios.com header.s=selector1 header.b=fovZSzxe;
	spf=pass (imf27.hostedemail.com: domain of mathieu.desnoyers@efficios.com designates 52.101.189.139 as permitted sender) smtp.mailfrom=mathieu.desnoyers@efficios.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=none) header.from=efficios.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FQealLcvmVR1a2YVyJttukVd+02gJ1YFgDh9nEKci5gZMX7NhOt7BY8/Wiuhzyoz3Lb91tpQZ8HMj0eAowLHParTxBgGDXtgIYswqXJZvPevL1godMZ++ABNcRrNmiamgirIcx5ReLrD8NP9p9cNwYpOLkeZAs0spO9flefDzYQKzHrQHacdtvCTWHhS8JqWJ0/xdm/NLYo4CczuqEfdjDjDUVeiq+mjKxD1eWKUcbixU1CVWpPZD4UneQyP1RFKz0ONQSEPkk8psESJKuczVzGP0aCuKo18Bd1lKLKo0fNltK7D96gjIguCB/H/3djl+iAXZ9baUn9Z102xwywlkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9dNSIZoEf119m3qF6Gqg3ivwxSrNIGG5288biiGEHQ8=;
 b=O4RydjGx8l5cq8nQSxTtm/QC2H/FOMwijv70sYBrHVKoIHYhKZ47OxvLBYlVnGuvZrUcOqX2oYqeEykT5LNNx+ZG8oTQGue/SjwDyKf4Yyw+P2sSDG6jaiYhcxeQqC9+bIiNwcAuukmgGyPJD8/oxgcEPBiVclDlq3G6jhWnv6HS/S7v1FN94amkiU1RrUN/JQVi+DK/Z8vMyinyCwf606wBE3ZXgQMxrrm95K9Zqzmquz0H98gb2C9sLEUYzw410XZ88ul3VCP+JoDcwWsqGQdnlEvKZlpK+yZT14X5/H3Xi0Y4Fh/txhDm4HiDUM3sUd9n0VkcvxgFrr3NbxQexA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9dNSIZoEf119m3qF6Gqg3ivwxSrNIGG5288biiGEHQ8=;
 b=fovZSzxebp392cSLfr4I0s4Rz6UTyzzqz7+LsKsyBIz+aSCj9EOxltFODinUX+U2tvEHEfiiUGK+htn66U0fHhZZA9sQN9bDKl0Qe/l1ywL5pISK2U5EZhCcjELyAePX6VjRy7uak1owVW2ZWwnrU5gd7mdJ7KMKBwbZHR1FUVi99/vRYaOh3AAKQBkAaXN5NXX9L83p5iBGleYuNPOe3+tdkHffxLe1x5TuIMAu8fel05vAIvYUzijFfKLxLXwMv/Y3p39yM1pkwevtElYyXWhsLjTk9gSf8ACRyKfLmSnq3GxhKTUtw+yyN+1fSWpAE3Fl0fvbHKqYO9Au8LQDdw==
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YQBPR0101MB8846.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:59::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 19:52:30 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 19:52:30 +0000
Message-ID: <d783e18e-d543-43db-9d94-2ade40e3c4b6@efficios.com>
Date: Mon, 30 Nov 2026 14:52:28 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 00/10] x86: Quiesce text_poke() IPIs
To: Dave Hansen <dave.hansen@intel.com>, Steven Rostedt <rostedt@goodmis.org>
Cc: Valentin Schneider <vschneid@redhat.com>, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, x86@kernel.org, Thomas Gleixner <tglx@linutronix.de>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Josh Poimboeuf <jpoimboe@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>,
 Arnd Bergmann <arnd@arndb.de>, Frederic Weisbecker <frederic@kernel.org>,
 "Paul E. McKenney" <paulmck@kernel.org>, Jason Baron <jbaron@akamai.com>,
 Ard Biesheuvel <ardb@kernel.org>, Sami Tolvanen <samitolvanen@google.com>,
 "David S. Miller" <davem@davemloft.net>,
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
 Joel Fernandes <joelagnelf@nvidia.com>, Josh Triplett
 <josh@joshtriplett.org>, Boqun Feng <boqun.feng@gmail.com>,
 Uladzislau Rezki <urezki@gmail.com>, Mel Gorman <mgorman@suse.de>,
 Andrew Morton <akpm@linux-foundation.org>,
 Masahiro Yamada <masahiroy@kernel.org>, Han Shen <shenhan@google.com>,
 Rik van Riel <riel@surriel.com>, Jann Horn <jannh@google.com>,
 Dan Carpenter <dan.carpenter@linaro.org>, Oleg Nesterov <oleg@redhat.com>,
 Juri Lelli <juri.lelli@redhat.com>, Clark Williams <williams@redhat.com>,
 Tomas Glozar <tglozar@redhat.com>, Yair Podemsky <ypodemsk@redhat.com>,
 Marcelo Tosatti <mtosatti@redhat.com>, Daniel Wagner <dwagner@suse.de>,
 Petr Tesarik <ptesarik@suse.com>, Shrikanth Hegde <sshegde@linux.ibm.com>,
 Dan Beimborn <Dan.Beimborn@qube-rt.com>,
 Pak Hung Vincent Chiu <pak-hung.chiu@qube-rt.com>
References: <20261127201221.434876-1-vschneid@redhat.com>
 <bd44c11f-6f2f-4b72-ad3f-a8a9af23c4c2@intel.com>
 <20261130124446.72136a89@gandalf.local.home>
 <75c1f916-5696-4ac2-8c47-5d44fa567e98@intel.com>
 <20261130135027.364e6272@gandalf.local.home>
 <85c2ea19-a274-4a64-b8bb-b30ba3b7ef55@intel.com>
 <20261130141551.48e2a4a2@gandalf.local.home>
 <cb598f55-5140-4ebc-a14c-aedb5a808b15@efficios.com>
 <08791bec-73d8-497b-8bd9-4787d5325421@intel.com>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <08791bec-73d8-497b-8bd9-4787d5325421@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT4P288CA0086.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:b01:d0::20) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YQBPR0101MB8846:EE_
X-MS-Office365-Filtering-Correlation-Id: 364c0326-fe95-4c6b-e8fd-08df4f1b7792
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|4143699003|18002099003|22082099003|3023799007|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261022075727099003|261022105027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	W2y9ztG406uqi1JkruyHDXzl+I/rVxGBYDiK5szA9bPaomeI/w2D3JAGcsE0IijnIoTHTMF3elgk5Iky0T0hsk3LfQ8iTDjIRjIKp/hAh1wUC2jnpTDNe9Q9Iy2nr3+XJ/vCNnWQjxAbn6plhU9K0W2Y7VlajQ9dStlCdWn0nHQc7qbw6P3P0gKG8qT9m/ooXJuYfhUF8lWP28BM9O2v4j6J2RGc5wMyt/owxuxl7x4RX4WQD3E9Ed4Jj8B6lQhbLUZ/mxwDl0zr17p4tYNEHErKpE6a5VZxJWtL27SDazcebl7Bc0MZHunJUAvzkszRyf+hHMQIOqoUxKE2FmjN/D0zrzQka6b+poi+XToz+/tE1bTxJZ6N7/7fKUBiLhJxA2XqQ9rNvwPel4J8P2uD57OqSrZAZGYN4en0IRmvwOGXaYt5QoQCBpJR03QtawYmw1OBeYL/zEmhhnaGMQXPWXhs0MwVjqMtWo+cwUC02uP7sPWwz5Z/6xhTOmftlugeN8uxg+oKUe2dN7nbNjMz1cNTXR0MoJfKF/7rlJZeshlf6ojjG8L642RAZZresw/VPjGA4Jjal6Iw5DEHlPVc7voTrgH/VDPqmOVlgvFbrRM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(4143699003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OW45Mi9TNHV2YW1seXRHN1FGcUl5T3BaSzRmSGtFaE85aWRiMm9QazMrT2FZ?=
 =?utf-8?B?ZzVxSW5iNjlNY3prT1RrSWhLdFhCb1BRbGFFTzd3KzM4ZmwvY3pUUDBIOEJL?=
 =?utf-8?B?UG1YcW05aWFUcldrUXZCTCtJQmcxSHZYS0k2YWpXbFQwVDB4SVFvbitLa2xi?=
 =?utf-8?B?U3FRVTNTS3ducko4QUpLL2lUcE1rYlM5NGJ2OE4zZTNZYjN5dElYblQyNDJl?=
 =?utf-8?B?VVVBbkhoZjRDVlM4TmczRHA1WkkxREgvVkJNYTVRajlnbGdaZm5uMGFqMUhZ?=
 =?utf-8?B?bXgwb1crZmxnaHgxVHREVjZLSXNBTko4UUE2bFByL09TVEkzMnV1SlRqaUpl?=
 =?utf-8?B?RTJqT21CREdGdXJYVEIzMjB4dE5vejdKWnJVdkNTWjk3Q3FhUzlaNzdndy80?=
 =?utf-8?B?R1pOZit2VG1nN1FaamRXSTFYKzlrVzZ5dTY1N05kNWRzUjlDWlRuN1F1dlBl?=
 =?utf-8?B?Q3pzd25BR0hpTmlIaDVzVzZKd214OUEvbzZ0TFA2ajdyY3lHM2pMLzB4aDJR?=
 =?utf-8?B?R0RvOGVNVTRvbk9Kcm1EOW8xVnBKeEU2MTlsYVlWYitaL09sMm9zUDQ1cXE0?=
 =?utf-8?B?bU43VDRiWWFFMjFmZWw3aGlvTU5IMkc5T1pmQmQ0b0l2bUkreUFaOVB6Z09N?=
 =?utf-8?B?NFhkSXRHTzQxRGpMdUJ2QmROcWJ5MkpsaWNST3JabURPaEpFN2hwcFQ5aUp4?=
 =?utf-8?B?cXFuYlJOekxNcWRhejMyeEFaeFM0UjFNOEZ6MUxPZ1BIRWZMK0JidG1KakJt?=
 =?utf-8?B?NTdOYTl4U0t1RUxsRFpRVHVyKzVVY0ZKTCs5eVdhdE41UUNYWlFxWlpHcjQ3?=
 =?utf-8?B?TDhSK25DZ2crMTdESzBlOTJtd0x1M3hNYVd0dmxWR1RsYUVvSzJZVkZXVEd1?=
 =?utf-8?B?QkRjVVJISjN5VDR1SjV0cGtuZUxoazN4eHp0TU9RV1h3YUhDZWFUSmppMUJW?=
 =?utf-8?B?Z25RdVpIdnlEU2g2QUoyM1hpS1l5MU5wL1VFekpVYzhiWEZKVTNkUEVTTUIv?=
 =?utf-8?B?UjU5SjBiS2FqNXovM01MTW5IM1Raa044cmRFY0ZGQ2hvMVZxblhFZHZaVVUy?=
 =?utf-8?B?MkNPRGoxWGNYeHRaRGFnd1N4cllzMnp3dFZ4VklnQjh4RlJ1QjF4WG1NZldL?=
 =?utf-8?B?VDQxRlczODFRaEZQaENueis0cU41UVBnY0ljckhuSHFvdUcyeDZoVzFpRWxN?=
 =?utf-8?B?aG15RVRpMHdQSjBoeFFiYTRYTktEdFlOZTdCQ1lhZWtFNnp4ZnNreVo0UktI?=
 =?utf-8?B?elVxTWhyYTNQYi9qSnM3RCtOdk4vc01uTE5kS3lPMUlIcGo2NEd1ZnVJSzdD?=
 =?utf-8?B?Rk9tMFh0ZkdsOFJqNDBZQlNXL1JKTk5MeVlNSlgrWFZYa3hibFlnU1FaL0ZN?=
 =?utf-8?B?c1ZwZTlNT20zQUtFSDNVNDJTcXVCTjRvRVJHa1VoamlITEV1aG1SbGY5UExP?=
 =?utf-8?B?L0pFa1BndExmZThMMTVrTkgwWEpxN2lPdmRzdUh5c0NxeUxsY2p0Y21BL1Z1?=
 =?utf-8?B?OHdzbWtTUkF5U2c4RHZDaTNxL3A2UzI4UDVpZ0trRUNKb3FmYmkrMi9xVm5X?=
 =?utf-8?B?b0JQZU0rL2t4RlYvNmpHM1FWTS80WUp5V3EyQlpacVpXQUFNY1daQk5qS3E0?=
 =?utf-8?B?N2FQNnd2cFpJbHpHakhBQi9jVytKQnE2Rlg4YzkzbGFCZXIyd0NVVzVJU080?=
 =?utf-8?B?S3NqNzZRUk9ZTFQ3U0QyZFRkb3FtMG9hOWRPSGtybnN1Q0tFT0g1OVFNMTZ3?=
 =?utf-8?B?YUU4K1RFZHdXSWlOUm1TTkxnL05wWHltdTBBdXFqRFgvVnBLYnRRRTVFaUZa?=
 =?utf-8?B?NnFsOHg4dHo0YzlGdk9MeEQwV1RFRC82UnlQank4dXhISUFXK2hicXFaRFl0?=
 =?utf-8?B?d0I0MEdhNWRCbC9CcFBKZFI4YWJ0V1JEeFZVZWRoZytsbnJhYmQxeEZTdzlP?=
 =?utf-8?B?c0ZFd1pyTUI3aUc0L2VmTjNPOC9mZmVsdll1R2xGZ3hSSHZXT1NLd0tKVTZI?=
 =?utf-8?B?Wk1oN04yMjJFYlp5VEN6Z01FOEtaYnRwQ0ozWVNmbnJNUTFtdGtGcExxWXhM?=
 =?utf-8?B?bGpEZEZWMXNBNzZwNkJGUXZYU2NvaWJvRThWYkEzYTA1d002eFU0L3RJdlBw?=
 =?utf-8?B?VmxaSmNwejU3SnJkSnZNRkNDRWUzeldONXRXV084cEJCMHpCbGt2YTN5QnQz?=
 =?utf-8?B?RUtFd1BOdXU2Tlg2QTM0UU9xcDhZaU9oY1JYbXJETDFzWkpGN1lEK3BNSDVi?=
 =?utf-8?B?VTl2THVtNkZoamhNYXdsS0JwMWxzSDVzRXdscjk2OGVZOXN0amtXYzl5ME9E?=
 =?utf-8?B?dTEvVFJSTllQMWJyZmxjVHFBSzhFSFBmNmkvSCthaHd6STVzc243N1ZhSTE2?=
 =?utf-8?Q?1zGfB2Z/cU8aN07M=3D?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 364c0326-fe95-4c6b-e8fd-08df4f1b7792
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 19:52:29.9601
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4/Puvonj6Xh8M5u3VLHBQTG4Uno1kpeoKhrWU2zdZwnii1ifOXrsu77MkgrQ+ikMTeXWiYY0TfQydkENhfpfSCY99vnneHiRFclEz35Ul+M=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YQBPR0101MB8846
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: E7CF840010
X-Rspam-User:
X-Stat-Signature: 5xnnz1hfijczw4yoxuugzcdu7f56rshy
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796068355-951435
X-HE-Meta: U2FsdGVkX1+D+7zhHJnRLgMamxzSD8uGbv6PNkGboj0REDRTLC6/4DHqiaO89lFC2zCvRADzg0EHskH6N3VLN+OBC0sNZVKVttSLA0In8sWMNmSiOp+BsQvhTSS0yoBf0mFsAHz7rCR2Bir+L6alSWwNHkgsm+OKKjTq36IvYhcyG/6MqsHy+TQ0BHL3Mj8bLgF1PXh2UeG//zbBZg3XEQQshrXdWgO7uQGw/yT5vtXU7EOHm5Ywx6UYwvAKjkEB9qpLhitImRzp74JaOgJQo/uvE0KWVyd7dhc0Zs65vozUrU2K0+zAbpKeV/XygaIJ49mxPc8FvCnYl6N0n4nxnF/ln3AeLkPNDRS40d9Xd6ujJdcDnW022Xwf43rDh0iKIalSwFlrqKTShiN49Qpih4bRnauU9Kx00Bc9bFEDCZnlrOMleEEbaLrGO2pO4+EJQcP7x6CDwL7KIjK+1Uk79qoMLi0NXqKIq7KdW8eLK1wI7Fv4FlqfVj5NbkmNnUCnrWHtSYl9NN9hu9VzZB4sq3cBvFE0LfU4ladRr+hci3dJoQcnk1Ma7U69y85I5flMaZn7l8GrixlfCvfa5HbGUEDJcktEXrAAutiWtjKmXaMrEeULKMzjXoENOAtV35AiotDwkUUYHDnGJoYyaBRU2S1nlRLI4LN1UtQXUZRuVuEn6CWekWlcF0SLopxJbA0ukhpIxJ52j5ZfMyLuEurF2mhyMAK/3wQgKUP1Q9MXJ5azaqUZmyWE0Z5ROGNn5yePc8ZKkBqddAgYxM6hv0/fQftKC22Pb+eckn+rse1PBvEIumDf746+3mxzmiIhe9UBLeQTy0sjD7QfH5QFPeahbX1XuXMliuYLfQ8stxf0P4FYtmzOnMJybnis+v+LyLan7yyBnkT7kl2sbPD7ns5z9oFtAA7yWVNDSRCBOLMXG1FJxzwcRQ7XPXRK3dPbydoUoVHfo0CxeYdKMI+8afl
 +MY3hm7D
 lpP/nLME4U+/cRdULJEFQy9bRmhEm3IR0iVfMMIAAFo/WkV43ovQa8t+5W4WGpA628Nrb2TBFY6AzO9CxdQsNQXpZQJtHOehMQ/8POAdQlmeMHY8yR7Xr06+Ebz7+9CVH12p4mGAjh3imApyYO6bmm0oJuzkpcnpTFpxZH11YJjiW23JI3XVuf6aNdzerBmlmNZHgG8LA67GjCqwKC9lQfLDcj0RIqpozGL6SR3PFwk1bhbiPDty49hEIT6Avu3d7aWStCeHcGkX6p6O0DNzxxUyHKF/s5ykXRm01q5z3j06wuiSOi47ooBGwGafPJgpwtZO3Tf3Dl0l1HCJ0R5SjHza2VxD1pRR63HP00IhP+xpPUMe8gAW4mcurfcUJG1/qmIwH8fxLL0CsplJC33aDo+RGj8w0q9QjtTGuQFrQatVjUR95/0JeKDM67+xIgum4p7e33y8AWgRZFZAwYuuJT996vow7sKKgjnCBQJ1xmyFwaqbclF0AnKIWQsUIu3sTApy1f4SjUHP+GP0fK2pSjRevL7mvrz7x9YXml0qyHQnO5evVeIfarWvClV5eGA9+8KbbU2rqM36J0KWNsLPL2NNmukeFbuuV9evD6mnAPPU7Da9+dDA84yuB0ZxApRp4HudDJNxdMw372ucs8OxaLJgqdU/TwScjA41vO5mrBCtiF+iSdnHou18k++3V+Pok5VlZ5SPWRNliaNj/wA1NqgA66rGtvVnxIjL1NP87ycGWu6mW0zdw5u7t8FOdnqiGWdPGhkPHGgr8oGY6RIgZZ3ol59TEXekgKnolaY+yx3g50iLh1tg1YL1pJNMA7UNACTSdbKFUmgyzT/NRB6taX0LXctH9fkbPNVh3hLK5DpZgX3VZsIts8WPhiKJpEFsLWK3jekxduU+Uk7c/l1JOPx5KnXDiIG/cmDI94yRl1mG+j/2lIjkXZMYeJMMfA5JGP5jNhzi/2amuLwBRs0P7DXP/xg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-30 14:40, Dave Hansen wrote:
> On 11/30/26 11:31, Mathieu Desnoyers wrote:
>> 1- the kernel needs to learn about quiescence of all CPUs (e.g. context
>>    synchronizing instructions) when it does code patching.
> 
> There was also an attempt to "quiesce" the TLB invalidation IPIs. That
> one means that the TLB needs to be flushed on the way back in to the
> kernel as well.

AFAIU that would be required for TLB entires pointing to kernel pages.

> 
> There are a whole lot of moving parts on this one. :)

In addition to flush TLB on kernel entry, TLB entries pointing
to userspace memory are also a separate concern, right ?

Thanks,

Mathieu

-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com

