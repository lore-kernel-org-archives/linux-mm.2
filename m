Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 67E77606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 01:52:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=GiOHXa2L;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=m+LAw8k8
Received: by kanga.kvack.org (Postfix)
	id 94B3E6B05B4; Fri,  4 Dec 2026 20:52:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8D6126B05B5; Fri,  4 Dec 2026 20:52:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7C4726B05B6; Fri,  4 Dec 2026 20:52:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5C5966B05B4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 20:52:16 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id CE22414063A
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:52:14 +0000 (UTC)
X-FDA: 85508254188.27.47D13A3
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	by imf01.hostedemail.com (Postfix) with ESMTP id 21AF040006
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:52:11 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=worksmobile.com header.s=s20171120 header.b=GiOHXa2L;
	dkim=pass header.d=skku.edu header.s=naverworks header.b=m+LAw8k8;
	spf=pass (imf01.hostedemail.com: domain of kyuwon.cho@skku.edu designates 125.209.209.39 as permitted sender) smtp.mailfrom=kyuwon.cho@skku.edu;
	dmarc=pass (policy=none) header.from=skku.edu
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796435533;
	b=dnmzK3v8OtvRucjehNAVwGtbUDa50ZbdrIOIi2NqX34dc4ULAfkP1ZhXa0xf5D3I0/jXhw
	jQgzDIc3s2d1VLe+bwKtup8vSzVjQtOe4GeGL1o0spNKUodOViPRn3wH/YrDsmIMX58Mxy
	uKiVvYnvTg8mZwkBscfAeBpYexCCJAY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796435533;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=acR1i/akcgg/feTNgG9xlw2bwb6Dp08ZDvkRarHcGAE=;
	b=C+q8WprTp9PR1PJYQkJ0Wgo7G0vpZld31UjcQ/S4uGcA3HgPxTWpfldLT+Dp2AGOPvsJl3
	UqaBZaigWJId8dKFkCUehFfudlDlFq+L5Z5KrVVFIMBQ6DuuU0KABZwoINs5gZMzFiq5Hl
	xl1bvZ6Q+5DgeZ24fJNnT6lsAUnnUGU=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=worksmobile.com header.s=s20171120 header.b=GiOHXa2L;
	dkim=pass header.d=skku.edu header.s=naverworks header.b=m+LAw8k8;
	spf=pass (imf01.hostedemail.com: domain of kyuwon.cho@skku.edu designates 125.209.209.39 as permitted sender) smtp.mailfrom=kyuwon.cho@skku.edu;
	dmarc=pass (policy=none) header.from=skku.edu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796435527;
	bh=Nntz6kldaojxyLGlZ3bgi8la+Iihb2V0l07kaVnP+eA=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=GiOHXa2LDNwbScv2d0E2VA0Pw4VG/yp9RudlgyW0gLgl0MobQPIVoAhFYi+1H6Kqk
	 47jEqBV9pUAXqc7dKBYSB9FhzLeJL9B2E34Xs8T0B5GJP8YADVhrZsV9N8JamSmIJh
	 CkBZnu8wH+k+/9cogh5N/yu62w+cHjbGPcT6n0afU2S/yz3nuEURDHXPSU9E9/MaGu
	 ESj3uj704ON3vjMredqHD6+++QVj5TG7ourjCYKZcaCaVPoSqRnvyJBID5oNs3BcXv
	 PTJIKUVNnKTdljZzzO5ipaPVraDVSVAW+xzoHYQlapW6P5Xw6XJPEeiW0KVY1jGM9m
	 xKTJ+WN01P2uQ==
