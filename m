Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 80BE4606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 05:41:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fliX9abO
Received: by kanga.kvack.org (Postfix)
	id 797DB6B00EF; Tue, 29 Dec 2026 00:41:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 721356B05B2; Tue, 29 Dec 2026 00:41:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 60FE06B05B3; Tue, 29 Dec 2026 00:41:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 302E96B00EF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 00:41:30 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 8A5F91408B7
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 05:41:29 +0000 (UTC)
X-FDA: 85595923098.10.AF331AB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 639BA40007
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 05:41:27 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fliX9abO;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of devnull+i.dz.ax@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+i.dz.ax@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798522887;
	b=2HXpvjLlCCPQizLepSIykAG65orCHSaEVpx+vxJ0L8DZiadT1u3JfVInR4JH1SlnYPdMW3
	cKsAL9j2thgZ8uzGcqVrJen5BsYwEaVziVLZ0zoLzDf8EwNm/lBYmfDX9gw1cMyRFJyCsD
	EpiJrnqxuIR1tF4ggNVO/wLkuA1Vz8Q=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798522887;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=aIz+/6gQlYW7SdOcc25cl0aX7d57QXuU9FBLWeIBDw8=;
	b=79SnqStV+WIy/j/5z/cu+YH07TqhZ2HaE4yEEkL3k8J9gN72qWCRP/tHYObXdD3rHpmDUB
	ssHeHdPGClPiXyhk7swygvUtD439qnbgTd6lQd47DYUqlqXPXgcA/VPWfWvB461CJB3pjq
	oD5wYRQZVvUGh0XIFJWV701YPSobOrg=
ARC-Authentication-Results: i=2;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fliX9abO;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of devnull+i.dz.ax@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+i.dz.ax@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6517F42AEC;
	Tue, 29 Dec 2026 05:41:26 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798522886;
	b=GFVQZ58AsAd5n9RqQArTdMI2HZhUxom0h6xf9Hl0wpY6cU+5FxKKXnWgzUMiZQlQotDl
	 OJlNND+J4f7CkrRQsLG4gXx/pqlGUQBJKySJ52Y/cEsA2muLgdARF7KEmTZU4P5VID6RQ
	 QKm47+IXed29OukCxM0U5/4h8uABA+R2AjsDTb52mAy4ykyTHFef0WXQoQzTHMHs6aqnr
	 lhOxLyBVNWyq7INwg1KnR0YMBi3PhiuVEl0Bkz2lXobz72KI/5Dhc4zv7BY7swQJFowRn
	 e1WacA/E8q85BqqZ0CbmZ0qnFqoaWxRUCE0LPmE99QnyD6lCB46cWuAstTMMeucGJxg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798522886;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=aIz+/6gQlYW7SdOcc25cl0aX7d57QXuU9FBLWeIBDw8=;
	b=iOFIgVBh+3+OPzSa3sNkM6UvtvSJKv1bTMu2xO/t+wmMKzrkueiU8uEw/3MjOwajkF2G
	 b/92rhOB405xJUJfLADp1xXXrxI+kpPsf+/djHAnigpUiZvNvg0d07SiXdsT1bfkHoTqB
	 T64jUIgqBFEclCBZaedu+KCNqTsc+cSRj6AkIExroGbyl77GMPvWQrJrOpwWfgfr01b22
	 SrBOeHgIBPV/G0Ov/WwrlA49G6iHjo0zTLbGmqw6G+FuXYGUytkyUNGEzrHcDgrb2t4Z8
	 I7goDq9Dbhtp6m/50nHnVqOtpn649SMxsdTdZcFUpjR4234e3ERQgD5tkIdT59znGtg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A6BB31F000DE;
	Tue, 29 Dec 2026 05:41:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798522886;
	bh=aIz+/6gQlYW7SdOcc25cl0aX7d57QXuU9FBLWeIBDw8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=fliX9abO89nC5f4R1dBmCiSgHquKaQY+juxFG438s9ibmMEUyg0di3EPHY+5xg6J8
	 tjaZoVPGKCPhgR6gVAvYWrwfvG/ZNh9H9L7Iek/dox1PiRbxKUHrD9amb75mKs1bsW
	 MjBRUt/imgpmBHZxGlgcRU73vnkhmk3nmVH5xoxbPJaBrI/VveKsQtY78OUtp30ZVq
	 asl9FBWVlrY2e4rggwzJWhAU855jiy+ba2r5Tgjt8tLRCyKnlHQhpViGoORS0ijYA3
	 5p7OOztlatfaEM9lWY3ACbAC8vp1NNbzoeCz0CY4IGeBhRTMEkSQRLexGnVUDAqKoO
	 3GkpClEi+vvFg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 34C2258564;
	Tue, 29 Dec 2026 05:41:25 +0000 (UTC)
