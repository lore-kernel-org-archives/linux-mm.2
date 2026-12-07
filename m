Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF9DB606A326
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 02:13:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=honor.com header.i=@honor.com header.a=rsa-sha256 header.s=dkim header.b=Wy6hekke
Received: by kanga.kvack.org (Postfix)
	id E35316B00EF; Sun,  6 Dec 2026 21:13:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DE60D6B05B0; Sun,  6 Dec 2026 21:13:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CD6156B05B1; Sun,  6 Dec 2026 21:13:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6EBFF6B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:13:42 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 8522C80893
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:13:41 +0000 (UTC)
X-FDA: 85515565842.17.E1B0031
Received: from mta21.hihonor.com (mta21.honor.com [81.70.160.142])
	by imf19.hostedemail.com (Postfix) with ESMTP id EA1FD1A0009
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:13:36 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=honor.com header.s=dkim header.b=Wy6hekke;
	dmarc=pass (policy=none) header.from=honor.com;
	spf=pass (imf19.hostedemail.com: domain of wangzicheng@honor.com designates 81.70.160.142 as permitted sender) smtp.mailfrom=wangzicheng@honor.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796609619;
	b=qe9yheUGTfzuYlwyAs6v7bOR8dKeNjFosj5vfOcbZHpUGXveo+0Pm3GlHKyJbxcggfMCIl
	aXLKVSKAARKyzKd/i3M7e3YJLI1stFhNkoVCqeBfRJc3lsb56q/Gh15hU72v/Y3Jz+WTDd
	veBocnxM61WN2H85yh+0IrbZafIioFI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796609619;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=q2P9AMIjHPWGh+8VL8CyR6JWu31WXwBxgGqzn3ePpUU=;
	b=Js7vogrCGCy6nWgn2Ek7a4adBVt+slJBTLKsgwE3MtAVDjhJAK7KUPq4EJ+B5Cf1cZ7Bjh
	8/SyxybHuh1WmaG0GXFV2EqYMWx37NgD/uMhIIVdz/+lXEHTPORuoyRQTc/Si7gT3/+8xr
	xMpTLHC8RJrz9g3QnQZznODqymNJdtg=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=honor.com header.s=dkim header.b=Wy6hekke;
	dmarc=pass (policy=none) header.from=honor.com;
	spf=pass (imf19.hostedemail.com: domain of wangzicheng@honor.com designates 81.70.160.142 as permitted sender) smtp.mailfrom=wangzicheng@honor.com
dkim-signature: v=1; a=rsa-sha256; d=honor.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=To:From;
	bh=q2P9AMIjHPWGh+8VL8CyR6JWu31WXwBxgGqzn3ePpUU=;
	b=Wy6hekkefYBftuAK0BKWZZWR58PU3wY8k2viUKfgHM7AxyJ3vffg/U706CtBjhxk7UZ0vxzpw
	ZSW9DBCc+6ylfk+z01dXuZp1DTjzDgVdGz5nxymPKJxAJyZSUQJ2QeklB/QpcrMHimATsNLR+sC
	+zzFemefn+cF0tazw6hVsJA=
Received: from TW004-1.hihonor.com (unknown [10.77.232.85])
	by mta21.hihonor.com (SkyGuard) with ESMTPS id 4jjQcr6V4GzYky8H;
	Mon,  7 Dec 2026 10:13:32 +0800 (CST)
Received: from TA009-1.hihonor.com (10.77.226.44) by TW004-1.hihonor.com
 (10.77.232.85) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 10:13:32 +0800
Received: from TA012-1.hihonor.com (10.77.199.132) by TA009-1.hihonor.com
 (10.77.226.44) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 10:13:32 +0800
Received: from TA012-1.hihonor.com ([fe80::6668:8cd2:ec5c:99b2]) by
 TA012-1.hihonor.com ([fe80::6668:8cd2:ec5c:99b2%13]) with mapi id
 15.02.2562.056; Mon, 7 Dec 2026 10:13:17 +0800
