Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 589A1606A32C
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 16:27:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T0MtbIQ8
Received: by kanga.kvack.org (Postfix)
	id 82BEB6B05B3; Wed, 16 Dec 2026 11:26:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 803766B05BC; Wed, 16 Dec 2026 11:26:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7410B6B05BD; Wed, 16 Dec 2026 11:26:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 527906B05B3
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:26:59 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 4F7C540200
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:26:58 +0000 (UTC)
X-FDA: 85550375316.01.CF4A1BD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 8D7A6C0002
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:26:56 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=T0MtbIQ8;
	spf=pass (imf10.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797438416;
	b=Hs/fauXXfKfYj0h8lBHnN7BreDxJaUBxlxpMHSo4U3EVFZY+c/zg+IRkXuuoVS7Uo3+2Dq
	ASjfA/xj+2Qjn4Cvthl0au8aw80M3D7iaq0QvJ8Rr70MCrupDeBAgvGdDZCo111iM/Gz8z
	hdxuSJNtpFS6ITnY7sfeAEJc7fH5Ic8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797438416;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=3dqAIUKbjV44MJeMF91MI9pxUiAC9CF5hLBfvYWRay0=;
	b=rxPZm396pD4dQmrB3pkAFilcLxVA+2CLu5IrG4UkhGxy2kA6KG6npQZrAxIRysE580UVeJ
	3N7p1/heYUyd2WGT1In1VuhXe0keCzM0MBg9U0SLx8Hdw/NfvBe6JFvkAWgZUBGmucYkA0
	3YIdOod8tz2Vh5KzZuBypNxxIe5ovA4=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=T0MtbIQ8;
	spf=pass (imf10.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DE6D345294;
	Wed, 16 Dec 2026 16:26:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEEDF1F01567;
	Wed, 16 Dec 2026 16:26:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438415;
	bh=3dqAIUKbjV44MJeMF91MI9pxUiAC9CF5hLBfvYWRay0=;
	h=From:Date:Subject:To:Cc;
	b=T0MtbIQ8PmXtj3YzxtwGvXcjdfLVhCqbpRWw3TZOKtGIap998B0s3fnKVfV8gWzpY
	 i+ulLmR7R4AQksL2NTTEAzv9DfrToF9qesMjiqkdvgct1KYaBwlA6zeEZRzyuA78bB
	 VsxWqIXayDb3TA29m4WpS51xQj5R0OK+DmFUUlybqPnK2467g9SukGbPV25W8Wh4f2
	 87/CeRGKqxsNvSpmx5PkNGiheuqRGWHOzCf2133GLscL81yD1HF/8YBAH7HgYAzmG+
	 22Jwcg+3vBi+eF/q2WQ2YkVghesDt2xR650bnjG6WDLH5yfHDyZ/HXrFj94CGHejFe
	 kfl51tjRwq86Q==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Wed, 16 Dec 2026 16:26:43 +0000
Subject: [PATCH] mm/mmap: reset page offsets of MADV_WIPEONFORK VMAs on
 fork
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-fix-dup-mmap-pgoff-v1-1-3d7c14aa1340@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MTQqAIBAG0KsM37qBtB/Iq0QLybFmUYlSBNHdg
 94B3oMiWaXA0YMslxY9djgyFWFe/b4Ia4Aj2Nr2xpqeo94czsTb5hOn5YiRZ9v5oW5N17QBFSF
 liXr/6Ti97wcd/Sc6ZAAAAA==
X-Change-ID: 20261216-fix-dup-mmap-pgoff-c25a9041534d
To: "Liam R. Howlett" <liam@infradead.org>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Gregory Price <gourry@gourry.net>
Cc: linux-mm@kvack.org, ljs@kernel.org, Manas <manas@hacktron.ai>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1370; i=ljs@kernel.org;
 h=from:subject:message-id; bh=Q5YGhRAPbMHGRAx9VFUj2XHNaEWZz7WQxjhqnAEFRN0=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLKVdp9cnfmz+px4vtLn6Uuai0w1Kpt2KbX3rBTrEspkO
 ZBlrWXZUcrCIMbFICumyPL8i/j+IJGweZ0X/N1g5rAygQxh4OIUgImEGDIyPJD9snjPtS/SJ/tF
 JK71by08aKXr8+/ozavasvfUv2cZ6TAyzNfQXv87vEz8SojR317GLXFh3opmnxkWae//p/bt31R
 jLgA=
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Stat-Signature: nb9bpn5grb7aypjyz8379nh1afrmz74d
X-Rspam-User:
X-Rspamd-Queue-Id: 8D7A6C0002
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797438416-749085
X-HE-Meta: U2FsdGVkX1+MaQEfAmGGGwqm9xlFjlsc44W0jvDW7vZWWi8T/uCFUXA81AED9+XFUN3P30ghDQQ1rKnd3hKXd45XnEK++v9SrvDF1ToxV+8jKmYmYky6UZ1Bzu10mO3HtMJPWXs+jXwbd1jvKhtratZJ1UIyGMbHlJZoQWCQ6ipETkRUuipNcgYF1rfda8CrTs3tMmuq8PX2RP8x6L0Tqz+4sokJQv49setwLnIyRrQfLyGUplxTVHUobptbzJZACou6BhS/sAbBTkyS8OSfgXJAAkE0xLCc/PvktryCU8QjEcEQVIohCSVhWdFp1v3D9xCE4QLQgjE/e99aI0LKMTB5BM9+W9tRxYaI7DkspsY9yrSyxw6jnPEFphccKOkqGJUK2i3JfgnOw8dV6s6qRwFtlm3qlnQM03PS8bQT5lqH+JikK0By1D6CQ5Qz3OI/BCpyxHTyGCm4mYayXgNqu24KKRX1F5HaAVLNzSiFXtEUxcU15K6We7DbrGQcxOsV+Lsw5AysyQuFW2pwG9q4uW4OMmXrIUyUGcFXdtkE7py3xZcJPs6/AdaplHF5AHrgiUsYgdfEFPW/iAvsjr8ZX3syfFxx0L2R0eNxTEqKiSTsRvvqD+/W8Ru/BWWNy0jKN6BPwkBX08lXCzSdNH9iYFpGkviiXczWBTYQ/s3oDOBtsSpNbOzSHDvyNRnjd/N25IvrLmnb65Wt41LKvtJGFBjl97bbL6HmtBtMQEve7aJ0MD+o5Y7QKqpuJMAHn4Txi1UWFN31PBnrPb5A4QIXlRMAvLhA+PzYVwVZEpxcQKFGqE94It68R0Brpz4jynhJ165XRCd8ihHu6YSbL4s1n6IkdXvRImbNvQ5kPoPIp4SyVabzdDqvLJNpJXKJDPoxSNfFvXBlX1AG++0MC5vQOzUQ6fz+ZqbW/XhAWTebg0qkPIolxaf1BRjV8AhEIQCPMH0H9K3WM4yauQvP4JJ
 tBzLLpMS
 Ea4bBbQsQflboNdMlRI/bgwj/V0AMkwSGXTnGO4X3JOC/4Hk/lejzqvn6RapqEgJ3JcxVXdKY7wOzWuzwuzk5FXQdgdpInsplEcB/Ok1yim5q4pZRGPIebDHd2wjasPZ0P/Ye38h02TZNq3lHhlN33okZB5i6Meavek6/B1CG5TxHBIG1v2jamifBtOAzN8q0hTESDdG3z7o5tRaN5MND1wihHg4ak7atz6XdWEgV7JGmTWW76PH3AqfxG6bDei4LRO/uVFOZ81VIQp0j5WMlmzuI/11H4PdcmHduwQH1wiXO72fxrZHf/iZ/6qh1vV8Kyk8UkFXL/90MmlarCSguWE8a2HpzCYvYrFBI1Z3C9yOaL1UU0o33x80YtZJD5NJ3k8i8mZqJkE5Z8f1k1MDSyF1syRhIBaf6xsCSAovldiiyuukOqlAhz1Acw8uAy8GKXqM0co4/ebqp9hPzwXceMi7K2TeZCPWWnD43Ea1iiTBbzJD+kf9z+PZ+bngza2BFE+3b9rw6LRTZSME=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On fork, dup_mmap() clears the anon rmap of a MADV_WIPEONFORK VMA in the
child, leaving it unfaulted, but retains the parent's page offsets.

If the parent VMA was faulted in and then mremap()'d, this violates the
invariant that an unfaulted anonymous VMA has page offset equal to
vma->vm_start >> PAGE_SHIFT, triggering the assert in assert_sane_pgoff()
should the child VMA subsequently be split.

Reset the page offsets when clearing the anon rmap.

Fixes: 613562c29fa6 ("mm/vma: introduce and use vma_set_pgoff()")
Reported-by: Manas <manas@hacktron.ai>
Cc: stable@vger.kernel.org
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 mm/mmap.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/mm/mmap.c b/mm/mmap.c
index 7618e72766a5..0471c8d41b71 100644
--- a/mm/mmap.c
+++ b/mm/mmap.c
@@ -1772,6 +1772,8 @@ __latent_entropy int dup_mmap(struct mm_struct *mm, struct mm_struct *oldmm)
 			 * don't copy pages for the current vma.
 			 */
 			tmp->anon_vma = NULL;
+			vma_set_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);
+			vma_set_anon_pgoff(tmp, tmp->vm_start >> PAGE_SHIFT);
 		} else if (anon_vma_fork(tmp, mpnt))
 			goto fail_nomem_anon_vma_fork;
 

---
base-commit: c5432ea017cfbbed6509b8a666d6c91c0edd0477
change-id: 20261216-fix-dup-mmap-pgoff-c25a9041534d

Cheers,
-- 
Lorenzo Stoakes (ARM) <ljs@kernel.org>


