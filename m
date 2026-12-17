Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BA95A606A33F
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 09:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=honor.com header.i=@honor.com header.a=rsa-sha256 header.s=dkim header.b=HspmFK06
Received: by kanga.kvack.org (Postfix)
	id E10D96B00EF; Thu, 17 Dec 2026 04:51:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DC13F6B05B1; Thu, 17 Dec 2026 04:51:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CB0386B05B3; Thu, 17 Dec 2026 04:51:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 9EC916B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:51:56 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 2E03B12018A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:51:56 +0000 (UTC)
X-FDA: 85553008632.09.F051832
Received: from mta22.hihonor.com (mta22.hihonor.com [81.70.192.198])
	by imf27.hostedemail.com (Postfix) with ESMTP id 7E97740005
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:51:53 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=honor.com header.s=dkim header.b=HspmFK06;
	spf=pass (imf27.hostedemail.com: domain of wangzicheng@honor.com designates 81.70.192.198 as permitted sender) smtp.mailfrom=wangzicheng@honor.com;
	dmarc=pass (policy=none) header.from=honor.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797501114;
	b=LUGHMDQKr/YjUA36bPiQzDGIffU4BI5DK3fIsoEqM7SRyEFQydxcDQoctigMOa1SBJC0t4
	SeeQk6x1wPyqKX4evYAP3Xl2D1mriRlsTejRIsWFpkGW3Iqt5pT87UYazlzC1s2qAf9BZ4
	dT6M0ji6SNvOkor5iG3+m+98udrKzcY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797501114;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=H38FN9dNgdXpKDKai8f5cqbhTTIIL6gHvnWhEaV86DE=;
	b=1N8RXeQqfRNbsCb04xC3olpq2q2zDmQBaulyI3tytq7l/AtTcRvmq7G73sXtU7VNb1+Y08
	mXYoHXdnyb99mJDWMMJiApRSHAy5PeVr8BjnCzaImZsAvGNSLXaWfYwRQ9mboFOAam4Yu9
	Gc/PWgB55WavcYo0Rn697oHBnOeK5C4=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=honor.com header.s=dkim header.b=HspmFK06;
	spf=pass (imf27.hostedemail.com: domain of wangzicheng@honor.com designates 81.70.192.198 as permitted sender) smtp.mailfrom=wangzicheng@honor.com;
	dmarc=pass (policy=none) header.from=honor.com
dkim-signature: v=1; a=rsa-sha256; d=honor.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=To:From;
	bh=H38FN9dNgdXpKDKai8f5cqbhTTIIL6gHvnWhEaV86DE=;
	b=HspmFK065TTY/uZonmdVhdLpH/xCzuNL9IileWavGMvQ0JM6TLI1HXTwuJMRTwWt2v9K9LG4u
	rUcEQb6YtJkiJHdv1bHGC5whMyWt59dSmlWAA5jxVoZtmoht+rsd2+vHDVxpe2RqS+wxRja6dWv
	wb5Te3EDUxupSNiYkBkRav0=
Received: from TW005.hihonor.com (unknown [10.72.0.123])
	by mta22.hihonor.com (SkyGuard) with ESMTPS id 4jqmJt0pLMzYmn9P;
	Thu, 17 Dec 2026 17:51:42 +0800 (CST)
Received: from TA006-1.hihonor.com (10.77.232.151) by TW005.hihonor.com
 (10.72.0.123) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 17:51:41 +0800
Received: from TA012-1.hihonor.com (10.77.199.132) by TA006-1.hihonor.com
 (10.77.232.151) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 17:50:41 +0800
Received: from TA012-1.hihonor.com ([fe80::6668:8cd2:ec5c:99b2]) by
 TA012-1.hihonor.com ([fe80::6668:8cd2:ec5c:99b2%13]) with mapi id
 15.02.2562.056; Thu, 17 Dec 2026 17:51:24 +0800
From: wangzicheng <wangzicheng@honor.com>
To: Ridong Chen <ridong.chen@linux.dev>, Andrew Morton
	<akpm@linux-foundation.org>
