Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 40513606A338
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 13:38:49 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 192146B0711; Fri, 11 Dec 2026 08:38:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 142276B0713; Fri, 11 Dec 2026 08:38:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 030A86B0714; Fri, 11 Dec 2026 08:38:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CF0B46B0711
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:38:47 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 5AD44A87C0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:38:47 +0000 (UTC)
X-FDA: 85531807494.23.BF359A5
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf28.hostedemail.com (Postfix) with ESMTP id 7E924C0019
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:38:41 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=none;
	spf=pass (imf28.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796996325;
	b=k8C6FPDhqgBBAeFLR0Mcj/QeF0/lLP4zgGmIQsAUWn/G4iLgbHeY25+faPsnojSF+QYZOq
	5+juBMVZQxRUsYybqmuNYeeIBcZoKqFXRMs4hSpzDkGJ8bjXFBD1PB8Asxnx36txILoPhd
	IdYULfmvfaHSRsTpN0V7kr1qsqFvUpg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796996325;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references; bh=ePT5ZtYu8w9GOKwtnqhDOHiKqVBktJ6J7km8JkyzBCc=;
	b=ytTB6HuPmzl2nOrkSRp+HgwkDa23t3a+1f5cJNF9KjfMYdMuNzkwbwIMN/7cVKmJ/wnJWW
	CQrLOQ1XGnoCeulnEHybaRRyklXb6jOXH/vZ3hmyyk0pxD2SH9BLeiPHH9Pue5gxUyzqLU
	Ht+FZMzKPjVHIy4g004kQXcHrYJuPLQ=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=none;
	spf=pass (imf28.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
X-UUID: 2814c9e4f56811f19a56ed5b684f684d-20261211
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NO_NAME, SA_TRUSTED, SA_EXISTED, SN_TRUSTED, SN_EXISTED
	SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS, UD_TRUSTED, CIE_BAD
	CIE_GOOD_SPF, GTI_FG_BS, GTI_RG_INFO, GTI_C_BU, AMN_GOOD
	ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:5cac29cf-0785-418f-866c-44c636823045,IP:20,
	URL:0,TC:0,Content:0,EDM:-20,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTI
	ON:release,TS:0
X-CID-INFO: VERSION:1.3.19,REQID:5cac29cf-0785-418f-866c-44c636823045,IP:20,UR
	L:0,TC:0,Content:0,EDM:-20,RT:0,SF:0,FILE:0,BULK:0,RULE:EDM_GE969F26,ACTIO
	N:release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:cb825b0e6b6be7244b751fa843a929f0,BulkI
	D:2612112138363QE87CL8,BulkQuantity:0,SF:17|19|38|66|78|102|127|153|865|89
	8,TC:nil,Content:0|15|50|99,EDM:1|-100,IP:-2,URL:99|1,File:nil,RT:nil,Bulk
	:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,
	BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_AEC,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,
	TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 2814c9e4f56811f19a56ed5b684f684d-20261211
X-User: lienze@kylinos.cn
Received: from ubuntu [(111.193.136.161)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1843662245; Fri, 11 Dec 2026 21:38:32 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	akpm@linux-foundation.org,
	jm5905938@gmail.com
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH v2] mm/damon/core: add kernel-doc for damon_set_target_pid()
Date: Fri, 11 Dec 2026 21:37:50 +0800
Message-ID: <20261211133750.62094-1-lienze@kylinos.cn>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 7E924C0019
X-Rspamd-Server: rspam03
X-Stat-Signature: ok1ksbqku5u7sigctq1itbx5df9hk3wd
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796996321-761030
X-HE-Meta: U2FsdGVkX1/tTtbznLGwip41T98s1/Nwi6hzGVIigdszrz0xU6PiHan8bKSe5x6Qwkvj/zyjHBEsCoR+f4mvgZYXEYvs6f6ZWTH+l4Z0j4S8oIlu6LGZaYXb0PtrqVaJ52+eMj4d8F1wxFm14/Aq3a0jWFWUGHYHQZC56Pn0fptryVF51oiE0qH3sdzZhmdYj/k6RrL5nVFlqvGemVFpPP8TFflQ087jJJhdxE4+tq/6HzJEaTy6BDsV9uf2228Rsgc2mp4M0y1XU7UsblrThdXufomlCBSWJmEHmont50g+td1jGpa6aw8wKLSXfgD/94RFdbKl6R+HVKd1cqbgqTpai9vP6VM2dLYkK+SlgNIZc43ohd+5oCl4AmIitHgVwE+OdzWqfqFgQymJM/yRf2jXMUfTY/iqD3k6RVTctLBcaoscZcV1wxw0Qk4oICfvYnwqq8OD5UxKR3XairvCj3YXQNUIzBNEJG0u10raLJlruVrxAdl67ebFgmcjAwzRZ2KDBNYJUAm4M++dHum+KTyM1OJ4gMgWy0lbkVYociXcHcLAFEaE6RQFyvcbNbf36g8waRIwLhlmXgAPjMlNaipV2nZ8wA1EutwABxb6aehiTwzgzw1cBWYf6uGIfDnKMXZTDITUwXOob+sWsBoNp0YVTdVqOEPgj/25hmoS09KoQ8Jy4yi4/99BvkL2R09WKfENORN7Pm1hsfRC4Zzhrr58FcznxIIqkhIT2/y5FVLmqc1s1ockuckSK0LaXp+5U7kT6QspAtuWiWXg/gL/VgGEuLzYWnZlv3179WBabHaZzWRIRRbXfm8yOusfU2trc7Axh6B/C5ShKGbDWn6FFDuzUaOiNe4fWmvoZNqI0hWCQnalJmryUjSkvrEufDNz0r2Cl5oepFOEGRZqUwovj55NeUHUgemiaENL1sz54PGUWmquwgWWepR0HiNPv/lRtadmReLxWfRhwIZmzJq
 uf9awkzd
 +ez+2OZFjJSQr6STP1rBT+cS046EO3xsKJBCBKp19ESHnGvQO1Eoekl1CeMz1RmZXDquxPQHuh+ykC3wPBG78hpbbQZ8zk5o5cAu4ETyi8FQW5AD8ftliocNQZ54K5eD6aZC9
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

damon_set_target_pid() has only a one-line comment that does not
describe its parameters, its return value, or the ownership of the
struct pid reference it takes.

Convert the comment to kernel-doc and document those.

Signed-off-by: Enze Li <lienze@kylinos.cn>
---
Changes in v2:
 - Drop the code change; document the constraint instead.
 - Link to v1: https://lore.kernel.org/all/20261206061915.294783-1-lienze@kylinos.cn/

 mm/damon/core.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 9995df4d9a61..38e80818570d 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -867,8 +867,17 @@ void damon_add_target(struct damon_ctx *ctx, struct damon_target *t)
 	list_add_tail(&t->list, &ctx->adaptive_targets);
 }
 
-/*
- * Assign the struct pid of the given pid number to the given target.
+/**
+ * damon_set_target_pid() - Assign a struct pid to a monitoring target.
+ * @t:		The monitoring target to set the pid.
+ * @pid:	The pid number of the monitoring target process.
+ *
+ * This function finds the struct pid for @pid and assigns it to @t.  @t
+ * must be a newly created target that has no struct pid assigned yet,
+ * and hence this function must be called only once for a target.  The
+ * t->pid reference will be released by cleanup_target().
+ *
+ * Return: 0 on success, negative error code otherwise.
  */
 int damon_set_target_pid(struct damon_target *t, int pid)
 {

base-commit: 4c0a6ba4032362f1949e83fdf882d2d288379080
-- 
2.56.1