Received: from kr1-hmac-real-5 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id ImqQiLuwTZSwklI3mig+Eg
  for <linux-mm@kvack.org>;
  Sat, 05 Dec 2026 01:52:07 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796435527; bh=Nntz6kldaojxyLGlZ3bgi8la+Iihb2V0l07kaVnP+eA=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=m+LAw8k8j5dylEuYVFYVDVQR+d0hUFwetx3a49jmZfV9lcg4ioY9506zW/kfo+3fy
	 At7D51fsYRcDLab8zcZE+UomYqNlyEKdkGhqMfgnUZhJ5whxoLOiYQ0JerYEik6EsM
	 CFgmfFUi5PLRIu6e8S9phBcZoWRoJLJIukaNaq+4VwfkcWIV6IFUvmUfFqNo8XpZMz
	 nlTo5FWSmNZiUCtJrIboQGYLk0HyCGlRtRur/1nqoIl5/xvNm7pAtG4qOVYqv5g5Nx
	 wEsq8X1QlGeyFIHRl8HrXDFvLKrWXPNWug6FkKM+gL0/jtj3qwOYljQUPTJNvleTjt
	 u1Dn2IlkH4M8A==
X-Session-ID: o32NXF2ARvuZUrvu+RP4Hw
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: sZKmFAMlFqJZ+HmrKouq+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id o32NXF2ARvuZUrvu+RP4Hw
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 05 Dec 2026 01:52:06 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Quanmin Yan <yanquanmin1@huawei.com>,
	Aveline Noir <jm5905938@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH v3 3/4] mm/damon/paddr: prevent address wrap in migration walks
Date: Sat,  5 Dec 2026 10:52:03 +0900
Message-ID: <c0989169a19319f175e23c51ece906d0de3231ca.1796405525.git.kyuwon.cho@skku.edu>
In-Reply-To: <cover.1796405525.git.kyuwon.cho@skku.edu>
References: <cover.1796405525.git.kyuwon.cho@skku.edu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 21AF040006
X-Rspamd-Server: rspam03
X-Stat-Signature: uhqxo1opzi7gnkzreo11dxubqdw9fzbm
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796435531-660114
X-HE-Meta: U2FsdGVkX1+OSPs+D/HyJ0izuftx1WTH8ewx6cYfboX3UdwBYXdaVtYnZ4+KYx+U7M/sujjj7shpxwv2NzIrJBIgdpC+J316P+k5mCQCHe3saSChm3WLVfp+RAR/jQGyaKCIhGdGsyZ76niiqOYPZ3JGS3dip9pdzL9BpaaZqDdxKCVYiMfrsSPqPMOLFvm5e/sL+0jyQKlCz9SHgpOKD0diK2jAM1CNHd/o65zImjRXTyweKNUQlnlh3xPQxz2rZNLw7lzv1z59CHpr5OrjwSovIkO9bIBk5vdLWT+MzwCnaBap8ZvzwBLh1yFmH0fEPxlJVV1VjUQDbjEM2+xpcTr4BFGrM99Tb5m+g9S5YsuZcpEqsa8NtX6mcnpZoxdxf6ZqQtxUUieANfbx3k2zM5ACBC/c5KBRoeFuC3w6mqb+hFW/m3S+XINqAxM8r3hafvFbSzpoWMHcXGpf8GmB2Kjh4oUP+WpmFIORG3Cqy/4GGfekDezzuaug+Xqc79vO5L8DL2PO5QMDwa6/RNL0QIrYwbMdkg2Cge7ABohRZK/erfWcAcaLcmhMHrOi3ehWkw/ZPj7gt0pSHgnHbYO77280Rfzrits00QbbyA9wR6CHEj4F9ALJEXlJBJCreudgT1GhoUpgBufiCfcn0Dp+75wjE0W9ThYrTCxFGCs7IMZrOZK3W7jYLvA48h7EJvFGsv4HjEJm8O2XcA1mk2pbaKtYCjqefoF639Znbva/AGk6rC38/uG3hYkoDwjlX+MytwMmrwK+i4kJOhMSpdwx3CgXKfaAw8FPBGZ+iPAuAXh2JLUG9HLwA+c7XWOTX7DXHJdSzEN04s8IFGDcuJ/ka+da7/6OC4ag9/hHomCtzN3zFGMq8LoWKslnqEYFeXLjvKFPTFMd+fC4zN2UCVewoqI2yAkh5G9bqeQIig4renE459cNCo1cD1smI4rwC2qpGgUNxnDtuKddGpm+i7+
 osFX8zG0
 oyBs7DE/DGRZYlveueKH0ad1Ck8pTNS/vB79BghsVaJx7Tse+EunkVGNQCSc8y4rmhxOxvymJAQoAxup6C3c8qfn9SDWfFutGeWirFAoglAEJvMsmoPY+ywRa6yNq00Dwxh1uBnffCtFJXiaWuz2tDzkfszegwxtExEBHB3ERYKLkMLkpUvcFJ1sPl+NYWYOdSDX/eB7/NiAJtCZiYEs3nxg+KFEq9L2IiheFXJqDDWcy6YrKyYgcRJWYMi9ZjnUtrachSlpeuVAWTNWzejkT5mhRw8eKmLjpCqvrSCUfMdDr6DokQe0pEKA/ZqPEFUPxnr5adnmQ9mI/ipDap9NuBzknpIMh5BCjYm4jY8q/QaUPx9G4YvDtY1CGH7sg+XOaR4wb4QFiOn2r/1hDgIvxtikD5dLLvEQK6jouXgZZbF8W9XaFD6xQu3c2OYSfAPkRUxfmCajY/jgcCM1pu+A2e4BjV6xtT1Gz2ne8BGO/V9EVzZq3y+kQ1Wu7wnIsxa2h9qXR1AbEr9aVNFNGqJmswBA1jlqjTI3xC//TnG/nqF6YTIdKQEtm/977uPgsqtWfv4Df1/HzOqK2m19dNkEJ5JgUI28hCUqEPHEf806cVYPTbwUh9xDyQF3y/8XmOku8sTKWqh/6QRk9s+5xvUuNFr+4UpTrcx5KB1tSUdffKx0iVd0UBPdAF7bp5g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

