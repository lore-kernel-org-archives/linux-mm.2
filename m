Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B7ED3606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 15:00:03 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id D7F796B05B2; Sat,  5 Dec 2026 10:00:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D57126B05B3; Sat,  5 Dec 2026 10:00:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C6CE26B05B4; Sat,  5 Dec 2026 10:00:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A5DBF6B05B2
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 10:00:02 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 275EEA05FC
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 15:00:02 +0000 (UTC)
X-FDA: 85510239444.24.CC89466
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf11.hostedemail.com (Postfix) with ESMTP id 380754000B
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 14:59:55 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=none;
	spf=pass (imf11.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796482800;
	b=05YPMnnq7K2lif5nyKwXUlK4DXJw8RvRfASAQUSQ0JZtf74IL0eLRQIKaJnV+ZJpiwf0bc
	YdfOu4bIRwr2k+3pPCmHSC9K117g5MOJUFRC5el0bdOwdM+XJNIuwG8weQRcQFRaGye6K5
	J2+KszWsZH2ISgogmT+dRdDtPEkfTrc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796482800;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references; bh=OTZGTT6Xw0+d5OduF9j7qPKsD0zJY3VOXfda416kF5Q=;
	b=qED5KQsEtnG2xdOsDWHSW9olWZ+Pt3WJWZIXvON1VoJrl4bBsyBeAvuuzs1wvhB2kLdn0z
	eGiGsplhrr4j76s3j5/X2IyZLNO67JnLQ20cgNs8EFFtEXIRKfVzkti0HKhE7Hl7mssFsk
	RvDJj5Ryw+OIOQmCFtqI9sjLNrAhL0c=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=none;
	spf=pass (imf11.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
X-UUID: 809211fef0bc11f19a56ed5b684f684d-20261205
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM, HR_SJ_PHRASE
	HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT, HR_TO_NO_NAME
	SA_TRUSTED, SA_EXISTED, SN_TRUSTED, SN_EXISTED, SPF_NOPASS
	DKIM_NOPASS, DMARC_NOPASS, CIE_BAD, CIE_GOOD_SPF, GTI_FG_BS
	GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:10e43cd4-0697-4a24-a0ea-1464486bdd0a,IP:20,
	URL:0,TC:0,Content:0,EDM:-20,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTI
	ON:release,TS:0
X-CID-INFO: VERSION:1.3.19,REQID:10e43cd4-0697-4a24-a0ea-1464486bdd0a,IP:20,UR
	L:0,TC:0,Content:0,EDM:-20,RT:0,SF:0,FILE:0,BULK:0,RULE:EDM_GE969F26,ACTIO
	N:release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:bd364b5170c254314cfe3404c7e9ad3a,BulkI
	D:261205225945TW9UZHQF,BulkQuantity:0,SF:17|19|66|78|102|127|153|865|898,T
	C:nil,Content:0|15|50|99,EDM:1|-100,IP:-2,URL:0,File:nil,RT:nil,Bulk:nil,Q
	S:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,
	ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_AEC,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 809211fef0bc11f19a56ed5b684f684d-20261205
X-User: lienze@kylinos.cn
Received: from ubuntu [(111.193.136.161)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1326470681; Sat, 05 Dec 2026 22:59:42 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH] selftests/damon/access_memory: disable THP for deterministic access pattern
Date: Sat,  5 Dec 2026 22:59:17 +0800
Message-ID: <20261205145917.875356-1-lienze@kylinos.cn>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 380754000B
X-Rspam-User:
X-Stat-Signature: z7a54pzrtbdr7ke4xbiq3dtmpozu47sz
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796482795-136020
X-HE-Meta: U2FsdGVkX18ch5RqZDx/0SZd2lf9Z0pMi96f1vjHhMTZH2lCS5Fnl8tjeFkuLANmbFDHs0ExXpETjtQp7JPrar69fpRgEXwmXA3iIDC3WNIEytxYRZaTgBbF18uCrGcRQsNaReJCHbVjCLvh9Ux72IOLgJ1wtD3tt9M/97EGg2sA3yMYH8ZGwOarxUGsjnzNIEECEXg10t0njBAv8OAtDd4qZxTD3rNi0NJ8oAIBWxzJhBNVgCJq+6B865n5IdZK9waQRs2HbowbGmU2Av9VS6rEfYZPHzDsfIReUA83h6dakuZxY5RVtkeszMvKasCH1cwe1TfTxImRUirRsn6pKUb5ZBKO71/4wkJgNAm6mI0xJlWhyCvIqc5XtRTa8bI4Eo8QkqUuVXAARXx6nDcYw7tMZIGQ8KBxr63iBQ/zuUGQVTjz2UyJE6jSqr7CYJ1GXawqB+v10tg3dMjucKZcdTm0rLdOUCz5oEITPSi6MZOVyN9WNRHsb5v9uyDj33v3QcUSg/3Zu4ckcYvWXMqC8P9SHC6MAZ6O11WFHxz32jEYg0FLe0n32dw1tO0r2qBxMCOFL0oYdYmbNiGJXewd6iY0+4oZHuZJSpwR3Maf1JYdbKIJOL/mZD4vrzla5C4VODIlq6J3HlSeEf10LDGfYsUKouCYFcsreVlOLUwycEYnl+ZPfoT4cBuVfKc+EVxkL0wvHv9cNxYNhBbVoALCnDxUsc/SazFmuoNjLi4W5Ti1KoQkEoUXE6r9KJFVo1wIY83/QFjjiz8Rgr9x9duhIonSKPBGOb479w9GioA07m4T6aDWWmPfMf3xjXGK+uzfeP/ieYIla4goQ4zPYt0r9tHU54Kgl7BTZPNqj0D9/yyae4KNyFkMmaIrmIfzb8TXA8tRi7vnKtMiu5lw/4DELJEUT44GLqPCU33+tf8LKd5m28YiGRGnFzBb5KG3aUXyZkVr7Gr2Adh8U/fh4La
 iihRKRdI
 pFZWmfPjFksymRQJq4kmuRLTOEKfNiWSvqiNiIMDcZbAOybTcJKNG6cBkd963l9Gy1U2yiq1n50LtpNjjZgx8AWgY8afGYMbUYBur+79Si7x9FYM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The WSS estimation selftest always reports zero with a 100% error when
the system runs with THP='always'.  The reason is that DAMON clears the
page table Accessed bits but does not flush the TLB.  If the TLB still
covers the whole workload, the CPU never walks the page table again, so
DAMON sees no accesses at all.

Commit 891d206e27dc ("selftests/damon/wss_estimation: test for up to 160
MiB working set size") tried to fix this by making the workload bigger.
That only works with base pages, though.  With THP='always', khugepage
turns the workload into 2MB pages, so even a big working set fits in
just a few TLB entries.  TLB sizes also differ a lot between CPUs, so
there is no single working set size that works everywhere.

On a 4 vCPU / 8 GB x86_64 VM, the test fails with THP='always':

    50-th percentile error 1.000000 (expect 10485760, result 0)

Setting THP to 'never' makes it pass at 20MB:

    50-th percentile error 0.001758 (expect 20971520, result 20934656)
    75-th percentile error 0.002734 (expect 20971520, result 21028864)

So make the workload itself predictable: turn off THP for access_memory
with prctl(PR_SET_THP_DISABLE).  Then it only uses base pages and DAMON
can see the accesses no matter how the system is configured.  It is a
process-wide setting, so one call before the allocations is enough.

Signed-off-by: Enze Li <lienze@kylinos.cn>
---
 tools/testing/selftests/damon/access_memory.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/tools/testing/selftests/damon/access_memory.c b/tools/testing/selftests/damon/access_memory.c
index 567793b11107..9bdd6244b3ba 100644
--- a/tools/testing/selftests/damon/access_memory.c
+++ b/tools/testing/selftests/damon/access_memory.c
@@ -7,6 +7,7 @@
 #include <stdlib.h>
 #include <string.h>
 #include <time.h>
+#include <sys/prctl.h>
 
 enum access_mode {
 	ACCESS_MODE_ONCE,
@@ -37,6 +38,11 @@ int main(int argc, char *argv[])
 	if (argc > 4 && !strcmp(argv[4], "repeat"))
 		mode = ACCESS_MODE_REPEAT;
 
+	if (prctl(PR_SET_THP_DISABLE, 1, 0, 0, 0)) {
+		printf("prctl(PR_SET_THP_DISABLE) failed.\n");
+		return -1;
+	}
+
 	regions = malloc(sizeof(*regions) * nr_regions);
 	for (i = 0; i < nr_regions; i++)
 		regions[i] = malloc(sz_region);

base-commit: d0d65ff2e433e741c23715e8359c4a248d432179
-- 
2.53.0


