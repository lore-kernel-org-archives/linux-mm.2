Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 62D31606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 00:43:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A+EayVdc
Received: by kanga.kvack.org (Postfix)
	id 524EE6B05B1; Tue,  8 Dec 2026 19:43:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4D5906B05B2; Tue,  8 Dec 2026 19:43:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3C53C6B05B3; Tue,  8 Dec 2026 19:43:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 07EAF6B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 19:43:09 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 12404A0270
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 00:43:09 +0000 (UTC)
X-FDA: 85522595298.01.2A4897C
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	by imf29.hostedemail.com (Postfix) with ESMTP id 56C86120006
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 00:43:07 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=A+EayVdc;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of wujianyue000@gmail.com designates 209.85.214.182 as permitted sender) smtp.mailfrom=wujianyue000@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796776987;
	b=fLRIFw8VV50EzOpY2XbluW2wgATOxLapD+fOA9/id+ADdxedrotTrGoAWXnsly/Y/FvR9w
	EafTDqqW7qCpaqxUROOUHZjIcvZa0RvD5LeKkItWbNcWu3ooTEboRHDxvKCAR79EJbCbN1
	jCpPXW4suUzVn6u+dmDQGaxU/L9swBk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796776987;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=TiwTfhRmPjqDzJyz0sqWBub1252mHkBqIx1ApEdlpyI=;
	b=D/+08IMyTCcSjI289Pu/FVXlMAwiJZFILY5ZiAHY7H5tkYDs95pQvGzjzVUFK44azNUBye
	Z61KVxoplNelzmTLFo3qCmGvEGmqyKWN4DCrUUqGw3+GyT9mfrIamcYQd57u2DognJN6TO
	UBUD/3PE1xG6+vs7XMsVUmvjrKJqeqw=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=A+EayVdc;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of wujianyue000@gmail.com designates 209.85.214.182 as permitted sender) smtp.mailfrom=wujianyue000@gmail.com
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0481b35c9so2796375ad.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 16:43:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796776986; x=1797381786; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TiwTfhRmPjqDzJyz0sqWBub1252mHkBqIx1ApEdlpyI=;
        b=A+EayVdcp4fytnVNgc2clx2z0df9/au4HcfKZDNBi1z2bxGwHG7wWFsze3DmYcG878
         oNuO2X4XohgJMeg0GIkU4/1qeKAOrFNcgXjftnHsY40UVH9CGXOHqmbbwIzdG1t9COsQ
         d+IKOtBiGTMNKZz67VgjS6V53zu7zNCzlfLoQgkp4MvQjQ7OHQ168u5vr7BwZ9w/v2ZA
         bKORyyCGhNptBgIDfykKIua814fMCaQbak6GbJwJtIAizYUAfQYuSgA29sdumzHDCbA9
         i1kjkJQnKK/sRWB/X2sg8Y4FfTykAbqlqRw/1BmZBSXRT6+EGGNZAvJJpy+2I1YG740u
         lmRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796776986; x=1797381786;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TiwTfhRmPjqDzJyz0sqWBub1252mHkBqIx1ApEdlpyI=;
        b=lhf6PCLHk6VwAzjaYr3xk/q3UA6aT6H609uNFfnuwWVhabzs3QkVQmatXpg5H35xZk
         WUbwf4ekzr1IZBUt+sbd6sn6gKXtb+Ux0rVq+mZaM2mRt5pxrsW5LqkXwQZl7dNI0YJ9
         OGjETLyb2QrGyq90KffDOj/pG/2Pta768HjchDSfc4O4sOJpNyCKBYlDaNn1m1bPhP0p
         xgRzjg3v0vp7BEu9oKoYh2VgNvkDNZ5BN6yuec6NRnWcgW2vtTCuH0TsBpmClMuy4F66
         uC6tK+BAQnaI+D9I8zcJcd6cnXLXBJx+zxVj4g7zzIaQvajwnb6h1q2Fu559HUHLxxDd
         HS9w==
X-Forwarded-Encrypted: i=1; AL+hErGY/s7NTARoaixPC4czS7a45Y/WQhZOa7wRCGYVKbIEazwVDjX+CV1xGboTy5yK06oF4SSs3u9TaQ==@kvack.org
X-Gm-Message-State: AB4q+uEmHbXpQUCBUDB4Nbq+EM6r0tM5G5VaRlYAcECJZTVGpcNLlX+A
	f+CPtPspBuDKyTRMwdyLAWUoKrQbZMPWTYuv3V9fz+Cv4MWyVI3OA0RS
