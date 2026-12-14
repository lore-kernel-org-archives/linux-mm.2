Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AF436606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 08:16:28 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id CE77E6B05BD; Mon, 14 Dec 2026 03:16:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C98AB6B05BE; Mon, 14 Dec 2026 03:16:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BADF76B05BF; Mon, 14 Dec 2026 03:16:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8DE2F6B05BD
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:16:26 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2887D402E4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:16:26 +0000 (UTC)
X-FDA: 85541881572.11.ED5DBE3
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf10.hostedemail.com (Postfix) with ESMTP id DDCAEC0017
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:16:21 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=none;
	spf=pass (imf10.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797236183;
	b=pvJFoHn4RopO7dGTm0rHwROf+8o2wZwX5DrHgjkYS2kKqDuwHOptmvYZaGgD+Ra2OGaXcM
	O1TpFKXr+Uung3EDMUIWBYWcl/2CopWlMGk5xcl4YrVq46GZkJLbjNw5ap/rCBlM3vhdpM
	e1ofiHtF43QeXYkCUqj8ZFQg2eO6Q4E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797236183;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xCuKfIV9u+iyp3KZ8YezsngouBJAH1uvllje6DDing0=;
	b=OVvDXkX8KT2szK3m/GXDlAkujLLakfWmpRUY094e6+ZovZUGspIiZ3r+gjtl+fTZ1/AsGE
	U08ZHc903OkaJomnSO2Q6XScYZb4Bgo7xzYSUKOS3JoiuD26UKB3PgMLqQrDB5SVmhcLlm
	PMvCncaUXF8jLV5wc21mZqWGq4pNoQ8=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=none;
	spf=pass (imf10.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
X-UUID: a01d2712f79611f19a56ed5b684f684d-20261214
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
X-CID-O-INFO: VERSION:1.3.19,REQID:ba8a5b31-c071-4fd1-8d67-c2635293b06f,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:ba8a5b31-c071-4fd1-8d67-c2635293b06f,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:99a2d88e4466a17f95ce178936d2c781,BulkI
	D:261214161615633E4XO8,BulkQuantity:0,SF:17|19|38|66|78|81|82|102|127|136|
	153|850|865|898,TC:nil,Content:0|15|50|99,EDM:-3|-100,IP:-2,URL:0,File:nil
	,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,
	DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: a01d2712f79611f19a56ed5b684f684d-20261214
X-User: lienze@kylinos.cn
Received: from localhost.localdomain [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1255311809; Mon, 14 Dec 2026 16:16:12 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH v2 2/2] selftests/damon: support 32-bit systems for access pattern age
Date: Mon, 14 Dec 2026 16:15:31 +0800
Message-Id: <20261214081531.501398-3-lienze@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261214081531.501398-1-lienze@kylinos.cn>
References: <20261214081531.501398-1-lienze@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: DDCAEC0017
X-Rspam-User:
X-Stat-Signature: fs465uz1gbc7ny5i35xtpyxmozozdboc
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797236181-260455
X-HE-Meta: U2FsdGVkX19wy0wtC/mohYK50dGDCcbBDBzsKMYxe0y0UZqnHFpAAxL//DzycL1qjqz9eVngbtlIdHW6mNWUQVupR+CDDEsX96aXxyr5X7plV1/ILmxDmScNbb2Pg4WDJ2OaSA33NfSEv+qK88uu3cxJFuwW9GMrNi5uCf488Rs2aNza4mVQ4tllK5iUYCSVQ1/neU1/DYqmE67HQJEd49YQiAnhhFHpcXAqkEeusFJ0EksnchwzXgnEv/IHVXOYI3YxXxqg8TLlQfaR+BlcFief60Le2flJLMPQIaV1dJFPZhj2wuYDniSuuwo8ih4x5ooc0ZRK2TlO8+F47GFoRBRtqA5KzDgN133qVCUnR4wvMMqlTj3oX/GmEfW9BXzD1BzHMK1w0q0Y01xadc6/NSryRFNFrh7tPv2zzCM7ESq2n/NfrVcpxZQVcyf1yVS2Nl9c+rdk6/nuOrUzfIe3KAZ168vHHzQrruUFsTtWHr+pOqIzkgLV1bsG7whk8x8qiv5LGgXoOfMRBkmr4otDWhiPJcHJ7GEm8rtpCe83C7upa/5jRQYKkSx2ArldcMNnk8r8p7uocBw3EJYCi8RGvpeDjwTEurRdcZ8kBG1Ufyz2wkZm8qowI+wrdFliWI7N6Dg26/sKPCxG3k5yfmEfhv/UYHh0plhdh+cYy5kIpX7EUJ+7w+7SFMJ0FEX6L1DZbNnaKnDhvtxe5hXp8qzAI2BVhLFFOJED8ohRTON5Vl73yhl6HLMfCWSdj+TGEkdwR5RjyxPCrdLCS7X7uIWwmBqXkxkfNTQ/Df9MteVVyJvp5iot2DJcCfOkv+ZWEx9wrEuZBwwyKDFugz4ImavDAQfV1AEYZQ9jb1RKtGdIWT+wMxD3ZeVeSK2HtprrFWtj56M1ZtjtOpxrucdRu9Wsqlzae9QvfJpKySweb6zF59P/2qhEmxvCgeJnQcnPEanu5oVpMSI9T/SRpn7klju
 dcvX5ePK
 XHt7xugZzrai1pUHvuCcOBdg16DgNUh4wyfBUVT5Z2Z5qLuXjR7dfdmuhY2zorIci42l8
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

Use _damon_sysfs.ulong_max for the age maximum, as done for the size
maximum.

Fixes: b5906f5f7359 ("selftests/damon: add a test for update_schemes_tried_regions sysfs command")
Fixes: 51f58c9da14b ("selftests/damon: add a test for DAMOS quota")
Fixes: ce7a2834659f ("selftests/damon: add a test for DAMOS apply intervals")
Signed-off-by: Enze Li <lienze@kylinos.cn>
---
 tools/testing/selftests/damon/damos_apply_interval.py       | 6 ++++--
 tools/testing/selftests/damon/damos_quota.py                | 3 ++-
 .../sysfs_update_schemes_tried_regions_wss_estimation.py    | 3 ++-
 3 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/damon/damos_apply_interval.py b/tools/testing/selftests/damon/damos_apply_interval.py
index 0ad110be0fb9..569f06dee4d1 100755
--- a/tools/testing/selftests/damon/damos_apply_interval.py
+++ b/tools/testing/selftests/damon/damos_apply_interval.py
@@ -23,14 +23,16 @@ def main():
                     _damon_sysfs.Damos(
                         access_pattern=_damon_sysfs.DamosAccessPattern(
                             # >= 25% access rate, >= 200ms age
-                            nr_accesses=[5, 20], age=[2, 2**64 - 1]),
+                            nr_accesses=[5, 20],
+                            age=[2, _damon_sysfs.ulong_max]),
                         # aggregation interval (100 ms) is used
                         apply_interval_us=0),
                     # use 10ms apply interval
                     _damon_sysfs.Damos(
                         access_pattern=_damon_sysfs.DamosAccessPattern(
                             # >= 25% access rate, >= 200ms age
-                            nr_accesses=[5, 20], age=[2, 2**64 - 1]),
+                            nr_accesses=[5, 20],
+                            age=[2, _damon_sysfs.ulong_max]),
                         # explicitly set 10 ms apply interval
                         apply_interval_us=10 * 1000)
                     ] # schemes
