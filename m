Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 65854606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 06:17:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OqHKboyb
Received: by kanga.kvack.org (Postfix)
	id DA1816B05F6; Wed,  2 Dec 2026 01:17:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D79326B0613; Wed,  2 Dec 2026 01:17:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C68296B0618; Wed,  2 Dec 2026 01:17:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 56DE86B05F6
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 01:17:40 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 1D79F1C240B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:17:39 +0000 (UTC)
X-FDA: 85498036638.01.BB048C4
Received: from mta0.migadu.com (out-54.mta0.migadu.com [91.218.175.54])
	by imf09.hostedemail.com (Postfix) with ESMTP id 0B5FE140005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:17:36 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=OqHKboyb;
	spf=pass (imf09.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.54 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796192257;
	b=tgk7wR00GA2Bt61SN1kqtQ8YE/sFDVpOUbGLFtcctwrFI/jBz8jvpoECXIJPDlnZN7ORYG
	vv/R6p2hlkMyYL3bOxH6Wr8F9TkTXOD3RYzMhQYlBDarMGZxCI+VboAxvYeNw4MlG4/1vQ
	cC9y2+XhKMuFqLetmr/AxCC8bi6I/1E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796192257;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IJFKRGyD5gl89XhgaNQjxKQ0KGo4vc35krY1ZLt0804=;
	b=LX8Cx1F11CO70rLqWcT72b3gMSRe7h4dc+C6Jgkf5mR3KrGv514/tSVmeRKfTUpDunSUC1
	g3FdCecHyhOrN2Y8GwliN9IKta2qL2dCfOvpDQSSLiHgxSDQYmAUZavIlPqX7kjR+vs0gr
	BfqefRfAgVbQ9EkL1XSM211ETyMLEds=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=OqHKboyb;
	spf=pass (imf09.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.54 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=uWQwIyshSf2luwOXLByDWWUsw+6N4V6BN36UgQc1nGo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796192255; v=1; x=1796797055;
 b=OqHKboybsj7NEfycGlUUvEHQqHNP1sB3KqZx/LqlCXMYmzJdEka73K1tiXoKwcbJojDTtH1B
 JUZWr6iE6J+0Zbj+W7U1c0ixnDtTvg9GJapbAS8JBbOlfi3dRBw1BTjWUhjrRsrqYcwNegsWRqu
 lM+vWb985hO7avYYTai39LEg=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id 1b8c200aa0e78e0e;
	Wed, 02 Dec 2026 06:17:35 +0000
X-Mizu-Trace-ID: 1b8c200aa0e78e0e
X-Migadu-Flow: FLOW_OUT
From: Baoquan He <baoquan.he@linux.dev>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	kasong@tencent.com,
	baohua@kernel.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	Baoquan He <hebaoquan@kylinos.cn>
Subject: [PATCH 1/4] mm/mglru: use a common helper to check evictable type
Date: Wed,  2 Dec 2026 14:17:15 +0800
Message-ID: <20261202061720.284064-2-baoquan.he@linux.dev>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261202061720.284064-1-baoquan.he@linux.dev>
References: <20261202061720.284064-1-baoquan.he@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 0B5FE140005
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: rh7ssf9mxxoht97s6gbnzaub6ia9nod3
X-HE-Tag: 1796192256-868023
X-HE-Meta: U2FsdGVkX1+xPJj5dsxNHDWtBEkA05VnujZPWwbiCkHb9ptozYNZRwoLDUSctTrBirTdLJyv1DUUQJ8rBUU6eUpSlPb9JN2eRstDK78mCpGjyJByKrCAOrYbyrb5BrggZdHyW3fDGYY++hDRPbHf0ga3zt2VzFqUmmegGbNHJtuulaefA6OERmn2tnPWajrq73nsXX66jtTFaUWJYXBQgISDoscPTsoOi8rqDJE13TPnjLvmIEfZUvNkCwZcHoyrayZJ/nycyYJPTokzXY1ZAacm+Tuq+u3ict+HwS5wQ8gvQVCreXHwgXa+71BkhIf0o94LNOsNFfxKzPLDQ/vbLzpQl2E+pQ5WSBIQVTrqfuVAQnD1z3RSmWnb65/KYcA82Cg15eLTB2rCyOqJAZCcUG+R0u6Twa6hydNCquyTZnGI9zJRL/a8K0OERoUfznb/gl3NOVzfppZVoT9V4UXiSCt6C5H1LG0n4VcNAtbubW98TTUzFgyD2RQe+fKXptpUlNRBn66IxWcCztCwx0jNC/MHNHzw4YBCsdM/RNwPUGG1aVT0RTGLiv9siFLdZf5z8x1YxyuynbRk4aEitXgXXhQ+e5JNfYhlElXp1EVelMy/tVctrtDhCeD0EmPE5u4FmTn2Jkjc5wPk/FKvIxOsjE/nCF0lbNseuYDkQNpAI/3NK1lSSEjoKmoAK6moQsMkxaVv/GmhCCKg06EAxUhkuQvpkuTnb/KVtR7IPM+guCtyK5NWYw26uYxL9J7u7j5eSBe6eNWfIFdyqAh3i1c7yCksScITqbuDjCfL2TqqPWQJ0PKxlNGyYp10S6F8WLRw+59li/n+5jHqO4SA5nLFeKak+tDASB5bdGwi62nnhl8Y1waUzlx3bBeuIDCOovvwnj/MV7wekHRIe5kjBrzHFbmv+f1Y+xtPPB26LLQqhsrKubfgL9VNGBlFond/zjbfaA3Nn5DbhLko8WIfh0X
 +D6mua1y
 aQezvxwuMJBpTODz2hD0EXosEXCeyvknRqSrg53AaxsBtPbeqp8CoBzrI4IOMa8d3At9iT5Vyax5eiWWDC5LnR9hnh11g3uup/zFv/xOnzWRSlOZImhtYILj8IFiMiFhcDhdLQRu5yaW8ejIDByDgu2izdy0nFZR6rlHID7ShkurzLMWyzBUms0IfSp0/asCLNbISjzoTYB0IvguNeuNVA7EjvUYfZiAFY/CBzQq/vg6HG0Hnpee0ZadzVvWOMsBJFD7wWcqan1xY5MwjPFMfHjoR8p/lUyNpha8SpwJ8mtKFavXLeln76n2MpaQbiidvuVvo9vROXmbgdTEAdvZGkAVrMiaQ5ykHOycq22zvVpEGGgfZTyLZIbTrGH8n8/tx5NURMZN72QTerHle1eAuehcpFQjBDudHWrEphYuXNJGRIaNWi1QlcEwT+9UPTU7wtllf
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Baoquan He <hebaoquan@kylinos.cn>

inc_min_seq() open-codes the evictable type check that
for_each_evictable_type() already expresses through min_type() and
max_type(). Use a shared is_type_evictable() helper so the two cannot
drift apart, and rename the done label to advance to make it clear that
a skipped rotation still advances min_seq.

No functional change.

Signed-off-by: Baoquan He <hebaoquan@kylinos.cn>
---
 mm/vmscan.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index be89bc2528a9..257305fe1cce 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -2785,6 +2785,11 @@ static bool should_clear_pmd_young(void)
 #define min_type(swappiness) (!(swappiness))
 #define max_type(swappiness) ((swappiness) < SWAPPINESS_ANON_ONLY)
 
+static inline bool is_type_evictable(int type, int swappiness)
+{
+	return type >= min_type(swappiness) && type <= max_type(swappiness);
+}
+
 #define evictable_min_seq(min_seq, swappiness)				\
 	min((min_seq)[min_type(swappiness)], (min_seq)[max_type(swappiness)])
 
@@ -3976,13 +3981,9 @@ static bool inc_min_seq(struct lruvec *lruvec, int type, int swappiness)
 	int new_gen, old_gen = lru_gen_from_seq(lrugen->min_seq[type]);
 	int target_gen = (old_gen + 1) % MAX_NR_GENS;
 
-	/* For file type, skip the check if swappiness is anon only */
-	if (type && (swappiness == SWAPPINESS_ANON_ONLY))
-		goto done;
-
-	/* For anon type, skip the check if swappiness is zero (file only) */
-	if (!type && !swappiness)
-		goto done;
+	/* A type that isn't being reclaimed needs no rotation */
+	if (!is_type_evictable(type, swappiness))
+		goto advance;
 
 	VM_WARN_ON_ONCE(get_nr_gens(lruvec, type) != MAX_NR_GENS);
 	VM_WARN_ON_ONCE(lru_gen_is_active(lruvec, old_gen) !=
@@ -4042,7 +4043,7 @@ static bool inc_min_seq(struct lruvec *lruvec, int type, int swappiness)
 		if (!remaining)
 			return false;
 	}
-done:
+advance:
 	reset_ctrl_pos(lruvec, type, true);
 	WRITE_ONCE(lrugen->min_seq[type], lrugen->min_seq[type] + 1);
 
-- 
2.52.0


