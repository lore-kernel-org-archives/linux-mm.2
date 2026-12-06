Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 13E2C606A33F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 09:53:04 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 1D7CD6B00EF; Sun,  6 Dec 2026 04:53:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 187F16B05B1; Sun,  6 Dec 2026 04:53:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0C4CA6B05B2; Sun,  6 Dec 2026 04:53:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E076F6B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 04:53:02 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 7B113A05B0
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 09:53:02 +0000 (UTC)
X-FDA: 85513094604.21.4603C7D
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf24.hostedemail.com (Postfix) with ESMTP id 2A9F4180008
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 09:52:58 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=none;
	spf=pass (imf24.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796550780;
	b=bjPWiXIkdMf+CgIv9SLM9Gnkbpcgq0A1P+w9n6CYBy68QAnqvsFmrXSTE7wCtfE3BTW4eQ
	MiVyTh1m/0g+UaCooDEbvjhu46uz7vxS+oKKvLeACP6OnCDcjlZHXVTnoGX/2xZWw0yHHs
	8BMsmZPFj+FLbd/UHi0eVM2JxCL4W94=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796550780;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references; bh=ArnpeZzlLCPpRyVoH38V9ORHw2ZSAsmKjomyKnmz3mQ=;
	b=nFAxybYMX0mUl00PZju+q3JfABSOqD8Jpct0EObXW9rpXxPwbawz1H0nc/lIiG8TbMp1zP
	myKbaohB+GH7YE8r0mj6p6wVv/65a55l0L+ECAA/4LYmqV9zbh0UiVK3qW+nmNmuOjjkww
	l89K9NqUVNH4S1wHjZ6LI3GOqndo9XA=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=none;
	spf=pass (imf24.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
X-UUID: cc2ef020f15a11f19a56ed5b684f684d-20261206
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NO_NAME, SA_TRUSTED, SA_EXISTED, SN_TRUSTED, SN_EXISTED
	SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS, CIE_BAD, CIE_GOOD_SPF
	GTI_FG_BS, GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:1fb47978-8325-49bc-a4c7-677d5cf8c12c,IP:20,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:20
X-CID-INFO: VERSION:1.3.19,REQID:1fb47978-8325-49bc-a4c7-677d5cf8c12c,IP:20,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:20
X-CID-META: VersionHash:7db8b62,CLOUDID:f369f2885a904b196c262bf623b275c1,BulkI
	D:261206175253ZMHD7S0T,BulkQuantity:0,SF:17|19|66|78|102|127|153|865|898,T
	C:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:nil,Bulk:nil,QS:ni
	l,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:
	0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FSD,TF_CID_SPAM_SNR,TF_CID_SPAM_FAS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: cc2ef020f15a11f19a56ed5b684f684d-20261206
X-User: lienze@kylinos.cn
Received: from ubuntu [(111.193.136.161)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 2079958114; Sun, 06 Dec 2026 17:52:50 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH 0/2] selftests/damon: handle early access_memory exit
Date: Sun,  6 Dec 2026 17:52:24 +0800
Message-ID: <20261206095226.310682-1-lienze@kylinos.cn>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 2A9F4180008
X-Stat-Signature: iq8g6yr5k8ffzbs613ehcenhryyzmmta
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796550778-235994
X-HE-Meta: U2FsdGVkX1+Ay1yj1a7GJYd+63oKYy+ZUjg1hj9gn9YxHYvOGfSmrdG/FHcN7y53JWUjSf41pTaNB7Sowtem3RKiF9LRAgom83bQ1WuqO1J2D9DNIQxI6ASIx0vvbA9TLppPsVzx5O6FpwLQ/4lRn8TQeYuDEiu/V2gKQtZ3acEZ8iHLbKPkthy4Yh9hZl6k0YfgDqpLpX0gKULFEzgCQwbX6HcLl1oIwzDwrz8ZXelg9PzMV8aKmkUng2CfZxDgtb3MZwgkvH39MunDA/wOo9Vij0/dgsDhed6BUZWbowTsHkmYGTmgH8l0w68BgdlWiB/qoZEF7qZr2KPgSlHQS2aeoH7iiOvDODMpCoj6hrHjnq3XLz9OZ8qjvRgSaLWcrR3VY1mq5WaD5jhW0BiHWCNXEarIv3YY3ElGYrGhcGHpmHNsbjMfs47whiE3OoMKrFLHxHuKagiO2BIgPOL5ktItqsl4HoUxJv+tXWzaO2u/dGZseKw384L4K6t/kN4zwbVPi06MZ6jrM1Ed+RSAAi2L4pMnW9Gsb7mJMXefGz2uxvXsqneB6v2xer+GTocCMXJFElmc49LxKR8AnrWLJZvX9x3b+u83KIGR4bPf7ZvJYTDSdK9LXMdU7CviYO9qgo5+QLchkdcQxlDv3GSwNMzH8TFXwU1yVbiCyBP732qnkcoJo29dXbus62gbQiZmvfpSX0iMIBJFuAVMeoG1TUYw3F6TVUaE52pMJsPUSa0oINehLCZFjzlNSac3AdUTyJ+gKrxIxR2bVCnrmG3Fqh/Z5pjF1e1gVGGwZL9Wok6TF5mTIo0xfVX9WETBLB1kuJ2A1tkttE9lKbBtoYFqFUhC/ETGSN1o6IB0Gz1YT1+M0MBQkVi49C8UpZErxy6NvfNMnt2IDJsxCb/1ZtfP8DWO1LXcJjP1ntK0vKsgKEMUL2AVeF/NUXuOeB/IRtSgA/Jpsus2M7HeTV5vz6q
 dWOKqrsD
 OEYVTRcKzTUC6UAEaAds1QotX6tC1LLUy19RynZzYB0DcJKhxcR/R+OqT5L04pSfTpZ9TIr7+KRAIjzs+3PAkuwaxvcmFvOj5p5CzuPQncv8Km44=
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

Make them fail with the child's return code instead.  Two patches, one
per test, since the checks differ: wss_estimation runs access_memory
with 'repeat', so proc.poll() is enough there; damos_apply_interval
expects the child to finish, so it checks whether the scheme stats
were filled instead.

Thanks,
Enze

Enze Li (2):
  selftests/damon/wss_estimation: handle early access_memory exit
  selftests/damon/damos_apply_interval: handle early access_memory exit

 tools/testing/selftests/damon/damos_apply_interval.py     | 7 +++++++
 .../sysfs_update_schemes_tried_regions_wss_estimation.py  | 8 ++++++++
 2 files changed, 15 insertions(+)


base-commit: 6855c02e7d65a8539dc3f8a24946c1ff9bd81361
-- 
2.53.0