From: wangzicheng <wangzicheng@honor.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Barry Song <baohua@kernel.org>
CC: Chuanhua Han <hanchuanhua802@gmail.com>, Suren Baghdasaryan
	<surenb@google.com>, Andrew Morton <akpm@linux-foundation.org>,
	"linux-mm@kvack.org" <linux-mm@kvack.org>, wangtao <tao.wangtao@honor.com>,
	zhangji <zhangji1@honor.com>, Yu Zhao <yuzhao@google.com>, Kalesh Singh
	<kaleshsingh@google.com>, Kairui Song <kasong@tencent.com>, Qi Zheng
	<qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen
	<axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu
	<weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, Baolin Wang
	<baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>,
	"liam@infradead.org" <liam@infradead.org>, Vlastimil Babka
	<vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko
	<mhocko@suse.com>, Pedro Falcato <pfalcato@suse.de>, Jann Horn
	<jannh@google.com>, Johannes Weiner <hannes@cmpxchg.org>, Jonathan Corbet
	<corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
	<rdunlap@infradead.org>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>, Matthew Wilcox <willy@infradead.org>, "Hugh
 Dickins" <hughd@google.com>, Ridong Chen <ridong.chen@linux.dev>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [RFC PATCH 0/5] mm/mglru: walk page tables under per-VMA locks
Thread-Topic: [RFC PATCH 0/5] mm/mglru: walk page tables under per-VMA locks
Thread-Index: AQHdgZWnkrFypkKwhES1I9mC3vhG07dMLgsAgAABS4CAAAq9gIAEn+Pg
Date: Mon, 7 Dec 2026 02:13:17 +0000
Message-ID: <26d793bdfa414d7880d43b0ff22ed482@honor.com>
References: <20261201131135.2914944-1-hanchuanhua@xiaomi.com>
 <20261204103856.71027-1-wangzicheng@honor.com>
 <CAGsJ_4xbvgmZ-prxJh7ejnPw1CuCpEMNE6FBD6_DV4DJyMRWng@mail.gmail.com>
 <axKhUdzhlqgs4DNY@gremlin>
