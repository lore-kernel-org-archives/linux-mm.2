Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A7080606A334
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 19:57:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMIpo9BZ
Received: by kanga.kvack.org (Postfix)
	id 988F26B00EF; Tue, 22 Dec 2026 14:57:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 93A866B05B0; Tue, 22 Dec 2026 14:57:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 877E86B05B1; Tue, 22 Dec 2026 14:57:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1E5886B00EF
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 14:57:51 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 9397C1A0444
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 19:57:50 +0000 (UTC)
X-FDA: 85572679500.01.1128280
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 262C2A001B
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 19:57:49 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZMIpo9BZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797969469;
	b=Lzrb1qSxX1zozQLv1PQE6DgwLHh3VAqOmlEm7ZYuKWIg68X4wfQBSQsL0kHWFdPYrUw+f8
	I1wR/YIN/Ap1CD56ytnv74NIiFk/dke374KJP3qupM1mI9K8csHtlixm6wycfVa2ILwiAq
	eVWYP/eTcOGGbYi737YeGt7hPBHCMCs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797969469;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=f+tyCwCelFOHqUY70XjoFgN4UGLVZCJtTU/8yrJV3kI=;
	b=nuoanY2Ikcfjy5c6upfFBw/tR9wXgkdYQuNmBvj0UIEWksG3KHZ+uT9UUQa3QxqMkl82p5
	d4uiVeSAvhetDMtFnrog/ijQ4utsNu84lEyVWsp3Oe17KfuDd58aTjEkLla7AqpIqJjPrh
	jOL/bIgjKo40dgjGKfhLPg0AxjNg/DY=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZMIpo9BZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6F09060098;
	Tue, 22 Dec 2026 19:57:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D5791F000D9;
	Tue, 22 Dec 2026 19:57:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797969468;
	bh=f+tyCwCelFOHqUY70XjoFgN4UGLVZCJtTU/8yrJV3kI=;
	h=From:To:Subject:Date;
	b=ZMIpo9BZ3l+lkk9PR4daDlryKK6JzGjlSJrm2FVnZK+egUBeaWHbpsBm2ckEvUR3n
	 fhmA2ZDNEknZPP6wVyUGqmmDf+a7cSH6YVQIo2RgJVt79VtgH8FhrV0CegKH3a/+9c
	 b1bEYTB1FrqoiQnGjL02yKamUswzGZ00/nvwafCsIO+ljUymXi9NUUSP5JVbhoT449
	 bGT60eURWgsNj0ULNykSz6eFD9W6gr7/nxOYwhn/PXer9VmyeeV2wJN9QjxruvVxD9
	 rQdOlaHMYC+IslrusLhE0XrWWQ0KmIZi23565u102J7IzsQMkLo85MagayspPvhfCA
	 ZEQkr4/wNYKFA==
From: Pasha Tatashin <tatashin@kernel.org>
To: rppt@kernel.org,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org,
	pratyush@kernel.org,
	baoquan.he@linux.dev,
	tatashin@kernel.org
