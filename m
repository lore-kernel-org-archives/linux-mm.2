Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8555F606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 19:37:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=BSD7Y4zQ
Received: by kanga.kvack.org (Postfix)
	id 6404E6B05C3; Wed,  9 Dec 2026 14:37:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5F10E6B05C4; Wed,  9 Dec 2026 14:37:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 507056B05C5; Wed,  9 Dec 2026 14:37:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 2BA1B6B05C3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:37:45 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 987A1C0551
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:37:44 +0000 (UTC)
X-FDA: 85525454448.27.CE972FB
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	by imf26.hostedemail.com (Postfix) with ESMTP id B0DB0140004
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:37:42 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=BSD7Y4zQ;
	spf=pass (imf26.hostedemail.com: domain of cascardo@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=cascardo@igalia.com;
	dmarc=pass (policy=none) header.from=igalia.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796845063;
	b=psSegrhx2YFMSFUArH5sSpRfnCIqN2ZEs1oBkgeq1ddgZRh3tk8MwXKLvkDGqzRyjvKNKx
	ElUsIVADjDFarGbRWe6HQoA080attsSLVH34xxH5bCsAKZup6zQo0mu+ioEzRqtvUUhNME
	A6rfQeIkx9GhT8ZFSgjHo+xCEjpac/Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796845063;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=skBZ+oRCYh0tBgADb2/tvMI69V18ylSHNaFN/yHCbu4=;
	b=z5gypaZygdIoxzpHRcL7J7IgOxp2Sd1z/Lx9DlY/Z96UZ3wXB0B/3McxAusZ5h1KrjLZYG
	tlgSjNWtigRJKRag61/7D/l0Zf/JCR7+jTy4O/y/fnY2Nmm2A/3Hs/tdr1ZQBo6as9fWDX
	+wVZ5cvZ9mOHituw36gCtMsxrr3EOj8=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=BSD7Y4zQ;
	spf=pass (imf26.hostedemail.com: domain of cascardo@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=cascardo@igalia.com;
	dmarc=pass (policy=none) header.from=igalia.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Message-Id:Date:Subject:From:From:Reply-To;
	bh=skBZ+oRCYh0tBgADb2/tvMI69V18ylSHNaFN/yHCbu4=; t=1796845062; x=2112205062; 
	b=BSD7Y4zQ1Xfj7RnuoHzGYAFg2qf4oN7xCFx8XRBZdm8gyo+oGwzIu6jXauk8V+h9Lf/sfYDubIR
	mlDKcW09TMADSpA3KzpmMPQ7k2xxNpdbiFDNtkF4tm53y0i8CT8yr217U0GAE5+IMx5c/PcZRqlIK
	yewlN0ghfOr3/ADNUzDb3WKJcGSUrXeaDbtT6XuC3j8C8GrNl/nvmPcdnApJx/PWYwQUT+PEJQ4Wm
	Wf9RDfLGmePS4jXHktRNZbwpGbammtrDJKcJ22kPluZRPYVLKoybL5poxVBcp6hTbTx28l3Vz3fnr
	sV47NUPmn+MRyos1Act4X+lnmH21Eu66nSjw==;
Received: from 179-125-72-1-dinamico.pombonet.net.br ([179.125.72.1] helo=[127.0.0.1])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <cascardo@igalia.com>)
	id 1xbNTt-000000045Q8-2Ss8;
	Wed, 09 Dec 2026 20:37:37 +0100
From: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
Subject: [PATCH 0/2] mm: swap: fix use of orders when allocating a swap
 folio
Date: Wed, 09 Dec 2026 16:36:24 -0300
Message-Id: <20261209-mthp_orders_below_swapfile_cluster-v1-0-09af9127b2fd@igalia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAMWtGWsC/yXNQQ7CIBBA0as0s5aEImL0KqYhLUwtBguZodak6
 d1FXb7N/xswUkCGa7MB4StwSHNFe2jATf18RxF8NSipTKvkRTzLlG0ij8R2wJhWy2ufxxDRurh
 wQRLotTlJfz4araGGMuEY3r/Jrfubl+GBrnzLsO8fwfAerIYAAAA=
X-Change-ID: 20261209-mthp_orders_below_swapfile_cluster-ed4650d73644
To: Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
 Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
 Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
 Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Chuanhua Han <hanchuanhua@oppo.com>
Cc: linux-mm@kvack.org, Thadeu Lima de Souza Cascardo <cascardo@igalia.com>, 
 kernel-dev@igalia.com
X-Mailer: b4 0.17-dev-04696
X-Stat-Signature: atxr8kxw47rw3wftgkmjknwptwe7g7os
X-Rspam-User:
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: B0DB0140004
X-Rspamd-Server: rspam01
X-HE-Tag: 1796845062-958724
X-HE-Meta: U2FsdGVkX18sxybQFAkCtsVU09sXwYbLzOb2It/vFB3sw6eA2Y4syWrlhTKB4U02hoxZqNsjdBZEQ8oOwOXbVDW8RqEa/qatvlygXN+wVaUKzqNIgp3nV7VKyyLanbKbYsuzqTkELLeUy4k3IWyHIg+y6m0z6/O7U6eYXZIYxgB7j6sZaj7tBgE2tf2tNRzhiiJQlZOpdyqGo3gVzcIOENMe6Jj/PgWUunJ1iFYdV9bnM4inbTyDgfULUgEf4ug5cNfIOIPsPpKB5E4qshR+7bLvxPm+OtCIaHcPtBRICOrqZRP7f52Gdfl+aZIY1uSvjmMPn04urseGjmhG71VLvjhWkfkjPT+YwgvanoO0+4p0QY+xn2lAbI/xdWPo3F910DOLjqlpVcWuH/6KJ5/suGTnTk+L7a4Qme+KBupVw0u8hgJdmEnOygc8E6tGLV6f5D24ZNfOTEjjEcN0Xyg7NiOZsSjBjxrjSiR5ubTH3V94ce9RWquo1ZDOq0KLQtuwiZc9AETKq10/ulXnBgqysvNGJTz1rUya5L/b4jWJga0B48OOYIDiB9LJWr0ndZPiKAEroTL/vN5nDenTTttVYXtywCpqXfNQ7EBIz1zSiDdGTvEkoN6nsrmKDeu9yQ9DLbJRk/NDiOY9fpC0MsJhx4vlGLsF5Re2Yg/ZSAls8Hb8Dg4MRggkKT1BpybhubeTRD/0slhkEYy8ZEu6WSLCNcIAtjNJfvDHMfPq3gYrEXRikRgD9zR8MeH1TEA7CFCEhFEpVBP/fv+mDG/xlGINfAVgIdUgCJdPycFlvIYi+7jiqT6NOb6JrEPlkLLZ12CNUYunNF308REQ3N6f5JBp+7hnBJqBTk4yk3CTdvH32hPdjWGH1tAOUSK8WOrWpZHb3WyxGrCwRrABb4BsYLwX7X7AXOVuaD0r0eUjBDxieswQmAKa+tSpMQ1McUP/NGokro0jBvYbYDZVxWvfoed
 ubD7+EG+
 M6R1b5eNeUKJEukh1U1ZYW3TTDbiwvywTDgL2tpQsknY/EbtYRVY0UfQLVvco6cCIrLFjqh/tvJ7AcVFJZ9eP0RS4TYjuZG5ZIKuxAPBMR0Js9S+9YUyAaJ9PxnTzBxHwB1My4V4NFA1d+BPdSeX8d8IyrFUNgcOXOdVoDd3GeLdlP55ZXbCev/r3Q1SEfb7U4Qee02Zfac1TbEHcitpkRpAsW1TeBHjho8yzikKALmgX04vmkQ5CrccgRal9L7FsOQ1UT4dV87Ro9dBQUUi3HFeQipOA8n4kUAoHIrmHXyiIFYK0WZiZifgZ8NjFQprCDKsct3OAUdfnwuZQvr3rkpVGSReHiOa48aKJh/UXhn8MY62i7cu0LHd+aUZ3GOhl0l+DKMnJyS39z0nJvgAu4rw/WLNVjjf/kEr3s5chmGw0uRcPCkrCN4ZjwZ6QokIye4nM49WeO2z8kfA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On certain platforms, like 32-bit non-PAE x86, CONFIG_THP_SWAP is off
and PMDs may be larger than SWAPFILE_CLUSTER, leading to a WARNING and
an unresolved fault that will loop until the process is killed.

Signed-off-by: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
---
Thadeu Lima de Souza Cascardo (2):
      mm: swap: do not try to swapin folios larger than SWAPFILE_CLUSTER
      mm: swap: try lower orders at __swap_cache_alloc_folio

 mm/memory.c     | 2 +-
 mm/swap.h       | 7 +++++--
 mm/swap_state.c | 8 ++++++--
 3 files changed, 12 insertions(+), 5 deletions(-)
---
base-commit: f6a5c17d0693987097c986c7dfeacfa84df62879
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-new
change-id: 20261209-mthp_orders_below_swapfile_cluster-ed4650d73644

Best regards,
--  
Thadeu Lima de Souza Cascardo <cascardo@igalia.com>


