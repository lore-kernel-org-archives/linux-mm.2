Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 10C39606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:13:29 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 350DC6B0616; Wed,  9 Dec 2026 21:13:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3024B6B0617; Wed,  9 Dec 2026 21:13:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 218156B0618; Wed,  9 Dec 2026 21:13:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 926276B0616
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:13:19 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id F0F7BA063E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:13:18 +0000 (UTC)
X-FDA: 85526451276.16.EFABE21
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf14.hostedemail.com (Postfix) with ESMTP id 42251100011
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:13:14 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=none;
	spf=pass (imf14.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796868796;
	b=B9UcNIMNHvXsnnpQnPTEf8JksTE+7ASeuPaRTs1gYUC7eWq9qW+6FACQbM+PhzXGQIQ6Yw
	zUixVKBSMMk/U9glinkOJvOPY8lHChBr0RUB1KzcDO95RtVnXp9Xyiqn50YNmJ8A95ikLJ
	xTIQd+B6W2bgWoZ2Hpbsq9GW/7a14Io=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796868796;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PM0WNchiiRRil5oluc+jwqoQFQzUZFawgXHIs6wh/N0=;
	b=hoRjjD45vII+tT/AiLO5qsOfWh+lzmo082bdmSL+vxbwm+YjOMBzc4zBywxzJt1FHdCm6C
	UxYhsVQQy7NjjuUOvzgSxzNzXrCDJkqsJTnp1RDNmQSFdWXoH4vzT3Q8lGC+ynVN8DAgad
	8gyia5YBWL0Y1ijzHpYVd8Qvd0yxeGo=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=none;
	spf=pass (imf14.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
X-UUID: 3b5066b4f43f11f19a56ed5b684f684d-20261210
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NO_NAME, IP_TRUSTED, SRC_TRUSTED, SA_TRUSTED, SA_EXISTED
	SN_TRUSTED, SN_EXISTED, SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS
	CIE_BAD, CIE_GOOD_SPF, GTI_FG_BS, GTI_RG_INFO, GTI_C_BU
	AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:ce87fee6-48d0-4381-8aae-ce9201f74372,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:ce87fee6-48d0-4381-8aae-ce9201f74372,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:9b7c7bc853b5f50ce9f6684d1f02fc80,BulkI
	D:2612101013064PN7Z1GU,BulkQuantity:0,SF:17|19|66|78|81|82|102|127|153|850
	|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:nil,Bulk
	:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,
	BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 3b5066b4f43f11f19a56ed5b684f684d-20261210
X-User: lienze@kylinos.cn
Received: from localhost.localdomain [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 913848260; Thu, 10 Dec 2026 10:13:04 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v3 2/2] selftests/damon/damos_apply_interval: handle early access_memory exit
Date: Thu, 10 Dec 2026 10:12:06 +0800
Message-Id: <20261210021206.112209-3-lienze@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261210021206.112209-1-lienze@kylinos.cn>
References: <20261210021206.112209-1-lienze@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 42251100011
X-Stat-Signature: aw43pnspcssqbbcw8kqzen1cei5tqf7k
X-Rspam-User:
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796868794-221499
X-HE-Meta: U2FsdGVkX18SJ/V2QQ39Pmsy6a+yRn5Vv1454D/V0Ulgdm/nfZisKdmhznOvJZnVYP12B4jSF5TFseelHvO/lu58xkNzLkPIFjW+tr0g6Lh95clsEsM2VnHvuu2F1npUNl+WQZSqTcmpBoKDMGAJwEjQk8AThUVv7NENA2DIRm2ZSVrtZCnDyGaWXgDNLFfuIkU7ezp+IXWdz0IpA4w3iw6QpZCmx5W2vf5gMraM2RkbTulghB2aidY0drDcLCpKs04ZzOLAki6iLoiYse9tWdAZtEYrnjrqohjwewe5CN8CGveMqoMtMIpRjV9PP34ekElzcCPSFmqefdtFjcsBLewhZNY6e87DBcKDrBTYz9TSTlzdRRczPpexbYHZW0p6oYsDLDIymdb5YtQYuzx7c7iw9+C9piGyLjzQZiSYCO6ZSMOl8dt2ofXyCqIN9l4Psc7sHydZ1vyo2o/j7AXMihzGZ18IXw5sksQQJ8hMEIRxz4zzg/3HVW+iHqepJw/CwpMnnONQA1qEQNubMHxqK+APp2C46djEGy0Ru5VHdziodXhgNAk+4fkzBHbPSzatfBPvo8l1yRrNTk1IDPKdHhS2Cu60T+HIA9CEvs4ws2MoOi41wM9AywBxQu40xTw5oU/ziDmr75WN5k+jt4qXeCl9I6jXCe2VuYkjNaUlWU8ALSxcEFSl5dDFEFezHh2Nsr7aWWEhmCjJ268/5Icom+KKVDF31i+N3V5Be0Xrw1vHYJTmbK8jsPulhsjfPpKZY6Xay75Muh70aUkwkYaMFYHLTVH1NpGwCEzfEK4dFcRUFB4c1DYIE/BEZ6TgUTo3D4ZulLQxxgyGPKDehRF9eN/kaAhNXzy1l0tYnr30bMj3gx+vOm1ufdR+IZpIaDHYi7jTqEL2T3K22XU3jaHhS9xewNvcUWHAlqHROvGWVTM7z3BML++UWQit9qq2ptDoy9VsVdU2B/jiNva98Tn
 thq+dVdG
 A6McG2Cq3uFHexWzs2xX5Wl3ex8AqVa60W7ILzfUmvgmUeqx+cvg9b0IB5I0pNHFoyzpHE7NEriH3NAKqvldSpbnFg5/r5boilrHl5TFBPtI0dzw/F6kzkJi7DkHwO17XhApJ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If access_memory exits before the first update_schemes_stats(), the
schemes' stats stay None and reading nr_tried at the end crashes with:

    AttributeError: 'NoneType' object has no attribute 'nr_tried'

Skip instead of fail when any scheme has no stats collected.  An early
exit of the target does not mean DAMON is broken.

Fixes: ce7a2834659f ("selftests/damon: add a test for DAMOS apply intervals")
Cc: stable@vger.kernel.org
Signed-off-by: Enze Li <lienze@kylinos.cn>
---
 tools/testing/selftests/damon/damos_apply_interval.py | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/tools/testing/selftests/damon/damos_apply_interval.py b/tools/testing/selftests/damon/damos_apply_interval.py
index 0ad110be0fb9..80ee9496a981 100755
--- a/tools/testing/selftests/damon/damos_apply_interval.py
+++ b/tools/testing/selftests/damon/damos_apply_interval.py
@@ -49,6 +49,10 @@ def main():
             print('stats update failed: %s' % err)
             exit(1)
     schemes = kdamonds.kdamonds[0].contexts[0].schemes
+    for s in schemes:
+        if s.stats is None:
+            print('scheme stats are not collected; skipping')
+            exit(_damon_sysfs.ksft_skip)
     nr_tried_stats = [s.stats.nr_tried for s in schemes]
     if nr_tried_stats[0] == 0 or nr_tried_stats[1] == 0:
         print('scheme(s) are not tried')
-- 
2.25.1