damon_pa_migrate() advances its cursor by PAGE_SIZE or the current folio
size.  If the physical end of a region is near PHYS_ADDR_MAX, either
addition can wrap the cursor to zero.

Depending on where the wrap makes the loop restart, and on the folio
states and sizes in the address range, the walk can repeat multiple times.
In the worst case, it can be infinite.

As a result, kdamond can migrate unexpectedly much memory and consume
system resources.  Users cannot stop it because the busy kdamond does not
respond to DAMON sysfs input.  Regions ending near PHYS_ADDR_MAX are rare
in practice, but the consequence is severe.

Calculate the converted end once before the loop and saturate each advance
at that end.

Fixes: b51820ebea65 ("mm/damon/paddr: introduce DAMOS_MIGRATE_COLD action for demotion")
Cc: stable@vger.kernel.org
Suggested-by: SJ Park <sj@kernel.org>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 mm/damon/paddr.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index a90ac8ad9043..0962a246cc2d 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -437,15 +437,18 @@ static unsigned long damon_pa_migrate(struct damon_region *r,
 		unsigned long addr_unit, struct damos *s,
 		unsigned long *sz_filter_passed)
 {
-	phys_addr_t addr, applied;
+	phys_addr_t addr, end, applied;
+	unsigned long size;
 	LIST_HEAD(folio_list);
 	struct folio *folio = NULL;
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
-	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
+	end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	while (addr < end) {
 		folio = damon_get_folio(PHYS_PFN(addr));
 		if (damon_pa_invalid_damos_folio(folio, s)) {
-			addr += PAGE_SIZE;
+			size = PAGE_SIZE;
+			addr = size < end - addr ? addr + size : end;
 			continue;
 		}
 
@@ -462,7 +465,9 @@ static unsigned long damon_pa_migrate(struct damon_region *r,
 				folio_is_file_lru(folio));
 		list_add(&folio->lru, &folio_list);
 put_folio:
-		addr = PFN_PHYS(folio_pfn(folio)) + folio_size(folio);
+		addr = PFN_PHYS(folio_pfn(folio));
+		size = folio_size(folio);
+		addr = size < end - addr ? addr + size : end;
 		folio_put(folio);
 	}
 	applied = damon_migrate_pages(&folio_list, s->target_nid);
-- 
2.43.0


