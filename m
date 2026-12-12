Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D9BC8606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 08:32:03 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id D5CFE6B00EF; Sat, 12 Dec 2026 03:32:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D0DEB6B05B1; Sat, 12 Dec 2026 03:32:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C24596B05B2; Sat, 12 Dec 2026 03:32:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 69E936B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 03:32:02 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 02FEEA02C8
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 08:32:01 +0000 (UTC)
X-FDA: 85534663284.17.2829275
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf27.hostedemail.com (Postfix) with ESMTP id D4C8F40006
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 08:31:58 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=none;
	spf=pass (imf27.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797064320;
	b=B+MSkeWKoV6O9xnV0O89mIl7gwQNtCe66Qx/BMRP3T6YLHmeCjhAnHYQlRovmKbfExRdTm
	viefvql0dawhwkdrcfyUF4cPKJHfpTEW8sveiCRiurQAlrezwhfMVaKEtfegd1OitxDZ2l
	dvTV+pBz1mp9EU85nVBSaB5fuftVqN4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797064320;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=97JeVbijmAxq+5ox1rMkdsfXC1S7vFTJMpNdT2GcYcw=;
	b=FwVR4oMZZJJa90wUZYwywxgcp45MVBsNDQtv/DaJn6i0K1VBbS1rWbz3I2W/uoV/Onn8f1
	2UYbYs3fZ0CHxDXGBni/p0s3JW8NRNLoDYtnAfwH/imx9t8AEZOJSWTtm2TTR1BHKGHO3g
	oOJ2inj/QnMz0lWzRlv66CRKIsaHfH0=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=none;
	spf=pass (imf27.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
X-UUID: 77ffb254f60611f19a56ed5b684f684d-20261212
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NO_NAME, SA_TRUSTED, SA_EXISTED, SN_TRUSTED, SN_EXISTED
	SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS, CIE_BAD, CIE_GOOD_SPF
	GTI_FG_BS, GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:0d31addf-ffca-4d71-a8ba-6e5817b124a4,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:0d31addf-ffca-4d71-a8ba-6e5817b124a4,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:a90ca2515d3c8847eebe9f77a6ff083e,BulkI
	D:261212163150LZBBUUTL,BulkQuantity:0,SF:17|19|66|78|81|82|102|127|136|153
	|865|898,TC:nil,Content:0|15|50|99,EDM:-3|-100,IP:-2,URL:0,File:nil,RT:nil
	,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,B
	RR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 77ffb254f60611f19a56ed5b684f684d-20261212
X-User: lienze@kylinos.cn
Received: from ubuntu [(111.193.136.161)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 50556735; Sat, 12 Dec 2026 16:31:46 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH 1/2] selftests/damon/_damon_sysfs: support 32-bit systems for size range
Date: Sat, 12 Dec 2026 16:31:25 +0800
Message-ID: <20261212083126.596414-2-lienze@kylinos.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212083126.596414-1-lienze@kylinos.cn>
References: <20261212083126.596414-1-lienze@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: t1ffmtnxga3dtuiiapo8dxa7bf7dzgym
X-Rspam-User:
X-Rspamd-Queue-Id: D4C8F40006
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797064318-421147
X-HE-Meta: U2FsdGVkX19k6UavcLjcwmqhdTOoj2RY0CPurKMnnG4b0oCcWSFeTfZTQk9SwBU+qqzdaXO8HEo5Wf5HVmhaA5istUR7UOLgfVvX06hQTLopd4JCfugxkWl3/G19fe1p/augJ9TChcoFKh5I//LWVVU/krhpWFdCt0QQ/vcaPnC+yzp/iiBMGKTTqKN5fHqjubJYyzFdLjK1M92WvlweqErepjvqRoohDxN/8Ut0cK0lOdWIIt7M3L7WbyZGCxyEy+Ha5UkCsx1DdRTwccaAK/+JF4YH74cnHrCLoDg6/evXbZq+VhUar3rbFqrtU4yi6tN4TSW1TW0h/1zIR6s23XpG8BtrZWzvHpgJhhXSqLUKDL7rqA5+d0aSTyeTXt0VTjqYOo3vep0/ulF+KhRMdMeN8fyhpL4tr6PkHRE1r4raUilUD+a0axiOgC/FlGb/iI6zk/BURgtCR6/tcVStmaByNhPvJiJc2EBVo+yruGVaElcaTJa/5fae0Yu+jp9YvTV+5MBECgykSWEomZ5jYpjwNUIILJVdUJqqOB3RvOI/vnCySm6tHNWMZnwnx3VQihe+d+mQ20OiaVU1PmTJ2cHtIUv0Yo1udsxYrQHLhCPcXqtVGWBxBv3Q59pkI05ZikP85fUdzz8dtOLIQn2VPEXuQRIhpNrhG66WeIOWXkGsMarslWoziIvRj5bk2gg6hOwzRj3K7rcdMCm9R4koKPOf/SIRiHaCSTSKbFq440E7DlPKqq8BbQ9V5hIWndanvXadL2V2MMIUHLZlRzLhu792izSXnYyAHv5zvEvx+gncA6RMlRFFe5SWOuvyZtlCyuMBA3NyPqN51uTtkKQLjoE6KJNqUiPNrFNBE1gZk/sIZFnYULbGp6L553A2SZxL1sdcxpkXNnWH7AnRvOBHDrqvex/Km+oPpV10/rIRA9O6dA3mtfHmAzCXCREI+3M/6l68b6Ex8VJwneZ+0OO
 PUSYm7G+
 YN69h1pZavMQpUUPEXwZ6xFR9azErMCYpJDjBJxHdOBW6Pec0GsxgPwOMjn3xa2IkmhXpLHVG48eEygH0IRe4YV7gqNWoIL1EHG7VKFzc60+ybeg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The default maximum size of the DAMOS access pattern is 2**64 - 1.
DAMON sysfs stores the value in an unsigned long, so kstrtoul() rejects
it with -ERANGE on 32-bit systems and a default Damos() cannot start a
kdamond.

Set the default to 2**native_bit_width - 1 instead.  This keeps the old
behavior on 64-bit systems and lets the tests run on 32-bit systems.

Signed-off-by: Enze Li <lienze@kylinos.cn>
---
 tools/testing/selftests/damon/_damon_sysfs.py | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/damon/_damon_sysfs.py b/tools/testing/selftests/damon/_damon_sysfs.py
index e7095c336524..ed31438e515c 100644
--- a/tools/testing/selftests/damon/_damon_sysfs.py
+++ b/tools/testing/selftests/damon/_damon_sysfs.py
@@ -1,8 +1,10 @@
 # SPDX-License-Identifier: GPL-2.0
 
 import os
+import struct
 
 ksft_skip=4
+native_bit_width = struct.calcsize("P") * 8
 
 sysfs_root = None
 with open('/proc/mounts', 'r') as f:
@@ -50,7 +52,7 @@ class DamosAccessPattern:
         self.age = age
 
         if self.size is None:
-            self.size = [0, 2**64 - 1]
+            self.size = [0, 2**native_bit_width - 1]
         if self.nr_accesses is None:
             self.nr_accesses = [0, 2**32 - 1]
         if self.age is None:
-- 
2.53.0


