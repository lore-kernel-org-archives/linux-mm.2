Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0071A606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 16:07:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nHoPkmlL
Received: by kanga.kvack.org (Postfix)
	id B1A596B05B2; Thu, 31 Dec 2026 11:07:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AF1546B05B3; Thu, 31 Dec 2026 11:07:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9DFE56B05B4; Thu, 31 Dec 2026 11:07:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 729EB6B05B2
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 11:07:24 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 54783C02F8
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 16:07:23 +0000 (UTC)
X-FDA: 85604757966.08.77ECE92
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	by imf12.hostedemail.com (Postfix) with ESMTP id 9681940008
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 16:07:21 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nHoPkmlL;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of xavier.qyxia@gmail.com designates 209.85.215.172 as permitted sender) smtp.mailfrom=xavier.qyxia@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798733241;
	b=Se2AGV3o154Hz9HODaaCuszghgjN1nNdmbI2+BcTBpm1BDyqd/olVUY3dtO0e5yLKrtdWz
	Vn1u5ymW4cecbptwWCGfGMpucK4QmsRKF+vgvucCnvdJrcJF6NFl9fv2jPfSVUl8h+TYzb
	W5oya9scYPB2+EjuUhy0oc+f7sHvLW4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798733241;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=lnrIZIwhihNSmr1KAkBv1orb9uvGNju3DMcnFqvUWt8=;
	b=SisiSWkWuwt0VEz4Gvk/8SCKuT2cU9Q2XCfK3BYo9G+/AZVE804XDsXPXg9OAcSAWXP6BR
	J3znAEAR5zklLtK8yoNLUTyQKt6Cu7zQqd43/IFAj85IMxUb8ZFQEGFVm6qeB8H3YiRU4/
	5o30BuoIo5OofIhbDXn+GocQczGvLwY=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nHoPkmlL;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of xavier.qyxia@gmail.com designates 209.85.215.172 as permitted sender) smtp.mailfrom=xavier.qyxia@gmail.com
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce41378f809so6296618a12.1
        for <linux-mm@kvack.org>; Thu, 31 Dec 2026 08:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798733240; x=1799338040; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lnrIZIwhihNSmr1KAkBv1orb9uvGNju3DMcnFqvUWt8=;
        b=nHoPkmlLdZ0S8Wx+UOx0lFjFa/1E+1X3ipGfKSaQBnT5E7PgjXqxefN2DlLaF1T9cx
         QhUx+Ux85+9uaONFm3Db7j1g4KHhlKOVyZKBRJK1WS/pEXqqwoOnG6VGdxFR2IeN6XtI
         j3kTTiZ8oZgM6TEBT2zMeMihP0TJIUPgiGTQ47UowRwDa7MuZa3z/mmeM9r9k9xffZFc
         Vq906BTziZkh66oMpljTmcM3rIyf0KrpBxp6L1Q/+jBrJIAf8e4LxPiWoQxLQX4q4mdU
         3vzmJi/qJkB8WKWkibdfc0OftOMbv5t38si0f04hWKxtqdebBUkEyW7WYmAkZeWIgyAL
         0kjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733240; x=1799338040;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lnrIZIwhihNSmr1KAkBv1orb9uvGNju3DMcnFqvUWt8=;
        b=yyH0qF+5ChFKWoBbmVl7ts9/aB//Uis0euOGWExWYaEJVh3mMP0UWnkuAeKviyorRf
         7J1CrUmg+pOkYdDbivU7bW8vzG8lCEdlqHCMVSsdsx8LzwCJp7VI+PYdaMxe+XEOfBgH
         wmooZa8K/4ll/8LIH4Ps6TtYpX0BkqKX7ZNjc2k2BBzRngFD2DZk5gwperj4PAP9JF+Z
         jgH30amTXcY5IFNIH/EVHqy7KVP5ou/ZHBhwhWMP69pCBUNe6nOjJCHT0RWwOAjkE+Cm
         YVXnUyfvvxb4f+3MQZ+KKGV2TU9jG7c867YtiowQ7+nx7qyUUPV2S6cUcLAoDEP1LZqH
         nVsQ==
