Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D7890606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 09:03:49 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id E0E496B05B7; Tue, 15 Dec 2026 04:03:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DBE6C6B05B9; Tue, 15 Dec 2026 04:03:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CD7496B05BA; Tue, 15 Dec 2026 04:03:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9E61E6B05B7
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 04:03:48 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D0E9580F23
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:03:47 +0000 (UTC)
X-FDA: 85545629694.06.806B2F5
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf09.hostedemail.com (Postfix) with ESMTP id 94836140015
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:03:42 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=none;
	spf=pass (imf09.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797325426;
	b=G/qPNOO30EbcSgwamHENsjVnpP56b8MVYTgvubE8OHI60zkl5fFIXBlIh6bcy3DZz2TBp6
	SHYMzxOVcssl7kmstP2af/PfHb5Hy7CIZCZ+7WcrCoRENQaPWO+nfHqdLC7+LJ462Q0RI3
	nRp8OivEKO9dHaI77RkgmCIbIWyok2I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797325426;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references; bh=0cO56l0L95fd+/54vuLO2NsiE0/RAc1J5J7tMEXcIxE=;
	b=nHa7Dp3C1H8Wm9/8qWMMiS0sKsxyLkbGrfcnIznPN2JDMk6x14ZmYRSkKgc8G5TmgL8WA3
	tUCqovAJELeyaMucawwrqeqF8HCX3FtQ+DkFZOcWhELlxXbpHE4WF7GZOKch5YYJnzl7aQ
	kMQGzOCnb0MfA8NDSMOQShVi4uU2BHY=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=none;
	spf=pass (imf09.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
X-UUID: 63ea97aef86611f19a56ed5b684f684d-20261215
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM, HR_SJ_PHRASE
	HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT, HR_TO_NO_NAME
	IP_TRUSTED, SRC_TRUSTED, SA_TRUSTED, SA_EXISTED, SN_TRUSTED
	SN_EXISTED, SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS, CIE_BAD
	CIE_GOOD_SPF, GTI_FG_BS, GTI_RG_INFO, GTI_C_BU, AMN_GOOD
	ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:f92c22c7-c1b2-4b91-997d-680a6965baf6,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:f92c22c7-c1b2-4b91-997d-680a6965baf6,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:e7f1bfbf2efb8dd7a17e5411a49a772e,BulkI
	D:2612151703314MWYSRDB,BulkQuantity:0,SF:17|19|66|78|102|127|153|850|865|8
	98,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:nil,Bulk:nil,Q
	S:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,
	ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 63ea97aef86611f19a56ed5b684f684d-20261215
X-User: lienze@kylinos.cn
Received: from localhost.localdomain [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1426590511; Tue, 15 Dec 2026 17:03:27 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH] selftests/damon: skip drgn-dependent tests when drgn is missing
Date: Tue, 15 Dec 2026 17:02:46 +0800
Message-Id: <20261215090246.686895-1-lienze@kylinos.cn>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: oabmkzt6mgmbdt1gfb588hh4u4m8qnqc
X-Rspamd-Queue-Id: 94836140015
X-HE-Tag: 1797325422-91101
X-HE-Meta: U2FsdGVkX19uPrNa0lnAkX6qBdyr35uyxtQXNj1ktosMOdt6tDa0M30PYmXNoFaRSk5H2upKPSIjh1fVGFBO+JFIQa9WVcJRgXhr5qiywQPytY9k5Jj/cn5KoadJbnQg3cVSvvHzw/WXy2EDlmfwtIzCMplNHpHgiY3Px81sq7yUdxpBulC9Zh7N4t8bVGo+FWOdt0eB/8FoLHHUzFEMRqIo8F+K6rJP4w53FIcPdfggpFcBhp6dd9OUWX76WHxNJRJP+9o+inSfryXI/dOOB3jeMLioGntg/Xl5A3Uoc/G7vJMhO5NhBWuO3SUtS+C4tDO7jW0BklI/Z08VqmxHJIyJiFnSPG4HTEVXfEtLGbFd38SkelOfF4rFExTcoVJf1TfH7KGbh4+fyLnBVnO3VCP2mxDPBQOGe/7mmvnkR/I0ZKiuKVgYj5xMZqXi6hQaUepFQKUf4aERysnGShHD2jyf09HR49IxsmHHJqesvk9t/08Y3qysYsurrZhicsmArzmEpLeLNjb43LU8i1rSmWmTChs1Co5KhcA46PiCH+ePD2eRPBV5ZfktBRBDoMij8WOnU94Mr+5aS+6jS5wQ5JJr8AKpxecEZoW6NQBwuUMkuoY/L6l+mLQXJd3Mfo6ue8/iV7ZmZnnRPxpS9y2Z7pRk4xYZSSuGRFlYVmChS0Ho0CTiQIZKeulfVrKaDxwI6vh6A4b7utNVZdODvPjhPOkOR2ANLH6egOQaB1KaOrCw3QWToFO+Ket9hr5zXNtgQm9Vb0o4cDbigscK8DmtQob3lvQy3OwjDAMFHCERp/tjc434IbTGshVL46cPp4J2Wx2Pt5OzmS7on7YuNXyaUL6cKNC5fanH60i3f9NfPyleY6NOmJ5Uz19jTN1BOC5yBFOF5zwcNtHYcLnVoT+o66xG1TPp/IKQMvq0X4BvqFJXeHCAXPDI8JbfW9QyDbVczKrpywgr6T3bzlbZS4N
 3udqrCyn
 JdO4YStibY2009AwvZlK5YZL36/LXEz91YLFKVCSEi4/1q6s1XInIzhtlWg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both sysfs.py and sysfs_no_op_commit_break.py call drgn to dump DAMON
status.  When drgn is not installed, they exit with 1, making the
selftest suite report a failure for a missing dependency.

An unready test environment does not mean DAMON is broken, so these
tests should skip rather than fail.

Move the 'which drgn' check open-coded in both dump_damon_status_dict()
helpers into drgn_available() in _damon_sysfs.py, and call it from both
tests before the dump.

Signed-off-by: Enze Li <lienze@kylinos.cn>
---
Tested on 32-bit and 64-bit x86 VMs, both with and without drgn.  Tests
passed with drgn and skipped as expected without it.


 tools/testing/selftests/damon/_damon_sysfs.py            | 8 ++++++++
 tools/testing/selftests/damon/sysfs.py                   | 9 +++++----
 .../testing/selftests/damon/sysfs_no_op_commit_break.py  | 9 +++++----
 3 files changed, 18 insertions(+), 8 deletions(-)

diff --git a/tools/testing/selftests/damon/_damon_sysfs.py b/tools/testing/selftests/damon/_damon_sysfs.py
index e7095c336524..432c8c8823f0 100644
--- a/tools/testing/selftests/damon/_damon_sysfs.py
+++ b/tools/testing/selftests/damon/_damon_sysfs.py
@@ -1,6 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0
 
 import os
+import subprocess
 
 ksft_skip=4
 
@@ -19,6 +20,13 @@ if not os.path.exists(sysfs_root):
     print('Seems DAMON disabled?')
     exit(ksft_skip)
 
+def drgn_available():
+    try:
+        subprocess.check_output(['which', 'drgn'], stderr=subprocess.DEVNULL)
+    except:
+        return False
+    return True
+
 def write_file(path, string):
     "Returns error string if failed, or None otherwise"
     string = '%s' % string
diff --git a/tools/testing/selftests/damon/sysfs.py b/tools/testing/selftests/damon/sysfs.py
index ce54fa21c09f..1e68f0e193f4 100755
--- a/tools/testing/selftests/damon/sysfs.py
+++ b/tools/testing/selftests/damon/sysfs.py
@@ -8,10 +8,6 @@ import subprocess
 import _damon_sysfs
 
 def dump_damon_status_dict(pid):
-    try:
-        subprocess.check_output(['which', 'drgn'], stderr=subprocess.DEVNULL)
-    except:
-        return None, 'drgn not found'
     file_dir = os.path.dirname(os.path.abspath(__file__))
     dump_script = os.path.join(file_dir, 'drgn_dump_damon_status.py')
     rc = subprocess.call(['drgn', dump_script, pid, 'damon_dump_output'],
@@ -237,6 +233,11 @@ def assert_ctxs_committed(kdamonds):
                 kdamonds.stop()
                 exit(1)
 
+    if _damon_sysfs.drgn_available() == False:
+        print('drgn not found')
+        kdamonds.stop()
+        exit(_damon_sysfs.ksft_skip)
+
     status, err = dump_damon_status_dict(kdamonds.kdamonds[0].pid)
     if err is not None:
         print(err)
diff --git a/tools/testing/selftests/damon/sysfs_no_op_commit_break.py b/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
index 5664f75186ba..90c9dff89201 100755
--- a/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
+++ b/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
@@ -8,10 +8,6 @@ import subprocess
 import _damon_sysfs
 
 def dump_damon_status_dict(pid):
-    try:
-        subprocess.check_output(['which', 'drgn'], stderr=subprocess.DEVNULL)
-    except:
-        return None, 'drgn not found'
     file_dir = os.path.dirname(os.path.abspath(__file__))
     dump_script = os.path.join(file_dir, 'drgn_dump_damon_status.py')
     rc = subprocess.call(['drgn', dump_script, pid, 'damon_dump_output'],
@@ -46,6 +42,11 @@ def main():
         print('kdamond start failed: %s' % err)
         exit(1)
 
+    if _damon_sysfs.drgn_available() == False:
+        print('drgn not found')
+        kdamonds.stop()
+        exit(_damon_sysfs.ksft_skip)
+
     try:
         before_commit_status, err = \
             dump_damon_status_dict(kdamonds.kdamonds[0].pid)

base-commit: 36e685bf4b491d62b70ec301f5c659edb38b128e
-- 
2.25.1


