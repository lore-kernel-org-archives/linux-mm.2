Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D4C19606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 13:47:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FiWRyFOn
Received: by kanga.kvack.org (Postfix)
	id 0F7716B0608; Wed,  2 Dec 2026 08:47:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0CFAA6B060B; Wed,  2 Dec 2026 08:47:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F27C06B0629; Wed,  2 Dec 2026 08:47:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D3B756B0608
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:47:49 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 73B4B1C352C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:47:49 +0000 (UTC)
X-FDA: 85499171058.13.3363DC9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id CC71B40003
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:47:47 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FiWRyFOn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796219267;
	b=JDRwVcTsFOKfWrpS1sTYoEdy/YIMg5AOZVCcFcu8dasClkYAr6LEErUvnehn3gB9gkraLj
	Vu2mgPXUBkVNvY3wDYC0t2me9RdBYvmRXYxD2jhWcAMXYqTkPYMysvZUuWfF3vN1t/CKvt
	eAhFiaNECYB+RA07YGBDWszyj6rMSEU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796219267;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=95VIbZHyLuwANTgBguKt2axDyRHmGau28YR2WFurTgM=;
	b=4jOyTUDiWV2OExmWxG+IIAYF5frmnSwm2NzAxdI5CnM4or4LeIvgwWf0oWAHkgX3Kd6FsU
	52YsdUN7758vujje+CUMdwMpJnU2/7EKYmVXAJN+w3EEqdz//yzH+uMR199pLPb3u24K4F
	XbxD+q1Hyq70OWO1LFLYQA27v1rSnOY=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FiWRyFOn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 47980618E9;
	Wed,  2 Dec 2026 13:47:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F4981F000C1;
	Wed,  2 Dec 2026 13:47:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219267;
	bh=95VIbZHyLuwANTgBguKt2axDyRHmGau28YR2WFurTgM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FiWRyFOnSTcfdQ1L00JP5Tn0J4P2sWhNSFRZaAH9lINypD3Z7m9my6utrmdxIoJHc
	 l/qA5Su0Ksr0JuYxJbOP8RMDVpJkI/vqVkp6ZQob5Y0nmeXQ+aTLuGC1dcPU4djCYR
	 MSNdsDcQ1mSOdLKlWkt4/d8Xmx+yULbpeDbLncEs4wWP6p+RX2olVQ9RFgLXEpEsH1
	 R4+d7j0yARHGN+G9T8a55A4uKyavq7eIRgvZkReh+amCLZU4yKejic0cZDSATPF2Yd
	 VvAB0zbhluD6tNqKuOq6zelF1z2H7NztAegUgrsnzs0TbFh7fR+IMDqbdCBwdzNL3J
	 tE725pCL7WvMw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
To: Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	=?UTF-8?q?Cenk=20Y=C4=B1lmaz?= <cenk@deepfinresearch.com>,
	Zhang Peng <zippermonkey@icloud.com>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Mel Gorman <mgorman@suse.de>,
	Sasha Levin <sasha.levin@oracle.com>,
	Ingo Molnar <mingo@kernel.org>,
	Peter Xu <peterx@redhat.com>,
	Hugh Dickins <hughd@google.com>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Thomas Gleixner <tglx@kernel.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>