X-Gm-Message-State: AB4q+uFSi5wZVNzh2Bj6Hju3QupZ/9o+TtiNPOotYpJiaFL4J//GO0es
	Sx/hGjAUYwmkCHSCAT2Ckm23ZsPcy5pKbMIOaLb0JxaNzAC1LxA6YtOO
X-Gm-Gg: AZFdTZfKZl/tNnOJq3plPw+Wopfa1ZLpQf+uc0pfVbNH4p6PnJl/ZpNNQh1uaFlh7Ve
	5vm8uG463LbRrMTMheuw3sp7mdz2l+JBy4qadxO9jORbSchc60GCFDQ1PXCzv6b3ktnOkTnSQcD
	E44KAxCoqK5F3K80/TgYHyQTEk8XlQbnpDIy3B7ed8yMCqG4CB3I0qDATMl2zjRugMkHQmZbpfl
	DJrtbo1C4w+l3UJkL146xHDLtAzTF1YZdZ2xNhtSIqkseKgUMsaFsUHn//W0CA2BWYAVv6AF/ow
	qiuvaCTdyPEYqiIIJQN3RuMdqAT6LfIfMBWgOoEBlphL/4bU5kzWJ1+IhMZzVzzP++rMFyZhcfN
	Cpd40nS6vRxAmsTyyv6ioVltv4VSFf5j+y1gvqzG2nHRKl0PTBg2/aksLx4D0hXSkYpaP57VpQ1
	z3uzFG2PDe6rf9jlMvkw0vNtny+D4yHh3236DDINQcsRaZdT/5HWrweUqkEJuCPYbqXg4ICKxJn
	R5vOL3CW8iOfe5vbIMsOmdCwW7f3cDW7TZ7hk0KV5Dz33J78J5oXb8XpjhKVDdbu5uXNeI2EnJP
	drLQLxtlykc3gs7kHhRIDdVnmAh8xYhW1Ua/eHuo/+Gs/g2okCUF0bzdZP9nAQBDuiwXsl7eJQ5
	NAaL7+zTTkMiVbGRQ+a9pA6w+cGdoQqvQDLf3+zZsrjlAF9JzUD25Mr6FS6fpVZh/heWA
X-Received: by 2002:a05:6a20:734d:b0:41e:329b:4cce with SMTP id adf61e73a8af0-430dffc6fcfmr25447962637.47.1798733240239;
        Thu, 31 Dec 2026 08:07:20 -0800 (PST)
Received: from szth-acg-baixin10897724.szth.baidu.com ([120.72.52.138])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce43c12aed8sm20361598a12.27.2026.12.31.08.07.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:07:19 -0800 (PST)
From: Xavier Xia <xavier.qyxia@gmail.com>
To: Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>
Cc: linux-mm@kvack.org,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Ying Huang <huang.ying.caritas@gmail.com>,
	Dev Jain <dev.jain@arm.com>,
	Xavier Xia <xavier.qyxia@gmail.com>
