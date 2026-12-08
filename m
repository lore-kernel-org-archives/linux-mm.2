Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3F7B1606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 02:29:25 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id C6FD46B05B1; Mon,  7 Dec 2026 21:29:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C483D6B05B2; Mon,  7 Dec 2026 21:29:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B851F6B05B3; Mon,  7 Dec 2026 21:29:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 51A1C6B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:29:17 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 9A3CE120B59
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:29:14 +0000 (UTC)
X-FDA: 85519233828.30.6A34771
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf21.hostedemail.com (Postfix) with ESMTP id AA6D51C0004
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:29:10 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf21.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796696951;
	b=anTAYS3bcy2nMa770ZZMi97lyoP4H3q+wNrW+nQcv2Vb0Jmk1lfSr4asYYXS3NFC6aDfho
	mXY4zEVkkfKl5QIBP9+1ulTIRE2r8WO7mQlYZ1BWYSH4bRZnASp1VYcyeoWNkF1xouZ0Co
	f07pyUvtUTU4FSQfoGw9Ic+mq/7LCRY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796696951;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LtsLdzkd0AXzn3WasUfJ6fjlmh00XG9+V+0z+0zz854=;
	b=tQ7NXSHdac803ex6EBZ7UfH0rKs64OV6x4VfZ49cwyhZb1I6OoAUpsE+XkAZb6pw5ZeVEw
	kMirKXsK5TwKbZR0inGEEdowPw5Lfmz+1O0zE5URL0U9MkhONdPhB/tiQehiCmjE+rDA4T
	uE4+SE8Kbnuhddd1dP1YdlLQbMSKlPE=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf21.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn
X-UUID: 215c3a44f2af11f19a56ed5b684f684d-20261208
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
X-CID-O-INFO: VERSION:1.3.19,REQID:6e1f0373-171d-44e8-b875-894a3cb55038,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:6e1f0373-171d-44e8-b875-894a3cb55038,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:a90a76486b9c0658073abd176a21f279,BulkI
	D:261208102904IU1O9BU1,BulkQuantity:0,SF:17|19|66|78|81|82|102|127|153|850
	|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:nil,Bulk
	:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,
	BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 215c3a44f2af11f19a56ed5b684f684d-20261208
X-User: lienze@kylinos.cn
Received: from localhost.localdomain [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1174051961; Tue, 08 Dec 2026 10:29:01 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] selftests/damon/damos_apply_interval: handle early access_memory exit
Date: Tue,  8 Dec 2026 10:27:29 +0800
Message-Id: <20261208022729.135613-3-lienze@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261208022729.135613-1-lienze@kylinos.cn>
References: <20261208022729.135613-1-lienze@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ywwwnoscsfjjrg8g46e1io1wdsc8h7ka
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: AA6D51C0004
X-HE-Tag: 1796696950-951917
X-HE-Meta: U2FsdGVkX19/YHiXht4SjjvPbJm6repoIDoNgLJem5SmcdJq4DNYuOS/IDwz3bmEcM23Iq93hcZ0B/FHJQOrwW4JDSfh+LNqD30/2JZIfy/UJTuWxzvzUbyPXpYf5VJn3JPEA4q6QP8uuD3NGVepKJZ9MfNquhaFbuJxbeA3rRIC4eDngZM0NvItEkwAUkyAXlIbP5yzkuHVBeOyQrHuZq7IVcsAWA2mObcYAsf1aUwm6lLrZ6c4zSCE4seSu3xHCzNs5smmc2sVW1wJrbucv1+o21895IYI1J928l6tLFOuaVCO/38x9GVrstjyasVj/qLLTsxZEHF2Y1jWqEXByGiV8fvzPtlbnlzpRUnlJxvVUjFvA8A3GYoCo8eTniYM0vSM1CesRJI4vN8+C9PAkUjL9Cax2DJ0v2M5uPdYa/vV7aBF7xTicPcZBMTfLxRSoV8j1RJetLxgTmHJNxr07zV10PWi5lqPLU4SS6XfT8rVMeb18k/13aa7JcsT90XKFlZeJAGU4BZg2UfZL8cjngPmTzzrcl9MIn0K9eeaQBpg3OIciP5L/zJccCeNWXsEQv7YuA8zp6SrHA/r4SWHZanuMmyluijQuh3kVb6TF+BXWcm3GV4Jqykb9k1wNxL2css/hWOQ9VLA19rjxVDjzbBGcaHYQbn+qeg+V2gPypOAm3125O2xYXLshA3xtaeqK82t+mCix9VVBR5wh3gIDau583u5ehCbRN6WXrBVPshnci6+6wyjnTFfXeINQCQxnI70KQTHQJy7caFkoDjGqQkqVRWdm2lva3T/ih8LuFExeyR+HLE7s8auCvzzTmnpM8+X3yFN3z4ciIJyc1PRu/swcTKe3FtI/xmHMaUwQEE4ckq9cU6Su4LgKOL4o5gGcLThikNj7FDORvwRenmb3ChVxNHV48Ug6xxF0+cfHge6BTIn7kce+baF8oS1AT3pca9TDrtb9PI107nBkTg
 6bK0tIFb
 S+7rrTw3qs2feuu6zcBUxo+CRpzOz2mAM/eALTJND2LnhShwu6aP3v4fYYZ3LaC/X57oxZnF3VhaZqX3TnBH9mawTJYIAm+7FJ557UYDjKiMGZNfQSPuGcomaKCdy1LsV3g+K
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

Skip instead of fail when any scheme has no stats collected.  An early
exit of the target does not mean DAMON is broken.

Fixes: ce7a2834659f ("selftests/damon: add a test for DAMOS apply intervals")
Cc: stable@vger.kernel.org
Signed-off-by: Enze Li <lienze@kylinos.cn>
---
 tools/testing/selftests/damon/damos_apply_interval.py | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/tools/testing/selftests/damon/damos_apply_interval.py b/tools/testing/selftests/damon/damos_apply_interval.py
index 0ad110be0fb9..0c8b4b7f9b1e 100755
--- a/tools/testing/selftests/damon/damos_apply_interval.py
+++ b/tools/testing/selftests/damon/damos_apply_interval.py
@@ -49,6 +49,9 @@ def main():
             print('stats update failed: %s' % err)
             exit(1)
     schemes = kdamonds.kdamonds[0].contexts[0].schemes
+    if any(s.stats is None for s in schemes):
+        print('scheme stats are not collected; skipping')
+        exit(_damon_sysfs.ksft_skip)
     nr_tried_stats = [s.stats.nr_tried for s in schemes]
     if nr_tried_stats[0] == 0 or nr_tried_stats[1] == 0:
         print('scheme(s) are not tried')
-- 
2.25.1


