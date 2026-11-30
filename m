Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C27BC606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 16:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mcr9iS4A
Received: by kanga.kvack.org (Postfix)
	id F23D36B05B6; Mon, 30 Nov 2026 11:04:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EFBB96B05BD; Mon, 30 Nov 2026 11:04:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E11B26B05BE; Mon, 30 Nov 2026 11:04:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C69B66B05B6
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:04:22 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 438D840B31
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:04:22 +0000 (UTC)
X-FDA: 85492257564.10.F2C3909
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	by imf10.hostedemail.com (Postfix) with ESMTP id 878B0C000D
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:04:20 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=mcr9iS4A;
	spf=pass (imf10.hostedemail.com: domain of 3gp4NawQKCFU09A73BB381.zB985AHK-997Ixz7.BE3@flex--dmnk.bounces.google.com designates 209.85.128.72 as permitted sender) smtp.mailfrom=3gp4NawQKCFU09A73BB381.zB985AHK-997Ixz7.BE3@flex--dmnk.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796054660;
	b=b9uK6A27TR7X8fso3FSoqUS+xcl+L6HRdeFnmQcYG+FcLbzqUMlv5jT+ZzoWjxpRxJy+mf
	PsJpYV1Q10l+3cf4vaHWlfyshtp4zZlXt5E09tYQJqqg0VKMarBWbVbzsyUyWizIsi1TNQ
	2d+3HMD2FUgvjEkQ+dBW2E14KfOQeoI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796054660;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=AKR3RyQX5uLHfVdw8uc0lz/8vGPfHB8wvP/ucnuC9MU=;
	b=SVMADK1ZBgRZLvUpDroUjCmFe7oRqcgE7iOHA+mBqRs1x8CNScl2aPBfMRF+3TIqrnppxS
	yRuEjPuUvEoOwnlhAvQNe1HEW5jb3L5f5wz9h97aSCxeYswm8Z0SKAvqcO3uzCOwEfSTHi
	Ffn8nAF3UqdA9CuQrN78ZHEKFL3/k2o=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=mcr9iS4A;
	spf=pass (imf10.hostedemail.com: domain of 3gp4NawQKCFU09A73BB381.zB985AHK-997Ixz7.BE3@flex--dmnk.bounces.google.com designates 209.85.128.72 as permitted sender) smtp.mailfrom=3gp4NawQKCFU09A73BB381.zB985AHK-997Ixz7.BE3@flex--dmnk.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a35db2d6b3so76519695e9.3
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:04:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054659; x=1796659459; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AKR3RyQX5uLHfVdw8uc0lz/8vGPfHB8wvP/ucnuC9MU=;
        b=mcr9iS4AkyhcZPYngfL803FW+fciznvt8ycl8059dzZryy3AzejtalG41QmNvigcCj
         biD7hyzeRPGZA2WWdA1lyoavuGxEi6LVtnHLTzk+wjQZzH7Q0G0yowMJeQVRJWIgKSwk
         t/rBnWJCpcRYYrRoVkmsojYm4obGXs4Wg0H3217fhPPbGD90rZS3xCdlO9MguQQfKneH
         PFSygdVqJ/xK3Uf9grA5u8eEDVB39PdOm32gx8sD2pqkxer02apfu9/FPyHEeaNNoCQr
         AU3dJ8zVmQPq5eBpvljm7bZX1Koviw2Dy31+mRw3q/oYNiwGwVXtbBJhQQvDGARwfK6F
         1pQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054659; x=1796659459;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AKR3RyQX5uLHfVdw8uc0lz/8vGPfHB8wvP/ucnuC9MU=;
        b=bbdJvL578LyHTofyfFACKI2mKaQpTVIy1pRQ8eCdfd5CwMQOV4EDwpiiorasstwYaa
         u2ug/2bBKaR+20eb2UfnYD01vmGPB4eQb6kBqjxJlUh5ymg0qDXKoJE7/Up+bYpNiKAI
         lYhM0a70FvgmRirSF/RwoFQR3u8xTVH40cxpSH9n3yu1jJh0BVtAtOKnrXHtbxu7oRPE
         xw7gDHg0AeXIx6eCFndyRYYLTmRgE8gonNgWEDmO5ujZjs/k1s2WlWM5ibaZ/h3C52ce
         4pZRLPt+GPUZq/6dp1Bd78ZtynEVZAzD5U4uX3SG5I/h7f/KMtZkqMTPKoy02BarVf1d
         jzQw==
