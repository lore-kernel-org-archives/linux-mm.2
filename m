Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B88C7606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:38:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=m/UIwbMv
Received: by kanga.kvack.org (Postfix)
	id 7B8446B05B3; Mon, 14 Dec 2026 05:38:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 78FB76B05B4; Mon, 14 Dec 2026 05:38:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6CD6D6B05B5; Mon, 14 Dec 2026 05:38:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 462436B05B3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:38:38 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id BFAAD1202EB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:38:37 +0000 (UTC)
X-FDA: 85542239874.15.C864350
Received: from mta0.migadu.com (out-28.mta0.migadu.com [91.218.175.28])
	by imf09.hostedemail.com (Postfix) with ESMTP id 93686140006
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:38:35 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="m/UIwbMv";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf09.hostedemail.com: domain of xu.xin@linux.dev designates 91.218.175.28 as permitted sender) smtp.mailfrom=xu.xin@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797244716;
	b=siacDSRe3HqZELzkrmOUvoF4EL32C7h+WqwYm49a/WymRdeZ1UQ4/jOMMx8P5ZLF3CFn5n
	H3mN8WclSchTy1KD/o5TltKchX1Wx89aQXi25fQ+j+xmbWjqofO402QO/gQ8RFStKChAZR
	xEMUQXOeoNA0pNYWJ+/Au7kkTtiVnRE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797244716;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=blhDM11OgguDJbWz5CEHt9D6Gyj1A3JiV4OThJWz/DU=;
	b=pit7hG9iXl/YRrEeRQNV2pFuNFykHKCEFrAbCAS1Biv9r1kLNsCu5FG2xEokUzAkdnO3oP
	eF2Wst9kV9AAO65LmpUlfqUE64ZTdIunzSe0H6C1YG2F4yrlnCNHiI0LIgzvRJyRHvkSKw
	50qrs7TgsJS9qr9+3UUpUuY/49MNNBM=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="m/UIwbMv";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf09.hostedemail.com: domain of xu.xin@linux.dev designates 91.218.175.28 as permitted sender) smtp.mailfrom=xu.xin@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=kgxphSL2XpD/k6v2/UjZ+kwBqNUrSx0ArXajyEuAjQQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797244713; v=1; x=1797849513;
 b=m/UIwbMvFkGX0rWoMa7Q73QAAemi2LyeCLIxl0Qqsvq7LeotRATBLSs8dGTFj4MgToZKOSE6
 q8F3tY+L/p1UjHcaxRRZYd+f9lXXje7SCZ5or6KRskJc3PMByjjyOBg9U9jiDTXC3EIQB/9vxZK
 RH9nmD63T1WiDD+IfAtbfxGw=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id a5383349cc3b7834;
	Mon, 14 Dec 2026 10:38:33 +0000
