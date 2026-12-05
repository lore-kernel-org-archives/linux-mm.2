Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CDCA5606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 01:52:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=oBCotdd7;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=CNWK1KHw
Received: by kanga.kvack.org (Postfix)
	id D937E6B05B3; Fri,  4 Dec 2026 20:52:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D68BC6B05B4; Fri,  4 Dec 2026 20:52:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C57B66B05B5; Fri,  4 Dec 2026 20:52:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 93E976B05B4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 20:52:15 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 758C11A056B
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:52:14 +0000 (UTC)
X-FDA: 85508254188.10.8BE63FC
Received: from cvsmtppost103.wmail.worksmobile.com (cvsmtppost103.wmail.worksmobile.com [125.209.209.21])
	by imf09.hostedemail.com (Postfix) with ESMTP id 9BC7A140005
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:52:11 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=worksmobile.com header.s=s20171120 header.b=oBCotdd7;
	dkim=pass header.d=skku.edu header.s=naverworks header.b=CNWK1KHw;
	dmarc=pass (policy=none) header.from=skku.edu;
	spf=pass (imf09.hostedemail.com: domain of kyuwon.cho@skku.edu designates 125.209.209.21 as permitted sender) smtp.mailfrom=kyuwon.cho@skku.edu
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796435532;
	b=putnZiEzFfMCfGpgkVrVoTJ2iZ08fJBABT5b9eLPeg311XeI3nkWkJvfFisXygVRKBFFZB
	SYXLHbGzroMSDErqsF7Cwm0I0WY6/xN8Xe7w8rxxtVas0U3fRYcIMBUFS6sg4XoWKwzq2P
	4x7anUk/pgnQOZwjJJ2CeBIiKI1DrMw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796435532;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bJm8e10Kavl92MNbfV+Re6gRjxOAFqxUvbCPY9hDyQ0=;
	b=yTUxIlt1r63ER3K9SYJRtuzsf3hiIoPOtEvz39Hb7yjKufzwvjo+EQFhxKKNMvsjWrLVei
	0nKdheX/Gu29EBmQm2r61/Yg6w0gokaYj9/l81YApxg6TKmgkwEicxlIGiJ6srz8/i/zbT
	jCuG5jyXcc5w4hpD7Axzlk+5TVIWepw=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=worksmobile.com header.s=s20171120 header.b=oBCotdd7;
	dkim=pass header.d=skku.edu header.s=naverworks header.b=CNWK1KHw;
	dmarc=pass (policy=none) header.from=skku.edu;
	spf=pass (imf09.hostedemail.com: domain of kyuwon.cho@skku.edu designates 125.209.209.21 as permitted sender) smtp.mailfrom=kyuwon.cho@skku.edu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796435525;
	bh=Hvr/Ys4JpZMsL+OoFIHKjcG1kkmdrWVREkujTInAhBA=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=oBCotdd7K3wRyQsBD9cpfQ3HoWK+xj4oJZsfGaIRUKljMLtYBoF4Z40VIZ0FFKmYH
	 pP6cDoFdOEk6Uk8sa8yEcOIVyVPf4L5+1baXOtGM6SoxG2ttbavWSm3OjKYD/z+Osl
	 E/amjB1eifymqUQeRyqG/wQyuJLJjYdLWgFD9VEy4h/A2eyyZwe1yeicER8DyBYipA
	 ot2mWvOXglpydauImGymI0k5QS5vTvBxN+3ommC4EvngGzTgOAilGi5rHUnNQlbKfn
	 u2sz7Vnic+rK8gBdsdmVsa5/WtMJbT059LX73tHDN2qO6JrZhbhlns0A+xbWmE+jzZ
	 hwBL8dvEcD4/A==
