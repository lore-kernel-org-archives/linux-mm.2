Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 50775606A682
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 09:53:07 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 2C2346B05B1; Sun,  6 Dec 2026 04:53:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 272856B05B2; Sun,  6 Dec 2026 04:53:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1AFB06B05B3; Sun,  6 Dec 2026 04:53:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EDB2D6B05B1
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 04:53:05 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 67B981C4146
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 09:53:05 +0000 (UTC)
X-FDA: 85513094730.22.D366E9C
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf22.hostedemail.com (Postfix) with ESMTP id 4DD2CC0002
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 09:53:01 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf22.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796550783;
	b=m/KAIMdZ5Hvpo7tXsg6FHsr+XSJ3QQo1VHEPNQT2RD6MbrWXDLkdh38dv2/dakJldUNeJd
	xqtef6EhYhfphn5pnkVrkBgIfwTAXAip+uaf0aZSXzmBUTFwUQjUv7cHWalpzuUeAp4oT7
	uk4TJaUnzhQXTGoPPlv5FmLAjZMhbJU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796550783;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TtTNO84nl3J/IErs5Fyx/PmoWeGQEqjia1RhdHKv8e4=;
	b=UePGR8asKu3dCsplSztJS15ZjLzqzGBRmuTqZENoaRMs0X1mArwd/ZhEfhLmchK0rAQLwI
	Y/lhW0DNpcGxWta8Dh8pMLwsOWsN8+kd4OykIXL9gFsFV5ouEed+ug8xuAWop8Halik1uZ
	yvhVFmTygmDulOYDaR65iL55Wr97qrk=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf22.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn
X-UUID: cc6694c6f15a11f19a56ed5b684f684d-20261206
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NO_NAME, SA_TRUSTED, SA_EXISTED, SN_TRUSTED, SN_EXISTED
	SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS, CIE_BAD, CIE_GOOD_SPF
	GTI_FG_BS, GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:5a8e843c-a859-4544-b9fe-c4c066e2ea8e,IP:20,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:20
X-CID-INFO: VERSION:1.3.19,REQID:5a8e843c-a859-4544-b9fe-c4c066e2ea8e,IP:20,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:20
X-CID-META: VersionHash:7db8b62,CLOUDID:dd923258775de50d08954d418a916dca,BulkI
	D:261206175253KYEIW6YW,BulkQuantity:0,SF:17|19|66|78|81|82|102|127|153|865
	|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:nil,Bulk:nil
	,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:
	0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: cc6694c6f15a11f19a56ed5b684f684d-20261206
X-User: lienze@kylinos.cn
Received: from ubuntu [(111.193.136.161)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 989334255; Sun, 06 Dec 2026 17:52:50 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH 1/2] selftests/damon/wss_estimation: handle early access_memory exit
Date: Sun,  6 Dec 2026 17:52:25 +0800
Message-ID: <20261206095226.310682-2-lienze@kylinos.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206095226.310682-1-lienze@kylinos.cn>
References: <20261206095226.310682-1-lienze@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 4DD2CC0002
X-Stat-Signature: 31ffy1qqjg917zdopyn3ncfhb6wxtgr9
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796550781-254619
X-HE-Meta: U2FsdGVkX18OM3390bJXinPsElXNrl+6FHJjcblQwscXAu4KM4jJr8VLEwERMu974eg/53nUa6Ya5Y/VdrFzyLf1+JzE8qYqVCu5JyhPlWly/c0vvoz1jnSS/DR9ImQl+atyidHQKR04OPJeRS2iWjksVnkBgLjIspUxw3/PLMVTpSQt04iYO1YjaXYTRa+tE3qeIToJDsXAUD1jEebRrcDFZtJBeSbMCwb1IZ5NLj7ROgZ7RLFScGOUbR94z87Sv3uhz9sh+lVcd2BJUc2xtRWdApXbNWp0WrGXSWbHNh5kawavOu/P84R/EbtMLuikEojCs3OlpvYgwhQDZoJ3I4tEpp7xamW4+MPy76EZD1d7/UM8M+H8m4E/UFocWZVrsKWeUuJ9hiM6WK0FtArvVH4F0G7Hel3v0gSrcUXfSJq2wJzAQHz8BIlNi1kE+ZK5VbknPEnIq15BS/2TB9MAhQJQ4VeUmxZlFCUsO9K5fCy1xivI1XF0gX/+b5Sue8qZCJhBsz6IptjvGg1rYg90UyWLNSN0U5Pmj0LxQY9wne8KwjnEeBXgFD+LOWMX2h3KNBcGQCaKpAtMcOPsAG2xrNxs7vkohdqNfNv7xWPXq1y3cJP1AJrbNLq5GaxK+z2jLwk+JQ3wUIlnyVKKOa0jcRRUiGpJrJSE0BiYcn5i3ylO0qwOsL87OCdNudSTEk1KPpv2nhCEESUfD/pzz40F8VZXnGa5mw2CY6M2aOZM4R94iKzlH5Ckl09UlKjlqLfTQpKPt70lcNOVjg4X4hIkYmqPnJ8WQ6a661poeNpoG88KKby102RomHX68iyiNakKrBn7JpUW9HAvkDA0vEkOG4xZk6QzU7kVkvKiLrZ5js1NZ0xw+jbWohjWc72sTgOgEVbeUU2h7ncFd/DPJksjUKFM/HRE8gM4Rjx6kyDgrGwBN7MOd2G2uxA1wNfWbKefQve3pSG+m3nYLcCnYW1
 +ddWoXV5
 DrNpl0dyff8aMF1T5cShCrbuWam5bpH/14pEYQj5cWuhEy6auxmjxEUrN5brDREqGy3jMGDO0nleGcD0UHVc/YNe8npHxz2BIZsikaDhmYILJk2U=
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

Check proc.poll() after the loop and fail with the child's return code
instead.

Signed-off-by: Enze Li <lienze@kylinos.cn>
---
 .../sysfs_update_schemes_tried_regions_wss_estimation.py  | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py b/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
index 36e7ae5f826d..4d81d4245b0c 100755
--- a/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
+++ b/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
@@ -39,6 +39,14 @@ def pass_wss_estimation(sz_region):
 
         wss_collected.append(
                 kdamonds.kdamonds[0].contexts[0].schemes[0].tried_bytes)
+
+    if proc.poll() is not None:
+        print('access_memory terminated early: %d' % proc.returncode)
+        err = kdamonds.kdamonds[0].stop()
+        if err is not None:
+            print('kdamond stop failed: %s' % err)
+        exit(1)
+
     proc.terminate()
     err = kdamonds.stop()
     if err is not None:
-- 
2.53.0