X-Gm-Gg: AZFdTZfxUuLmk+LxmUgesQ1ggHZPYB4YwgmyF+GQeoX+DHeUlLV2q+5StxYQsUGX7Xa
	OLPY6Si8Y4xRo3kADtYDz2qZ0x+8ZSV4tFY1ehT+fPRfSPw20nJ3ZV7WCUaQELgbHYd3ahN3Wp2
	yPed1xCD+/RSHAKIrlyIjGh6lvKt7rBs56ABX2nFldcbr9uP21B2JR2WIrYD8z1RWwbdpVKK8fd
	QjdRxzvQc4jtnztd4uM6gnD5Erq1CoA5+EnvKLEXy0OUMmaY2d8Io2WkcgBxP2EBhYj9xuPSSKF
	/qNPBuA2+F14LT6C3jr5pPH3AcS6O4SCpZM9WFgEUz2wMXl0a6ZQGIzT0SLI1dws/rr69LLwmGT
	LKruoJ13TNiumPqJpHFaVdADAZZcbCqDnSMzQu6U4Kha0LCWRhPmhrisg1QkD65JuQMQRsot+Au
	mXQOm4+94EYzrTHJsb0UFhYLMzHnvVDpgPW2uq/aMzrUmD4qJu1QL0KC862fPuGMybtxmGKgYKN
	t7Lf4l4l/RJ0sBMA+m52GwcW2okg9hyE3yvlXOxdAwoph1gy/VL70OI41VPty5vH1wMzXH+nGvY
	HE/Y/L5Wpa3+oeW55HDsC7xT5Po9RTxye1i/81mfNuZc3XCTcUm0EimyL7VVVKLawlzb3OmRQ+U
	=
X-Received: by 2002:a17:903:184c:b0:2f1:5992:73ee with SMTP id d9443c01a7336-2f42c55ced3mr9438575ad.52.1796776985985;
        Tue, 08 Dec 2026 16:43:05 -0800 (PST)
Received: from NV-J4GCB44.nvidia.com ([203.18.50.8])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5708sm4114715ad.17.2026.12.08.16.43.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 16:43:05 -0800 (PST)
From: Jianyue Wu <wujianyue000@gmail.com>
To: muchun.song@linux.dev,
	linux-mm@kvack.org
Cc: osalvador@suse.de,
	akpm@linux-foundation.org,
	david@kernel.org,
	Jianyue Wu <wujianyue000@gmail.com>
Subject: [PATCH] mm/hugetlb: preserve HPAGE_RESV_UNMAPPED across VMA splits and mremap
Date: Wed,  9 Dec 2026 08:43:00 +0800
Message-ID: <20261209004300.110088-1-wujianyue000@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: kn8imx7xws85e8se3fg8k7n91kub6htk
X-Rspamd-Queue-Id: 56C86120006
X-HE-Tag: 1796776987-936014
X-HE-Meta: U2FsdGVkX1+QNURud9AHthaUainrDKFZVnOHfwsNzpIAyfyJHsTfR6n+hegLB+JHn8fpXcbDGVLezjLP10l/nxXADwXWyqolYsWHaSsAOGBGg8t+DuNQ8gEqj1omJPy8n3idZPr5diL62MEhlExi4+RC3EM6yBgMNwGaPhO1Be7mWNkBmmRZhItQrwb3xz7Duczj8rM9j6VZWDZjqfrbMuPokpGh7A7lJwc4wyRY0ESTxO4bnGrPy+0Qc0yx8jZoIg9xTuW7fl/Mh6f7/ZvAAYbtwM1h1sxWogF3nMPh/0udPxkmYu4exP7z7cG9hXPy7LuvZCHm7U8VMRSZN0J8g3EEXokZ53aRJQHlwbc7ddIyLkHyePZupSDMCIGJJj5SD27ArQvneBC/Hy1IvRM75TkN7eivzxkdFQzK8ilCKQClA1vmx8nHZUXf8nBu4mWLz6YTa6N3DBtUUS7SLWoEUfxV0FOc77Nge+dOomdf+HfHe2BZ6Fx9TouEZPpGEve7HDpjpMgotcvs0mzlt+8zNW+PArsUZ24XL6hW8IfZxZi3cA8iL5TgJl+UrCwKP0d+pGCd/uYvb9VlXQV9nAR0Ha7TMulOz/8TPTWjDUESR0myD3lQyl2aW5sW6VXvPaXqv+RSi+DsbuLOuHhAiXcE9OUF6rpbFKhj4arqqXqiR+mv5ikDFWfATpMymdHa4TStWljv5tItuyVy9B+I9VYQn1vZ4MViWmEO6OE6W0tD702A2lLnJyzO9UKwc4PcPudesyqpcbmuO/qzdXn7nQsx8JushBWR8AMnuotutMVWTouE+ACP9al8S30lMef6sBHnbt2QpSobs7GyvLSKQWzTASUnNv3s15Gmm4E8kVJ6Nv2n3lv2CZ+VWvWRm62NA0zkLfDQlYIztAlTM/4TTHGxv41/bh5jeHnQEdON0NqlHnJ8Fmf0cBJxT9JH3z+TNiOzqa0U+NXW/LUVNZGqgJv
 KfyX/wmI
 l6rA8ZPaR4iqTocmkY5Dic3iRJVk4m9aps2Gb4aKtr6yvLvTGKcxCMQY48fckd5SkW2/FUjTp56+3yAgiXBd1iBl2BD3MLNVQzaIRFSKMNDh4se+7YM/C6uUFk3iTnrgc/atLdeJgpOXZlc9fy82drA1VnchY5K+d1j7+cKtCru6VP2jH6zGdh0OCTHscNIi0nHhlQKo25Tbj5wT+NedGVoijT01WFpWl9yezNKti5z8DX+RhZG8IfmdbxDQ8S4xXZfgfGOFChh4a5p+J+IJhZy1PrfdD8R3LS67Lsxoo/lq3IqehyXNO0Z7HC1JpcoPClSjpFvjseOU+5PdO2hWx8PxmFKIdncnOup/trqV2rP+DrIT9ArfD7tMxymqmYTT5RYQGrezgOrFhzRu2UvFaNPiOo9jQ2MLyrgGfnF6Fs3xaRFn3HKYhWJvTB02U70+zJsxwBcPWKjr+BVBr+bGyobMunTXiNWRMaWVDawKoFeunKDZeMnSo7ff4ogz1VFZaBXwY7+9cR//S5IESSV0lXaItJJ4BRxw0/Eu82Sz31hZFUMvM8VT/hFhRrlw632SX66i56KRfyXMHfGNuvqRDJp5aWTxQ2ag8IYPsJmLoloHGm6gwVs3WaCYvZ9+6vACix1uwbZmJJJoZ3v1EZSfDamRfrcSMphqHn3RLXz/dya0EtM63VaHWRlBOOqgPQiTXztQ8bdvW160qzOYw2nmUqrZQWVX/Ah3lZhWg+PsjAA5R3zIHjNdrK6Yvv7VoB1DIhgNUVk4dlIQEi+4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Based on akpm/mm-unstable 6e0881316159.

