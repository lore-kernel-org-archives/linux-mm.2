Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3AE98606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 19:29:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b=eV++dIBY
Received: by kanga.kvack.org (Postfix)
	id 614676B05B0; Mon,  7 Dec 2026 14:29:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5ECF46B05B2; Mon,  7 Dec 2026 14:29:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 52BDF6B05BC; Mon,  7 Dec 2026 14:29:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 32ED66B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:29:00 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id BABBD80AB4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:28:59 +0000 (UTC)
X-FDA: 85518174798.02.ABEF675
Received: from mailout-l3b-97.contactoffice.com (mailout-l3b-97.contactoffice.com [212.3.242.97])
	by imf29.hostedemail.com (Postfix) with ESMTP id F10AF120005
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:28:57 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=mailfence.com header.s=20240605-akrp header.b=eV++dIBY;
	dmarc=pass (policy=reject) header.from=mailfence.com;
	spf=pass (imf29.hostedemail.com: domain of brianwitte@mailfence.com designates 212.3.242.97 as permitted sender) smtp.mailfrom=brianwitte@mailfence.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796671738;
	b=zQ4YOTcUOdKgyVpr3HygoCoKA7XD5O9gCKAx38LWDQjWdndyIwTuNZGbFp0ScWCOFB9kQ1
	dQLszYFxCU6qzNqIzTfiDdlwQzqm4fwYzlBgNt62rP29iUK6tTjyt6UaQFdvNpdbuNOufH
	NgsFQDAnqjq3P/5Aste+V2OCm6yCfhA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796671738;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EQ/OB7qJ4AwNdzlmV1tLj8XuVzCnABXIf1FAzLlH17I=;
	b=oLLU8Kubx+2DhMF4goMVaKv35IIz6OG/ZECoAibUZoPNkqzezB1MfNlr+cWveRYaInI2kH
	8h6X6NMSiPlwROTYUrgMJCL/4q1/gTthJRp9r7EKrOJ0KszlJemQ/x3sg2HQKevmkuzYdY
	ByhM/J7ii9sQABMv0L/mOWBZrWpBNtM=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=mailfence.com header.s=20240605-akrp header.b=eV++dIBY;
	dmarc=pass (policy=reject) header.from=mailfence.com;
	spf=pass (imf29.hostedemail.com: domain of brianwitte@mailfence.com designates 212.3.242.97 as permitted sender) smtp.mailfrom=brianwitte@mailfence.com
Received: from ichabod.co-bxl (ichabod.co-bxl [10.2.0.36])
	by mailout-l3b-97.contactoffice.com (Postfix) with ESMTP id DAC552680;
	Mon,  7 Dec 2026 20:28:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1796671731;
	s=20240605-akrp; d=mailfence.com; i=brianwitte@mailfence.com;
	h=Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:References:In-Reply-To:Message-ID:Cc:To:From:Date;
	bh=EQ/OB7qJ4AwNdzlmV1tLj8XuVzCnABXIf1FAzLlH17I=;
	b=eV++dIBYc6pFhfr7fu3Mmf6BS27WwKNGHjT4Wi9WySEJLpIE2adFKJkW4HsApWG0
	mya+YtSn/LVWn9TgC2IannPe6ZTPDGSvboGFT2Z32VNwh6Bp/k1hfr+Ses+dX+4GhYr
	YMdnSvhoMmSRG0LxKfXVT1XKN0LbEwm7R6FvZo72kvmtZTVvq+/BBdIyD+UmDvbefjC
	Le2GvBpgSvm9hQuzhT+E8vPd8LCZJCUltS84aAd4CLCSMAFhQdBWh0q9s3E3xhaubS3
	qRPiTQpD9xUa4jCiTS4ol7lha7LWttjXxOTKIqI/Q8a78RPIeZKIT6+FeU/y0EmgLSa
	ylc7Rq8g+w==
