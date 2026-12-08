Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 15443606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 07:40:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=TSsKR9V9
Received: by kanga.kvack.org (Postfix)
	id 2E5216B00EF; Tue,  8 Dec 2026 02:40:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 294316B05B0; Tue,  8 Dec 2026 02:40:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 15D056B05B1; Tue,  8 Dec 2026 02:40:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DED7D6B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:40:46 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 66E851C46C0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 07:40:46 +0000 (UTC)
X-FDA: 85520018892.14.B0C258B
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazon11022090.outbound.protection.outlook.com [52.101.126.90])
	by imf02.hostedemail.com (Postfix) with ESMTP id 307C480012
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 07:40:43 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=microsoft.com header.s=selector2 header.b=TSsKR9V9;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=microsoft.com;
	spf=pass (imf02.hostedemail.com: domain of ssengar@microsoft.com designates 52.101.126.90 as permitted sender) smtp.mailfrom=ssengar@microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796715643;
	b=bB6O4rUnZK3ci3b4ZPx5soQYOvIYGmOCIaU2jPK3NteBgpnl0T3yRKU1gaeH0KmpjMy4KL
	fn7UFj62Ti1IiSTMQT4fss1VE6GJeZytFmzBhXiI9r2yvljxDMS695GWCpG8F02oIRR63T
	zjc/KREpvWsga72minkA77LBcNa27qg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796715643;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nmmBgVJzKJJswgTXr/WwbY4Zu2knGu6rr1tDkQNHKYo=;
	b=CI5WIZjgcS0fBdXE1UfGHgE2CfT18arDbrxBpjZnJCV1yOl7fe+q4/JCBGDR4pp4Jq5Ebt
	L/c5W2qQ0qXLRt5ZkTCJFWnmXD8w6MuehAOze1nr+GiByoExemBBxFeJ3J76Rm5u9ju8Ae
	RtDRs5F7IFDnHWlKw6F7r6Zz4V05uRY=
ARC-Authentication-Results: i=2;
	imf02.hostedemail.com;
	dkim=pass header.d=microsoft.com header.s=selector2 header.b=TSsKR9V9;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=microsoft.com;
	spf=pass (imf02.hostedemail.com: domain of ssengar@microsoft.com designates 52.101.126.90 as permitted sender) smtp.mailfrom=ssengar@microsoft.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fn9R5Pn4Vu4A7fjISaTbuTNhJVgMiDnP+sEi6tUE23aiMz3H7WaNXkBMiqhwBiq/H6x8axyW1JkBWtFdhAkA1zLU5p9BzsZuUk+yKAbn11yCxupOoJJv6R+f9xtt56NG6ohjbuPt/5G7MlUGh8HZGpSQWRaEEY1h8QyKvDryDlvOnlbpFjVUFjf7VEYM7TvK5KVQnI6u0o2GG+kP6wZoWbN52lwxEiuxK/+I67qUDkgywInoihY0JoWLNMK2s6R0eSCIzt9KaAS/d7xGpZjwN19wf8XNaGDVVWH2vZb8W+jCF++0zmfy0W6Gz+d+CiFHSQ5fhEGPF2usRmFGhlmCtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=nmmBgVJzKJJswgTXr/WwbY4Zu2knGu6rr1tDkQNHKYo=;
 b=Xnkfa6UX534uX98QPFWhvdtURHVmpwnKNV12jmppncaC7jQw6Qej4inxs+Zz9psWnD4usZUet0gc8+rEA7GeURnofrwulAn+mGKJAe39hMqqhMXutWHpluXg0tqwNs/+Sq0biKX2EU5zhTia3MWGf6bX9N6OQw0xNs1Ss/A6dsmRIehOtSOm2rXa9e8MM7cLGDXWRT5nmOPtGdNy+dOaA41YwsvaLXN3wk2gfJax3necHnrrgFmM0673J37Xx6sEPAOMAd56Iexyo42vmSBF4pEgDLdj2ixYlqx5whBHYBIhtlg03qodII1vIsR8X6XMTzcQCNFvxMWyndH+4BOAkw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nmmBgVJzKJJswgTXr/WwbY4Zu2knGu6rr1tDkQNHKYo=;
 b=TSsKR9V95TEHBbrx5dLJb9i7UUWwJ7Y9J+p6Xi4n9wx4HPPSV8dwFeVKySmJ/hiHK9YULFOZhXLezUVOUkgTDdsNEQsox0bk5uhEljcUhHtMEwv5qvvQEMniwAvkxhc8c4t65Bxy/shbjsZKMucg4rmoi6ADK50ZqJpEYBPO5Ms=