CC: Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, "David
 Hildenbrand" <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, "Qi
 Zheng" <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, Baolin Wang
	<baolin.wang@linux.alibaba.com>, Yu Zhao <yuzhao@google.com>,
	"linux-mm@kvack.org" <linux-mm@kvack.org>, Ridong Chen
	<chenridong@xiaomi.com>, zhangji <zhangji1@honor.com>, wangtao
	<tao.wangtao@honor.com>
Subject: RE: [PATCH v4 2/2] mm/mglru: deactivate anon folios into the oldest
 generation
Thread-Topic: [PATCH v4 2/2] mm/mglru: deactivate anon folios into the oldest
 generation
Thread-Index: AQHdfh0JFilFo4omWE2/QpJ8Jg46+bdWp7oAgAAZYwCAAEAuAIAAAZSAgAR5l4CAA6cJAIAB+CdA
Date: Thu, 17 Dec 2026 09:51:24 +0000
Message-ID: <ec96842feec44a53971dcb3d2cc9309e@honor.com>
References: <20261127031110.1034854-1-ridong.chen@linux.dev>
 <20261127031110.1034854-3-ridong.chen@linux.dev>
 <179695513296.1693072.7105032761120722304@honor.com>
 <20261210233825.5f4a420baa118aaba1755dfd@linux-foundation.org>
 <179722071980.624582.15112710983160273956@honor.com>
 <aba4bf63-9c15-441a-9dbd-6900b4e84c5a@linux.dev>
In-Reply-To: <aba4bf63-9c15-441a-9dbd-6900b4e84c5a@linux.dev>
Accept-Language: en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Stat-Signature: u41akpzxhgxtcjftyj66z1yh1u343srk
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7E97740005
X-Rspamd-Server: rspam01
X-HE-Tag: 1797501113-127309
X-HE-Meta: U2FsdGVkX1/7J/TP0cGHM3o92/6iGpcv80MxNmHvydjxTFuHSC8N9epnLEeft+LWRsTXGlTowhsTgjSE8+S4/VIjfZmSB//4FV6eDF1yTP2wIoft4iBOO5VbIREC6zAraxU+2q08f4YqQvYekGZa8AHsApBOPhflOXQ1ut4YOcJ8GGg1EWLthRaBLs8ildwzovw2bJATS8vCUSDPEkVw0vzFtULXvf6MuX98DGgdanD4HR3DjMcXIQlSNrebzYx51ME0JXjw6zGiyvIJoy9gtK7e/SEmzW0uOED+/xyU0V+YSnPFt0m3WSYvMip9yx1zox5lW8mK216DMRB2m5W/AQtpT++PHcVikcN9PNUEQ85+Oc1QO5TyqD+0OiENmWHo+Xi/rZvrwutygJvDwDyH3/x4ecfaYInqBNBUGJJlzV6u6Cgq0J4LfvBSNybMXAFkUj5cFQGrIdxJkbTxA7Ml/aRuAVM2ZMrmF6QOh1zMeqQL5GshQwlxIZBFIRYIWEzNrGZRejcT7U4CHDvTmBTkdfm3vaz79qh4cWizzwWRMm9X0kCWiQTRBPKiBMWSzYd9CrjhziyBPCtD7iN1zCcjS6EXXLb0MVHwUDLhYPCdZtA2EIiX8o3Zhn88VkEqf4Po14teRHJOnCbwVz0gcF4z3/a/KcInSOpycwe/pJ7bfU/RYERaQmStts+l51ose34qy/UVoeQK8uFpE4UC9zvxKUKFYmno2ocSFYFo1/YirkOX+LCxwMnaLLQhPciCqCmKkhfI36XLHjbZMc5EiTVd+7T74GuZup+bHmODPPAQMgHk5wJCzVGUACnxKv+U+EmiFwHdqBy5YcVSXz3R4w8NJgzDskVaCTUWUQWObdA5pvavVva7XI9CcAm3lUzKQcaBoUFCNpeTCJ6ZNYX8taaUNDApo1h5SwL7yAZouE9BAxmoXu+dNx2q/RYu1yXGv4ScEXMDfJMVWEegwkrBwMi
 652i4VJ0
 dAHjQiXVuQnRWU4Yb7UPzS24Hu55ha0LWab1u4EYtZZZeehEu4mP9JVqrHr3iwEVwPlAvXsrr7R7DSdVIvWpPPRRTWyqH6E/KbzWXZba3mcgAdYXN46zRjBXi4QnNjxqnNojM3SgCP/QOZ/Ap2DgSV4khchhKUSJojUY3uTTU1gEIDuLgjtj317HSclzzJOqX9xR2KqLCQQXjZnp/sKEsvUgB+7rJDmteeWD4JZBQPSGb7RkVyF4CWOqpTeUAyzHnRIUnThkbQwaZrCn32LKpnttkWUiO1LSiFx9/dgqrZTQZYvV5G/j71nL/S2u76/bmUAHJXAea+2a9mwKq8NLawwhpfMIeZ87fLBeMgyu/wWmU6sdJx3RqnU5jnzVzpKYNH9wWh3CKFRQTy9N/VhTs1DNKkGdCO28qes8T6hQOZWFA57g4XSfOQ3v4uuFmDtHrZ8WH8sgnifjos4E0b6uyJ9jkfgSQDzCrWFgMzdbxlFwEaVz8fofH+akrlt8xF2Pm0FYDf+Uen1E+YAZ0OABb8VAIQFTUL187zPz9QOG8gBAeVH+7j2bOR548C00mwaNpIsuJSbLCyOh+LiKH3BwFURdIgUujKqEVOtJ48u9mNT4HWHl410b2ZLFAPsBctEyekyFBWGRHA5KeIY7yxlN5x27quvCUnHE2mghZQne49ZnrYgaMAEVe76eQrrysJO9FTZcHScHiExBX/XQbs8aYoDELFGA4KinzHlkU5yiD1gpg89A5Y61bqEN8cD+xNMrpImWJxe0fXidplkBmsK36X7GTDKtduyD4yunTGTBrqcCnxYGnVAa+2Upfsg8Bi+hjoYD0WoL5sEg9YJMZxnL4wL+PippGbnt0VrAz3GOOOk6oJr/NZbHFjpfqfYEp0s0N9pv4CHPX6pUpEtPNNCUyit1x/m7VZkaHouZy+z82mRp84vfxfAOGVih1hQ/UxU4kVb0i1SIQsorpioxKonfFGQQGdIrP
 UG5g2AQE
 IzY3s00OevXvahG3N8Sg4qYbUfgmpZNJhTbKmJshres=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogb3duZXItbGludXgtbW1A
