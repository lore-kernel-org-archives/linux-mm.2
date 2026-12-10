Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 18768606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 13:06:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h5bawma6
Received: by kanga.kvack.org (Postfix)
	id 2F7B96B082B; Thu, 10 Dec 2026 08:06:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2D05E6B082D; Thu, 10 Dec 2026 08:06:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1E4DC6B082E; Thu, 10 Dec 2026 08:06:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id EA08C6B082B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:06:16 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 820E6406FA
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:06:16 +0000 (UTC)
X-FDA: 85528096752.08.43082C1
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	by imf06.hostedemail.com (Postfix) with ESMTP id A7534180012
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:06:14 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=h5bawma6;
	spf=pass (imf06.hostedemail.com: domain of wujianyue000@gmail.com designates 209.85.216.53 as permitted sender) smtp.mailfrom=wujianyue000@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796907974;
	b=CK6c6NxOr233VDwE0PZDn5yb0oNShKrkWnAtZytqfref+1PsiMa57lsUpDfOYNTuE/9UhW
	O+yggCT5RSrqpeFCi8VPFOLHNoMgK+SblzfcS4oZRaNwyq/WJX3G2NNbUSW5vCuNuwZmYk
	dgwqMGMKqwM/b75dBaQXc9MePzY2xEU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796907974;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OssjJPsX6UCOpW7Pxxt1cD//amPQoSceLkShNS01f/E=;
	b=6yAUAGPPVsO2Um0P1gHQeHtT3BfXAJ15Cs6CB1m3lFbtJu+tBILcnBLjnXGV+or2hsEiKL
	YT0OHd9Dp3KWOxCpRlpNMZxz/vvi/hIPptSP+hlYKjvLWmfyAmu2PzV6GEI6ryc4n1DGxq
	gPM3jNXiBfE/6rahKHy+PjgWd0/v1Tk=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=h5bawma6;
	spf=pass (imf06.hostedemail.com: domain of wujianyue000@gmail.com designates 209.85.216.53 as permitted sender) smtp.mailfrom=wujianyue000@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so1151583a91.3
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:06:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796907973; x=1797512773; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OssjJPsX6UCOpW7Pxxt1cD//amPQoSceLkShNS01f/E=;
        b=h5bawma6oHfGHH8iHqA/WC6FuORiG+cmS1mgct90KY+1YeSKRGbhD+sgFLfEDtvTNI
         SpMR3Psalxwuc4mOCvC+hP7y/qrx+cnOSIbOHJHZsPkXNvXaYuRXnZ2STcukA7AlsIXn
         TSLM6XTvDPNFe/IHj158q780JfgbNt7cd/SKNVtq0Wjfe2PoZUl4e1Y6DkRwwIFb98AN
         OPLcVpoid6E99FMuSxlAi0AyJhc60G2KRLtUzFx9fdqxCEfmvMiPM9peU7syhlo2+vKx
         pETCoXtnjDu7k8yl1mF0RBvBNkwnLUCyRusgkr8NcHV7DsBiGdwCfoHUy6dho1T3XvRN
         srYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796907973; x=1797512773;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OssjJPsX6UCOpW7Pxxt1cD//amPQoSceLkShNS01f/E=;
        b=DKv09motnryZg0OJhnZcX20NmnoTBkaJQUX/w7HMO24J9zWYAbmbAOWndR58mEpQek
         Bgy7XHMllHoIR5f/YLpFLXq6IOeaCLdqpICXNeexza8AJtiFQsCvh90tPL8XGsmZVNzm
         tl4lCr8OPO+sbcIdB58ySMNVqWPVTr/TkKfBioXu4Bh16sWiugKctxjLt86LrIRla3+n
         7HxN0YPYBpvuriwfwsifQA0+mLEiurIJ12yHreWls6ni13tRohpJg6OiwVe6yvrjTFmi
         2Xi33ViGQYgWw/JnCmL1iqa1WfFL9dDeJSjtJcH3wfoIpvvci7aHoV7qEZADRsiV5Clz
         qB+A==