Received: from kr1-hmac-real-0 ([10.174.201.129])
  by cvsmtppost103.wmail.worksmobile.com with ESMTP id smiVe3lRQDSHFg8dZ5erxg
  for <linux-mm@kvack.org>;
  Sat, 05 Dec 2026 01:52:05 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796435525; bh=Hvr/Ys4JpZMsL+OoFIHKjcG1kkmdrWVREkujTInAhBA=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=CNWK1KHwaeLrU0EgFwwTmqhNI6IJjhUhzWzO3+mSVarLTl2KchICjrP6u4YafRkVS
	 pun0RwkJX6cCTARLJ5/J17KExKTZMnOv+FebrR3PpbIKS+bT7miwzmDTs/Tvqwtkkw
	 3xH/OGof77oTvO5T/5kLuvZFrN94ilehh4hUdX3nf4Z8qXx2O42SF+erQMbsDDyjO1
	 L4RhE5+vN6i50KrtV8EILXk+6hGGaNdWD9CjafXHDCHTUkvoJbUrlH5bPluqUIXaZR
	 nLIG/zC3d7Q+9Ffx8BQ6LYqWrIznTH7+1gqUJhgGv5blHAop9m8sb4hywQswO230VO
	 OeOEoycmRDeAg==
X-Session-ID: zGdNxCvYSHOdIaVYDjOlJg
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: swYmFAMlFqJZ+Hm9Kouq+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id zGdNxCvYSHOdIaVYDjOlJg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 05 Dec 2026 01:52:05 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Quanmin Yan <yanquanmin1@huawei.com>,
	Aveline Noir <jm5905938@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH v3 1/4] mm/damon/paddr: prevent address wrap in pageout walks
Date: Sat,  5 Dec 2026 10:52:01 +0900
Message-ID: <275875576e71303210471a0eeb945e9bc0b8e5f5.1796405525.git.kyuwon.cho@skku.edu>
In-Reply-To: <cover.1796405525.git.kyuwon.cho@skku.edu>
References: <cover.1796405525.git.kyuwon.cho@skku.edu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ki9bxy33ysa6bum4gtaxwbk3gd6ac5ug
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 9BC7A140005
X-HE-Tag: 1796435531-71835
X-HE-Meta: U2FsdGVkX19eMbWy0npCsHADbt0+sd1XIeNczbTn0n2NeyiPuARMWSLRzE/hDY5ufaRlu8tizd8jAE3wfy5G93NetPdGD20w4U+5LfFJfNJCAFWUy5KdGVgicGKc4pnRSrpO8h7NH7h9nSVQTLnlYVmbZgmAi3Mz24luBqzox8wTKkBIRoXhKRRVBsglJQqLu3Nj1O2OjXi8N40RrWu5hj4R1YeBfXZ2rjDeb5WuHC+LfLVl4nl/01Y6xwMG7xac53tR68AqfX/3RJPm/+k4knQ2TPJPVRvtl3YaBAZEjhcfmD3Yo8NaQQhGzpWdJpuk5/m8IwRtqsbYb2qv42LuYj/NvIaOlmUIWeHmgCBJ0J4f971uXwfHfoxsQVqjFBCpHhWLFqhcsvj5Ngno9xCJZfYOoMqkXkw2sKJizr2aKz6+0NGQT5l2w4Vq9UkEBmkRpeN6PD6h37ccHD4A0/sILWsKm10PbQH83Z7tybFbE6cPtijkDlZdlGi6YdLoVdt/l/V1iMM9suspAAQ8voTNOm5DGydiZm05Tz7y9ofZilgg5YP2yoOcO0Rbxit2RcRZNHX30R7xYKCxJd5Mv72EEK8BjSZ7cwooNQMP6Ifg9RWVdvD2/vbXp/QwAGo7QwzunH+MNavZahjRCJsJupZdpT9x7yt4vXmd10uBDScZsN3E4lpuI7lxBlmr+TUWxrit0UHNMycAdPUtgN2ZZ8hA4iNFXa7m0NH3uni9t2uSaqDBKxiZ2M3LxIVUTIeWoss+qnQD9KNY3HW2GvKYqJRQe5Vrp/vRIDD8RDEkRPIUcED0NSuk97gdmxcc85sKbQ7BIIyevlYKVZU9Hgsggt/ImvbZIrNXTzhA9SePYGVDD2bU5sX5TXIQcei3nFvVaHdjIKUyYxQW48Abk4aRKBVG2xnaa1/zYLqfNS2BWWvATB0CCrD0/OGh/zylGq3tC+qzSC/SrgecuQDKkyESaCw
 va6Bv66W
 b+htQ/YDQFUOg1g7MHuo/HkBWp2zRkwTSEXUHo9XBw4GylzMd5eCKvWdoOD8oNS/e5JNj45ekvOzOEC51i5AvZpAND2gNqsPooHpxBzLJl3FWj7IX6SIxpYFlnjAGbp38gpLj2pqkwjB0sZx961Zw/QoeDnHFkN+dxOeyMCdtPLxd8yjtB5A8474mY+bkNgbMkI0Hq1qLdwBuWCfAtyfYzLA+saVUGCftvOfJFJ6+uf/SGpehKXm92olsEnyKtZs9tI/3xLu7JcqPPcmFDkgXGptdBm0CWwf5WdHNzpXfeaxmP61NCUx73aYfqKNY0coQkpOG68OJbmvksnJB/ixmEOSHuUCs8OiM2IuDoJnoohEKPgCuKADNlz5ux7vUUWI/dlslLESn14eMidRlcsdD2+q/8my6KBdKTFLwNLU9K3zGYjftjfjRSTTJ6MOGwIu9klHP18ILiDW6EKAc+pKJV/cxV8m7R0+f4dZCP2uAv3iR2OTuEA+RR8gVVFcP4+isLZQnarE9UP5lQlzN8Crak3TVVS3Nf68APPBipkVLayOqkzvIN4fHUTFZuW0XJzDghZ2voD9p71z59R7cm7lmkCn67CLa081KX+opyCPnF+qhXc0HAl5yAGkH5eKDw6y6ArJHmwsvV/WyrsY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

