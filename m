Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CD17F606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 00:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pcteUVT0
Received: by kanga.kvack.org (Postfix)
	id 96F386B00EF; Sat,  5 Dec 2026 19:43:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 91FCE6B05B1; Sat,  5 Dec 2026 19:43:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 835686B05B2; Sat,  5 Dec 2026 19:43:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5CA836B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 19:43:54 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D58E3160741
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 00:43:53 +0000 (UTC)
X-FDA: 85511710746.06.3B9EB08
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	by imf25.hostedemail.com (Postfix) with ESMTP id 1ACB7A000E
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 00:43:51 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=pcteUVT0;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of zcliangcn@gmail.com designates 74.125.82.47 as permitted sender) smtp.mailfrom=zcliangcn@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796517832;
	b=XSMCL1bi5DXxu8lQEUaWUsQp5hZXN7PhMHiAC75o/yNW2qLU1ZmmSX2XvY6VcRcptKSoWJ
	0pH9JilwopAu/d7pHG8yOhUeYTv/WNqH9dQc7OocJSfAo+MkyK2VFOb9fWJcTh28dsekMz
	fxMveujAwmaIP6XdvP7N/V5msPIvVNM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796517832;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=zbFv+/zRT/tYtUxRnXcczz39tsR/Pm62fLdvNUFk1EU=;
	b=LFxtnlj0Lqy1EJ1HlR0/RTeHFjaNNkM2E3Hmc4R/JEqdFFVMQYqZfW74IWuv/ZHdsMCWDG
	JlmY1TOe0j7jUu/SBz9/sw1FB6zhN5lnIUz7MspbYN0cVUvjshFeh3n3OTOumkXs7fuAi4
	ZMhbvF83nbaYZ8Abkz8MKnCT+/r3tsM=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=pcteUVT0;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of zcliangcn@gmail.com designates 74.125.82.47 as permitted sender) smtp.mailfrom=zcliangcn@gmail.com
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so3686014c88.1
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 16:43:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796517831; x=1797122631; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zbFv+/zRT/tYtUxRnXcczz39tsR/Pm62fLdvNUFk1EU=;
        b=pcteUVT08ORa5c8rY9AuZ8tw3MXIVfQ67JBZgLsLAXgD9jiNIalNACZndAA8ekVJ5q
         E/UyPdJT0w58FTpkmXQMEljD3bsl0ghdviLu+NNrVAF39jemm/CBctwE90g+niFUZlz8
         8NL0wlQp5lUTekCyb9EFdGbIZ25BQnmoH21IIfOQABePqfS6hEeCNrBq2ybXHJQovckc
         LbTZL/F1/YnSPaltjO1PEGh7+uIhsYjSeZTo/RaiXnJj0rk/RRo5IS/FJWxBmpfTbZdD
         M0qYKTin59Rj3cz2tJ/DMZSNhSuaf1lmScadlD+1XgrURx0C5/pGZjXr2N1nURCELbRS
         dbjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796517831; x=1797122631;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zbFv+/zRT/tYtUxRnXcczz39tsR/Pm62fLdvNUFk1EU=;
        b=OG9m99tqevWfAOwO0n+F1UKgAE690y/YUdsYcE4TxTgK75zlE8ABKCUG/p/0Hq0oaI
         fzFjKCQAw0aGJUipGXYjEdoqy4MiybHN+4DWd5f7kVJDecMY6T7qKXNdHjS3DG35JzQS
         vkuMtokUASroTX1yPC7DT/no3SgkpUyWvvRlK2CEddeAYOwjuPdnYa1Tvha/+yXUnV/9
         LOE3cKPfJLsg1r3XmQwBXHNMqKzTPdMXAcmdlwiOyeN5zn0Y3rhD8DTrP/FZKq4D3P1c
         hTCSMbZHFbs6UMolzrZNU95f621V2MC/e9NhMp2CkPc0Iy6Yo4o9dVyYim96bICth9sM
         czqA==
X-Forwarded-Encrypted: i=1; AL+hErHt+olI1Tnqd703Ee1yoaJX/MoAYL5LPyHoBJU5fAct5uVIn70lCcN1keW/G3rJDFrocz5332TT7Q==@kvack.org
X-Gm-Message-State: APuU4Z8ai9OpDaJA/WYshw6E05jVgwF7Lp3tXXvH6LGPV+cA+Vb0dHlc
	U3VOKgyJRV8b1qHcPoHBd2ffDDwFAbXuwZyjrMUTV27saBM6WMfIA7aH
