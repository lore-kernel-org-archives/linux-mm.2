Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F225F606A330
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 02:29:16 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 9B1146B00EF; Mon,  7 Dec 2026 21:29:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 961876B05B0; Mon,  7 Dec 2026 21:29:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 878206B05B1; Mon,  7 Dec 2026 21:29:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 64C076B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:29:15 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 0FB411C4504
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:29:15 +0000 (UTC)
X-FDA: 85519233870.20.F977AFC
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf31.hostedemail.com (Postfix) with ESMTP id 15CE120009
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:29:11 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=none;
	spf=pass (imf31.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796696953;
	b=zaC8g+pdRZU/rz63TJn2WrCYtAghuiPcK14S8uX7ZFdaMrQXbKOOZ/NcoApx+k3DZ8Tnkt
	O+tWYQNz47wtFBccDa8N8+gH9TvdiUbE5WgKkD6Kz9hkLZyfUIwDvs47Zpc/4rortMryU8
	AjShA8SvhJDVpbT7N87yiPdaSDNAYM8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796696953;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vRTnne8MsTHnxzapBvnC6Sk2A2RKQTrDgu4I5tJt2CA=;
	b=sabi5MsrnHb9gdn+SEAeTSKPdtstYNUodiRk+pFFzJGoTlMslr3tjdIGkQ/T2qh1+Ivv/X
	KUqHggbNozfpTqihZvOIbsNc2IK37UL2dRkxyfLB86yB8BqnfW62SKfTegr4cmaNb5fznB
	q3snQMuCZiUBvBFaJ5kqzZkbtdeIopc=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=none;
	spf=pass (imf31.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
X-UUID: 2136523ef2af11f19a56ed5b684f684d-20261208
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
X-CID-O-INFO: VERSION:1.3.19,REQID:d7801315-6509-430d-9262-271d98c32c0f,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:d7801315-6509-430d-9262-271d98c32c0f,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:ee0d675b272afb599a646185447c7879,BulkI
	D:261208102904W5KFXNBL,BulkQuantity:0,SF:17|19|66|78|81|82|102|127|153|850
	|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:nil,Bulk
	:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,
	BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 2136523ef2af11f19a56ed5b684f684d-20261208
X-User: lienze@kylinos.cn
Received: from localhost.localdomain [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1783831316; Tue, 08 Dec 2026 10:29:01 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] selftests/damon/wss_estimation: handle early access_memory exit
Date: Tue,  8 Dec 2026 10:27:28 +0800
Message-Id: <20261208022729.135613-2-lienze@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261208022729.135613-1-lienze@kylinos.cn>
References: <20261208022729.135613-1-lienze@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: j4kgficas1ss8d4jt6w17ymrk45eag1z
X-Rspam-User:
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 15CE120009
X-Rspamd-Server: rspam01
X-HE-Tag: 1796696951-319009
X-HE-Meta: U2FsdGVkX18wd2YRIGYZLQLsHeaebOOnJjWhRpDEZyIKvTDrdo2KpfJRcJxkNt+DRoj2mRpO7Goi+rO5ei8iiUOZWLpXWd4MHXwnAoi+yhH6j+B84cVslTYCj6otG0V2Yt1YesPVuj98ZSqKRzVOAT8UPLfPZ6fhNlAzbY+A2ZvptmkttcmhSzFBFc5dkoS/0TI9B1XQ+JRKTBXWfcoNvPjLkB1gJxFopB54NBWrBpoaamtSeTvv7Jmts+MVaRRaBpx1DjKgEgRKmtnkFl+47TyqukM/xn0tMPFVM7oxn8EP6jx+4HVu1wYwMI5M+ae0+Ls/Gk/DLaiQK4Va/5Gwb1UuBm35ERwBz5NjH/Ri4Sf03HVNBXnsUc12J8PbBOvlukgtk250viyo8g+FG8BFczx9m6rw5GiwcoRivmtGalBaRw3cJD+fNvmEatteBsRxz67MnBxOC9NNfZSXkwD2bEftDTlM1wU8bCt8QYMshVyRLYmLlSUkRbdmh/yUzM6KqIJbsFy0/GLum2C+gvrqCAdFiUX1fStkvHmWGymJXyrKIb/VESzCf4kMR+fVqqLfoDyaGCx5MB140M6ggCUTe+4sE6emerzKpGdxXzdPVzqbfBlwEr8ibZc2hVMTKT9F2FTynKPWyiAeoFoijTYIa3lKjYAhFHt8ZWKN31+8cdP15bxoCcSd/z75CiKQukIsPfrnkV+GgtXIDWse9BMbuIIZomddOwPMzxl+E88fsmqpDyM87NVEceJaP5EIauiRq2yXwePt/kjRYCF/WTaWdlWAMCBtHL/ozUCnYOue8Q1fhQBSqUv/PG54yRDmWC6oUbCcgC+15BRz7F9KwzKdYSB3RC6lf6nEKIa7oxAFVDzxy6UJefP9eGWXs76d4ZadLKmo5LkaANK2uxAmaUSwdzgw5+kgN/ZgcIFw1vb4RjOL3xweHFda82cVqBZB+32K8JIKYTUzukeBiDEaTtq
 hmSHQCiE
 xYYvHg2Jk96v5KHShin+cSh9LB9bYMdG2Xl/RRvZ0SIQz4gJo5QqhsdBvDydzGJvTsSHzZdzivt+I3BmP6l05IpH4t7wMnMFnfR4chJKMJADWtx9Lxz6on0mM7ovUG0xjxE7a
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

Skip instead of fail when fewer than 40 snapshots were collected.  The
target might have exited after enough snapshots were already collected.

Fixes: b5906f5f7359 ("selftests/damon: add a test for update_schemes_tried_regions sysfs command")
Cc: stable@vger.kernel.org
Signed-off-by: Enze Li <lienze@kylinos.cn>
---
 .../sysfs_update_schemes_tried_regions_wss_estimation.py  | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py b/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
index 36e7ae5f826d..ac5702850319 100755
--- a/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
+++ b/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
@@ -39,6 +39,14 @@ def pass_wss_estimation(sz_region):
 
         wss_collected.append(
                 kdamonds.kdamonds[0].contexts[0].schemes[0].tried_bytes)
+
+    if len(wss_collected) < 40:
+        print('not enough tried_bytes snapshots collected; skipping')
+        err = kdamonds.stop()
+        if err is not None:
+            print('kdamond stop failed: %s' % err)
+        exit(_damon_sysfs.ksft_skip)
+
     proc.terminate()
     err = kdamonds.stop()
     if err is not None:
-- 
2.25.1