Subject: [PATCH v3] mm/page_alloc: make decay_pcp_high() always make progress
Date: Fri,  1 Jan 2027 00:04:07 +0800
Message-ID: <20261231160407.3176964-1-xavier.qyxia@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: pmtni7n97tzeq33fr9zsujcadnriw5du
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 9681940008
X-HE-Tag: 1798733241-516425
X-HE-Meta: U2FsdGVkX187CLuawEoq6msZSkQFZCRMA9fRKpsRqr4eN1fqtEiC4N458fwI9qrz3dn9UueZgftmoMzQpCnxpvkfUQDVSOULd9QWuTx8VEnbrnyTd3z8skYRk/HNJ61T4Yh2XBEzy7eKaQ1SViuuQcF//uMeMpwPelsvCbVA/65vFdSjH8xFTKW7V/xORwj2NIgkL0Q4DRF8C+y2t+May2hNR565CQWyQqktACTDRhCOUerspwhP6jbXU+hzJt0pq/NzvBbflBo8xwHZ1QcJC//+e9rQ8HGusPJ9zd/IkA3GQvHqmcxr91VByFeTwyKyZmry7YTcVYDB2ch3UHl6p+PgnFUoko75ukblM3J8D7Y4qcvOJDaHYH5NUfTCxEf3crbsBO3K/DmTGJFofhqBsSq5SP+Q6s0bXnxBH8Fxfz1LjMH1bxks/KZWgJsgaC8omrOJ3msWAlEH9LyjJPdodTyB7qJ6NEmznUR7PGZ1B+ceFnpAesGo6S71I6/f0wO/lR9CdU5JQahJpoJlr9PF/41BUUQlrI4qF/v5EFAqnQC2+/xx32DVNeIccyEIi6UkXEfyjlF8Sr4l85o3JqJI+8WyXdbYCzXqL3rZPHrN1WCLs/Y6yCj76opn3DpnV6n2JEXnplkWM9LgY47ojDSwes1ue2MrW8a7LwL9WlD+w8vgLNAIYsMD71/M7Sv4XCAGUfG6TKB0igcsS0axX/7iae5Eoj54FTXYQ7G4pYW6Mm+Nm3y8TMTHAzmU1ck6e+wvYxB0mz0HpcoKmajiZ73IXWy+PD3uUMx3IYs+CQ90ebjnPz6+LuXMK9DWdg69EVIJxOe/D/QdjoSRP7CJOX1sNSyULoENjIVSkewdofxoUqOmqYGD11a8+fFgSG1WUv2aI+F76sNgkDaCgBgrUrsca4sNdujzz0s7EdO/Iwo88V+b9oRQUjWSGIdYBgovl+eRde6UWV3YBIjl9BsKzYX
 lGGnJzja
 08mRQB89hhKQnuAl6NMjdv/+Pf/OlFmlnWZxZHiYfxJ4W8N99ymcmNgwALMP9qzrsdicQVCfUeL+nOGGfYAKJzX8Gj+ApbCOQMCTav/c8uLPZGXSM3xfWAMCghdu0kf1dgTmXP+OHm/HEQ/TuLlwW0b94SW/8dbMogHdso/JucX1j3BKXwTjuBo4g2dpyKzsFHHBeWa8J9qCmyHd5lTYWVL+AzDtDb2WzMyiJZKShi4qgr6Sl6ndNix37wqWjGEJr8uJnauVLGZpQfNloAOXL4TeV2XUNz3YejXam6XBSmnFbEvjSv+AvdpOBOnmOpjkcVcwxJfL0GR6y3yHhrS/c6SqTmIw4gBb0LeDBuluOJ4Rik1fwsLI9dX/F8Aln+T70zZ9OuVGxIGm3aKmDh1kxhtsHZuwHZrdxluJz1Gob8GQC/RFzZqt3D0JAPExD3NV5JZ1DB+Htz7gNidAYXoL7jf6QzRz4GBWvSYqGaTaxx2ft/+hgBiBbQaPNvXTBaptUs2UTcABoglRmSYkzgfXkzJHgytcWuAgCZEF3fJeizVSt9utMG5pxC7QH8ADUDhUYapP/onz+NehxJEvwP/bOkWnpkkEhtLeaWVxqkgJONgXV2/KmsDR97QxaklxCC4TxiNB4xJTDrXk5MmPTJAh/RkDNKw7cUbEQPHV6MrVWoT/tfBdggzzEXZ36fQO6K3rGtlFCVQOCFTrXoZF42WmVX3iF3GdpXXcFkiSa1ggCUbiUH2OSXLgfMLQo/mSJhLXrG9Tp4ZlTrwI3za4idM2a7c7xx5WX5LKoRwDGtpuEXGw9klE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


decay_pcp_high() lowers pcp->high towards high_min, but the decrement
pcp->high >> 3 is zero once pcp->high is below 8.  The limit then stays
above high_min, for example at 7 with high_min 6, and decay_pcp_high()
reports work left to do on every call.  The vmstat worker keeps
re-arming itself once per stat interval instead of stopping while the
CPU is idle.