X-Mizu-Trace-ID: a5383349cc3b7834
X-Migadu-Flow: FLOW_OUT
From: xu.xin@linux.dev
To: david@kernel.org
Cc: chengming.zhou@linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Xu Xin (vivo)" <xu.xin@linux.dev>
Subject: [PATCH v3 0/6] ksm: add only_merge_zero_pages
Date: Mon, 14 Dec 2026 18:38:17 +0800
Message-Id: <20261214103817.402352-1-xu.xin@linux.dev>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: eoq3nbz6rzbum39uhfa69ctpsu18anss
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 93686140006
X-HE-Tag: 1797244715-380205
X-HE-Meta: U2FsdGVkX195ABlczjlhCut+DrJIi7lP5R/WLcWG8ivyerP7IMpXHwq9Li8xVuQ/XdxqFPp00/yfglYAr0reujvgFp7nz/WHPjleELeidQcuj+a7LjdUBpyVTsVpEvfvzLPw8OqAvlTfhqbbmRpWKUXduP5nHK55C9jrxwwBoOZimfx6C7SIiR1Y66zWNEdlmv2UhMfFOdjmuv2G8+nQzJO7qPvQq3fAkww30GEruIEyXC8I3zsmnjRiq/UxNFh842RHVgtxGQ6BageiIzuSQaHN5snmyUyD5zdtB5kBgYTbOCwNX/W8f98I9Zlb+zeWEnDJCCo+1UUz75Lo3TXoqVMO9cAtTFOH7p3dr77bstwQrqOFZYUuMp21QXVBX0AwIXsEaC2fRgqRGvC7HclZdKokrTc+vmQbUCAnueS03qHXQDXZWIUP53KMmG9A4cUKl2xHXN0Eegvv3v/Y/QDKBuZtP7RE3UCiDma+0sOPj/yHeKwid/G89Rh9hJl5KHlcvGs0n8PiTJPc0hTnj9KJdQKcDSdnkZjS03VqaIrRcMCK5O2t3Y2GQHyokbqzCnQzsiOF9sM7sCnG4zzoBHIBEBsxlh18yzxsJI+lPl/iQZMC5LVskIkSqmbu4U2cFF9Kvmh9oEfH/njC3qwonDEy6zirKzSpzFFDyo6wK7RzPjuXvqPceLcmOq9xhfpSAVvY898+MQFMjwhPphrp/waa+OoXtp8lU9nZmus3lXuTxLDtgg/hEfSoD9kulXvwcYpJ9PyDiZQBCq4W3eH8sIzsEVR7Zwj/dx83siY4UCqX/SAyxYyFy7kJM5jtobM/h/U0gVFidXc+m3TFaMFlWK8odIw3dcmcbnm3a12k3y0VLSzqOcLhaMfa/K3xFA4p+qbnM1Qpk3trqubFyvmihEqgVe34JHZROnQMEEFE+mlT51fEtRX5fZ/KX8fQx9p9pi9SlqhzO9Sp8oIVvhiPgXE
 WGpXF9lK
 /R09n+Mt2pTpBEnBNqGkwq45qTut0qTLfOj1oI9dG87MvzIQ3cDo3oK3sh5vThxARokFRyGQtuQfaDgORJOnaK0mpM3I9Ecd+KX6ehhSQm9AWu3STBhk0IHjyVjQ0ZA6SihvZCK/K9UgSdTAaskq0cfelL0dTOfuLyJUh3bshnJvZiV23jwIS/W4TjA37gpaW3b3DexhIunmeVAn2+iTrbMP9jdoMIuHwef2LiPSJxEsIcQO/G+HI3XcRhrDKbn9tB+BBq/jNLMOVCHFIoeNl6Gp1v1mncmn7buRH9Kh7luuubhuewDC8amwEx7XCT6xbcgDT9ycF8Fml/F0FdBaSbJlvlodfSxk/eq44gujMdoeKjr0PcFzFllSZHES3hlifsdEdwcZjSURdpwa3OCgzI2hdeR+yoOjJBvXLa8MBoSTkvbV2A8YZjN34Q39CUw+O1cmgUbSj6R/Y27Xh/3kQCx1MEt3DsGyFYjVbqNi19mPrLO2Lv7ShWxpNm0NVr5BAENXmb+WSabCDxUiEu8OgrxB9dw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Xu Xin (vivo)" <xu.xin@linux.dev>

This series adds a new KSM sysfs attribute, only_merge_zero_pages, which
makes ksmd merge only empty (zeroed) anonymous pages with the kernel
zero page and skip the stable/unstable trees entirely for pages that
carry data.

Patches 1-3 are pure preparations with no functional change: they
factor the page-table walk, the mm-slot advance/cleanup and the
scan-cycle check out of scan_get_next_rmap_item(), so that the new scan
path added by patch 4 can reuse them and both scan paths stay
structurally identical.

Patch 4 adds the attribute. In this mode ksmd follows a dedicated scan
path (scan_get_next_page()) that returns candidate pages without ever
allocating an rmap_item: zero pages are merged directly with the kernel
zero page, data pages are only inspected and skipped, and the
stable/unstable trees are never touched.  Every inspected page counts
towards pages_to_scan, so the scan budget keeps bounding ksmd in this
mode as well.  The mode is latched at the start of each scan cycle, so
a mid-cycle write to the attribute never hands the shared ksm_scan
cursor between the two scan paths; the resulting cycle-boundary
semantics are documented in the only_merge_zero_pages sysfs entry.