X-Gm-Message-State: AB4q+uGHXL43wnrVn1d/9EK2MVmjqjJG6RSroS8ENhuRZ7m1n/rENsAY
	pSSx9npGJFI91+1taQNXqF9bNPuGdGK8245pD+VD7yEdChsKAKHifDYThC2eRWov
X-Gm-Gg: AZFdTZfLuxySZ33R3vv3i5Y/qwF0FGoMqd6joSp5Dho9M3/yxYhpqlBZ3Q8bb50dv5z
	zseuFxxp+XU1+iE3wjxotqs4Xx2okmkFciN+o8pWB+3nt5mUbnm9Mh1o0XkabWJX9zxPiYznY8T
	fV9cP3VL+V5zm5bWhjI8nAIaa1J8vsSBX2dZXDsfVvp5D31aGVicRr5UFCJ0pKvp7aRw8Axdsjg
	rG4++FrTsnkdqcPZzbcsa1M7Q/pRbUT/a97j2p1c5fdU3Ll4z37ue+SmuQBZD6W/L2JXrL75q/M
	RF3G7uRMYZl2OKKuAGRD51eaO1bhXKkf4Lju92OzAVJufNcO/wotj0KLz+CDeKBWVDTOYGvJrqw
	2ezmGER/qFlkf0a4V6IjFK8IteJ0U5bfGDsLJznVBabz9uKrXIstQt5QUJVOMzHAZhYXCJz3lB5
	uk8oBk6zwvmmSDILfxeI92BEKfTFBJswWmwDfWFnujmzm9T3TwhuBF7Saozr24IsN3Fvw2PemxX
	b8FydimOssEe85hNZKHhduAE2vVfmi9AixNqyJ9DSm+NRBzl7T2cgKihJC5mqkT/LL+lfzrMJg9
	AhwjhGx87pQTutILdZvpSkx4FuDI2C7X1pFFb7fVtMvkD7+fmjALHhXoUYjmibgZ7ZKzqlqIU64
	=
X-Received: by 2002:a17:90a:d64b:b0:3b5:a3:442f with SMTP id 98e67ed59e1d1-3b86f5037ebmr5568715a91.41.1796907973337;
        Thu, 10 Dec 2026 05:06:13 -0800 (PST)