Subject: [PATCH] MAINTAINERS: remove Andrew Morton from KDUMP and KEXEC
Date: Tue, 22 Dec 2026 14:57:45 -0500
Message-ID: <20261222195745.1699770-1-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: d58678sy6ok3yr6cosqud5mt8cd6us68
X-Spam-Status: No, score=-24.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 262C2A001B
X-Rspamd-Server: rspam07
X-HE-Tag: 1797969469-408405
X-HE-Meta: U2FsdGVkX1+e3ngkz5aoeo5MvG0G7aWrx6NwbIjGxzkDgQ2laPskkK1Mvoqdaqs/hrR1HGQBs9zYMTDid/5kvIu/vbCd6zOrSCRx51YrAuSPfVAijWq87wjKTpzz2CybFnuK/9vrvlGVjLLwmSqiaK5qQRn5pSFVmoCv/e9fmDhKevtb7J+X6n3NYu69fKjNeAONvcHIhKT8CFDyqbtyum+3g/Yq3nETEtRl8KD+k9hzFjV97FoScToXjWogxjPB4fRfkLjwFY95OYdojcbnGbb+4D+efYDmxJJxsnhX2wwYX1Z/cGSUOXdRNvRIm2ATf/z8+R2HwWhHFSdvZ5Q1cXah+z+40cfzguc/w1dr9G/LWU0+AQ+zp1g4vu4jK7+rDhKncomuO3uw2kiVn0TY3Pgjv2OGpgRBNtfsnNf2vuVEukOlAqDpTw+kCyDmRPomI/74VeSfaUS+FX6aeVbG7KpC8zZ1N9En6TR+S92GkX976KVOMDiK/XMlTFGfnExxQ6KaqDwABdBCOfQcx0JxB+JBMpesGRxoVW2SCuU7pWryiticc3OMtDlvX68NCB3cxa7UDHtbbqmuScZsRQF8NC0wJ7MYGSpUiAtd/pszkaDnSbX1hmNGQB1DaQIIaEgEv1yVVlm2MZciIJzxhautW5OZ5a0gfQmFxCn4ib0hosNrvb9Uxzl8Hlqj89T0lzekVBZ7YIi9aqT4j56txqM4vI2FL6oRTg2katPoHjG/X/iD9RT8MpG9XVwzmh3p7xkWBb4D6bsxaW6zhv7CIDJJvVZYk3AB9zgfmGXzOcxg422YY1VZLhg0nOO+NHC34rtL+2pJw2JN+qo3kbfQhcTTEOScaFvoabV8/J4rasGDVu5w6h19sgPORAuP/jF0Ikbc72CNpiNuqTsKHSEJxvmdkm7g/RVl71j7FaJEOUNz7Pc5McVvFClTd9x43aysCW7ynJGS43cfiTGHH0Sg+Z/
 Buwm3S7Y
 7qOhE+Zl/3SBQwxF+1k2mr+Gr+LRYicHZtcJq6G8lu42gq3HTwfPT82n1xtqhsTx3xitke7Op92jA0N70S9aR6Ia4ag7zZlPqkT76WJNLR5mrT0mHLKSgtYyttP08zaRKb1zpXSdGdVwKFQXn3gifVIpYiuVIxMrKnu04emZ/aqO34NsF8cR18vRx6CkjWAPDSfkKniR0W/23nHQkpmJSvM1LdAlww+pCog1OD7HTGqAAdbAhCgUAhGOJ0plM5tGGIC01RHBf1CizwAWcwrYLh7y7wSONItTR+Y5a/Ijb5DUeJbvQyFa+7cJqmnqwx4QLHXlcHFapJgm6Mrmn6ZkGMY09+UP6p7lYU3z8D7pAyDhO+OQfAYbVv9GrGLNf4O47/dMrS2SiMfQrymrdHSXn23jebIibL1tWB6LojUu36Fno9N3O/yHQUzDmMgKoWSXuaZnKfvt2GRN2CIID6nYEa3zckTfOhrNMo3pHIZypTQm5Zye4TgwIqbZtExIu2ZYeDMVkURYlJ4VSaF8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Kexec and kdump changes have been going through the dedicated liveupdate
tree (git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git)
for several cycles now.

Remove Andrew Morton from the KDUMP and KEXEC MAINTAINERS entries to
conclude the handover. Thanks to Andrew for maintaining kexec and kdump
and helping with the transition.

Acked-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 MAINTAINERS | 2 --
 1 file changed, 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index bbd8d7748bd7..bec10df2bb02 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14423,7 +14423,6 @@ F:	lib/Kconfig.kcsan
 F:	scripts/Makefile.kcsan
 
 KDUMP
-M:	Andrew Morton <akpm@linux-foundation.org>
 M:	Baoquan He <baoquan.he@linux.dev>
 M:	Mike Rapoport <rppt@kernel.org>
 M:	Pasha Tatashin <tatashin@kernel.org>
@@ -14772,7 +14771,6 @@ F:	include/linux/kernfs.h
 F:	tools/testing/selftests/filesystems/kernfs_test.c
 
 KEXEC
-M:	Andrew Morton <akpm@linux-foundation.org>
 M:	Baoquan He <baoquan.he@linux.dev>
 M:	Mike Rapoport <rppt@kernel.org>
 M:	Pasha Tatashin <tatashin@kernel.org>
-- 
2.98.0.rc2.307.g244b56dba8-goog


