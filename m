Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 37216606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:20:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=npk+Vf5w
Received: by kanga.kvack.org (Postfix)
	id E0B446B05DB; Mon, 21 Dec 2026 22:18:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DBC626B05DD; Mon, 21 Dec 2026 22:18:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CF8FD6B05DE; Mon, 21 Dec 2026 22:18:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 170416B05DB
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:18:15 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id ED6391A01A6
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:18:13 +0000 (UTC)
X-FDA: 85570160466.14.6083655
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf15.hostedemail.com (Postfix) with ESMTP id 6DB2EA000B
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:18:12 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=npk+Vf5w;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf15.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909492;
	b=ZbVerEYPAaV/9IF6SAY6GRSlmaeAYyDCJDvIFJsqfNnNCsR3oy8Bjsyh9oElKFfJtyJX8F
	1bU2fkfdrUcchAmvPXsKww9veCnTmkR+4BCbFr500Ig0SbmtsaG6M9wxZqhpu+GmfHdi8B
	RRmu7RtLdUrEogg7iQksaqza5BmHKWc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909492;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=P5oyAH3YB3NYbnSn3OYtPSGNZn2AQxiYMHApRO3sOPA=;
	b=i/MwYo1sl0Q9zu8uomDZhvZIIBu04DQer+YxeLTlTD35Ej5NUIRWJqWznbu/4kY3W0dvNe
	MQWXYGzrGm7qHfVP0YaiOIG6rtcwE7hIcQC5pkGFyZCtXHV8t4ngxnixnWRLyI9+nsOgGk
	y4v8V3hDayfm+GLChKnsMAX7CsklxSY=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=npk+Vf5w;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf15.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=P5oyAH3YB3NYbnSn3OYtPSGNZn2AQxiYMHApRO3sOPA=; b=npk+Vf5wR0iQvCAv1c7MUpaChk
	AgPXyxqoV05Ce+TB5sDDfegtVaU1ZUfeVmQvDuTNnn3Tp9WWJvhQrYot2Y+Ag0/3QMiRzLr77L7NO
	dUHuY32CX4R3hX5+tCX4oYNP+8/YJH8YieC40T7YiXunHPoui0/c3RRE7sPZlBgDwUCuHpYrpQNaa
	aEYFv/NusgGmNjTqQfGSgLiFWyU3goMVYpE8uhNU3ZIvY8FisS1VbG+Qprfm4diB/ULNFNwos9T8I
	myqFaLzXFC9WuvYPWpktUMYoxttAeMBSlgow+KZ6+5MWN4eJp5igu4/cqq/MIJIDp4hj/Jh2H+vSq
	4eJ1UCfg==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqOB-00000009Yk7-29m8;
	Tue, 22 Dec 2026 03:18:11 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	Wei Yang <richard.weiyang@gmail.com>
Subject: [PATCH 36/45] maple_tree: fix ma_overflow and ma_underflow state setup
Date: Mon, 21 Dec 2026 22:16:28 -0500
Message-ID: <20261222031645.121343-37-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: f7kgxz6wd4696id6izpt6o387hiarqau
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 6DB2EA000B
X-HE-Tag: 1797909492-370759
X-HE-Meta: U2FsdGVkX18F92NOwM4Is1EAfJCYZACqeedjf58iIuzMMCtMT4fJijjIGtxJm2HMpPEdipq1Zlk4nbzMho1nKdsGAuOhuX24p9HJatZhfUmiW66hRhk/qufYHxER8Y1zVytKkxxRbMAuz6DOMyf4cx4gRRcNUylDNuWS6Q6qyoXnf9vsuAMtYAWGOB0ltFfZwKr94kVNiNfOcMFr1ZOKEQQLiRrQXkeJI0kgxYfqEUi91a1ZzLJoCpd9+5QBk22MAkL0/1zKSpobaITNlYOWjFrp2AU+k0BI2lu/LHLxBI1pez1/wrUJkqE9usq+5ggNXP8hALzeLShiPCX7alX/2YS8y0rGHoc+O6yhqTTVDIiHtvCfHRlvXYpOhZBdpBVapLKTJO8GhdOpkv/wfqsYL9p3APZZckqOG6Hac84DboJl8nsyDmtdUixDJLBm5D6MtYgGAqNCNtinhpT2E+/574m+xE9h54Uf38pje1+ThGDKK6cw5h46o87LOkgyd+l8ISWifcLqtVCZFX4wgeFNEhRGLnT+5NmQ6c/s/bfyphCWzOEOyOuFbsH6wx2daI+3I1sUUAv01uN4mUqxkIxtHbQ8tTd8PbzJI5AzRaQQ4Ty3vWaIj/Zl0t/lM7s27u1HUdb+zuEt1l+RS3NEBzTUKORrlXmV8gAcTPgL2+KEF4Un5geq1PLuv1b3x2FOhsH3l1+Pj4mY455eYH48K4ORQJcLjkYVltNazSsrqbdnb2NG0eeWx7laMhm0Tt120AnyAwh6PL/adn10oppL1vQ9Uh5zGK2quz//XUOwYoDu0EqDn+TulkTzV0iBDduZLQOQC0PiYi4QIlAfHuVDkP/6vPICI7Q8sVhQNPrjbo10PJ20Wc05bD4T5BtVntmq7/L2lgFNCQHTwWpF5GKcD4jle5EPdGA44HCYFLLsizIZDomCLwxKJfiy0q5FK4zkQcp7dliqvnaA2kZoiGgr0bk
 OaL/DI3e
 THE/qy0vamIK3Dx65OHw+gAfyS8oEwGl9V9VSDgOcwv1Mg2ZaTWkXQNCG4cXaGJXv/IU/XOXq60HGbZv451AOJW4nV6Sz428VX2+ta6hpwhhBeNdb4YU46DyEXUfqyWC8gaV9IpojZUB8oC4uDU7D6oTnNvxBjwSF+XhX0VyS7Gp2BfHaA8rGlgzbOuK/bopRHJo96dtVO46gh/1GdkC+mSzsav5fRQTtoKKia524UuImX4FgH9do+dQeyZ4N4h4/inBknrLNKQQGDytgA1W0A+e1fpAGlcnBn7kJdErV6AQlMU0PowV66xcDrDxPr8MsiE24Rkn+NHAH+jG2wejttIR1Cs4p1xxlez3k4VroARu+sQrbTsq9TH7EbkLz5FRwhEsWMh92YI2DZ4FtyjM1jI0T/HHVZ6K5F2pjcmmMp92IzrCaz6ebVhbY14QymgNkXsIH7Dg9y3WobUc93uX5pRc5BSTWqPEVEaem+4lkLqU7Cr0yRx/j9f9kPt3VjD8qxbd9kt14Mu5nD2y9ymOXgFLKKC5QJq1IUPt/7eEQIYmWZ9cnhoPavznV6VB2zf2LTRS9Tr64aVpU3y+sS4n2vyxaydItmIHd1+ns+UFP46N7/ZfyaPPKfEU1pIdiVXji5n1inhS1z82Uco+G58jD83DAI4dalzSPkxokcmq3PjIFWj5HPmlTuG8c5w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mas_next_setup() skipped mas_walk() when ma_overflow fell back to ma_start,
