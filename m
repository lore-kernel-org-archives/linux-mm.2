Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 13174606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 08:16:28 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id C23AF6B05B6; Mon, 14 Dec 2026 03:16:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BFB256B05BE; Mon, 14 Dec 2026 03:16:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AEEC96B05B6; Mon, 14 Dec 2026 03:16:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8A1316B05B6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:16:25 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 2860E1602AC
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:16:25 +0000 (UTC)
X-FDA: 85541881530.28.9058F61
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf19.hostedemail.com (Postfix) with ESMTP id 073451A000B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:16:21 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf19.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797236183;
	b=HAuEPB+XTqmYzUa5Fh5BQ3irween/rbpTozBQF81IPPAtKtMfJPu1+5lm/8rPZGJSH/r9r
	nFHGUWBZJ6CA6R3nF8byRaX6Lz92GckiczSzcN/s6Zt55JQXXGz+ogRxp01B7bTSP2A6bJ
	PLKLaJZnC8WDrfki3pQJoOtUW3HMZe0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797236183;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=M0fgnhDmzWFADITqc1MeZHHoBemNiQuhme9tQ4YRD38=;
	b=vHLx4BqKYHVln4gKU4XCEsyarKVcTrsH4P7OokfPBaTMvn8v9P7pTdFzs+ZMWNKAXGRTcG
	SLO0OPVUhlrrVolbDoeZViNaS91CNhM99yB7R1YTtPxViHafEpcJV/5ReeOyUDQNSuID0r
	7fOGd7F5MQVOTV2z7b5ZqLoRbuNY/uc=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf19.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn
X-UUID: a0073b32f79611f19a56ed5b684f684d-20261214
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
X-CID-O-INFO: VERSION:1.3.19,REQID:19daeb7a-f3e1-46dc-bdb1-1f1a354207eb,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:19daeb7a-f3e1-46dc-bdb1-1f1a354207eb,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:b56f9185f6188b28aa87a7260e4d995d,BulkI
	D:261214161615UX29UL2M,BulkQuantity:0,SF:17|19|38|66|78|81|82|102|127|136|
	153|850|865|898,TC:nil,Content:0|15|50|99,EDM:-3|-100,IP:-2,URL:0,File:nil
	,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,
	DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: a0073b32f79611f19a56ed5b684f684d-20261214
X-User: lienze@kylinos.cn
Received: from localhost.localdomain [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1815171829; Mon, 14 Dec 2026 16:16:12 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH v2 1/2] selftests/damon/_damon_sysfs: support 32-bit systems for size range
Date: Mon, 14 Dec 2026 16:15:30 +0800
Message-Id: <20261214081531.501398-2-lienze@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261214081531.501398-1-lienze@kylinos.cn>
References: <20261214081531.501398-1-lienze@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 073451A000B
X-Stat-Signature: g8kzeagju6he6qy6qqxhpwagni73pukq
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797236181-110614
X-HE-Meta: U2FsdGVkX18gVfQoN+yqo+qmyAaCMLuTKqm3a7sWHKofo2sgbRCblxBd4m0MIhuZHdySA8E0JAHHTo9movKIYtLWwYaZPpuMevql/J3KHJb71v0P8lOg0Ap7jzal60BCKn6uh1/nYVKgogjImQSeecQNVPN0JYs7dYZUGHwWzSUSaFN+axuql08aDeFFjI5vDUYkx5Tl/gnjzZTZhUTAZKu2KrA5AfV6KLpg1rqRPQ5wdz3zt7gJM/iYfQ5kBThcPtmF/piHsRWc6D7e9h9n8oQT/Nh6mIV/eK0YF3Y7hxulU7KRGBqCai6x3A8Wf30glku5Nnk4Mek6a3a7YdVn09qGShFQsxP7hteyLg+Fd4dVBWVDoG3qwWqNyiJhFDF9spnv352AISdaLTQrqPpE8hzVEHDRpV8+2YH507wOxGEg5f1GQslVyQQao+JQ0TcUThCYDXw8MNxzSlYUErYTAZNJ7x8ea5Z2/qV/wfqXRWnhbdS0mfU9KgX/YB4ErrrCOw6UeDe1+gt71NHJ6P3MMuM9RxjkuZwjQ84tZwYKu5bftlbCzF0uXz4UKxrrT/pSdl+i7x/68Qm4h8Rb89/tukkAYPW5P38hA+ZrRwYCyTqaPEgiqfq2vM373SR0f9D/tNMLXQceZpRYawCEgMPaZp+oq9Xmalr/lepsCCq9XCB45OPlqY0AkZH+Ts1uK+hxr5T9iUhc94zpoItgz4T23LRfBegWpk1mzR8Dogtu2H+i00xWbiQhjIz1PpeJ2oBS1pIORLxh5sukipoa252XnHMR1MBvbHiBACwqN5kl4kYvsrGvEmIDx7N6k152XO2+TkrLXgHPP7BuWIHb9B4x0mXbWRyCWStZ7sL1G5anjQlxw7IUzUz7y7weLjMB6UitH00Tju4TuTgpT/3A9Wb4pyFA+UVXareY1Cr9ToPcji5Mq4IpgRPpWL0AtfU6s0QPavR/hCsMQtcVX80KpEK
 rZj+drHv
 G9S5n1WJJP6RsESIU9VJ1kjj8pSpHHFidfK2ohKXc2ZxJDHQIY1Mm0mNvjNAAQqQBajgT33miMVS5cxGnNZyeFY7JTH4USbeDGQ6GYaPaRcMUlW8=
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

Set the default to ULONG_MAX instead.  This keeps the old behavior on
64-bit systems and lets the tests run on 32-bit systems.

Fixes: 306abb63a8ca ("selftests/damon: implement a python module for test-purpose DAMON sysfs controls")
Signed-off-by: Enze Li <lienze@kylinos.cn>
---
 tools/testing/selftests/damon/_damon_sysfs.py | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/damon/_damon_sysfs.py b/tools/testing/selftests/damon/_damon_sysfs.py
index e7095c336524..4b98b1742a64 100644
--- a/tools/testing/selftests/damon/_damon_sysfs.py
+++ b/tools/testing/selftests/damon/_damon_sysfs.py
@@ -1,8 +1,10 @@
 # SPDX-License-Identifier: GPL-2.0
 
+import ctypes
 import os
 
 ksft_skip=4
+ulong_max = ctypes.c_ulong(-1).value
 
 sysfs_root = None
 with open('/proc/mounts', 'r') as f:
@@ -50,7 +52,7 @@ class DamosAccessPattern:
         self.age = age
 
         if self.size is None:
-            self.size = [0, 2**64 - 1]
+            self.size = [0, ulong_max]
         if self.nr_accesses is None:
             self.nr_accesses = [0, 2**32 - 1]
         if self.age is None:
-- 
2.25.1


