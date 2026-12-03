Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 60669606A68B
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:25:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=C9yBK/Y8
Received: by kanga.kvack.org (Postfix)
	id 3AE366B05B9; Thu,  3 Dec 2026 10:25:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3857A6B05BB; Thu,  3 Dec 2026 10:25:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 29C096B05BC; Thu,  3 Dec 2026 10:25:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0C4906B05B9
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:25:23 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 1FDC180712
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:25:22 +0000 (UTC)
X-FDA: 85503045684.24.A330CBE
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf10.hostedemail.com (Postfix) with ESMTP id 49ADDC000C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:25:20 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="C9yBK/Y8";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf10.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796311520;
	b=Pvmqv+yebmn4qOaLy4R7dlCCTKV+/4UiHYWYCflD/H1YYbnG85kQ7cZVwu6Q98SBXI+ZzT
	4hAMT1mVSPAqfwZJhWRSqJQGwStT4zmg2IhEQxg3oXtsPcimr/1+Iog/C9ZM5XNYYhys0k
	ncgZCYOc4gU1mdJrI+RYWtGcd0gQNEc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796311520;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=fWuIfaizJNZr/QedEhuojpOVLh73J8wKCos5+2JtcJE=;
	b=DrxmoF4mDp+L8JgSgQTiZqvJTZDpfWny2vRWc2hjtji7A9kxoPyNiWIsSYdykTIUL1dFYV
	vwmZBg/usP8p6j0JeZXrtUhRX+5barRqA/1jY3pHt43c795zIkNRm6RO6EcUDyzjquK4Xi
	W2fULEwiyUJ4F53X4FL7vsSRAN1+8c0=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="C9yBK/Y8";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf10.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6518D497;
	Thu,  3 Dec 2026 07:25:16 -0800 (PST)
Received: from gaia.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 16CC63F7D8;
	Thu,  3 Dec 2026 07:25:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796311519; bh=/SiLibIbZSYGObEi5bQFz/znXQyv0U3/eisw0Suiivg=;
	h=From:To:Cc:Subject:Date:From;
	b=C9yBK/Y8+El2q7If55JxKz1fYrM2jAK1SlsKijp03yB6DNKCAsFmzo7AKrlHD1PlV
	 O91Q+RrQ//NTFGMuATUqaBb+MVQYlR5NpwYuu6h9jtsx4k93fmpQUqIFuR82Wmc5F2
	 4YMl1gpQaupZxXv60zKoyZKmmlJ5y54MhSX/FLIk=
From: Catalin Marinas <catalin.marinas@arm.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Weilin Tong <tongweilin@linux.alibaba.com>,
	Breno Leitao <leitao@debian.org>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] mm: kmemleak: fix the disable-time cleanup races
