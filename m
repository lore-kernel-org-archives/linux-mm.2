Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 614EC606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 18:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=akamai.com header.i=@akamai.com header.a=rsa-sha256 header.s=apr2026.eng header.b=gnRvwSDP
Received: by kanga.kvack.org (Postfix)
	id 520376B05D8; Tue,  1 Dec 2026 13:10:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4D0B26B067A; Tue,  1 Dec 2026 13:10:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 371BA6B0603; Tue,  1 Dec 2026 13:10:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id F0F3F6B067A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:10:17 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 70C2B120FCD
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:10:17 +0000 (UTC)
X-FDA: 85496203674.19.D98DA47
Received: from mx0a-00190b01.pphosted.com (mx0a-00190b01.pphosted.com [67.231.149.131])
	by imf26.hostedemail.com (Postfix) with ESMTP id 1234B140012
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:10:14 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=akamai.com header.s=apr2026.eng header.b=gnRvwSDP;
	dmarc=pass (policy=reject) header.from=akamai.com;
	spf=pass (imf26.hostedemail.com: domain of jbaron@akamai.com designates 67.231.149.131 as permitted sender) smtp.mailfrom=jbaron@akamai.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796148615;
	b=4OOyhimlmfomeTiU2VrY6aR3ulNrjrILW1IWCzDnt9hrUWnEmLr5UbgYwAPKekVodVm9/e
	kS5KfvWykFexCSfcBXOHwhUq/V4sNTKjMyIEhZscIZslerF/sFGrSQFw6zGMLibkaFMIzC
	K9pUyUveEJIx2MOmJX+frHCTud4zRhQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796148615;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=H4+GZuuI8mEJHFQLW/l2cO6CetiZgWa4S3Yy8Ut85pA=;
	b=n+6MPurP8/b8KYehMuISqWW5t18U+E23CQff8bM2+Vvq2r/6X8XtiglQXmVTYY84CxfC7S
	zPu2YMZPcrRJKT7Dtow7LoHCxj1Pkosej68fKoRvV/KaJBPDRiQAEkOP5sTuIeHQ56dnyL
	mSvBkA4s82Kh+xJcfmnU3A+s2GVGwGA=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=akamai.com header.s=apr2026.eng header.b=gnRvwSDP;
	dmarc=pass (policy=reject) header.from=akamai.com;
	spf=pass (imf26.hostedemail.com: domain of jbaron@akamai.com designates 67.231.149.131 as permitted sender) smtp.mailfrom=jbaron@akamai.com
Received: from pps.filterd (m0409409.ppops.net [127.0.0.1])
	by m0409409.ppops.net-00190b01. (8.18.1.11/8.18.1.11) with ESMTP id 6B1BjmCX015381;
	Tue, 1 Dec 2026 18:09:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=akamai.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=apr2026.eng; bh=H4+GZuuI8mEJHFQLW/l2cO6CetiZgWa4S
	3Yy8Ut85pA=; b=gnRvwSDPIbL6Ctrh+uK4oXrJIKt8H69EktbQfnFMI2fQX6rOL
	Rcu3ijzVl5rToKirZAY/hIh1Ruq5zhJXuvzrv+A8ErjyolC/8UE/uAQaPmBb7x8U
	Y9SptR1iodumAP7aUy5EHiZ4w3S/SPxQ5Wx+zlG/X6iPSTauvv6EPXhqg/78f2VC
	HCZhBoeh4xjEfimhevF7fPvvJ2C64KFhKpC0MO3nh+aHiGSdQQWCpVdlpPwsT+hz
	T2B/jmidwVimeLzRjB4VAFfZorD7tILEdRam0pDOeGxaHd4OdabLqJ4XixNG4z1G
	E04Lj5FS3kG7XhE02VsW1IgMoEdTlfwM3C/Cg==
Received: from prod-mail-ppoint5 (prod-mail-ppoint5.akamai.com [184.51.33.60])
	by m0409409.ppops.net-00190b01. (PPS) with ESMTPS id 4j9wm649du-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 18:09:53 +0000 (GMT)
Received: from pps.filterd (prod-mail-ppoint5.akamai.com [127.0.0.1])
	by prod-mail-ppoint5.akamai.com (8.18.1.7/8.18.1.7) with ESMTP id 6B1I7f8u031385;
	Tue, 1 Dec 2026 10:09:51 -0800
Received: from prod-mail-relay02.akamai.com ([172.27.118.35])
	by prod-mail-ppoint5.akamai.com (PPS) with ESMTP id 4j7wtbnv5h-1;
	Tue, 01 Dec 2026 10:09:51 -0800 (PST)
