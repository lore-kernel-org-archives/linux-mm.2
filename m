Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6C553606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 06:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WeqkdYeF
Received: by kanga.kvack.org (Postfix)
	id 68F7D6B05B4; Wed,  9 Dec 2026 01:02:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6193C6B05BB; Wed,  9 Dec 2026 01:02:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 507696B05BC; Wed,  9 Dec 2026 01:02:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 23B1A6B05B4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:02:17 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 878F71202D8
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:02:16 +0000 (UTC)
X-FDA: 85523399472.12.879F695
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	by imf07.hostedemail.com (Postfix) with ESMTP id 0D3F34000E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:02:11 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=WeqkdYeF;
	spf=pass (imf07.hostedemail.com: domain of liujinlong176@163.com designates 117.135.210.2 as permitted sender) smtp.mailfrom=liujinlong176@163.com;
	dmarc=pass (policy=none) header.from=163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796796135;
	b=nJ85gZeYWrkQSY1JoILl9uAtsh5YW4KmtBuWQbEYhHRR3ueK+cE34S9zNX8O7pqQ8itBoC
	yx9B7sw/kzNN+1G4lLSHPDvSToETlyJNIfOR4Yd8DMnrOumBeKSdbEYMhxmxoiCKL4UeeN
	9suPrmi7lVUwdR6wjGwc7GeICiX7/A0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796796135;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=ATvLItTRHijvISlsk5eHS70vbo27Uewc4Gok8DhhdAc=;
	b=OtdHXVGit/PwEtOC0JF8biES4B7UT0Z6Tg9QQy89WYt3cq6sArX7iCaSe0v0DSMZ4OjjAC
	HXSH+VBQWHrKPLxzTjEmSYaYRmHS2V44RxEhlwGffyOIeEG4fUixiWzVYE45xUXo6w+aKI
	PIC0BZRFBr3dzmdIGCpD84zJCRTcj1s=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=WeqkdYeF;
	spf=pass (imf07.hostedemail.com: domain of liujinlong176@163.com designates 117.135.210.2 as permitted sender) smtp.mailfrom=liujinlong176@163.com;
	dmarc=pass (policy=none) header.from=163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=AT
	vLItTRHijvISlsk5eHS70vbo27Uewc4Gok8DhhdAc=; b=WeqkdYeFvryeBqk4rQ
	Qg/DOdm+2xkwUJAcRyoDOkmwbxQPsUxP/KGZEeUV/MLmi+9fE+/iVGARLi728NHI
	eKJNCXlKKo137JN4ObydhvW9jJVQIWrvYDF+97GXn58t3ayd8ksPPps1+RMlrc0U
	ffpSjEmIavVsDrRLuAFBoGDzc=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wDn77zT7hhrK8y+NQ--.18723S2;
	Wed, 09 Dec 2026 14:01:55 +0800 (CST)