Cc: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/2] mm: fixes for stale TLB entries due to delayed/batched TLB flushes
Date: Wed,  2 Dec 2026 14:47:30 +0100
Message-ID: <179621924204.4848.13404106535733158639.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201-file_folio_flush-v2-0-994d587aec8e@kernel.org>
References: <20261201-file_folio_flush-v2-0-994d587aec8e@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Stat-Signature: arc4cugf4eyca5wxe9wkzkb5qwwkzcpk
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: CC71B40003
X-HE-Tag: 1796219267-604878
X-HE-Meta: U2FsdGVkX18h+Uil0w5q2y40WD4wCTLWAhC8eGP0mLKEaskncOniX5PgmKOlkZWixWbv/xKfq2Qpum4ESi1FKW0oSUZidLY9fFkoL2bKQfOZW8+q7PMCp5++qg94C5RAxGVR7qp5LUBxqwWlPIUJZ+1FFN9rr9iXbjiQdCztjMZhhrnRFCDKY/XTeJuLE99DB6r8hux6/GGE9GjlJbBSh6h1LlzzBBLOz5HroDfg0cuxOqN07c8B5ZNz6vz6FUd17fYEUL/KWg90Fi0JhjKtmT8ABkYsL+dQPyxpcuJMfEdY9Zv6HvTTikWq5wSzOf8HDzuPB1kfiwOQjWIKjhUNoKiHStTQt7M+GJOT7gNEikdbtCMNJZ6Y7zDKcCu42tuXzhLZaz0hX1Q/KuYEKec3E29uFQLdc3iSumQwDVUdpIIapqT2U21JLMzNrIGsNDavHUxSFbt7nghhd6whPqGMbzcUTEXL5MKAXfza1C8ZceXRd/Q1o6tM9aKPZUW0+sWciH3arQwSr0gKMFeiKKVH+xI0ueBHwLQQyKvW0dwf2LRcTAxXHhmJKbrwxc5C1VNesW8jU7B87kDf0GRbU9JK0/3RgQg8k08qmZ/Z4F8ts6MziWF4LBUXF/YNTIr0O7G9vegjW45sVD+N2TGKzPkW1Pp8BR6r5vynhVErMtswAUwZucYt6Hs8lzqAbRBtK6/PDlToVEhk4mOF4jAZ6qAwVM/GEGcO8CRfZwpjtEzLpxEeyRcr+uADgkIXAof70xhTO75RTYj3DpuykaBpj/L6DAFGcqd+na6jMyK17Dzcr867cyBMFgvLBcoaAswvuoI1pqIha7LTojgUpP4u+JKhFP6YOsT5KXWFEbSA0qMhow5dqHqhT86CTuOqAyla+FRHzk7GENS6Fv7FpWmmSwpA2TnpXbkfFxxhXwH0iNg9iwowTS+0C1R3oq1QB6YBvYrzC21kA6TfDkJGWQ+UxkN
 tKWHPtI8
 EZfttrmWJNJ0i2EEJhx7tsIjUO3zN9kFIElczv1SfjJddbVl5DyK+++nGpxSUtjxKGAo3IIhZAed62LZTuQFF7YvBh83hZxdV0Pw00XgS5xwhzLrja6uryalTSD6RMY46D2pfPRYw7GfFBcVM6N2b5lAzeqdN9lMao8WmzcHOAw0V0zJTpc5hB0LBTSSjxKMFwpc++hgXYN+MQrwKEjs3FbT/9e+cJYoGqXs9O0TQkHQ6GP5HFajOuPCRIELv8Jq5m/p8ElqDfgwAEq5tGbNtvPjDe4AI52OnvWBumfLfn5V6tOweOZD/LxpEbh8XThuf+us589Ea/NemRUD2BgShKH3wEDfS0M37x5/1JEe7pfw/pzWk9c9kkMfvMTEwLAvSlIZvxKL6wJKlJDT0bw8SPT9ewTL4SFzTwaS7+X8kmE+6O4cxcy6QIcN9nZxfKXSHa7yf+E9lvNAO63RZbegTYKfnrct1HgKvfCWMI8AO28hwcdp8g1iylPiItPxgEyImoCQsmJe0yb84ROv3dJq+wMhNWb1cln5rA4YF
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 17:25:04 +0100, David Hildenbrand (Arm) wrote:
> These are the two remaining fixes from v1, whereby we fix two stale TLB
> issues with TTU_BATCH_FLUSH during reclaim.
> 
> Patch #1: Don't defer TLB flushes when unmapping lazyfree folios. Handles
>           mapping a new anon folio after reclaim discarded a lazyfree folio
>           (do_anonymous_page(), migrate_vma_insert_page(), UFFDIO_COPY,
>           UFFDIO_MOVE).
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: for-next-fixes

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/2] mm/rmap: don't defer TLB flushes when unmapping lazyfree folios
      https://git.kernel.org/mm/core/c/1bde274f
[2/2] mm/vmscan: unlock unmapped folios only after the deferred TLB flush
      https://git.kernel.org/mm/core/c/aa304dfe

-- 
Cheers,

David

