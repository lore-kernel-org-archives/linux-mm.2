Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 05A10606A32F
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 14:38:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hY/MzHr8
Received: by kanga.kvack.org (Postfix)
	id 215DC6B05B7; Sun, 29 Nov 2026 09:38:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C6706B05B8; Sun, 29 Nov 2026 09:38:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0DC406B05B9; Sun, 29 Nov 2026 09:38:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 9532C6B05B7
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 09:38:51 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 91669120844
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:38:50 +0000 (UTC)
X-FDA: 85488413220.07.1DE7D0A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id 07663120003
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:38:48 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="hY/MzHr8";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795963129;
	b=lnK5lf92LgllplLmMllhtVTfu9xOXaw8tM2zpG8adyhai6WHoIJEaMKbCGC+B4UZ0kiUX2
	yAp/9sQ4auhYdJm0LTmNuKUB4S08RIEp+a2NW7rihE1Xw+VWP+bkOjzK1GJ5XAtJCeUQt5
	JxTOB/C0kWKS/p97I53+QYXlk7Bqxrs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795963129;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+Q3doZjgPwQWzRhv7Yu0nXjP4H51P5/WVdSZvCDASSA=;
	b=5o9YFb/AgfaNFB9m62KnWeacDzDo2ruu1HHJk9ttsbKN/BgSdjZs1VxJEBKo5Dq/wnlUW0
	7WdwjlBeemPpA9lC/G2UcNrDD/zaq9BTFiyDr7l1Z+4ObTaFsrclyzOCqZYTesP6KCLBoU
	o5PDROI+u3cOnoM4Jp1UEm64HLzPrCo=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="hY/MzHr8";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9CC1B6125E;
	Sun, 29 Nov 2026 14:38:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C583E1F00898;
	Sun, 29 Nov 2026 14:38:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795963128;
	bh=+Q3doZjgPwQWzRhv7Yu0nXjP4H51P5/WVdSZvCDASSA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hY/MzHr8TNh3bFdqqMrXqyvuMJ4DoG6fF74psqczg6YQoaK2Ag4K7s4dnwR8sENPD
	 mGihr5wg8Uad26RpPYEZlP6NDd8iPJMv8uhwRncIi0ox1Y3TzEenUgQTNIjh/7qxFH
	 cStXw8S3oCJTL0Lzs0aX06LOzyjuhNDs5JW7pn5bM3FvU6+3+xJRk4Q3t/jyDniT7F
	 vL3WuDXuyPFIHUmOt9WoyjcEQET9EyUyP7L6IZXCbMpW/sR6/Tta+oWa/AHx+WbTdA
	 aFO+pjSreV8GsuTwUXENIvSzdywsAB3W1OZP7AyhfL8wfsvZVLDC/FQd0G4K2pkwYn
	 Cc/5IVm1GBJhg==
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
To: akpm@linux-foundation.org
Cc: hannes@cmpxchg.org,
	mhocko@kernel.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	kasong@tencent.com,
	axelrasmussen@google.com,
	yuanchu@google.com,
	weixugc@google.com,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	mason@kernel.org,
	david@kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	ridong.chen@linux.dev,
	yuzhao@google.com,
	Barry Song <baohua@kernel.org>
