Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9A5AB606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 03:40:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Intrhj5w
Received: by kanga.kvack.org (Postfix)
	id 5742C6B00EF; Sun, 13 Dec 2026 22:40:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5250C6B05B4; Sun, 13 Dec 2026 22:40:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 440136B05B5; Sun, 13 Dec 2026 22:40:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 1DE8D6B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 22:40:17 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 8C233A021F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:40:16 +0000 (UTC)
X-FDA: 85541185632.03.0B865BE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id CBE0B1C0011
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:40:14 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Intrhj5w;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797219614;
	b=wzQWteyz4tYBphECpGMAhjqb/mdsxSIHQqclOfO+34A+9E1Tw2VGyc/l7yqx0cTi9CWhkY
	mSv2JUxtQdNffFKaAPa3CJnXTaLo2WYhUmI8TBZi2mJjCoLijkIBuRRR2KX8x1S5t3Kkax
	YJ26NIW7q4CLxf4u2VK5Cc70GUTEpyg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797219614;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=W7FyywOju7rgGu07gpQJBVZ496WcnQSgC8YxbruFoEg=;
	b=uhiUJOfkBl2WGOi2hVq5Y4xex8YCP1X/OjNu4ebIzFK5JyA74buaJo+rZOsKou5dNiiIJd
	OUxUBRuHHTD4wP1Gpvc+QJoFQ9wfKdqjot7lDleQp0wB/umukS1nfTrgIeDy7tpBIzCQTJ
	mah650JsmlveA2cLp7EQiHCAvPp6bcg=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Intrhj5w;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 02F8B430B5;
	Mon, 14 Dec 2026 03:40:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B8641F01563;
	Mon, 14 Dec 2026 03:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797219613;
	bh=W7FyywOju7rgGu07gpQJBVZ496WcnQSgC8YxbruFoEg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Intrhj5wG8bPKudpGIEixXJcAH4SqptE3OnnMupiJiApblNWjYoGwiwzgFxKy7INX
	 EahPrzj96NWBmwgzDdnQeqFUmX/QzwsaM9c2ko4s8js62wd0DnOPf9526Bc//viekj
	 7OWLhCiDEbTp1miF2LHr8Kj1HmVwaeiwYDRPFq/Ax1azun0YGOR5usLlHQnO6vVwlJ
	 Lu1y8SA/U9+EUa/OdqACV94P00gP16MzwyNrGfshMB+o7JIK3kTIy3j2KUeTyCx7Ya
	 K9m4kERNjYqgbSlHunQ3MT1tgvtLJXK02pL+6zACjVsVWwbIjqMvBSjrZj4TUZeYnf
	 NWpDZhU0E6gwQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 0/2] mm: memfd_luo: pick up seals added after
 preserve at freeze
