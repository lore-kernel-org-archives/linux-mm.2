Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C7A9606A32C
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 02:19:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=GsGskiuV
Received: by kanga.kvack.org (Postfix)
	id 7B2A86B05B1; Fri,  4 Dec 2026 21:19:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 762706B05B4; Fri,  4 Dec 2026 21:19:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6A5016B05B1; Fri,  4 Dec 2026 21:19:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CC91A6B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 21:19:25 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 1474E40328
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 02:19:25 +0000 (UTC)
X-FDA: 85508322690.24.D8AB9FC
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.8])
	by imf29.hostedemail.com (Postfix) with ESMTP id 61E6E12000E
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 02:19:21 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=126.com header.s=s110527 header.b=GsGskiuV;
	spf=pass (imf29.hostedemail.com: domain of nzzhao@126.com designates 220.197.31.8 as permitted sender) smtp.mailfrom=nzzhao@126.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=xiaomi.com (policy=quarantine)
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796437163;
	b=j0biXLg9/2nDNGpPIQwpywx8eG/icuWwcNhpMtcaYgivbfglOBqY3x1/p+BvPNOBeC2a2o
	AWTtQr8R5lUjmR6D3aSWEtltcBa8nKqM3HBNMpXMmTfLSv38uJ3aOpvSh5FZzxpXSQb5MF
	B1NXIP4Ap37NQdCWtKq3uQGIsBYAOEs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796437163;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OYQYgQTVXyayMpB4gXl+ApxPP6Wtjt7kYHQKbN3U/Lw=;
	b=TwNlj6gzxMNnEo4Ctzx2fAnXN8rtNZkkatPOWhGJRg+SC5qzLN+OMhn5nIPdTWnUn8xRJ9
	8L1+yzyAj5L8vCo0Hv5MiR4Ffyuzcg1OAByM+zObckj3FYGopCcWPoz9xYoqn+wQax6kJB
	Dja2/qiYkgUqwdPvIjjgfH9snkwguOI=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=126.com header.s=s110527 header.b=GsGskiuV;
	spf=pass (imf29.hostedemail.com: domain of nzzhao@126.com designates 220.197.31.8 as permitted sender) smtp.mailfrom=nzzhao@126.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=xiaomi.com (policy=quarantine)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=OY
	QYgQTVXyayMpB4gXl+ApxPP6Wtjt7kYHQKbN3U/Lw=; b=GsGskiuVq+uKJ+7/Ey
	bAAfEjNvPt38q9/B8c8WpoFCKaFb7ReORzCjaJbwVooOSigmV5QyLPeTo3bEBaZH
	PDEetwUSdorJRc976gPbtl+djPprs2iAaqrCStcX2fHl0oRadxRwjxVuekvEPSF/
	RwoHlU1fCg+lPYKDN1Xt1WT/M=
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSkvCgBXVuhbdBNrmzPXDw--.49035S5;
	Sat, 05 Dec 2026 10:18:09 +0800 (CST)
From: Nanzhe Zhao <zhaonanzhe@xiaomi.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Nanzhe Zhao <zhaonanzhe@xiaomi.com>,
	linux-mm@kvack.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Minchan Kim <minchan@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Usama Arif <usama.arif@linux.dev>,
	Yosry Ahmed <yosry@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Chris Li <chrisl@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Ying Huang <ying.huang@intel.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kanchana P Sridhar <kanchana.p.sridhar@intel.com>,
	Wajdi K Feghali <wajdi.k.feghali@intel.com>,
	Bala Seshasayee <bala.seshasayee@linux.intel.com>,
	Nick Terrell <terrelln@fb.com>,
	Barry Song <baohua@kernel.org>,
	Tangquan Zheng <zhengtangquan@oppo.com>,
	Bo Zhang <zhangbo56@xiaomi.com>
Subject: [PATCH 3/4] zram: backend_zstd: use multi-page size for zstd parameter setup
Date: Sat,  5 Dec 2026 10:18:02 +0800
Message-ID: <20261205021803.3704464-4-zhaonanzhe@xiaomi.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205021803.3704464-1-zhaonanzhe@xiaomi.com>
References: <20261205021803.3704464-1-zhaonanzhe@xiaomi.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PSkvCgBXVuhbdBNrmzPXDw--.49035S5
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zry7XFy8Ww15WrW8Gw4fAFb_yoW8Ar4DpF
	4xZw1jk3WUKF10vrs5X3yIvr15Can2qFy7Wa40yw48Zry3JryruFnrKw1fZFyUK395XF47
	XFyUGF4Fk3y2krJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jTv38UUUUU=
X-CM-SenderInfo: xq22xtbr6rjloofrz/xtbBsQHUpGsTdGGwTwAA3S
X-Rspam-User:
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 61E6E12000E
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Pre-Result: action=add header;
	module=dmarc;
	Action set by DMARC