Date: Thu,  3 Dec 2026 15:25:11 +0000
Message-ID: <20261203152515.2270778-1-catalin.marinas@arm.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspamd-Queue-Id: 49ADDC000C
X-Stat-Signature: xhodabing5gqzw1bwre5qda4tp6jwozc
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796311520-135734
X-HE-Meta: U2FsdGVkX19dff7RdMlCOWF8Od74zzehrXr8p05tWS33f5H0qkqmixJz5mWooMEfPFUk7Pblnwtrewk0ZiVhnsfYaoYTuEQr9rH9+rxZUc8Q1WxuvBR0DZkwuI0jkyqQ/RlLuUMp3YozxaPX8RBNVwY72/FmAL1k3LUcwf9xAHWLZRqi+w+D1AOmo8Qh+fS0mHLMpIl6kHJNIUzX+jp7QD3PB9sPO9YbxYBqS9HpXcCfr0/ZgEThDSqvuPq5ei7r1QzxoYHFO400oE4/ocWDkrAc59bbI5kYN7WK5Zv5mqPot76eVvFoPYZHnKdl9cl7S4fQ8DsmNyrGeH6vh26Hzxa826hzkvNracUcxFX+xT6OCR4oCApAE1mklxHm4OLounlpBFdCBfaG5WyqMcFr1GabHrsXbkRjRxwNGet69WaNzAh6HAcLUQpnQFGl4LBsy3tkLaCHN72a0SS1lDljCmTSwqbJg5iVsylKU5NDv+2QLB2fSRT5vJa3HD1ZNA8QQPHqwZscV7n5CJgUMqn7vA60Hxz2EVHWy66qCk6mMA+rKam84dauAh0DY5Ycla76gTiLD91o6NSVOiKlT6gb14uCL9XsAsJB6wLxnj5mQuypiiL2z80X8uHlqraR6AoLxuLSobM5HvTefcQkyRpbN2ag5PmYf9cKHQCFyHkp4ms8wh65NGRQgIHNL4XVyu390ZDalHoicruduUoZFoC97Q84+mZGwAWVQoR4fWXijEzwOGAOB990rzQnHgHE1gqmHf/bo/meRLu2MBtHA12mqObTJqOfn7icnTvzh87g2CjzXhCAOzYrvFuU5PbgB77bzOgMFVgpLwGQ/x+lEIz++FbQ6lF48LV+/OBkjhYrvLKJKC4bKG0PVpqfc3GpnmggjaDPhKmtS9j6hyNPsUdHOkekPW09G3N7FY8qWdO4Yb1BXWA7N8DOY59soIf0/gOjARhTzmuNwxD4ZQ2ItOR
 IJXxXQj8
 2f+bPkf0sOuHnmy6j0VH7g1OUpO7PVpQ6iv6fxNl0ROP/MIO71qp4fdxwoFwuGcafs9Ly0/RGPLUP+VkEHhcv28whyARIjtt0zKlDdZHQMlqHxIjB675R1bstO6bTydlGIGY1nYNTshTTYhatsRwgQpg0czqbsS7CeTr4mwQ0aunXlt1CZmAMvmPWaBB0rPJM7271KS+guSQ1B2dMeaS+3LFCI4ze3NGxH8mPmJ7B+tghgSW3Bg3nlX1BvKWtHa1uSmDvKkpodh3uhr1LB3NbWtgzB+b2i+OBvnkHhvZzSsdHjCDbN89MIJLeY2AxUVUES67YtfJfj/RbnacpyMDiPKck/C0yh2O4oVl5CYqlozBm+QT/aYWX0T2VRtsMRUSuNq5HO8s7FEpo5ZVzC/AA4HEQwl0YUJo9/TDdL+tBkFD+2R7AVgFTIBuHIpCZh+nxeAfySN72c8xEFM5COLWCXHQyQWzLKqWWuLYGZhwYCu8DwYNYBWCV+mOrZd+1iEFEx7UNeU7gj5F39iE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrew,

Patch 1 here supersedes Weilin's "mm: kmemleak: serialize disable-time
cleanup" in mm-unstable, so I think we can drop that one. I reviewed it
but Sashiko found more problems in the area, so here's a more
comprehensive fix. If you'd rather keep it (it's harmless), I can rebase
on top. This series is based on v7.4-rc1.

When kmemleak is disabled at runtime, __kmemleak_do_cleanup() removes
the objects without kmemleak_lock. A "clear" written to debugfs can run
a second cleanup concurrently with cleanup_work's (reported by Weilin
[1]) and callbacks such as kmemleak_free() that passed their enabled
checks before the disable can still update the object tree and list
(reported by Sashiko [2]). Both corrupt the tree and list.

Patch 1 takes kmemleak_lock when removing each object in the cleanup,
covering both cases. Patch 2 skips the hex dump in the report once frees
are no longer tracked since the reported objects may have been freed.
Patch 3 annotates the lockless accesses to the enable flags for
completeness. I couldn't get KCSAN to trigger a warning.

Tested on arm64 under Qemu with KASAN. On v7.4-rc1, writing "off" and
then "clear" crashes reliably and patch 1 fixes it. The concurrent
callback race needed some delays inserted to trigger a KASAN
use-after-free in rb_erase() (also fixed by patch 1).

LLM help (Claude): race analysis, testing, code and commit log
checks/suggestions, identifying the hex dump problem fixed by patch 2.

[1] https://lore.kernel.org/r/149d93f2cfe20d355f4d9882ce2bf99030217772.1793871596.git.tongweilin@linux.alibaba.com
[2] https://sashiko.dev/#/bug/linux-d5496447-37ff-43f3-81ed-e1a5616df463

Catalin Marinas (3):
  mm: kmemleak: take kmemleak_lock in the disable-time object cleanup
  mm: kmemleak: do not hex dump objects once free tracking has stopped
  mm: kmemleak: annotate the lockless accesses to the enable flags

 mm/kmemleak.c | 73 +++++++++++++++++++++++++++++++--------------------
 1 file changed, 45 insertions(+), 28 deletions(-)