X-Forwarded-Encrypted: i=1; AL+hErEZflHN+d2s9I1DakzzuixXGUj+mPUC+Ij6nWPnmGb55bHfN/a8l4VeYUFCEFJaqCSvWU43wbAD6g==@kvack.org
X-Gm-Message-State: APuU4Z/3lLtcMYCjDr4BgrAH632hk+ZF6PvXB0CyDvzcsN3IFvLowvjc
	2YLPor5YptBWHR9mBVUKsfVk2Hq8FAcfRmfcliFM0nDt8mEMoczRZUkV+g17j47qA1DVLzjucw=
	=
X-Received: from wmcn22.prod.google.com ([2002:a05:600c:c0d6:b0:4a1:f1e1:c6d6])
 (user=dmnk job=prod-delivery.src-stubby-dispatcher) by 2002:a05:600c:c84:b0:4a8:9a2f:d27
 with SMTP id 5b1f17b1804b1-4bb8881f47emr706398795e9.25.1796054658731; Mon, 30
 Nov 2026 08:04:18 -0800 (PST)
Date: Mon, 30 Nov 2026 17:04:17 +0100
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261130160417.2643255-1-dmnk@google.com>
Subject: [PATCH] hugetlbfs: cap shared mmap reservation at i_size under F_SEAL_GROW
From: Dominik Maier <dmnk@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>
Cc: Lance Yang <lance.yang@linux.dev>, linux-mm@kvack.org, dmnk+artist@google.com
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 878B0C000D
X-Stat-Signature: 1hf6sqi5ydido53cy3ic8kbggruckzfp
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796054660-109670
X-HE-Meta: U2FsdGVkX18oX6HmlpuxPfgEkVPjybuXYkb5y3FP/o6gqS4u8LNp9GOyt+uVFtj67GCIPtprFbUAaD+GsRiyTrPVlM+orAYBwsUQjfa5USTz1hkl4eDL6gkJfv38dXE4xFtqAmxB0RYPfx5iblUvi8IFysCDqyGjGAYe/l9m8UAk8/LuESCPL5rLTK0bscqWjMN6cudGrWVdiH2q6T59QuCA9aYjY6U5UPQKWl0Hf2U+yGbP/wYhAi/ESNxcpgTKAxGA4k2sLhTNvgs2sgm/bBKdpWXYADcXUbnImRwg9Vn0AufJsPUrLqKrl1yrC7jc1lGh9nYV5E0X5IkgYeod24hVzoLPVOInTWYiobHClHNUK/6apr+yKis92cW/EWqdErKtuHJ6zbi0BGN/PhQ7TSwkwYeq7aIRhwfOo9AcbbZTvl5edX0Qw9zeQUd/j2KvxskUf37WGJqgMmtW59Sbllygi4QhOofScmgVlDb08dZq54kFn/0zQae5Ritp9BN+q+93ocTlO4UmRCQOLQV9x7chQ6fFYRgcPsPICUm7q3l1/3OP7lh61yVtd+XiAhFHVvQQ4cfmYGCZ2R+VGaPzgCvOQjLc7sZ1tcGUb1NgsMBZrBX3KJmkK3QddXORmQLGInzJKwU9Gj7bik0AIMR0/YEyjmx+YpFmId4B9yr0oRLQqxgcqawYWEgDtx7COrUMGRd2bVybUDihEj34pMYDHsllMR0/+X9yLNxbAeiIug3Zrto+TtaUlRNwTRXpB8kcOOCYcXwQ0rnxY/BYP6ZrXv7Q4N69ikijhUZQfYV5fXg15q+jxvPForOIq7boWGtjCgHbC5bK4OlZ4ij9D0+ndW6NcUg5vFppfx4ueYQWFltJlu+a10e42wBON4UhEY7wtf85mItLenhF70vIwKrq+kWMkD1IHTmnuFBfibVLRhSyABqrTBw36fM2HKjZJ/586+TwqRyVZSzIfiHb26s
 PV+02dxs
 u79jDgn/nMFDjrboZpudMycSiV8p9elAOZ99iGNMlApNHQoDjddDyex4v89kx40zdblynYFhU3BnPH+jtwzpfh9daD0pXgXo76ABmi8SXCX/BiZEs13JF4KRu6mYhjdrU0N3q4N1Q61JbBGYviYCFuwwAtZMu0dvsHs/7l174d4/UAAKorOw1FtkvNvKzaTBkMwgWZEIETaZvO4dA4yH4oavLWqSktm8NIgrHsIV4pf2jmCQzLGtu9SVUD4toZaXWYzNianBi6yCkAv37xvIA1ZiqD38btnK6VZOi7MAwAC6cCRjnDdiq/YpyE/tWK+r/2G5WehkPOYJmErj0aE5kl7c3cje3JovXHCycXeYS30MlVESLjs00BymHDJBKw/btW64EkH5dqUNFCpL+/GwbDFUD/3E0ZGajZd2BiwcPEphd3x4h0oUrEn8LWadzut6N27jmNQpm0SywNBjOZPa1Omq2pnldlPF5B6dFQcl46Y8uI73cYaGy87oT2eVmrdtWLujXX4cJADH6Aqzre7K+AjEU/uFRTZ5xH8s7g3conaQJBHvH+QEHIeOz95wzQZMH88AonOV9LAce6C2pchNHgynrzPPe9C4ksUXcpKZYCB1m5CNEsG+lRd4JGZ18Zx+hkN70ISC3H/irVnM6NfXkT6rysMxV6ag9EW3SdMt6LiuPdKToqcNGZOYikizrNq68jO5Gmioyezdear1+fGyjeMkruLNb5C1pUZ1A34n/JDH6zRVdLZk6i5XZryGH5sO/sqfAShJv8bpe7lTh2BBDtzYqFqRkDNowYlh7Y1hlPKLF0wd7vodp5CN57Pu65V7E7UXYxoq83F1pAFTGLeNm0pmm85Cn0+WkFl+iTPjdrrGdGaqaNIZNsMW1HdyxcjZvep7xlzIOL2/w0qM8eiEh0y9vQqT0FNyGDJkSlaCRd38smTwAe3VKSFcL1A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Shared mmap() on a growth-sealed hugetlbfs file still reserves huge
