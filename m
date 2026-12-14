Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 41AAB606A329
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 20:17:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=c9uTZZLf
Received: by kanga.kvack.org (Postfix)
	id 72CB46B05B3; Mon, 14 Dec 2026 15:17:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 704BC6B05C6; Mon, 14 Dec 2026 15:17:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6413C6B05C7; Mon, 14 Dec 2026 15:17:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 32DA06B05B3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:17:23 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id B6EF4C0545
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:17:22 +0000 (UTC)
X-FDA: 85543698324.14.AF75C3A
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	by imf29.hostedemail.com (Postfix) with ESMTP id B49E112000E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:17:20 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=c9uTZZLf;
	dmarc=pass (policy=none) header.from=igalia.com;
	spf=pass (imf29.hostedemail.com: domain of cascardo@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=cascardo@igalia.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797279441;
	b=K92ptBiJA5qA61rEY8K8BloIovH767x96+IqlHJmDr9yBOdUNVyMVI7fhoV7YVAzYIIGww
	UuY7gtAEoHAs59UlMxH0xE9VvzfiUUQqGN8fVb26UulxjktX/93SkJSkqsflxnC5PMdC0D
	ZqcPslKUwaT3e39cLvSfhK/dY4XDgMI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797279441;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=MJij+bA657rGzbt0yea+mekZiu2tgd0PLx0AY34hunA=;
	b=akgllf+K6JY/cL3EXrLs7kQ/aw7U+8N9mbjJs9cEFVcHces9Jumtq+6ZdMzX58KGXPqpnc
	dX4C/RleGxcdUiQEmJiuxnecMUoCoIACR6lh0PNCGFm/onyLupnHHkv+mFAz3POHucd+Bj
	LIuDExf2+0yLHeFgReL8YQUPrSJ3Z/c=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=c9uTZZLf;
	dmarc=pass (policy=none) header.from=igalia.com;
	spf=pass (imf29.hostedemail.com: domain of cascardo@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=cascardo@igalia.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=MJij+bA657rGzbt0yea+mekZiu2tgd0PLx0AY34hunA=; t=1797279440; x=2112639440; 
	b=c9uTZZLfcD4UYzHd7eQLiF81FwVlt63vCWxuotCQUcP3+BWKOF3EchVea8d39Y4/mCVo1LADbu1
	mFTr3L0voWTRR/8a1OTeW3iqq00CHMYKKTyj0fyH7wH/g5N9yinruomPB5dihs6NTQ/2LKTs2avwK
	x7Qct5JddEeWgl82FLCnSZKPtiq83lHVARTQHlDEHw0LRAoe8asIQvvp8PdVJWjM0QOAs6UPJf7Sj
	GQtT/UGPWZ8CEih7PupZtDA3kNVUVWvE2b9L8HGfu2Ukn1OfXxz+vAfjqGNyT039/GPL+wH3HhZLH
	TkY1vfzYHUSKMsfjEWjMYdFIyAdYaJV9yv4A==;
Received: from 179-125-72-1-dinamico.pombonet.net.br ([179.125.72.1] helo=[127.0.0.1])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <cascardo@igalia.com>)
	id 1xdCTt-000000062yl-32mm;
	Mon, 14 Dec 2026 21:17:10 +0100
From: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
Date: Mon, 14 Dec 2026 17:15:30 -0300
Subject: [PATCH v2] mm: swap: do not try to swapin large folios on
 non-THP_SWAP configs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-mthp_orders_below_swapfile_cluster-v2-1-185b55654ae7@igalia.com>
X-B4-Tracking: v=1; b=H4sIAG9OIGsC/5WOQQ6DIBQFr2JYlwao1dhV79EYgvDR31AxgNrGe
 PeqPUGXk0zevIVECAiR3LKFBJgwou83EKeM6E71LVA0GxPBRMEFq+grdYP0wUCIsgHnZxlnNVh
 0ILUbY4JAweTFlZnyUuQ52YaGABbfR+RR/ziOzRN02pd3o8OYfPgcLya+e38FJ04ZZZWyFRdlI
 6y5Y6scqrP2L1Kv6/oFFvcETOcAAAA=
X-Change-ID: 20261209-mthp_orders_below_swapfile_cluster-ed4650d73644
To: Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
 Kairui Song <kasong@tencent.com>, Nhat Pham <nphamcs@gmail.com>, 
 Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
 Youngjun Park <youngjun.park@lge.com>, David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>
Cc: linux-mm@kvack.org, Usama Arif <usama.arif@linux.dev>, 
 Alexandre Ghiti <alex@ghiti.fr>, kernel-dev@igalia.com, 
 stable@vger.kernel.org, Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
X-Mailer: b4 0.17-dev-04696
X-Stat-Signature: 8bzg1ksm18iqk5hxyurms3yms7ozok4r
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: B49E112000E
X-HE-Tag: 1797279440-416864
X-HE-Meta: U2FsdGVkX1+ewxwSg/ivFg3ZHUQsDByOQnJoBwPJ4dKLjBFrLRc7p6rEDg/uegPe4/+yeoBl/x29WqtwG+go9OqgcgPPnqxP4KGZws7zLezctuxw7hcRPM2IdNc/z7/OP1JoairuHk8GXdozXGoN0RESh2tD/P797K0gc0TotygrRdPu5N8RmPsFM0FszSWY+2dH0TmC7o58Zp6ScBoFyj96xZmp8oeL/Pm5ifsJtQOoHWiOup7CEsolWmobCWSM59xSZpVW/vqQeK2o0L1tg8bdDPRgd61y8tpbJjLycHJV52y4ik2kkCQMqCOPq4wueedhVevRV7UvT6qXSXN0e9sSH6s8hTpFnwFLwFggJhx3uCKKxMxmH5JOB/or9Z3nBPM4pBABzhcth+p4Kw1KgYCV3NE2G6x3dnrPgdCX2+G4ivbqzIJxzBK7JM9XDOVmzPAmxl8Tmh6OFXchORjNlrRa1MUxlv6HwAswr9gS37c7iIPsyaw6rztfc88Z2kDIM5NiqbB42d3k72QT5m8glvYtAxLkkO4tek/be6AU7/whi7LYI7zMkK4fa+L4+jUcKtOHOtRcllafYX/0eNRQeXu+RowptJBQc/QByrJt7xjJezusEUsDSY+Zc20RfCipnO7NHGCPPxqg8S22nu7eEKf7QCjeGuGfvRvd1GHsHTDnim8krEzEEh/gK7tyh7PIitjwDXpHfx5wWWzPXx/cZymZPR4dQ5zL2UcvajfpBDY5I602iowzXMHiZfG0OVawiIbepRra9aNIGUc9bluMJzXYfyIueNQh0t5z80khbYFZHBtH9dFIb0394+suet5qW3ymXc71t9UOIPkKk5vyo9627EzKG0ZPUyYItA1JHxIpuDPCyZRrh6bcjfstrxtvEZurp/Qvd+JrVNMyrrLWItQJemvpAoZyimj4P8W8ZApv7+UGZgSXqAyOixh2XembNXl1m+59L5dxFqrjull
 TwGnt+hV
 sjGGMqxj/qE1pIZNRu4kT9Uyro8eyvdlN/0KT3j6yjEi2UJgb6hlUMFrk+0yo3kJA/bTjJHHfgy3L/eSu0sY5W3+wS0wAUm1S1es7gJe2VdcTMFK7zxMVZZF8QF/ilSM7nivXYy5jUB+PYdqg5qnDYG/D/5PNkMfIT7HxcBIptsH70bRw3CBWgD9pNWcwLb1yYQxH4T3+8NxrEp6vU/f2sM2Rv6knFYxR//EH6g0IF8TRRdhdCzXA7I1lYBMUK6NyOcPmnLQwSsR5dSyd2UzMqP0WatkF6hP6K/uy/m+Vt05u07uM1kWPzBFUK56ZE2G96uW9CXtmkc8Qevl+3mFHps7odcW72k+zL9yGJyeErsJ796nkhb4M4bnh0fr54I7YCGrz7CN9aDtWIlWWQv36yuIioc2TWrgSy4axoj8ko9Sg8mEGFFxSTJIdAtMGey9NsX7gbxgQ09FWe+J18CIF8jJ0BTE2aynOkRcLc70bh9YBS5i4zfG9HAl/xSdgaN6LHYClcb+R54GdWgfzysNi+lUpVYDhdYpbm3xDtVA57EGDxkTu3WLAimpsg103aI72ci94/ua8w+MX+O/AE1P0buCgJA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a 32-bit non-PAE x86 system, CONFIG_THP_SWAP is disabled and
SWAPFILE_CLUSTER is less than HPAGE_PMD_NR. That means that attempting
to swapin a huge page would try to allocate a swap cache folio larger
than a cluster, which is not allowed.

That would trigger a WARNING like the one below and an unresolved fault
that will loop until the process is killed.

[   51.828467] ------------[ cut here ]------------
[   51.828467] !orders || (1UL << order) > SWAPFILE_CLUSTER
[   51.828467] WARNING: mm/swap_state.c:551 at __swap_cache_alloc_folio+0x88/0x5c0, CPU#0: swap/49
[   51.828467] CPU: 0 UID: 0 PID: 49 Comm: swap Not tainted 7.4.0-rc6 #239 PREEMPTLAZY
[   51.828467] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
[   51.828467] EIP: __swap_cache_alloc_folio+0x88/0x5c0
[   51.828467] Code: e8 b8 ff ff ff ff 0f bd cf 0f 44 c8 85 ff 74 1a 83 f9 1f 8b 76 2c 0f 87 60 53 de ff b8 01 00 00 00 d3 e0 3d 00 01 00 00 76 50 <0f> 0b be 01 00 00 00 bf ff ff ff ff eb 18 2e 8d b4 26 00  0
[   51.832762] EAX: 00000200 EBX: 00001200 ECX: 00000009 EDX: dfad4850
[   51.832762] ESI: c2744000 EDI: 00000301 EBP: c254de30 ESP: c254ddf8
[   51.832762] DS: 007b ES: 007b FS: 0000 GS: 0033 SS: 0068 EFLAGS: 00010206
[   51.832762] CR0: 80050033 CR2: b7200000 CR3: 02572000 CR4: 00000690
[   51.832762] Call Trace:
[   51.832762]  ? swap_cache_get_folio+0x35/0x1f0
[   51.832762]  swapin_sync+0x5b/0xc0
[   51.832762]  do_swap_page+0x223/0x12f0
[   51.832762]  ? madvise_do_behavior+0x190/0x4f0
[   51.832762]  ? folio_add_lru_vma+0x2d/0x70
[   51.832762]  handle_mm_fault+0x790/0x16c0
[   51.832762]  exc_page_fault+0x35d/0x7b0
[   51.832762]  ? __do_fast_syscall_32+0xa8/0x3c0
[   51.832762]  ? __common_interrupt+0x44/0xd0
[   51.832762]  ? doublefault_shim+0x160/0x160
[   51.832762]  handle_exception+0x12f/0x12f
[   51.832762] EIP: 0x4f2278
[   51.832762] Code: 72 a2 90 90 c9 c3 55 89 e5 56 53 83 ec 10 e8 7f fe ff ff 81 c3 93 2d 00 00 c7 45 f4 00 00 00 00 eb 5d 8b 55 f4 8b 45 08 01 d0 <0f> b6 00 0f be f0 83 7d 10 00 75 33 b9 00 10 00 00 8b 45  7
[   51.836781] EAX: b7200000 EBX: 004f4ff4 ECX: 000004c2 EDX: 004c3000
[   51.836781] ESI: 0000004c EDI: b7fa5b80 EBP: bff8d558 ESP: bff8d540
[   51.836781] DS: 007b ES: 007b FS: 0000 GS: 0033 SS: 007b EFLAGS: 00010286
[   51.836781]  ? doublefault_shim+0x160/0x160
[   51.836781] ---[ end trace 0000000000000000 ]---
[   51.836781] Huh VM_FAULT_OOM leaked out to the #PF handler. Retrying PF
[   51.836781] Huh VM_FAULT_OOM leaked out to the #PF handler. Retrying PF

As large folio swapout on such systems will be split into 0-order
folios, and those will rarely lead to aligned contiguous slots being
used, such mTHP swapins will rarely happen. That means that checks for
such alignments will also waste CPU time, so just not try to attempt
such large swapins in those systems.

Running thp_swap_allocater_test shows no such large swapins happen. That
is due to the splitting of folios leading to a reverse order swapout of
the 0-order folios. But even with that fixed, large order swapins rarely
happen.

Fixes: 242d12c98174 ("mm: support large folios swap-in for sync io devices")
Cc: stable@vger.kernel.org
Suggested-by: Barry Song <baohua@kernel.org>
Signed-off-by: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
---
Changes in v2:
- Do not defensively fall back in __swap_cache_alloc_folio.
- Instead of masking orders to up to SWAPFILE_CLUSTER size, do not
  support any large folio swapin on non-THP_SWAP platforms, as suggested
  by Barry Song.
- Link to v1: https://patch.msgid.link/20261209-mthp_orders_below_swapfile_cluster-v1-0-09af9127b2fd@igalia.com
---
 mm/memory.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/memory.c b/mm/memory.c
index 124b816b066c..312d488d8214 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -4903,6 +4903,9 @@ static unsigned long thp_swapin_suitable_orders(struct swap_info_struct *si,
 	pte_t *pte;
 	int order;
 
+	if (!IS_ENABLED(CONFIG_THP_SWAP))
+		return 0;
+
 	/*
 	 * If uffd is active for the vma we need per-page fault fidelity to
 	 * maintain the uffd semantics.

---
base-commit: c27a2b8918178edbb28c3ae5ed0317f10ce80295
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-new
change-id: 20261209-mthp_orders_below_swapfile_cluster-ed4650d73644

Best regards,
--  
Thadeu Lima de Souza Cascardo <cascardo@igalia.com>