Received: from NV-J4GCB44.nvidia.com ([203.18.50.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d399203sm4024901a91.7.2026.12.10.05.06.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:06:12 -0800 (PST)
From: Jianyue Wu <wujianyue000@gmail.com>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	muchun.song@linux.dev,
	osalvador@suse.de,
	david@kernel.org,
	Jianyue Wu <wujianyue000@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH v3] mm/hugetlb: preserve HPAGE_RESV_UNMAPPED across VMA splits and mremap
Date: Thu, 10 Dec 2026 21:06:07 +0800
Message-ID: <20261210130607.149402-1-wujianyue000@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210115704.148916-1-wujianyue000@gmail.com>
References: <20261210115704.148916-1-wujianyue000@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: A7534180012
X-Rspam-User:
X-Stat-Signature: 88rgacbsq184f9bwpjoazhfns7eeuoic
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796907974-423534
X-HE-Meta: U2FsdGVkX1+/IX/6UBCvStxUxRb4NmkpZO1Oxcru1A4SOMwCZgp/rtutq0vZ+xcbaDBstwjd3IvF9Bn0t1es1vuBiHT6IJNmOKJTOLYE8qPh56LVUNmZjZRx1kC1FH7LOfEnpCZyoVdtgVwhUBhuf9ECgaRB2vcdDtalCVhWxUY6XuASJd26ByzbusFvnJyDNt0sf27hTJrtjImlMC5uxcyp5o3awOtxmA5akgOPAYme5JtVZkZt7M0shDtWtpbxoPGMDtFDvTumdqYSQRe0nrY8IW1ysZqBab8Pr5nd4JjM9OYcdNhG7OJTO3EauAul2jlUMgBlBcfFhbuarurB5hfb2wpucFFXTEC+6SAobQpIPv4l808I3JDeNn39jVN+WsS6xcQrREZImmMXoREqjiZxX5v40b/VWY9DS12OZgV18Z8hcFxUGEGsJ+IDgd9vh31AsTac8Q3PgY/MJgjYf2gIP8e4pW+tTsMDAIE5uxk8Cb/2vBibNO+g3MEzUofFb8P9tQy50LrlVADut380H1hNbpHsE9/7GZjNApqj8Bmv+cD35dZcBDtdtXPTdXgmt7u24UMit4UJqrk37jXtBvmdwkkp799K5/8IGUonfWchZsEfP54JQdU31VHLrKeozk069tmFGKzbXisHcSDyjnimty/cY58luRBeEUUQJ/nIwlJCEavh9LLPaXyWsb1/tk/opgI6MkcS6h27diHsudWB3fLEaw8IPcGwBicyVASbQXWwgAVRZO4PTPGVETxQqVm3evdLvd5qowMHWy4blH8QyEuJoIc5ivkAd+YS57SRGUP5OVoncporxYuf9t+CtnS93WZ89B8tpL6HAqKDDBLWZErE6WgUWmsL+njgSFRF+iso0Y/VO9qF7i37yFiw/SAtJX8iB//219liwnJ5qcadlUCx809H+qLv0r7EjAGo7+KktMXVi6nabP9Y776ivpg4TReigfk56OacmXy
 gJZrdzKs
 nMtFPbKDxp1P8EzgWbvgweUp63iyKgJlvzr+fBSJLB2crIzem0pj9ZCswtUmgelaFhRKj4IrK0V3mBbzYL/Hb3YYWcRJZpjC3MrtUnd8mLXUIQeUKOvXq1laAuFWDP4x8gRDJrCaRZLR+Hr4xLrJecXHsp+SbhQ8TPsgUdQzQNpUEbWkHmSA0WEljeS/5TUUsQHblko3jypHh8tfHTXGPRNNP+E7A6NO4CJ2XBjenLn9lu57+bR+UTjCS6ayOg4CEjKbBgtLUVm9cxtKVQIr3Fm/AUkGXk4cH4HAw+kXsC8xBvC/1spTWJGVh+KDFPT40S+2IbSuIypoHhovXOMQ9QE54dDL/4zAKCt0IldlPZIhKA+8GuDKDV8/udKcqPCj4Nx1+bwu9D/DTENvPSL7ueLg0fuEIDgqw9GpRDRaKvECJZJ0bJY5ZoEA8Q2mCBCrymIVPiaHcGxz5ivF1jGdY4jyLiyn9hwe1bgwnS+YDmG5Rv82U0hHSdausLsz43DQnjPQG9+7vSPQXoIJxGqysQo49ZYJ+Z1Nemo840PPrUP/Q6mHC4cAQVEOJTMcP97urFIX8LddTBJ7ZWRXUhKh81LN3t4LQ7/ooJVoum9+JrRyyMO1xOYW/1rkMW6uez+iDDqffBSJqhm4ufQOSAAYImpjTVdro6q5iZuGLWQZWx1rml/btyYj8Wf1NDx6tIDeCPbcTBSMPUKCWguHelFy8q2bmGkscI+eGDTg+0x4J5veSz3eg0cuEHBbHSA==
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
Cc: <stable@vger.kernel.org>
Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
---
v2->v3:
- add Cc: <stable@vger.kernel.org> and collect Acked-by from Muchun Song
- Link to v2: https://lore.kernel.org/r/20261210115704.148916-1-wujianyue000@gmail.com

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


