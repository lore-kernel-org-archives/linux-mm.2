Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C2776606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 08:37:18 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 887F56B00EF; Sat, 12 Dec 2026 03:37:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 85F466B05B4; Sat, 12 Dec 2026 03:37:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 74DDE6B05B5; Sat, 12 Dec 2026 03:37:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 504D96B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 03:37:17 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id BD5B6C0C1C
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 08:37:16 +0000 (UTC)
X-FDA: 85534676472.12.012D944
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf27.hostedemail.com (Postfix) with ESMTP id 94B8940006
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 08:37:13 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf27.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797064634;
	b=PKDBwkkurxt5qvGPQrt1i0QOZXlatyFxhsREveltDJLGUO4sHq/mKZeggFHfVhbE1U3hmk
	cOoGz8rF9udCR1DBs+u+aorQvvWizi9Zu6Glx+24p3vYvuVQFWREnApO1E10QMA1AmA3in
	9s9qrD3v0Hb+AadZfwWtGFA9NJ5zFY4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797064634;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references; bh=YGcxvcUMSDVQLcIbGymLf9claTmzn5DSWH/efRZSIMc=;
	b=t2cTI7xVkGUyMytdbLGZlPQ12IeJsmw2HkyM1AKyp3n8Cy6446olWAKItRMXGqJFP0AzmZ
	yS+W+LwbdKDQCtMjQ9uvNw3wp/znH0dnvGJSpImJ0yJ8nZsBpthTRW+xbkLrXl6V+9lr1H
	JTUqovtPU0nCAadsJIkA/clds/rgK2E=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf27.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn
X-UUID: 77cb4ca8f60611f19a56ed5b684f684d-20261212
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NO_NAME, SA_TRUSTED, SA_EXISTED, SN_TRUSTED, SN_EXISTED
	SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS, UD_TRUSTED, CIE_BAD
	CIE_GOOD_SPF, GTI_FG_BS, GTI_C_CI, GTI_FG_IT, GTI_RG_INFO
	GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:82f78920-db82-4ad5-a965-9ee9bf67ad49,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:82f78920-db82-4ad5-a965-9ee9bf67ad49,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:dad218ffc1515d02e8256ed6e4aef081,BulkI
	D:261212163150YNHZZJT4,BulkQuantity:0,SF:17|19|66|78|102|127|136|153|865|8
	98,TC:nil,Content:0|15|50|99,EDM:-3|-100,IP:-2,URL:99|1,File:nil,RT:nil,Bu
	lk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:
	0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 77cb4ca8f60611f19a56ed5b684f684d-20261212
X-User: lienze@kylinos.cn
Received: from ubuntu [(111.193.136.161)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 121985553; Sat, 12 Dec 2026 16:31:46 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH 0/2] selftests/damon: add support for 32-bit systems
Date: Sat, 12 Dec 2026 16:31:24 +0800
Message-ID: <20261212083126.596414-1-lienze@kylinos.cn>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: kis5bz7w4ktkzcjmtuc188hq9ttawzjd
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 94B8940006
X-Rspamd-Server: rspam07
X-HE-Tag: 1797064633-719774
X-HE-Meta: U2FsdGVkX1/wymHKcuCkVEgiyPPuoxs7PpYsKuuTe6wVtKIXuP3d+fQPUVqhsMMf6ZIRroZvfGHT/v8TkUEXAJBCfInkq6o2Z7BWkOB/egZ99kItAP2oERhWbgEf0ZH3vsAwlxoKG9I08DjkOeZMAPYTLWpd0ymPJZ6BUk//OiDPEQw59KbcJy9WusxBRB3nJ4kC//0bnVtv3WkkF0QEsTBFVZ9LZ5aN6DMjtH6EZMrpWs902NGLfZlinEaR2C1tjZeVqOVXEkvMMpG42YZMaBYlTcZRxEpeOQnSU3kHV5lSl6YnyZI8rldz7P4HU+e2nCxqAoghzD4/CuyxKJpHWopE8kEEIA5Q7xuha+cBwuqdZgyuQ/Gb9Q+03YFDj7q84XXPY32LeD+DwY+XUHHLotz36kPt1E8nh9ifyJ9GWhCUiuQselddQbTPjAIeXME34vDLuyu4iFtn+PdNY/dSSUXwZ1y/aL20RTTnIreL5xfmp4kUEmb3DqvS5pQOhiePkqdpNJj4ToRK+V0LRy/1V754CvG/dvw6hPIci0Fl3NTHILj/Ai7Vg5Th6D7LcfQ0bulwdjPCx3rfdr2tsOHSwG89H3tmj37g+OKVW710DuQ7dLWT7+8uJJo8QxCNWFQ+FH7eDQJjJINgUcpBxGI6whc5Ulr/ZrRRPyeP7BFcBtejb4+MTJARcMOglxfWMmQiV8TxmLed4tmnensTaZkzFIjP6HAW3OuFuwxGAkQSIpDhW3goX3OMGE2OfVOj6TG4AtSpWxP1cgi869yhH9dMwDs7SjyHD8l2y2ljXBlJwiKWHTa53L8t0eCTAfUB4yruLKK9YAOnLfe329EDh1CE+AHCrvIrVWkr4gGUzSXxYPfGnBCmxX9nFKqzDkvN2CkauxrGLCx9O4J/bCPE1T4yVIOYftvMRZPaoaXzUqsrv8c8Vhah726RUyR9xFORDb3zGpjpx+zy7UDduaihbx4
 NyPeLrol
 d5YTkn79hj5P4P/UDoIj0uN8OoyzkCFU2CrTazBWuxsIlMaEEnZoVVeMvBs9DI2qxXnYKN1NCklhLS46AQAtqzFqfHl/MI3S26KagmAL9zjORmd0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The 32-bit overflow fix series [1] needs to be validated on a 32-bit
system.  While reviewing that series and preparing the DAMON selftests
for that run, I found the tests fail to start at all on 32-bit systems:
the size and age maximums are written to sysfs as 2**64 - 1, which
kstrtoul() rejects with -ERANGE.  kdamonds fails to start and the tests
exit.

Make the selftests work on 32-bit systems.  Patch 1 derives the default
size maximum from the native pointer width in _damon_sysfs.py; patch 2
uses the same helper for the age maximum in three callers.

[1] https://lore.kernel.org/all/20261211030914.2026084-1-liujinlong176@163.com/

Enze Li (2):
  selftests/damon/_damon_sysfs: support 32-bit systems for size range
  selftests/damon: support 32-bit systems for access pattern age

 tools/testing/selftests/damon/_damon_sysfs.py               | 4 +++-
 tools/testing/selftests/damon/damos_apply_interval.py       | 6 ++++--
 tools/testing/selftests/damon/damos_quota.py                | 3 ++-
 .../sysfs_update_schemes_tried_regions_wss_estimation.py    | 3 ++-
 4 files changed, 11 insertions(+), 5 deletions(-)


base-commit: 4c0a6ba4032362f1949e83fdf882d2d288379080
-- 
2.53.0