From: Pasha Tatashin <tatashin@kernel.org>
To: Long Wei <longwei27@huawei.com>
Cc: rppt@kernel.org, pasha.tatashin@soleen.com, pratyush@kernel.org, 
 shuah@kernel.org, akpm@linux-foundation.org, linux-mm@kvack.org, 
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, hewenliang4@huawei.com, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261130023247.2728481-1-longwei27@huawei.com>
References: <20261130023247.2728481-1-longwei27@huawei.com>
Date: Sun, 13 Dec 2026 22:40:10 -0500
Message-Id: <179721961025.2127881.7900370718141885444.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=938; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=1xi0vR8RU3s9GXKyXitZWoFKPxIfluZJzrng3YH5Mzg=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrH2Ucdu5E2l9QAcloz2Lvs9DnlJrMwre0NzQKC
 jKFQNRzxCOJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax9lHAAKCRC7dyhM23N6
 3i18D/9luDuWfmiAGjJ53lJhBgMK3ns2Kkq6jU7MkwyzP0yrbYOYl2IIEqCcQetEGergCd78Stx
 Li1qEe4Zu9Eyt5ZJGka6vnqEIGf94mO2UJnVAWtTuOaicoJHfHVHIQ2j3b/AnfPtO0RbJai8Mlw
 8lttoirZep9UZsL+rLMMN0Yroylrz4f0cO4mTPCZc6HmQhosuDPma5OH/I6B/FBC4uChaNWLumF
 A29nYURYlU4jwIBWRdyIrBGo3y6yGf9wRVus/VH2OoGsIwIGLBmWnTtQxL9IFeT0hHTJH830Au7
 JuPuobNCD4hbTBYBn1GTu9Nzal3PE0HoX18332hwJ2dYzPRBOLyd9q4taZlRiLS/u5Pao/2ZdtR
 fR2M3u4GrGAX7/MglZBsYfLFM1cCKlAyZMT+08h+KBvRsz4S+6AB693LlXzCeRv1exLmAcG0E5i
 ltcwUj3mCVX9VAFzc4fucEZPO4qoGogfL7hsS161QlJ/dka4O7qVBfNBuH+lK0NXZLGbySo6wO9
 k4Ykr8G0+fqF+k6L8SNu9a6wlyO3Kjn6QX7MExG+19CkJQBuXp9n5eTfOOild7wlJBxrr67V0Mn
 JWIzz0Q8Alq4aqGWYAZmcBCDGbrdeyzPA7ikplk6GuuPtVG0SNN3K643ddzouR0+2jxUoQxkRYq
 zdnwoysA3C4nLug==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Stat-Signature: fjtkisnmpmwtxfh8xhbe516n6kqnr3n9
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: CBE0B1C0011
X-HE-Tag: 1797219614-255437
X-HE-Meta: U2FsdGVkX1+zELzYY6DnJ0AIv6Q10pHvu/CKnc12gyfPfyN0/1W6SqljJp99lFVGgLRQgTMcV4URYJBpyoATEYOuzlf1zPxZVP2X/0+DNc77nTvevMROy80xlpaLiCqha4Fngka8AkiQ/GB8yNCGo7pfgdM9ywRMdKYNRwRFKULsRrNje2xwp4fSJYfDwaKa4+qbfFPXv7aFYG3qLSy+RAVVFLqTx61WhWOcSqD7HULiRdak5dny9hLk2kugryAdqEEAHm41oCpFzXgCIHrCL3/hCMz0PiAIIDHAeHhV9nTxbJmFMK3gpsqh7Q4wHuRzlzo0Liwct1B+hFPQORc8a8CIk7kMoL2TT5ou+84si7Wy6lJ5M1gghlTnPsoOCzdurZw6p4CEA5E9vJe3SxmBtZO7ihcOTynI4siw8Q2StBNxjoEVNKutFzL0pJ4d0r8rfzuCxFvEZScjce0rLeyYVU6GzJjAlNmYp2PmStGkgAEkN8qhAwJpvepnitciyqENlQq5rE8LxcQXk/bjzwpVOHwZCgtHb06rhNsL7jepv+uGGGsSjfptWrthHulJkjCQ1oPvdS7uxfz96f5QHRbjdShU8vcz7jHHDohwqg243Ogcj9XJUkTR+jvpDJ/ttJoKvLXAFermqlBDgEm0rlUDD6eqBK3L063k8uw9d/Uk8Pzd9+crJa8o08l19mT/5FRFeXmClJciaYTvpmLgxfXst/PIbxPcmQi49NteIGtW6gKHQ1g8XWIRUhVsnBWphpUSGGWL3axElyrVsE/B7oA8cYXbjvVcTg8SBzUV151clLJRTa/NeIUIfBFztLlBEAtlSnuhNiWRhdwHYP20xBiUCDdzI4pQjBEQSi4bR7TvzwzzMdw5vxnK4RXE9pNsxhw3iwQe/Hp69OywfVEZXgFVq3rNHdgXlI71tPYlGVVde7p8APR5aNpSNGiN7unv34Wvfe+CMi8mstFCR4DIPHY
 K/UrWqlV
 Nx/0DNJvVYaVzp52eSfhGQhNbY9wYSX14Q5PmgLo+PFPZs3vZJkTTzUaFVRYY5cWziK3hkB8JeSHxeAlRnYfxRgLJDQNPVibdYyb58iEsqgQnjoYMzIuUvmg7Aasfjkz5L416aCZQ3O5jflOuI0m6nXS1QyF1e8F5XQcWyEmlJx5bpV40KQe1fxF9jDBWKk5wVOc6wI7PNQ4q3FjNFZA/9psqnLJmB1hf1yzXwStJtPrUqH9pulNSb+Y3ePY3kGd+GF2B98/7FfIXjfnVPIqCo/pjyqGKydtb0IGN0WlzchH8h3QGI2OMGPykyRongqQqPneyK9Un9GDtqAKgKRRfpCL7JC8rApMaqJ3xaqFhGthFr31DbRxFRfkCHEoxNaeVVOm/HkZRHBaVTnl0XRE6JjsdpIrTyWKGk6d9gU3cOdxkaYU5L0Txz5WA1on5D1rpTKI/774pddhRWKK15q57wrwLCnL8WgfOxeCzPR2LdKdecP+3Ig9Ns2PEag==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> A seal added to a memfd after the memfd was preserved with a liveupdate
> session is accepted without any error, but the seal is silently gone once
> the kexec handover is over: the retrieved memfd no longer has it.

Thanks for catching this!

I think the right approach is that once a memfd is preserved, we should 
not allow altering most of its properties or performing most file 
operations, such as resizing and punching holes; adding seals should be 
disallowed as well.

There are many corner cases that become much easier if we consistently 
limit what can be done while a file is preserved (from 
LIVEUPDATE_SESSION_PRESERVE_FD until FINISH after kexec or cancel on 
unpreserve).

That also means the test doesn't need a new kexec selftest binary, we 
can add a non-kexec test case in liveupdate.c verifying that F_ADD_SEALS 
returns -EPERM while preserved and succeeds again after unpreserve.

-- 
Pasha