Received: from SE3P153MB1824.APCP153.PROD.OUTLOOK.COM (2603:1096:101:343::16)
 by TY0P153MB2453.APCP153.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 8 Dec 2026
 07:40:37 +0000
Received: from SE3P153MB1824.APCP153.PROD.OUTLOOK.COM
 ([fe80::7c1e:f1c6:f16a:30a3]) by SE3P153MB1824.APCP153.PROD.OUTLOOK.COM
 ([fe80::7c1e:f1c6:f16a:30a3%4]) with mapi id 15.21.0731.000; Tue, 8 Dec 2026
 07:40:37 +0000
From: Saurabh Singh Sengar <ssengar@microsoft.com>
To: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>, Saurabh Sengar
	<ssengar@linux.microsoft.com>
CC: "dennis@kernel.org" <dennis@kernel.org>, "tj@kernel.org" <tj@kernel.org>,
	"cl@gentwo.org" <cl@gentwo.org>, "akpm@linux-foundation.org"
	<akpm@linux-foundation.org>, "linux-mm@kvack.org" <linux-mm@kvack.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Srivatsa Bhat
	<srivatsabhat@microsoft.com>, "Jork Loeser (he/him)"
	<Jork.Loeser@microsoft.com>, "tglx@kernel.org" <tglx@kernel.org>,
	"ptsm@linux.microsoft.com" <ptsm@linux.microsoft.com>
Subject: RE: [EXTERNAL] Re: [PATCH] percpu_counter: Compute the batch value
 only once at boot
Thread-Topic: [EXTERNAL] Re: [PATCH] percpu_counter: Compute the batch value
 only once at boot
Thread-Index: AQHdhn8GC0+quCD1Y065pP61KOqkcrdSs0YAgAAOKyA=
Date: Tue, 8 Dec 2026 07:40:37 +0000
Message-ID:
 <SE3P153MB1824E6F8FE38C77536E4D141BE562@SE3P153MB1824.APCP153.PROD.OUTLOOK.COM>
References: <20261207191309.625624-1-ssengar@linux.microsoft.com>
 <axeoPj_AgWMY0FHc@csail.mit.edu>
In-Reply-To: <axeoPj_AgWMY0FHc@csail.mit.edu>
Accept-Language: en-IN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ActionId=bd6a997d-224b-4fe0-9015-43f755442001;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ContentBits=0;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Enabled=true;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Method=Standard;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Name=Internal;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SetDate=2026-12-08T07:39:12Z;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SiteId=72f988bf-86f1-41af-91ab-2d7cd011db47;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Tag=10,
 3, 0, 1;
