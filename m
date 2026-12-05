Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C9674606A333
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 08:19:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=id+xZ1g3
Received: by kanga.kvack.org (Postfix)
	id 9A44E6B00EF; Sat,  5 Dec 2026 03:19:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9550D6B05B1; Sat,  5 Dec 2026 03:19:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 81BDA6B05B2; Sat,  5 Dec 2026 03:19:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 045AB6B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:19:06 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 7B434120346
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 08:19:06 +0000 (UTC)
X-FDA: 85509229092.17.0A2AE43
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazolkn19013044.outbound.protection.outlook.com [52.103.14.44])
	by imf03.hostedemail.com (Postfix) with ESMTP id B0BCB20011
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 08:19:03 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=outlook.com header.s=selector1 header.b=id+xZ1g3;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf03.hostedemail.com: domain of x-professor@outlook.com designates 52.103.14.44 as permitted sender) smtp.mailfrom=x-professor@outlook.com;
	dmarc=pass (policy=none) header.from=outlook.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796458743;
	b=U97cYVT7XJgZJP/WacT7LehNWlqpoTkyGMVRurFLpP1ZbbQLcOZqiho2OGrYS/mL3rJPzM
	YubVKLoiBBd/uhebbLMuOnLBLb5tB/Mw0509FGJJZnHhsiupfFrIgV/7/peKPmplKBcIke
	85t+4/RCATnnqjCjS+T+gomG3tFL5Ak=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796458743;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=cI7+mhAHJ0IAQVHn6Ggrkqr2/NgvfcseNDocjiWmgPc=;
	b=Jfag76QlpcipzL/vaU0ThNvSd460btxsgdnxC3Jxb16pp5rCjiq1c/TartajSS335Rjvni
	9G2eXVIuKrA8tPUbLTeKSyPoKFjaC+vqkpth7ykQPs3jzQLDZ6osAJUJmYyhVfEn3znKlA
	fkAGDl9QZL1f+3fx7B1eIBMRyAF7ybM=
ARC-Authentication-Results: i=2;
	imf03.hostedemail.com;
	dkim=pass header.d=outlook.com header.s=selector1 header.b=id+xZ1g3;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf03.hostedemail.com: domain of x-professor@outlook.com designates 52.103.14.44 as permitted sender) smtp.mailfrom=x-professor@outlook.com;
	dmarc=pass (policy=none) header.from=outlook.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VIWqiQybBqEzZr/OWL9W2sBCGsrjmyvWGUGzKVkdAVXwbqb9pY5cKnXNc8hQyU6+4nCe/QgyBtL8+ScJ/FA3IoJTw7pHdnbNqmNlmPhFdwxveBhgDbtvMhk/turYma/jzgFQ1hblH3PYrwSGnNVYsUMLnJHimEtiE9U0usNWGfLI3MkHRp6Al4eIPC+5KfZOPiQksQEeHb4ewBppJ3kEZ7MB5nu13rTYIsnrJeWqmjRaHDNZUIlqOIsaUTg7jDo1llVbTSfRTCtStLCbJAa0lCJ6Zd3AigOJppxGvAQTt25QRM+jdFTR3o9A6Pjsza0nzpERDNrfPheJJr5JEiEi/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=cI7+mhAHJ0IAQVHn6Ggrkqr2/NgvfcseNDocjiWmgPc=;
 b=Hbz8mzWQ18q8KBq/9o0NU+HcoL0rkb/AzhK64JB7iAefengSda7R1jIFZ7CTJMHBu9H2pWrRSEFyziBmByRvW2zw0vbLQu/dpmzV/2x5uKAsfn15p43WLKm9KtPtFvIplGzhEPWcZ0Q7peZwFfLnUdVNp138OxRCKY1kwCx+HA25DZO1oGw+LUSkzz/5yq4V08e1HnUmKW496nSdon/I2TKDYAAzJnmkUJRt5HsHiEf+uhI1j0JJabKRd+QnFqgdegdhFo6stnJLFRYzic5MgM8MlA+ZGnyEIFYxWY+m5N/NeSqT4fsmBUq0zLzdE9duaqMaMG7PwgTEe/ub7y/UiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cI7+mhAHJ0IAQVHn6Ggrkqr2/NgvfcseNDocjiWmgPc=;
 b=id+xZ1g3oIFlHDRKgqt/RqhwN8OWR4s9JaYFQPT3JfCGB52abp5CTwRJCqqgcPbn7EisezYqva/Vgr58ICRSz/pn9FzxX97mtSLuM0Ue9AStUnmmGPJUibeGZl5AM1GdrSca7i+slh8vjkKamdZfQjt3wVI+p7ntG3is1eAopnENZztBtJ0Ho+xcFjoo60yhBolKiBzbTnDLjtXORKVNCnjE5vGnTIxcfF9rPCjy+CYWhIIJNpPfJ/LBa8wEp5xfNe4Y1SASE9T6fDSQqGQTSvpATyrHMYe9B2RSk/CPEUufTywq9DK6rjqSDaelpeaNAtMnESbU4eSgo8exzUWGUw==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by PH0PR05MB999497.namprd05.prod.outlook.com (2603:10b6:510:11b::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 08:19:00 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0688.010; Sat, 5 Dec 2026
 08:19:00 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: "netdev@vger.kernel.org" <netdev@vger.kernel.org>
CC: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
	<willemb@google.com>, Simon Horman <horms@kernel.org>, Binbin Deng
	<18983559317@163.com>, Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko
	<mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt
	<shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>,
	"cgroups@vger.kernel.org" <cgroups@vger.kernel.org>, "linux-mm@kvack.org"
	<linux-mm@kvack.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH net-next v2 0/3] net: multicast: account memberships and
 device records to memcg
