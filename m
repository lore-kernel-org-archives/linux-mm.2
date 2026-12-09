Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8A3A1606A323
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:32:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YtRlTjZi
Received: by kanga.kvack.org (Postfix)
	id 623206B05B3; Wed,  9 Dec 2026 13:32:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5D33F6B05B5; Wed,  9 Dec 2026 13:32:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4C2846B05B6; Wed,  9 Dec 2026 13:32:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1CD876B05B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:32:57 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 6696A404E0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:32:56 +0000 (UTC)
X-FDA: 85525291152.25.D14A499
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf30.hostedemail.com (Postfix) with ESMTP id 312F580007
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:32:53 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=YtRlTjZi;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf30.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796841174;
	b=1lCNkGukylEuHbBxIVIIKpOL8cjVT1ArKrhrx7eRjq70NH3M4TlGH96N4XZ24hV95d3hx+
	hi+Blwj0fyvV+WIz0C0aelFrl0X951rVW5s0sTCsYaqjL6M1r+gEhB3Xkx30LwsHaFQ2WW
	5Z3kku0sWvIbm5M8snh4BhGJuayejks=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796841174;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9TYNdQ3QQ2B69/4hHV0iPBYdrmwTR4+ACI2CqgYKD5E=;
	b=5Q0mH+hcx+kQ1iz2hHn29qW9ssE382lvXsM7jtnqxEOPCEySSbK+9z6atxJ7h4dJlpzQXJ
	OUYPB7u2b98X5AJBvY+he3EC4RvvP5nD2vNXfYB7wv1jqVbaJuEhDGkAC3DFMHE0H/iQeL
	oHtQ8O4SRqmDrRcDAm1EuzHMPAC5oIM=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=YtRlTjZi;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf30.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=9TYNdQ3QQ2B69/4hHV0iPBYdrmwTR4+ACI2CqgYKD5E=; b=YtRlTjZiABibCzMkgXD2YsmNDz
	jHFg+ucGiF1ASu4E4n6SY2NmaWvwijRUr2qSgsFUxTzPn3P/5iufIeS7hW/cxnVVLRa/ynK4Ahekh
	dWle7wPFU0ti5/ArLtUzQBNeSXNgVMbnnLr8DDmiS85GYSgK8DzCGXGjb3dbS971wkIjrgDunyGye
	ufoIpv05eVXfa1Mqi4aAnT6pUtod78+b/seQGnbP+C6CCGrqzadLrZcRYWOOEkrXK/rFfPFxy/ije
	BIpp1CA/G6FMZV5cCB6bbeLzrZjzdNvzPeKfOw8IzJYfoXA1zJOHi0EcSqGh6nN1pz43DE2VH2j0z
	I9U4DcYA==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMT9-0000000CyIe-1rvH;
	Wed, 09 Dec 2026 18:32:47 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Hirotaka Yamagata <hiro@pisnp.net>
Cc: ljs@kernel.org,
	david@kernel.org,
	akpm@linux-foundation.org,
	linux-api@vger.kernel.org,
	chrisl@kernel.org,
	kasong@tencent.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	arnd@arndb.de,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	roman.gushchin@linux.dev,
	shakeel.butt@linux.dev,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-arch@vger.kernel.org,
	cgroups@vger.kernel.org,
	jstultz@google.com,
	minchan@kernel.org,
	raging@google.com,
	ishitatsuyuki@google.com,
	"Liam R. Howlett (Google)" <liam@infradead.org>
Subject: [RFC PATCH 0/5] mm/madvise: add MADV_UNFREE
Date: Wed,  9 Dec 2026 13:32:23 -0500
Message-ID: <20261209183228.1312235-1-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: xnu6955cbkq5z34pnnci33t89jop5dt5
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 312F580007
X-HE-Tag: 1796841173-29723
X-HE-Meta: U2FsdGVkX1+dv4ZJ6DbYTcms1RAUeJTv6a1Q+Y0wn/we01pkthBExrk6N1kfzY3Xu9gNAXtbl3mNFfjJ9oYQVo4xH6yvT2sVM30HWKnQZ+OOPZFtbu+LJ58V+l/OLDnh3O5jrJLbpAbwXkMNYsFaWoeuGrRYOJ4mCZTQt9lN7NNpNuXxxV2iQjdk23q8dyqGPOZNaPUC+qhAIDJ6pxqL16En5kOPjVoh9DuP8agLEB7+e90GsyxhHjOY7SHwTFZQF1/WKqtnrtQCvU49HlPsMa8OLBz3kMjI8nyFfU+7Bi/jOoorTI+gvUEOEBWN1TqN37J//75MQHTG1NnfJ2LlrcXxiyEEV9CAFcwmLEAziUOqm2xpoOUc7FSG1YVxNDqDJmGcMsNtGk7yka5dU217R2XUZev74jnqTZJ1tz/fpj7MjcNHs+I0AcHBCY010l9fBrDlJFHs110umqWDdlDCunAIpJzmhS/dh756UHMnFPt6ljkskvXAZZ4xXZlkgMRHQq3+GX+bZDSdUtOt5wk5rwWz8Im97vWdj+fP2qGR347S9RC2fz2nzBqAD6eKjlBj/J8e9kHM76bTGFThts7pALgzfgKMZTyM55+vMZqqsynbjLhKZjI6OT9UxbE100z6rtJoj+NLtxo4fLguT8grXjV+9x7k3YoZ/48BzqOYj+g9EZHyrfR2e6MPoDvJ9QPgh0+jzl+ZTZ2NQryjWx9/WcFvUk8GtZgdtfT4nnnMwK9RE9nq5D6t2Qm5SqxrWmdI5dsQ7DuP8kFbgBnAcWNSGO4oJHxIMmTpETXCgah3ITNW23uxIofRIT5QsFQOoYb91YujrJRTFm2ep78SaQgV6WLZGEH5na8NYUsg44Zzeo+NhvWH/1V67F0HAgVAraYnVycm+eS880RZKsJLEWp0OkH/T+HUk0G+nly+AbN0UvzRXkgy4PT97pvmbzS9sq72JS1kA2n7E6Wk7wksCJl
 U5j1YEDp
 8bvtMbeZMmqrEawKhCP9/qzaa0oB7SoQDbjLv9IElSTWuqrviYAoSdtYaw4VR9/+C3dnKG4quHl1/XUIyGL7qVDPHCYD0u9IXgqtixrVIJDL1rW5wVsp1WprxDszcIS55BgA+d3NaJbaCpKTtyc0hKJMw7bhD5Mx70DpvtMJBOzrQ+kjZeIeX/DGrWdYHUZut8euDLDRe6NmEpt5yPmaAAvOtUQYXUwz3hOxJM65hkW4wXEVeJch1ZXdTx+HIlpQE8aUlBtvUYbe9uHejo7cyigJgsurvhhZ82QAzAccW0auOf8n1toNQwaHgmZUbnke9qjxmZB3dSRd9vC+TWfDEdBYyJTblCVhjapvbpbrP+2uE64HGvoVEPJBbVBOsiFNcENpraDr9nTKcvDfAVohwj0KxvZPNqRZUjuvWriZuD15LAULdre1aPwCoDrakh2gUOx4xOQLPLsxQC3CSpHiM2BAxaJxs+PLfUyw309VBvkAwfqotUSw1SQ7p0PtsHKSEdm9JeJtkEZ/XU80=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The volatile ranges RFC [1] wants a cache to be able to give buffers up