In-Reply-To: <axKhUdzhlqgs4DNY@gremlin>
Accept-Language: en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Queue-Id: EA1FD1A0009
X-Stat-Signature: ua75zu6r8bqskpw5y3tneg5kgehfhxsu
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796609616-685252
X-HE-Meta: U2FsdGVkX19IpQhsqbmi43Zj8TDwVNtPeRBvya4JX45GN8CMCdSi3BqFSiOSva4TWOIoDZqYMy7l/WCCOqkwcNanvdyTO27s7eBquYnHd3filY5UVdNmgDtuyDbGogIdpRznMJrbHyRjfZGpzyVf/Z3CsUFlIl9M7cSYvaUjudsphsyIRNdvlPc4YGIDMofJnFJ7EDUhVLN2oFHfmVhGVVDD44JqH6xZphxfKt1zNJ1xxY1jAFwOtxHCwoZ7iATLqKTVqgb143pNUgwAPw78RiuxIivSU4TB1Q37CwPJsMS6dA0bAGGHCezBQA+e4zogY4Ro2mO/cPh/Is1fynkCILBxtaB9oG1PmPL3ICKcNLAhmlE0jLbjAYhgrGYeU/Of053uiL2LRqS0cPkAX5bCgtE2gJ+hh3VsaUYs5ZvZ/9Edsj7xRBOf544cZ6EnptgeGnc10VQ9GxvxMsM809GrY3vFkJmyDinTPgUtB+g1uSXJpxsBbDhHe3toTplTPTizhClEBvbLMK16vQdZxgIyd10r9oAMdTfNE6I+lWZayvcDDH4GXGeut6DyBqAxH1Yt0DUagn5mDmx1nW+DGwIfGZpOy+Yh1B7Fwe6Q7rmPy2reFn4iyXGgNHdbbVx25VEHD07x3kgi2fE4B3zuO+khISXXa4VFB8BWW/I65s/HfXXEc06oTqFSJrLc7q1LRj9fW0c4xICwpAZb8jJX4ksY/KTBW1ImbNBJ0X5Jvs5eST9LMEYTZ0QEUZ4O5V+QMpyxc3rtS/bMNYCcuKuYM3R7OVvHciLEI67prenTETzNQ+CBIWRxI/NLRxy+8+Tm+UdRG/0ZEdb9LNakkUQhDKLRDsomRbViau16jH2yFCFlfQIlRCdFK7y34wHiVViewQ5ZqvP+/W2VI+FkGUGsXzzyrXxmiy87NTIkehC910Eu/CxAKpiYvqCwOOtSyapN1oXztPa7XMGQ02i/0t+4jZ4
 NLAiMEzq
 c/oXk+pKXU6jgZqWE/ILJOgJMARYVuvSoJDLLpdVHZwvFwTqajlTIn1MtL3/0g2evQysQ5G+7TKc2A+ec+6b4kMdssYBr1TXalXUwTzmbPrJ7omKla7xNwnLw8HEkIUr+gIW/SUFf14UCJmhebAzPnFZy8u/kNmRVLGTNDWJOfQr7YWKngwmVwS2p3yFPNSqol9JqKQ7CengYI+vHTPA7G4g7GFWp0oyTA9ne9J+AXv5PcwlYQLv0Txr+EWpvjuz3zmv0itg+SszCWBCpMDczg2pOwANutn1Bfb1ByOuOQi5FOblinjWSwpNRIzbWDlXPH2frrhOlQabeGQXUdy+4KWUO954IHn/qCY8iOwBDKFB2JaXxqOwy4lMR1eiJgtm5q1tPVO8XANXeMdgbX7kH/G5/3D5YANGp7NLZctntwS3h8QbzvYcpTF27ksX2sSf+pv+GItN53WHx/7UldcA6L4kOrbK8KNihKuEOwb5a+4FDFjxNPHTgT4guiso8QnT9Dz69NK7Au32h/nm08fjjC74xbqDV6TEokZV3OkwRsIqSgHiExb37L8qnWr5QDtsgOEmsNn3I5gjVqQPZt40ym8IdX/Oxm/V0R+TVRBzB1oIjCOaQlpt5+bLW51ea4/rjX57wbBy8u1UTMrWxkbqxmvbGjY4O8sO3Ey45kWO5gcqR6UJFKltMdbX2qjc8wk/KIs/JK8AaVAk2DpAGaMJccOEIFFWbj8sIJgnbErCIJaQ32gUgWd8l/mOy+nWSgnwh70I3jEGMvz8yW8+b4l005DB9h6XJ6kfZiCRccWOwA8Se+Uh7hcwlAFjQ6CHfH1txFC/gyusNfj50e1U4FICm+tg2naUZnrvb4sWuBSq9yNq0elytucOxixwwCFfE9q/yy8+9tu1y35Wv9uQPutkp34l1MRbzVZVoAfm39ymyVZtrnhAzvSqiCjes7QeWvwaTl/0LtcPqPrQ644DolGC30gLzPyWV
 zvrh5rdg
 JkcrMrxWcnk45r6LGl81CW/8t/kzd3Pw1Cuvkxa10vxm/FIwH6duOVQjE0XHkJ9Ols1OtbTA6N7/l0Ct9ZcZepLOYYspoqnDEpNXHt1Gq5eA2Ym4w+SiVFUnrlWHVeKcHHp6W8ROROwWPa6jzZ7yzTUETc+wGgzD2DrpUzOp7Qoh39+t+840G6MCfMsL2Gwp/BS/bnEV6zqYfyJ3psj4DExsGQkErlo49WLT+hFG7vk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogb3duZXItbGludXgtbW1A
