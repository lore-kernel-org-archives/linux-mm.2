Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 37AD9606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 07:32:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=honor.com header.i=@honor.com header.a=rsa-sha256 header.s=dkim header.b=ZX8unjAH
Received: by kanga.kvack.org (Postfix)
	id E7FB96B05BF; Fri, 18 Dec 2026 02:32:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E57C36B05D2; Fri, 18 Dec 2026 02:32:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D45EB6B05DA; Fri, 18 Dec 2026 02:32:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 691F66B05BF
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:32:46 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id DA1631C3EFD
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:32:45 +0000 (UTC)
X-FDA: 85556286690.19.96D4B42
Received: from mta20.hihonor.com (mta20.honor.com [81.70.206.69])
	by imf26.hostedemail.com (Postfix) with ESMTP id 6AC55140010
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:32:42 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=honor.com header.s=dkim header.b=ZX8unjAH;
	spf=pass (imf26.hostedemail.com: domain of wangzicheng@honor.com designates 81.70.206.69 as permitted sender) smtp.mailfrom=wangzicheng@honor.com;
	dmarc=pass (policy=none) header.from=honor.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797579163;
	b=v7excwvsYKVKnt2Y1cJ12i0ITqEero+JP+CSo2d05k55qmSXRn/E4rbkgXojkYM3Gl1yuX
	Q7SByRVwnfhxfeZsvILprJGli/oPpp7u4L2Wlrq65sV4Q2lc5xOkQlrcbrAi1Afd9ANC3m
	TE3HK0SpfRu2rtZM6SF4TjXmiuFukBY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797579163;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3OXkPyfA0s+SZl85rvbFJaYlArfy9UIL8JkM7BDdFsY=;
	b=TrAMzzmsVuPjV9mpvbuyKvpaJcLBAVCzdGEs3UcEO6zKYscr5rLl6oC5IgaI9NZWiJxhHu
	sIaNkGKOx53JKht/dQG6LUePjGtCInSP3VbWLC3NC/WSqol+vtoDvF9iXcp114XqQqBLTj
	4DFyluWhI6cSk1+YY2RkJWqRuNjjl0s=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=honor.com header.s=dkim header.b=ZX8unjAH;
	spf=pass (imf26.hostedemail.com: domain of wangzicheng@honor.com designates 81.70.206.69 as permitted sender) smtp.mailfrom=wangzicheng@honor.com;
	dmarc=pass (policy=none) header.from=honor.com
dkim-signature: v=1; a=rsa-sha256; d=honor.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=To:From;
	bh=3OXkPyfA0s+SZl85rvbFJaYlArfy9UIL8JkM7BDdFsY=;
	b=ZX8unjAHdhnamL94V6lXezsp0VBEP7T/xDmT/NTTmAQi2GMSI59tHT76DvLyJ92BejkKFZyOE
	pEKQGQNhduJcWBvlU4duaq6TmJR0XANqLrhlRqPgD7R5inYdtq3rEsuAexntkyr5EHxNnLNmYZj
	wHg7W8Kcdwl0VF8mSfoOcvo=
Received: from TW004-1.hihonor.com (unknown [10.77.232.85])
	by mta20.hihonor.com (SkyGuard) with ESMTPS id 4jrK9y0K92zYm7s9;
	Fri, 18 Dec 2026 15:32:38 +0800 (CST)
Received: from TA011-1.hihonor.com (10.72.1.105) by TW004-1.hihonor.com
 (10.77.232.85) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 15:32:37 +0800
Received: from TA012-1.hihonor.com (10.77.199.132) by TA011-1.hihonor.com
 (10.72.1.105) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 15:32:37 +0800
Received: from TA012-1.hihonor.com ([fe80::6668:8cd2:ec5c:99b2]) by
 TA012-1.hihonor.com ([fe80::6668:8cd2:ec5c:99b2%13]) with mapi id
 15.02.2562.056; Fri, 18 Dec 2026 15:32:19 +0800
From: wangzicheng <wangzicheng@honor.com>
To: Ridong Chen <ridong.chen@linux.dev>, Kairui Song <ryncsn@gmail.com>, Barry
 Song <baohua@kernel.org>
CC: Andrew Morton <akpm@linux-foundation.org>, zhangji <zhangji1@honor.com>,
	wangtao <tao.wangtao@honor.com>, Kairui Song <kasong@tencent.com>, Qi Zheng
	<qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen
	<axelrasmussen@google.com>, Baoquan He <baoquan.he@linux.dev>, Baolin Wang
	<baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Hugh Dickins
	<hughd@google.com>, "linux-mm@kvack.org" <linux-mm@kvack.org>
