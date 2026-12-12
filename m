Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AB5FB606A31D
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 00:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lhKj5htk
Received: by kanga.kvack.org (Postfix)
	id B0EA26B05B2; Fri, 11 Dec 2026 19:08:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ABFF76B05B3; Fri, 11 Dec 2026 19:08:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9D6D96B05B4; Fri, 11 Dec 2026 19:08:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 235A56B05B2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:08:04 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 9CA83A056A
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 00:08:03 +0000 (UTC)
X-FDA: 85533393246.04.08AC507
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by imf23.hostedemail.com (Postfix) with ESMTP id E9213140006
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 00:08:01 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=lhKj5htk;
	spf=pass (imf23.hostedemail.com: domain of 3YJAcawgKCFM43vB3Jv819916z.x97638FI-775Gvx5.9C1@flex--jiaqiyan.bounces.google.com designates 209.85.216.72 as permitted sender) smtp.mailfrom=3YJAcawgKCFM43vB3Jv819916z.x97638FI-775Gvx5.9C1@flex--jiaqiyan.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797034082;
	b=6GcaXUt3ToAekFQZOOwP0NDwofkgO2+BmD7UU9ZQXmWvT2zK7dBYbzlJlY4tRAdlHjj0Bh
	GLu+9ST8ReX6HVkTIjRFXmrC3PZ+lX+3aPM7/hTxTT7DZBflBPiJGgSmVI8M8cPCykluZl
	R15iUykCV3G26oEV0Sh/q6la1ImNdKY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797034082;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=wiX3/aMieY8nFRbGM3j+1Og6YROLTwec7tABPnZJXF0=;
	b=74hJXxHISS+zVP1sBaaRCSSWDZpU73EJEYTq+1uPWXumcIaHM2M8hcLLgtJvKu6NxXY3x7
	AmUBrUJAJwZyZJeDaCOZfFdkb/piAYPHQfRQ5uRbFJA5w9Hy2V38taw/Py1fgHeraXz7EU
	Gd8EbBJM5XdKtAGxuYDwhiveNE07Ax4=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=lhKj5htk;
	spf=pass (imf23.hostedemail.com: domain of 3YJAcawgKCFM43vB3Jv819916z.x97638FI-775Gvx5.9C1@flex--jiaqiyan.bounces.google.com designates 209.85.216.72 as permitted sender) smtp.mailfrom=3YJAcawgKCFM43vB3Jv819916z.x97638FI-775Gvx5.9C1@flex--jiaqiyan.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b427e5a37dso1405639a91.2
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:08:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797034081; x=1797638881; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wiX3/aMieY8nFRbGM3j+1Og6YROLTwec7tABPnZJXF0=;
        b=lhKj5htkT+NI3v8lT8BnPM7S/ZVM+mz8zjHWj5/Y91owZ8UdQn6Nquf3xxUTyxp6wI
         3jdh46mnSPs9zOqt0tNN2WE/Bzz0fboZT4j4tGvJyFkylJw+OVROk3XxRb/L2BYg1WFH
         TCa/Nx2tzPP2LH7nlaC9Dlwkc/dmmu82FBbHVfUplYkaix57kKwQgalXmPf8VGNEIku0
         YhXXUwn4F+8MXs5Bzi+ko3RzVt37Yy3Hndd4dRwHo/Fw5zrQgrdkdUVRS/9ARr7+CW4t
         1FncDe+784Yc2DGqvz52ZvDGhyD1xKSnaxs1LZpaCMm3uf3lAjvCNvtogNwJxKDwPC2K
         z0vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797034081; x=1797638881;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wiX3/aMieY8nFRbGM3j+1Og6YROLTwec7tABPnZJXF0=;
        b=F5MfFlwdgnL5S2Yx/6uI+DK4J3yt+qlTWb2ieLdTTnHuQ08DLZJD6s4GF9NFi8Nrju
         tu/LnCc/zGd7BO1jTHJyd3XAoGiBISJiNqe2rIBcUP+BhBn48WkKOY0z1X4SOoUOs9rs
         lxnoQFRM7IfE8VPdiL7qF2n7CvEuCDpNMKanWt0ElbayIoV6xM6MJL91RoWWLt9fDuEq
         aVaVbpzoGpJ7IIsPNdvNoaYkxcf6gDb39lEsFUFRq9NKPKKNf+iiW8alV1X+xqyQmL+Z
         zRL0C0Krq3luAVqIqJSVCYqPUCN3+dtVqzsnQcdUKnNLrt1OY+QIJl6kTpdiOK1Hms8n
         bEQQ==