X-Gm-Gg: AZFdTZdSQGc7vg8BYK2jKwlfNTqq8n1Y8RZfnhcPA9stKXNLYBrl2bl7Usvs8UPgSTw
	D3NM79CCUPb9nCuXt8k9L5hxLTV8b4WneDWyjg0j9bUaoVba3aOi8/ibul+HcX6vL9vC/JEo6ew
	HmNbJrCSH6mSbJG0XrPq/iBUgkccOT8jhzjo8TsGI+q4PdzUniT7OiwT/ppdG8lyAMHmHVip+8R
	ANHnbtf4xEfF2CnIEg34vYqSMaUd4qWEEpOBniXpBD0uFHWoaftg3MD6cMyezq/XcmcuoSCRjt1
	aQc0IULptTN8tPaXK+cuo+R0R59gGm1391K92n5xS7bIGr+HlJxznzwtQz1FKYRBWoRIvnzb97f
	nyq0ZbSLR4qGeiunjTCHC9SeLcQcqEeImdNisySYly74+vJFhvueacXLVSVDZjxU4dp0ATZI1JD
	lo5VGslrfDch0DA4f7mbaJqjZCtqzoOVzIYzFL76HfedwOAagef+ngtZtbaHjUl5ss8he0sYcaI
	UvtDCBnmLA+27rVgFoZrs2rcSl166l0+UkFiUgyXndy4sQ/dnCnaUky1/pJoFIL8GiWaWkdYFJY
	zlYAgcQ7s7vmY8sBXXtEDqL+NZb2FBdg1uPx5Cg=
X-Received: by 2002:a05:7023:e60:10b0:1a7:7160:ffc8 with SMTP id a92af1059eb24-1b5d70c474bmr5887188c88.10.1796517830622;
        Sat, 05 Dec 2026 16:43:50 -0800 (PST)
Received: from kq.cs.ucr.edu (kq.cs.ucr.edu. [169.235.27.223])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm23120487eec.6.2026.12.05.16.43.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 16:43:50 -0800 (PST)
From: Zhengchuan Liang <zcliangcn@gmail.com>
To: Muchun Song <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Davidlohr Bueso <davidlohr@hp.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Zhengchuan Liang <zcliangcn@gmail.com>
Subject: [PATCH v2] mm/hugetlb: stop hashing address_space pointers for fault mutexes
Date: Sat,  5 Dec 2026 16:42:39 -0800
Message-Id: <20261206004239.3250411-1-zcliangcn@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: bkh6pfx59kw6zsa9s1usfwx66nm9ra9j
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 1ACB7A000E
X-HE-Tag: 1796517831-855676
X-HE-Meta: U2FsdGVkX1/x0wd/20fDchZRntOafqBOR2WeqeCLvKOWToQEU+hH53UAzu7QsycNUI5XZa3jG9xMk4xAvdNOTpU3H4Un4ba9oVhJlSTDnR2WeJ9j+svL72oDNFw8D3AnD8+gmwP6kCYrc9JdJ5LyRlCargsAv9nRckO6aFbIcqZ65G9RWkuxzNgXv+lsgYv+9nvZzVvBbvP/34s4OMPPu9k2vb2Q+ui4l7ZYUVhNHEDOHxxMUfyAT/Gzm2++nVDEEhbIOMEc7IHBEdEybzpaUYqQcJoZOGJDkTuo0vgsNFSjrmJN+w6vZoVoJllzxWTqAwK+RY1Q/M4Qc42S3hSV9e5NVPOlemw9/89jJG6k5giNzQhPhG2NKaWII5WJ6pD/cubMHy6IkuFE7ULVQxeOMNjh++TnQlplXFJ0sDTOMQasAG1S9y0er4KfNdAcuOYT03W+y3k7wEzeOBXIwmcoBWKw9LI/cxnB89CACj4BG3OEH0yetXd9LgXdD0KrwPTl2a/QUGRRvlRIJokqvcn6+Nnr4yQKJlhfrUhZoAkYhy+ljuRPpTyxSE7k/OrG+BuShvqqpwh/JXtAT5d+Nwt7o+SEiXBOpbxD65uQFLyR+lS6KtO0YoGcHzC81Ya3IelSL1u3pbj1OrT5kC1i63DOzVYoTrOF4HHWT4aSS1cMjqnTTjIMGtt0P3kwwTlUdh3VyDJNj2Md18ENdROoIBez3l3CUqczjHR6s3uVe23G0ddQdg/mpjYaNRwu62o3ej/Az0TDdM1ZgCGhLq2D7gKmiFLfrV4MRTeQ9aGZ4p6FIOTu3xUdERvj4sLxlEmRWP2h9+unzJs9TN7HxV5fxMBjbPFOZSQyD9r+L2w65exsmZc9JlJViWx7LpCxTkItShjUUtzVrT5F9rxRE6IbLZxr3lTGr5ogTqCxq6ueoTAz53lEj/wof83I3t1u1qqVLvnYOTxqe/NP/yJnyJE7N8n
 LdEoi3dd
 9MPvTkLGeRIBVMk36Sxgsa606KBrQIefVAVb4itRa+kiBsgXwEWpKtgw6hr7rpCS1j+8vJHKy4S1pk+RowdD+WrGWvcFJ2xzHuEiQAt6kXfqOz9bljCPWAJuJXrT1Y/UZfWE6ThIySWF3xXeeVbOLAtOX7t0O+nljRDRtk/GV4yeKBbVNGVtv+sMnT7UuNVLqM/6krvbnNU+aDPsv03ebop16A04RWFDEz9d8wR3bdQQ3A8Eo8fdNOZgUY/Bu25dFibwj9SWzGnh+JNwfRguQ/jhJ0cGr+9OMZFGvAAxpCuQc+0pyEEXxQzgAdrh6rp93GzYZCF8Y1ztKM1RSWq2GXNRiqhABhyXtClOSqL/K9QBfFzgmhVRNM9l1U86H1FR1KOzTozBEbNswPMIXPIFSm+y1zSn8Pw2Fp/9KS6uu6p91TTd63JEU2VuKoRg4uV3ETQOs7YRp1pNXa/X+vsm1YqD6VzCgyGJ+1rSn6uJFde0jfH1JeNQMbaCJFnK8J2JJpIyCSlUFAMU9d6A+AxfJBm9Pnp2w5mHeyo+/oMeWYK3LS+skvwDzCSW8opP25+OTyfbUeWSAHTDf9WXKJBPK3v1e4II7fawDDPg7WjJ52nnnAQ+8O11irXXEP5VnEP3UqVEWUvoOF0MJ2U0yWlimhbjvWwKQIj4IaTj7hLnJIGbMNlgSxgkIkEhlqckoPxKLQ++2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hugetlb_fault_mutex_hash() hashes an address_space pointer and huge page
