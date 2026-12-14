Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D660D606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 12:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bgj3nJHm
Received: by kanga.kvack.org (Postfix)
	id 07AF96B05B2; Mon, 14 Dec 2026 07:49:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 052BC6B05B3; Mon, 14 Dec 2026 07:49:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E84126B05B4; Mon, 14 Dec 2026 07:49:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C47466B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:49:45 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 5F0471A038D
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:49:45 +0000 (UTC)
X-FDA: 85542570330.11.2F002D6
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	by imf21.hostedemail.com (Postfix) with ESMTP id A8EA21C0014
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:49:43 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=bgj3nJHm;
	spf=pass (imf21.hostedemail.com: domain of wujianyue000@gmail.com designates 209.85.210.180 as permitted sender) smtp.mailfrom=wujianyue000@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797252583;
	b=2D0lyeHeCFKuTxQjMUam1w0/NqznUg3ptWD2yts3U7L0q8b9EaH90OaZWngGj4FUNZQA1e
	q2IZMbHOoz8me4et0oBIJwnKqrYTe3gDXV6MML6kSnp9XhqJZOdKgbeIVfv8eUkBqcqksm
	F3idOeyUSTyNlp0hLub8Cnu/e+xxHYs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797252583;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=mYZa7LOIogBNA78GIFbV+8tzKMYt0HjD5BSb6Tam+nA=;
	b=UuNtHKp5grwveSiqeOejGiomcHSOdkXigWW30/51bb6VrNgcvLpja4dYuI3nlMPfPHvVTt
	z1D1+Mbk9U6W2fwJPKIxZQJIn4pcUDu4KoxCBYuO+wsT05hcxm8YKpdSYtK+2F0zvVuZbB
	Vy03DB3gdXDDImNTCuoUq7IGTCn59dk=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=bgj3nJHm;
	spf=pass (imf21.hostedemail.com: domain of wujianyue000@gmail.com designates 209.85.210.180 as permitted sender) smtp.mailfrom=wujianyue000@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b2f59de176so2362072b3a.2
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 04:49:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252582; x=1797857382; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mYZa7LOIogBNA78GIFbV+8tzKMYt0HjD5BSb6Tam+nA=;
        b=bgj3nJHmXqEhdp8KqTD6pE5ZR9hQAgEAjK0k0qigmB7UXYwW7GggIPrSKD+IYW6jXa
         lo5SN3BRy4T6qWPIwsV3UJjbPpGICbBW7bpC7UyNG+g+JAd3ib0XfGZZoVwRYbXmf1ys
         M33UyvwvRlZnE5SJJNhj/ftlrFmOz2pdcFnhHDyZmg7VyajgvZBfLKDQk7cCFNAJNAz0
         LYmjEyXXJKquvZnLe+dwK8L1ZhvRnCcwgBrenYpwARI3ceHyThS1n9hUo5DPJnN0MSNN
         5n6mucCHsrh1uBn/Lw7Tov1vY7PWWXJnzQax7FR7zgsp9hy3ny0BXHSl1hTVpo73i7Vh
         50nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252582; x=1797857382;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mYZa7LOIogBNA78GIFbV+8tzKMYt0HjD5BSb6Tam+nA=;
        b=tvMYZf1l30/1uiveLvUWdCmXq8ZXpTGn+Qz1oQneRuQjaaSyJz1dWqbcGsZfWiKucJ
         uDryDP2/ONEKBlOp16IDKyAZQL+siYy9u71yRCBZodT4d1jxe2gg6BBrDAcPKTomBK+7
         ZKzsDDbV+7jFQMyAsmxMpKbiiJPPaOLphntg9tEMW/MofLS5QZW+2Dz1XgU60rFRtx5W
         oMCEyUunevtIxzej+Vi7hFOIH9bp2khbL2XGbaoIzRPtGSZwM1O/vFwjP/mdCfygtl5I
         jSkeWYdihju4mrHrQ/XJuVwS/nPXCe9Y46syNalYxbykzw8UGa4a0PmVJrStj1kg82Vh
         Wv3Q==
X-Gm-Message-State: AB4q+uG43PoDeLvnGWyD8n1zZDjY46iR5BFPIR21Z13f9hW4hr5qfhdJ
	1k6aEUYUaAhN7EYssWkxIWt4Kaoh2diyajt16hVe6WkGdzmRTgDIRI4J01+k9X15
