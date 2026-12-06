Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 15B31606A681
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 09:53:13 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 7CA786B05B2; Sun,  6 Dec 2026 04:53:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 77B726B05B3; Sun,  6 Dec 2026 04:53:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6B72F6B05B4; Sun,  6 Dec 2026 04:53:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 46B816B05B2
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 04:53:06 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 487B714069F
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 09:53:04 +0000 (UTC)
X-FDA: 85513094688.22.22429E4
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf27.hostedemail.com (Postfix) with ESMTP id 2947440005
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 09:52:59 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=none;
	spf=pass (imf27.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796550782;
	b=5lDrcOQ8S9c6lp373HChYX7yJq+nzc5CCVeDkc2DcKfJX4BGloK0+lVv9pt8Q221acC3zR
	JBA3Asww9Gd0d5KQWRnBgzyrNdxI/cNft5adDJ5ziGT6/YQptmOtRQkNEzwuKjW7FqYIX5
	Do6X8jeP4D60nYTHnUi1so0WBT4rx8Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796550782;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=O2O65rRQHFsyTpervtZ8r1ueEOp9grnWCY+br+bWx9s=;
	b=miOCZMC6PDjVNpjCfNB+eERO2+TfKs0Yhs5skpw8sQQDdHzMntrJeHZftRy/D0Ms4IOGZ9
	r3g4uGg4APowtE2yH0h0LcaluED/O2cwigmeHsEYaF3ATpdt8ldQ7tUIt6GS4cLxa9aFtr
	b9vhu/U/1i2AxDUlkU2aPYu+1Rj0Jeo=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=none;
	spf=pass (imf27.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
X-UUID: cca1f552f15a11f19a56ed5b684f684d-20261206
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NO_NAME, SA_TRUSTED, SA_EXISTED, SN_TRUSTED, SN_EXISTED
	SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS, CIE_BAD, CIE_GOOD_SPF
	GTI_FG_BS, GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:1e3ea441-0c41-49dc-871e-7fc997dc01b1,IP:20,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:20
X-CID-INFO: VERSION:1.3.19,REQID:1e3ea441-0c41-49dc-871e-7fc997dc01b1,IP:20,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:20
X-CID-META: VersionHash:7db8b62,CLOUDID:be69af882d00a17b317aca615d1e06c9,BulkI
	D:2612061752531DLBFIAL,BulkQuantity:0,SF:17|19|66|78|81|82|102|127|153|865
	|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:nil,Bulk:nil
	,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:
	0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: cca1f552f15a11f19a56ed5b684f684d-20261206
X-User: lienze@kylinos.cn
Received: from ubuntu [(111.193.136.161)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 542300145; Sun, 06 Dec 2026 17:52:50 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH 2/2] selftests/damon/damos_apply_interval: handle early access_memory exit
Date: Sun,  6 Dec 2026 17:52:26 +0800
Message-ID: <20261206095226.310682-3-lienze@kylinos.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206095226.310682-1-lienze@kylinos.cn>
References: <20261206095226.310682-1-lienze@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: hqrmf1zd7w8btm3o4t5s7d4ckk4ob96i
X-Rspam-User:
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2947440005
X-Rspamd-Server: rspam01
X-HE-Tag: 1796550779-847179
X-HE-Meta: U2FsdGVkX1+cK+O5UBYrl2mIbiJGqmvnMeANDyMSYKLEwzKsqKpiXmoijK6kwAcE6nvUmnwZu368Ll377SLyjj+w0w7cAYUQGHhJxrexfsVnJYs86jWjT8C2mjNyKvgqapOI8TpGdGYroav6G7TsX79jgI5aDdfrVSo1URGIPaOLnTLXnnCOgtif8tTl++eCylEXnknhTvq93peGwg29vP30wKCGtZ0VLhTrAC+z8ljt5TCTImWV2abCByAnFOhqY+5RzCfnBGskuXVNE3WU7dg+cCaBdXgjKXAB+fGmbTkIuRgo4eqT5oAuW1kufk5XRxoqxLcdIQe43O1mQhJff+5krLPcFkBJgSr5I/9dWnkDe6uXVlvgAAFfdtSqVg2ky1CZZAbm80iAKOtOhAuDT1/Go/m/dtBkOXAETqylysvGTYzEP6bFQ+902gczxKIyYBy+MS8/JqV28AQwjVHpsOQ951yp+vmFlAyI6v9PKw7mTneXDhQFxsZkZlrMke9xpX1rnOIKhFFpqtdlShlDlg/w+4mZWNR6OpaL4K9sOjcsnVDyXZUMM/hmtckoLrSWtZV5PgrCxNrwzEkQqpR3kKq2SMalI18/R6+MWHmmOhH+NQ+03PkpnNlttF4SgVo0np71jRUgwQUlUQiuZudcCG6lRShp2/xla08IiF+TR6phipSc9nvHikvZrSjOT6HiWWsEWZ4LgewIkjB6ot6LyFpuZampvRFtZPMp5pwec/Do0dSTtJtTvzcpK8tG/ClYNKQCneyWczj0acdcl9zPlG6goBwp8GVqi55ztHuq9X6Hjl8VyBJ0ipjlFbeoAXfoll2KgpfR6qoke0yQAXeqRPAP10mbuwgQk/AQePujNPXTHz6Fdzzefuq1+MSZ31RJKJSzfJoh2uCxSoB4I8DFOB8hO/vfIYcJRg2BmwczcE8W9s+mn1vuqthYfZymwAOyn8Ycgi8zx1uShlODgSx
 3xoXWDxT
 Q+BPbc7wsY34TFIihp/6Vnov/I9oxat5otKjdT0eok+B/BMAvnJiCJvkQGJMRxv3vKRnKBOp57q3E0QtuQEyr8w3R6xxepSN4cHsd9Ai2j5PNlQk=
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

Check for that and fail with the child's return code instead.

Signed-off-by: Enze Li <lienze@kylinos.cn>
---
 tools/testing/selftests/damon/damos_apply_interval.py | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/tools/testing/selftests/damon/damos_apply_interval.py b/tools/testing/selftests/damon/damos_apply_interval.py
index 0ad110be0fb9..127253f29c9f 100755
--- a/tools/testing/selftests/damon/damos_apply_interval.py
+++ b/tools/testing/selftests/damon/damos_apply_interval.py
@@ -49,6 +49,12 @@ def main():
             print('stats update failed: %s' % err)
             exit(1)
     schemes = kdamonds.kdamonds[0].contexts[0].schemes
+    if schemes[0].stats is None:
+        print('access_memory terminated early: %d' % proc.returncode)
+        err = kdamonds.kdamonds[0].stop()
+        if err is not None:
+            print('kdamond stop failed: %s' % err)
+        exit(1)
     nr_tried_stats = [s.stats.nr_tried for s in schemes]
     if nr_tried_stats[0] == 0 or nr_tried_stats[1] == 0:
         print('scheme(s) are not tried')
-- 
2.53.0