a3ZhY2sub3JnIDxvd25lci1saW51eC1tbUBrdmFjay5vcmc+IE9uIEJlaGFsZg0KPiBPZiBMb3Jl
bnpvIFN0b2FrZXMgKEFSTSkNCj4gU2VudDogRnJpZGF5LCBEZWNlbWJlciA0LCAyMDI2IDc6MjIg
UE0NCj4gVG86IEJhcnJ5IFNvbmcgPGJhb2h1YUBrZXJuZWwub3JnPg0KPiBDYzogd2FuZ3ppY2hl
bmcgPHdhbmd6aWNoZW5nQGhvbm9yLmNvbT47IENodWFuaHVhIEhhbg0KPiA8aGFuY2h1YW5odWE4
MDJAZ21haWwuY29tPjsgU3VyZW4gQmFnaGRhc2FyeWFuDQo+IDxzdXJlbmJAZ29vZ2xlLmNvbT47
IEFuZHJldyBNb3J0b24gPGFrcG1AbGludXgtZm91bmRhdGlvbi5vcmc+Ow0KPiBsaW51eC1tbUBr
dmFjay5vcmc7IHdhbmd0YW8gPHRhby53YW5ndGFvQGhvbm9yLmNvbT47IHpoYW5namkNCj4gPHpo
YW5namkxQGhvbm9yLmNvbT47IFl1IFpoYW8gPHl1emhhb0Bnb29nbGUuY29tPjsgS2FsZXNoIFNp
bmdoDQo+IDxrYWxlc2hzaW5naEBnb29nbGUuY29tPjsgS2FpcnVpIFNvbmcgPGthc29uZ0B0ZW5j
ZW50LmNvbT47IFFpIFpoZW5nDQo+IDxxaS56aGVuZ0BsaW51eC5kZXY+OyBTaGFrZWVsIEJ1dHQg
PHNoYWtlZWwuYnV0dEBsaW51eC5kZXY+OyBBeGVsDQo+IFJhc211c3NlbiA8YXhlbHJhc211c3Nl
bkBnb29nbGUuY29tPjsgWXVhbmNodSBYaWUNCj4gPHl1YW5jaHVAZ29vZ2xlLmNvbT47IFdlaSBY
dSA8d2VpeHVnY0Bnb29nbGUuY29tPjsgQmFvcXVhbiBIZQ0KPiA8YmFvcXVhbi5oZUBsaW51eC5k
ZXY+OyBCYW9saW4gV2FuZyA8YmFvbGluLndhbmdAbGludXguYWxpYmFiYS5jb20+Ow0KPiBEYXZp
ZCBIaWxkZW5icmFuZCA8ZGF2aWRAa2VybmVsLm9yZz47IGxpYW1AaW5mcmFkZWFkLm9yZzsgVmxh
c3RpbWlsIEJhYmthDQo+IDx2YmFia2FAa2VybmVsLm9yZz47IE1pa2UgUmFwb3BvcnQgPHJwcHRA
a2VybmVsLm9yZz47IE1pY2hhbCBIb2Nrbw0KPiA8bWhvY2tvQHN1c2UuY29tPjsgUGVkcm8gRmFs
Y2F0byA8cGZhbGNhdG9Ac3VzZS5kZT47IEphbm4gSG9ybg0KPiA8amFubmhAZ29vZ2xlLmNvbT47
IEpvaGFubmVzIFdlaW5lciA8aGFubmVzQGNtcHhjaGcub3JnPjsgSm9uYXRoYW4NCj4gQ29yYmV0
IDxjb3JiZXRAbHduLm5ldD47IFNodWFoIEtoYW4gPHNraGFuQGxpbnV4Zm91bmRhdGlvbi5vcmc+
Ow0KPiBSYW5keSBEdW5sYXAgPHJkdW5sYXBAaW5mcmFkZWFkLm9yZz47IGxpbnV4LWRvY0B2Z2Vy
Lmtlcm5lbC5vcmc7DQo+IE1hdHRoZXcgV2lsY294IDx3aWxseUBpbmZyYWRlYWQub3JnPjsgSHVn
aCBEaWNraW5zIDxodWdoZEBnb29nbGUuY29tPjsNCj4gUmlkb25nIENoZW4gPHJpZG9uZy5jaGVu
QGxpbnV4LmRldj47IGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmcNCj4gU3ViamVjdDogUmU6
IFtSRkMgUEFUQ0ggMC81XSBtbS9tZ2xydTogd2FsayBwYWdlIHRhYmxlcyB1bmRlciBwZXItVk1B
DQo+IGxvY2tzDQo+IA0KPiBPbiBGcmksIERlYyAwNCwgMjAyNiBhdCAwNjo0MzozM1BNICswODAw
LCBCYXJyeSBTb25nIHdyb3RlOg0KPiA+IE9uIEZyaSwgRGVjIDQsIDIwMjYgYXQgNjozOeKAr1BN
IFppY2hlbmcgV2FuZyA8d2FuZ3ppY2hlbmdAaG9ub3IuY29tPg0KPiB3cm90ZToNCj4gPiA+DQo+
ID4gPiBIaSBTdXJlbiwgQ2h1YW5odWEsIExvcmVuem8sDQo+ID4gPg0KPiA+ID4gV2UgaGl0IHRo
ZSBzYW1lIHN0YWxscyAoMTQwLTI1MG1zIG1tYXAvbXVubWFwL21wcm90ZWN0IHdhaXRzIG9uDQo+
ID4gPiBTdXJmYWNlRmxpbmdlciBhbmQgTGF1bmNoZXIpIGFuZCBoYXZlIGEgbWVhc3VyZW1lbnQg
dGhhdCBtYXkgYmUNCj4gPiA+IHJlbGV2YW50IHRvIHRoZSB0cnlfbG9ja19uZXh0X3ZtYSgpIGRp
cmVjdGlvbi4NCj4gPiA+DQo+ID4gPiBJbiAzIGRvZ2Zvb2QgdXNlciB0cmFjZXMgd2UgcGlja2Vk
IGZvciB0aGlzIHByb2JsZW0sIGVhY2ggd2l0aCBqYW5reQ0KPiA+ID4gZnJhbWVzIG92ZXIgNTAw
bXMsIGEgZGlyZWN0IHJlY2xhaW0gdGFzayBkb2luZyB0aGUgYWdpbmcgd2FsayBob2xkcw0KPiA+
ID4gbW1hcF9sb2NrIGZvciAxNDAtMjUwbXMuIE92ZXIgOTklIG9mIHRoYXQgaG9sZCBpcyBzcGVu
dCBydW5uYWJsZSwNCj4gPiA+IHdhaXRpbmcgdG8gYmUgc2NoZWR1bGVkOyB0aGUgYWdpbmcgd2Fs
ayBpdHNlbGYgcnVucyBmb3IgbGVzcyB0aGFuIDFtcy4NCj4gPiA+IEVhY2ggdHJhY2UgaGFzIHRo
b3VzYW5kcyBvZiBkaXJlY3QgcmVjbGFpbSBldmVudHMgaW5zaWRlIHRoZSBqYW5rIHdpbmRvdy4N
Cj4gPiA+DQo+ID4gPiBBIGZpbmVyIGxvY2sgbmFycm93cyB3aG8gd2FpdHMsIGJ1dCBub3QgaG93
IGxvbmcuIFRoZSB3YWxrZXIgcnVucyB3aXRoDQo+ID4gPiBwcmVlbXB0aW9uIGVuYWJsZWQgd2hp
bGUgaG9sZGluZyB0aGUgbG9jaywgc28gYSByb3VuZCBjYW4gYmUgcHJlZW1wdGVkDQo+ID4gPiBt
aWQtd2F5IGFuZCB0aGUgbG9jayBpcyB0aGVuIGhlbGQgZm9yIHRoZSB3aG9sZSBzY2hlZHVsaW5n
IGRlbGF5Lg0KPiA+ID4NCj4gPiA+IFNpbmNlIHRoZSBhZ2luZyB3YWxrIGl0c2VsZiBpcyBhbHJl
YWR5IGZhc3QgKDwxbXMpLCBjb3VsZCB3ZSBzaW1wbHkNCj4gPiA+IGRpc2FibGUgcHJlZW1wdGlv
biBkdXJpbmcgdGhlIHdhbGsncyBsb2NrLWhvbGQgd2luZG93IGluc3RlYWQgb2YNCj4gPiA+IGNo
YW5naW5nIHRoZSBsb2NrPyBXZSBhcmUgdGVzdGluZyBhIH42MC1saW5lIHByb3RvdHlwZSAobm8g
bmV3IGxvY2sgb3INCj4gQVBJKQ0KPiA+ID4gYW5kIHdpbGwgc2VuZCB0aGUgcGF0Y2ggYW5kIGRh
dGEgc2VwYXJhdGVseeKAlG1haW5seSB3b25kZXJpbmcgd2hldGhlcg0KPiA+ID4geW91IHdvdWxk
IHByZWZlciBib3VuZGluZyB0aGF0IG5vbi1wcmVlbXB0aWJsZSB3aW5kb3cgYXQgUFVEIG9yDQo+
IFBNRA0KPiA+ID4gZ3JhbnVsYXJpdHkuDQo+ID4NCj4gPiBIaSBaaWNoZW5nLA0KPiA+DQo+ID4g
RGlzYWJsaW5nIHByZWVtcHRpb24gZm9yIDEgbXMgaXMgdW5saWtlbHkgdG8gZmx5IHVwc3RyZWFt
LCBhcw0KPiA+IHRoYXQncyBzaW1wbHkgdG9vIGxvbmcuIE5vdyBpbWFnaW5lIDIwMCB0aHJlYWRz
IGRvaW5nIGRpcmVjdA0KPiA+IHJlY2xhaW0sIGVhY2ggaW4gYSBkaWZmZXJlbnQgbWVtY2cuIFRo
YXQgY291bGQgcmVzdWx0IGluIGENCj4gPiBjdW11bGF0aXZlIHByZWVtcHRpb24tZGlzYWJsZWQg
dGltZSBvZiAyMDAgbXMuDQo+IA0KDQpGYWlyIHBvaW50LiBGb3IgdGhlIHJlY29yZCwgb3VyIG1l
YXN1cmVkIHdpbmRvdyBpcyBhdCBtb3N0IDMwMHVzLCBvZnRlbg0KdGVucyBvZiB1cywgd2hpY2gg
aXMgc3RpbGwgdG9vIGxvbmcuIEknbGwgZHJvcCBpdC4gVGhhbmtzIGZvciB0aGUgcG9pbnRlci4N
Cg0KPiBZdXAgOikgSW4gZ2VuZXJhbCB3ZSBkb24ndCBkaXNhYmxlIHByZWVtcHRpb24gdW5sZXNz
IHdlIGhhdmUgdG8sIGFuZCBpbg0KPiBnZW5lcmFsDQo+IEkgdGhpbmsgd2hlbiB5b3UgbG9vayB0
byBhIHNvbHV0aW9uIGxpa2UgdGhpcyBpdCdzIHR5cGljYWxseSBpbmRpY2F0aXZlIHRoYXQgdGhl
DQo+IGFic3RyYWN0aW9uIGxldmVsIG9mIHRoZSBwcm9wb3NlZCBmaXggaXMgd3JvbmcsIGkuZS4g
eW91J3JlIGFza2luZyB0aGUgd3JvbmcNCj4gcXVlc3Rpb24gOikNCj4gDQo+IElPVyB0aGlzIHN1
Z2dlc3RzIHRoYXQgaG9sZGluZyB0aGUgVk1BIGxvY2sgaXMgdGhlIHJpZ2h0IHNvbHV0aW9uLg0K
PiANCj4gU2luY2UgKGFzIEkgZ2F0aGVyKSBTdXJlbiBpcyBsb29raW5nIHRvIHByb3ZpZGUgdHJ5
X2xvY2tfbmV4dF92bWEoKSBhbmQNCj4gdXBkYXRlDQo+IHRoZSBCUEYgY29kZSB0byByZWZsZWN0
IHRoaXMgKFN1cmVuIC0gbGV0IG1lIGtub3cgaWYgdGhpcyBpcyBhY2N1cmF0ZSksIEkNCj4gc3Vn
Z2VzdCB5b3Ugd2FpdCBmb3IgdGhpcyB3b3JrLg0KDQpXaWxsIGRvLiBXZSBoYXZlIHByb2R1Y3Rp
b24gdHJhY2VzIG9mIHRoaXMgc2NlbmFyaW8gYW5kIGFyZSBoYXBweSB0byBzaGFyZQ0KdGhlIG51
bWJlcnMgb25jZSB0cnlfbG9ja19uZXh0X3ZtYSgpIGlzIHRlc3RhYmxlLg0KDQpUaGFua3MsDQpa
aWNoZW5nDQo+IA0KPiBBbm90aGVyIHBvaW50IHRvIGJlIGNhdXRpb3VzIG9mIGhlcmUgaXMgdGhh
dCBhIHB1cmUtVk1BIGxvY2sgd2FsayBvZiBWTUFzIGlzDQo+IHZlcnkgZmlkZGx5IC0geW91IGNv
bnRyb2wgbm90aGluZyBhYm91dCB3aGF0IHRoZSBfb3RoZXJfIFZNQXMgYXJlIGRvaW5nDQo+IGku
ZS4gaGF2ZSBubyBzdGFiaWxpdHkgb24gdGhhdCwgc28geW91IG1heSBvYnNlcnZlIHVuZXhwZWN0
ZWQgdGhpbmdzIGluIGENCj4gdHJhdmVyc2FsLg0KPiANCj4gU3VyZW4gaGFzIHdyaXR0ZW4gYSBs
b3QgYWJvdXQgdGhpcyBpbnRvIHRoZSBWTUEgbG9jayB3b3JrIGFyb3VuZA0KPiAvcHJvYy8kcGlk
L21hcHMNCj4gKGluIGJvdGggY29tbWVudHMgYW5kIGNvbW1pdCBtc2dzIGFuZCB3aGF0IGlzIGFz
c2VydGVkIGluIHNlbGYgdGVzdHMpIHNvIEkNCj4gc3VnZ2VzdCBoYXZpbmcgYSBsb29rIGF0IHRo
YXQgY29kZSBpbiB0aGUgbWVhbnRpbWUgdG8gYXNzZXNzIHdoYXQgd291bGQNCj4gbmVlZCB0bw0K
PiBiZSB0YWtlbiBpbnRvIGFjY291bnQgaW4gdGhpcyBhcHByb2FjaC4NCj4gDQo+IC0tDQo+IENo
ZWVycywgTG9yZW56bw0KDQo=