X-Gm-Gg: AZFdTZfyN3PMEkfxriafcTAQcF37F76lbN/C77rRuaFVqDkFBunf0g0zn/638ujKfG2
	UIll+dUO+dO/aN+3v14kJT+/ksx598GQX/X+RoAWVBS8+jAqLWag5TlClRleE678xE8cb2OiaqU
	8jwlW2CANVSxBVXAb3CS3vV5qvjcXS03Vi6XAEMZxnaGtypib1CHR+kZ/h70/Fz2CGGzgf54lyA
	zrTm/lfLQz3hBPtohOev86X3/AIi/jwtO7XMoacT8Y6Ln67dOHGXbArctjBcBG03Wy8jb0t08Mb
	Dn2gljKlI3195BsfJCfnFbPGFV5R52R63rTY+JEZs2rpRsp5EChaXnmNtpOmaQGZYsZ7ie71DRW
	rCT0hwAdQgpMcCSHWjY6NMUGLN5Mlw2H0KOnCjtgXJReIiOgbn9odYXH38eW8c8djTCLYCbvtuh
	v+ZMqtZ72FPaOA/rHGzGaALrCJfKCSgYbWjrRJeRA9O2FJOGzEkxY7VREO9zTVhXgr53UeWF9dY
	ykZrij2lIy2aUA6zd6vqiSeE2TjegecL0ueAKw4Zow2n135WBTdBlcN0M1KUv6e4Ts70C9qKxpH
	30IBoptfUA14f0RRtaUV4y2MmRTJbHx56jytCdFDrExKjv+0Qo4IFZzPIqjw41aDd8kTazW1qJd
	pEnBHyOOnjkA+YJgQjB41
X-Received: by 2002:a05:6a00:2d29:b0:8e1:bab1:bb7 with SMTP id d2e1a72fcca58-8e9eb49846emr4579793b3a.46.1797252582422;
        Mon, 14 Dec 2026 04:49:42 -0800 (PST)
Received: from NV-J4GCB44.nvidia.com ([203.18.50.8])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4564a883sm3540255b3a.47.2026.12.14.04.49.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:49:41 -0800 (PST)
From: Jianyue Wu <wujianyue000@gmail.com>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	muchun.song@linux.dev,
	osalvador@suse.de,
	david@kernel.org,
	Jianyue Wu <wujianyue000@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] mm/hugetlb: fix HPAGE_RESV_UNMAPPED race during fork
Date: Mon, 14 Dec 2026 20:49:38 +0800
Message-ID: <20261214124938.10926-1-wujianyue000@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: A8EA21C0014
X-Rspam-User:
X-Stat-Signature: ucjsypfx4xyop5fgy8eomeeokke4wzpf
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797252583-6522
X-HE-Meta: U2FsdGVkX1/0qd3zzhJcy1pyoTD5gyBwU3li1wlJ8gNL7WOkFYZT4DhO2Fzseog2gLIqVfhW+sxrNvvoMOJ0yZKrSRteE70rREcS8Ca6dHhTZvIXI+IcXU25XZs3Ww+qIMTgetzY8fV2CjlSrMflcFDyuHOmt/zLXmNnpqj//2LQArakrOb58+6LbPdyng8gj9q9i42RmTkcVZlDg3ucVu1yq6CL4BMnAUk48s/M0SR4hQSJY8NChMNPzxQQjZqpTe6lkxTVdkrEdzlqxsAJJXli6saCTSYVdSuUryMaCBHVetuhaGbNrCMgAd6xNI9HemHgPBMzJsSL8lf+uyw6FCmsXkEzWagbq0icJxeQ8QJTVLRBStFKRJZngTDHsyuyhCYXhanw8KAVDh/eO404xGxHuwUVW7h+wforYOcfpYz8nuiCi3SkunvRCzH62W75FAx+CnCB9mpFCfvcwT33o3QPxIGaL1lMnEJU82ATty+nSDLx88dURHTLDtj6g5gRHwrEEykABAZpYyjnsHjPQvE3UVfNWTA4S2owSnonWucJzI7rMJa4rB+rc06QCmPkvuk3sy+ODdqNozIMKYuS9Owonrxex7baaHTqoZAYCGAQz7Kcji8mj0JYNuACpLTKIEAJPbr+YO+diPnLn9zy+GmCOf3Yw6y8X1Ye7W+ryXqGmfCekzERTlAS8lo7/iWzAKAOm5Zwml6PhkgStYvssZNYbGFTACOabeBfEbjVnXiP4Y3aEyyvuhSsatkiMStAEzAlbmJakDkzZGVL3JLGvE+zByFJc6ViVfeXEeyV7oJlJw8ugDo7PpCAufqs2zcVCn1k1NxjVqKm/6YMZrHjyCviKY1gxEFVXCmqSuinOWtocHVXYuPxtH+zmYmMzOFf8zWDlNXUPqpQRFSYlbxWrIhHp/1U99FXk9+IQjL0qfFvGgvS+E4xMP2BygyBT+vjfk+6U2PSdVXfe9Ny7vi
 16GRbL9R
 IoRhm4JhfpheAXesPk1ca6txKXuw1SoUCjntXXhunXRdJyZk8ol9nDDubOGEtZ91HXbjHG2dlpLVyuPMRJGSe8sUw+6EoMecNOJGi7e3YFQmvh0RFnFp0ZEp7Vrhi+HVZhwd+nUJeoGl+JhpjjC0GlIpgguGnB1cXc5NmXYvbLDgTWzKZPyiLI0ctKAhbneG7ZpwMD9fl00VN/v2+hwljWQxjzWdJPWMqop5JGQF6rqhnXzARrjZfWat6VyWmyqfiQTxV/Q5RCGSYwRnSjQ6g4nfxGYouotXSJNAYo42DaSQ4G2/Pb1L4NdFl+fggEXXpeb7n0VHQKeGleUADrrTIS39waIAfd5rbQ7KvqA6gXY/PE14MdflSi7DfhUHHsTN1AfFShghCSIASPts+osmuZSALFoQWjJvObaWRmer1Gixsvp9nZUvt9p8xjys+UXdlgeWqqRK921bKvypP/hyVu4Cl08hdU8S3tzCa0aiNqnCjlM1VLY6KtxZVYUZapsYd3EAS3a8ebDBJ4EwOO6Recvw+MoHilkyQQPIZvHreU3NkvQ9jybUEj2uE4pKptP+HofnoUdsJK61u1fu8VVYbsiY7FIyAPBplTywt5twMGc2Gzkw4sIOhcYeppHkN2ZFIKj3CmlZ6jEd76SlHeOFA9K/ZaBu1mM++4J4QnA3ZWStCMCUj67P4Mi/qOFfgzk3kG1bapICDtmneHf07gX2rBpNqrZA31dT6zUev5frF1jdu1eovga5cilf8BqAPSsSkVdgvbS6e5ju3/qoaKr87QqKsqQf7+lHJLUPs
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a reservation owner fails to allocate a HugeTLB CoW folio, it
unmaps that folio from other private VMAs and sets HPAGE_RESV_UNMAPPED
on them so later faults fail with SIGBUS.

