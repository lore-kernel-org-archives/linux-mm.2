Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4DF87606A68C
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 15:11:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHhdrZqx
Received: by kanga.kvack.org (Postfix)
	id 9BC956B05D6; Mon,  7 Dec 2026 10:11:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 994536B05D7; Mon,  7 Dec 2026 10:11:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 883C86B05D8; Mon,  7 Dec 2026 10:11:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 60C246B05D6
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:11:10 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 3A3E7140908
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:11:07 +0000 (UTC)
X-FDA: 85517524974.06.5087FE0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 8B36140014
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:11:05 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZHhdrZqx;
	spf=pass (imf11.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796656265;
	b=QqFvR5Qq80KQ3uPIqx8AJQbK5bCT300Ut16qrR0Kx5pSnQT1wwYeo409XqN6Gqvxi4WtNK
	9iJYkm4Xzpqi04loBDijC/9OS5ysJXTjatNRYxoPb7MyYD7NET3c0a5B4vyvdR4UVzPalJ
	/FynaWP9QWRrYM/ghLkXFlzaX6H1/z0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796656265;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LbAHyg/it7ZVgpsEOgCPMImA+bxV5B3oa7Y+0ImrmE0=;
	b=zOWHce7kLMLA16pyAPlyBdwEghVOo06SbWUUcz+QLdcSJ4ngBBaNvC6xuwGPu6ysG2tk2z
	WuYGS4TKFG9MVjM4FKvwRjQ3LxzYs3JtsV/wI/zUBb/ZReWcrKeYKhh2LVWh3NAxCfmzcX
	lhlgHLHP29dH2P+p4r8clz1bBm+5IFw=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZHhdrZqx;
	spf=pass (imf11.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3049B62276;
	Mon,  7 Dec 2026 15:11:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F9021F00A10;
	Mon,  7 Dec 2026 15:11:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656264;
	bh=LbAHyg/it7ZVgpsEOgCPMImA+bxV5B3oa7Y+0ImrmE0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZHhdrZqxzXTlwGJtA10BynwtMH82wM3WdnuZ82G7FtgZK52poe+2hxgiyg+9Xn5Dx
	 IdhR1a+zzkZWro+rC3ZjRwFKVhEWzpCSinec1H4Co3GD+I7tnJzoC9xdDGNu2bDUrI
	 wuvkM8lPUWAxR0Us5hfEK+PCMwUdlw5MiVHONwrcJB7WI6wIDAcxoCzCagDVi/puxl
	 m8CwRU1NjhyjBnKVJomIhPHC81ELdjbJIeALdHuFUCr64AzP9zX4dX/K6kByaVK6iB
	 7+EnpOREja28IQzn7n+W6l/fgB3zVqiRhdyTJakD380dLAycWYfRAuJY6Xvhw8NRls
	 Bgsw37a3TwB2g==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Kyuwon Cho <kyuwon.cho@skku.edu>,
	Aveline Noir <jm5905938@gmail.com>,
	Quanmin Yan <yanquanmin1@huawei.com>,
	SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: [PATCH v4 4/4] mm/damon/paddr: prevent address wrap in stat walks
Date: Mon,  7 Dec 2026 07:10:48 -0800
Message-ID: <20261207151050.88453-5-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207151050.88453-1-sj@kernel.org>
References: <20261207151050.88453-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 8B36140014
X-Rspam-User:
X-Stat-Signature: mh6kx39ajp5kohhk39rff4dxcsow6fgk
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796656265-544635
X-HE-Meta: U2FsdGVkX19jtsu8zR0KFaciZfCDen4qv+vf8dUzP/RGq4mB+7CjeShpSMm6PDM17psYxDdVNVT1v8cdFkDgeDBx1uYTctPh0WqP4Okr3UUnxUG4nzrCZ37CpkF02URylTLHyC4Jm6H03K4KvR8rM0qU9V+kdflHKRGQ6fDIdSN4U7PG08959roP/505gNXD0P4I231ezuJkSV2o53lTaA7/1SycW0mqGY31EQGzHspXK+GF5Bsu26NNW2jpnUoHiZm+yGCBBx2lUp5+jXIdxHIxk2Zmo8nfStPBpIu/9c4SKq/vOreOCKkY6Bjm5wpwwBYdEQQ18qtdwUSHzHJ3u1n3PnUebqiHdOTMX5JLV1sziSxtZcMBbOg8H/3SVNzmNbxNLpEkIIwUb9IFBL3e+upGWBipffJyeRZh2iWuOK9roX1MsYXso3axKyGKYBNnER6cw/K7BzsTteANiyzwPjN+XEj7WgGHtaMijdB+g2coqKyQ+InlzlalbjwRz8L8MW4cZoCllsmq/RlS8jfVUO6neb+2fvrzF5VJHCnK7b1gEaVzOxe6FkZ7j57sZh6+uJWC3k58t1acbrRYj1oQzUO2Ta9NMhvqteK7ftL9SAZXbRXn+SN5vX1h/ZPY3tMOpGActVDmWbzQlsJjdAJL2yTcv505xebW1h46XMelmMpEqY4pzGVwbZfHDmtK2WdCHacUuexu0mIKvS97f1GLtNED+CKqrkn5QecM6hJSLl3Ovt3FhqThBvnYSuZUEzg/zczwM6aM7Fy4hBnelucdPzy4pzRW2/IhcO2iODdY5ZyAUnDUK8eSoxIN3quLn5TRhqtE535Issv+Rz+MLHtGc4S7CjoubdyYsy7r2B1Eo/UixDkBdEp/MEyjkAfrIuQUEzxokgnJO48Srj8kdrdA9cxif0Tcbcy1t258eUhQTNhHOqoV8ePjNEDg9m8qCIL9H3vC4mdO8cE6vlguy+E
 4VsDWDEg
 BVqbXPnXMePz/0wJ2O3mQ5xsMKDM2gWjKdcQ3mxfBo6/DvFr0kxgEuYARwbvwngSS4ea6+XtB8cxeJeai2kKCXH1DCVbArEZwVpEfJ4+83bxffCEvDJ9zo67IfDpjIHGb3q84P4EsXaQ/8jRHVuInR+E26ch2PlDulAUYjRipX8chpQOV19uogZ3VLzCx2sCuQEclPvli7Ft7v/z2d6SU270OQUuNMAzWqBVG76a3YCXGSEDr/9JJGlpqQDTp1gx65q9HZxmTO6EtogqAxYma74WCraRPYQa2/+sA+C/SYQMIKCkbBZoOh/2pfA0q18+xWI9TVh1/hJeORzD51CIv4CNpZXwXL317zQSa5SJ3wsd5VGpV10POZ5S8UX8cA5yYFL8YBTDz3Nh92aKlQSl8CUUcnt+N2nwQUDs/4naMndzuZrTI0hgDhvUiJJ/p/TnwvTANPA6qq0O8sgvzXfO1duu14HRLTF82Rn6elU1wMr/bDI4Qk5GkMdIkwQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kyuwon Cho <kyuwon.cho@skku.edu>

damon_pa_stat() advances its cursor by PAGE_SIZE or the current folio
size.  If the physical end of a region is near PHYS_ADDR_MAX, either
addition can wrap the cursor to zero.

Depending on where the wrap makes the loop restart, and on the folio
states and sizes in the address range, the walk can repeat multiple times.
In the worst case, it can be infinite.

As a result, kdamond can consume CPU and system resources indefinitely
while accounting filter statistics.  Users cannot stop it because the
busy kdamond does not respond to DAMON sysfs input.  Regions ending near
PHYS_ADDR_MAX are rare in practice, but the consequence is severe.

Calculate the converted end once before the loop and saturate each advance
at that end.

Fixes: c0cb9d91bf29 ("mm/damon/paddr: report filter-passed bytes back for DAMOS_STAT action")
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
index 98edc65be0fe..1ef4ed1d86af 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -402,23 +402,28 @@ static unsigned long damon_pa_stat(struct damon_region *r,
 		unsigned long addr_unit, struct damos *s,
 		unsigned long *sz_filter_passed)
 {
-	phys_addr_t addr;
+	phys_addr_t addr, end;
+	unsigned long size;
 	struct folio *folio = NULL;
 
 	if (!damos_ops_has_filter(s))
 		return 0;
 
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
 
 		if (!damos_pa_filter_out(s, folio))
 			*sz_filter_passed += folio_size(folio) / addr_unit;
-		addr = PFN_PHYS(folio_pfn(folio)) + folio_size(folio);
+		addr = PFN_PHYS(folio_pfn(folio));
+		size = folio_size(folio);
+		addr = size < end - addr ? addr + size : end;
 		folio_put(folio);
 	}
 	s->last_applied = folio;
-- 
2.47.3