X-Forwarded-Encrypted: i=1; AL+hErE0w2yFf2AV4Ds3HbrrDfW7lNHAEuNTRa6DIHtr0nWOFN0Oly8Eh5TI2bcvd/TULGYCkiE6UR6uPA==@kvack.org
X-Gm-Message-State: AB4q+uGT73tO7PZT0lV+e6aa4udl53sPT0hYB8/nMVK0Tfvb+r4/uA4c
	PhcoUj3OIP3q2fFiH0lI6gryGXcnqPJ2rt1Xn3U+P0YTs7af3nn1jXcOCY62T2XAm7tkg8WSh51
	Lp0ZkpODcqB2yhA==
X-Received: from pjje6.prod.google.com ([2002:a17:90a:6306:b0:3b4:119b:5835])
 (user=jiaqiyan job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:5690:b0:3b3:b417:607e with SMTP id 98e67ed59e1d1-3b8ba7d7237mr3585541a91.44.1797034080569;
 Fri, 11 Dec 2026 16:08:00 -0800 (PST)
Date: Sat, 12 Dec 2026 00:07:57 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212000759.1879770-1-jiaqiyan@google.com>
Subject: [PATCH v1 0/2] Buddy allocator rejects high-order folio with HWPoison page(s)
From: Jiaqi Yan <jiaqiyan@google.com>
To: David Hildenbrand <david@kernel.org>, Miaohe Lin <linmiaohe@huawei.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Matthew Wilcox <willy@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	David Rientjes <rientjes@google.com>, Jane Chu <jane.chu@oracle.com>, 
	William Roche <william.roche@oracle.com>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	James Houghton <jthoughton@google.com>, duenwen@google.com, boudewijn@delta-utec.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, Jiaqi Yan <jiaqiyan@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: fzr4hh95qqknzt58g358r4bgqaxm1qwm
X-Rspam-User:
X-Rspamd-Queue-Id: E9213140006
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-21.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797034081-808459
X-HE-Meta: U2FsdGVkX1+XPgvEFFTu3txhatig5IqHH1ZSS/IPxW8ENzHBdd5CiBV3DHCnLF2UpHWMzqp9ob7UmBvfcbVGgEsz1Oxg00fgw8a2Eak/E6cy/Kur909T1hhW+k6iab/L9bqFlsqagYQHmBwK7wEDmdJQZl0Z9tJTw6/jRgsBYuN/g/2bqaeAgG1r01l0/3mJB085BF6EohS4syaHMLyiHib3Fz4BN4a8Zcl2Qu33GCKf0z53iHS52JS956AR4QFWRRwJ6qnZaDjr/J0+ia4WHwKat303/l9foVV7T3EuQUutUk1ikTKd0PWdiOA/cjAFE7tsor7uq6fOHRiA7WCpLEopMpeaYtGIQi1dfUpWHlB/tprrdsyqaZDIckqqNWTA6vb1Mp0iCryFILkvtS007/53jrNslTP6q2pvx2lPQlWQVe9pbzvoTOO2k+PzFuf/+kjUk6sIQ2qCW0B2gvlVhoyeTIMTu+p8U0hTcBJq/AUusH67S4iRQHEFvTo+TpUZ3tuPXTpztjlGIAtwsWgVfgHrjJUohO7zsM+G0TAnf93z1EfjLDKUyaodx5ZGcwX+GY81B/jeJvTYMB1alEn2z7ShbTC0z72+OsMkSt8YqVzuKY5WHUNXFUn18X/rkyURKV02eyAUrdOl9cH6zBi5bEe/7Ko6BLaFPzVELm7YQ+qInuOBD5d54zPk1XyUYMzQi7fr8NjGFm0BMknyXqLkWpXTbzEbqy+E675f0alPBxjsfnEol8fEnASKHlIYQrC9Rx1A4FH7SG6zeoNkwXnaPQBviiD/WGnkvK0za7khm8eBzfhR0AM59S1SABo6pplWZH8q+d4F7l/p7GSg2aGohHLPjmOYcyf8e3pHgpIzaWZRvR2VeWeXw59dRy6LnYSfP8Vn21CePtwXXOY16JJYtnzBJufHpc6WiJUL07WFU2N6/ighyShDwLLESiBvS3tE061XCn9cW8I/+LObZwV
 5A/li9nX
 KWv+7g3OxOsNDU1cEv5v5nMPieaLN5ksyWGSO5c55oY8QGN0xEnVBZu33lqSeeqZDUp68IsIAJ/Bsc3HnGF60B/aYW3iLH8+BgqH4giXHCRZeMYqIWaIL7xfbggpN9aBEzsoLnY/dgK+S8xl/bjmv4HplITUWYGpLNrBZHzf8qO7uhWIw8Q7yn0eLdeWt564b+oZzcccaY2UH3MfzGcMvI9odod5PQB1p+SDQhk5dPVNSfBjaJZ4078nI2n6IbiaGVBb+zDxJmxKDBXjZp+bJxt4IYLlDa2IRaCgjLqj8iRDGWdHWna2LjFfiE6ewAWjzqXQ9rJ4MY/yJ4Pse7yKE3Ysmv2hXluPhuG4Xlfr4+HaK9O07EK8FaLvM4FjOcJEmB+Ksrtc3eujCIY62/LPOTPps3ZVgxTk4s3a+w2a5AMCdz9iBd9HXah2ximRWH+WrKCSw1LXess8C7VnCRfVMWtSnEFYPvQXJ3raV6GHyFJHWtUFZFVNTyrhL5ihfIunaZeJE/4dHUExEZWnus11x5x923HpR3rNm0qnMAWr8F/X7co6DRm8lh9AxARt4jd6xtMZqmNt50RE0QJZh0oelVsK1Xde+i9LVm+L7D5GI0jpmHGpXCXCow3/I7eJICfxRaOEJSnygKOcrjXW0AnS0GOwoN+kevjSFR5YlMFhLPy49zZ0WiF8h5EZeCUifRypx/lEhFUwcpUuWGPh2pEMNrxyhQENQ8/+Y0P6DaIz/pTAMZxU1mYmBsPLABgB9c5cS57Mvm1z7fgzNHZ3e+TlyXKxtQiFnVPJcFQ9AZOZXIWjBzUDYHPUDwmBZLsXtL2TzENdSxnNTX6VcTjA1vvK4N0ggy4VG8McDb7VHA0J0i+QHNZU/gdPpPJzU0mxTaPCvRkux
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a high-order folio is freed, __free_pages_prepare() only keeps an
order-0 HWPoison page out of the buddy allocator. A high-order folio
that has HWPoison pages goes to the buddy allocator as is, and its
HWPoison pages can be handed out again, to either the kernel or
userspace. This happens at least when:

- A HugeTLB folio with HWPoison pages is dissolved, either by
  memory_failure(), which then races to take the raw HWPoison page off
  the buddy allocator, or outside memory_failure(), e.g. when shrinking
  the HugeTLB pool, where nobody takes it off.

- A THP fails to be split by memory_failure() and is freed later, when
  its owners are gone.

This series is the fix part split out of "Only free healthy pages in
high-order folio" v7 [1], as suggested by David [2]: instead of freeing
the healthy pages of such a folio, keep the whole folio out of the
buddy allocator.

Patch 1 checks PageHWPoison() pages in the loop where
__free_pages_prepare() already checks every tail page of a high-order
folio, and if there is any, returns false after the folio's metadata
is reset, without sanitizing the pages. Since the raw HWPoison page of
a dissolved HugeTLB folio no longer reaches the buddy allocator,
memory_failure() reports MF_RECOVERED once dissolve_free_hugetlb_folio()
succeeds, instead of trying take_page_off_buddy() and reporting
MF_FAILED.

Patch 2 adds an anon_hugetlb testcase to selftests/mm/memory-failure,
which checks that MADV_HWPOISON recovers, and that the whole hugepage
leaves the HugeTLB pool without any of its pages reaching the buddy
allocator.

Intended leak
=============

Keeping the whole folio out of the buddy allocator leaks it: one memory
error now costs the whole folio, e.g. 1G for a 1G HugeTLB hugepage,
instead of one 4K page. This is intended. HugeTLB already leaks a
hugepage on purpose when its raw error pages are not reliably known
(raw_hwp_unreliable), and handing out a page with an uncorrectable
memory error, which may crash the kernel or corrupt user data, is much
worse than losing the memory. Recycling the healthy pages of such a
folio is left for future work on top of this series, reworking what
v7 [1] proposed.

HugeTLB pages from hugetlb_cma
==============================

This also applies to HugeTLB pages allocated from hugetlb_cma: they
are compound, so cma_release_frozen() frees them with
free_frozen_pages() as one high-order folio, and the whole folio is
kept out of the buddy allocator.

cma_release_frozen() still clears the whole range in the CMA bitmap,
as it does today when only the raw HWPoison page is taken off the
buddy allocator. hugetlb_cma only serves gigantic page allocations,
so the CMA range containing a HWPoison page was already unusable, and
still is with this series: a later cma_alloc() may pick the range,
but alloc_contig_frozen_range() fails in test_pages_isolated() with
-EBUSY, and cma_range_alloc() moves on to the next range. CMA never
hands out the HWPoison page or the leaked pages. The failed attempt
is actually cheaper than before: no page in the range can be in use,
so there is nothing to migrate, and
__test_page_isolated_in_pageblock() stops at the first pfn instead of
at the HWPoison page.

Similarly, cma_release_frozen() adds the whole range back to
cma->available_count, as /sys/kernel/mm/cma/<name>/available_pages.
The value is the same before and after this series, so the
"count > cma->available_count" early exit in cma_range_alloc()
behaves the same too. What changes is how far it is from the memory
that is actually free: for each HWPoison folio, it over-reports by
the number of HWPoison pages today, and by the whole folio
(262144 pages, i.e. 1G, for a 1G hugepage) with this series.
/proc/meminfo's CmaFree only counts pages in the buddy allocator,
so it remains accurate.

Known regression: memory hot-remove
===================================

Although simpler than [1], this series regresses offlining a memory block
that contains a HWPoison folio.

Today, the folio is freed to the buddy allocator, and either
memory_failure() takes the raw HWPoison page off it, or for a THP the
HWPoison page sits in a free buddy page. offline_pages() handles such
a block fine: start_isolate_page_range() and test_pages_isolated() treat
a HWPoison page as removable in PB_ISOLATE_MODE_MEM_OFFLINE, and
__offline_isolated_pages() skips it and takes the rest off the buddy
allocator.

With this series, the healthy pages of the leaked folio have a refcount
of 0, and are neither in the buddy allocator nor HWPoison. They pass
start_isolate_page_range() (a page with a refcount of 0 is considered
movable), and scan_movable_pages() finds nothing to migrate, but
__test_page_isolated_in_pageblock() stops at the first of them, so
test_pages_isolated() fails with -EBUSY. offline_pages() then retries
scan_movable_pages(), dissolve_free_hugetlb_folios() and
test_pages_isolated() until signal_pending() lets it back off, or
retries forever for a caller that never gets a signal.

A possible fix is to mark each healthy page of the leaked folio
PageOffline with a refcount of 0, and remove them from the managed
pages, when __free_pages_prepare() rejects the folio. That is what
memory offlining expects from pages that a driver (e.g. a balloon)
took away: scan_movable_pages(), test_pages_isolated() and
__offline_isolated_pages() skip PageOffline pages with a refcount of 0
in PB_ISOLATE_MODE_MEM_OFFLINE, while alloc_contig_range() still never
hands them out. It is not part of this series, to keep the fix small,
and because it gives PageOffline a new user that is not a driver.

Recycling the healthy pages of the folio and isolating only the
HWPoison pages (the aforementioned future work [1]) also avoids this
regression, as offlining then sees the same free buddy pages and
isolated HWPoison pages as today.

I will appreciate feedback on this.

Testing
=======

On an x86_64 host, with this series on top of mm-unstable:

- selftests/mm/memory-failure, all testcases, with
  vm.hugetlb_optimize_vmemmap=1 and =0 (2M default hugepage size):
  11 passed, 1 skipped (madv_soft.anon_hugetlb, soft offline is not
  covered by the new test).

- memory_failure.madv_hard.anon_hugetlb, 20 runs in a row, each leaking
  a 2M hugepage.

[1] https://lore.kernel.org/linux-mm/20261110053331.2708996-1-jiaqiyan@google.com
[2] https://lore.kernel.org/linux-mm/b6e83318-7964-45a5-8fca-5ff9c755d5a3@kernel.org

Jiaqi Yan (2):
  mm/page_alloc: reject whole folio if it contains HWPoison page
  selftests/mm: add hard memory failure anonymous HugeTLB test

 mm/memory-failure.c                         | 20 ++---
 mm/page_alloc.c                             | 10 +++
 tools/testing/selftests/mm/memory-failure.c | 95 ++++++++++++++++++++-
 tools/testing/selftests/mm/vm_util.h        |  2 +
 4 files changed, 109 insertions(+), 18 deletions(-)

base-commit: 0ea6dc8c4a2192227ec25768625686b8fcd5cb09

-- 
2.56.1.987.g2ec0ab4260-goog