The attribute requires use_zero_pages to be 1; the two are kept
consistent by symmetric constraints (-EINVAL when enabling it without
use_zero_pages, -EBUSY when turning use_zero_pages off while it is
active), with both store handlers serialized by ksm_thread_mutex.

Patch 5 consolidates the ksm_stat readers in the selftest into a single
ksm_get_self_stat() helper (pure refactor), and patch 6 adds a
functional test for the new mode to ksm_functional_tests.

The mode was functionally tested in QEMU across the full state space:
sysfs constraint semantics, zero-page merging with untouched data
pages, pages_to_scan bounding, mode switches in both directions
(previously skipped pages re-entering the normal scan, tree-merged
pages passing through a zero-mode window), and COW of merged pages
followed by re-merging, with content-integrity and pagemap checks
after each phase.  The functional test in patch 6 caught a real bug
during development: without lru_add_drain_all() at the start of each
scan cycle (which scan_get_next_rmap_item() already does), pages
lingering in the per-CPU LRU cache keep a raised refcount that makes
write_protect_page() fail on them indefinitely, so they could never be
merged in this mode.

A real-world use case from Huawei's MySQL workload (700+ GB anon memory,
~15 GB zero-heavy hashtables):
https://lore.kernel.org/all/2a642af6-b97a-4f24-9889-1844812de4cc@huawei.com/

Previous versions:
v2: https://lore.kernel.org/all/20261110074312.219847-1-xu.xin@linux.dev/
v1: https://lore.kernel.org/all/20261106034841.233085-1-xu.xin@linux.dev/

Changelog
=========

v2 -> v3:

- Restructured the core of the feature patch: instead of hooking
  should_skip_non_zero_page() into scan_get_next_rmap_item() and
  reporting skipped pages back as ERR_PTR(-EAGAIN), zero-only mode now
  uses a dedicated scan_get_next_page() path that never allocates
  rmap_items at all.  This supersedes the old patch 2 and removes the
  ERR_PTR protocol entirely.

- Fixed pages_to_scan being ineffective in zero-only mode: pages that
  carry data are now returned to ksm_do_scan() one by one and counted
  against the budget.  In v2, a process without any zero page could
  keep ksmd scanning without the budget ever being consumed.

- The mode is now latched into ksm_scan_zero_mode at the start of each
  scan cycle, and the documentation states that a change of the
  attribute only takes effect at the next full scan cycle.

- The new scan path now calls lru_add_drain_all() at the start of each
  scan cycle like the rmap path does; without it, pages hanging around
  in the per-CPU LRU cache (with a raised page count) could never be
  merged, because write_protect_page() keeps failing on them.  Found
  by the new functional selftest.

- New patches 1-3 factor ksm_scan_vma_next_page(),
  ksm_scan_to_next_mm_slot() and scan_should_start_new_cycle() out of
  scan_get_next_rmap_item() (no functional change); the new scan path
  reuses all three.

- The vm_util.c ksm_get_self_stat() consolidation and the functional
  selftest from v2 are kept in this series, updated for the new scan
  path.

Xu Xin (vivo) (6):
  mm/ksm: factor out ksm_scan_vma_next_page() from
    scan_get_next_rmap_item()
  mm/ksm: factor out ksm_scan_to_next_mm_slot() from
    scan_get_next_rmap_item()
  mm/ksm: use the helper scan_should_start_new_cycle()
  ksm: add only_merge_zero_pages to merge only empty anonymous pages
  selftests/ksm: consolidate ksm_stat readers into ksm_get_self_stat()
  selftests/ksm: add test for only_merge_zero_pages

 Documentation/admin-guide/mm/ksm.rst          |  33 +-
 mm/ksm.c                                      | 315 ++++++++++++++----
 .../selftests/mm/ksm_functional_tests.c       | 101 +++++-
 tools/testing/selftests/mm/vm_util.c          |  48 ++-
 tools/testing/selftests/mm/vm_util.h          |   3 +-
 5 files changed, 397 insertions(+), 103 deletions(-)

-- 
2.34.1