Thread-Topic: [PATCH net-next v2 0/3] net: multicast: account memberships and
 device records to memcg
Thread-Index: AQHdhJFHTm35neMjqEORaxXjFutd1A==
Date: Sat, 5 Dec 2026 08:18:59 +0000
Message-ID: <20261205081856.2229881-1-x-professor@outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|PH0PR05MB999497:EE_
x-ms-office365-filtering-correlation-id: ae73870d-9a46-4672-f47e-08df52a86a38
x-microsoft-antispam:
 BCL:0;ARA:14566002|41001999006|21061999006|11091999009|5062599005|12121999013|24121999003|22091999003|15080799012|24021099003|10092599007|31061999003|19110799012|8060799015|8062599012|4140399003|38102599003|25010399006|102099032|3412199025|440099028|4302099013|10035399007|30101999006|1602099012|52005399003|40105399003|26121999007;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?83fQGk/HXpOgRJvpWOTbb5HMYd+Zqw8JtgHncjmS0BkNcY78DrP2LNm/YC?=
 =?iso-8859-1?Q?puNPbLik4XViPNPS8oI31N7E7CPsgZfiNpjLV0EU0czbDw7PFapuQK00C/?=
 =?iso-8859-1?Q?a7bdQn5M4mH9EVAJWO/gA/HKk/DrP7l8xZDGpbG3AmUjrsLW1xl1Qd1an8?=
 =?iso-8859-1?Q?A1DzCZtf/d1AhMGK6RN1pkjUjh2y7wrCpiLeXXKfEtDgV6nhcpzLIVqoX7?=
 =?iso-8859-1?Q?BAU1/N6eJDlP8S4ELMZpjWMC8Mml5XCGzgwh1Muy05JPN6INfGocp8AzsB?=
 =?iso-8859-1?Q?yzmkZCTyNNzIGy+IF+SHr89Nl85dkaJIdHWKUw7nR0TePSjRDYnzto8nx5?=
 =?iso-8859-1?Q?FkjCzzA4QuQxji6xuDCFAhxa4NZw2GYnjhJqbuzYOpWCioEegi9rZe4NvG?=
 =?iso-8859-1?Q?YLqb1nuOZ/dP4JxPc/hcnuhoEEq8XAlX8Y5WINGbeG/3SeVQlWImqBn8XD?=
 =?iso-8859-1?Q?fg4Qj7tCVxzux+umvfoGKxsh2tvxjlYxlmzhdJ8Vu48qVN19LZBt4L7xVx?=
 =?iso-8859-1?Q?+Rk8cIMwwPukBOfAjGa3E8uRthFzrM4zlMJW3W0BFSDKJEqNmz2Bez8R9c?=
 =?iso-8859-1?Q?Dnx8YSlKkw+M9XLHK1ckTJAFjcg+0GTx2geOoAYRsFZDIJdZJlhOPq5BXx?=
 =?iso-8859-1?Q?14JDZ9d6pMSUmPBj9CVlaVPrbVuoag+2DYSXGQ4VFg/vti+Ox9SF+Yj80V?=
 =?iso-8859-1?Q?TtZB+Xg/07hTahsNryFzzl8siDMvusvWBddSagWAFccY27KyUGmU3fT6ev?=
 =?iso-8859-1?Q?+5R43Ka6uK3u3gvoADON6tVj/QlLc1lA86jgIzOFb/VlsxLk7/yr0WtdoO?=
 =?iso-8859-1?Q?vsjRNMurzUKPzxRCqwkIjuQnZ/MC6l4iHnRcRUYGymu/5sa8uphkR5X113?=
 =?iso-8859-1?Q?qtAOSigNi/jF4F3hSVrJasAkawh9FiGDXSHZMtSQPtwvkw9TUQQx6LL/wF?=
 =?iso-8859-1?Q?OdyR3OmP9XmMa9vhPS8YHbJ9XzT5XTYJWl3L5+ghdu/K6hEZPWoZ2KgMrO?=
 =?iso-8859-1?Q?4rAUQzX2Sygs75lXBhETq5ZyshWphfu9eI97V65nOJwxL0b2Dum+DeulPF?=
 =?iso-8859-1?Q?L2AhjJrfnazU4bLmV9HTZugC5wLAMhBGKY6OgZTOEAkymU++Lo776W/kVO?=
 =?iso-8859-1?Q?IlGFWHimmGyn+WGnSqI28IBtlJJEWX8nidnVpsWlboGNStfgNahahHtZRA?=
 =?iso-8859-1?Q?0i2ZvsgCM/t9rK9VoMXsFaiIN924vQPSHisEIUXz1q8F9lfDiepVxS+DBx?=
 =?iso-8859-1?Q?+FzHa5XkQrEd/nub1IinjbwOiNOomtfm/GtTNTGlER5Aca0KDTBirKdW+A?=
 =?iso-8859-1?Q?/aGow8e1kYQ4BBgkNR8kLQnhPYVYHWkCCCYYrBxTOMwxMasCWg5exyhiWA?=
 =?iso-8859-1?Q?o5Ft2gUmTJ?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?MCyBgrdmNek7G82ws14ThLyW9LyxBfNM0QeY0q7y4JdgohQKYt8DjGO7Yw?=
 =?iso-8859-1?Q?JLrUrZYr2lCVfty/py57gk0PAyw4Lye+c0kPY2PwvZy0FwO8uW7kkXIeWE?=
 =?iso-8859-1?Q?2Ew3ezwAt2WQaXvf5rOzgoERwFZ0Rqo6bcEcmR8BI2Qsd8MjUeqdXz7Slr?=
 =?iso-8859-1?Q?WCdRq5YWKfkEsPxcXvPx2BQWDAOBj38O1b/ZHtpekkIkXFV3oOJM+Rpvaa?=
 =?iso-8859-1?Q?2abMoiRCTyFhsUe+9mJ8rMmEWh0cW9YRucnHjXZQk7EGNDLB+v0dUBLYsy?=
 =?iso-8859-1?Q?2Fj+Dlt+/cej4YxY69WxREjS5NzWo2wmmwzbEi9i8it4cIl7ADe5CUiDwj?=
 =?iso-8859-1?Q?mwRWaWOaJ1MgYcty2fV2Kuz1I4L2kMxI1cIsz2wp0odWTAsyp1MKCtYkHW?=
 =?iso-8859-1?Q?kA08PXjM47qOwY6M7PsjslULtohHYvowzpkADLByf4lryOjXF6tjIVfeXU?=
 =?iso-8859-1?Q?WwqOBz9x6r7F8OxX9+Lwh2vrZxco/3RkwkVH9QuQ3SY8mMZNCiwvOsXNfe?=
 =?iso-8859-1?Q?HTKhA1fB4k5Qp0/Tnh1C1KjczJBgQ/6BZe5ZLq52/q8DEkg3T0vQokQgRJ?=
 =?iso-8859-1?Q?poKeSfhWLu4v3z2KaJpqtLwCjBhWWOI4zicW9fjGODVjRaRulBBJ0V+2b6?=
 =?iso-8859-1?Q?0CyoWbX90eF2xzg9aUdF7RjUemRZG+EnZNsFVd9hQuobglkUqr3JGhkUoD?=
 =?iso-8859-1?Q?ZJTvssJ29Y1pIYf3D+uQfi8S2WSlHnkVb/tbpDSeCSX/+YAz9rLnd7bHmn?=
 =?iso-8859-1?Q?4iF69bNCA9zNXmRRSAvamLiduE+DOi3ISAUp9cqjDbZHKi6iGzj12V5ClC?=
 =?iso-8859-1?Q?xAf5U8yMA/f1olIv/JjqJNlh0K2geivAm1sKUKHshPCW4LNbpvIwNsqXLN?=
 =?iso-8859-1?Q?RVaVCJ+bSNNYhrD/tAlLR7wl1THqa5aMiXqtljFwDu3ftZR2kDa6EUn4a5?=
 =?iso-8859-1?Q?uB1akDbwAlOFQTcCvb9WA9Ge90/9RboxkzhmQsyvAyaCVVd3ckl3ujcgtk?=
 =?iso-8859-1?Q?X/lHlWevYHqzVnDwxLMef2HhXN8NiY2hs6qeS5Jo3mkjkBTPlCLlPJKEsr?=
 =?iso-8859-1?Q?GlAMU+YLYR0KP7gk2rOxnInycw5hwPm4+fdUOT/liSPB9xLPWCbybZBxqA?=
 =?iso-8859-1?Q?k1d1AdPQnd6Jxk+gWeNY/TDFsUQKO/OQVOlj5YKmE8GoBS0l2BuwMZg9oO?=
 =?iso-8859-1?Q?7f8o6zqmQDYrlod2CgV1am3TK6bL7sJZ1e3BvPNrqGXeUffR6G5HGsPnc2?=
 =?iso-8859-1?Q?7SAFN73ofE4K6L1WuwW5bLFTOZqFNvUWrD8LNSC8SNMSMrEKbTQkB/Ihus?=
 =?iso-8859-1?Q?ETriL9VNmN9q+XqJQyOBhiI0bOMI1FsnFNUkDOUJDiTHcWx5n14XgS3tGF?=
 =?iso-8859-1?Q?5cE0titdrHsFptWDmu5u4x3r66YsrMv9I1r+m6OdMrkb09IO5ak4Lt1l2+?=
 =?iso-8859-1?Q?EHCitbTbOhqBjKYx?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN6PR05MB3281.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: ae73870d-9a46-4672-f47e-08df52a86a38