to reclaim and take them back before use.  The replies pointed to
MAP_DROPPABLE, userfaultfd and MADV_FREE, but the only way to undo
MADV_FREE today is to write to every page.

This series adds MADV_UNFREE to keep whatever MADV_FREE has not freed
yet.  It marks the folios dirty, which reclaim already checks, so there
is no vma flag, no vma split or merge, no TLB flush and no change to
reclaim.  Pages that are already gone can be found with userfaultfd
missing faults.

Patch 4 keeps the per-vma lock for MADV_FREE and MADV_UNFREE on a
userfaultfd range, unless UFFD_FEATURE_EVENT_REMOVE is in use.

Patch 5 is an optimisation to skip the folio lock in MADV_FREE for
exclusive folios.  The race with reclaim needs a close look.

Without tests, this is 199 lines added across 9 files.  Volatile ranges
is 550 lines across 23 files.

Time in ns to give up and take back a buffer, with both in one kernel
(v7.3-rc1) on a 4 CPU VM, median of 3 runs:

                                 folios   volatile   MADV_UNFREE
  64K                                16       1035        481
  16M                              4096      18288      61266
  16M on 64K pages                  256          *      17139
  16M on 2M pages                     8          *        550
  64K, 3 threads in mmap/munmap      16      11981       1001
  same, userfaultfd registered       16      13211       1007

  * - not supported, volatile ranges only reclaims order-0 folios

Volatile ranges splits and merges the vma on each call and walks every
pte to take the buffer back.  MADV_UNFREE does work on the folios so
there is a per-folio cost, which is faster for small buffers, when the
mmap lock is contended, and on large folios.  It does not operate as
well on many small folios.

Reclaim and the fault path were not benchmarked.  Tested on x86_64.

madvise(2) still needs an entry.

[1] https://lore.kernel.org/linux-mm/20261130083407.2669584-1-hiro@pisnp.net/

Liam R. Howlett (Google) (5):
  mm/madvise: add MADV_UNFREE to keep what is left after MADV_FREE
  selftests/mm: add a test for MADV_UNFREE
  docs/proc: say what MADV_UNFREE does to LazyFree in smaps
  mm/madvise: keep the vma lock for MADV_FREE and MADV_UNFREE under
    userfaultfd
  mm/madvise: skip the folio lock for exclusive folios in MADV_FREE

 Documentation/filesystems/proc.rst            |   4 +-
 arch/alpha/include/uapi/asm/mman.h            |   1 +
 arch/mips/include/uapi/asm/mman.h             |   1 +
 arch/parisc/include/uapi/asm/mman.h           |   1 +
 arch/xtensa/include/uapi/asm/mman.h           |   1 +
 include/linux/userfaultfd_k.h                 |  18 ++
 include/uapi/asm-generic/mman-common.h        |   1 +
 mm/madvise.c                                  | 175 +++++++++-
 tools/include/uapi/asm-generic/mman-common.h  |   1 +
 tools/testing/selftests/mm/Makefile           |   2 +
 .../testing/selftests/mm/ksft_madv_unfree.sh  |   4 +
 tools/testing/selftests/mm/madv_unfree.c      | 303 ++++++++++++++++++
 tools/testing/selftests/mm/run_vmtests.sh     |   5 +
 13 files changed, 513 insertions(+), 4 deletions(-)
 create mode 100755 tools/testing/selftests/mm/ksft_madv_unfree.sh
 create mode 100644 tools/testing/selftests/mm/madv_unfree.c


base-commit: e685fdf67323bade713c5f81015eda5094b3261b
-- 
2.47.3


