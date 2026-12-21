Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D5174606A335
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 08:34:39 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id D319E6B05B2; Mon, 21 Dec 2026 03:34:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D09D16B05B3; Mon, 21 Dec 2026 03:34:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C46C36B05B4; Mon, 21 Dec 2026 03:34:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5CB386B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 03:34:38 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B20FC141479
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 08:34:37 +0000 (UTC)
X-FDA: 85567328994.11.EB29E97
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf16.hostedemail.com (Postfix) with ESMTP id 8469E180004
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 08:34:34 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf16.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797842075;
	b=DaNOJDJej0ik62hucyXLn6+A/VPajFKMfpFU1dn+rLpPye3Rp+qPrbDbpzuX9LMzSVRI1O
	27vZzLYQXVCj6G3gqYz88tU5ii8MAJxi4+pQqx4zljQ/itatjq22MEEYHoalsMAIxdenHP
	c00vBhjWQNcP61ybkeSCe31IKgzFnKs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797842075;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references; bh=Cnz9oo9RAWx0AfPxcYGuiHtyv9mPR/LviMlQksEwVhU=;
	b=JDIhaIRbxZWGylIO+6X5XzVg1ZKLYa6yZIxcF4pW06dx9wqqwxQy9wIagUnGKztnPp63rZ
	lO8CnE3IxW09EKj23Idk59DhLhP1x0OFVPw97BwAmperHhFB4dCeENQptyyWbPVqNjNsk+
	BpV3FVs/jtPvcsja/Yzno3CTL8wwqzg=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf16.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn
X-UUID: 541bb85afd1911f19a56ed5b684f684d-20261221
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NO_NAME, IP_TRUSTED, SRC_TRUSTED, SA_TRUSTED, SA_EXISTED
	SN_TRUSTED, SN_EXISTED, SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS
	UD_TRUSTED, CIE_BAD, CIE_GOOD_SPF, GTI_FG_BS, GTI_RG_INFO
	GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:3dcf516d-74bc-416d-bf0a-b3e161b99d7f,IP:20,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:20
X-CID-INFO: VERSION:1.3.19,REQID:3dcf516d-74bc-416d-bf0a-b3e161b99d7f,IP:20,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:20
X-CID-META: VersionHash:7db8b62,CLOUDID:aeca747718f4961b6c7f84af5c751687,BulkI
	D:261221163427RP3W5L0K,BulkQuantity:0,SF:17|19|66|78|102|127|153|850|865|8
	98,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:99|1,File:nil,RT:nil,Bulk:ni
	l,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE
	:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 541bb85afd1911f19a56ed5b684f684d-20261221