Subject: [PATCH 3/3] mm/mglru: report root reclaim to memory.pressure_level
Date: Sun, 29 Nov 2026 22:37:59 +0800
Message-Id: <20261129143759.96221-4-baohua@kernel.org>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261129143759.96221-1-baohua@kernel.org>
References: <20261129143759.96221-1-baohua@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 07663120003
X-Rspam-User:
X-Stat-Signature: 746fy4pogfqzut1kjngjb7di4efpwxy8
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795963128-320614
X-HE-Meta: U2FsdGVkX1+V867eRt952QVNT9sG5jBBqhTqbRrYHgpcJ4UT+D3Qa2ITicKn9wLJFZsOU8uyLMV5D06l7J/BVmUsBmObpMpU3SJSOzE51DBTY86CEDu551szwDLVrZ0umV4dt9deB0LHCpxhtWipUXKBvrByJCLr+cVcMIQz5lf+NIX/2ShOuRHiJeG9qt8gGDbB0SGBzjxtH1jUQI5ws3wzXmrS2210vKW09cesAnVWdOiuX74M0auwNWiatUN1x9hBNGnnV8UopxEVqWn6uOnnERmjNcPnbcVp8fnvN/zOkyjUaxhTo/zQAbJFVthvoXyLgFf+XZTdwEJp4Ar0kBcl0EP0+3bIKcVO2lMCeAwtgDMP+xHzF02LghqCBdGx3nULhqhCMEH3BAwy4apa/55nghD4RXeSEEN3TqG9KKJelDFsn9HgyxYqulu1ljoMwzV4f2IRy3cpW9w18Zg8mdCbrF7Os8mxNyzUUpZOD9wZno8Bp5VQQDR4xhimzBkeh5Y6kKOs9bWV8iV5lYqsdi8XBownFCTLogP1qedsAA21E/ibctEqC1hND8sAWQsvzKcfX+A4MY+ryJWQDUp58+DaQ22viQs637lYJi+6SC5xYjbXZzWDWwpuXciGTg3QI3w9YCRDKgCE2FOOdx4QqIwfp64z+YvTrKXnVYDCJTaOeEHFEyJEeKQwfNghPbWT7ruk1DmBsfyMS9uzFAJ7efCRpApuPtYpJwKisE6cXW/Jbbbrdi+szNJruPandkVExHVANFb42sBGIpy5dXPB3lIW6tGElFO8hDQgjY0/Z+ZNEhOUkopbC/uFU3bgYRazFQFrbagNZs/MDmkVBlsKJwc7IjMahhNItgG4WSjwpuh4/ez7ysIO4ye2jzltfDmOiKoYE0memaS9bNUYVhVROBmJj/y1ku+mv4zI5y4iS++W2lH8X3onxWH4jN//7QEfr7dtWWMR6JlWgIf4H8z
 wkYMLS9w
 SqCcGeBhc/jRB+lPsw9zkBtmSWDeuDFufyfyz5ZdVskHkPsd/J+3UIL/ipstKq0a4HuSr+8Mhdl3bCJ4GPOu7wLT8skvAoG8U1V6+cI/f7jcFweFP8g5OlGgL8jBYVjHgxNXgR5G4RUkqXzTCojpKS1OdLjOck577dEcs9Lw6KwhsNN3/snC1bwMOqxSBFORykV9qCZ/H2pkZy1y5uMf0iSNjoS6eGSw2RnIZfB0UoACT3ZONEpKj4+aK1xT9M8zU78lj5bRlmeDoJvAbQMbsSggq15M26YZdPuxjVCsaK95HyKXn7ajfB9ZCIt64u5ISLIvIcd/KfE0AS7ADqRFPz0D17JBq4OI92C3lx42v9kVPEAzsvHY5k8BgOb5cYT/p8hb47B/yB8TNdzOfZAKApC9qkdScOvKml6c5uKRJipKE60bVltVD2lcZQ9VXuRRCEcDfy+idXo+Ugtep/rebZzxTf1GLDw/1uhV3ejjiTVlhCpPdnxr+1zNiL2l41b0YSkgP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

With MGLRU enabled, memory.pressure_level listeners on the cgroup v1
root can miss global reclaim: kswapd sends them no events, and direct
reclaim only "critical" ones.

On v1 the eventfds are only fed by vmpressure() calls with tree=true.
shrink_node() makes that call after walking the memcgs, but it hands
root reclaim to lru_gen_shrink_node() and returns first. The MGLRU walk
only calls vmpressure() from shrink_one(), with tree=false, which has no
consumer on v1. That leaves vmpressure_prio() in direct reclaim.

The fix used here is to make the same subtree report at the end of the
MGLRU walk of a node.

Listeners for "medium" and "critical" can miss events they got before,
since a vmpressure_prio() report is now averaged with the pages that the
walk freed in the same window.

Fixes: e4dde56cd208 ("mm: multi-gen LRU: per-node lru_gen_folio lists")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
---
 mm/vmscan.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 5fb3055a4302..99cb209797b4 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -5511,6 +5511,7 @@ static void lru_gen_shrink_lruvec(struct lruvec *lruvec, struct scan_control *sc
 static void lru_gen_shrink_node(struct pglist_data *pgdat, struct scan_control *sc)
 {
 	struct blk_plug plug;
+	unsigned long scanned = sc->nr_scanned;
 	unsigned long reclaimed = sc->nr_reclaimed;
 
 	VM_WARN_ON_ONCE(!root_reclaim(sc));
@@ -5545,6 +5546,11 @@ static void lru_gen_shrink_node(struct pglist_data *pgdat, struct scan_control *
 	clear_mm_walk();
 
 	blk_finish_plug(&plug);
+
+	/* Record the subtree's reclaim efficiency */
+	if (!sc->proactive)
+		vmpressure(sc->gfp_mask, sc->order, sc->target_mem_cgroup, true,
+			   sc->nr_scanned - scanned, sc->nr_reclaimed - reclaimed);
 done:
 	if (sc->nr_reclaimed > reclaimed)
 		kswapd_try_clear_hopeless(pgdat, sc->order, sc->reclaim_idx);
-- 
2.39.3 (Apple Git-146)


