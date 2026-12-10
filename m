Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0CD0A606A682
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:57:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LOOo9dRX
Received: by kanga.kvack.org (Postfix)
	id 935896B07CD; Thu, 10 Dec 2026 06:57:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8E6ED6B07CF; Thu, 10 Dec 2026 06:57:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7D4E66B07D0; Thu, 10 Dec 2026 06:57:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5DF9A6B07CD
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:57:14 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7795B1A067E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:57:13 +0000 (UTC)
X-FDA: 85527922746.07.A1E0D42
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	by imf08.hostedemail.com (Postfix) with ESMTP id AE9DB16000E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:57:11 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=LOOo9dRX;
	spf=pass (imf08.hostedemail.com: domain of wujianyue000@gmail.com designates 209.85.215.177 as permitted sender) smtp.mailfrom=wujianyue000@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796903831;
	b=5AZFdNfcv5x5IHbg6QHuqAS8Bu010l0uiEUB9QjuM1/d0OzKB2OOBXR0xvw0UV1iYykoNL
	n1R1o9B/kosN3Rbm1GT7XG/oYBkGrCiMCFsQYssv8VBCncT8tqg3Yxj3Pj9gJV4YEHihHB
	MHkb+tSB9pgf92JmSv0Ne8QiqNi31qw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796903831;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FjD3IZvyu252XH04CucBlB+B52olooaYPXuGtWkTngM=;
	b=8QPmzif3D3AnfZjmV7zi6cTLplCpsbzcLKAq9sjc5uPn3ZUnMfxw3O2r4MGVFe67xFESlV
	SCJiRpPJ5WqjFjGxkwL2pV45uE8ZsSuRgEdDKN0f5ejoqCjFyFYJU4bmBSOdUmw08Mzkys
	jbNUCTNUMQ5pW8ILVI8C96P24yYzT0c=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=LOOo9dRX;
	spf=pass (imf08.hostedemail.com: domain of wujianyue000@gmail.com designates 209.85.215.177 as permitted sender) smtp.mailfrom=wujianyue000@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cd69954c755so1464823a12.3
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:57:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796903830; x=1797508630; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FjD3IZvyu252XH04CucBlB+B52olooaYPXuGtWkTngM=;
        b=LOOo9dRXWkM69nN/SBsvI33nQz/INlxMAAqNPRekhrS7yqPa7MBG9NQ4AUuadIXZ/t
         LAgeq1jXeljbIrG0GXjXKW2pOj2jX8bhWI3EN060Npu7PmZZxLNQFTPTLz/WptKw6b5A
         oESa3j6SvMA0UUSWZgTmLZHE2PrJGD+h9mkj+YWv38HdqohUGsNyRmYSDtM/hsooNJkn
         alrFT7UOxPJx/nuMfX5jHI4bjxWqmXSAneujniix0HkXoFF/EP3naYC+wocv1uZm0HPw
         O1uylrK1Sp0HvOt4WJecEXYD5BNRpl0DGqV5iRK5E+sztU3tqzqJc5j/Hk8THgEi1/7h
         udUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903830; x=1797508630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FjD3IZvyu252XH04CucBlB+B52olooaYPXuGtWkTngM=;
        b=PSjJRE6etzkuFpyf8D6+pOTA+zL3E+7taYymzZkvO1we7VksvxwBNzpocxEx1qxbeM
         4A+Vpm0o00ftW7AxFSxAfH9n9lgj6BQPZZfIfgFkd7L+Ghx6RPGNeU5iXzPMsAS3J+kZ
         VLD5gMhQHyaVUYpOHdSIAm84hRaedfa2LG+zP30sM3DFCxmK8T3NxXhFPgIaIDoSv+1y
         x5OdmUH6yoAx0uZB1Yg4Ct4xx9FxKk0DhxGpZtegojv39mCsY249BEChRUkLh+B+BVZg
         HAaFzpqUvcddKhomRIMIdU35SlANCIHdRiW8d7Yf8Wkr1itixhoIKMFrpIrpF5uN4MHv
         CGVQ==
X-Gm-Message-State: APuU4Z+hOWUnH6gqp4m0IGfibVdH3MdVf/FMMEV5VvImwAqYt6NFOuOa
	s7MEbj+Pk3HXvIMWezmfMBdAveUhkfH+b2mhpAGniplWLmtBJnr65UkJbB6w9dWl