X-User: lienze@kylinos.cn
Received: from localhost.localdomain [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1790188552; Mon, 21 Dec 2026 16:34:25 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH v2] selftests/damon: skip drgn-dependent tests when drgn dump fails
Date: Mon, 21 Dec 2026 16:34:00 +0800
Message-Id: <20261221083400.629876-1-lienze@kylinos.cn>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ao5ggu8wk5y83nik65smartaz5gn3p5s
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 8469E180004
X-HE-Tag: 1797842074-321085
X-HE-Meta: U2FsdGVkX18ta9/a6NRY1j7i5Ls78WJGR+co0bDNFpJoYtvZKbc0i+rC0lKrpXPJRsmhM/nzfUeEfOZeD1xamLigds5u4AAKxIGHNTlT1JTgbMm1j3qX8f5Zgq2To4ILAy3PWlyueP5nJB24AnG4aeakYWRFT39OBeCgvEBtTTmcEZZq1PR9HRQPSkkqKT2CJFylyjQ1TkiFtwgQHWUQbDhxVYEOnx/uh/cQYZbJKq3cIz77Rz3vO4ytNxMpfdm51lnVDIbZuoH5tk1u5Hch6k4K6vuI430VGRnnrEib3aNjJkXarUNRXgS/yp0KJ/mnXgBnKiQlFc1XThYuc+Xm3c6ucThIbui8vJzo1pRCEMFTrYP4xMrhpo5HpeX5wD+x907TYJsu7tzTttbkKv3XGTUWguDBNIz1as1bfI2VgedfRTe/qfCSY120gKd/s5K3TKCETNmQd8MpNAVEDhy70KDrgdC9/Y47R/0hrYMsRZ7OCS5Dq45vvTnE8uKKI5kBw5gjRXxFbdE7HbDpMUxBw/baEyZ7vadfKf1l/91WEkeSFqE5CfjINw+4D1YuuVbpL1JFp2Ivxm2PzqEH152GcQsr7V4i7fxrYpx619YnBf5uONOHUBJb5ZC28aoEeUZZMRo4ZDIUosYpcqHc6PH/qehw7P1YRaM27wgdH9nf6gEcIjjOlLbO45Yx2MBAK76qwRCSSIEhE2xbFI4zefEsLmM9akKLemXAkWkCUVViOfJCzXgUO3KEN4uSa3ORVKcF60jNG+PMM3ZaJJWhUYiDrd8cl6Ej9WxoKQ8XN7jG1HjN5+OmacyKx6/vGct035Q16PSPqLfHvGCOXmIpvQoJ4dGV5t/Jj23y6+KphC0q6Iw0Yvss535JL1TjkWWnDvkFzXHhirQQEpPQ16QCBXLRa97ywswnmZnf2zihe3C9NeVAhivR2uZAsAxdWGJSCNOUqsj8G/HR/YQNMrqQR3F
 PRJfr6Z1
 xPoiOIa/J3ZeWuS714FtiBFjUvHT+YDuBuujS0M6q0egHAiW5J+Rgd3qiSGrwa/EZJ5unuSaJPo1WcVEQmD4o1mZm5w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both sysfs.py and sysfs_no_op_commit_break.py dump DAMON status via
drgn.  They exit with 1 when drgn is not installed or cannot be
executed, which the selftest suite reports as a failure.

An unready test environment does not mean DAMON is broken, so these
tests should skip rather than fail.  Change the dump failure exits to
ksft_skip in both tests.

Suggested-by: SJ Park <sj@kernel.org>
Signed-off-by: Enze Li <lienze@kylinos.cn>
---
Tested on 32-bit and 64-bit x86 VMs, both with and without drgn.  Tests
passed with drgn and skipped as expected without it.

Changes in v2:
- Skip on any drgn execution failure instead of adding a drgn_available()
  helper to _damon_sysfs.py, as SJ suggested.

v1: https://lore.kernel.org/all/20261215090246.686895-1-lienze@kylinos.cn/

 tools/testing/selftests/damon/sysfs.py                    | 2 +-
 tools/testing/selftests/damon/sysfs_no_op_commit_break.py | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/damon/sysfs.py b/tools/testing/selftests/damon/sysfs.py
index ce54fa21c09f..9c52c179f5c5 100755
--- a/tools/testing/selftests/damon/sysfs.py
+++ b/tools/testing/selftests/damon/sysfs.py
@@ -241,7 +241,7 @@ def assert_ctxs_committed(kdamonds):
     if err is not None:
         print(err)
         kdamonds.stop()
-        exit(1)
+        exit(_damon_sysfs.ksft_skip)
 
     # resume contexts paused for safe state dumping
     for ctx in ctxs_paused_for_dump:
diff --git a/tools/testing/selftests/damon/sysfs_no_op_commit_break.py b/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
index 5664f75186ba..7bcce6f0007d 100755
--- a/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
+++ b/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
@@ -51,7 +51,7 @@ def main():
             dump_damon_status_dict(kdamonds.kdamonds[0].pid)
         if err is not None:
             print('before-commit status dump failed: %s' % err)
-            exit(1)
+            exit(_damon_sysfs.ksft_skip)
 
         kdamonds.kdamonds[0].commit()
 
@@ -59,7 +59,7 @@ def main():
             dump_damon_status_dict(kdamonds.kdamonds[0].pid)
         if err is not None:
             print('after-commit status dump failed: %s' % err)
-            exit(1)
+            exit(_damon_sysfs.ksft_skip)
 
         if before_commit_status != after_commit_status:
             print(f'before: {json.dumps(before_commit_status, indent=2)}')

base-commit: 14b95caa99603d7d1c5554485075c7363a5d50f8
-- 
2.25.1