Date: Mon, 7 Dec 2026 20:28:51 +0100 (CET)
From: Brian Witte <brianwitte@mailfence.com>
To: Rik van Riel <riel@surriel.com>, Kees Cook <kees@kernel.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
	Lorenzo Stoakes <ljs@kernel.org>, Jann Horn <jannh@google.com>,
	Helge Deller <deller@gmx.de>, Justin Stitt <justinstitt@google.com>,
	Daniel Micay <danielmicay@gmail.com>, Shuah Khan <shuah@kernel.org>,
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Message-ID: <1622425111.17247.1796671731488@ichabod.co-bxl>
In-Reply-To: <04f31f21e9fe537a1c0ef9c637186fec803b2b2c.camel@surriel.com>
References: <20261023015345.1594514-1-brianwitte@mailfence.com> <20261023015345.1594514-3-brianwitte@mailfence.com> <04f31f21e9fe537a1c0ef9c637186fec803b2b2c.camel@surriel.com>
Subject: Re: [PATCH 2/2] selftests/exec: test the argument block's in-page
 offset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: ContactOffice Mail
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: qjkwa85guhn39g7id3yspftcx4kqg648
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: F10AF120005
X-HE-Tag: 1796671737-228905
X-HE-Meta: U2FsdGVkX18U3ezb8Vgqk7OIoJ/4xomofV9IALmqgEjWila1T99C8uMxTILXHdnTShk2C9Zzimm45NGWF06h2pPP9udinIrM0dWo7lQcaeLRP1d+WCgVkDuUHzUZhNLbG+MthX5VwACvApKH6c+r3JDpOAbXImEhWPmZgHh0RHh77CeHZmt+qq2OHK7YbQdvgo6+gozXXNmQVpo/fZVDzGDDvpis656Y9v/EwcyDfIxcUaj4mvWy7qTi/UqBGd0iT0t+aIfCG/+ucxcuevF8+XKcsG/8aRgd790O79bKMcCCCvv3uTYSoMb4TuYRkH5m04yR8HiHQlJXxNCBvjg2VzGA/lWny4j7YKMwbyaVTEjAE8icS8aCUZLcCs8SxKwganvZHcV3MBmJtg1w6obljKQXHsNrYaiin3ZkOz3OGMzFuzDIBlmxpL65i8/v9AsZS5xJJM54klaeU2/K9ymMTKPHDHNuiNp9mQ4avtBuEm9zhm1r5sd8pqaJZNwMNI6bUjcEWQH8X3RMyNgR6fLaPxZ4crNToHjw/D0G5gCbGWQFzEsbgyxTj/yxjwP6thWpdDf3CICa0CYfRIh/ss5mwoe9XaeOEo8VV9+yZUCh4fbo8ktC0+LXRrc+lxifWyCQtEGOZXOctRacnM4N7Bq3ennxjqJoIWCqIR7UIQ/LIbPdb4tv/r/IOCgIz3mwfDfoSNo0bb1ncDMbrZewHyDTkWXHeUY7jD5u6kV0lW3TScZsmALA/BAJbpXvLV0pV/Y9r6Wv5bBY+miH0KuaaOuKw4NRccXuI+WGj2+M6M7RL1lAJQx1UyjJzpMftHhCR927E2a0mphzCj8P2FcZ1VDv2WLzznmdVmm6uXkpGVo2UJZx8G98zu35j/qqXnygkbFepcuhiai9oGdM6IIR0mK8HBkMSQ54FrTfT7RxuG4CBmw9ONRpguo741j+Nxrs2BRR1XKVPzPFuNtAMh+57pq
 1RWaY6n3
 pTIBfw8vSVCEiTElKR+X89rfdFwjfnRAAlb11QQkAgbkyiKr1f8Be3ZoPX2a1R/wwzn5UiB4Aw4tFDVPnZo8ZRhj3blZUSNbPSs01EEJWg+2AQjZqEGk5Pu24GsUNUcYG29wsSJNS8NetUwO2HelCPBQPnuOpy6QFgCzAABNQv8EiYPSzdy8LE7LUN8YlX5Px7LWfm4j/fzq73fK/Ig7sAH7z9WPUO3ChBCKfQg7NVKh9gW0VNl5iPm2ytgK+sJRybCU2x06qeKLa3RAPywwuXTuCXNQw3hSHeIE/NoFe4QNANzPyZYO+gSile8kb/j4t7Eg8v94+xUq3fBuoGPliwH8scRu07NljN+q3Y148HC36/pKiIL1ZXoDaxsn9dQeSNUvWrswMGkbW4/zk4SrgS6IPTxi9tTzSh0GodF9TkldvR5zDphTnSC6OSaNO1dsmqq7tADZ4ZGFaLGm0lDpB80juMA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2026-12-02, Rik van Riel wrote:
> Can you re-send the series with this test
> replaced with a generic address randomization
> test?

Thanks for the review. Yes, I'll do that in v2. The helper will
report where its executable, ld.so and heap were mapped, and the full
address of argv[0]. The test will check each of these separately,
with the argument block's page and its in-page offset as two checks.
The helper will be built as PIE, and the heap check will skip unless
randomize_va_space is 2.

I'd like to keep the set-id, no_new_privs and user namespace cases,
since they cover the checks patch 1 repeats from bprm_fill_uid().

> Also, if someone runs all tests on a kernel
> without address randomization enabled, should
> the test return an error, or should it just
> skip?

Skip. When randomize_va_space is 0, the cases that expect
randomization already skip, and the ones that expect fixed addresses
still run. v1 would wrongly fail if it inherited ADDR_NO_RANDOMIZE,
though, e.g. under setarch -R. In v2 the child will clear the flag
before each exec.

Brian