X-Gm-Gg: AZFdTZd5IqVh8yE/jT68QtZQRPVccrlcZFql+sGQorMwGiRPHhWfU6ab2j/9XjsYvcm
	byUXpGaKQj7cC5onJwpQ0lTGP6JjgR3KpZB20U30Hi0+HBu4DDIeYI7SRRSU4/7gTRO7/vzPgKR
	N39EqDSbWhv3FKkHbzbC1T4qrkU3rq1/sisILdtjLkDxReqAQIVcBciWUGogBCPjfW29kB/ygRw
	9T4TMtaMtHojZWshR6Vbz7GxKdY6Zwq2h0TJtkBhULCAzpCTFNcrr0AhRbXDq+/I5iOwk2tSd/s
	/Vonmf8f4FCwEgYzqOLKMBLZFD1g5iPUJTtS7zenzjFQtsGOWtDdc8SXWz6KdRv4fFG3a0cOUiC
	jKmkp+uO1Cspt+klYsEAosasYfPJdETp2pRULSQrmpt/jDPWDLigminMoNr0Rv1SPMw3F5A1vLS
	EEWOJ0uEM9pndYGSnwzWZJXyl+LZTxTpEpnpU3FcHCRx3N2c74pUp6p81Ie7n3gpl5Mo/suBHZl
	h27sm7bFmUu/ot7yLWYltQdexlh7K+ciVMCppgNAlEtheWYKdJdiipqo1jHumAZ+Nid4NaQwHGg
	XKhF9HdCNIwWgPWdn5ANj5S8Sxc3fiU5/gUP6c44Bg0VhrffU9EGsl5bXoXOVJ4vb4SNDjusLhc
	=
X-Received: by 2002:a05:6a20:2d2a:b0:3e2:b87a:9cf with SMTP id adf61e73a8af0-41c5c9a0bbamr7211917637.68.1796903830278;
        Thu, 10 Dec 2026 03:57:10 -0800 (PST)
Received: from NV-J4GCB44.nvidia.com ([203.18.50.8])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce173b7feedsm3511731a12.3.2026.12.10.03.57.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:57:09 -0800 (PST)
From: Jianyue Wu <wujianyue000@gmail.com>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	muchun.song@linux.dev,
	osalvador@suse.de,
	david@kernel.org,
	Jianyue Wu <wujianyue000@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v2] mm/hugetlb: preserve HPAGE_RESV_UNMAPPED across VMA splits and mremap
Date: Thu, 10 Dec 2026 19:57:04 +0800
Message-ID: <20261210115704.148916-1-wujianyue000@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209004300.110088-1-wujianyue000@gmail.com>
References: <20261209004300.110088-1-wujianyue000@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: AE9DB16000E
X-Stat-Signature: wzdbc14iz1d9aub4rb11d1mse6ob9aqt
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796903831-771276
X-HE-Meta: U2FsdGVkX1/3ORIRvzNKNX2cERdoOze4kAKTAiPKWR9t6T7wmcYfn90/T/ApFon/2s1/Cbkz8Pjp8p/O3LUcchm0tZYOt0UOdLy77CfbhrjYmvYGxZtOfsVqKBejQLN7OQo3aK8HStic0ZiJoTK5t2yu4FxdLTimnnxNjMvvBtX+7hMjOMtkgJZXFJJ1VAIW42YBPnMEiaH14ZHAKkL3JpCtQ4ifbU+9XLlDcNEZDzipgYmgg/ucKkFS1xPtzylGtszhakSIP/zrpU4oyv0cGHyJsimefqFzwdjOnZ88ez8/JKr5mPue4YHVynBDCo75+doMysWsspPgcqh21sbG91CABJrYR+Jm7GmCUkATXk+IRHUpaoElHNYwmvpy0m7QPfF525nalz4gXvic6ra8Vcz2134W6Y4hkusDpNUmfEn3dNF4M27I90I6UDninsGz+2X6gkzR/sYySZxI9okunvR+yN1EJFoBjJKRwem2MC4u3ll/5PX956qrGvpBF2TH0hjFZ0/sMo6QXwX7ULFyJn5g1QfeOsSYEcBvwOY28tzinUGMZhZ0yfNj4/vM+/9QhQ6u5Fn4GIm9AhhZn0REfyYaqZ2anXf47ily2jZ1+C4cwGwe6fLpe9IE2Ayz4m6BoYtqdSypB32C6DTBcV1WaHW6Re6F50yQ/Aawxu9FK5/jqOr8s0I0y2zmAuNdBED70cZUMFNz1D+05iBn1FgUejXlSnYCIUIElL/EVMQ9HyUL8EZ5PmopaLOH66YpsgHkbhflhUGomwRnyjD2bkcRqtTdEVGtVMuxSjZ574GdyT0urvQRHC85WVFRtK3Au+au3D6c1LsED2IyZXOMGL9NU7FSeAO67JTSvsDo7nkQ47M/l50bRi+3cHUam33Hhq4JfeJd9G54XQR8Mg3LPypf94uYymIgiNvkRujc2G/dx/elBiUxacsHKcPR/+tVYlmpIhk8ePqPNomg9pWegdk
 rFb8yaze
 8xZd9EM9hf1kv3orh9AaOomATpd7zYcJSwT7KxuRvCusypV88YMi5yXuZeL3uOhqZkiGg+M02N7issMTO+6z/tbQWh1BIoStqzfxJc9BOJm+Kmk53EYykz/T37b+JT88zh+YlvmDamQ77mYTH8u1LsQRLcS5QM86uM2YEtbzyRToRs6WMDNq9ca5Ku3b9VHpkPPTyWqqqx69qf7lyOXvoZ5GNdYEIv/MPRHRezIN96007aslhHJ16nKLucQ5c9+nOGU1vUEnJxCuggdLlkHYyGiBuZWJgw9LiLKpGxV9+7bx5m6XCYGRoWwA6qlXwX1sEAlFeTpxfaH0rv/VLO11F53o2wrUoKF6+2ZBC5zMJDSZf3YdQfpUwr+XF5CcfOi+h9g2mK+6zHZ8pzglITZYGyC35hLIzeMYnuFiLociITCwROZSzjnIfkiHUqWF5LhvolI8NKMd70AbT+fkW8/AQO/AGDurcDcqZtpCC2saT8xHiWsW7dX9bo5u4e3Md3HUglrm5Hq2PmlUszsacgljDuG4705Cl2gSQrtqohvAC11m5OId1NN6/ZBAr6Grr5a/enPhtBS/e/FsfrJutA+4kwGeY5y2rJcn6m4/CS3o5w5NtQh5APYjJN3iQdSpedGKxry8cBldDH9HtKd5itwj483wO3JcfRlYhT4rdYlVdMhYI5O/yG5CaC7zKzhrBgFf/Zpyxr+vVew9+GEeUbfDNxg8RhwQ22LJ4ykiHiKHRvaeT1gi0TGKG5cCefg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the reservation owner cannot allocate a HugeTLB CoW folio, it