Received: from bos-lhv9ol.bos01.corp.akamai.com (bos-lhv9ol.bos01.corp.akamai.com [172.28.40.198])
	by prod-mail-relay02.akamai.com (Postfix) with ESMTP id 779A283;
	Tue,  1 Dec 2026 18:09:51 +0000 (UTC)
From: Jason Baron <jbaron@akamai.com>
To: stable@vger.kernel.org
Cc: regressions@lists.linux.dev,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
        Muchun Song <muchun.song@linux.dev>,
        Muchun Song <songmuchun@bytedance.com>,
        Oscar Salvador <osalvador@suse.de>,
        David Hildenbrand <david@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>, jbaron@akamai.com,
        linux-mm@kvack.org
Subject: [REGRESSION] 6.18.y: HugeTLB vmemmap restore leaves stale struct pages since v6.18.51
Date: Tue,  1 Dec 2026 13:09:05 -0500
Message-Id: <20261201180905.2170289-1-jbaron@akamai.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11983
 signatures=596817
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2611040000
 definitions=main-2612010072
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MiBTYWx0ZWRfX47hmeHMkp+S9
 h+vd7Kufc3U/uaujKI9szw3Iqbww7kRdC3cvpivT9v9TuXl40pumbJZQX1CbkAEKqxWbZ+LGdtH
 jl975CIcu/VUH+DSl+tltMuFiD5R40iif1UO1zOKAIiWxXaAlpe9syqpU6ax3CuqAVzSKoJCV8p
 EaT9QmzP4a1heUo2yDhY8ZyxuOarpEbHAUltYT2NReZGY0+ikQGzu+vv9ekF1KZBIuVxmmb3XrB
 tuOnhVeB5WWYRH5LVNgn2MafiGY2mitqupQTTt/aK6JdcK64lzXzV8BoHNMSZzZcEHFRX2hJkyZ
 zyDFTMRwRwudWP92kHI311u/nQ6woUsLF8xqHM29KZ2cUM4Wd4haF+qnnaRsil44jr5RTmtJZYb
 sZIxYNomG6XFf808U1/0Ds+ZIhHnqQVwdyvMPkAyVa8q7zpiOS+te6swFgeOOURsEgceCZNwLPz
 fDjWOTMOwnkbGbhkS8g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MiBTYWx0ZWRfX9bSmf9L/4ODx
 YUU6tP+RBdRE27znA4Rp11QpY8M4oDkHNZMjMSq+sZrNk1pF1XtQ6TrKVVJ9Q1QkFHpUOuvsuxz
 DcvgtrdfEFB6I8AUEj+vJafZP0XrHQ4=
X-Proofpoint-GUID: W5rcHGsiE7KbvRz3jhUdpPzNzUYhCm1r
X-Proofpoint-ORIG-GUID: W5rcHGsiE7KbvRz3jhUdpPzNzUYhCm1r
X-Authority-Analysis: v=2.4 cv=GqHXaU1C c=1 sm=1 tr=0 ts=6b0f0d71 cx=c_pps
 a=NpDlK6FjLPvvy7XAFEyJFw==:117 a=NpDlK6FjLPvvy7XAFEyJFw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Ifg-1AOnLHOf1gn6spyb:22
 a=TTBIr9FR-UdC54aaq7Eb:22 a=jNTL15NxWSZeYn7YbpcA:9
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11983
 signatures=596817
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 lowpriorityscore=0 spamscore=0 malwarescore=0 clxscore=1011
 priorityscore=1501 impostorscore=0 bulkscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611200000 definitions=main-2612010072
