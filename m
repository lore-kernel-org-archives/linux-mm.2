Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B019A606A327
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 08:32:06 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id D843A6B05B1; Sat, 12 Dec 2026 03:32:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D36666B05B2; Sat, 12 Dec 2026 03:32:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C728C6B05B3; Sat, 12 Dec 2026 03:32:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 000436B05B1
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 03:32:04 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 87F4E12090E
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 08:32:04 +0000 (UTC)
X-FDA: 85534663368.11.98BEB1D
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf15.hostedemail.com (Postfix) with ESMTP id C44B6A000C
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 08:32:00 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf15.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797064322;
	b=7Yb320QH4w6pRfQHZYGV1xwKZSjSvNMbq/Cb3quYj0DyissVbyRKTirCw9ePd6ijDo9pk0
	RhZGlcxA79EeNgKCOnAowW9Ymd4ykIw4QNtp3L51uU2wfTnfKiUbkxTOHdhv4Oqu0KxA3L
	6qQU9IJAic4nGJVE5Rn3gmgDnCVkk/8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797064322;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oWLx7kKFsL+1jDxQgzjZGF6EZSe5GYE8A4v/CTVemWY=;
	b=iMbizaudgjK6ZS786jjVzOoU5DeLQhtqfMzvyHipGhreOTthUvdS+U+xb3vzvQBYOO+R8q
	koTBBHuCuZhfOsqhbX0B0/gVzr3tpaUz7QzOBnvWXt9Ozyt6BQQGa6O57ykBNBvWOp1Olr
	zLz81Ya7S0fh8h4JK3S/UuIOPxIOqxk=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf15.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn
X-UUID: 7833f60ef60611f19a56ed5b684f684d-20261212
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NO_NAME, SA_TRUSTED, SA_EXISTED, SN_TRUSTED, SN_EXISTED
	SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS, CIE_BAD, CIE_GOOD_SPF
	GTI_FG_BS, GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:1fac8b46-9cb6-485f-9d36-a3b39396d9c5,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:1fac8b46-9cb6-485f-9d36-a3b39396d9c5,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:cebefaea9609bab7208e46720d3e1495,BulkI
	D:261212163150BJX9S8TI,BulkQuantity:0,SF:17|19|66|78|81|82|102|127|136|153
	|865|898,TC:nil,Content:0|15|50|99,EDM:-3|-100,IP:-2,URL:0,File:nil,RT:nil
	,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,B
	RR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 7833f60ef60611f19a56ed5b684f684d-20261212
X-User: lienze@kylinos.cn
Received: from ubuntu [(111.193.136.161)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 346370681; Sat, 12 Dec 2026 16:31:47 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH 2/2] selftests/damon: support 32-bit systems for access pattern age
Date: Sat, 12 Dec 2026 16:31:26 +0800
Message-ID: <20261212083126.596414-3-lienze@kylinos.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212083126.596414-1-lienze@kylinos.cn>
References: <20261212083126.596414-1-lienze@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: C44B6A000C
X-Stat-Signature: ubfxmnmufsaenn7ok5eu5km9fwxnphhz
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797064320-511266
X-HE-Meta: U2FsdGVkX18YtFV+5VAoVd932ZQUwJzEuRuvSqwEvMMadbA/ktK4s7fPZtJohO9K7GFJHCMGfIEZVE23mQs0w9fpa+e+oVbKQGpimF4IVirzKnxj1ssy3OgRdfLpo48ZEmEk8taB8dw/gQHSENfIW1JE+3SXxhLFTtcFeD7e1qSptpFAFUSfFLvite9YPI+E32NGHU9BXtyfYUr7p3U2z1ZMQU9eM0THQy4Q488y1+RW9XAKctwwAmdcqmK8vsLHtvLVEDG5XJhl8Lg8O/smx+sC5w35Avz+U7KfKwfGx2Yphk6kw95zqQalnrnW++16E4wLauaO9dDZWSjKBt/SeS9l8IxwPyynKK12xIK+fhmMoMo8MpWw+7dMTch7TQXgehn/OXS2VqMtELpHNhp+wkrKOqEtyEv56oLrovVaCwHdvQflft3rBxDF4wuIvf4HJxSceU8wcdev/hEP92eIX5gStm95E3HT8Nob/1zrSLaF+BwiFRAbaaWrrizba581h7y0Vw25AEcZepRw1+eHaUnSqpRqPAkBruOpnMQ1QMmZB9l0opOo04BYOV4CTJrGIRnXqrHSfrMwZv3QQHzBlwmfStALhWiG+aWVDs+NMAgubDP9YWvl1kToOnjUpgiEoT2juw2k7OcY7JZn/fMhlp3Yiqpe7qkjXgi//tkHoTwYSk6sfYO9/MvOoTeZfsj3R50Uizo9+PcEMMqHPcqDRD1R+PvvaUHv8U2Xj5GCIkZVr3MMkCii2UWI86CszdqzK996Ynnbigek3ksSchoYAb4wn3XLYpp/H4ItQNQrZ5UaajDRO+2l1ga40BD6oDTNPFdq1t0kndC2bie5fvCQrQOXnnQ/T/655zwddJObYfPRCpQNLu5A8Jl6gnvO/JCxy8UJmOKW3ZIHdDUM3GEX/uzBQmbQU/HBxKDeYNLY6tLVpKs1PcEXtN81h+DH5J+otoItQ0Xn2TuCAUaiEmf
 kLcY25Vn
 YnD3ZN+OBBhgCub2410pyaQma5neyqI2V5lS7zTZMhlPtsJl6jbd3rLPo+w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sysfs_update_schemes_tried_regions_wss_estimation.py, damos_quota.py