From: liujinlong176@163.com
To: sj@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH] damon: fix typo and whitespace
Date: Wed,  9 Dec 2026 14:01:55 +0800
Message-Id: <20261209060155.291104-1-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDn77zT7hhrK8y+NQ--.18723S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tr4fXr1UJr1rWryfKw1kuFg_yoW8Wr43pF
	4kt343tFyYqr929a1kAF9rAw1UK342gFW5WF93K3sxAFn0qw1SqFy8Jr4YyF1Dury2qr43
	tr92yFy5Zay3AF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jbWrAUUUUU=
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC6BPQ42sY7tOniwAA3q
X-Stat-Signature: cqybqm8fsh5c3d7rsokt7f1sa7mfohtj
X-Rspam-User:
X-Rspamd-Queue-Id: 0D3F34000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796796131-207909
X-HE-Meta: U2FsdGVkX18oYioEMAeU1qGfpXbxrMjCMxMH+WMRK+mP+kGZMmCGcDpU9pLtGt0kxim0jo0Rqm+6AgUndOTXnBiAsuPcqDt30wDkQPJSIqEVvRcD/P/F0EwlZAo6crc8iQDTAmryV4dk0zSJjvsa9Nmw/gBKcC4DbdWQ81z5geA5e6AldEpaD9KoZI41az2sQLx5q6plFFIG1CWa4taNLCk/S4G0acQRXKlPQM8hyRARHkidX/wSZuxjSthODKlr/bElfU515BOpb9y1syPYdIGIYvHz4dueu+AWez7UWfPHHhX4k9XEvMIEaXlRehSFIfPJ/r1GFuSB1GKNRtur6ZJHStoZkje9IxFka3TlafJi6V9kNuC5gbD/FxtLUxteIGq20CaAjZMyax3lBESkTS9NOMbhaiLewFjCufQP9tzl44TrJEwpzY1iUT2g7SsqEZx/HQnkF/CbN+DhifPRYq5M5sQVMf320NS2vST8/Vd99+DBCEKUiHaMRbgFwgGotjfFssZ9O8Vlg4fse9neY0/o9TZQmNX36gHn57Qh9z9OL9Znj+0kykMU87SNR6OzNbkR+R5QAoBRUO0aGT9nVj6h7W8Hf3oQuUW5ULyP+z+2J5nYW6oz6UreX67u3Db5ncEhC72awq91Ato0ZHAFWKUMbgx8QZcb3JXqfS11ixqjeCcMw7NB/yBB8GyuBajpnIahVhpOBoE2RN9aLZZM3iwKVhjrhGoH3IlBwYLGuFWvBoKxMBoUJtPIwPIppaVqiQWLAKmJ1n0ypUcaSD0Tu6yd2uvj4fIMjnccXdwiKgKv6udb9Harra2ri4ZFJPjSN9RqORn1fxIFcbXCoGH6ZC/2nWyw6S9nizqgnqCMvX1tO2amW8gT7WGLssikgSk7GuF0V2PcftxqN/U7MnebXD8YyfLRaqNPHrU2lM3dJme7pu7fhCwwt2CV/7g4bB+ZREimf+18UbRv2giezKT
 /PyxxHQJ
 kipkuyQhQWUmBvUbIjxKwtzyeLryWPh+JZtIdm4V/HYmm5RaUrD5DRTjZZbrByPf0+6oIdvL8n0uN1MIW9hxzF3YgodXRuhu3jWG/qeUKMsWfoBem9D+bx3Liq781un8vy/pBdcljB5RzgioNXiVP466SaWc06eCLSo6Bfz9AeraPLwf/GiU+WAqPcjlsRsS6jg67A8U5rW2j7Kj43v/lmX6T4lz53CyxjgbiKj986gnO9RJbx2GPVbg6rroL3V1wjqZr1DQDYZOY3XR+QWmfcwNWf0w1nzYczQ1F8oqSqOjYbJ6ZkQhs5U2YVrr+76MSNZ0JVc2SJkpYYgrHm9EDUZ/zktV3S5R3+xVo2GC3VQcinmQDcOC0W7mZSsu+VKOlVZsK0GRhKfKZUx9wV7DyUVypRSQA29n/qNzsju09TvKBnvRUbIDSK/sXw3pzjdPBvWAsKgVPgkx/Wfk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: liujinlong <liujinlong@kylinos.cn>

Fix "Enable of disable" typo in DAMON_STAT module parameter description
and remove a double space in damon_probe_hits_mvsum().

Signed-off-by: liujinlong <liujinlong@kylinos.cn>
---
 mm/damon/core.c | 2 +-
 mm/damon/stat.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index a1ac9cd65c33..a6a356716914 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -354,7 +354,7 @@ unsigned char damon_probe_hits_mvsum(int probe_idx, struct damon_region *r,
 	unsigned long window_len, left_window, left_window_bp;
 
 	sample_interval = ctx->attrs.sample_interval ? : 1;
-	aggr_interval =  ctx->attrs.aggr_interval ? : 1;
+	aggr_interval = ctx->attrs.aggr_interval ? : 1;
 	window_len = aggr_interval / sample_interval;
 	if (time_after_eq(ctx->passed_sample_intervals,
 				ctx->next_aggregation_sis))
diff --git a/mm/damon/stat.c b/mm/damon/stat.c
index d90a43becadd..f6e6c4857ff8 100644
--- a/mm/damon/stat.c
+++ b/mm/damon/stat.c
@@ -30,7 +30,7 @@ static const struct kernel_param_ops enabled_param_ops = {
 static bool enabled __read_mostly = IS_ENABLED(
 	CONFIG_DAMON_STAT_ENABLED_DEFAULT);
 module_param_cb(enabled, &enabled_param_ops, NULL, 0600);
-MODULE_PARM_DESC(enabled, "Enable of disable DAMON_STAT");
+MODULE_PARM_DESC(enabled, "Enable or disable DAMON_STAT");
 
 static u64 estimated_memory_bandwidth __read_mostly;
 module_param(estimated_memory_bandwidth, ullong, 0400);
-- 
2.25.1