Use a minimum decay step of 1, cap the pcp->count - max_drain floor at
pcp->high - 1, and bound to_drain by max_drain separately.  Whenever
pcp->count <= pcp->high and pcp->high >= 8, this behaves identically to
the existing code: pcp->high still decays by an eighth when pcp->count
is low, while pcp->count - max_drain keeps pcp->high from dropping
below pcp->count on full lists.  When free_pages_nolock() leaves
pcp->count more than max_drain above pcp->high, pcp->high steps down
instead of jumping up while each call still frees at most max_drain
pages.

The stall needs high_min below 7, which requires batch 1: with 4 KiB
pages, zones with less than 48 MiB of managed pages.  In a guest with
a 40 MiB ZONE_NORMAL and high_min 6, pcp->high settled at 7 and the
vmstat worker kept running once a second for the rest of a 40 s idle
window on an unmodified kernel, while with this change it reached 6
and the worker stopped (4 boots each).

In a second guest, when a test module put 600 pages on one CPU's list
through free_pages_nolock(), pcp->high jumped from 178 to 595 on an
unmodified kernel, while with this change it stepped down to 51 and
each call freed at most 32 pages (4 boots each).  With batch 63 and
pcp->high raised to 64113 (high_min 13975), both a full list (~62800
pages, 26 calls) and a nearly empty list (~925 pages, 12 calls)
matched the unmodified kernel's decay trajectory (4 boots each).

Fixes: 51a755c56dc0 ("mm: tune PCP high automatically")
Signed-off-by: Xavier Xia <xavier.qyxia@gmail.com>
---
Changes since v2:
- Bound pcp->count - max_drain by pcp->high - 1 inside max3() instead of
  clamping decay to [1, max_drain], restoring exponential 1/8 decay when
  pcp->count is low or empty under a large pcp->high (reported by Sashiko
  AI review).

v2: https://lore.kernel.org/r/20261230123845.2439799-1-xavier.qyxia@gmail.com

Changes since v1:
- Prevent decay_pcp_high() from raising pcp->high when pcp->count exceeds
  pcp->high + max_drain, while keeping per-call draining bounded by
  max_drain (suggested by Dev Jain).

v1: https://lore.kernel.org/r/20261215121904.3777003-1-xavier.qyxia@gmail.com

 mm/page_alloc.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 2fef4092c..57fc458fd 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -2584,24 +2584,27 @@ static int rmqueue_bulk(struct zone *zone, unsigned int order,
  */
 bool decay_pcp_high(struct zone *zone, struct per_cpu_pages *pcp)
 {
-	int high_min, to_drain, to_drain_batched, batch;
+	int high_min, to_drain, to_drain_batched, batch, max_drain;
 	bool todo = false;
 
 	high_min = READ_ONCE(pcp->high_min);
 	batch = READ_ONCE(pcp->batch);
+	max_drain = batch << CONFIG_PCP_BATCH_SCALE_MAX;
 	/*
 	 * Decrease pcp->high periodically to try to free possible
 	 * idle PCP pages.  And, avoid to free too many pages to
 	 * control latency.  This caps pcp->high decrement too.
 	 */
 	if (pcp->high > high_min) {
-		pcp->high = max3(pcp->count - (batch << CONFIG_PCP_BATCH_SCALE_MAX),
-				 pcp->high - (pcp->high >> 3), high_min);
+		int decay = max(pcp->high >> 3, 1);
+
+		pcp->high = max3(min(pcp->count - max_drain, pcp->high - 1),
+				 pcp->high - decay, high_min);
 		if (pcp->high > high_min)
 			todo = true;
 	}
 
-	to_drain = pcp->count - pcp->high;
+	to_drain = min(pcp->count - pcp->high, max_drain);
 	while (to_drain > 0) {
 		to_drain_batched = min(to_drain, batch);
 		pcp_spin_lock_nopin(pcp);
-- 
2.43.0