pages past EOF, pinning pages that can never be faulted in.

With F_SEAL_GROW set, mmap() no longer extends the file size, but it
still reserves pages up to the end of the mapping. On shared mappings,
those reservations beyond EOF stay recorded on the inode across munmap()
and remain charged against huge page pools and cgroups until the file is
truncated or closed.

Cap the shared reservation end offset at the sealed file size so mmap()
succeeds without reserving unreachable huge pages.

Fixes: ff62a3421044 ("hugetlb: implement memfd sealing")
Cc: stable@vger.kernel.org
Suggested-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Dominik Maier <dmnk@google.com>
---
Based on mm-new (atop "hugetlbfs: do not grow a sealed file in mmap()").
Follows up on: https://lore.kernel.org/linux-mm/603ff6af-104a-4b00-8f66-94d7f79fa540@kernel.org/

Found with an AI-assisted code review tool (ARTIST) and verified in
QEMU/KVM across F_SEAL_GROW shared/private mappings and unsealed files.
 fs/hugetlbfs/inode.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index f1a8208ffc81..3454d51f78e8 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -101,6 +101,7 @@ static int hugetlbfs_file_mmap(struct file *file, struct vm_area_struct *vma)
 {
 	struct inode *inode = file_inode(file);
 	loff_t len, vma_len;
+	long from, to;
 	int ret;
 	struct hstate *h = hstate_file(file);
 	vma_flags_t vma_flags;
@@ -150,10 +151,14 @@ static int hugetlbfs_file_mmap(struct file *file, struct vm_area_struct *vma)
 	if (inode->i_flags & S_PRIVATE)
 		vma_flags_set(&vma_flags, VMA_NORESERVE_BIT);
 
-	if (hugetlb_reserve_pages(inode,
-				vma->vm_pgoff >> huge_page_order(h),
-				len >> huge_page_shift(h), vma,
-				vma_flags) < 0)
+	from = vma->vm_pgoff >> huge_page_order(h);
+	to = len >> huge_page_shift(h);
+	if (vma_test(vma, VMA_MAYSHARE_BIT) &&
+	    (HUGETLBFS_I(inode)->seals & F_SEAL_GROW))
+		to = max_t(long, from,
+			   min(len, inode->i_size) >> huge_page_shift(h));
+
+	if (hugetlb_reserve_pages(inode, from, to, vma, vma_flags) < 0)
 		goto out;
 
 	ret = 0;

base-commit: 0bbbdf85abf48b019cb8dd7a6e87f0a8995fdcd2
-- 
2.56.1.911.g883d8bcb20-goog