unmaps that folio from other private VMAs. It sets HPAGE_RESV_UNMAPPED
on those VMAs so later faults fail with SIGBUS instead of silently
replacing their data.

A VMA split copies vm_private_data before it takes the file rmap lock.
If the owner unmaps a folio in that interval, it marks only the source
VMA. The new VMA can cover the unmapped address without the flag.

The same problem occurs when mremap() copies a VMA. The owner can unmap
the source after the VMA copy but before the page-table move. The move
then skips the empty source PTE and leaves the destination without the
flag.

Both races can cause silent data loss in userspace: the affected
address remains in a VMA without HPAGE_RESV_UNMAPPED, so a later fault
supplies a zeroed folio instead of failing with SIGBUS.

Copy HPAGE_RESV_UNMAPPED from the source VMA in hugetlb_split() and
move_hugetlb_page_tables(). Both helpers hold the file rmap write lock,
which also protects unmap_ref_private(). Copy the flag before completing
the split or moving the PTEs. If the owner unmaps the folio later, it can
find the destination mapping.

With a widened race, both VMA split and mremap reproduced the bug:
after the owner's failed CoW allocation, the copied VMA lost
HPAGE_RESV_UNMAPPED and a later fault returned zeroes. With the
patch, the same interleavings retained the flag and the fault
delivered SIGBUS. Successful-CoW controls preserved the original data
on both kernels.

Fixes: 04f2cbe35699 ("hugetlb: guarantee that COW faults for a process that called mmap(MAP_PRIVATE) on hugetlbfs will succeed")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-b89ccaf3-004c-438f-993c-41b1dce2da11
Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>
---
v1->v2:
- incorporate Andrew Morton's commit message additions and vma_test()
  conversion
- drop "Based on akpm/mm-unstable" from the commit body and update the
  comments to explain why the flag copy is needed (Muchun Song)
- Link to v1: https://lore.kernel.org/r/20261209004300.110088-1-wujianyue000@gmail.com

Based on akpm/mm-unstable.

 mm/hugetlb.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 8f8d141221cc..0c9e6a255ae4 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -4978,6 +4978,14 @@ void hugetlb_split(struct vm_area_struct *vma, struct vm_area_struct *new,
 	vma_assert_write_locked(new);
 	i_mmap_assert_write_locked(vma->vm_file->f_mapping);
 
+	/*
+	 * The reservation owner can unmap a folio after vm_area_dup(),
+	 * leaving the new VMA without the flag that makes faults fail.
+	 */
+	if (!vma_test(vma, VMA_MAYSHARE_BIT) &&
+	    is_vma_resv_set(vma, HPAGE_RESV_UNMAPPED))
+		set_vma_resv_flags(new, HPAGE_RESV_UNMAPPED);
+
 	/* Shared PMDs require a hugetlb VMA lock. */
 	if (!__vma_shareable_lock(vma))
 		return;
@@ -5360,6 +5368,14 @@ unsigned long move_hugetlb_page_tables(struct vm_area_struct *vma,
 	/* Prevent race with file truncation */
 	hugetlb_vma_lock_write(vma);
 	i_mmap_lock_write(mapping);
+	/*
+	 * The reservation owner can unmap the source folio before the
+	 * move, leaving the destination VMA without the flag that makes
+	 * faults fail.
+	 */
+	if (!vma_test(vma, VMA_MAYSHARE_BIT) &&
+	    is_vma_resv_set(vma, HPAGE_RESV_UNMAPPED))
+		set_vma_resv_flags(new_vma, HPAGE_RESV_UNMAPPED);
 	if (anon_vma)
 		anon_vma_lock_write(anon_vma);
 	for (; old_addr < old_end; old_addr += sz, new_addr += sz) {

base-commit: 9a61d561d80eec95728169967f5f4531755f1e41
-- 
2.43.0