diff --git a/tools/testing/selftests/damon/damos_quota.py b/tools/testing/selftests/damon/damos_quota.py
index bdfd22f00079..482f1dba3e8d 100755
--- a/tools/testing/selftests/damon/damos_quota.py
+++ b/tools/testing/selftests/damon/damos_quota.py
@@ -24,7 +24,8 @@ def main():
                 schemes=[_damon_sysfs.Damos(
                     access_pattern=_damon_sysfs.DamosAccessPattern(
                         # >= 25% access rate, >= 200ms age
-                        nr_accesses=[5, 20], age=[2, 2**64 - 1]),
+                        nr_accesses=[5, 20],
+                        age=[2, _damon_sysfs.ulong_max]),
                     quota=_damon_sysfs.DamosQuota(
                         sz=sz_quota, reset_interval_ms=quota_reset_interval)
                     )] # schemes
diff --git a/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py b/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
index 36e7ae5f826d..84b4870c62ec 100755
--- a/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
+++ b/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
@@ -20,7 +20,8 @@ def pass_wss_estimation(sz_region):
                 schemes=[_damon_sysfs.Damos(
                     access_pattern=_damon_sysfs.DamosAccessPattern(
                         # >= 25% access rate, >= 200ms age
-                        nr_accesses=[5, 20], age=[2, 2**64 - 1]))] # schemes
+                        nr_accesses=[5, 20],
+                        age=[2, _damon_sysfs.ulong_max]))] # schemes
                 )] # contexts
             )]) # kdamonds
 
-- 
2.25.1


