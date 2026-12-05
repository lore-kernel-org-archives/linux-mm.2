Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 63143606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 16:37:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BnzVlc/J
Received: by kanga.kvack.org (Postfix)
	id EA7F26B05B2; Sat,  5 Dec 2026 11:37:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E58B66B05B3; Sat,  5 Dec 2026 11:37:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D963E6B05B4; Sat,  5 Dec 2026 11:37:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B0BED6B05B2
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 11:37:24 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id EB6F8120642
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 16:37:23 +0000 (UTC)
X-FDA: 85510484766.27.65C3A36
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 59C7A18000D
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 16:37:22 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="BnzVlc/J";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796488642;
	b=5oLN5Hpp66zkgPv+cSZaM4H76T08o5oColhSfeKS3S3dDYjkaFJ9VKLVFoDUDQIspfiPS4
	TbIsVbt2+3Nt2CQ8YJpT13LzxqQK/U3XsJu/jWcMm+A5rcGpI//XE+5ceIyq+ugWf9RE9V
	hSZ2tHKTtMJNmCQwnmCtqAFS+TZfcqU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796488642;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=s6XIOTK3kuduvvG9wJduBLVgW75zJeak8vAoem+odKA=;
	b=u3NOKH+3tGn7FrtUNNQ5QKyuuURgAcXbobiEk5HfjR9TWPEKnEm0OBHwBgTJUKyURsbSK1
	8606LfTAey+Bvu9xGnlQTJkp0DEk1EEmFB0ASGpVjcMuy0Zp4ByerLtJRAYF3/46waAXRi
	l/dH1lD9Ge4TAGy383ER+2l5c86qEkw=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="BnzVlc/J";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D01C46023B;
	Sat,  5 Dec 2026 16:37:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31BA71F0092B;
	Sat,  5 Dec 2026 16:37:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796488641;
	bh=s6XIOTK3kuduvvG9wJduBLVgW75zJeak8vAoem+odKA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BnzVlc/JFsO2vaaHC4NZL+XB6FUDkxnwCTaljvTzPYYEr6TeGJ6gS0uA1Q0ar5F6P
	 1XpioLesJ58l4GE7HYSVhLXSNlys1I2EyW2C2XQQrQEP7aqfxcwNjACW09BpIbvu57
	 m06gem3DxrcvizCVFQ/4COUuQcRu4wyM4u1Nz8MHDeUVPRNPoed0gAq49uVtVu+X0e
	 jhJg7U+xmhUmH6KVd3woYOhzN41sXYUKXikRk+89DjLvRaAyFV5lGC6L6W5BHLe9CW
	 Vuh8oGA/LBpa/DlvjpJP9J5L/l4fRZ0OQ61XDgl/y1YSuM7Ue8amnAlUoK7kUlxCj6
	 MhnXpOf8NiGiQ==
From: SJ Park <sj@kernel.org>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Quanmin Yan <yanquanmin1@huawei.com>,
	Aveline Noir <jm5905938@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Honggyu Kim <honggyu.kim@sk.com>,
	Hyeongtak Ji <hyeongtak.ji@sk.com>