leaving mas->node NULL or pointing at an internal node.
mas_find_rev_setup() forced ma_active unconditionally on overflow or
underflow instead of using mas_may_activate() and skipped walking on
overflow.

Walk when falling back to ma_start on overflow/underflow, and fix the
inclusive boundary checks so single-index entries at min/max are visited.

Fixes: 12f1d7931283 ("maple_tree: fix status setup on restore to active")
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 37 +++++++++++++++++++++++++++++++------
 1 file changed, 31 insertions(+), 6 deletions(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index 965089267babf..4949428eb8155 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -5197,7 +5197,8 @@ static bool mas_next_setup(struct ma_state *mas, unsigned long max,
 {
 	bool was_none = mas_is_none(mas);
 
-	if (unlikely(mas->last >= max)) {
+	/* Callers must not pass an error state (mas_is_err()). */
+	if (unlikely(mas->status != ma_underflow && mas->last >= max)) {
 		mas->status = ma_overflow;
 		return true;
 	}
@@ -5216,13 +5217,23 @@ static bool mas_next_setup(struct ma_state *mas, unsigned long max,
 	case ma_overflow:
 		/* Overflowed before, but the max changed */
 		mas_may_activate(mas);
+		if (mas_is_start(mas))
+			mas_walk(mas);
 		break;
 	case ma_underflow:
 		/* The user expects the mas to be one before where it is */
+		if (unlikely(mas->index > max)) {
+			mas->status = ma_overflow;
+			return true;
+		}
 		mas_may_activate(mas);
 		*entry = mas_walk(mas);
 		if (*entry)
 			return true;
+		if (unlikely(mas->last >= max)) {
+			mas->status = ma_overflow;
+			return true;
+		}
 		break;
 	case ma_root:
 		break;
@@ -5341,7 +5352,8 @@ static inline void mas_rev_root_ptr(struct ma_state *mas, unsigned long min,
 
 static bool mas_prev_setup(struct ma_state *mas, unsigned long min, void **entry)
 {
-	if (unlikely(mas->index <= min)) {
+	/* Callers must not pass an error state (mas_is_err()). */
+	if (unlikely(mas->status != ma_overflow && mas->index <= min)) {
 		mas->status = ma_underflow;
 		return true;
 	}
@@ -5362,10 +5374,18 @@ static bool mas_prev_setup(struct ma_state *mas, unsigned long min, void **entry
 		break;
 	case ma_overflow:
 		/* User expects mas to be one after where it is */
+		if (unlikely(mas->last < min)) {
+			mas->status = ma_underflow;
+			return true;
+		}
 		mas_may_activate(mas);
 		*entry = mas_walk(mas);
 		if (*entry)
 			return true;
+		if (unlikely(mas->index <= min)) {
+			mas->status = ma_underflow;
+			return true;
+		}
 		break;
 	case ma_root:
 		break;
@@ -5519,7 +5539,7 @@ static __always_inline bool mas_find_setup(struct ma_state *mas, unsigned long m
 		break;
 	case ma_underflow:
 		/* mas is pointing at entry before unable to go lower */
-		if (unlikely(mas->index >= max)) {
+		if (unlikely(mas->index > max)) {
 			mas->status = ma_overflow;
 			return true;
 		}
@@ -5660,18 +5680,23 @@ static bool mas_find_rev_setup(struct ma_state *mas, unsigned long min,
 		mas->status = ma_start;
 		break;
 	case ma_overflow: /* user expects the mas to be one after where it is */
-		if (unlikely(mas->index <= min)) {
+		if (unlikely(mas->last < min)) {
 			mas->status = ma_underflow;
 			return true;
 		}
 
-		mas->status = ma_active;
+		mas_may_activate(mas);
+		*entry = mas_walk(mas);
+		if (*entry)
+			return true;
 		break;
 	case ma_underflow: /* user expects the mas to be one before where it is */
 		if (unlikely(mas->index <= min))
 			return true;
 
-		mas->status = ma_active;
+		mas_may_activate(mas);
+		if (mas_is_start(mas))
+			mas_walk(mas);
 		break;
 	case ma_root:
 		break;
-- 
2.47.3


