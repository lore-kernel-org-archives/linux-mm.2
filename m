Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7F5D7606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 13:57:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=pJwJxauE
Received: by kanga.kvack.org (Postfix)
	id 6238C6B05BF; Thu, 17 Dec 2026 08:57:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5F9886B05C1; Thu, 17 Dec 2026 08:57:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 510756B05C2; Thu, 17 Dec 2026 08:57:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1EF796B05BF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:57:01 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 5C7A3802EC
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:57:00 +0000 (UTC)
X-FDA: 85553626200.29.CE06280
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf30.hostedemail.com (Postfix) with ESMTP id 54B6D80005
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:56:58 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=pJwJxauE;
	spf=pass (imf30.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797515818;
	b=QyyFfqIAv+rRXAAWFsBDZ3MYqcausj9sLTxWpuA4x8W9nCGa4rKYV0YjZB9J/3gtsmLiAs
	OMycuPm0XogEp+3z6enzLUJmxk94+BXznYl9W3nJeZpfSFfGl9mVZ+V5VW9vKATncUE7/w
	TP2WJTgC/4iD/P5gXvvTCR+H6B0UxQg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797515818;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=QghLxpH3XAswb6Ai80i0Mw0UJtIh54R+jqlNkjvmRuY=;
	b=cF323FuVGd37Rfyj1qDlhx/E4QMA76Q580PABTMcWWqVZ0mU/hmaHlXDo8MVVmC8X84jHl
	n/iKLGTflaXPHFxM2tqPc3q9M/IOu+9D4bCYXiJjls2ja+lUrDdwB+ACKDgCj0wf97b+CB
	kzECuN0D0ZSlnQ1ke5lSckhR240VbzE=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=pJwJxauE;
	spf=pass (imf30.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 91874143D;
	Thu, 17 Dec 2026 05:56:54 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B70BE3F632;
	Thu, 17 Dec 2026 05:56:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797515817; bh=iCE31XMqSei4UCfCN5q6wnLpsmAhaDWd+z7do6pgxoQ=;
	h=From:Subject:Date:To:Cc:From;
	b=pJwJxauEpj45aEtR8OlqWucFzmdqa1PL3oBkKwro9KzoxK8pMoYTJT0HA63tof1Av
	 NeJOOkTpCm167rV5hfwR9qYBdCI5Qi+I7JhiGiiS7ePf+TnaxfZAAdPfALMSWL9Xqv
	 eK0uu0W+ZkvUBjvRQmgoL9linxxmreQ1grJNXBnk=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Subject: [PATCH v3 0/5] mm: gup: handle fault retries in __mm_populate()
Date: Thu, 17 Dec 2026 13:56:41 +0000
Message-Id: <20261217-infinite_mm_populate-v3-0-240e400d76e4@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIABnqI2sC/4WOyw6CMBBFf4V0bc20tTxc+R/GkNKHTCKFFCQaw
 r9biFE36vJMcs6difQ2oO3JPplIsCP22PoIYpMQXSt/thRNZMKBp4wDo+gdehxs2TRl13bXixo
 sTU0qC1FAWkhDotoF6/C2Zo+nyDX2Qxvu68rIluuf4Mgo0Bw07FyWVZC7gwrNVrfNUn+q4odql
 HSs0roSir/U5ZORf6wz+JLgMWHzQnIBBjIj34l5nh/LZ5E4NAEAAA==
To: Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Peter Xu <peterx@redhat.com>, linux-mm@kvack.org, Jan Kara <jack@suse.cz>, 
 Josef Bacik <josef@toxicpanda.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>
Cc: David Hildenbrand <david@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Harrison Crosse <harrison@crosse.dev>, stable@vger.kernel.org, 
 Yeoreum Yun <yeoreum.yun@arm.com>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3096; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=iCE31XMqSei4UCfCN5q6wnLpsmAhaDWd+z7do6pgxoQ=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrI+ojZJuQozUFLxG/BdB1ljGteQRoFtK1vC+VX
 GCpMmrIygeJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCayPqIwAKCRBt1cPRWsUx
 MyNlDADYGTDjuGyQGqMDa9w0Rprm2GOphbaU3tT9OOHseZRgf7RZXD5DApsDUIXo2xlv8s0HAUz
 VP4OP4LE/PtdkvbxJM+u5qrqeMNmWgtmKikNAG2svoyn56QBr748lG1hIUfZbkwKb7f+cY1Wfa5
 0Erb0zUIzKTKe7mCXMquPKQnBl0aomGgd7sSmAh/CM53zoLcJ3dyvnX5oDfXFNkEuIreImxTr0N
 Ilbdm0IsOjkwSKmKVZRrr47ck8BcShEAfeXfpUauQ7G0MSUwYuI2TcF+uf+LCF/ucj8lI06cijh
 mpvbbq42rOoVvXsslQpcNvkp483JiCE2NY/srDq6uLseuPvAm7XEOXFggpm/t8b1zafS/D5foCN
 oD/A6JQZiaqk+/xy2gnpnmxU+mAcGD7XlkgKR7YfF3x951lrDLXGEvVVR5odhhbUTJlgIRGdkMn
 nVXObOjbk1OWGRLOpb79liQftX0D0WdfJTe/N7OeApv+lCkdztRY3iiGNONMgv9jkDjPs=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 54B6D80005
X-Rspam-User:
X-Stat-Signature: jm3a6yhkf45nifcrcygqiroy3su39rzk
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797515818-880163
X-HE-Meta: U2FsdGVkX18TaewOhRPruknQhR+qGCRmoRBZjLmiUvggltoVRXTYNAwRNwSnixal5zIYznu8WkxMj1isoLnpuAujSBXXGrZ9fkLCbVWSfZtwBbQBNnb/IkxD//jwH0oyroPRI/sUytzJXNcITWVVvqs9DBHu1v1H0ESnVI1RvHnohHo77cGQdrK1aOv5AuJj3DfVS+GhL2Pa4wSFaVdoF8aSbkqtmhHryr9TKgUTXGtBblppXm8FB+0Dt4aZYZZSyEfCAnzfJM9qUe8JgkTzOwNo6KZ2eGC/kxgtiOz5SwNrcR8KxssQZeGBqoQE4b0gXP7fR0NFsWIUXeHih39OeFOWVtijP2+yPMJpyznjsG4Wk35m2zV9B+km9d7Cz1VZHqXe5wGmXIqjwD+7Xxzz6Iud5LZ+RSRxhDO2/PCWBdV/InTxNfdApNnMs2X9zt0aT5/mcdPr7mo2fUnXykua5zj3s0h+vd9NqKrkO886LFZAaWMxIYtcuwvE0WdX5GXrSTvZbhx/hwYVKRqOjvyiFSOoHcOn4CWQNch0DIaXfLhHgUBtucpPSzFyiJAhIEpBe5KE81BgtcuYfXUVczNh46xgNzK9PHLirVMvK4H1a/grrwo+qgJrXCKAdosWpV5JaMSdPpmyC1jGiZtmXoTcCPaoBwOhCch4ZMCcoed19em5xZaJvVUPKsPF6YWJBkPbbJVfQvucOvCKOYDG618qftYIrI1ErKEg4SDVZhMZAfXPPNvexj29XNlVSiluHAgbQD0sQTUS4B5+nxDIiKs44TldXrxnvm5hzJOisGf38V93B8yhoT64zqUG3wAUe6sJlzNL9ZKDC0+PKCpWoJOMaKHUyPEAle5QtbsKU9NoQth0RNkfJHUR2JR0g1OlOAst5yt4o09kg1d8xyWxewkTTYLGMaH9mON2WVICIrRXkgmWp5DLqbLO3aTa38ugoVJYr7XgC0W5rcTSy+Jz/Ei
 nBZNT49G
 OZfJDEtpoLowgohDnNNxUuk9+KH+vqiRbWsW1cZbRbNCaEgkYFNV+xUMljd2NpnzNQ8KT49Z0fy8kFOsGbN9q6h6wo4O8VXioSHUfZ9JW4HG4qKYGH+7+ofPI/0n2lvAJ6vnGAAUmyqytGUTHkBV3SM0Zk3SdFnUTl6veHfGKbhFFZureLgseCq3J1LAXofhCXVPRDg7IVeiRiwO9/EyHOahC5GKNMOfwyvxvmwcUL0slBBaNxvKbQaFFFNrLt6mJNa253casNMDgyO09XerW58J4ItShN3sxuHjCiCTQCckdotPRb9G82qmxwIiOJhdJfzQNRW0CFDrb0KgH9A8MvXwJmeTKJINmIUgsvZjUO/FTu3NgJVbvtbYmXmXOaLdokOAUs8Bskbw5M2DIoAUXEpoz3hbILosHxfL81jtye9j7YaXzRLpWsywDkCQk+TjCtgzppIApxUk/iCKAZ7sBeX0X7PhOU75WiGt7YkLJYG7ksNuh8rspmx1ucrK8+XsNAMzFk59E2a7WeJyA0OTF56v2DMHo15qYA+xCSWUG0Jd1uqLaYK7OCQLsSU1xzpVhd3oxx0T1rDtbT86Myd3Dnmq1YeIdWD35dc3G/VXmzgkqlVfnigctjoJ/C0H8IzDlWUoynj9gX1cBE3t4KQx02M25xUHtdhcmP4nUxti4UsGonc2cDgX2RS8/qQMeVbLOJ4lUQ1ciPrVStSUta9QZ2kM++xGenGsAff2+s1HQ0hjZ9DX2kOcjpHkkelRkeo5q6fDwmkEILZGiUj1887dNgZaZOIu0tpOaybKPqbOPK7F+7Moy7tLhooJQzz9kqIH7uTt8mRvcjmxUxQn29jU+eND9nWtbAS2QLicHuu+jabgdrsopWSKkM0TTMLNR3EE5NNBT1RW0Q/SK+bH4vZzrNqOndKU9hmAAiD/ueTug5yeI4+E/vCoOvTpCqYnZcXQeuZRRf+hI3iObL0ELa9icJ7/zQ9d5
 o+XOPSxz
 HnB1i6bOpArYOTX93aAaQbLRCq8HYmnATeYALD9wu7yLFlFBMZuxfA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When populating a file mapping whose reads repeatedly fail,
 __mm_populate() can retry the same page indefinitely [1].

On the first fault, filemap_fault() may drop mmap_lock before reading
the page and return VM_FAULT_RETRY without reporting the read error.
__get_user_pages() then returns the number of pages processed, which
may be zero. However, __mm_populate() retries the faulting page without
FOLL_TRIED, allowing this sequence to repeat indefinitely.

Also, There is no need to drain at each VMA boundary while mmap_lock
remains held in __mm_populate(). The batches hold folio references,
and mlocked folios are marked PG_mlocked before being queued.
Therefore, let __mm_populate() call lru_add_drain().

This patch series addresses this problem including small cleanup and
based on mm-core/for-next

To: Jason Gunthorpe <jgg@ziepe.ca>
To: John Hubbard <jhubbard@nvidia.com>
To: Peter Xu <peterx@redhat.com>
To: linux-mm@kvack.org
To: Jan Kara <jack@suse.cz>
To: Josef Bacik <josef@toxicpanda.com>
To: Johannes Weiner <hannes@cmpxchg.org>
To: Lorenzo Stoakes <ljs@kernel.org>
To: Liam R. Howlett <liam@infradead.org>
To: Vlastimil Babka <vbabka@kernel.org>
To: Mike Rapoport <rppt@kernel.org>
To: Suren Baghdasaryan <surenb@google.com>
To: Michal Hocko <mhocko@suse.com>
To: Jann Horn <jannh@google.com>
To: Pedro Falcato <pfalcato@suse.de>
Cc: David Hildenbrand <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: Harrison Crosse <harrison@crosse.dev>

Link: [1] https://lore.kernel.org/all/20261118-mmpop-populate-v1-1-9c561d178d11@crosse.dev/
---
Changes in v3:
- add r-b tags.
- reparse commit message.
- move lru_add_drain() out of __populate_vma_page_range().
- Link to v2: https://lore.kernel.org/r/20261210-infinite_mm_populate-v2-0-e895230d07d5@arm.com

Changes in v2:
- fix modified vma case after unlocked.
- reparsing commit message.
- add missing testcase.
- Link to v1: https://lore.kernel.org/r/20261203-infinite_mm_populate-v1-0-da5f1bccb3a2@arm.com

---
Harrison Crosse (1):
      selftests/mm: add a test for populating a page that cannot be read

Yeoreum Yun (4):
      mm: gup: handle fault retries in __mm_populate()
      mm: gup: remove unused argument in populate_vma_page_range()
      mm: gup: make mmap_lock acquisition in __mm_populate() killable
      mm: gup: move LRU draining out of __populate_vma_page_range()

 mm/gup.c                                  |  50 +++-
 mm/internal.h                             |   2 +-
 mm/mmap.c                                 |   4 +-
 mm/mprotect.c                             |   2 +-
 tools/testing/selftests/mm/Makefile       |   1 +
 tools/testing/selftests/mm/config         |   1 +
 tools/testing/selftests/mm/populate_eio.c | 412 ++++++++++++++++++++++++++++++
 tools/testing/selftests/mm/run_vmtests.sh |   1 +
 8 files changed, 460 insertions(+), 13 deletions(-)
---
base-commit: 315da16fd4ae9b962979eb9909a241b5381886dd
change-id: 20261201-infinite_mm_populate-6d659390695d

Best regards,
-- 
Sincerely,
Yeoreum Yun


