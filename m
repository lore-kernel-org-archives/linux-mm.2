Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5C70D606A32F
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 07:14:59 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 5936D6B00EF; Fri,  4 Dec 2026 02:14:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5444A6B05B4; Fri,  4 Dec 2026 02:14:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 459EE6B05B5; Fri,  4 Dec 2026 02:14:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2242A6B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:14:53 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A1147402B8
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:14:52 +0000 (UTC)
X-FDA: 85505438424.07.4832463
Received: from smtp.cecloud.com (smtp-pop-umt-2.cecloud.com [1.203.97.240])
	by imf02.hostedemail.com (Postfix) with ESMTP id E7F958000C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:14:47 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=none;
	spf=pass (imf02.hostedemail.com: domain of pengli01@cestc.cn designates 1.203.97.240 as permitted sender) smtp.mailfrom=pengli01@cestc.cn;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796368490;
	b=p3oPnY18H8TZ5zWYWq9mAAgXSIxQwoszD/k+/iNCp1sxND7fb8cj3Qi2BDU1YuF/eEaCQg
	RioUV10+1wNQrqH+tAqcFsvtLb18EcPjJQQD2ukIJ0CLIpfhiolSMddTPFmiANlXCxbM90
	ZdhbbtHvUB6oFhtmu5+3So7njSL8Z3c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796368490;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references; bh=Q788TeKjWquGxTJ3+ULaOFkPXS0pj79J2xB7kwHDQJA=;
	b=mGHGIcBWxW2GbxpYTwkbc07rDL03/1OxstLvOervVlPNwjggNBvgwjxoulLx7K42FgjleS
	GzY94pAQcVd/xiXT1fdNsa74EbshynjZbkqhwnx2CJ5KwsjqKQympAo+OCSx8C4v1ocbWF
	x2u8OCaZt+Do3pK7oGGWTfGYum3CrYg=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=none;
	spf=pass (imf02.hostedemail.com: domain of pengli01@cestc.cn designates 1.203.97.240 as permitted sender) smtp.mailfrom=pengli01@cestc.cn;
	dmarc=none
Received: from localhost (localhost [127.0.0.1])
	by smtp.cecloud.com (Postfix) with ESMTP id 7C34A900131;
	Fri,  4 Dec 2026 15:14:45 +0800 (CST)
X-MAIL-GRAY:0
X-MAIL-DELIVERY:1
X-SKE-CHECKED:1
X-ABS-CHECKED:1
X-ANTISPAM-LEVEL:2
Received: from desktop-eliebag (unknown [39.156.73.11])
	by smtp.cecloud.com (postfix) whith ESMTP id P849909T281470513705328S1796368484478554_;
	Fri, 04 Dec 2026 15:14:44 +0800 (CST)
X-IP-DOMAINF:1
X-RL-SENDER:pengli01@cestc.cn
X-SENDER:pengli01@cestc.cn
X-LOGIN-NAME:pengli01@cestc.cn
X-FST-TO:vbabka@kernel.org
X-RCPT-COUNT:9
X-LOCAL-RCPT-COUNT:1
X-MUTI-DOMAIN-COUNT:0
X-SENDER-IP:39.156.73.11
X-ATTACHMENT-NUM:0
X-UNIQUE-TAG:<ace9e21b650d88b96ff585fcdf81b129>
X-System-Flag:0
Date: Fri, 4 Dec 2026 15:14:43 +0800
From: "Li Peng" <pengli01@cestc.cn>
To: vbabka <vbabka@kernel.org>, 
	hannes <hannes@cmpxchg.org>, 
	surenb <surenb@google.com>, 
	mhocko <mhocko@suse.com>, 
	brendan.jackman <brendan.jackman@linux.dev>, 
	ziy <ziy@nvidia.com>, 
	akpm <akpm@linux-foundation.org>
Cc: linux-mm <linux-mm@kvack.org>, 
	pengli01 <pengli01@cestc.cn>
