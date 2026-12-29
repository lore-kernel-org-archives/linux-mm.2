Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 68F28606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 05:41:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTZ1CxVA
Received: by kanga.kvack.org (Postfix)
	id 0242E6B05B2; Tue, 29 Dec 2026 00:41:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F37256B05B3; Tue, 29 Dec 2026 00:41:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E4C376B05B4; Tue, 29 Dec 2026 00:41:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 95D6A6B05B2
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 00:41:30 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 90C9B1C42E7
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 05:41:29 +0000 (UTC)
X-FDA: 85595923098.13.2FBED90
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 6F6BAC0017
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 05:41:27 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LTZ1CxVA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of devnull+i.dz.ax@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+i.dz.ax@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798522887;
	b=Rb9OD1x3VH1XkY3xlymbqTNl0jz+Z9G20suzHAL7w1j2f4bss8bFsybgtT9BaDlP+Lfec8
	D5mUStCZT3gJWszzSkAPxAsG5avBlPj8YtPdpeSIwYHY/M6noM6I1vIMdVN8AyBnzFiciZ
	d1/pfVm31niWQl4elUh/1bbe0MA8NpE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798522887;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BHVP3m0rnRjB/iaEZ1gqTrst2HklKbc5bgSLQCAYY+E=;
	b=jGh+GtCLzD8O5DYB3gJbeWqXysAu84BeshqaRXQCKMs9wdXWd7UMr5wtJBbG70cSWBezF6
	c28vB2GYeSDXNPCAJLY8KVvDdW6Rhq2JveYaHnpGAk37ChBSVN+dVccfw4IwId7t0YHVjp
	emuHsZDyB39g1/C+OX8LXZnbHfocTYo=
ARC-Authentication-Results: i=2;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LTZ1CxVA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of devnull+i.dz.ax@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+i.dz.ax@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B8133400BB;
	Tue, 29 Dec 2026 05:41:26 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798522886;
	b=iFzXVyA/7AKAyrWUIcZh/z93koTsC0HOS5nsNn+L9B9QUm+kqqxeplVsFTFHW4Kr9kwh
	 l/dbvQuGI4C68/S/1ZVEMJZetPdL4rXRDaNmLJrb//qyLzTPiTyfUmWsQPClVUez2YoSM
	 nKFYyVGGPg8GAmDLF3XCtHyzVH1pgOirdJYoe+AS4RqhczBMF2zCYynGo0qzgKuKsHBeh
	 6Z/Le0WQmRMA3SIUvPRneUGROUZhil7QWfIrF8TVHPEMIqAuBoQRYKH1Bjo1DD41xZDFd
	 TnrhAwNAgwVqpRp1zY57Kr+3eOD16bO2LqVjG4CY1UziPjt7iM8Db0MayG8xTXIpGYg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798522886;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BHVP3m0rnRjB/iaEZ1gqTrst2HklKbc5bgSLQCAYY+E=;
	b=RBF1KFwsvYIBOGAhRsl1114awEeyYbJVfDuLuh2ILS0OkZLZuU9kijfM6vQ8rE810qnp
	 Ur0nD8DHYpq8ToS5/sir8vSOD39X2Rms75VAlQvv5ZwjwToVRbTjoagOxC7jGP7m/AaYY
	 vBeMpvcan9r1ZFS5NXlCpo06CVFl0wnKLkbJPFu24CvB3BxYTbqYgYcu4zObiQiP0v6RO
	 McU2b0S1Qw5NuppYcsStbVZKVLJITirngbFj6quw+3UrePlbr+RzXANXx0V36ZrRVDrFQ
	 c9RfR7kchF9Ad+O3VvjgXoS8ewWwxhy1YAO0IG9uet+bNOikHLeQD/udDIApGXrnzdQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F14BA1F000D9;
	Tue, 29 Dec 2026 05:41:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798522886;
	bh=BHVP3m0rnRjB/iaEZ1gqTrst2HklKbc5bgSLQCAYY+E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LTZ1CxVAhVtFGWZ5UJgaiBNm5Cnbgl9L9pnkQRdQ1ISjhKlcz3hP7BHgeUeKLm0bY
	 Jdxa2t3h/tG1OUJGrAgqrMq7mxe2kvXWdyOPSKBKW4Y689avWRP2mjuGdHrT98q8ew
	 Cu1gv8bTeYqGhfy6o7QD4SbPS8MX0A/JZ6YUxq+m/cDl+A4l2zkjgLYTt2/y1sBS4Y
	 0awvlvAtAOU9UKmcwuqH06NSn0ohq+hKifwNSdY/B9C/zOw/Yyatoa4aDKWG+clP27
	 XuyuTcEPF8qq+By54cg1tJ1jZWdNM9FvyVbsWAISUnLSvU41jAb1nNwnLuH4og8kqp
	 3/RazbHv8qxRQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 812CB58555;
	Tue, 29 Dec 2026 05:41:25 +0000 (UTC)