From: David Zhuang via B4 Relay <devnull+i.dz.ax@kernel.org>
Subject: [PATCH 0/2] mm/mremap: keep soft-dirty when moving whole page
 tables
Date: Mon, 28 Dec 2026 22:41:20 -0700
Message-Id: <20261228-mremap-softdirty-v1-0-3c73d5dfbedc@dz.ax>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAABIM2sC/yXMSQ6DMAxA0asgr4kEbhnEVRCLFJzWSAyyQwVCu
 XtTWL7F/ycoCZNCk5wg9GXlZY7I0wT6j53fZHiIBsywzBFrMwlNdjW6OD+w+MNU+HBPyoqyQAs
 xW4Uc79ey7W7r9hqp9/8PhPAD4JF3OXQAAAA=
X-Change-ID: 20261228-mremap-softdirty-723f4e05652a
To: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
 David Zhuang <i@dz.ax>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798522884; l=3668;
 i=i@dz.ax; s=20261229; h=from:subject:message-id;
 bh=ajXZXFHC+U41Y+Pzq1qkGuTIQzqyPowzFrYB8QR0Cv4=;
 b=P64lyqWnlfa1V5VBVq91MeOH3EvE5Lq2vfc87RpgNxsRRCIHQZy4AdmeiVy5h6JPCwSfKzzoI
 FCoB/18+VUKDUaXxMBFoYJCBtTzge8Z0VtKCiXcOgdSHpLKN4CmPhnV
X-Developer-Key: i=i@dz.ax; a=ed25519;
 pk=TtanTREq5cWOG+6e8sZXtulzH2BkVckrxTxQ7i9Wna4=
X-Endpoint-Received: by B4 Relay for i@dz.ax/20261229 with auth_id=2033
X-Original-From: David Zhuang <i@dz.ax>
Reply-To: i@dz.ax
X-Rspamd-Queue-Id: 639BA40007
X-Stat-Signature: socitqre8ca46aeuw3ocmowrpfpiza6e
X-Rspam-User:
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798522887-929293
X-HE-Meta: U2FsdGVkX1/ab8pguURN7PwTQBK3H1MXyYZqSdaSgMLF1y9z8oQAfpn1KAEEuIjst75QeIoN7l0JwAr3VXGZduu61BWNkN1RWBdwFamI4OpkGbJ1x0bpZdjkpOZ8WeJ6/eurAEPTrx22joAkGgMS7Nfui4HYVELqrT3p7nH5vqyhqVTFB6r12BC6E16vXhFo4bRIMr0QI4yfV77HFflWc3hvUQCn8sxMKzzc9BdiCqcZJeuFUhBIf+cW2aE0jXFSOKqPC+yUJw4/nHnweqpbGqMGq7HiA6Pyk0JURbN+54TGS/ELnb3AdlvT5wC7FjiDoZmoXpRmGRLwO2CFTYPemM3Qc1RnEiCZoWQZAY6Fc5dlC6ih9rw7CkHpfL5s2yTwk+GtjpIDIyvq7hRjHgqcTv6xz0zrUUel0eJkApOXpOZB+q+sAc+vb5bC2ZmuBe4F7lUPlvqnpXyCnGUSds31imUcHO8AjnXM2fT22Da8N8SbOXpThgV/8MKb/Plr/aMCYTg93G0LNiAxxIl1u77S00eorcfFT8/yc1Zl+QNoqekJaTVzJFvWDsBe8UwdZ1K+uEtoErvsJ+0blBB2vLaoSRJsJUtjGoCzxi558TASmOavC7Swm8T6hEYIFpEynD8nB92CSt1MDOvZqy6z9hOEl/acY33+TcoZKVVEjaMYSBJRubWttrIIuUz1etAW+vDOjnXjomUlZe+ZJlYp2FZJjO4XpbYjyX5bpaFcpFtASI93cc61tw9wAK0n6MIMNpnvYrHYnPkxAaemNdHSidYTcD//Tyr3Hh+pnQB7me6cEm1wB48/oocM7c1UwpdyLKlt11Uoo2UQDB1c+xN/4+2n2iODSeyJhbcVDZmh3YtXj/BqAB21mXaG1sxrO0S9iUsDTYnv2WtWqF972jDap9hmqLe+F6cZp8y04/oQPSXWF8DXUC3b97n6SM47cETvkneBGjPlYjRBTLTntomdrU7
 uUog+/Np
 qc2uCJAqtakGsi2S7Fz57/Mj9jUJGLqAcTIfUMkDdnBQ/wSd4bD9hEgnQlnz+ifpsUet9Ge7IoQWZ/lgIWreR4KKanSp/ak/ZNhae4r0F4WF8ZR2TSS6t6VaUHRfvqTZVT66Z5ErSnmxz+5sZdheif9Qdv/2tyDSaKv7PCzHMSMzxB+FM627rJsCTlZvwEcjdwRxIdJ/FIu8UzVfeL2OtAx24VCDTVNk9ZSOgYKVbpEl65OpAtaglYUfvS3o4MKF/VzijuxNaBApO6qdPuoAoOjfbQQlvLJTGvQ9Kunn8q1hqkzE4+ZtDaBhMpmNuhvG/hNXcQkj2E8TFI7cZF5NcxvcB42X7sVaTEfY60GsfNCBi5w1cBFT8nksGRgy8pNljauz0eUaKtYg+hD0vlexNJoh/XP3w5QmaCEUeuMZzjyxS5qXqygHdrZj+PJCIOQmsDotEM7x0QiL4CJxC99W4NrmyJQURAftY2OZ1aDq9eOdymcJT5/NYEPdQci6cyJCPLj4GWziVz0XhHCibzlhaO+BdKU0rL49DEXh5eGbScxFime/jt8iJvFYpfs3jkP0uPZ8mIk4nss2MTezyvQh+n26ckMAArFDSvzFvEIov8DHcZu8wakdeIUEVN00I9iG/Srv2GA+uAPaOHVA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An incremental CRIU dump can restore stale data after a process moves