X-Stat-Signature: kw56ifd5cz8p7qyy4up5xukh5hhrd7cq
X-Rspamd-Queue-Id: 1234B140012
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796148614-143734
X-HE-Meta: U2FsdGVkX1+X6jgeuJ2Oxj++IRJsfoM1Z5H63/lN2cP90YVgahZ444LndXPXoIQfjwdOE4hkMGypzylYraen3M1GVTU9KqZtQcnSx1P3dLfYUp3veThOXBDoPjAlBQ9ceznhR7ok5aduVnbY5Wl+IxgoouWPe82jVZ8IsPZKcpGzSO93yR5RdITx4U1qHPoiC91M3hjDpmx+StVmN+I68XcmWx98419gcBHs8oNPXAzHLBgwiifoBhn94WmFf5q4EyvEXQqxYEJIQZXPPER2XCJour9gisYLH+KdHaDeZTit2Qm+WubOq18676mcEyFiZc/hhMDon2dHq5lWWG2/59nzRDphpPX+E6j/mZ36+l4DYqpA9oA6G2wlV1eOIbqUbtPLI2LQY9A4jKVud9mNduM/mUbJlgeseR7knfeTCIyKb1PhnWM8kiVBz1WMkhGgLfPbMkJX2da65JWSjgwIN2zGEkOsV1iax/r50IYDsk/Thm/WdJS/vXHh7On4U3ygFgLmNzt3E9jrFHrDRNMdEsLsmJ42s6MT+U61855I5yWqodJkjzbWiuW5tOLq9SEwxrRTV/xBNDIWZYDDJIfWBKtfDFswflGTLOf4XmQOV3EuKaHw1Q1aCRIYBPpdgzyO0yVLUuPI85NlHJNlxBfm/lspWfP7gg8TffqJYWG2DCc6j+12m4bkpRxUkEu9RI2xrUESvai1hUYYH5lmViS3lWzKDa2AqXmorDiNXHE2+70gCjbVKRqw0TSKZEt/XaFFs8o7lMrkUZWJQCIWZ2TPdGTMPvQ/G2eyqhX7+v6x/uIrMuQnUxe6uKWL+Mrw9XI+v6sBwM9y/EU/xBZPSvQv9bZMDpz/roJ/GDagVswwNqYPdDpfFeseXPTyW+uu9R/lkO8ZxblRorhI/7okS0s8OvSLu99ClZnbcm0EEp4cvCGJV6stz7QW2hq5xkjrF0IZvgYcOXavy4LXzKwIQa/
 783QCUyx
 23Yzoz27567HzhxNi7ZzdCm4vMclt5KQhS13Xs3jyGrNWGaysxZCwyLgrlAn4N3u1zvh8INK0BtwmrmaZjGN2pjKcM/yB+NYRyIl2TtktfCn14vRg+UAsPjxDmvAOYXwRAJhX8bfCOt69qGa3DypNn/73sf3Emk/SgF9l8HuMhtTeacN1GMu9kC03vytn7ViQLYRxmBrq0nIR+cY30xCQIorvwFP71TKjJk+HAKLF3qzPg1QEo3E479ba+4V3o55BqVynsIpPJRTaIpsRQZf11k0SS2vgHRUVlvogdiAolc0ab22iclO7VbbnQssipBWH34EA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Freeing a hugetlb page that had its vmemmap optimized (HVO) corrupts
struct pages on stable 6.18.y starting with v6.18.51.  The stale data is
later read as a bogus memcg pointer and the kernel oopses.  v6.18.50 is
fine.  I can reproduce this on a vanilla v6.18.66 build in a VM with the
short program at the end of this mail.

#regzbot introduced: v6.18.50..v6.18.51

Affected
--------
 - 6.18.y from v6.18.51 through v6.18.66 (reproduced on v6.18.66; also
   seen on a 6.18.60-based kernel).  v6.18.50 and earlier still have
   reset_struct_pages() and are not affected.
 - x86-64 with CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP=y and HVO enabled
   (CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON=y or
   hugetlb_free_vmemmap=on).  hugetlb_free_vmemmap=off avoids the problem.
 - Trigger: any free of an HVO-optimized hugetlb page to the buddy
   allocator, e.g. shrinking /proc/sys/vm/nr_hugepages, or surplus
   hugetlb pages being released when their users exit.

What goes wrong
---------------
vmemmap_restore_pte() in mm/hugetlb_vmemmap.c restores the vmemmap pages
that HVO had remapped to one shared read-only page.  In 6.18.y that
shared page is a copy of the head's vmemmap page
(vmemmap_tail = vmemmap_head in hugetlb_vmemmap_optimize_folio()), so
entries 0-3 of it hold the head page and the folio's metadata pages.
Entry 1 contains _nr_pages (512 for a 2 MB folio) at offset 0x38, which
overlays memcg_data of an ordinary page.

Up to v6.18.50 the restore did copy_page() followed by
reset_struct_pages(), which turns entries 0-3 of every restored page into
ordinary tail pages. 