From: David Zhuang via B4 Relay <devnull+i.dz.ax@kernel.org>
Date: Mon, 28 Dec 2026 22:41:21 -0700
Subject: [PATCH 1/2] mm/mremap: mark the VMA soft-dirty when moving whole
 page tables
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-mremap-softdirty-v1-1-3c73d5dfbedc@dz.ax>
References: <20261228-mremap-softdirty-v1-0-3c73d5dfbedc@dz.ax>
In-Reply-To: <20261228-mremap-softdirty-v1-0-3c73d5dfbedc@dz.ax>
To: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
 David Zhuang <i@dz.ax>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798522884; l=4108;
 i=i@dz.ax; s=20261229; h=from:subject:message-id;
 bh=rYQh+C8WA+AT20XWHAcnlTNMxEZ03ScESkjrc+C8xJM=;
 b=AhwfP3t6RcooAKKllLWvGQ78SK5kN/lAE/BGeQ8aAYZUbqCwlg30qpo/D+Os45ncRnqPgXyHR
 HjdS768si4aDhJZa/Uo1doJLbKoAThy4bAyTVhmZtOemZ9RYGGFFV56
X-Developer-Key: i=i@dz.ax; a=ed25519;
 pk=TtanTREq5cWOG+6e8sZXtulzH2BkVckrxTxQ7i9Wna4=
X-Endpoint-Received: by B4 Relay for i@dz.ax/20261229 with auth_id=2033
X-Original-From: David Zhuang <i@dz.ax>
Reply-To: i@dz.ax
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: n3ah63a4chzgtwmregseqch48nk9fo8u
X-Rspamd-Queue-Id: 6F6BAC0017
X-HE-Tag: 1798522887-174559
X-HE-Meta: U2FsdGVkX1/UufZDUIhtRiZgqPqk3+eUqmZ0t00zU7VqeLvKJs8wRG4TmufsO1M/wRokfyEDnyxzWAvZWAx/vuz6gSxQ47FNixcGb5rVfNCnpIKbB/gtc+SkoVUOaeMTy8rvVdR1TCMuoVQvhLWPa5qqTzLQr9lgfZlMTlzmv3Lt1b4saKYDnhD/ebma+zWwmOReCrMneYlUE1cU1/9l5hNyiB0xamAhaz5hyXjzJ3WCdCLk+JOZsm9fvVnJEYdy9HvogmmUgvKR2vLd86xIHpgyaMbYTmeOcJLmVjwjdxtwf3obPvOnEdnMK2GBVBDTPNFvfDWK+aywFrRglN3xmPWsXXNaJuRanGtQSLhGAM5mv/e1My3km7d6eYB0irH4iOAcp+YZqw5PnCJBxk/r5cl2eSsk2LSM8xtoAhWhHrgJtnf97fa3SK0b1ClV2b/eNWGibHZmn4EJc9JSSMZPI0XBPmpN+vDG3nxHXyfQlQUsDxVK4hIidSGaDqcv5bGJfYpXTIVhCk1nnfJKp7mWrGR5mGYox0QRbvh1Z1nv3O/uwdrCW36uo/L+c2rylRmKntY50AioZYRUKyf48xJVZImQXijn7VEliFpNMD5aTae9ShDE2LOKVUjl+KM3leiaxuQq26ngW6MVj+od9p8Tl9foxNVPS8VWP2UXFPhIVEZkhxRZ4zly2J8ZfdQ55igzfd/y0RxpXIHQ0AWMOi7n7NGOYmaltXxdxWCLwyvLztBLu6dHsVe/ROO/ZRjLcihLsvZHuyyop+iQeguoLekQgo6Utrd8lcjoikt2MUncRlRTsKAau28BXajT7c4IGDgnv2OwN26I9NJwpH47wqBN87r3CBJ9WG/QghE3UCrW6TS3mI5emGIAUla5t6r2qWBmiOAL8ijpD0ZXY7TcxhjB7hVtGUluOjYKEZ+QV9tKdHvlfxLUkAP2yTzMB+sulrj62knBjHPvMCSCGTdoOt6
 kcN2g8zD
 DGtcDEYxEscdVQwW12SUAkRt14wxZ4vBj3FGF2XYrn0Ho6kb0EbHncCqxRT5/2Zjy+RCGmIRTYy5sNSSt/b8/1TzZi4BuRLoFxY3/Knoh4twc2dgapr105yE4aFCGb4pxpgn59Tp5TNfXmACQJUgyETJFIhmUDBwU/zDvkRZJuRGMgoKpKk/lQGOroGKpzefHOfR8K1QfWD7OFO7slm5waLJAguIOtpfMpb/rHidZ2YElZ9DshuNXssftr4xTunX4bcMiVw2BcaWc5iaMZ+OdXLiAJk0lSfBv20S01vPYdfVGkslJdu2P0+XFoiEIT04pfvhGj2EZMA7j3ABxBoLcJPwgIjQHAFojp9WwsmunmV09cI3iMkuX4MTfAJx0fg1AclZAdx+yfrLYAHDLKOKpCrkzDT9e+o7Wi50EdHr4krrVLxovYhNccAYgxgMC2Od+8UIp/3F4byhZq0Z+U3fhTxqlpdfQ3CaTy2fMZzwbtTGNgVdrFchd3oElrNP+bFDudXNrkEwqYuJ5i94O0J9XvkI769eldLTiLfRK97STeqXzkUK0SDoMES007YI5ZRPhHqHknb4bcwJlorcN0Vpt9kR1s55rJmGdiY3MeYF2mvMXubke5lpedG2RyPaLMry5adUv+Gd9UrZXynmSR5PQOWzTj+5xPMRz481+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: David Zhuang <i@dz.ax>

