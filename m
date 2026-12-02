Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8DAB1606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 10:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ffRGh5zY
Received: by kanga.kvack.org (Postfix)
	id B03FA6B068D; Wed,  2 Dec 2026 05:00:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AB4156B068F; Wed,  2 Dec 2026 05:00:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9CB566B068E; Wed,  2 Dec 2026 05:00:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 805056B068C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:00:05 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 175F41C29EA
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:00:05 +0000 (UTC)
X-FDA: 85498597170.08.882528D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 3D5E94000E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:00:03 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ffRGh5zY;
	spf=pass (imf12.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205603;
	b=kvtWfkiF0g2QwhjHiWQUi545KNJc5Y3mO7cEsivagv+Jlaag4Ay8Qq9iKUgsnfgBtLeJQx
	+oc93zrgJM68qEnan99PV8KlNBZPM4ttby2LsDmM1Hq0drxP9WE/UvBN1DyAGiLIQCXQhn
	qlo+E20a+YQYmqNcOQs8ktNnHoFaqEA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205603;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=crLtSwJuCMhMtClzRceI+8ST1lS31636P1lC9nRxe4g=;
	b=6xMSaq8PEvbgIvtg2nYrj+3PqwYiFfth3Jz+moKYFI+qbnBp8NZqQnylydB2qB4asKhMbK
	fmb3yF3y9nBwyCzs/FQcuHGKwEZM4FkH29ETgFclNiVqxZt556riickUm8NCAAs5ETt0IO
	jjPKj01MgO7CIhw2W8MY93es21L95U8=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ffRGh5zY;
	spf=pass (imf12.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8BD6845092;
	Wed,  2 Dec 2026 10:00:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 113161F0092F;
	Wed,  2 Dec 2026 09:59:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205602;
	bh=crLtSwJuCMhMtClzRceI+8ST1lS31636P1lC9nRxe4g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ffRGh5zYbZdN/Li4NNgwW/tC1vJlwg2fI/yPQ/N/dRAGHJ6+Hl2WEfbl2AG9QR5sT
	 nAJl3b/50QonrV/0k2wAJaRwVjNvyOTdq3k20aBA+MgMUGhwsOV5g3pdXqF3rRj6pG
	 a0arKCLnuzsvnUBWE53lZlWASWcgneVuPxaO+MQ1ZIYVySNRofWR9+QGBkYQypKEy3
	 XDR7x+CTm1HDyHvpkR7/GzwVWvmLZ8O6wg5bFhXuSwNIb8++Ta7WANsS6Vuue+ylQ/
	 dk4SM54niZzsYZZYBXkhitfIpjoiK3Yv43fpsXzagjQbZ2L/8r1zcSAaIQSOALMv4w
	 +iH7UVpdfQVhQ==
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
To: baoquan.he@linux.dev
Cc: akpm@linux-foundation.org,
	baohua@kernel.org,
	baolin.wang@linux.alibaba.com,
	hannes@cmpxchg.org,
	hebaoquan@kylinos.cn,
	kasong@tencent.com,
	linux-mm@kvack.org,
	mhocko@kernel.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev
Subject: Re: [PATCH 2/4] mm/mglru: rename positive_ctrl_err() to should_reclaim()
Date: Wed,  2 Dec 2026 17:59:57 +0800
Message-Id: <20261202095957.52379-1-baohua@kernel.org>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261202061720.284064-3-baoquan.he@linux.dev>
References: <20261202061720.284064-3-baoquan.he@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 3D5E94000E
X-Stat-Signature: 4ithhhia65kroehet9co88gih78bg9qk
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796205603-103619
X-HE-Meta: U2FsdGVkX18nWdSQsKOZQJXlaBNMENL1QJOCT0z1H70qSGdPRmWrCpkBWKQhZoF+5ARdM1bDegGOHulxe319dyUD7i8HkFJVi+MlLT4YGoZfEpWU9U94RGJN0OqYvsqDAD8GVKawI447aXVy0QaXm1u+ufELBdkPLeXN3MzTpE7pvnu9ugYM8BGM0PS3hCIJ/n2B42lxMCpxftI2URkeMi2QOrH8OjTD2IuFsM5IiyDs8xo+ckRR2EbW023VCKVnYbHcfa8TXjQl16tIyfHGWMckUdY/EDBahlpZCIaZFqkJgE+gKd4MGoFj2kovn/SONniWQWKLijNloGz2tNCjiqt1V58ED06E7pTSdSJxgHy3+6r7ePAZUP2kXcgm93jU1ZIJ+YsDD3TG6CcXmbfotiqE6jHxfXPUbjEFMRqDNGnN8hdYn0wv2Cz6JuCz5pYgkJvGU3tIpac3l8W9kdwkMF5Vm9Z95pqwKchiexb/z3X8O/czD4aaR93g/156CYl93xcgBhNkWRXYnqGfrp0dT6YPbP5mlAqkszBce2IOieKCIJp60ZTuyRTNmtfb+468HA0S8xkjZldg02RjN+YTabCwzMDDxVs4+Sku4WBG2IXtZE9SDUyAIclpYWci7q0GdY9bjRlG1jWuCYCOJMP7tvSt1xpZemWME1d9r486trfyULgLz2ijZhbAeLk+YDaY4U9KvsIp2FP7uIUOi46X+iZrhttoGDbJeXHVygfbszsZ6p0AQ/11JaasSNuENcjYkqaaYyWTCeyMLK/UeO3lf/iZ/RZq8v7i8phMtBVH3ThsRBFJuMO4I+PeaKLIXEiJNoheeMEopqIifKh3fKazuBO6/AjiKb7QBBH+tqZFn52lC2oOTPVR58b3ST2txoLdJVuR3PDqagXkHBjsJvDsEKH6hPvPhdingsJR8uE5AGKw1zpY92PnxqRMGzsRfMnrMTgL68QzwNo+3cookuI
 hUwEiiwi
 i7TsH5HaeBUq6oQc3fjpe0iqmdTcEeSr/WZIPeV3CTli+zFYmNNV+XlPq/pEP4s48Q8YM3RqytfDtV798cwLuc83n3md4sblc6jja7lo+WPbsNtnRxSmo2EMQYE4dA6eOpFW5YDy/DFBa5VtW2zwDg8GbXZTAyYjlDe97QOFftjjmXPg1UnX+zAzqnm27GDxlAqkizGu2fxuqh6d2sAQqrxmLX+NF7gCeqVscjt8dDbIlUaTEHIpbLa4i///pWis1zj9H+rkX1v+1F5qGVUJvr42gIs2BxPT10mNDjJTZjzCm/eV3JDkEau44NHYP5YB4nUMcnQO5ciYwFk5/sx1UfRguhyxWsMYrsLZEWf0RRI8fwWiJfIy1wO/9WgYuVmCpeYfuFU6XP7W3LOW8O0F4ksufkW3QsIgGXidUpR6IAfD+DeFbOqe0jEITg8IT+vnfqBzPmVyUQ9/1NDGp06MOCSvaUL8sZ1QBJqOSFF94EvERZncjR3jc9hVBgLgd2o66QKwMyE1SbA60tbg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 2:17 PM Baoquan He <baoquan.he@linux.dev> wrote:
>
> From: Baoquan He <hebaoquan@kylinos.cn>
>
> positive_ctrl_err() is named after control-theory jargon, which
> obscures what the function actually asks: whether the candidate position
> (pv) is worth reclaiming, i.e. it has a limited number of refaults or a
> lower refaulted/total than the current position (sp).
>
> Rename it to should_reclaim() so the reclaim decision is self-evident at
> its call site.

Yes, I agree we should definitely do something here. But simply
renaming the function to should_reclaim() doesn't seem sufficient.
Perhaps we could make things much clearer by doing something like
this?

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 443ee5d30531..65a0ae024524 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -3483,7 +3483,7 @@ static bool iterate_mm_list_nowalk(struct lruvec *lruvec, unsigned long seq)
  * 1. The D term may discount the other two terms over time so that long-lived
  *    generations can resist stale information.
  */
-struct ctrl_pos {
+struct refault_stats {
 	unsigned long refaulted;
 	unsigned long total;
 	int gain;
@@ -3492,8 +3492,8 @@ struct ctrl_pos {
 /*
  * __noipa works around gcc-16 warning for uninitialized use of pos->refaulted
  */
-static void __noipa read_ctrl_pos(struct lruvec *lruvec, int type, int tier_min,
-				  int tier_max, int gain, struct ctrl_pos *pos)
+static void __noipa read_refault_stats(struct lruvec *lruvec, int type, int tier_min,
+				  int tier_max, int gain, struct refault_stats *pos)
 {
 	int i;
 	struct lru_gen_folio *lrugen = &lruvec->lrugen;
@@ -3511,7 +3511,7 @@ static void __noipa read_ctrl_pos(struct lruvec *lruvec, int type, int tier_min,
 	}
 }
 
-static void reset_ctrl_pos(struct lruvec *lruvec, int type, bool carryover)
+static void reset_refault_stats(struct lruvec *lruvec, int type, bool carryover)
 {
 	int hist, tier;
 	struct lru_gen_folio *lrugen = &lruvec->lrugen;
@@ -3547,8 +3547,10 @@ static void reset_ctrl_pos(struct lruvec *lruvec, int type, bool carryover)
 	}
 }
 
-static bool positive_ctrl_err(struct ctrl_pos *sp, struct ctrl_pos *pv)
+static bool can_reclaim_tier(struct refault_stats *base, struct refault_stats *cand)
 {
+	struct refault_stats *sp = base, *pv = cand;
+
 	/*
 	 * Return true if the PV has a limited number of refaults or a lower
 	 * refaulted/total than the SP.
@@ -4288,7 +4290,7 @@ static bool inc_min_seq(struct lruvec *lruvec, int type, int swappiness)
 			return false;
 	}
 done:
-	reset_ctrl_pos(lruvec, type, true);
+	reset_refault_stats(lruvec, type, true);
 	WRITE_ONCE(lrugen->min_seq[type], lrugen->min_seq[type] + 1);
 
 	return true;
@@ -4354,7 +4356,7 @@ static void try_to_inc_min_seq(struct lruvec *lruvec, int swappiness)
 		if (min_seq[type] <= lrugen->min_seq[type])
 			continue;
 
-		reset_ctrl_pos(lruvec, type, true);
+		reset_refault_stats(lruvec, type, true);
 		WRITE_ONCE(lrugen->min_seq[type], min_seq[type]);
 	}
 }
@@ -4389,7 +4391,7 @@ static bool inc_max_seq(struct lruvec *lruvec, unsigned long seq, int swappiness
 	}
 
 	for (type = 0; type < ANON_AND_FILE; type++)
-		reset_ctrl_pos(lruvec, type, false);
+		reset_refault_stats(lruvec, type, false);
 
 	next = lru_gen_from_seq(lrugen->max_seq + 1);
 	WRITE_ONCE(lrugen->timestamps[next], jiffies);
@@ -5193,7 +5195,7 @@ static int scan_folios(unsigned long nr_to_scan, struct lruvec *lruvec,
 static int get_tier_idx(struct lruvec *lruvec, int type)
 {
 	int tier;
-	struct ctrl_pos sp, pv;
+	struct refault_stats base, cand;
 
 	/*
 	 * To leave a margin for fluctuations, use a larger gain factor (1:2).
@@ -5202,9 +5204,9 @@ static int get_tier_idx(struct lruvec *lruvec, int type)
 	 * protects the tiers above it.
 	 */
 	for (tier = LRU_TIER_MIN + 1; tier <= LRU_TIER_MAX; tier++) {
-		read_ctrl_pos(lruvec, type, LRU_TIER_MIN, tier - 1, 1, &sp);
-		read_ctrl_pos(lruvec, type, tier, tier, 2, &pv);
-		if (!positive_ctrl_err(&sp, &pv))
+		read_refault_stats(lruvec, type, LRU_TIER_MIN, tier - 1, 1, &base);
+		read_refault_stats(lruvec, type, tier, tier, 2, &cand);
+		if (!can_reclaim_tier(&base, &cand))
 			break;
 	}
 