That is correct upstream because 622026e87c40 ("mm/hugetlb: remove fake
head pages") makes the shared tail page a properly initialised tail
template.  That commit, and the rest of that series, is not in 6.18.y,
so the shared page here is still the head copy.  Every restored vmemmap
page therefore starts with head metadata: PG_head and a hugetlb
page_type at entry 0, and _nr_pages at +0x38 of entry 1.

Those struct pages go back to the buddy allocator stale.  With page
sanity checks enabled the problem is reported when the hugepage is freed
(splat below).  Without the checks, the next user of a page whose pfn
satisfies pfn % 64 == 1 sees memcg_data == 0x200, i.e. a page charged to
a memcg at address 0x200, and oopses in the memcg code.

Reproducer
----------
The program at the end of this mail enables HVO, grows the hugepage pool
and shrinks it back to 0.  Run it as root on a kernel with page checks on
(boot with init_on_free=1, or CONFIG_DEBUG_VM=y).  On v6.18.66 it logs
"Bad page state" reports on the first run; it exits 1 when it sees them.

Splat on vanilla v6.18.66 (QEMU VM, init_on_free=1, not tainted):

[   51.936217] BUG: Bad page state in process hvo-restore-rep  pfn:381040
[   51.938599] page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x381040
[   51.938602] head: order:9 mapcount:0 entire_mapcount:0 nr_pages_mapped:0 pincount:0
[   51.938603] flags: 0x17fffe000000040(head|node=0|zone=2|lastcpupid=0x3ffff)
[   51.938607] page_type: f4(hugetlb)
[   51.938609] raw: 017fffe000000040 ffffcdd380bebc98 ffffcdd380bebc98 0000000000000000
[   51.938611] raw: 0000000000000000 0000000000000010 00000000f4000000 0000000000000000
[   51.938612] head: 017fffe000000040 ffffcdd380bebc98 ffffcdd380bebc98 0000000000000000
[   51.938613] head: 0000000000000000 0000000000000010 00000000f4000000 0000000000000000
[   51.938614] head: 017fffe000000009 fffff7664e040001 00000000ffffffff 00000000ffffffff
[   51.938615] head: ffffffffffffffff 0000000000000000 00000000ffffffff 0000000000000200
[   51.938616] page dumped because: corrupted mapping in tail page
[   51.938652] CPU: 21 UID: 0 PID: 3199 Comm: hvo-restore-rep Not tainted 6.18.66 #1 PREEMPT(none)
[   51.938656] Call Trace:
[   51.938669]  <TASK>
[   51.938669]  dump_stack_lvl+0x51/0x70
[   51.938674]  bad_page+0x6c/0x100
[   51.938678]  free_tail_page_prepare+0x65/0x240
[   51.938679]  __free_frozen_pages+0x543/0x6e0
[   51.938682]  update_and_free_pages_bulk+0x1c8/0x240
[   51.938686]  set_max_huge_pages+0x2e3/0x3d0
[   51.938688]  hugetlb_sysctl_handler_common+0xc4/0xf0
[   51.938692]  proc_sys_call_handler+0x183/0x280
[   51.938696]  vfs_write+0x2e1/0x3f0
[   51.938700]  ksys_write+0x52/0xd0
[   51.938702]  do_syscall_64+0x6c/0x1230
[   51.938725] RIP: 0033:0x7fb0d7b14a87

(Module list and remaining frames trimmed.)  The pfn:0x381040 page is
entry 0 of the second vmemmap page of the hugepage and carries the head's
flags and page_type; the 0x200 in the last word of the last "head:" line
is _nr_pages in page 1.

This can lead to an oops later when the pages are allocated. In every
oops the faulting folio was the second struct page (index 1) of
a 64-entry vmemmap page.

Reverting these two commits on v6.18.66 fixes it:

   git revert --no-commit d73f79d1a2c2 daeffb841bb9

  daeffb841bb9 mm/hugetlb: refactor code around vmemmap_walk
               (upstream c0b495b91a47) dropped reset_struct_pages(), and
  d73f79d1a2c2 mm/hugetlb_vmemmap: fix incorrect vmemmap restore in
               rollback (upstream c7bde43f6daf) then made
               vmemmap_restore_pte() copy_page() whatever page the PTE
               currently maps.

Happy to test patches.

Thanks,

-Jason


------------------------------------------------------------------------
hvo-restore-repro.c
------------------------------------------------------------------------
// SPDX-License-Identifier: GPL-2.0
/*
 * hvo-restore-repro.c - HugeTLB vmemmap optimization (HVO) restore leaves
 * stale struct pages behind when hugepages are freed.
 *
 * Affected: stable 6.18.y from v6.18.51 (HVO refactor c0b495b91a47 and its
 * "rollback" fix c7bde43f6daf are present without 622026e87c40, "mm/hugetlb:
 * remove fake head pages").  There the shared vmemmap tail page is a copy of
 * the head's vmemmap page, and vmemmap_restore_pte() copies it into every
 * restored vmemmap page without fixing up its first four struct pages.
 * Entry 1 of each restored page keeps _nr_pages (512 for 2 MB), which
 * overlays memcg_data, so the page returns to the buddy allocator looking
 * charged to a memcg at address 0x200.
 *
 * What this does: enable HVO, grow the hugepage pool, then shrink it to 0 so
 * the optimized hugepages are freed through the vmemmap restore path.
 *
 * How to see it: boot with init_on_free=1 (or CONFIG_DEBUG_VM=y) so page
 * sanity checks are enabled.  The shrink then logs
 *   BUG: Bad page state ... corrupted mapping in tail page
 *   page does not match folio ... memcg:200
 * from free_tail_page_prepare().  Without those checks the stale value is not
 * reported; a later user of such a page (pfn % 64 == 1) oopses in
 * __lruvec_stat_mod_folio() or uncharge_folio() with memcg == 0x200.
 *
 * Build: gcc -O2 -Wall -o hvo-restore-repro hvo-restore-repro.c
 * Run (root):  ./hvo-restore-repro [nr_hugepages, default 512]
 * Exit: 0 no splat seen, 1 bug reproduced, 2 setup error.
 */
#define _GNU_SOURCE
#include <errno.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/klog.h>
#include <unistd.h>

#define NR_HUGEPAGES	"/proc/sys/vm/nr_hugepages"
#define HVO_SYSCTL	"/proc/sys/vm/hugetlb_optimize_vmemmap"

static long read_long(const char *path)
{
	FILE *f = fopen(path, "r");
	long v = -1;

	if (!f)
		return -1;
	if (fscanf(f, "%ld", &v) != 1)
		v = -1;
	fclose(f);
	return v;
}

static int write_long(const char *path, long v)
{
	FILE *f = fopen(path, "w");

	if (!f)
		return -1;
	fprintf(f, "%ld\n", v);
	return fclose(f);	/* reports write errors, e.g. EINVAL */
}

/* Count occurrences of @needle in the kernel log ring buffer. */
static long count_klog(const char *needle)
{
	int size = klogctl(10 /* SYSLOG_ACTION_SIZE_BUFFER */, NULL, 0);
	char *buf, *p;
	long n = 0;

	if (size <= 0)
		return -1;
	buf = calloc(1, size + 1);
	if (!buf)
		return -1;
	if (klogctl(3 /* SYSLOG_ACTION_READ_ALL */, buf, size) < 0) {
		free(buf);
		return -1;
	}
	for (p = buf; (p = strstr(p, needle)); p += strlen(needle))
		n++;
	free(buf);
	return n;
}

int main(int argc, char **argv)
{
	long want = argc > 1 ? atol(argv[1]) : 512;
	long hvo, got, before, after;

	if (geteuid()) {
		fprintf(stderr, "run as root\n");
		return 2;
	}

	hvo = read_long(HVO_SYSCTL);
	if (hvo < 0) {
		fprintf(stderr, "%s missing: kernel has no HVO\n", HVO_SYSCTL);
		return 2;
	}
	if (hvo != 1 && write_long(HVO_SYSCTL, 1)) {
		perror("enable " HVO_SYSCTL);
		return 2;
	}

	before = count_klog("Bad page state");
	if (before < 0) {
		perror("klogctl");
		return 2;
	}

	/* New pool pages are HVO-optimized as they are added to the pool. */
	if (write_long(NR_HUGEPAGES, want)) {
		perror("grow " NR_HUGEPAGES);
		return 2;
	}
	got = read_long(NR_HUGEPAGES);
	printf("hugepage pool grown to %ld (requested %ld)\n", got, want);
	if (got < 1) {
		fprintf(stderr, "could not allocate any hugepages\n");
		return 2;
	}

	/* Freeing optimized hugepages restores their vmemmap: the buggy path. */
	if (write_long(NR_HUGEPAGES, 0)) {
		perror("shrink " NR_HUGEPAGES);
		return 2;
	}
	sleep(2);		/* let any deferred frees run */

	after = count_klog("Bad page state");
	if (after > before) {
		printf("BUG REPRODUCED: %ld new \"Bad page state\" report(s)\n",
		       after - before);
		return 1;
	}
	printf("no bad-page report. Either the kernel is fixed, or page checks\n"
	       "are off (boot with init_on_free=1 or CONFIG_DEBUG_VM=y).\n");
	return 0;
}

