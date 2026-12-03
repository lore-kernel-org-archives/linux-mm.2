Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 125F2606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 13:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FW19n40n
Received: by kanga.kvack.org (Postfix)
	id E1B026B05B8; Thu,  3 Dec 2026 08:49:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DA7606B05BC; Thu,  3 Dec 2026 08:49:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CBB936B05BD; Thu,  3 Dec 2026 08:49:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A7F176B05B8
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:49:51 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 3E796A06ED
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:49:51 +0000 (UTC)
X-FDA: 85502804982.23.C117296
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id C12A220007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:49:49 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FW19n40n;
	spf=pass (imf31.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796305789;
	b=57vs+ahf4ENchD8gBa6WYZ5wsdubW6HEyzOV+hsWpG40+I+mKQCqbFgkIF5MtaPCd4YBcj
	ybT4bGfbN2lzm7OIVj5x7UMMt05E2a/H7uNN09Dp+BGyRHY0vMv4pp/UkoQgTU+VI6W61c
	kibajaZpdi/eq8VfxZAwF71CoggVTqU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796305789;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=MmpUA/7ie1Ti0rW9653F2BmS/BAVtiWczx6VHPJ6qS4=;
	b=7f5BN6faMUaPfKHiGlnLS98NN+v4gDdSMeQOWJfP2Zm1gygGDV6tJ+8zNs+EZ+kD8gQhzl
	2ovvASlsryHIPcvd+3+ABprroTUpgg99iTg/HR9BRnW6j54ZgBN+h8gsGfYrjWNDyw41pj
	u5xkhpEvUTeSv9kulZHAAz2x1N8AtSI=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FW19n40n;
	spf=pass (imf31.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0561243D92;
	Thu,  3 Dec 2026 13:49:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A955B1F000C1;
	Thu,  3 Dec 2026 13:49:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305788;
	bh=MmpUA/7ie1Ti0rW9653F2BmS/BAVtiWczx6VHPJ6qS4=;
	h=From:To:Cc:Subject:Date;
	b=FW19n40n3PWIGZTOqvjFDcsAINg43SLebeIZFvoKRl96iRGsbzzVJWKsbgSVA3MAP
	 VsdXqEMxhToXzKihZ/wfSMjqqPKrWAvQ531b6EiHyJ0WzujFAsfNGyVEUhOXPdhnSW
	 4Fr1NgX382aF4bj0o6xeaViq1Qr5/yRUqSJYVKphellrUcYw/DaF2jp7+qFMaKDfJI
	 Vix2n4c7g4HdsxeKq0qhK97sSKbj3kXilKfZKt4OXT7IdDePxW0w2gE7XZjwiWHBgm
	 iiep/gw7GPOvbUwClIwTR0YZOd92BSIiHDvj2YN2slWctQXWSavzb5PPldnCmNqrBr
	 pEhx14Ss+y2ZA==
From: "Harry Yoo (Meta)" <harry@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: kernel-team@meta.com,
	Vlastimil Babka <vbabka@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	linux-mm@kvack.org,
	LKML <linux-kernel@vger.kernel.org>,
	Zhan Xusheng <zhanxusheng@xiaomi.com>,
	Uladzislau Rezki <urezki@gmail.com>
Subject: [GIT PULL] slab fixes for 7.4-rc6
Date: Thu,  3 Dec 2026 13:49:41 +0000
Message-ID: <20261203134945.222052-1-harry@kernel.org>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 9gwyqdy6y3nfrqpaida1eqjhmnsrppmc
X-Rspamd-Queue-Id: C12A220007
X-HE-Tag: 1796305789-804282
X-HE-Meta: U2FsdGVkX1/+DM9jn4DLV5QJALSpGYQ4lSkqxw8DeUZfEsdZd0OsNx07dJNTVAaCeGnBw9pBPqEEzdaJUwdcUB02QFueG5PiUKmbiRqSKqkHA9Cyedac/geGTDfe5AwIskvDCGxhuuZYuo1a8Xe1yGQ10/spV5Q0pO6jwVN+MKnD2FIA1tXhkEHWLzR/dlAFToN3ZT62CKIr6ykdWdtgJJCYrMBMeOYiXrO/CxFCTgbeC5OjX0p/yCarHNiV/wKvVVVK4dOlRtmNkYVl/jyBJrm3mv3Rm9P4Fgaw0qfSQXKLaYFtOjd+OCLO8me8XDk7V15WlO/0LG/yXIU7BTHSi4shuoJ+pmshFJZ0snUBMS++MNh3Y3wQOMWxNaJhoTJedez1ULo08pEwiE5XJLAjbBUyLfjhU3NUFVd1jETl76NmU/Mn0aLzVgOevpqIphw7lt6Hejo3xlNE+xVzLqYDjRYsQs0t5vaMI8R2aRcsC26QcNSMOkVnMP8BoqhdzpGFRDxLjwzxMP/KTeyOkm77RkD+a3aNev7dMntJu9mKgTEOz8EKXtC0gIrgO+qWxh3m7dP8boKdEasXdrnt0je5dHYsSQr1ulNAxg/thN2zCxy93lhWe5+4sTpD1QkOXX4lDSbDWJW22oJOI/qKoSNDYMbP2gm1TeqOiO9+cvMLE7MCfqcm9Y03KEfUmsL2WZlFjzGv+Ri7NTKfMZCY9mfFCsByOTk8ISPDj2nzfO8XYfRq0x+/+b3G2OJPyBdfSwYdq1m/7dAH829cgNAAPI7pNYsR51yqT9kL78m1NV4MCms736Ih3lETa6Rl9IxD0OoCKp6FFDBgy8+OlPJZsGiFNnhSnzSW286h28Fq9rqXB82IdiYBGVh8EHkjUfB2oJPqfgVU4BzRnhZayryGNJoo3WSzgr9nSJVQOthV6/xXnA8VBZ6sY2JrAKtbIfPUYdHFk1mo+YGl1E73DQDSAeR
 szZtu9/v
 XpZlkwGwlbAAw0aHN7Vl0/3JGviq1sSUWWZEgrf1rlbfEtk2wakg1ykAr2nlQgldje5E8M2KMjNgVkhiE/ulX4jDjtXLqrnCOXhm0qYoBiYn/x9Tx61xUIdhOLr4QDipqx/gSOHH69yKE+nsNWPEAgXQk8AUJMWyCSmHdeG0zIDNXdUtZ92/kUJ5cJ63lFQeuJHb2EdbXuYxkJqqrrpW7+Zbahj/c39PMcyiOzqiptodms/Tw6kJSgTNCZ13or8SPkSZdgFxski25AtHLZdoHYhWDa/RJMCfxpiNObowA7vHnSYOYV1Rx/fYGNzPRdzNzvfOvJLdlgFYPDnbXjuVfZhgF/djzJtz6z/jKAM2c/0OTuHWFMo+fJ7J04Uuxtd5HyILq1qYe4iA1fZvm1fyUJFEJwl5TiRC1PyZwvrTPSU7J+bP+2nzO874gZnBQ2l0mQfEhPSCOSxgCMJj1g/xPXDU55Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

please pull the latest slab fixes from:

  git://git.kernel.org/pub/scm/linux/kernel/git/mm/slab.git tags/slab-for-7.4-rc6

Thanks,
Harry

======================================

- Stable fix for the kvfree_rcu boot parameters rcutree.rcu_min_cached_objs
  and rcutree.rcu_delay_page_cache_fill_msec being silently ignored since
  kvfree_rcu() moved from RCU to slab in 6.14. (Zhan Xusheng)

- Stable fix for a possible deadlock in kvfree_rcu() under memory pressure
  when rcutree.rcu_delay_page_cache_fill_msec is set to 0. The minimum is
  now 1 ms. (Zhan Xusheng)

----------------------------------------------------------------
The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/mm/slab.git tags/slab-for-7.4-rc6

for you to fetch changes up to 0983f88e2d6d734dc35cd9ba4f4c3b4082555024:

  mm/slab: don't queue the page cache work under krcp->lock (2026-11-23 14:12:59 +0000)

----------------------------------------------------------------
slab changes for 7.4-rc6

----------------------------------------------------------------
Zhan Xusheng (2):
      mm/slab: restore the rcutree. prefix of the kvfree_rcu parameters
      mm/slab: don't queue the page cache work under krcp->lock

 Documentation/admin-guide/kernel-parameters.txt |  2 +-
 mm/slab_common.c                                | 10 +++++++---
 2 files changed, 8 insertions(+), 4 deletions(-)