An incremental CRIU dump can restore stale data after mremap() moved a
mapping, because the moved pages may not be reported as soft-dirty.

mremap() is meant to report them: move_ptes() and move_huge_pmd() mark
every entry they move, "so we can notice in userspace the ptes were
moved". But when source and destination are both PMD- or PUD-aligned,
move_normal_pmd() and move_normal_pud() relink a whole page table and
never look at its entries. The entries keep their old soft-dirty state,
and pagemap does not look for soft-dirty in non-leaf entries, so the
destination reads as clean although its contents changed.
MREMAP_DONTUNMAP takes the same paths.

Walking the entries to mark them would defeat the purpose of moving the
page table. Instead, remember in struct pagetable_move_control that a
page table was moved, and let copy_vma_and_data() set VMA_SOFTDIRTY_BIT on
the new VMA with vma_set_flags(), as is already done for the new memory
of mmap() and brk(). Do this only once the move has succeeded, so that a
failed and reverted move marks nothing.

The flag covers the whole VMA. If copy_vma() merged the destination into
an adjacent VMA, or if the destination is larger than the moved range,
the rest of that VMA is reported as soft-dirty as well until soft-dirty is
cleared the next time. That can make an incremental dump larger, but it
does not lose data. Moves that do not relink a page table are still
tracked per entry and do not affect their neighbours.

UFFDIO_MOVE was recently fixed to report all moved pages, with mremap() as
the reference, in commit 0d6153c3e4af ("userfaultfd: mark zero pages moved
by UFFDIO_MOVE soft-dirty") and commit c1bbd603c642 ("userfaultfd: mark
THPs moved by UFFDIO_MOVE soft-dirty").

The problem was found, and this patch written and tested, with the help of
AI coding assistants (Claude Code among them). See the cover letter.

Fixes: 2c91bd4a4e2e ("mm: speed up mremap by 20x on large regions")
Fixes: c49dd3401802 ("mm: speedup mremap on 1GB or larger regions")
Cc: stable@vger.kernel.org
Signed-off-by: David Zhuang <i@dz.ax>
---
 mm/internal.h |  1 +
 mm/mremap.c   | 11 +++++++++++
 2 files changed, 12 insertions(+)

diff --git a/mm/internal.h b/mm/internal.h
index cb8bcac72..31688ffd4 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -121,6 +121,7 @@ struct pagetable_move_control {
 
 	bool need_rmap_locks; /* Do rmap locks need to be taken? */
 	bool for_stack; /* Is this an early temp stack being moved? */
+	bool moved_pgtable; /* Was a whole PMD/PUD page table moved? */
 };
 
 #define PAGETABLE_MOVE(name, old_, new_, old_addr_, new_addr_, len_)	\
diff --git a/mm/mremap.c b/mm/mremap.c
index a06cbf63c..5ab2e48bf 100644
--- a/mm/mremap.c
+++ b/mm/mremap.c
@@ -367,6 +367,7 @@ static bool move_normal_pmd(struct pagetable_move_control *pmc,
 	VM_BUG_ON(!pmd_none(*new_pmd));
 
 	pmd_populate(mm, new_pmd, pmd_pgtable(pmd));
+	pmc->moved_pgtable = true;
 	flush_tlb_range(vma, pmc->old_addr, pmc->old_addr + PMD_SIZE);
 out_unlock:
 	double_pt_unlock(old_ptl, new_ptl);
@@ -414,6 +415,7 @@ static bool move_normal_pud(struct pagetable_move_control *pmc,
 	VM_BUG_ON(!pud_none(*new_pud));
 
 	pud_populate(mm, new_pud, pud_pgtable(pud));
+	pmc->moved_pgtable = true;
 	flush_tlb_range(vma, pmc->old_addr, pmc->old_addr + PUD_SIZE);
 out_unlock:
 	double_pt_unlock(old_ptl, new_ptl);
@@ -1305,6 +1307,15 @@ static int copy_vma_and_data(struct vma_remap_struct *vrm,
 		vrm->old_len = vrm->new_len;
 		vrm->addr = vrm->new_addr;
 	} else {
+		/*
+		 * Moving a whole page table leaves its leaf entries untouched.
+		 * Mark the destination VMA soft-dirty only after success so
+		 * rollback leaves any merged neighbour clean.  The flag covers
+		 * the entire VMA and survives subsequent merges.  See
+		 * commit 6707915e030a ("mm: propagate VM_SOFTDIRTY on merge").
+		 */
+		if (pmc.moved_pgtable && pgtable_supports_soft_dirty())
+			vma_set_flags(new_vma, VMA_SOFTDIRTY_BIT);
 		mremap_userfaultfd_prep(new_vma, vrm->uf);
 	}
 

-- 
2.47.3



