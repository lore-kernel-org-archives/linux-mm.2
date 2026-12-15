Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF2CF606A688
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 08:58:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xoDh8/d0
Received: by kanga.kvack.org (Postfix)
	id CCAB26B05BC; Tue, 15 Dec 2026 03:58:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C7B7B6B05C3; Tue, 15 Dec 2026 03:58:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B1D3B6B05C4; Tue, 15 Dec 2026 03:58:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 73E536B05BC
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:58:58 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 796AC1C4923
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:58:57 +0000 (UTC)
X-FDA: 85545617514.30.D4AF101
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	by imf22.hostedemail.com (Postfix) with ESMTP id CB925C0007
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:58:55 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="xoDh8/d0";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of xavier.qyxia@gmail.com designates 209.85.214.178 as permitted sender) smtp.mailfrom=xavier.qyxia@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797325135;
	b=rMEtHyYm+nAngtw5oyP6PBB8l8FRMN+LoYpPr6+4475jDsw5+cqsYbrKjLl6169OOauZjJ
	4LVLFxZtLMWUbGhDuMkHoxybJv/6yLxemZQ1+LQw0TremFWUrjkc3kQ1OSouO+ILU7xb66
	ibNhfS+KLkXWp9hRK8Z5onMPTRCmX7k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797325135;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=BdCuevEraSKAV/9vVvWNtvh3l2Q6QjkGz2KYPdfn/+Q=;
	b=1EewO+iFFSEM0CMyNKjbOS4R+QyG9epo/Y1ix/ntEKy53aYVnjxlqYEsDjFhg2oKp3YFwb
	c8lcNcqkAszuIjVrMnQ/ycR/b0exb1rrJsCWtGeL8KnpymjgUMaUqLicWDepkLpw30wDd2
	NmbSE94N9MIJn3PLMPCDLoC2EYnncGQ=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="xoDh8/d0";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of xavier.qyxia@gmail.com designates 209.85.214.178 as permitted sender) smtp.mailfrom=xavier.qyxia@gmail.com
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f0213202fdso3104945ad.3
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 00:58:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797325135; x=1797929935; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BdCuevEraSKAV/9vVvWNtvh3l2Q6QjkGz2KYPdfn/+Q=;
        b=xoDh8/d0cjX9nZAJU1QiwE7NdBkEWxRt7DFawsvVIXTVsVzmVpHz6FX4aR0h2s+8w3
         01+kjAVOTCOIzPNyBrziABB47Q3sooedX0EGLCsKskD1l3GcSPPKuJ7bko3bjDKZQblr
         vt4m+dfH3FGWaEBOkzqg1kYXqpSNY9pXEJG2uBO1TCPqcc+mMomnAAvT1FQt6sc+tQQN
         4+FsGIDsgsAHkIWrMu4Ue1fD37Y5OgxGKXMFAUbFv9nJat3lp0r6jQHm02oDicyzFphz
         lsQ593jW39h6vcKCkn2ukxSPfkTNfyxVrvrmhsQkLi5fw4xmORWISwBauVh323r5o3y3
         bvGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325135; x=1797929935;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BdCuevEraSKAV/9vVvWNtvh3l2Q6QjkGz2KYPdfn/+Q=;
        b=uknfPMd/xsYg8Vmd8HRxHkOKx+mzZfURmhWv6UF9hVIQqm+AWPd+JkSuUYsIEh9yRd
         mLoLaUQwOCzT6RLgtYK9a7BSvk+j7QUgVx2nd7ccjOe3HuIBy1Ss42MA19yCerRGAFi7
         3jCyZ8kZkE3oKSFMbNFvbbQj6LHPaiTj2Bs+QQbERh48KgJpfjFmyEpS961Vd7pySVuJ
         mLslD/M+dUpt2QZAvajWYqYIR32MAhDhGAq3T+5DJs70ytwlOGN7UObidtsd0wZIYntr
         GK79yBEAx6ZU3SFl7tcFfQ9VpG2C0/3CrePgILDDqHpujVDUjJZEWrofUmGvvsUjKLx8
         HUaQ==
X-Gm-Message-State: AB4q+uHZSdk31lPLYfL//auiVese3GsUDTLvqsyCQ38owG1oH5+ramTh
	0+2MegTpyqCe5C9sOYoFfZ5EKD+xuG9jP++eG14yRKIeK8B48cvtKDOJ