x-ms-traffictypediagnostic: SE3P153MB1824:EE_|TY0P153MB2453:EE_
x-ms-publictraffictype: Email
client-request-id: 48266589-79fb-4623-ae56-edeb84184073
request-id: 4cb4f308-6263-4850-6b84-08df54fe8cd3
x-ms-office365-filtering-correlation-id: 4cb4f308-6263-4850-6b84-08df54fe8cd3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|5023799004|4143699003|11063799006|6133799003|261009223027099003|7146999003|22082099003|18002099003|56012099006|261026121527099003|261021121427099003|261021123027099003|261022075727099003|10067099003|38070700021|261102123227099003;
x-microsoft-antispam-message-info:
 NVZcvFcxT0HZv6pcl1fXt4C1In98uPdJOqhN45Ql4nKk6AcLEL57zu4EywTvGnjfLU1hhdkGtqYwCQOvEk86AjtWel3/wca6O+wr70wzxmRD5tjWia2+7f5IyzgYVwezEHZht7wKaLmjkD3zhV6E3omZniLlzGxHpUq0HtbFWzQgdao7xRuweOYUJo9tkMSmvxPAjLKjArMkEL6AWxH48hXWb8sIa91kyEeYp89Qy8C6Zu1H+UL+44rCe55xx4NxDtM2UOvHCOewHkaBwVMy0/2QoYEvrVcUUjYcMkSJcU4WUfXwV6A4hKuRNGOGGnp3rLLvZ3ExFWbJRuiwA7ZfSG2UgqSZjNZSUM1V/i4rnxeNJJUp01SxxGwcDR7zTgwGdNmN21jw9aACZON+/J5Yt6/s1AoTj5HhCAN4c9Hhb98DIDXJvPoGYF4Y06IvzPP8QCppQgoh7WphMyRGAPAm47Kl7BCb9kfUngw0ChQlJP0Meoc5SAz3+zVV/O9IBY4+DNX+7GDdfKHixfsVuvlhe5hen2w5T6tmgWCEhILZ9+CA0OwfgpltAz3hUpc+ZFqrqRcrO5KFfCRGVKbph29BbCM5wJ6NBSfANzzxNgoo8U5bmbrMdJu5+7jVQ44eOU8sgIMNPmNxTQEWeVhQ0TlD1gi5o1YfrUfpzfoewyTUvA5XrI5wBjfaade4FHnuO2CVVGdE/BhGAjjWwAVLZkb2vMpMjvsYbsaM3cIQd2URYyE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(5023799004)(4143699003)(11063799006)(6133799003)(261009223027099003)(7146999003)(22082099003)(18002099003)(56012099006)(261026121527099003)(261021121427099003)(261021123027099003)(261022075727099003)(10067099003)(38070700021)(261102123227099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?nbENF6aWC4Miqub9eIRn/Qjn6sxjTg8Oe2dtEjHsXMCz8ST9af1WXlCN6skp?=
 =?us-ascii?Q?jvvIyZiI3BuliWaUPzfbQsxlKtJPzgVP3ep37wBZp5i7SYRb5DBFrKZ6Lv9C?=
 =?us-ascii?Q?bzrzgVtASq8P+HRoDQ8NGZWNB5T19xwXDLoBbhIcXLotqeW98kTboUF2K10m?=
 =?us-ascii?Q?ocGwKuhisf113UeB7+SuH5Cfp1Tkb6vozcNI5ZkRMSXQEhCotlK2KRUxxm1I?=
 =?us-ascii?Q?G1kAj6QFwr/YkTE/jpakEX9dhdFegszM2i+h2VLBTOPNGukiMqYwB6NyynPN?=
 =?us-ascii?Q?YNxH4jEB3XLnmyQL1hSt2D6owQ3kifeDDm+2i4am6mfoLQOt7LCpzElI+IOA?=
 =?us-ascii?Q?RnCPzkBXm0ue9Pd8rP4t7wSNruSA4NynyOyG3HDZuzfBCwffi5JAFf3jCWQQ?=
 =?us-ascii?Q?4YD8PU6RpSQV09U4L7JArvzszZu+pGcXjXU70z3e7a/bcgNJ9+3ulZn4XFj2?=
 =?us-ascii?Q?2PF0vNw9ndNKq+9srofWpqDCFtRzpaBSjyD4ULmVHXq+f+F3qxXW57jcSX81?=
 =?us-ascii?Q?fpnid+mt27RBkzCsa0bSL1fvOEa000UvMP+rvQl1DB635psu2unPgwACZkrJ?=
 =?us-ascii?Q?vPYKtbUzqhGa+ojmHmSRJQjZVvBkVlxvDoVzN0fZ4wnwnjy5DJNsN766ZJeq?=
 =?us-ascii?Q?s9QuH3HlmxaeoWzZc3F2LgrcQD/lb7JJOuItkGpFa/HEwTkuvS2nXWWTrvrD?=
 =?us-ascii?Q?JbMTRW3f2LCQ1NIsKKLhab80ySeh6QYs5AE+og+ZBEfpMKFDSIyzhpB5DVjb?=
 =?us-ascii?Q?MZWrv8gtZN/sg216h9ExE3iCLHfhT2Ny5UIfLsxwCmXaobgOoG/YX8lnvzya?=
 =?us-ascii?Q?WTaLUzh1nIsM3/4t0PwGBHy+vj0WUiYGV/I4ur2n2eZNDf6Rf/9dK8SZADta?=
 =?us-ascii?Q?EpQOkp2DIajeXGR3ciyzn7Ufsz10bue5O38Sp0vFtkT+eJVz+ajFbOzA0rkZ?=
 =?us-ascii?Q?iZ6INZITJ9gdwfVR2Ad4Aty5d0lJOBGiVOksHJ/qouDz7vuTjzSQW9G6vbjZ?=
 =?us-ascii?Q?B+pFBO5hhPQWvk760r9S0DzdbtFIAz/JRfSQ6rQ7jvMb6bVeDnzg2PzQ6Rtn?=
 =?us-ascii?Q?d+NQkTR7dtuFy2UGUtjokt7PK+U0BoA20m+LnazVr4Og/ML+gSfb3ByySVzT?=
 =?us-ascii?Q?nIciHL+SS65YMysN9gIMuWZlLYiRPsowhVejjqDARimULuJjYyDB+0HfQgQk?=
 =?us-ascii?Q?3PEBTQfR8hDhgv5myDZ6EjdO4ISq753XKg5QzIvz9S6GUX8rhyqSWPx35g0L?=
 =?us-ascii?Q?c+x3+WTLIQuNxxtouDVa1XK17O+MeX8KfeyrpHN3dvnQirKTodd+TEgYo8NP?=
 =?us-ascii?Q?ZHOJ+rgBGPK3cDZcr+MqmfwWeTIjKAheoe/dqhSwNEh0BlmDRc/7YlKFuqyk?=
 =?us-ascii?Q?S6WKgo4MqzBwoAuzdlC49filTMyJ4dnlJx+S13bxNF3e1bPNeXbU+yYhlW3Q?=
 =?us-ascii?Q?G2jq21WtkskZKm9fOkLIUdXWxr7TqyB1NTUcKxxh1QfIN/Tdm5yZl/kRuikX?=
 =?us-ascii?Q?oBnrQvpII2pBq2f2LhiwXA/1SKPFQLdwmV6ZK1WY17v+yxvqJhFJmWX6rxoP?=
 =?us-ascii?Q?qgqEzUjiRCysyVD3OZis8DVP+97MrvpqUp1pkQRhoEaSfJOmS/E72ES3hakM?=
 =?us-ascii?Q?HQZDmaugN8nND87g2SM2hGzaKsaAXxkmUdT6n5I+NQwz?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: microsoft.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SE3P153MB1824.APCP153.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 4cb4f308-6263-4850-6b84-08df54fe8cd3
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 07:40:37.0784
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 0jX7ybU7IZzc2JqALrrdky06xZND7J2my4CW+Ergm5c3Mm78sy77VsIh+1i3B04AgF1QC2hgeypRz0Kw+SBx4w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY0P153MB2453
X-Rspamd-Queue-Id: 307C480012
X-Stat-Signature: ct5j69grccetsiet9a64iorfkwhi5ce6
X-Rspam-User:
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796715643-227434
X-HE-Meta: U2FsdGVkX1/RhxK9tsKO+y7CvwQjM1pxXBs5tAOFnKyTWkuPREWx+0m8c6stX7JybBa+NlhMAa0ZdEXTZuC7JboBc9uafKWqu/Fq4gXudtx3/YmpDAdCLM750r4eTCgFf3e9bqg85Vx6bdf6HNEzlIRSPCPI4c96AbLLlv7ElYNhPa9Ai1PZbWGsn74nUk/U17115fTBAhuCOeR7SauGTpyZGYXC9LyPe3mDGVpXGe+jtS6YHH6+GhA/Ko9neTX4oVU6HJSCYtxu4byvYoH9WwHwvPoHCim/vjLcYRKjOWMZmBpwptJljv/R6QywXMNZO+gZt8YY8n9uS4pdhP2dW8UDUj/mx/lDqDNLjkOLoqXtGS7N4mNyFopW25r/3/emhfFfsSlhjpvxQUhTNa6mac2LmJc2+V6KQ3/Wg/RC8iTcwYqi5jVHRfXXC09ziB5YLo12HD3JrmNfPZbUICEYA71JcGX4RWphFGCJi7MzJPy02NJsD7ElQF0/xVpKJzUgcrqKQRHc5tn8EmhZkvzG1nNVhSNVJepwTmmRL1JHHhkrPySbByxwZ7cRaYwpRQNUBviHI3isM2LjGJmid9hXvT7jp/TR5hw7JRLpG154xeBkesfXxB5TnOhPe1EUdDZY20FZU5c7/vCjal0GNRWLIC/+MEZVpQLeIRKc9CjtW8zfptD52uo33NP0kZ4PwMJWPxEuvqBveLeuwM76uoHDgVoJgN6dBYr2jLfLBUGOYJHn9wFJSppDsP782wV/GN06b5QdvzkaGdOz0OGsloDeLmWVxZK5XgY/9YkuKD0dHtYFa+b6g7hx3vgsWlhsKrMnbOixnJhYasN8KNKLL27NlB3pt+WpIc2GvvTamsgQGC1rnvzT7FoRpAuuPj7Lnj7Gg0HMN9153Tn3tDF1jIhvmVbmQdP5Lw/jwJy+0q9P+7x3I1tFT/3Wdph9sWPIqhAuSh6yVcUSD+n5jj28XOO
 hs1q6htZ
 cExSlNipbR8sIxVw12NSxvFkgqItIwy75fF3NLMrnQDO5MADpUTClC4I1bVO6EgYWDkuzsjiuIJp9gzXsizvLWzbPEaKeGpNkdFqoAHdeG6nV8Kd5i0wfWX5Npd7kVsJXAKc/IbZgZYIJWmVO6g7XnWXvtU1nP1R1EDPkRBhwYKbYpj+9uIlrPANhU/Vs32EFFnztMDb2IvvimHx/Orx/P1tYWvb95t1ngXziNfsAthwWxedXUjglZntpIY/YfSEm4Qtf6apFBJ5F0JspGbUFOy3/C4sChE9GZcizEa83LUwLrqADBPHiKhosDHx2FvD8GHR1fh9F3jT7FND6+4+4jZHIwyVImJdN0OgfWphpULoDD/bDJ1C4djeYfkY99eJ4Fz9n/cGfn60v8DtIwCYb+4z2xH7MJhEWEwJvOA+nZNWi4AU6S+9gv7+6JZRyfuE5ynQzWZVgFWPbUAeDskgxmb5hiyydqPdfLavtemuN2V1K5I5jhUhsznSJ3zyDmE7ybt1lMJHi5/+bpwDXyirczXyX3++GF/RpHiD45PTsomuyX927s+k3B+uWZD3CeHIIoYuIqe1zjyRTC9b6njoBfHxMIpLCWZ+nAvGgioK/iJFiDSihecuHPdNBWBTSqMP4CeD3ZbJnGR569gKO5G+eiECT6+i5gjRA/RjpRhK7Rovr7kA5oqfvRMXPYrM4tC4RpbCKMfDsciRoRF1IhRyT4j16H3LxVSskzurpayvKy0hSmBF6QKez+SZTqpstsRx+52dB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=20
> Hi Saurabh,
>=20
> On Mon, Dec 07, 2026 at 11:13:09AM -0800, Saurabh Sengar wrote:
> > percpu_counter_startup() sets up a hotplug state whose startup
> > callback recomputes percpu_counter_batch from the number of online
> > CPUs. Setting up the state runs the callback in the hotplug thread of
> > each online CPU in turn. Every run stores the same value, but going
> > through all the CPUs one after the other takes about 40 ms in a VM with=
 640
> vCPUs.
> >
> > The callback doesn't depend on the CPU it's invoked for, so compute
> > the batch value once and set up the state without invoking the callback=
.
> > Hold the CPU hotplug lock across both, so that no CPU can come online
> > in between without the batch value being updated.
> >
>=20
> That's a good find!
>=20
> The code changes look good to me, but I'm a bit surprised about the resid=
ual
> time taken.
>=20
> > In the same VM, percpu_counter_startup() then takes less than 1 ms.
> >
>=20
> Even after the optimization that makes it run the compute_batch_value()
> callback only once, if it still takes ~1 ms, that seems like a lot, isn't=
 it?
>=20
> percpu_counter_startup() isn't doing a lot of computation, and I'm guessi=
ng
> that the locks that it needs will mostly be uncontended during this stage=
 in the
> boot-up, so I'm a bit puzzled about what is still taking time.
>=20
> Just to confirm, the actual callback compute_batch_value() which does:
>=20
>         int nr =3D num_online_cpus();
>=20
>         percpu_counter_batch =3D max(32, nr*2);
>         return 0;
>=20
> should now be taking only a few micro-seconds (us), right?

Hi Srivatsa,

That's right. I haven't calculated any delay less than 1 second in my exper=
iment.
Hence I put "less than 1 sec", exact value should be few microseconds.

Regards,
Saurabh

>=20
> > Signed-off-by: Saurabh Sengar <ssengar@linux.microsoft.com>
> > ---
> >  lib/percpu_counter.c | 12 ++++++++++--
> >  1 file changed, 10 insertions(+), 2 deletions(-)
> >
> > diff --git a/lib/percpu_counter.c b/lib/percpu_counter.c index
> > 87b261b87b0b..1b02ecf336c9 100644
> > --- a/lib/percpu_counter.c
> > +++ b/lib/percpu_counter.c
> > @@ -401,8 +401,16 @@ static int __init percpu_counter_startup(void)  {
> >  	int ret;
> >
> > -	ret =3D cpuhp_setup_state(CPUHP_AP_ONLINE_DYN,
> "lib/percpu_cnt:online",
> > -				compute_batch_value, NULL);
> > +	/*
> > +	 * compute_batch_value() doesn't depend on the CPU it's invoked for,
> > +	 * so call it once instead of on each online CPU.
> > +	 */
> > +	cpus_read_lock();
> > +	compute_batch_value(0);
> > +	ret =3D
> cpuhp_setup_state_nocalls_cpuslocked(CPUHP_AP_ONLINE_DYN,
> > +						   "lib/percpu_cnt:online",
> > +						   compute_batch_value,
> NULL);
> > +	cpus_read_unlock();
> >  	WARN_ON(ret < 0);
> >  	ret =3D cpuhp_setup_state_nocalls(CPUHP_PERCPU_CNT_DEAD,
> >  					"lib/percpu_cnt:dead", NULL,
> >
> > base-commit: fd971297c11afb472a377ace9708fb8d84dc11b9
> > --
> > 2.43.0
> >
>=20
> Regards,
> Srivatsa

