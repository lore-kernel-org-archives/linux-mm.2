Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF53F606A330
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:13:21 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id B400A6B0615; Wed,  9 Dec 2026 21:13:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AF3E16B0616; Wed,  9 Dec 2026 21:13:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9B9646B0617; Wed,  9 Dec 2026 21:13:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7691A6B0615
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:13:18 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 02F1F1405D0
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:13:17 +0000 (UTC)
X-FDA: 85526451276.16.75E9D49
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf03.hostedemail.com (Postfix) with ESMTP id 0D8202000C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:13:12 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=none;
	spf=pass (imf03.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796868795;
	b=TRE2jwJiU1FbulFYYecN9z1xrMRLg2djncekOiWaqA3lOHOBSx4QmQvUdV2w8eqCXCI97R
	enfv/VwMJnqUb8m8EbZ+ZBXtamQpXcJFFH+J5Xc9fPTJIqIqdkeEku5mpLkbd1VRnuEWZb
	odj32E2c9hGE+sFA+A9OYf6sKXJhzoI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796868795;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references; bh=bCqnSvLfp0I/XcPAESDmv5blV+tG1dcs9ujtG2Jnyfs=;
	b=XUerDmQdCHZhEtE/GknRLejrrhV3FUQmxL3/Anf+m9ovmQHqCUWffd7L2jIjwe1hrMEFxx
	x7rPNuSrJsBZm3Xh6F27e0ZKKUij7j2kcroCwQpY0K9b87/Cju9S3ZFeyN3EDF7GFosTtc
	7ix5FiGPd5BV4E5pSyWTUQV2mGbhfug=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=none;
	spf=pass (imf03.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
X-UUID: 3b2685c4f43f11f19a56ed5b684f684d-20261210
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NO_NAME, IP_TRUSTED, SRC_TRUSTED, SA_TRUSTED, SA_EXISTED
	SN_TRUSTED, SN_EXISTED, SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS
	UD_TRUSTED, CIE_BAD, CIE_GOOD_SPF, GTI_FG_BS, GTI_FG_IT
	GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:d4cceb7b-9eb2-4561-9ee0-9ba1fcefd10f,IP:10,
	URL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTI
	ON:release,TS:-15
X-CID-INFO: VERSION:1.3.19,REQID:d4cceb7b-9eb2-4561-9ee0-9ba1fcefd10f,IP:10,UR
	L:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-15
X-CID-META: VersionHash:7db8b62,CLOUDID:09ec986e376244e36b08b0db2e342033,BulkI
	D:261210101306D5PNP1DL,BulkQuantity:0,SF:17|19|66|78|102|127|153|850|865|8
	98,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:99|1,File:nil,RT:nil,Bulk:ni
	l,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE
	:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FSD,TF_CID_SPAM_ULS,TF_CID_SPAM_SNR,TF_CID_SPAM_FAS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 3b2685c4f43f11f19a56ed5b684f684d-20261210
X-User: lienze@kylinos.cn
Received: from localhost.localdomain [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1126355805; Thu, 10 Dec 2026 10:13:03 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH v3 0/2] selftests/damon: handle early access_memory exit
Date: Thu, 10 Dec 2026 10:12:04 +0800
Message-Id: <20261210021206.112209-1-lienze@kylinos.cn>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 0D8202000C
X-Stat-Signature: yu56rxeidxbcgyqxihkyspo7mk1owshi
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796868792-210826
X-HE-Meta: U2FsdGVkX19YMv26eHCkO0ji08nYCgkBD2arQq2uu2OjQC1grlH6u95lhvgeWG+S3Iz99eNnDeL68/5btCyaBwnAbbcJGpPSCNm1PtyWPJqBgCpWGDf9y8aql0tBof9t7//FR+kfTBAG3Jg/ISDNnXcFwc+uidn9d04wWaAy7QIe5oLKPtISPadTMXr2TGkkhlczCjFLNudfgz1jxKt28sVaUJ5zh2jHfgVC5D3luAF2iKhF+Gb+E5WRhkHVeoU35rY00Sb8Ju0RmAyU59yBMEOULSpmId4JtyZIdFGwmb7d7EAsMDawBOagpHQE2KOY/9MigYoWICaQR7/0ROIu3gWejoqSkvcjCMnCSVjB14QcEKl+a7YmolrPtUGD3AHHLpq2/r2WDgNLLwev+NQHduWWXlXvcVv3r0bptFtNtSoTViIctNU+iy8o9ZW9fTdZRel25MktFhzJqZMoDaHEAIVzFSk1EIPEt0gT7EDlqYCor0cyUZAErbfibm7Z7jWlAivYSm+mQWDRiJZE5fgO1RDwXtQk+f8bGoXi4+GO/Bn6Cs0SNvC3C1AxYOtbnIt0uC3wh9QUvqs/5JPJBDJhZW3xhHYhTVCJxGFPL0/E5vEIJYDkaEj2E1iWuh0TRsQVHLbOgFPhqoGw8FsRzvs07Hg3e8DgeQB8iT0QbSg0vJGFHTqn7qTmj5CfMjUsjnKqmdDqOGtFSw8szs+1eBGSXuuAU/TOHpzzm0ntx79TlZPwq8uEbVPN3BgH5J3dFGjjfqlnbkV6dBYwEsgHvEHT0AjvEXypWd9/LmN5XT/yEPZP3co6PE7n1pT9nQOsxEEBGuVT7xl5G0yKTcM02zMQrL4DcpD8q4Orgh8NeqxHtn4d/WqBu+Upa1rzM/+MQRcfCy0SeX8N9cs56iRCWK6rfBRq7CtXeIroBwxZr42ZG1hZD8nqvuyp8aXafFOt17VbLBPDPU9Q+3oEZwncamX
 0yn+wzuS
 JDOtNo51K87vOe+rbVEuiraX889WdfyCX/bYVwhFOBqm/gPEQqXwdMh++8krQXQPOaXLtzLxJADsJQjKzKntaUuxneC1u906evkKpcO52L/KL5cYxumbO9Bb5PB1U9CynIvNg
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

Changes in v3 [1]:
- wss_estimation: move the len(wss_collected) < 40 check below
  proc.terminate() and the existing kdamonds.stop() check, so that a
  stop failure is still reported as a failure and the cleanup is not
  duplicated.
- wss_estimation: keep Fixes: b5906f5f7359 as-is, since the out of index
  access crash can happen before 57525e596bdb.
- damos_apply_interval: replace any() with a plain for loop, as SJ
  suggested.

Changes in v2 [2]:
- wss_estimation: count the collected snapshots rather than checking
  proc.poll(), so that a target which exited after enough snapshots
  were collected is not skipped.
- damos_apply_interval: check the stats fields of both schemes, and
  reword the message.
- Use kdamonds.stop() and the kselftest skip exit code.
- Cc: stable@vger.kernel.org

[1] https://lore.kernel.org/all/20261208022729.135613-1-lienze@kylinos.cn/
[2] https://lore.kernel.org/all/20261206095226.310682-1-lienze@kylinos.cn/

Enze Li (2):
  selftests/damon/wss_estimation: handle early access_memory exit
  selftests/damon/damos_apply_interval: handle early access_memory exit

 tools/testing/selftests/damon/damos_apply_interval.py         | 4 ++++
 .../sysfs_update_schemes_tried_regions_wss_estimation.py      | 3 +++
 2 files changed, 7 insertions(+)


base-commit: 74c1390e0574681adae307a67dbdb867a5ebda47
-- 
2.25.1