X-Gm-Gg: AZFdTZedY9Ea+vKC7eDC8xnwZcodQyZ914Y2lrJc9AaGjhBTsQWFEebKysX0hqSJ/Sv
	OLMpcOLo54pjheEgutlFNhuugT1oo8steiKveERROblATDaD7nWQQEbLHKZHTMEP7XFGRLqaIOe
	Zz2wSriR/i/fxRUO5kOXw+DhuubVgPH0q//ZUV4uFYZ0niGa2c88qq7W+30DwUe00sXlpaHCzTG
	EWp899tM2+AvZt/4WU2cz5f2p5fRxBEGko4b6CI9JQStgblyRIZEUj1T4tV59MCMb9I4G35EUaq
	2ExrTcyWDi/qc/uNAnB2FNGKURhcd5BTqCCvGTg1BU0opEukxOsYnBjgmGNbmgeaBFGqzo7QH7C
	Q8UE2+gE+1eZp281eTAq1x8e5BAEROFW3LySPYb47FK89SqGDPs6jNQk6bliBx85TtkNPt3gdsa
	lHTDsOep06rpcHUx/phwPJA0NAyutoHYjGM+DhrUVHxUEpTxO2BOt1HPTennEZxvHtU3iDJn2gr
	Kna6RSIxhPhEN4+kUnImYn4EjrLhTKoZHNxIC7GiyGdIxn/ilJlc0Ah3KZcbEWdulbXw6A2LnoI
	FtuxUH4KR+QGfdTtF9AEY2UEitQCM4afVBKLA2MnWpIKcd/8+1GcruWiZNuN7X6Uhw==
X-Received: by 2002:a17:903:3843:b0:2f0:4fa1:9661 with SMTP id d9443c01a7336-2f5045b883bmr15926275ad.18.1797325134581;
        Tue, 15 Dec 2026 00:58:54 -0800 (PST)
Received: from szth-acg-baixin10897724.szth.baidu.com ([120.72.52.140])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a29324sm12711485ad.14.2026.12.15.00.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:58:54 -0800 (PST)
From: Xavier Xia <xavier.qyxia@gmail.com>
To: akpm@linux-foundation.org
Cc: linux-mm@kvack.org,
	david@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	nao.horiguchi@gmail.com
Subject: [PATCH] tools/mm: page-types: scan each file to its end by default
Date: Tue, 15 Dec 2026 16:56:00 +0800
Message-ID: <20261215085600.3519070-1-xavier.qyxia@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: CB925C0007
X-Stat-Signature: zxxq7hjfjjuouqho9o3mkuqo9buqz5kf
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797325135-963460
X-HE-Meta: U2FsdGVkX18+NJl8RnbTpxWLeQbLw4+VY77I1a4r4/DmJL5aW/8AkehzY3FT8d0xS/3BerN8c4cv7KOUcE9Ay5pByQb7Cr2L5b6sNfGyZVEkRopPuJfGzsqOSKcni7+Wfmjrsq/a2unDM/LKuufl+wYEu6ob55kPG2AVekomX4q1H1S1Y32wX2sfKheZRPiIZdaV+mRjRQCmCqz3nWybKCBnY+TMBbQF36VPoBnW6LKQeWsR4WXBIgIn2PIuJcCQWTzh9Giq2qCb70FFNfX2hdv9H9i2Va6NyFBu31EcGAsmVRCrPsNK8cL56z0aOKNwgFbdiYsvL4fRWKFkh50QEtWwYL2aXGgLdF5aoDyt/rsAl7RZR77ZEckRbdVNfXSyN5T070wYW0aoFPTBfeItjorCMBd41xgLbIL9G2gK8RPXepvjBetY0+T12wFZsneqjMCEh/MROY1435RYwhhdxeiBaNvPdyo/zXExZYv4gWvT0cmT129Lrw6HLifWp3dCIH33u3MkLK7heBPL1j8acdUf5q2d4vGm8SGWn6L0aMd4APnZ8x5OKs1cHurL9RkUMPe2hwwczxdl6ApVGBgTDihiDHu55aN2c62PHYarpaPw545UTH5iEu0JqQrbDseW0P2mGsyCeAd4wrSgb4/4KVyzRqaou3kbEjaKYs/Ue0sV27wXMuKDZDirs784YU5bJNtQhTBaoCNYdjwYWzjw8vcwfR+mBkhEaboh2hSqnLKxEIKglvQNmmGWUY9OBJhOp1THUw3XUB3y1DZl8hyoZVIeuTbC+iVQCljFbzrMkbnSpF6ur3EBxVcAheEKfcDrhDMIH3mc25MZtpdLTpCzyOgXVk3tw/Y1hXUA+4BEe4KforTzBBJ7jjfBlffFDpmlNJvf/siy+kL9KnY37Qxnu8fMLx80HEwIy2hlHBl7C6jWR6k3spOAG7jnrrKc2AwP+hC2sPLjgYDQ7LxuJJn
 ci5LllyZ
 rGr6ZLXzYcvdV/gQnPAW/l6mB2gFwJp3lZPnZ2vlgdQgv1Pyhyj4IPgbMyB3IQuv5yrcLL7f+4QHrDhETi2Xetymrplo07pBPVVFzpXthTX75JPX8XEtDyde+10JbfuYQg3R/5ujwAs7mzyz+0T2KMhSU5Pzj72b14Fsut9jgENgyKhU3nDsAoKWIXPdmlENe+rMgshbYAS7OMROOkjMkhDT3ZM9fYu4uU/FaBqwnBw9T5JAjq0zkt+L6zaDf+0BIoUjIH5ph+efJ+TLUPzHV04P9w2r1vc6AdMZjMggyQgKwnwtK5L7L8TvEiGZBQkV0MWOBcH+Az1EWNlI7f/QwfR4JoGx+FjM79PsNiIeGVZKSRVSKqDhV5UeMTYUq3zF5TJO9BpGNdcObgOGmbHtzfDnrURrM/9F7/VA+JPzgKg9BJ4Za2owYtJGCi6JxJau+b3V7lCTqzjsKkf9PbfaN2BbiuTdZNIdKO0304vVaKMjo+MZwp9ZI5ANMCKknLIkv1dy3BQCEadxoOMLaU/9C3w9ZutgAeIfA8VlxH7GbA1mYTz6oNQ70jUH7fuItl/6ONcMG7M88sfzefUaUmS+q10CdSilTI9Ewzjxyo8LdeUPCbzY1GajhKsHK0NlghqznFwXp6d63CwTNNaapFC14w2aBWle2aVjiuvhb2hpUhHl1toD2iOD3AXSTUZghv0/+HRxSB9UTgdU7fkI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Without -a, walk_file() stores the first file's size in the global