Subject: Re: [PATCH v3 3/4] mm/damon/paddr: prevent address wrap in migration walks
Date: Sat,  5 Dec 2026 08:37:13 -0800
Message-ID: <20261205163714.91505-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <c0989169a19319f175e23c51ece906d0de3231ca.1796405525.git.kyuwon.cho@skku.edu>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 59C7A18000D
X-Stat-Signature: piwyt5e37wytyxx7h7hu18didsnpon17
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796488642-354335
X-HE-Meta: U2FsdGVkX19eVGYeHRXGaixdJDFIND7Cg0R5lOWHLtgVk8An3ysaqFtFmWrohNQYjBbZKz48HT5IBYazAg3m84qrAa9RMDYyVjDxt5dkXoDZoPj3EuB0Q+mjaCsClX5C04wHoAVYZsNzLHV1GY27p0Fwu6BhnELW+qdR8/L4OB1NH4mxD+ldCXUmGexyWrFrsuNJEcNoiY3cId29O6Y4AaR5G5j3J2lINlD4BBSIq4iqcZnMRwExU/ipu0EmVCDQpaOIWpuOyX9xT+7ej1t209PPdXSd/Gv6YsbYGLuvBwmOKkDZJJ8dvh+HWNQ9f+6zBbxj4Q5ckchZRvrRitAHnc/2j2+6hbsuWmwv6n7CX00FqEGCk7TmJNayOhTXPJUsAsJiWMP79K8mlx54n55sO5ZnsLcKMtTE5lVbUjUu3YaB5briIgYlocR/7UpMX0N0woi6aS6g8O6WdAXgkRNHNRAVQwN3xwiOpS2QIvvH/Y0lIMbw1WcSERKB66UJxmnVLyZMtf9j9CMw3w1u2Eu3dYWxh/POfQC50LzUfvUBLKdd2+NA/w6BMsDoav7IqMOzpfVctUdNlJWGrmpU4fXVm+4TcTFV2tZKS62K2R2gNKgOsGNLhQkzssd0GA0EUCY6VTti/KflGQXDyaIrm2soxWhZf2v+gi0GsueeVqvbp3CIfQ8piWAUiHM/5urPtX7wu7tjJWNLLjoWQZXiuB2TL1ksu0hgB2X4HDG0lNvUhB3qqqbAtIYQHoNoZPwYXm/Ufppb8cJO/iT1ZLaZDueWXRUvlko3kC3XpkpguGOrfC5iQ26xRzuAHfO6m+cuB9k7O33Ls4JNr9kWAe1IQKJnoHuUR8S6JljMxYxNggMIOimPXEiKwEVAqNNjznzch6N+D//Howz6I4BnI250yXbper9ZyqXj4vzIrJEqoIMO8hGXIkqqg17jw3NI8cRr6rb4bbr3fnGpI7oUEoGWX+X
 IsRXY+2y
 xuKYRuJxqdhh7hwrdFjIUIoDRuCQcMdJNDSKUY6G/+18lNqKb8fcxY9aeQqS9Lv8IIJx61OdD9ynwX5qjIETwWXzyiopZ2NO0UPGtpnXivs3Hg9hprBpnqH08WHcLDXGR+AKel+v4XVgN4kTP9fEqm8CJ6yV5/GIEGhW2OFmuqQSKejGkOf8vw4d/GGCSWwiHRmtpzTEHwlPBBnSwq9NipK8Kv93eWjwjpKiUIil+tDzQt2L/IvnSqTdJGS3wz4z+FIccS2T3r50ACLtMC0X40s/V/uo2ubhtz33a57aFPz7k4xPy29jF6cB9lw3UJd2X+feC0xRW+ofDK4Uyl1uNMdFObDjuglrIXMyZudE4dStlqGuAKvI/A+ACbhV+adO4hNvsqKYsHHZNJfOAevXHacWEsotxNUURD02FoWU5k3c22h/1xXEhikMKIRinnzfiN1PwaWiNR1NqMpwJXQ5y7jQMRa3J4JhNZBjdjafsdWczZdpd4ujJKXRvcdnH6mWNDUrvvc8jYgturUwYnd2UGdE3tHwOUuKSec+w3CW+IprHb4zcmM620hCYgXYpzQFhdUeymvTXyun4EfA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Kyuwon,


'get_maintainer.pl --nogit --nogit-fallback' says you forgot Cc-ing below
people who are recommended by get_maintainer.pl.  I Cc-ed them.  Please Cc all
recipients who 'get_maitnainer.pl --nogit --nogit-fallback' is recommending,
from the next time.  'hkml patch format' [1] could also help you doing so.

- Honggyu Kim <honggyu.kim@sk.com>
- Hyeongtak Ji <hyeongtak.ji@sk.com>

[1] https://github.com/sjp38/hackermail/blob/master/USAGE.md#formatting-patches


Thanks,
SJ

[...]