X-Stat-Signature: cmzhfqcb71fi9iqoqjtwm4bg5jtin5ct
X-Rspam: Yes
X-HE-Tag: 1796437161-264057
X-HE-Meta: U2FsdGVkX1+UVcMF0wSaLYlLFSUJjZVctRbBsaKI+AsqO2WnqFRFBe3WzZmrRUhVtl0kVJvmTHnanxzLPRi7lSyTqWJwW2CqIQOmV3s47e3W6sGsKvJKf2jfqnrTlQExr/aDOh3D1eWOiHRb++Ex5d5lv9SVR6aZBasHpe9OrJ8NrmT2tMwBlUYeGWw8TYms4dil4avsOWUT9tXAsPDjHEwLLQUB3yVxkeyuY9sIfQq+LNSuU5437POtdSA2uCPC0jJ//j9BkIb036CYL2djnI4O9aUTJ0KPgSWeboPMRCQ70beL0LQ+zjMd82f66LQAa463rGPMFiLeVfPDnnX028TTjqkrhKaabDI5jDf+YABQdE8lFkMoXrnWyeXtihreJEHm227Mds+DiikFDh2ZeLqsqjvxXFkalP5PjQ4io4pqJWhVDsOUQIFEoH3OQI+DF2NVQ8rw6q1rUoXDFyhgtVwdIzv/iiNfNgJPKMZOqCDhzalROculiy6wAECDG9eZb1K4wxv/+Ak/UYwoufIdpuOhWkmi1Cuv8toN9dz2pajksyN9WXdNhA2fV/OIbBGGrPCEz/J0Kp9f7bKCfeiEBchh8Mz1gGZ/nA0KkbjSl3vEZwGWPTa/PJ7ufRASpcrLEA8m17B8P7YdV01sE9RLsnwy/jp3qyHXQgMkpo0VWtkJVAnj2KZ0NH9lK+J5zf358+0ku+iaa6+Fk9wF7YDgNWoHkfDT+aXWMPGbmK7ABqcLRxABa/puGDpQh3lNxZdUsXXpLQFaE0VvVC3qWsEsQVy+VsO5nfMlQIRCOmmgvsVSPGmiTjYRjlnSEJ5feV7DNcYrCgXiLyIwxEwECSi35X4xhm4chnmmtKTcx+jD6nvhRHtp6lhB0J23XF0Hq5peU+A3FBuQpZ0Pow/fwkGJQIpCutSgQKRy56VaK0iE/qe8r8VxgCGfVZduhIlQTwZAbjzhVxjr7QzxtrNtW91
 Jz9xffBg
 QewjhUriu8V6bhSvZgpBr6ZulIUUBYtLlRdTVbUXB8BsxhKGULkXI6iXkGrzbQ2gWzTXunF9qigvSdsLPlN274Z/hhCl24eeIC76QjkEGhWwQvK4wOR7U3/ER+tEVFD5BpKlnbnQP4Y1DnjIZedLKTH/JWwjI70aF5On4nWLeGHa+KViAfI75dPIhPmTB1frPWoz6FsX56qbQTgx4NKv3NUSgV/VTLauqQfvfsjyIjj83lo7rKtut+tX99KbujuYePF3Iq6UXut/PfxC3yaOQPDUWBwUBfrlLFrDkXHey5cNNnttAXT+uEhN/ortxYIPl5mKkzw/eaQ8htmQ/S2wJDL4Pv9gyKgL7piOx/9/iVycADYC+QIZk1vZSClCYyExe1uar6PRcnWrmNqjd0pBVaDXcHAExUkEceIgVm5wvqOlq0iQIisra+7fO91xn6XDsot/ilDj61M06DfhpezJkiAeTw1SfZfHMOtwRiJFQc7Vt8xVSQ+rvN/w8nCOZJ2c73wIJuwphGoEhP/+YP9zFcmM3ObfOeA2+B5ynXFEVpevbKTWAA1PS2glFE4eF5y4oRrJs
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Barry Song <baohua@kernel.org>

zstd_setup_params() passes PAGE_SIZE to zstd_get_params() and
zstd_get_cparams() as the source size hint. When multi-page compression
is enabled, compressing 16 KiB blocks with 4 KiB-tuned parameters limits
zstd's match window to a single page and prevents it from finding
cross-page redundancy.

Pass ZCOMP_MULTI_PAGES_SIZE instead of PAGE_SIZE so that zstd configures
its parameters for the multi-page block size.

Signed-off-by: Barry Song <baohua@kernel.org>
Co-developed-by: Nanzhe Zhao <zhaonanzhe@xiaomi.com>
Signed-off-by: Nanzhe Zhao <zhaonanzhe@xiaomi.com>
---
 drivers/block/zram/backend_zstd.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/block/zram/backend_zstd.c b/drivers/block/zram/backend_zstd.c
index 824174815ddf..63f133fcb4b3 100644
--- a/drivers/block/zram/backend_zstd.c
+++ b/drivers/block/zram/backend_zstd.c
@@ -73,7 +73,7 @@ static int zstd_setup_params(struct zcomp_params *params)
 		return -ENOMEM;
 
 	params->drv_data = zp;
-	zp->cprm = zstd_get_params(params->level, PAGE_SIZE);
+	zp->cprm = zstd_get_params(params->level, ZCOMP_MULTI_PAGES_SIZE);
 
 	zp->custom_mem.customAlloc = zstd_custom_alloc;
 	zp->custom_mem.customFree = zstd_custom_free;
@@ -81,7 +81,7 @@ static int zstd_setup_params(struct zcomp_params *params)
 	if (!params->dict || !params->dict_sz)
 		return 0;
 
-	prm = zstd_get_cparams(params->level, PAGE_SIZE,
+	prm = zstd_get_cparams(params->level, ZCOMP_MULTI_PAGES_SIZE,
 			       params->dict_sz);
 	zp->cdict = zstd_create_cdict_byreference(params->dict,
 						  params->dict_sz,
-- 
2.43.0