a3ZhY2sub3JnIDxvd25lci1saW51eC1tbUBrdmFjay5vcmc+IE9uIEJlaGFsZg0KPiBPZiBSaWRv
bmcgQ2hlbg0KPiBTZW50OiBXZWRuZXNkYXksIERlY2VtYmVyIDE2LCAyMDI2IDc6NDUgUE0NCj4g
VG86IHdhbmd6aWNoZW5nIDx3YW5nemljaGVuZ0Bob25vci5jb20+OyBBbmRyZXcgTW9ydG9uDQo+
IDxha3BtQGxpbnV4LWZvdW5kYXRpb24ub3JnPg0KPiBDYzogS2FpcnVpIFNvbmcgPGthc29uZ0B0
ZW5jZW50LmNvbT47IEJhcnJ5IFNvbmcgPGJhb2h1YUBrZXJuZWwub3JnPjsNCj4gRGF2aWQgSGls
ZGVuYnJhbmQgPGRhdmlkQGtlcm5lbC5vcmc+OyBKb2hhbm5lcyBXZWluZXINCj4gPGhhbm5lc0Bj
bXB4Y2hnLm9yZz47IFFpIFpoZW5nIDxxaS56aGVuZ0BsaW51eC5kZXY+OyBTaGFrZWVsIEJ1dHQN
Cj4gPHNoYWtlZWwuYnV0dEBsaW51eC5kZXY+OyBBeGVsIFJhc211c3NlbiA8YXhlbHJhc211c3Nl
bkBnb29nbGUuY29tPjsNCj4gWXVhbmNodSBYaWUgPHl1YW5jaHVAZ29vZ2xlLmNvbT47IFdlaSBY
dSA8d2VpeHVnY0Bnb29nbGUuY29tPjsNCj4gQmFvcXVhbiBIZSA8YmFvcXVhbi5oZUBsaW51eC5k
ZXY+OyBCYW9saW4gV2FuZw0KPiA8YmFvbGluLndhbmdAbGludXguYWxpYmFiYS5jb20+OyBZdSBa
aGFvIDx5dXpoYW9AZ29vZ2xlLmNvbT47IGxpbnV4LQ0KPiBtbUBrdmFjay5vcmc7IFJpZG9uZyBD
aGVuIDxjaGVucmlkb25nQHhpYW9taS5jb20+OyB6aGFuZ2ppDQo+IDx6aGFuZ2ppMUBob25vci5j
b20+OyB3YW5ndGFvIDx0YW8ud2FuZ3Rhb0Bob25vci5jb20+DQo+IFN1YmplY3Q6IFJlOiBbUEFU
Q0ggdjQgMi8yXSBtbS9tZ2xydTogZGVhY3RpdmF0ZSBhbm9uIGZvbGlvcyBpbnRvIHRoZSBvbGRl
c3QNCj4gZ2VuZXJhdGlvbg0KPiANCj4gDQo+IA0KPiBPbiAxMi8xNC8yMDI2IDExOjU4IEFNLCBa
aWNoZW5nIFdhbmcgd3JvdGU6DQo+ID4gSGkgQW5kcmV3LCBSaWRvbmcsDQo+ID4NCj4gPiBBZ3Jl
ZWQgdGhhdCB0aGVyZSBpcyBubyBtYWNyby1sZXZlbCBiZW5lZml0LiAgSSBmb3VuZCB0aGlzIHdo
aWxlIHJlYWRpbmcNCj4gPiB0aGUgY29kZSwgYW5kIGl0IGlzIGNsZWFybHkgYSBjb3JuZXIgY2Fz
ZS4NCj4gPg0KPiA+IEkgc3RpbGwgcmFuIGEgcXVpY2sgZXhwZXJpbWVudCBpbiBhIHFlbXUvVENH
IFZNICgyRyBSQU0sIGV4dDQgZGF0YSBkaXNrKQ0KPiA+IHRvIHNlZSBob3cgdGhlIHR3byB0cmVl
cyBiZWhhdmUsIHdpdGgga3Byb2JlcyBvbiBscnVfZGVhY3RpdmF0ZV9maWxlKCkNCj4gPiByZWNv
cmRpbmcgZm9saW8gZmxhZ3MgYXQgZW50cnkuICBUaGUgc2Vjb25kIGRyb3BfY2FjaGVzIGlzIHRo
ZSB0cmlnZ2VyOg0KPiA+IHRoZSBmaXJzdCBvbmUgbGVhdmVzIHRoZSB2aWN0aW0gZm9saW9zIGRp
cnR5LCBhbmQgYnkgdGhlIHNlY29uZCBvbmUNCj4gPiB3cml0ZWJhY2sgcXVldWluZyBoYXMgbWFy
a2VkIHRoZW0gUEdfcmVjbGFpbS4NCj4gPg0KPiA+ICAgIHN5bmM7IGVjaG8gMyA+IC9wcm9jL3N5
cy92bS9kcm9wX2NhY2hlcw0KPiA+ICAgIGRkIGlmPS9kZXYvemVybyBvZj0vZGF0YS92aWN0aW0g
YnM9MU0gY291bnQ9MTI4ICAgIyBoZWF2eSBJTyBsb2FkDQo+ID4gICAgc3luYzsgZWNobyAzID4g
L3Byb2Mvc3lzL3ZtL2Ryb3BfY2FjaGVzDQo+ID4NCj4gPiAgICAjIGZvbGlvcyBlbnRlcmluZyBs
cnVfZGVhY3RpdmF0ZV9maWxlKCkgd2l0aCBQR19kaXJ0eSB8IFBHX3JlY2xhaW06DQo+ID4NCj4g
PiAgICBiZWZvcmU6ICAgNDYgcGVyIHJvdW5kLCBzdGFibGUgYWNyb3NzIDMgcm91bmRzIChvZiA1
NDkxIGNhbGxzIHRvdGFsKQ0KPiA+ICAgIGFmdGVyOiAgICAgMA0KPiA+DQo+ID4gT24gdGhlIGJl
Zm9yZSB0cmVlIHRob3NlIGZvbGlvcyBsYW5kIGF0IG1heF9zZXEgLSAxIHZpYQ0KPiA+IGxydV9n
ZW5fZm9saW9fc2VxKCkuICBPbiB0aGUgYWZ0ZXIgdHJlZSB0aGV5IGxhbmQgaW4gbWluX3NlcSBv
biB0aGUgZmlyc3QNCj4gPiBwYXNzLCBhbmQgdGhlIG5leHQgZGVhY3RpdmF0ZV9maWxlX2ZvbGlv
KCkgZWFybHktcmV0dXJucyB2aWENCj4gPiBmb2xpb19yZXNldF9scnVfcmVmcygpLCBzbyB0aGV5
IG5ldmVyIHJlLWVudGVyIHdpdGggdGhlIGZsYWcgc2V0Lg0KPiA+DQo+ID4gU28gdGhlIGZpeCBk
b2VzIGNoYW5nZSBiZWhhdmlvciBmb3IgdGhpcyBwb3B1bGF0aW9uLCBidXQgYXQgNDYgb2YgfjU1
MDANCj4gPiBjYWxscyBpdCBpcyBmYXIgdG9vIHNtYWxsIHRvIHNob3cgdXAgaW4gbWFjcm8gbnVt
YmVycywgd2hpY2ggbWF0Y2hlcyB5b3VyDQo+ID4gbWVhc3VyZW1lbnQuDQo+ID4NCj4gPiBXb3Vs
ZCB5b3UgbGlrZSB0byBrZWVwIHRoZSBmaXggaW4gdGhlIHRyZWUsIG9yIGRyb3AgaXQ/ICBFaXRo
ZXIgaXMgZmluZQ0KPiA+IHdpdGggbWUuDQo+ID4NCj4gSGkgWmljaGVuZywNCj4gDQo+IFRoYW5r
cyBmb3IgdGhlIGV4cGVyaW1lbnQsIHRoZSBudW1iZXJzIG1hdGNoIG15IHJlYWRpbmcgb2YgdGhl
IGNvZGU6DQo+IG9ubHkgZm9saW9zIHRoYXQgYXJlIGFscmVhZHkgZGlydHkgd2l0aCBQR19yZWNs
YWltIHNldCBhdCBkZWFjdGl2YXRpb24NCj4gdGltZSBhcmUgYWZmZWN0ZWQsIGFuZCB0aGF0IHBv
cHVsYXRpb24gaXMgdGlueS4NCj4gDQo+IFNpbmNlIEFuZHJldyBkaWRuJ3Qga2VlcCBpdCBhbmQg
dGhlcmUgaXMgbm8gbWVhc3VyYWJsZSBkaWZmZXJlbmNlDQo+IGVpdGhlciB3YXksIEknbSBmaW5l
IHdpdGggbGVhdmluZyBpdCBvdXQuIFdlIGNhbiByZXZpc2l0IGl0IGlmIGENCj4gd29ya2xvYWQg
ZXZlciBzaG93cyB0aGlzIG1hdHRlcnMuDQo+IA0KPiAtLQ0KPiBCZXN0IHJlZ2FyZHMNCj4gUmlk
b25nDQo+IA0KDQpIaSBSaWRvbmcsDQoNClRoYW5rcyBmb3IgY29uZmlybWluZy4gQWdyZWVkLCBs
ZXQncyBsZWF2ZSBpdCBvdXQgZm9yIG5vdyB1bmxlc3MgdGhlcmUgaXMNCnNvbWUgcmVhbCBwZXJm
b3JtYW5jZSByZWdyZXNzaW9uLiA6KQ0KDQpCZXN0LA0KWmljaGVuZw0K