Subject: RE: [PATCH] mm/mglru: guard the raw PG_referenced helpers
Thread-Topic: [PATCH] mm/mglru: guard the raw PG_referenced helpers
Thread-Index: AQHdjHi+emnCeOW8gkSmrgXmfPJthLdfmxEAgAEvrQCAAQlsgIAAkW6w
Date: Fri, 18 Dec 2026 07:32:19 +0000
Message-ID: <093f25e468f74bf59bd9447588f4c59a@honor.com>
References: <20261215094233.2328761-1-wangzicheng@honor.com>
 <CAGsJ_4x=+Aas6Q0wv_QCZbtnJD0xDKMwcCvB+_TPsxFAOLk+yA@mail.gmail.com>
 <ayPAIgHwz5mZ7zEY@KASONG-MC4>
 <2e0b40b6-fcbb-4b0a-a285-30918f9ef90a@linux.dev>
In-Reply-To: <2e0b40b6-fcbb-4b0a-a285-30918f9ef90a@linux.dev>
Accept-Language: en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 6AC55140010
X-Rspam-User:
X-Stat-Signature: 48tnzawe9t4erj1ufjdjqj13dq77fm3g
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797579162-455606
X-HE-Meta: U2FsdGVkX1/rl3X6RWZtHgPEz4qBdGyaLic2kH8VzHZwjUnCBTt4lmEH/hoFbHxk2dcjPIDQswPFHZ8VLrmTtk3qei2zFowZ0mxsPSSzvkG376VtjpLHrNtNbT+BC6qcYwi9OyKgRz+1m8VIACE1eTIEoMNJr2BS4Oz8wkgkfPg/TY7XTjMyz1nZ+4DMl6goL6TAFSULixUpNwEL77t8gr4Nb84SK3w+TnV4H68gPss9bnuDyF0/KEUzMnH7qI0mTiCWhf9UaBvgkGpjJ4T39X5DQluoH8k4So+qcA3dKNCDEdWbVwkGFtdLoeiYr+TDzTN9wRSX+J28g327Od1MS4Dlxu3KpmYKQPUby+NXpIjB//Z+OUvg7buAV4j2mLHp1iceqKfqgzqjWO+LArCJsQWZaMU5xYdL9x0NbcmDIArGjRdN+GwsGuEIgqA062pDTG2Ci3eiMDgdik0kNM1uYMXjvjEnBhqSpVp8YqRhSnHUNVaPFYc/T8vJLtK2gSJbzh3V20fH3YHf8jgf7sD4T9eZtxIMmR7ia1qHhBJhDkJN0q5Ja9HXsnXdvV63FIUxpRhWxWsVu5CM3XaRHHq+IwISr/O5UOCPRQMUbgIikpA4cr5FW9ockzTL/gMC7pybFaWJV4X5eVwQTfwmGPVPJz4B2PWLZsNMAayycev+A+a/FuwG1eNSNSW34UeFDsZ5WKeGu+jyEVYOGJ1EdILLD+an1AJiJbiBIFrbjRxBDWylQkqj34mVy1S+JyXb3vRsV3S5rxahSCMV5vZ+mUg2PLWeVqYlh9SI0Ys7wR25OUMjFzTb1E5o4/jFYF7a8Sx8uD0h7tz3y+J6g1MKJOB330u5ECSQxDW9Q+R54rp9h9DslEOscEmKsZnln8iaDheZQHiLliwVZz+rG/w8uz900EJsVHH7kzpobR/krhv066J0QcENH14hIiFnx3AcYQqBZnCIc1aESR1fNgH1jZq
 WhIt1kVe
 kvE935GloRmJWYE/eh/HTQOOTSLEtoEWzbEsmRfXUKSUoaOKVUvpTmIrzS+hTgbeqNzW0qLpkMoGP0D3wymaDz08UsSJRls7z9dwpyVGHLVmNwR3ixau8nCIWEJo1fOkCmP2u2nKXVRU+e0OGbRswuUixFGcDJOHUnU+4biFmq0vC9eLNeLhSTrOydLUmO2ZtcdUPLd9NZbZDXSGeQbeHBkt8wZCyyY+yfRjokZhfaJosoGEIa4A/FxhO8yTolFS0Qc/KZVs2Lyzlh54pkfuhkRU112yYhiSYsKHqjtBaegWA/ShxPXSeXq8yStWleRTkshG5z9BADIQTDzSJVpRqIVCEhWxIWRDTEyGYS81FqRRcHQSIzoZB4z+KEcS1r1Jo0j03ytpdaawrBqhGjL4fe0lpKI4As2B/MyVV0z3Rwi2i7aERtkHBCAnq3og+gLCh8ILZd5SBnK2i250SCC1hXJOJpXD4RnxdzZ7E6Tz/XdM1/sFOIV6W+1TSSYAdYtWgsm9Z8K+KWbkKgkL1OT4MSwNGZk3uEEAhQrSD+Dan/SV4oAmVzq9OHoP8NfvI+eyl3P/Xri/Nq5yf+PhV6EAqsni/pjiC4fxoInL6v5TXARe9/mpcxNjBzlfwRza771Yz/mA7J/n3Kq62D3z9+UVbfVDx3/Ijf38br8vKxjJcXyhViftRYGDCrCI4Qa9ITtiPKD67R+tRX6WHVudfYvP9WPdjm4u7yPAhnVrwnA686R1pMRpZpq4VaFDAznLZVoOc1jX3Lcs5d4stPDg6Dq5BeNIZOCsr4kRiMxtG5iJurMNSCfRm8nBwi76bjLe4v53ubkDqZ0zk2VNjzaN1POrdOencOF+lE5huVc+s7EN0kj5ItzaImwZCN6g4TOmjj2GV1bGbREZxX70RrLbhQ2G26RZbSbZOhfk8pr19lne9YA+45yqCkp9uM9QL60bhs6L8yH7nPg2MNtoqM1pWSf6sw9j7LEzh
 IJM18M+k
 6KF/Wz9dwNSLvDjIUsMCkVSCqC9+oVGhnhkjKGZDrMPXNGceBqLeNaNCwj5qaJG6WTpxvpdWKxQP5kcvvhQP/oSICvR53FVmi7xR0XmmCf6yRPIF7hfpUSUKgtrypeGS3AOgxBSlg4eYqzfhkiFAdg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogb3duZXItbGludXgtbW1A
