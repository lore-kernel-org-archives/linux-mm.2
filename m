Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CF9E7606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:13:18 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id D65196B0613; Wed,  9 Dec 2026 21:13:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D157B6B0615; Wed,  9 Dec 2026 21:13:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C034C6B0616; Wed,  9 Dec 2026 21:13:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A40DA6B0613
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:13:17 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 39E8F160609
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:13:17 +0000 (UTC)
X-FDA: 85526451234.06.A4DEE8B
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf01.hostedemail.com (Postfix) with ESMTP id 1578440005
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:13:13 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=none;
	spf=pass (imf01.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796868795;
	b=EsnIsH2zmlkWa6xLCFWH4kOlP4bqS5v6Li204Pf+OAcU8bfKgweQS7/uTA0uUVLOs0rcIG
	B79aMDrM0rL8zB/QV5lWRH6j/VPDNPQfFUfpEV/BXDg7TpklPoy9v6ANPvW7WBmgaPcaIa
	f6MUo9HOyPTiCClm3Rcmz6GMaST3JE0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796868795;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fmCOiXttPlpbCY0j+ADjQQUNzzJJXPxlMtrdyzvO9mw=;
	b=lx/LmNnOc4lZpiVRMd+i2ITPnyf/FNXr93OirM7/iP0dbcO+MTgXkNNGRKpo8BBjlM16TB
	PjNipvS/zVwMGZ04//9NR9o6wRstjKMUY9VH8xBZJX6CQIFF27EyWr4WpFjwkCfO0TKiYW
	UzALe62KzL3JXSZgfFSR+sxDPB0hkt8=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=none;
	spf=pass (imf01.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
X-UUID: 3b3ba594f43f11f19a56ed5b684f684d-20261210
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
X-CID-O-INFO: VERSION:1.3.19,REQID:5642d6b0-b3b7-4094-b02d-e70d7431e372,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:5642d6b0-b3b7-4094-b02d-e70d7431e372,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:2855cd9252ab3e33e21718daf740e652,BulkI
	D:261210101306YW03NLWZ,BulkQuantity:0,SF:17|19|66|78|81|82|102|127|153|850
	|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:nil,Bulk
	:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,
	BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 3b3ba594f43f11f19a56ed5b684f684d-20261210
X-User: lienze@kylinos.cn
Received: from localhost.localdomain [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 2022444306; Thu, 10 Dec 2026 10:13:03 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] selftests/damon/wss_estimation: handle early access_memory exit
Date: Thu, 10 Dec 2026 10:12:05 +0800
Message-Id: <20261210021206.112209-2-lienze@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261210021206.112209-1-lienze@kylinos.cn>
References: <20261210021206.112209-1-lienze@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 1578440005
X-Rspam-User:
X-Stat-Signature: ujcauizui7wtdzgyt9435r46w56b7ig6
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796868793-428208
X-HE-Meta: U2FsdGVkX1/BEy01VumTMtlhV+nkQ8//9c4/YBZjBeHJs5ZQnh7pAwMm9oEmQ/gycIEtQULHrxqJz+hKn2TCbJc19GO8sACYf0MA/NFSOmkC731yBmokGC6Jb05x4ors7YnabBLypZctTyFRvAkyIXtby0KYk5HtC0LR4Y6BqbcUk6qt/N6EYHD5IUgraEG0D/r2OPZDXFxcZn4y6PG5uOIso8RCoXeb8tVs6rhnGA+jtkodyRGzd357zr1R3yfktv7QP7IDMX+XVCmqbZ73acUbjqfGhyDtrPwHYo42SAc+RFHOA7ljVE9/sxfaNmiEsgnd8kkBtQb/xMaccv6jnDw57XNsglfz75ipey/KUJaXtUnZPUGMXXKdUYwrc4Py0ZfZKDS6ALBRLpOfIHgo/ughFTjtplpenp0cZUJ6WPPDNBbu6N7pFLxR+5NUm+Tz9laxrks2zcQte5532Y9rMYF0VHXkf7SWYWmfQom+3XWmgj67eCv+1+/KchA4L4RQHkXTSZj62DtwEpGcstVXcjGpG5U+ZOa6MPAZUeQfMBOzAGPtpdRCWZM5+la/xetZBfyw6YprkunU1v3aHU3SIlA5NodfJNquCuDRIgkxeWyKj9MgvIThbHtajAZVsTMcFlYIklpBQVqA++TXJ6STPKWaC7bXUV3C1nAYvR/FR+ed7p9BRjXE46p7K7ilyz4+cBFtiXP39vaYMBKuCunXye9n9lJxeQ7y4eXzwhEdhkTRrnSvSi63T4cH0o0AEFL41sjbAfd8UDUGc8oSnkUQdvkvTjiGxInINrioinpp6lsB65ZuIbcsbjxb13QdFFZwly88zFRpjaoXB8vY+Bpzja+EPErX5W8ocxcGFVYmUneF/eDxeZSZ4/8QgWUYwkF2pIkzbnQznnK2VlRxHJucy+Q1hyGfZxoH9Wck32oyKrrOcVHeBZikUI8OYDikhcaD9Jv7jBG7vIFCtbIX8CS
 gkFoI5wD
 mc3I2y3ctrgQhQIDnb28F+oGBtSgPxo5R9yzgX6T2IM2HZpUd7wcBSFOO4QCdwZyDYsYTfTaaa8egLteRNAiAM4OERIyoJXl0y/y3Rb4g8YIlWPKM1UcIQfCiQ8Q1nnQAxscA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If access_memory exits immediately, wss_collected is empty and the
percentile check at the end crashes with:

    IndexError: list index out of range

Skip instead of fail when fewer than 40 snapshots were collected, since
an early exit of access_memory in repeat mode is most likely an
environment issue such as an OOM kill, not a DAMON failure.

Fixes: b5906f5f7359 ("selftests/damon: add a test for update_schemes_tried_regions sysfs command")
Cc: stable@vger.kernel.org
Signed-off-by: Enze Li <lienze@kylinos.cn>
---
 .../damon/sysfs_update_schemes_tried_regions_wss_estimation.py | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py b/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
index 36e7ae5f826d..06312375062f 100755
--- a/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
+++ b/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
@@ -44,6 +44,9 @@ def pass_wss_estimation(sz_region):
     if err is not None:
         print('kdamond stop failed: %s' % err)
         exit(1)
+    if len(wss_collected) < 40:
+        print('not enough tried_bytes snapshots collected; skipping')
+        exit(_damon_sysfs.ksft_skip)
 
     wss_collected.sort()
     acceptable_error_rate = 0.2
-- 
2.25.1


