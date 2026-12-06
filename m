Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6BB85606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 06:20:14 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 8C1B96B05B3; Sun,  6 Dec 2026 01:20:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 899206B05B4; Sun,  6 Dec 2026 01:20:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7AF646B05B5; Sun,  6 Dec 2026 01:20:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 5DB0A6B05B3
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 01:20:13 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 63F4DC075F
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 06:20:11 +0000 (UTC)
X-FDA: 85512558222.20.81A3FD9
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf03.hostedemail.com (Postfix) with ESMTP id E3B7A20009
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 06:20:05 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf03.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796538009;
	b=NZSNPw0N63WFvfB9gt9T3V12CoWbuOHKWmZHIFSTfp8Z3d4kLVYcuGc+b6HWZfah5t5qLa
	SVndWPI071Oo+PDIYRAGM1DiX7+Y/je5TEbb3BYgvBCkns9K+q39jVbxJUagI63MfuFPCC
	7v6iTz4KWbfSEhBV8c94biykB19/dEI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796538009;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references; bh=jd6ONANFYUF266xa0SmU8eEj1AwmQiyJpLlmog8bWzw=;
	b=OFwNpYvL1llP0KsFsZhya9dGb9kAPQBLzz7OHhfax0ylx+6WEetMCnRaDxyoM/pMoKdFhL
	ddud2kIJ5Q/utiqxPLGANVQmnq3SKhvOFZViBvi2ZMjU9AdxeRANm3WYKLoEaDI+Bha9i/
	W0V38exsHuFSCiNSU+M3RUBDBhNfzp4=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf03.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn
X-UUID: 0bc1a89af13d11f19a56ed5b684f684d-20261206
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM, HR_SJ_PHRASE
	HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT, HR_TO_NO_NAME
	SA_TRUSTED, SA_EXISTED, SN_TRUSTED, SN_EXISTED, SPF_NOPASS
	DKIM_NOPASS, DMARC_NOPASS, CIE_BAD, CIE_GOOD_SPF, GTI_FG_BS
	GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:28e5a830-d806-4bf0-936d-3b98199ad8c1,IP:10,
	URL:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:35
X-CID-INFO: VERSION:1.3.19,REQID:28e5a830-d806-4bf0-936d-3b98199ad8c1,IP:10,UR
	L:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:35
X-CID-META: VersionHash:7db8b62,CLOUDID:9fcce8b9aaa9c6728709569ee8f75679,BulkI
	D:2612061419569KL6JSBK,BulkQuantity:0,SF:17|19|38|66|78|102|127|153|865|89
	8,TC:nil,Content:0|15|50|99,EDM:5,IP:-2,URL:0,File:nil,RT:nil,Bulk:nil,QS:
	nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,AR
	C:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 0bc1a89af13d11f19a56ed5b684f684d-20261206
X-User: lienze@kylinos.cn
Received: from ubuntu [(111.193.136.161)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1967303307; Sun, 06 Dec 2026 14:19:51 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH] mm/damon/core: fix pid reference leak in damon_set_target_pid()
Date: Sun,  6 Dec 2026 14:19:15 +0800
Message-ID: <20261206061915.294783-1-lienze@kylinos.cn>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 69tg9bozdjxfx4rg17t6nnq9ha3jatmt
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: E3B7A20009
X-HE-Tag: 1796538005-943445
X-HE-Meta: U2FsdGVkX19KdPzK0r1yPaZt60YjovhIAYnx3toM5qXBjBoPfUshXAiMczwYpglaapNwP/Cj7qnJ+XUV9h8aQaY8hFP/cSMz8FPAo69oqAev/FXi2TOMbO8QoonIvUBVP7iAAuBbGxq2QcXs+8FyHBczJBzyONOnxk2okcr4BR2nLqyGUBKlLj01SvtWe5kFAImSuEZE7rC03hOtVCoOFHO5SgeTWRcaWpTHN+DoVTqK7+hmiPbsX/QVHSUPtCMfNzn3KUT6kdHCoGkIw6MY8YYad5ShNcYgxmO+Nkmrg0wHsOMXfoA0erXubMLAftXgYOMFsRzZWcdsO9Y/mh+EYYrKWOo/4bUrd9og61mfyuB7aFy9WptqlqlOuwgyWxELkSDGxzfC3DdGGTDhh7Y/hWioegkFOmRrO4hQRcmjnUo7V07gkjHazyzzTyYwhcunB/KOLbsen8jB9+9g6eGChLjXEZZwrR0qwZ12EpaA3myrmbHk1MMFqB5qTE5KXQHSw6W9oJazroiVKJ+LiSdEO5R543tlkPHWv2igdndU0jHcSLE1Iaqcb0LXXrWbOa95wvncbhPu+TlDqyn0ctzxxH3zrAJ7avj8BpWP4mKD+WtKR1eTTPTLcuVFkA6cyJyio+6XXI1WmKJ0j83WQKHcLPLyJ3ciHZiQStvGAgksydPvJUS/MHmKWgbz1QoteeFwwaSvRIcaJfBoBBBPV6p2iAD50Thu3zGx5iOQTvszt2mVs2ruk/P44wdwKkFLDv1Nq4oNGX/vLlAQ1b8exT5ff4BnXQvyYpVhtm+Ex3IK3dBXX9EH0+M/9rhzXAUNJszB2D8/FFnkEfiQ/dKUCNIUn3H8RfZicsilS2G4MirB9+Mx/huG2puijqTS3xvA5d8BOk5gQ4isoDH9H6Rrz0WOPFeOgwnswH73B9foJmf+k7GM6Ct91xTo1TRezmix/14BeQRVGb7UMAjkR0PdsAO
 gzJbooPk
 IZ0Z4/hG3CMlObtk+5c5TeNxKkS9FAgGgvAbXK5zfrpuz8zGbMdnifsLqTXg4ddTnOXH1ypM1wvN/T6/jjb2+4Lz/nTwxr2JhsV3fnNSi5jJH/mU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

damon_set_target_pid() overwrites t->pid with a fresh find_get_pid()
reference without putting the old one, so calling it twice on the
same target leaks a struct pid.  On failure it also clears t->pid
while the old reference leaks.

No in-tree caller hits this today, since everyone calls it once on a
freshly created target.  But as a general API it shouldn't rely on
that.  Fix it by putting the old pid back before installing the new
one, and leaving t->pid untouched when find_get_pid() fails.

Fixes: ee5a5b0a2813 ("mm/damon/core: introduce damon_set_target_pid()")
Signed-off-by: Enze Li <lienze@kylinos.cn>
---
 mm/damon/core.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 6dfa31cd2207..c04c9656193e 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -872,9 +872,15 @@ void damon_add_target(struct damon_ctx *ctx, struct damon_target *t)
  */
 int damon_set_target_pid(struct damon_target *t, int pid)
 {
-	t->pid = find_get_pid(pid);
-	if (!t->pid)
+	struct pid *npid = find_get_pid(pid);
+
+	if (!npid)
 		return -EINVAL;
+
+	if (t->pid)
+		put_pid(t->pid);
+	t->pid = npid;
+
 	return 0;
 }
 

base-commit: 43e4338eed2ded03cb7ef3f0652eb703ca32af44
-- 
2.53.0


