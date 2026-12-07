Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4BAC6606A33F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 15:11:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IilEE7WT
Received: by kanga.kvack.org (Postfix)
	id E77C56B05D5; Mon,  7 Dec 2026 10:11:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E4EB26B05D6; Mon,  7 Dec 2026 10:11:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D65536B05D7; Mon,  7 Dec 2026 10:11:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 82DEE6B05D5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:11:07 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C952D1609D3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:11:06 +0000 (UTC)
X-FDA: 85517524932.01.548A9D1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 2F2551C0003
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:11:05 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IilEE7WT;
	spf=pass (imf20.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796656265;
	b=XtUIGic4hjf+uRUdMVGTOmhrIUGpFT0zcwpaCV2l5+AM78jJOzE3hndSi0voFJW1BpbNcB
	IgqNDKB6N6ErLw7WBk08wpnIUGBpKUsLip00YsejDUocAsS9tNHGU9pfdPfpwNwOLDv6vc
	Cxry7C8Xy0Pa/Fo0efD+/O22gd5VXbQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796656265;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+w+eGpnXLWqrzA1LFK8e3jX52ybFbuG5tmJUOaQvunY=;
	b=4lqGxl/zS1XZwMV6YqNghYto0giDgekcfMmFAskYdeiKmGdqZzwVHqWB8XVRvAe1W7Rp9C
	40RrGTZLiD73TqbfsKn6vBYoU9xvagEd3gWcd/FUY9cDgN6go0al2jC7ybk6vsX8xhW6Ha
	MhsfhqMzZTdNLwLVqU28P9Bt8qt5h+M=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IilEE7WT;
	spf=pass (imf20.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C0E6C62223;
	Mon,  7 Dec 2026 15:11:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26A781F00936;
	Mon,  7 Dec 2026 15:11:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656264;
	bh=+w+eGpnXLWqrzA1LFK8e3jX52ybFbuG5tmJUOaQvunY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IilEE7WTEX+T7mB0nrMFFPHEArFIcLg9coiHx8G6bepdL6CAG6dhyyubsBTaJOjAf
	 HDWOMK7anvY43O2jTuLzamL3TkmNxgdtkh6E/UL+w/o6nJy1O9Ctrz9NrayugXElJ2
	 mIur+Kc1ak+8bvTOuriSbK98c/CnBsQ3153AkuMAuAOs8LQvQPr5lFMa772786r/QS
	 KJ93ARP020zWvmUIZq1C3iR+UNV0LyK31FhAWGPunPb2QYJkCnifFYq4x80RaHRtHk
	 T2FPCvaFrlJ2k9SOkvnwaK7d5BcLjxRC/DOW8+4hzL//7XEqxD8yTTm7IHcPkY4HEf
	 HnG3BcraszBEA==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Kyuwon Cho <kyuwon.cho@skku.edu>,
	Aveline Noir <jm5905938@gmail.com>,
	Honggyu Kim <honggyu.kim@sk.com>,
	Hyeongtak Ji <hyeongtak.ji@sk.com>,
	Quanmin Yan <yanquanmin1@huawei.com>,
	SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: [PATCH v4 3/4] mm/damon/paddr: prevent address wrap in migration walks
Date: Mon,  7 Dec 2026 07:10:47 -0800
Message-ID: <20261207151050.88453-4-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207151050.88453-1-sj@kernel.org>
References: <20261207151050.88453-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 2F2551C0003
X-Rspam-User:
X-Stat-Signature: f9wip96za5g59o3qhfhp3zcyb1rdeoej
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796656265-748990
X-HE-Meta: U2FsdGVkX18GZi5KWClH1VmYTbudYDAJNkd8srDMXGYZJtM+mf5/1ZCWQ5PLM4wKwuctaB0bLqELsxzbYGyi14MqEg8kPwoVtMNsG9UwB0rNd08yb4PkhQJMIOnKxqaP0w6hXLW+wzUVuRycCtJoRGpFKPPS0GjYoBdru3iPPVOkMXni/RpFXot9/tWjpbT4u4si9xA+ryvG5btSfgp0ToM4J3K4Aom0zomDc6P8k04siKV7HO5wmck/Ujv37JBUvzqd9u0k4Tk+UbW3XM4nzevx4KRgkf8f8EjgEDepOYV5mpGPjoavHqdWTcRbkZl2DpyuPH/dj9j/gbscDajivLSwtaxQLwU+54YI9g6i5M18nnEmOXD7bGSiMezUKZZovkHryokxfVK1sjCbGHKxL5kDYJTns4pKkFhjy484pfvNmZUbQI/4GhKNVG3m+k6iwj2dly89aegYQokmOrv2E/iG8CJsZUWiHcmB6iydzcLw2pN/zxwWFYhOf8nkMqRzbQKt4nK8rA3Etfkj73tX5Ex0+QljDeDADlmigtZg7HbCI/qOB164/hT92f8lg+rx2D+Kqs7lwtY/hcjsclBlZnH7kJ8QdfU28UGy5/lS03kV2/MRBKReVhqJB8MgcqYFNX2hH7OMyqotb8V1SeSOhRBMUzTsxYSzb/pKnwZEwbpd2EskUpEJ7XRgCzwyH9FbzjE+s5HaHCoBXVHzIIEJkFgpIKZjEeu21VctOFJeWmJcgN0oKlCo0x+TIVxEEX2PH4ZfT+C8/haMRdt1WQ+KO03HsVNFEqqWYlNGWu8d9SxvEr0cQJBz6VuopXNZl2lp4mM2NAuNO2ytLWWkdOEbCU3emuGnRB5AUbhdRoUKTZde0SmsC/VKkUBJzbdGMlJW5xYizOmoea300SmMDTSQRineGLQZeSiJ6xDbPuiqu0QuwXK+TuDcApIMmaWT5D4wUd5IADhJOpzMn78t065
 JJuaMa/R
 kGa8sDx6zIZIy037CO+dQA2A0WGJZqFTNaw/I1LhfJ3rHMjmHNdrVX/akFwApnfKsfcLyyEvNpH+q5D0gODtMJGYoG7Sc3a2hT2vSyBLekWzvXgcptFef9QSx8KRGrxDnIGlDRevjIg9RpSJPDquYoh/SAu/e8/hzlBvt+YCjkmnqyVXi1/RVqPuBMzbUHqoLjFkWng6ILslEp0buNMiBTBXVjvCRG3VackmL/coIw/VP7/hbjsDWOQU7qjsEUpo7MXZhDha+XICSzxLlTyiKwDxWTE5ePyCcIkV/47um//LP4buRG7GTqZcTs7zf2As52NvnHaRJBMib+5BYv74hVUb0OL+PL6KRXs2BZzsAA2xh9aiP4Nc3EqVJUFllMr7rVoGtPyoTEMeyWXyXVZu7U25uDJ3tXUjxdwBXloXqvQACSGJzT3DSb9MgZ3ZVfsLivRen/QyXMdfmRJQg/4/hq6mK0zeriXSf9ZZbDAHYYYJSjDTA6aRRxI/c90W7/kREdeBC
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kyuwon Cho <kyuwon.cho@skku.edu>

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
Cc: Quanmin Yan <yanquanmin1@huawei.com>
Cc: Aveline Noir <jm5905938@gmail.com>
Suggested-by: SJ Park <sj@kernel.org>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
Reviewed-by: SJ Park <sj@kernel.org>
Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/paddr.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index 026dda569dcf..98edc65be0fe 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -361,15 +361,18 @@ static unsigned long damon_pa_migrate(struct damon_region *r,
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
 
@@ -384,7 +387,9 @@ static unsigned long damon_pa_migrate(struct damon_region *r,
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
2.47.3