Subject: [PATCH] mm: page_alloc: use correct names in comments
X-Priority: 3
X-GUID: 4F38F0DF-D897-4F58-B5FC-CE333C095B31
X-Has-Attach: no
X-Mailer: Foxmail 7.2.25.600[cn]
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Message-ID: <202612041514435383505@cestc.cn>
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: base64
X-Rspamd-Queue-Id: E7F958000C
X-Stat-Signature: tp98r6ptczdg9qw7maj4on7kph6d73d6
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MIME_BASE64_TEXT,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796368487-784377
X-HE-Meta: U2FsdGVkX1+dHNmdZAC06J45ZTyIShZoKGkxjOrovuj4WPCzITvlL4P88brOQt6Kk7qEfq6yHnBe1H3kgovprPSvkYTsJ+qxB6sZpQ6PtyLlgHBbPoVkF2wzRYiWTajeDgig4g61H6hRX1JJLQN4wKBNLCGZVDb9O1ipE0S1sMRen55/hoBpdB259k75jiRpqmtU59ER2KePnY1ICt8p8c4dVqV7G5CCqlnx7mj7H6VTpRuQgAkd7fOYP4tCWLv2exDyTFxbNmf6Jn23O/cv+MR0s6B00eJ7fIOTrVv0rbR8jwjo5zmbOs5gBOoZngzBuWwSzRAD/E6mix9p+rkmm4SaUUHCnD/TIRBu9AOQz6yQSBWVTwvD4vQhJSfVS02VxhCxBJ1iNNYMg9PFQJ4QwIHChg55nrv8+XG3V6Rfam4Ttcyih+okMnPfd2nFixRuY94lzcasYYCXfJUBlKfNSJiZ0JjOiGbcRO2yNbki9rJDJxXx0b6n6tpB59pysMaxxfmNViux3auafZivKOW0kdX1PXwS4/pfpjLBjtkfc9VrdDBuXhEPvf1Ai7E09ya1Lw34TVzyMDEm98JuVImS9d9mOpMRRDi0rzUqaHyga1zl0mbxtTJc9Yepx+/wr9yP2gzjHT/jEp15sTHgB0D8Yk7fahDGeK3MLAg6FcM0wvXapR9/QthXUYAPZAYN7Sva9ssxKn6r9IgNJy/ctAhA77GRXdP7Ew8AUyr4XFh3vdO66aruGwGhXXYhgz3ltjzvrsvWqIP+qXADKRgDAmq6mOWnL9d/tHWEeAVt8EIjQZn6+1m1Ul4Xi2Nnpv33iBb5IE/gVwc+pEprsMCFpyottUOLZ2NT7EZcJSROnv720VnSCsnMTVE9t1ZBYnoRJb0/8axQhKAB3lbYJZXiF+2tb9BxHixYTKkjIzhZ3+T2kxSc+isD4bU6JLs8cw07NCsOxpWxDhkeDrILzEkdOdN
 ZqPrkI4w
 l5oJlnvFxZRV+unfZ7W1oydOHa78/xGlcDUHsJN9/6vzPWZRNBXUle4uW6s+Cg86kuVOciV4Gb7pyylnJtRdK7MQj7ufVUxyIDO/XYM9mj7Q2Uttn1V6WRq6s/ELIr7vZ49xSsSpnd3cMuoYN8Xb6doYlfrPxs7WICY/yvN6e/nM1In91xe6qaGAICggJ4/alGEL84QS9hYXVedwqKe20/yqf3FAiHqEoChGKadWp5mbicYN6/GX95uYeD8uEq+EeGgwxF+f59WcB4Kn507y2BkZ/LEp1YfHL+g6L3JbfbemN4wBdr/uifWhJHA7UfZigA85TpLd1x8SDjWWXd+eMn927BYlcHToEwb6muZpSOCMXn3vsxegjeFJTLQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

X19hbGxvY19wYWdlcygpIHNob3VsZCBiZSBfX2FsbG9jX2Zyb3plbl9wYWdlc19ub3Byb2YoKS4K
cHJlZmVycmVkX3pvbmUgc2hvdWxkIGJlIHByZWZlcnJlZF96b25lcmVmLgoKU2lnbmVkLW9mZi1i
eTogTGkgUGVuZyA8cGVuZ2xpMDFAY2VzdGMuY24+Ci0tLQogbW0vcGFnZV9hbGxvYy5oIHwgNiAr
KystLS0KIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCgpk
aWZmIC0tZ2l0IGEvbW0vcGFnZV9hbGxvYy5oIGIvbW0vcGFnZV9hbGxvYy5oCmluZGV4IDkxNzY1
M2FlMTRhMy4uZWVjZjg0MzBhOWU3IDEwMDY0NAotLS0gYS9tbS9wYWdlX2FsbG9jLmgKKysrIGIv
bW0vcGFnZV9hbGxvYy5oCkBAIC02OSwxMCArNjksMTAgQEAKICAqIGZhbWlseSBvZiBmdW5jdGlv
bnMuCiAgKgogICogbm9kZW1hc2ssIG1pZ3JhdGV0eXBlIGFuZCBoaWdoZXN0X3pvbmVpZHggYXJl
IGluaXRpYWxpemVkIG9ubHkgb25jZSBpbgotICogX19hbGxvY19wYWdlcygpIGFuZCB0aGVuIG5l
dmVyIGNoYW5nZS4KKyAqIF9fYWxsb2NfZnJvemVuX3BhZ2VzX25vcHJvZigpIGFuZCB0aGVuIG5l
dmVyIGNoYW5nZS4KICAqCi0gKiB6b25lbGlzdCwgcHJlZmVycmVkX3pvbmUgYW5kIGhpZ2hlc3Rf
em9uZWlkeCBhcmUgc2V0IGZpcnN0IGluCi0gKiBfX2FsbG9jX3BhZ2VzKCkgZm9yIHRoZSBmYXN0
IHBhdGgsIGFuZCBtaWdodCBiZSBsYXRlciBjaGFuZ2VkCisgKiB6b25lbGlzdCwgcHJlZmVycmVk
X3pvbmVyZWYgYW5kIGhpZ2hlc3Rfem9uZWlkeCBhcmUgc2V0IGZpcnN0IGluCisgKiBfX2FsbG9j
X2Zyb3plbl9wYWdlc19ub3Byb2YoKSBmb3IgdGhlIGZhc3QgcGF0aCwgYW5kIG1pZ2h0IGJlIGxh
dGVyIGNoYW5nZWQKICAqIGluIF9fYWxsb2NfcGFnZXNfc2xvd3BhdGgoKS4gQWxsIG90aGVyIGZ1
bmN0aW9ucyBwYXNzIHRoZSB3aG9sZSBzdHJ1Y3R1cmUKICAqIGJ5IGEgY29uc3QgcG9pbnRlci4K
ICAqLwotLSAKMi41My4wCgo=