a3ZhY2sub3JnIDxvd25lci1saW51eC1tbUBrdmFjay5vcmc+IE9uIEJlaGFsZg0KPiBPZiBSaWRv
bmcgQ2hlbg0KPiBTZW50OiBGcmlkYXksIERlY2VtYmVyIDE4LCAyMDI2IDI6MzMgUE0NCj4gVG86
IEthaXJ1aSBTb25nIDxyeW5jc25AZ21haWwuY29tPjsgQmFycnkgU29uZyA8YmFvaHVhQGtlcm5l
bC5vcmc+DQo+IENjOiB3YW5nemljaGVuZyA8d2FuZ3ppY2hlbmdAaG9ub3IuY29tPjsgQW5kcmV3
IE1vcnRvbg0KPiA8YWtwbUBsaW51eC1mb3VuZGF0aW9uLm9yZz47IHpoYW5namkgPHpoYW5namkx
QGhvbm9yLmNvbT47IHdhbmd0YW8NCj4gPHRhby53YW5ndGFvQGhvbm9yLmNvbT47IEthaXJ1aSBT
b25nIDxrYXNvbmdAdGVuY2VudC5jb20+OyBRaSBaaGVuZw0KPiA8cWkuemhlbmdAbGludXguZGV2
PjsgU2hha2VlbCBCdXR0IDxzaGFrZWVsLmJ1dHRAbGludXguZGV2PjsgQXhlbA0KPiBSYXNtdXNz
ZW4gPGF4ZWxyYXNtdXNzZW5AZ29vZ2xlLmNvbT47IEJhb3F1YW4gSGUNCj4gPGJhb3F1YW4uaGVA
bGludXguZGV2PjsgQmFvbGluIFdhbmcgPGJhb2xpbi53YW5nQGxpbnV4LmFsaWJhYmEuY29tPjsN
Cj4gRGF2aWQgSGlsZGVuYnJhbmQgPGRhdmlkQGtlcm5lbC5vcmc+OyBMaWFtIFIuIEhvd2xldHQN
Cj4gPGxpYW1AaW5mcmFkZWFkLm9yZz47IFZsYXN0aW1pbCBCYWJrYSA8dmJhYmthQGtlcm5lbC5v
cmc+OyBNaWtlDQo+IFJhcG9wb3J0IDxycHB0QGtlcm5lbC5vcmc+OyBNaWNoYWwgSG9ja28gPG1o
b2Nrb0BzdXNlLmNvbT47IEh1Z2gNCj4gRGlja2lucyA8aHVnaGRAZ29vZ2xlLmNvbT47IGxpbnV4
LW1tQGt2YWNrLm9yZw0KPiBTdWJqZWN0OiBSZTogW1BBVENIXSBtbS9tZ2xydTogZ3VhcmQgdGhl
IHJhdyBQR19yZWZlcmVuY2VkIGhlbHBlcnMNCj4gDQo+IA0KPiANCj4gT24gMTIvMTcvMjAyNiAx
MDo0MiBQTSwgS2FpcnVpIFNvbmcgd3JvdGU6DQo+ID4gSGkgQmFycnksIFppY2hlbmcsDQo+ID4N
Cj4gPiBJIHJlbWVtYmVyIFJpZG9uZyBvbmNlIG1lbnRpb25lZCBoZSBpcyB3b3JraW5nIG9uIHNw
bGl0dGluZyBvdXQgdGhlDQo+ID4gTUdMUlUgJiBMUlUgY29udGVudCBvdXQgb2YgbW1faW5saW5l
LmgsIHRoYXQgd291bGQgbWFrZSB0aGluZ3MgbXVjaA0KPiA+IGNsZWFuZXIsIGxldCBtZSBhZGQg
Umlkb25nIGhlcmUgc2VlIGlmIGhlIGhhdmUgYW55DQo+IA0KPiBIaSBLYWlydWksDQo+IA0KPiBU
aGFua3MgZm9yIHRoZSBDYy4NCj4gDQo+IFllcywgYXMgSSBtZW50aW9uZWQgd2hlbiByZXZpZXdp
bmcgdGhlIE1HTFJVLUZHIHNlcmllcywgdGhlIExSVSBhbmQNCj4gTUdMUlUgaGVscGVycyBpbiBp
bmNsdWRlL2xpbnV4L21tX2lubGluZS5oIGNhbiBiZSBzcGxpdCBvdXQuIE1vc3Qgb2YNCj4gdGhl
bSBhcmUgb25seSB1c2VkIGluIG1tLywgc28gdGhleSBjb3VsZCBtb3ZlIHRvIG1tL3Ztc2Nhbi5o
LCBhcyBCYXJyeQ0KPiBzdWdnZXN0ZWQuIFRoZSBmZXcgdXNlZCBvdXRzaWRlIG1tLywgbGlrZSBm
b2xpb190ZXN0X2xydV9yZWZzKCkgYW5kDQo+IGZvbGlvX2NsZWFyX2xydV9yZWZzKCkgaW4gZnMv
cHJvYy90YXNrX21tdS5jLCBjYW4gc3RheSBpbiBpbmNsdWRlLy4NCj4gDQo+IEknbGwgc2VuZCBh
IHBhdGNoIGZvciBpdCBhZnRlciB0aGUgdXBjb21pbmcgbWVyZ2Ugd2luZG93LCBvbmNlIHRoZSBG
Rw0KPiBzZXJpZXMgaXMgaW4gbWFpbmxpbmUuDQo+IA0KSGkgUmlkb25nLCBLYWlydWksIA0KDQpU
aGFua3MgZm9yIHRoZSByZXZpZXcgYW5kIGNvbnRleHQhDQoNCj4gWmljaGVuZydzIHYyIG5vdyBy
ZW1vdmVzIHRoZSByYXcgc2V0dGVycyBpbnN0ZWFkIG9mIGFkZGluZyBoZWxwZXJzIHRvDQo+IG1t
X2lubGluZS5oLCBzbyBpdCBkb2Vzbid0IGRlcGVuZCBvbiB0aGUgc3BsaXQuDQo+IA0KRXhhY3Rs
eS4gDQoNCkp1c3QgYSBxdWljayBub3RlIGZvciB0aGUgc3BsaXQ6IGZvbGlvX3Rlc3RfcmVmZXJl
bmNlZCgpIGFuZA0KZm9saW9fY2xlYXJfcmVmZXJlbmNlZCgpIGFyZSBjYWxsZWQgaW5zaWRlIG1t
X2lubGluZS5oIGl0c2VsZiBieSBoZWxwZXJzDQp0aGF0IGFyZSBhbHNvIHVzZWQgb3V0c2lkZSBt
bS8sIHNvIG1vdmluZyB0aGVtIGludG8gbW0vdm1zY2FuLmggd2lsbCBiZQ0KYSBiaXQgdHJpY2tp
ZXIgdGhhbiB0aGUgcmVzdC4NCg0KVGhhbmtzLA0KWmljaGVuZw0KDQo+IC0tDQo+IEJlc3QgcmVn
YXJkcw0KPiBSaWRvbmcNCj4gDQoNCg==

