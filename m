Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 461D9606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 20:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ruhr-uni-bochum.de header.i=@ruhr-uni-bochum.de header.a=rsa-sha256 header.s=mail-2024 header.b=P85hQyc2
Received: by kanga.kvack.org (Postfix)
	id 51CF16B05B2; Sun, 13 Dec 2026 15:37:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4CE0F6B05B3; Sun, 13 Dec 2026 15:37:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3E2E16B05B4; Sun, 13 Dec 2026 15:37:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 155BB6B05B2
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 15:37:49 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 8F40DA8AED
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 20:37:48 +0000 (UTC)
X-FDA: 85540121016.02.FF28482
Received: from out1.mail.ruhr-uni-bochum.de (out1.mail.ruhr-uni-bochum.de [134.147.53.149])
	by imf05.hostedemail.com (Postfix) with ESMTP id 9844C100008
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 20:37:45 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=ruhr-uni-bochum.de header.s=mail-2024 header.b=P85hQyc2;
	spf=pass (imf05.hostedemail.com: domain of Robert.Externbrink@ruhr-uni-bochum.de designates 134.147.53.149 as permitted sender) smtp.mailfrom=Robert.Externbrink@ruhr-uni-bochum.de;
	dmarc=pass (policy=quarantine) header.from=ruhr-uni-bochum.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797194266;
	b=rmK3JFQJY/JMjOHmR5A9jlXb3tHsH2DogPdjMCvwXieSxkyq+vAAn04zCvmLASqMBYFd0L
	9bdMtZus+Y/e5AA16xtGqKKdCzwVegQpZaFdzLd5bmvR6GdB/5hqbriYDRodOlQZLRv9gU
	jkR5B7oY9BGn4EKwBoGcxIbj8BQw2+4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797194266;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=taodEtf1lEVc6J0vfHdzDP1ssQCeFpayTpzJzdGd9pw=;
	b=mpq2orR0izG9jAQ/GyRbzVCR65qclxH5SjI76fQl8cTYE1BHKm5TljZ1/XyzuJMBmHoxLe
	BZG95w07zbqu85rdWSBt0kpqaew5yl6Kw/gMlqi2vNHmb9FLlEj12c45C6Fi+gmm0DUjJD
	g87EcnhLjkxCmk2kGtLOXdIETui2G1M=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=ruhr-uni-bochum.de header.s=mail-2024 header.b=P85hQyc2;
	spf=pass (imf05.hostedemail.com: domain of Robert.Externbrink@ruhr-uni-bochum.de designates 134.147.53.149 as permitted sender) smtp.mailfrom=Robert.Externbrink@ruhr-uni-bochum.de;
	dmarc=pass (policy=quarantine) header.from=ruhr-uni-bochum.de
Received: from mx1.mail.ruhr-uni-bochum.de (localhost [127.0.0.1])
	by out1.mail.ruhr-uni-bochum.de (Postfix mo-ext) with ESMTP id 4jnZr73Cqbz8SMC;
	Sun, 13 Dec 2026 21:37:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ruhr-uni-bochum.de;
	s=mail-2024; t=1797194263;
	bh=taodEtf1lEVc6J0vfHdzDP1ssQCeFpayTpzJzdGd9pw=;
	h=From:To:CC:Subject:Date:From;
	b=P85hQyc26uhe9YwR1EN59Dr5b0ZHSxvNOSZl5FhkgKxojw8tU+btFFSfplcUFlWtM
	 zaWCO+EqoZsg3Y+1aeowQbug88OOYEWU7DoDZXFlsv+TLuF8vF03Xa2TasFD8kLzGX
	 mPOnLvCFW3CiMyjKLgj6CDg1ONFMYJ8UXSpFhGCil8T0pHtnEIiXGpmSK5QKimbMkj
	 tqLpgfh1n9EijV2UcC3f5J7jFtPtqW9Vn6K9s8HDNON/aPhGlYrCpoabpSlSpGB3rc
	 /cKTFPb0gwi3IplVZAVAcaayJfjltYQzlGhYEfkBWEYuJZUgmBLgoke4H3GZR1jLNg
	 ECnGshKMs0prg==