memory with mremap(). If source and destination are both PMD- or
PUD-aligned, mremap() relinks whole page tables and, unlike when it moves
individual entries, does not mark the moved pages as soft-dirty. The
destination then reads as clean although its contents changed.

Patch 1 marks the destination VMA soft-dirty when a page table was moved.
The page table is still moved as a whole. Patch 2 adds a selftest.

A small reproducer populates the source, clears soft-dirty, calls mremap()
and counts the moved pages that pagemap does not report as soft-dirty:

                                              pages   missed   missed
                                                      before   after
  8 MiB, PMD-aligned                           2048     2048        0
  8 MiB, PMD-aligned, MREMAP_DONTUNMAP         2048     2048        0
  8 MiB, not PMD-aligned (control)             2048        0        0
  3 MiB, PMD-aligned                            768      512        0
  1 GiB, PUD-aligned, one page per 2 MiB        512      512        0

The trade-off: VM_SOFTDIRTY covers a whole VMA. If the destination was
merged with an adjacent VMA, the clean pages of that neighbour are reported
as soft-dirty too, until soft-dirty is cleared the next time. The next
incremental dump can therefore be larger than necessary, but it is not
missing any data. Marking the moved entries one by one would be precise,
but it would bring back the walk that moving the page table avoids. Moves
that do not relink a page table are not affected.

UFFDIO_MOVE had similar gaps, which were recently fixed in commit
0d6153c3e4af ("userfaultfd: mark zero pages moved by UFFDIO_MOVE
soft-dirty") and commit c1bbd603c642 ("userfaultfd: mark THPs moved by
UFFDIO_MOVE soft-dirty"), with mremap() as the reference behaviour.

Testing, on x86-64 in a KVM guest, on the base commit with and without
patch 1, with PROVE_LOCKING, DEBUG_VM and PAGE_TABLE_CHECK enabled:

 - soft-dirty: the two new PMD-aligned cases fail without patch 1 and pass
   with it, in 3 out of 3 runs each. All other cases pass on both kernels.
 - mremap_test: no failures on either kernel.
 - With allocation failures injected into mremap() after it had moved a
   page table, the move was reverted and the adjacent, merged VMA stayed
   clean.
 - No lockdep, DEBUG_VM or page table check reports.
 - mm/mremap.c also builds with CONFIG_MEM_SOFT_DIRTY=n.

Not tested: other architectures, and soft-dirty after moving file-backed or
shared mappings. Performance was not measured.

Use of tools: AI coding assistants (Pi among them) were used to
find the problem, to write the reproducer, both patches, the changelogs and
this cover letter, and to build and test the kernels as described above.

Note for stable trees: trees without commit 6707915e030a ("mm: propagate
VM_SOFTDIRTY on merge") need that commit as well, because a later VMA merge
can otherwise drop the flag again.

Signed-off-by: David Zhuang <i@dz.ax>
---
David Zhuang (2):
      mm/mremap: mark the VMA soft-dirty when moving whole page tables
      selftests/mm: test soft-dirty after moving a page table with mremap()

 mm/internal.h                           |  1 +
 mm/mremap.c                             | 11 +++++++
 tools/testing/selftests/mm/soft-dirty.c | 54 ++++++++++++++++++++++++++++++++-
 3 files changed, 65 insertions(+), 1 deletion(-)
---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
change-id: 20261228-mremap-softdirty-723f4e05652a

Best regards,
--  
David Zhuang <i@dz.ax>