and damos_apply_interval.py set the age maximum to 2**64 - 1, which hits
the same -ERANGE from kstrtoul() on 32-bit systems.

Use _damon_sysfs.native_bit_width for the age maximum, as done for the
size maximum.

Signed-off-by: Enze Li <lienze@kylinos.cn>
---
 tools/testing/selftests/damon/damos_apply_interval.py       | 6 ++++--
 tools/testing/selftests/damon/damos_quota.py                | 3 ++-
 .../sysfs_update_schemes_tried_regions_wss_estimation.py    | 3 ++-
 3 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/damon/damos_apply_interval.py b/tools/testing/selftests/damon/damos_apply_interval.py
index 0ad110be0fb9..b8f0c065abb2 100755
--- a/tools/testing/selftests/damon/damos_apply_interval.py
+++ b/tools/testing/selftests/damon/damos_apply_interval.py
@@ -23,14 +23,16 @@ def main():
                     _damon_sysfs.Damos(
                         access_pattern=_damon_sysfs.DamosAccessPattern(
                             # >= 25% access rate, >= 200ms age
-                            nr_accesses=[5, 20], age=[2, 2**64 - 1]),
+                            nr_accesses=[5, 20],
+                            age=[2, 2**_damon_sysfs.native_bit_width - 1]),
                         # aggregation interval (100 ms) is used
                         apply_interval_us=0),
                     # use 10ms apply interval
                     _damon_sysfs.Damos(
                         access_pattern=_damon_sysfs.DamosAccessPattern(
                             # >= 25% access rate, >= 200ms age
-                            nr_accesses=[5, 20], age=[2, 2**64 - 1]),
+                            nr_accesses=[5, 20],
+                            age=[2, 2**_damon_sysfs.native_bit_width - 1]),
                         # explicitly set 10 ms apply interval
                         apply_interval_us=10 * 1000)
                     ] # schemes
diff --git a/tools/testing/selftests/damon/damos_quota.py b/tools/testing/selftests/damon/damos_quota.py
index bdfd22f00079..4e8746a5d382 100755
--- a/tools/testing/selftests/damon/damos_quota.py
+++ b/tools/testing/selftests/damon/damos_quota.py
@@ -24,7 +24,8 @@ def main():
                 schemes=[_damon_sysfs.Damos(
                     access_pattern=_damon_sysfs.DamosAccessPattern(
                         # >= 25% access rate, >= 200ms age
-                        nr_accesses=[5, 20], age=[2, 2**64 - 1]),
+                        nr_accesses=[5, 20],
+                        age=[2, 2**_damon_sysfs.native_bit_width - 1]),
                     quota=_damon_sysfs.DamosQuota(
                         sz=sz_quota, reset_interval_ms=quota_reset_interval)
                     )] # schemes
diff --git a/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py b/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
index 36e7ae5f826d..f5a770f8212b 100755
--- a/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
+++ b/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
@@ -20,7 +20,8 @@ def pass_wss_estimation(sz_region):
                 schemes=[_damon_sysfs.Damos(
                     access_pattern=_damon_sysfs.DamosAccessPattern(
                         # >= 25% access rate, >= 200ms age
-                        nr_accesses=[5, 20], age=[2, 2**64 - 1]))] # schemes
+                        nr_accesses=[5, 20],
+                        age=[2, 2**_damon_sysfs.native_bit_width - 1]))] # schemes
                 )] # contexts
             )]) # kdamonds
 
-- 
2.53.0