A concurrent fork() in a non-owner process can cause silent data loss
in userspace: the child VMA is left without HPAGE_RESV_UNMAPPED, so
instead of receiving SIGBUS on a page unmapped after an earlier write,
the child silently faults in a zeroed or page-cache folio and continues
running with lost data.

Fork copies HPAGE_RESV_UNMAPPED when it duplicates the VMA, before it
links the child VMA into the file rmap tree and copies the PTEs. If the
owner unmaps the folio in that interval, it cannot mark the child VMA
while it is absent from the rmap tree or its PTE is still empty. Fork
then skips the cleared source PTE and leaves the child VMA without the
flag.

Propagate HPAGE_RESV_UNMAPPED under the file rmap write lock after
copying the page tables and releasing the PTE locks. Because
unmap_ref_private() takes the same lock, an unmap either sets the
source flag before the check or observes the child mapping afterward.

Tests with widened race windows reproduced the bug in both fork
windows: without the patch the child read zeroed data instead of
receiving SIGBUS, and with the patch the fault delivered SIGBUS.

Fixes: 04f2cbe35699 ("hugetlb: guarantee that COW faults for a process that called mmap(MAP_PRIVATE) on hugetlbfs will succeed")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-8d49b487-32a2-4224-a715-3a64aecb3fdb
Cc: stable@vger.kernel.org
Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>
---
Tested on akpm/mm-unstable (06d5d02207fc) with and without the patch.
Both versions built and booted. The hugetlb-mmap, hugetlb-shm,
hugetlb-madvise and hugetlb-mremap selftests passed on both versions.
The mm/cow results were unchanged, including the existing HugeTLB
vmsplice XFAILs. The basic HugeTLB CoW after fork tests passed.

The widened race tests instrument fork with a 500 ms delay in the two
windows. Without the patch, the child read zeroed data in both windows
(10/10 race cases). With the patch, the child received SIGBUS in both
windows (10/10 race cases). The intact-data controls always read the
original value (10/10), so data loss appeared only in the race cases.

 mm/hugetlb.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 1247da08a90f..2bbba957b10c 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -5312,6 +5312,21 @@ int copy_hugetlb_page_range(struct mm_struct *dst, struct mm_struct *src,
 		hugetlb_vma_unlock_read(src_vma);
 	}
 
+	if (!ret && !vma_test(src_vma, VMA_MAYSHARE_BIT)) {
+		struct address_space *mapping = src_vma->vm_file->f_mapping;
+
+		/*
+		 * The reservation owner can unmap a source folio after
+		 * hugetlb_dup_vma_private() and before the child PTE is
+		 * installed, leaving the child VMA without the flag that
+		 * makes faults fail.
+		 */
+		i_mmap_lock_write(mapping);
+		if (is_vma_resv_set(src_vma, HPAGE_RESV_UNMAPPED))
+			set_vma_resv_flags(dst_vma, HPAGE_RESV_UNMAPPED);
+		i_mmap_unlock_write(mapping);
+	}
+
 	return ret;
 }
 

base-commit: 06d5d02207fc94884d7412056f4ae1e685d0d886
-- 
2.43.0