X-MS-Exchange-CrossTenant-originalarrivaltime: 05 Dec 2026 08:18:59.9450
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR05MB999497
X-Rspam-User:
X-Rspamd-Queue-Id: B0BCB20011
X-Rspamd-Server: rspam03
X-Stat-Signature: wo3yzswaxjmreid7ofqeip39mmjc497y
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,TVD_PH_BODY_ACCOUNTS_PRE autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796458743-523094
X-HE-Meta: U2FsdGVkX18mMS7q/PmQ7frRTJtgLLjBqq9dUxBqcYSf3nqjo0pgbWG/W6bhiSloXwbPfrIRNM0HsY+Kh2KkSO0CTrClHOJ/td2vW2PJdIBIJ1ERebLXQckEHbNDDOQqPYAuoyyXlSt0atMfv0CUGxC7Rx0oovNVxIXrGDjdo04YVO0YwuiSW5IBLm28mbl2/CDcpJZA1kelNwJRTchLYQ5Y6rcPM8RWN/gMxvgc9Yd0lG7Ouc5BRlQ8jImeQYRP6GH6JOE6XSRCecy3PARQurr3HlbajScM6Fm40iTgHJB58TmNbgEb2ojz/oi1wjcpQyQfo3QtEpJ38KamajtMmWsEI+LU7cChmRmHeGek+m1nXZXMrAd4lEYgme9oFCdJF1lOTYR82y4vTO9/ehA7XEOerZTg36k/xmZxXYRgEb1cCqL1XW9ayWwYBUkWhIKktaPBJjMOEPeznKKkih5yK1bk7GG/GKgASKXgA1TnVmyvkw4Ee9soGqPR5lF8fSNtiQoXfDVRiURvJwApc0m01QCKSg9/nGRAGsPPCShRA2cH2xI0Of0m10aDDGNRIMZyI+jUPhCzacvVj3eewPqeoTd6Z6RMOUKsymSw4xnsjLtgWOq8NVB1yv+udbq95xQYEhO/3uPkFZAd+f8pF1SYER7tGVRydtCdBlowxlM5Xk7HEjY4CFYb8zpy9z1NIggFRh2rlSfp1fGzgmwy5pWl3L9idB7e6fEyeHZ9S6J9lz81ncCdmFcAhqrHBahRzyIkNfbWbzF1rCFWAIw5OdGJBDE2de+3qu5v6FOafWxk5W0MF5hGIwDazgT8pHZ+J9/94Z6YJ16kagWEJRfm89wniSAmioTjHJE5KomTS8M0+SQ0jpNl0/gKxTZ1+1F7WCNqe1Crl30Cd69jHP/TErq6DYCQpNmI7ei7GSkonAzIPmoW7ZpCAkQotr0M674zrBs6QTiCRiyUK+56cnS8+Ws
 VGaCT4k6
 x1607zm1G2NxTmpAFa3uFE2rYeXW/R79RKgHuZjWRfFxwma/kau0BVBfr+7OtJUkxAzBxdyk0YtWvTWB4Uf5woZZrkldv5dx7Tn42OATxhC6jHciVAPGcnxdNKStNn/F36hwppUvegxWyHQDE4Sa3dqjQjlJQfX4spTjgvJQnP5N/Jsxc5tZLbh/HfgwFqozNf9yCYFSwEGsOUDxTSRDjZfsC4+y14R2VbijQtCMbED0dZrYwWsKkl0IyaEQGdofPFZGZc0moEV2h0QJSFlZe/d62l9tgJ2Cz+gAswsoMR/L1rQFyQfgPzd8+Uo7ildonjzYQQs7D8GKPaysJ/HAMiEGagYkqL9xoK8hZZXCPkTR/odGVA6UqRr6ns8KOk1jdvz1ETKrhFBM2P2WN/TzMjmbaJ0Y0rXg4aIjixHE6Phm9+pywtfLY5qb3ftdbbZBb8b/lIqdWOUXC8DXRTtkKZ3Q4P6XQwkRL8R+btSTIkoXhyCtr8DxDBg+9GMC5fIwQVeU2KCb4fbi2kSHBqlWQYttbaUNktoR+o3gRf0dEjtnqW0xp7CPLHy2XPqggsVomN13uUQcloUwrg35fIfPuBKumTn8Dw5R3uhLVD+LkQ2/4Qnw/UHfZMA7zXYgyFoY5Si9qnZjOgTJ+Iy/a0xpfGnB+p0kW9AfcB/Du3yoQFS8+PqUEbNRa0TA7h8Ij6NFY1X71HQEEgXSTYN1X4CHrqI/4/oeVLv+bA1qfmq7A4UMxqZUp5v0GMceMLQ7EbnkncbJGO8GltOPJTRk3EwoDh5NMzTEfk7tvgJSMhE127vk65uh622RPzKLVw460svtQO7hwlINC6S3p6QJLVfmgTmjbCTIB2tlbkLOTVUdjEbOfDOY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Multicast memberships, their source filters and the device records=0A=