damon_pa_pageout() advances its cursor by PAGE_SIZE or the current folio
size.  If the physical end of a region is near PHYS_ADDR_MAX, either
addition can wrap the cursor to zero.

Depending on where the wrap makes the loop restart, and on the folio
states and sizes in the address range, the walk can repeat multiple times.
In the worst case, it can be infinite.

As a result, kdamond can page out unexpectedly much memory and consume
system resources.  Users cannot stop it because the busy kdamond does not
respond to DAMON sysfs input.  Regions ending near PHYS_ADDR_MAX are rare
in practice, but the consequence is severe.

Calculate the converted end once before the loop and saturate each advance
at that end.

Fixes: 57223ac29584 ("mm/damon/paddr: support the pageout scheme")
Cc: stable@vger.kernel.org
Suggested-by: SJ Park <sj@kernel.org>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 mm/damon/paddr.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index d7e01f3fdcdb..dc7618faec43 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -319,7 +319,8 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
 		unsigned long addr_unit, struct damos *s,
 		unsigned long *sz_filter_passed)
 {
-	phys_addr_t addr, applied;
+	phys_addr_t addr, end, applied;
+	unsigned long size;
 	LIST_HEAD(folio_list);
 	bool install_young_filter = true;
 	struct damos_filter *filter;
@@ -341,12 +342,14 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
 	}
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
-	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
+	end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	while (addr < end) {
 		folio = damon_get_monitor_folio(PHYS_PFN(addr));
 		if (folio && !folio_test_lru(folio))
 			goto put_folio;
 		if (damon_pa_invalid_damos_folio(folio, s)) {
-			addr += PAGE_SIZE;
+			size = PAGE_SIZE;
+			addr = size < end - addr ? addr + size : end;
 			continue;
 		}
 
@@ -364,7 +367,9 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
 		else
 			list_add(&folio->lru, &folio_list);
 put_folio:
-		addr = PFN_PHYS(folio_pfn(folio)) + folio_size(folio);
+		addr = PFN_PHYS(folio_pfn(folio));
+		size = folio_size(folio);
+		addr = size < end - addr ? addr + size : end;
 		folio_put(folio);
 	}
 	if (install_young_filter)
-- 
2.43.0