index to select a mutex from a global table. An unprivileged process can
exercise it by faulting a HugeTLB memfd mapped with MAP_NORESERVE. The
mutex is selected before allocation, so the hash remains reachable when
no huge pages are available and the fault returns SIGBUS.

Fault timing under contention reveals whether chosen indices share a
bucket. These collisions allow exact recovery of the mapping pointer over
the allocator-valid address range. Since address_space is embedded at a
fixed offset in struct hugetlbfs_inode_info, the leak also identifies the
containing hugetlbfs_inode_cache object and replacement objects if its
slab page is later reused.

Hash only the page index and use mapping->host->i_ino as the seed.
hugetlbfs assigns each inode a nonzero 32-bit value from get_next_ino()
before exposing the inode, and the value remains stable for the inode's
lifetime. jhash2() mixes the inode number before reducing the result to
the mutex table size; the seed does not need to be unique, random, or
secret. This keeps the same mapping and index on the same mutex while
varying bucket selection by inode, without encoding a kernel address.

Fixes: 8382d914ebf7 ("mm, hugetlb: improve page-fault scalability")
Cc: stable@vger.kernel.org
Signed-off-by: Zhengchuan Liang <zcliangcn@gmail.com>
---
Changes in v2:
- Use the public, lifetime-stable hugetlbfs inode number as the hash seed
  instead of adding a random field to struct hugetlbfs_inode_info.
- Make the resulting hash const.
- Explain the timing-collision recovery and cross-cache impact.
- Drop David's Reviewed-by and Oscar's Acked-by because the implementation
  changed.

v1: https://lore.kernel.org/r/9a97a64f7e7aabc668499c426a2417a77d13a2f4.1795587203.git.zcliangcn@gmail.com

---
 mm/hugetlb.c | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index f0119f440..a0f25fbb1 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -6295,13 +6295,8 @@ backout_unlocked:
 #ifdef CONFIG_SMP
 u32 hugetlb_fault_mutex_hash(struct address_space *mapping, pgoff_t idx)
 {
-	unsigned long key[2];
-	u32 hash;
-
-	key[0] = (unsigned long) mapping;
-	key[1] = idx;
-
-	hash = jhash2((u32 *)&key, sizeof(key)/(sizeof(u32)), 0);
+	const u32 hash = jhash2((u32 *)&idx, sizeof(idx) / sizeof(u32),
+				mapping->host->i_ino);
 
 	return hash & (num_fault_mutexes - 1);
 }

base-commit: 2d2d9f22c9c7ae457ba93480ba82ebf57cbf0df8
-- 
2.34.1


