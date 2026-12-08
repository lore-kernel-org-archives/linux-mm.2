Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2B41A606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 02:29:19 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 40BBA6B05B0; Mon,  7 Dec 2026 21:29:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3E2E36B05B1; Mon,  7 Dec 2026 21:29:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2F8DA6B05B2; Mon,  7 Dec 2026 21:29:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0DEB26B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:29:16 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 79ED51409CC
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:29:15 +0000 (UTC)
X-FDA: 85519233870.09.214F0B2
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf13.hostedemail.com (Postfix) with ESMTP id 9587720009
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:29:10 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=none;
	spf=pass (imf13.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796696953;
	b=gDqY17gogkWA5v5x8AJtiox+ChF2YORlhALXTc5bwI+52iV/qFLbzuB0s1L7j0bHgX4iow
	NCE0NLLcGdklEAL5d2VQC8lr4Gbix5dKgf55UNkw6ifNp8C9eAFR8RynNrdpokqg9Xggda
	4KXJjpl6y8B+7Wl/CksWcIK+EKokurE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796696953;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references; bh=JJX90IiB1FGYjSTP9bJvfBCQSCIhCEzqoC9DCKvqGnc=;
	b=utw9Fe2xqhOyn8UZiDvL4qI25n46rricxY80ru0gBbKk9yEsVnbqLTyZbt+ts5RX5Ii5Ia
	lE4v5uEbO3u71G9IpDEcxN3OYFSZ+bNNdEtJtxE8mS5UDqJoIlunuKq0dRq91BS2JMpQOT
	5PCWAoP2B4NU2K9ySh+3+o99DofvuNM=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=none;
	spf=pass (imf13.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
X-UUID: 21101362f2af11f19a56ed5b684f684d-20261208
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
X-CID-O-INFO: VERSION:1.3.19,REQID:58b49d23-30d7-4f62-9e58-9f95bdf30bf8,IP:10,
	URL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:5
X-CID-INFO: VERSION:1.3.19,REQID:58b49d23-30d7-4f62-9e58-9f95bdf30bf8,IP:10,UR
	L:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:5
X-CID-META: VersionHash:7db8b62,CLOUDID:d96a892eac95899219e59a05850d4e54,BulkI
	D:261208102904MTD9LRFB,BulkQuantity:0,SF:17|19|66|78|102|127|153|850|865|8
	98,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:99|1,File:nil,RT:nil,Bulk:ni
	l,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE
	:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_ULS,TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 21101362f2af11f19a56ed5b684f684d-20261208
X-User: lienze@kylinos.cn
Received: from localhost.localdomain [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 211708474; Tue, 08 Dec 2026 10:29:01 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH v2 0/2] selftests/damon: handle early access_memory exit
Date: Tue,  8 Dec 2026 10:27:27 +0800
Message-Id: <20261208022729.135613-1-lienze@kylinos.cn>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 9587720009
X-Rspamd-Server: rspam03
X-Stat-Signature: 5zg9qt6inmoy17daiw67hb356x7qy9dm
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796696950-314030
X-HE-Meta: U2FsdGVkX18rIleQz1mKREe5IdzrsU+TYUSoHTITfCVUQolODXZFdBjRpGi968YqWvHlADAD4rfyUfrPoDqm0mQzyhkQWtvlSan6NAyJzotFmbSRBQAk5aytcuLA8jazzINJJ87XHvUTkBBrA9R82kBuceiXuBLlHeuztysFLO7jfgYfnoH4sIMajuVs2lez1YaFMaES6LHiwC7hKjlrfxmRi8/vL5hxz8jc59tkc+i4izBpgvMHy01nhacn22BfeaFDyMn5r8jqDjFHq/MsyKeStgyNvecU42n059506qiLuIuxcwiuVKZkKjmGMKTUYFchqkeAcaBzxWxIKaLujlmlOkgqEcvMdOhlZ0WWdJ8FcjOKkuYuzg1aJ/t9VAWTeJ1wIe/t1buYcBnyyxRmq/AuMPLUNwVRIUDZpadbm7vLc6tHy1Db+TKDjbfOlEUiuhM3Tk4S2/xcbwtpkHKOzmcWZ7zzA4TnOljP+266TBVl2WuWRDNxmiGeLui3niOCJR90SWvDVJ9Yyg08gEnICa6LzEX5Zh6kIDKbVAzrQUd4Dfx9OhzKrjkAQkENNOugU5BQYbSUqSl2d7qHkscxDFY+kX8jLb7DsZHEwsk/Qxe1ulpc81iQD7Rlxb3MqGI5oH5HxIw8Jg+7Mt9Wlox0VKQI7eB9OOvT0AsCD3Za2Z2IggugDH/KPM7oYGLb+w4DFh0ZqwPy9L35bpl/Ethb7yVD+V2FQwJwFqilYISJmlVoIBIKfoA18rJA0xi/NbrFOsBcw/khu9WA0GCeythOZR8vBQdleNkXI71iuu4dBB3ZNKQM0zTQDqMfbxPoFV02fkgo0p3O4ZBzJKHm1/DuQJu0gMWfjcmeAoNFJasapVXG2Q20n5icwv3CChKRXq+56rXYp3fyyoqcJDbtxu+SK/uFN89RCDbMOn+z645UBJb/4YuLzR4bAQ8oUsWV+ottti46XZN4uOoA4xkps14
 ++jp6MDy
 24oKG9orYV3Kd8S1rMNHLzvMfIPFnMQeSGxB3fiNlrcVGU6+Fh8vs0DvwaDkvTSt0lnt8WD8nupS4m9mwgA6YTtpSxFXHiN9oi4VgA9Z8sfh9NRy3R0M3sPIoh0EsLQLppgOr
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Both tests start access_memory and read DAMON data while it runs.  If
the child exits early, they end up reading data that was never filled
in and die with a Python exception.

The v1 made them fail with the child's return code.  However, SJ
pointed out that an early exit of the target does not mean DAMON is
broken, so skip instead.

Two patches, one per test, since the checks differ: wss_estimation runs
access_memory with 'repeat', so counting the collected snapshots is enough
there; damos_apply_interval expects the child to finish, so it checks
whether the scheme stats were filled instead.

Thanks,
Enze

Changes in v2 [1]:
- wss_estimation: count the collected snapshots rather than checking
  proc.poll(), so that a target which exited after enough snapshots
  were collected is not skipped.
- damos_apply_interval: check the stats fields of both schemes, and
  reword the message.
- Use kdamonds.stop() and the kselftest skip exit code.
- Cc: stable@vger.kernel.org

[1] https://lore.kernel.org/all/20261206095226.310682-1-lienze@kylinos.cn/

Enze Li (2):
  selftests/damon/wss_estimation: handle early access_memory exit
  selftests/damon/damos_apply_interval: handle early access_memory exit

 tools/testing/selftests/damon/damos_apply_interval.py     | 3 +++
 .../sysfs_update_schemes_tried_regions_wss_estimation.py  | 8 ++++++++
 2 files changed, 11 insertions(+)


base-commit: c3d678a97d8033920cf1ce048dc5aea22c9c81ea
-- 
2.25.1