they create are not charged to memory cgroups, so a task can keep a=0A=
lot of kernel memory outside its memory.max limit.  In a QEMU guest,=0A=
an unprivileged user with default sysctls joined 58,500 IPv6 groups=0A=
from 25 sockets on one interface; slab grew by about 40 MiB while the=0A=
user's cgroup was charged less than 2 MiB.=0A=
=0A=
Patch 1 makes adding a source to a socket filter fail without changing=0A=
state.  The allocation of the source list can already fail today, when=0A=
the socket's optmem_max budget is used up, and then leaves the filter=0A=
in INCLUDE mode with no sources.  Patches 2 and 3 charge the socket=0A=
and the device allocations.  What a join still leaves uncharged is the=0A=
link-layer address entry and the two copies of it that the rx mode=0A=
work keeps; on the dummy device used here, that is about as much again=0A=
as what is now charged.=0A=
=0A=
Changes in v2:=0A=
- Rebased on net-next and sent there, without Fixes and stable tags.=0A=
  The EADDRNOTAVAIL fix from v1 patch 1 is already in net-next as=0A=
  commit 2f14be6c9b9e ("ipv4/ipv6: preserve multicast filters after a=0A=
  failed source leave").=0A=
- Patch 1: allocate the source list first and update the device in one=0A=
  call, instead of switching the mode up front and rolling it back;=0A=
  keep ignoring -ESRCH (Sashiko).=0A=
- Patch 2: drop the IPV6_2292PKTOPTIONS change.  The copies made for=0A=
  TCP children in softirq context would stay uncharged (Sashiko), so=0A=
  that needs a different fix.=0A=
- Patch 3: also charge IPv4 group records and deleted group records,=0A=
  and pass the gfp flags to mld_add_delrec(), so that address=0A=
  configuration and link events stay uncharged (Sashiko).=0A=
v1: https://lore.kernel.org/r/cover.1795102467.git.x-professor@outlook.com=
=0A=
=0A=
Patch 1 overlaps with the pending "igmp: use copy-on-write RCU updates=0A=
in ip_mc_source()" [1]; I can rebase on it if it goes in first.=0A=
=0A=
Tested in x86_64 QEMU guests on net-next d5cf954cebe4, with and without=0A=
this series:=0A=
 - W=3D1 builds of the kernel, of the affected objects after each patch,=0A=
   and with allmodconfig, i386 and CONFIG_IP_MULTICAST=3Dn;=0A=
 - the optmem_max case from patch 1, as uid 1000: 4/4 -> 0/4 group=0A=
   datagrams on the base, 4/4 -> 4/4 with the series;=0A=
 - slab fault injection on the source list and source entry=0A=
   allocations: the base reports success with the source missing from=0A=
   the device filter, the series returns ENOBUFS and keeps the filter=0A=
   and the membership;=0A=
 - MCAST_BLOCK_SOURCE with gsr_interface 0 while the route for the=0A=
   group uses a different device, normal IPv4 and IPv6 source join/leave=0A=
   sequences, and leaving a source that was never added behave the=0A=
   same on both kernels; so do the IGMPv3 and MLDv2 records sent when=0A=
   an any-source membership becomes INCLUDE {S};=0A=
 - with memory.max at 16 MiB: the IPv6 joins above, IPv4 joins and IPv4=0A=
   source filters in a user and network namespace, and IPv4 and IPv6=0A=
   join/leave loops with a 10 minute report interval ran without a=0A=
   memory.max event on the base, and were stopped by the memcg OOM=0A=
   killer with the series.  The join/leave loops kept up to about 14=0A=
   (IPv4) and 17 (IPv6) MiB of deleted group records at a time; with=0A=
   IGMPv2 or MLDv1, which keep no such records, the same loops stayed=0A=
   below 3 MiB;=0A=
 - 200,000 join/leave cycles in a non-root memory cgroup, in IGMPv2 and=0A=
   MLDv1 mode to leave out deleted records, were not slower with the=0A=
   series (five runs each; a coarse timing that includes namespace=0A=
   setup).=0A=
No warnings, BUG reports or splats in the guest consoles.  Kernel=0A=
selftests were not run.=0A=
=0A=
[1] https://lore.kernel.org/r/20261119125112.540125-1-18983559317@163.com=
=0A=
=0A=
Yingjie Wang (3):=0A=
  net: multicast: keep source filter state when adding a source fails=0A=
  net: multicast: account socket memberships and source lists to memcg=0A=
  net: multicast: account device records created by sockets to memcg=0A=
=0A=
 include/net/addrconf.h   |   3 +-=0A=
 net/ipv4/igmp.c          | 120 +++++++++++++++++++++++----------------=0A=
 net/ipv4/ip_sockglue.c   |  33 ++++++-----=0A=
 net/ipv6/addrconf.c      |   2 +-=0A=
 net/ipv6/ipv6_sockglue.c |  11 +++-=0A=
 net/ipv6/mcast.c         |  97 ++++++++++++++++++-------------=0A=
 6 files changed, 159 insertions(+), 107 deletions(-)=0A=
=0A=
=0A=
base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d=0A=
-- =0A=
2.43.0=0A=
=0A=