address range list. When walking a directory, subsequent files inherit
that range. A short first file can therefore hide cached pages in
longer files. An empty first file can suppress the entire scan.

The default range also rounds the file size down to whole pages,
skipping a resident partial page at EOF.

Pass the current file's byte size directly to walk_file_range() when
no explicit range was requested. It already rounds up to a whole page.
Use 64-bit byte offsets and limit the page count to PAGEMAP_BATCH
before converting it to unsigned long, avoiding premature truncation
on 32-bit systems.

With a one-page file and a three-page file resident, reversing their
traversal order changed the total from four pages to two. Both orders
now report four pages. A resident file one byte larger than a page
now reports two pages.

Fixes: a62f5ecbfb70 ("tools/vm/page-types.c: make walk_file() aware of address range option")
Assisted-by: Codex:GPT-6.3 Astra
Signed-off-by: Xavier Xia <xavier.qyxia@gmail.com>
---
 tools/mm/page-types.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/tools/mm/page-types.c b/tools/mm/page-types.c
index 47e4781..573dfb8 100644
--- a/tools/mm/page-types.c
+++ b/tools/mm/page-types.c
@@ -968,7 +968,7 @@ static struct sigaction sigbus_action = {
 };
 
 static void walk_file_range(const char *name, int fd,
-			    unsigned long off, unsigned long end)
+			    uint64_t off, uint64_t end)
 {
 	uint8_t vec[PAGEMAP_BATCH];
 	uint64_t buf[PAGEMAP_BATCH], flags;
@@ -980,9 +980,8 @@ static void walk_file_range(const char *name, int fd,
 	int first = 1;
 
 	for (; off < end; off += len) {
-		nr_pages = (end - off + page_size - 1) / page_size;
-		if (nr_pages > PAGEMAP_BATCH)
-			nr_pages = PAGEMAP_BATCH;
+		nr_pages = min_t(uint64_t, (end - off + page_size - 1) / page_size,
+				 PAGEMAP_BATCH);
 		len = nr_pages * page_size;
 
 		ptr = mmap(NULL, len, PROT_READ, MAP_SHARED, fd, off);
@@ -1049,7 +1048,7 @@ static void walk_file(const char *name, const struct stat *st)
 	fd = checked_open(name, O_RDONLY|O_NOATIME|O_NOFOLLOW);
 
 	if (!nr_addr_ranges)
-		add_addr_range(0, st->st_size / page_size);
+		walk_file_range(name, fd, 0, st->st_size);
 
 	for (i = 0; i < nr_addr_ranges; i++)
 		walk_file_range(name, fd, opt_offset[i] * page_size,