Received: from out1.mail.ruhr-uni-bochum.de (localhost [127.0.0.1])
	by mx1.mail.ruhr-uni-bochum.de (Postfix idis) with ESMTP id 4jnZr71lZjz8SP3;
	Sun, 13 Dec 2026 21:37:43 +0100 (CET)
X-Envelope-Sender: <Robert.Externbrink@ruhr-uni-bochum.de>
X-RUB-Notes: Internal origin=IPv6:2a05:3e00:c:100f:134:147:179:218
Received: from mail.exchange.ruhr-uni-bochum.de (ex24srv-2.ruhr-uni-bochum.de [IPv6:2a05:3e00:c:100f:134:147:179:218])
	by out1.mail.ruhr-uni-bochum.de (Postfix mi-int) with ESMTPS id 4jnZr52M2gz8SKN;
	Sun, 13 Dec 2026 21:37:40 +0100 (CET)
X-Virus-Status: Clean
X-Virus-Scanned: clamav-milter 1.5.2 at mx1.mail.ruhr-uni-bochum.de
Received: from ex24srv-2.ruhr-uni-bochum.de (134.147.179.218) by
 ex24srv-2.ruhr-uni-bochum.de (134.147.179.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 21:37:40 +0100
Received: from ex24srv-2.ruhr-uni-bochum.de ([fe80::9cff:78ed:d8d8:1426]) by
 ex24srv-2.ruhr-uni-bochum.de ([fe80::9cff:78ed:d8d8:1426%14]) with mapi id
 15.02.2562.058; Sun, 13 Dec 2026 21:37:40 +0100
From: "Externbrink, Robert" <Robert.Externbrink@ruhr-uni-bochum.de>
To: "dennis.dalessandro@cornelisnetworks.com"
	<dennis.dalessandro@cornelisnetworks.com>, "m.szyprowski@samsung.com"
	<m.szyprowski@samsung.com>, "robin.murphy@arm.com" <robin.murphy@arm.com>
CC: "jgg@ziepe.ca" <jgg@ziepe.ca>, "leon@kernel.org" <leon@kernel.org>,
	"david@kernel.org" <david@kernel.org>, "linux-rdma@vger.kernel.org"
	<linux-rdma@vger.kernel.org>, "iommu@lists.linux.dev"
	<iommu@lists.linux.dev>, "linux-mm@kvack.org" <linux-mm@kvack.org>,
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>
Subject: [REGRESSION] RDMA/hfi1: eager receive mmap fails on Omni-Path 100
Thread-Topic: [REGRESSION] RDMA/hfi1: eager receive mmap fails on Omni-Path
 100
Thread-Index: AQHdi0HMdAA4/L2VO0KWtb3SJ4FqtA==
Date: Sun, 13 Dec 2026 20:37:40 +0000
Message-ID: <da03982e-a091-4097-b431-f980e271d0e7@rub.de>
Accept-Language: de-DE, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Content-Type: text/plain; charset="utf-8"
Content-ID: <13CEAA1682733645ADA78E9607DFF3E8@ruhr-uni-bochum.de>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 9844C100008
X-Rspam-User:
X-Stat-Signature: 4c16smxrhchx8mnk7fdxyoz9q8k7yq6a
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797194265-856020
X-HE-Meta: U2FsdGVkX19OKvBneDUg0OQIfJy3etki4PTw5HkoeR8+uddC2Gii1fqr25ftnos8clnSSy+pIBRPXAwTtDeDKJrySNjGNDtXQo4sjxNDi1rC8ERxoAbVM9KxlO9Uip1cHLqppv0ZR15AQBZ/+pF+tmoxCR4lcNJKu7kkhnHetqs4mK0qDvTFL6dG6yckeumAG9eDhUWPaQ7jiNOTPQduhEJ7NfoVZ+KXTmGRXVB+NdeQBzJeQYl3e0XGbfsFfQ7Pmg7rfl9xznHnlUuQd1dKg2U7YGkNwvrAa9wHIb3n32llISO2C1K1Gfc/1iRFHG1sxPgGhkBAFReTnei1x8qH/iaoDIOCoip5s+ZBp0lEFCgFoAA+bxw586kpkQJsvApX7JhxpqRfy54tza7XGVc9cizCWEbT53fouba+9VtdoSw0DGuFpKAGYwqYDcBdjdQTaxAQqW7THo06KUscsuZe2bWPR7ibxbjeaLfxS6/axcJ1qTEC9qmkflvgVmJDFraXEF6MhexKDjccEgCGDJSE4N+H3lIO3LrAbZ7phxvOSdFaHesOWpbiMBl/nThkqNqt7wwscBnvPd2qdbvuZj3aUafUiWtfQpsjkSisZRIzN/9xakq9ZN1RAXsrWD/ZkIb68ZcJkw3NNM+DU7zMu8CevCUzZrdnShZnGzfKFWncJyuMi1QXxsEV02LyMrOg5Kw1d2tITK7Ls9HoWAIUi3+ocKyoo/2KkbxAfFTViVf17iE6nYYtj3+iNH8Sm14pCt/ATyBXWiGRS6AXTbvXw7V6sXXZTPUnKzZcp1uIogI6hJdseNpjnGlSZ9ntFUlHoCiHXbBbhgs3XfHndrfg/oZ2mPnkg1R4w4UI+tFEJRk94CCKSv1qgTDVu0h9z/erRFigefCr88bqW5LEnKyHihio+j03f+gE4IltAbdtBou1MbSRuQV57TvKb05b6ijSo82OzUrBE3gsjFAtszwwVw7
 Y8Hi+1H4
 6SCH9iOZUMhjooO5k9KbgUBoW55xYomyzSq/QJ0YJKCDw7l+8r9fvdw+CM5lTmV68+31w7QiRs95VcGt+9iNwPXEUIHoXY2zws6wFGV88p1X7JOJgYmrYc91iRjs4YJg0PGxKdfQilQDibDQPP2fcHrv8kOIy7Kx950IXuEvszYBakhGWc7tyv9S8a77g8o8l5k7VvD3Vf1oxO02Sqt2hKglzNNaTbX73DwQ0w42oioSDyRmPx8GjLA5rR4inyjfINZeJKfHZkvHhS6v3/v/4TD2jT0ImvzxC2h0a/of274hltL9OyvDrWE1To0Nm4RniidT1bPeCukzTPVNeeQPU9L9R6mh8OJVmHLby1n5W73Zl/XNwMNt7TGF+qfMVuG4BpbofxFpPPF9d/B9lAoiawlLA8DTGerWXOpUpqI5OTQPhzc+oRSH9bGwBRb/cxmDL6tZnu0M//ao/h7QVNxc8BwzxLi2T6ciIQp1B+LTeoWS9VkLbTpMM4aYWHvidLVyw1IKZb36rcGFN12MHHHvhcTtGS4feMl4nUMQCDZJd0CAKmSrz+Yb+65fEQXYxx2MnBGBk8F2AZswY5n+b9gl7c1YydF/ap3Wvwuw2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgRGVubmlzLCBNYXJlaywgUm9iaW4gYW5kIGFsbCwNCg0KT24gdHdvIHg4Ni02NCBob3N0cyB3
aXRoIENvcm5lbGlzIE5ldHdvcmtzIE9tbmktUGF0aCAxMDAgYWRhcHRlcnMNCihzaW5nbGUgcG9y
dCwgUENJZSB4MTYpLCB3ZSBzZWUgbW1hcCgpIGZhaWwgd2l0aCBFSU5WQUwgZm9yIHRoZSBIRkkx
IA0KZWFnZXIgcmVjZWl2ZSBidWZmZXIuIFRoaXMgcHJldmVudHMgYm90aCBPUFggYW5kIFBTTTIg
ZnJvbSBpbml0aWFsaXppbmcuDQoNClRoZSBhZmZlY3RlZCBrZXJuZWwgaXMgRmVkb3JhIDcuMy44
LTMwMC5mYzQ1Lng4Nl82NCB3aXRoIGlvbW11PXB0Lg0KVGhlIHNhbWUgb3BlcmF0aW9uIHdvcmtl
ZCBvbiBvbmUgb2YgdGhlc2UgaG9zdHMgd2l0aCBhbiBFTDktYmFzZWQNCjUuMTQga2VybmVsLiBS
ZWJ1aWxkaW5nIHRoZSB1bm1vZGlmaWVkIDcuMy44IEhGSTEgZHJpdmVyIGRpZCBub3QNCmNoYW5n
ZSB0aGUgcmVzdWx0Lg0KDQpXZSBjYW4gcmVwcm9kdWNlIHRoaXMgYXMgYW4gdW5wcml2aWxlZ2Vk
IHVzZXIgd2l0aG91dCBNUEkgb3INCmxpYmZhYnJpYy4gQWZ0ZXIgYXNzaWduaW5nIGEgY29udGV4
dCBhbmQgcXVlcnlpbmcgSEZJMV9JT0NUTF9DVFhUX0lORk8NCmFuZCBIRkkxX0lPQ1RMX1VTRVJf
SU5GTywgd2UgbWFwIHRoZSByZWNlaXZlIGJ1ZmZlcnMgd2l0aCBQUk9UX1JFQUQNCmFuZCBNQVBf
U0hBUkVELiBUaGUgMjU2IEtpQiBoZWFkZXIgcXVldWUgbWFwcyBzdWNjZXNzZnVsbHkuIFRoZSA4
IE1pQg0KZWFnZXIgbWFwcGluZyBhdCByY3ZlZ3JfYnVmYmFzZSAoMzIgeCAyNTYgS2lCKSBmYWls
cyB3aXRoIEVJTlZBTCwNCndpdGggYW5kIHdpdGhvdXQgTUFQX0xPQ0tFRC4NCg0KSEZJMSB0ZW1w
b3JhcmlseSBuYXJyb3dzIHRoZSBzYW1lIFZNQSBmb3IgZWFjaCBETUEgYWxsb2NhdGlvbi4gV2l0
aA0KdGhlIFBGTiB0cmFja2luZyBpbnRyb2R1Y2VkIGJ5IGY4ZTk3NjEzZmVkMiwgdGhlIHNlY29u
ZCBmdWxsLVZNQQ0KcmVtYXAgZW5jb3VudGVycyB0aGUgZmlyc3QgbWFwcGluZydzIHRyYWNraW5n
IGNvbnRleHQuIEEgUUVNVSBQQ0kNCnRlc3QgcmVwcm9kdWNlcyB0aGUgZmFpbHVyZSBvbiB0aGUg
c2Vjb25kIGFsbG9jYXRpb24gd2l0aCBkaXJlY3QgRE1BDQphbmQgSU9NTVUgcGFzc3Rocm91Z2gu
IFRyYW5zbGF0ZWQgSU9NTVUgRE1BIHdvcmtlZCBpbiB0aGF0IHRlc3QuDQpXZSBpZGVudGlmaWVk
IHRoZSBjb21taXQgYnkgc291cmNlIGNvbXBhcmlzb24gYW5kIHJlcHJvZHVjdGlvbi4NCldlIGhh
dmUgbm90IGRvbmUgYSBoYXJkd2FyZSBiaXNlY3Rpb24uDQoNCldlIGhhdmUgYSB0d28tcGF0Y2gg
UkZDIHRoYXQga2VlcHMgdGhlIFZNQSBpbnRhY3QgYW5kIG1hcHMgZWFjaA0KY29tcGxldGUgY29o
ZXJlbnQgYWxsb2NhdGlvbiBhdCBpdHMgb3duIGFkZHJlc3MuIFdvdWxkIHlvdSBwcmVmZXIgYQ0K
Y29tbW9uIERNQSBoZWxwZXIgZm9yIHRoaXMgb3Igc2VwYXJhdGUgRE1BIGJhY2tlbmQgb3BlcmF0
aW9ucz8gV2hpY2gNCnRyZWUgd291bGQgYmUgdGhlIGJlc3QgZml0IGZvciB0aGUgc2VyaWVzPw0K
DQpUaGUgcHJvcG9zZWQgcGFpciB3YXMgdGVzdGVkIHdpdGggYSB2aXJ0dWFsIFBDSSBkZXZpY2Uu
IE9uIHRoZSByZWFsDQpPbW5pLVBhdGggMTAwIGFkYXB0ZXJzIHdlIHRlc3RlZCBzZXBhcmF0ZSBk
cml2ZXItb25seSBjaGFuZ2VzLg0KT3BlbkFJIENvZGV4IGFzc2lzdGVkIHdpdGggdGhlIGFuYWx5
c2lzLCBjb2RlLCB0ZXN0cyBhbmQgZHJhZnRpbmcuDQoNClRoYW5rcywNClJvYmVydCBFeHRlcm5i
cmluaw0K

