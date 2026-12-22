Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E52CB606B391
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 16:11:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=uIc4YCjp
Received: by kanga.kvack.org (Postfix)
	id 67DC66B05B0; Tue, 22 Dec 2026 11:11:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 62E626B05B1; Tue, 22 Dec 2026 11:11:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 544046B05B2; Tue, 22 Dec 2026 11:11:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 300EC6B05B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:11:09 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 97A33160340
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:11:08 +0000 (UTC)
X-FDA: 85572108216.19.2A70A26
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf30.hostedemail.com (Postfix) with ESMTP id 9811080010
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:11:06 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=uIc4YCjp;
	spf=pass (imf30.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797955867;
	b=x1468OWKrAudY4s+iU+o5nD/v9AyVh5FyglnBo7cH97uSR/O8nHqwlTPCZlhhUxjN1N1s1
	ad/OI2jZ3S5SyLFQKyVblI7cr+R6BxMRz4+W5231RB/Ll6C3llckhX10mQU0g5X1qUrOXl
	khihAvlOMXxiTPyO7/W5vq9pwZ2xxGQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797955867;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=2dgXy80yfX+JIGxeBzIgUViqyNEZ3e17cWPjuIJn2U4=;
	b=71gwod96k4QOwZz8MqIVjHs2U8foxl48bIKn630ERbKfHoRK2dSw3TkaUpfkwSBvHIMXpZ
	B8abiyG/ASImyreqdOdOluqY9L+rKp8lP5pvcXIx5fktowInLUafpGiBas+BAeqSqbg0oa
	wct/ZvrtaoaqHtBLp2YHKX19dQess88=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=uIc4YCjp;
	spf=pass (imf30.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 90EF9152B;
	Tue, 22 Dec 2026 08:11:02 -0800 (PST)
Received: from gaia.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 7D69E3F628;
	Tue, 22 Dec 2026 08:11:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797955865; bh=TEaPTA71R//G4MFQXF3xqTDkABl+rL5Ej6DkR+culbY=;
	h=From:To:Cc:Subject:Date:From;
	b=uIc4YCjpoMStLk1bC5VIZrIq/MPWlQ4bh7yGKZomNOW5rsNr7I/AIhewQ0nAgKleU
	 PnzykaIjohfSLyDwsIzeydD8nDVOg6L3pb4kV/3vMRI9h6phUVlQQRrjn27DJvlwiv
	 mmpaye/Vn+o3qVVQI/fKWAS7E82RS+exs2Y9cByA=
From: Catalin Marinas <catalin.marinas@arm.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Weilin Tong <tongweilin@linux.alibaba.com>,
	Keqin Zhang <2024302183046@whu.edu.cn>,
	Breno Leitao <leitao@debian.org>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/5] mm: kmemleak: assorted fixes mostly from Sashiko reports
Date: Tue, 22 Dec 2026 16:10:51 +0000
Message-ID: <20261222161059.2390225-1-catalin.marinas@arm.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 9811080010
X-Rspam-User:
X-Stat-Signature: m78ynipp4b149wogcud8qxotc9fcu7a8
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797955866-35759
X-HE-Meta: U2FsdGVkX1+zQ9UjMikwtoX8zbWx7772FbAwKJeHDCl5WEB6xr0jjG79qGJ1iMBP2ZNMdOvT4pWPdmHCS5lN6Ldr2zX36J1RJY14/WlP7mp5dNFRUBPLJ8S+CXeRyOBSTixhgNvXarVeKyPELpQnDA9Qb/dNcrPML7TfpRls0QdeGgVa+hngcWsX8qClD0o+qwbkSvktMl1V3/ItezbJCToMFe+YYKtA3T0d5F+TrKGN2fu8OaP5tBfCGwTmGhFRGAnEdiZOOyEeiUIptsLQpDcBK3vT62mfZAiH2d188w9t380s1fkAJHIzuSzE8yV3NqFmi5DmpvPWMnCSHq2gKPfJtFveNRNcWX2drdsnP9WIwDmz+tWpYE+yANdJLPVloz99XInErBddRUTU5W/qBTwh+ct9zzdPlx2RVjPWRStiQaCeVBWCAZqIFmri3N1nsbz3evY3hIkelSLHCJczV+uG8bitWg/YAPPXAVbyE9C91X1yE/030aXpzR/MJHes+uGWK9g2ir+9/25R9ZVyf6obIaWBr7gSAksczHUzPJukevWkeD2VNnkyugl07oE4tFEHcBLGuIIc6npffc2xddQp/iOINfkHDa3itOeeq4pkpDPntDwBEjSRENBcp1+eBRe8tNjQmYlHkCJ4CcTYPxRslHXW/PB00Fcomp+BhL/InGOvv4svqaRoyN1IZlcDDs213xNwG3CsZJBBiiISaq+JeQT2QLzCNJCpG2DrDtnrc/MwRsOSQtB1knjcCx6OVclGUGML1XyOmlYJf0MzXY1nYgT7k1s7vsPWQWSJEIVLRmD8D5Tq7BQVSF/7rnJlMoESENpgR3SBtCQLFLSd2o62PT7ROclT4qH6T/O0G4Mq/mScpFMh6WNHo+P8us56U4NqvRPrIMaV5S/GEfS6LKNIvfu+KWwTAtx2tRS0lka4F1i6XuPV8/eHzTU9QNxopGXgF5RIQA4XeisWiRe
 TwgcpzPA
 MNlNF0SgKvV0ApTrTr6oU/ZDJdCZJB0QvuZa9qf76RlS4wd43zjyfPLyyfpncFIEhnJq0qcKnZVeK5gutrT2xBFtEO1LejgB4Bpv7Tcq7n6A9UjemypbKtnYvRD+XU8D0AFhQKTpsNcZqyy7yW2S/a/SBcy+hBtJHcDFbP7lEFY9oYsuwB1xPBhPBGSwh+CVLu3qbcAeRzIfo2SlwPXpgAelROstiLGuNKxRufBqg+btHW6uQvTrz6nhmdZJwmaD2ldD0LJZZofY7S2kV3HZm4aLhoCMI3xcR6SZo33jZ9fc0rhuVmG6iN6AYgAFpR/YNHXJ4/X3lrpI44b0wkuGiPPzg5AMAz8UdZbvKhC5uoC22JqrtZ6IKT2EgAB64xxA8EoW2eKawLhEMdcq+rPJ4sGYYf/1qLnR5KR6yjeX5U6D/FQih3ren065kVJGuWvcymPeBPew12jt/XuU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrew,

These are the kmemleak follow-ups mostly to Sashiko's reports and one
more finding that turned up during code analysis. They are based on
mm-new as they depend on Stefan's "mm: kmemleak: keep full physical
address for OBJECT_PHYS objects". Normally I would have sent them at
-rc1 but I keep getting patches from others trying to fix the Sashiko
reports, so I might as well post them now (feel free to queue them post
-rc1).

Patch 1 fixes a potential page fault during scanning after vrealloc()
shrinks an allocation with tag-based KASAN enabled. It affects 7.2
onwards (including the 7.3 LTS) but I left out the Cc stable as it
depends on object_tree_addr() from Stefan's patch: it would apply
cleanly but fail to build. I'll send a separate backport once it's
upstream.

The other patches fix races reported by Sashiko, mostly around disabling
kmemleak at runtime:

- Patch 2 fixes a deadlock between stopping the scan thread via debugfs
  and the scan thread waiting for scan_mutex. Keqin also reported this
  one [1].

- Patch 3 is Weilin's earlier patch [2] with a new commit log as it
  fixes a different race, with the readers of the debugfs file, when
  kmemleak is disabled before kmemleak_init().

- Patch 4 prevents the scan thread from being stopped twice or restarted
  after the disable-time cleanup. It depends on patch 2, otherwise it
  would deadlock.

- Patch 5 keeps tracking the partial frees until the scanning has
  stopped, otherwise the scan can fault on the pages freed by
  vrealloc().

I'm sure there will be more but I think these are the ones worth fixing.

LLM help, other than Sashiko (Claude, Codex): race analysis, testing,
code and commit log checks/suggestions, identifying the problem fixed by
patch 1.

[1] https://lore.kernel.org/r/179782980660.186134.4965535990944003511@whu.edu.cn
[2] https://lore.kernel.org/r/149d93f2cfe20d355f4d9882ce2bf99030217772.1793871596.git.tongweilin@linux.alibaba.com

Catalin Marinas (4):
  mm: kmemleak: ignore the KASAN tags when splitting an object
  mm: kmemleak: do not block the scan thread on scan_mutex
  mm: kmemleak: stop the scan thread with scan_mutex held
  mm: kmemleak: track partial frees until the scanning has stopped

Weilin Tong (1):
  mm: kmemleak: hold scan_mutex while freeing the kmemleak objects

 mm/kmemleak.c | 42 ++++++++++++++++++++++--------------------
 1 file changed, 22 insertions(+), 20 deletions(-)