When the reservation owner cannot allocate a CoW folio, it unmaps that
folio from other private VMAs. It sets HPAGE_RESV_UNMAPPED on those VMAs
so later faults return SIGBUS instead of silently replacing their data.

A VMA split copies vm_private_data before it takes the file rmap lock.
If the owner unmaps a folio in that interval, it marks only the source
VMA. The new VMA can cover the unmapped address without the flag.

The same problem occurs when mremap() copies a VMA. The owner can unmap
the source after the VMA copy but before the page-table move. The move
then skips the empty source PTE and leaves the destination without the
flag. A later fault can silently return a zeroed folio.

Copy HPAGE_RESV_UNMAPPED from the source VMA in hugetlb_split() and
move_hugetlb_page_tables(). Both helpers hold the file rmap write lock,
which also protects unmap_ref_private(). Copy the flag before completing
the split or moving the PTEs. If the owner unmaps the folio later, it can
find the destination mapping.

Fixes: 04f2cbe35699 ("hugetlb: guarantee that COW faults for a process that called mmap(MAP_PRIVATE) on hugetlbfs will succeed")
Closes: https://sashiko.dev/bug/linux-b89ccaf3-004c-438f-993c-41b1dce2da11
Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>
---
 mm/hugetlb.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index a0f25fbb1a74..32277cafdad8 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -4982,6 +4982,14 @@ void hugetlb_split(struct vm_area_struct *vma, struct vm_area_struct *new,
 	vma_assert_write_locked(new);
 	i_mmap_assert_write_locked(vma->vm_file->f_mapping);
 
+	/*
+	 * The reservation owner can unmap folios after vm_area_dup().
+	 * Copy the source VMA's flag while holding the file rmap lock.
+	 */
+	if (!(vma->vm_flags & VM_MAYSHARE) &&
+	    is_vma_resv_set(vma, HPAGE_RESV_UNMAPPED))
+		set_vma_resv_flags(new, HPAGE_RESV_UNMAPPED);
+
 	/* Shared PMDs require a hugetlb VMA lock. */
 	if (!__vma_shareable_lock(vma))
 		return;
@@ -5364,6 +5372,10 @@ unsigned long move_hugetlb_page_tables(struct vm_area_struct *vma,
 	/* Prevent race with file truncation */
 	hugetlb_vma_lock_write(vma);
 	i_mmap_lock_write(mapping);
+	/* Copy the source VMA's flag even if its PTEs are empty. */
+	if (!(vma->vm_flags & VM_MAYSHARE) &&
+	    is_vma_resv_set(vma, HPAGE_RESV_UNMAPPED))
+		set_vma_resv_flags(new_vma, HPAGE_RESV_UNMAPPED);
 	if (anon_vma)
 		anon_vma_lock_write(anon_vma);
 	for (; old_addr < old_end; old_addr += sz, new_addr += sz) {

base-commit: 6e088131615932d9434d443b97ec29084b5e96c5
-- 
2.43.0


