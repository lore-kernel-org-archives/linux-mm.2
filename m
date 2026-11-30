Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 25222606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 01:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hitachi.com header.i=@hitachi.com header.a=rsa-sha256 header.s=hitachi-com-20240118 header.b=GH0E7O4F
Received: by kanga.kvack.org (Postfix)
	id 2AB866B05B2; Sun, 29 Nov 2026 20:54:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 283AB6B05B3; Sun, 29 Nov 2026 20:54:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 198696B05B4; Sun, 29 Nov 2026 20:54:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E32886B05B2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:54:04 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id EE26E12094E
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 01:54:00 +0000 (UTC)
X-FDA: 85490114640.25.FB24D5D
Received: from esa.hc514-86.ap.iphmx.com (esa.hc514-86.ap.iphmx.com [139.138.45.249])
	by imf11.hostedemail.com (Postfix) with ESMTP id B617640007
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 01:53:58 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=hitachi.com header.s=hitachi-com-20240118 header.b=GH0E7O4F;
	dmarc=pass (policy=quarantine) header.from=hitachi.com;
	spf=pass (imf11.hostedemail.com: domain of takuo.koguchi.sw@hitachi.com designates 139.138.45.249 as permitted sender) smtp.mailfrom=takuo.koguchi.sw@hitachi.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796003639;
	b=lhDHHGbcDj2ECdhvXXNuSZGqlSmWe3wDSod1D23IVzIQg39VeL6+UoJiyfCWLm4DttDXFD
	iWXmf9igmm5iIRhA8/LZM9IoCEVPunTkvNjtkipK5gyLVqphg+Pxwqz5EFR/kTrLsfYIje
	NmlP8pV1ixEtjPwCIxTfvbNwuoaKj9w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796003639;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=Fm9NNLO7OYXH+m1yuwMJ6+bXcGkXR9yNfrtMDQH0xck=;
	b=m2pWbrpPDhTHmP0EQgGopSvdFunRGgIenniLRk2jj7qfJ9DMNtXo37TXiHc19wXYGnm4eL
	vkQN15+qr42f19c0wS+ILWwEnnr3M0fcddub5EOx8vKBjH+Tz93Z92VXFeKA5dNB2h6Pki
	xJQY1oECCsF9qdx9TIKMiU5yDxVKo8c=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=hitachi.com header.s=hitachi-com-20240118 header.b=GH0E7O4F;
	dmarc=pass (policy=quarantine) header.from=hitachi.com;
	spf=pass (imf11.hostedemail.com: domain of takuo.koguchi.sw@hitachi.com designates 139.138.45.249 as permitted sender) smtp.mailfrom=takuo.koguchi.sw@hitachi.com
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=hitachi.com; i=@hitachi.com; q=dns/txt;
  s=hitachi-com-20240118; t=1796003638;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=1NzTuUp56lvdvQQylWhm3dMWY8iZneas2Hy9Z0mvhBw=;
  b=GH0E7O4FHDukpAfhvMSYT74AuZb2Sh58lKtNfYRFKZBmlBmmJaY2B1nd
   AU/jQapH0JBfhvRCodmM7FMN+PKyH01HzF3MaXRmurhaEHIhbs1EX9rZs
   r3owc16JZDNBwoyjVCpK3vOmelHLm9cEgGKjgQ1RltHTKkUuz2OpuW7K1
   U=;
X-CSE-ConnectionGUID: xI7RJnaNR56PlVtgdAsENA==
X-CSE-MsgGUID: PU4rx+fVSdmKXlFcwY1Y/w==
X-IronPort-AV: E=Sophos;i="6.27,241,1787011200"; 
   d="scan'208";a="550110313"
Received: from unknown (HELO mlsv1.hitachi.co.jp) ([20.18.96.99])
  by ob1.hc514-86.ap.iphmx.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 30 Nov 2026 01:53:54 +0000
Received: from mfgw10.hitachi.co.jp (unknown [10.178.97.247])
	by mlsv1.hitachi.co.jp (Postfix) with ESMTP id C4233405C14;
	Mon, 30 Nov 2026 10:53:53 +0900 (JST)
Received: from bandara-OptiPlex-5070.yrl.intra.hitachi.co.jp
 ([133.144.234.40])
	by mfgw10.hitachi.co.jp with ESMTP
	id XqaXx8lF1QV4BXqaXxHRfn; Mon, 30 Nov 2026 10:53:53 +0900
From: Takuo Koguchi <takuo.koguchi.sw@hitachi.com>
To: cip-dev@lists.cip-project.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Harry Yoo <harry@kernel.org>,
	linux-rt-devel@lists.linux.dev,
	linux-mm@kvack.org,
	Steven Rostedt <rostedt@goodmis.org>,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Pavel Machek <pavel@nabladev.com>,
	Ulrich Hecht <uli@fpond.eu>
Subject: [PATCH 4.4.y-cip-rt v2] mm/memcontrol: Disable preemption in drain_local_stock()
Date: Mon, 30 Nov 2026 11:15:20 +0900
Message-Id: <20261130021520.2135485-1-takuo.koguchi.sw@hitachi.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: k51m57drojgcyzqrwkanhgy7wy71wjd7
X-Rspamd-Queue-Id: B617640007
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796003638-295744
X-HE-Meta: U2FsdGVkX1/tR7iDGgLrLuA0LOkmaqjEQvkKjscbGnm+w+ECG34h2KAl0haw4MBE6uaaWW5OqEdJgNFDYYFt/sKj2cf1RcbUtH4xTqSIETVmbj6CBm52WxdTClE4E5p92DqHYZhOFaePuGFWD+SXjKsrHMQpPHAQKco1fIvgf9CO5CtvxsKBrBZskwxM32UeetQ/ObNTonI+RFFSQmDAcjQMhiRLVFzb08zpb3uR7wn65P4Hdu9svFkMS2U4K3CvmHLS/MvxxoFfiQWD5yLTJ0y9YAu20AAhcX9B1b4c9AEHFhhTuYti7qWl/RZCEFvZhRagrCCL4Ya+fb8vYOaRIo0RFFGpGy8P8Y41UuLavyIKNosKTnpXwakpoxEbINYt1v9CQ+q6bqvK1JGf2QDsYcwyAOOhhXIVAjHb4mdKBbKf84fyVOy1SxOLU7+vAsHCfdn/gy+rVJe2aQg7/7OsZzEoBdvdwVbZmBlAMQ6X36hvhU8U8YpYQad85ILlzzoaVTFqsGowzWR1rvDIodB6TJZ4xqxDYdUNzuwdBYQwk/tl1azwRiVQKYaAhVfACioDmqLhFb1smizRNm1ldeXj/sFSRrTHTonstQVAciiS2iF/axbRcklinXba27dnSPxR+KYkOlpdc5oq7oXh+JbwPPik46i/Yqqf/bZNzf1vLk0jSP7nuRavuBC/fktNAbHKziaXtqTzM+76+ppXVmkzw9h8cFiVcWfaBXYoQpw9QYvGQ/HpiFCHeVkVv1uZZKYe36tRr3Y+Id0d1ZkCQ3yy2CKbzThFlJyyFHezP6/wGsUP7W7HKIMYbNMrsAPOK9mMYc/IWleKmsPV694FIOC3eaoktN9UmfLiWuZZo2oSHbox7Gf5BYZq2+QBVTjBWqgRPeVbpXAnMPeYh7FkDYAaMLHmPaYvLtuOpmUbtcenE6Y7qns6uN6kLIYLIos51jSL2ZnF9wlkKvtAOcc7JLC
 8HYGCOie
 UfAvgfPGculf3r4DdDAcPMArNz6Y5s6Xc+LWX0c5qjAzJim861DuazmpY/J/PNIHucynIqSV679hZQ33VH4RB/oS7wJj/Kvas67mNprzugZ7SzT/XocHCsoqGK8dac9bxCbtw+GR91OqeL34jhXBJ93ggjl+OdqF90E96LiLrFpTsuLQgRFEiXrwfFxRi1OJ1Oas31jIGvKoQebPxyysbH8JiTBoJgZcrKEvJEoSk1fh9a7+7uMugcxyIZ+tDUD4Ae5HZz+PJKMTbAGr+P6ziDhu9pxzxAE1ltWM4/erGp9TIjwrKIuDAQTtFhifwa2QEehQny29StAti6kxinQrKJyWG+CNevuh0ac0lcxcckdaGZ9RLkFeBIX4ou+J/37uYgGHKF/CsZYQcQHxHl5/m4XpgX3O4ynXouwdIeGk5LLznGCcmaIS1Q0+X/LQ/e0Ohv5ZV2v1Xl1mqG9pI7qi1SLLLtI8ldgvAEnXC7XWk6GL8IEfLTu5Fu+PvwdHqJ8it9u5ABhc//aUerrVWn0GDWTtHfJiJCsUuQ+sJo714KkZ4i55R6V5YC/PyfY8b9DPnwMuRL5w1bGztmF5Y0yyC7Lv8bw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On v4.4-rt, drain_all_stock() calls drain_local_stock() directly for
the local CPU, in the context of the task that hit the memcg limit in
try_charge(). Since commit 6026be2f750c ("mm/memcontrol: Don't call
schedule_work_on in preemption disabled context") that path holds only
get_cpu_light(), which disables migration but not preemption; without
CONFIG_SMP it is just barrier(). For the other CPUs it runs from a
per-CPU worker, which is pinned but also preemptible.

consume_stock() and refill_stock() use get_cpu_var() and assume they
have the per-CPU stock to themselves, but drain_stock() can be
preempted. It reads stock->nr_pages separately for the memory uncharge,
the memsw uncharge and css_put_many(), then clears nr_pages, drops the
css reference and clears stock->cached. If another task on the same CPU
uses the stock in between:

 - pages taken from the stock after they were uncharged leave usage
   below cache+rss;
 - a batch remainder added before nr_pages is cleared stays charged
   with nothing behind it, and memsw no longer matches memory when it
   lands between the two uncharges;
 - a refill between clearing nr_pages and clearing cached leaves the
   stock as {NULL, N}. Older 4.4-rt kernels then oops in
   page_counter_uncharge() on the next refill_stock(); with the
   "if (!old) return;" check the N pages go to whichever memcg charges
   next.

On a single-CPU ARM board running PREEMPT_RT_FULL at its memcg limit,
a stress test makes memsw and memory drift apart within an hour. In
the field, memory and memsw were over-counted until the memcg was
OOM-killed with far less memory in use, and a 4.4.62-rt73 based kernel
hit the NULL pointer oops.

Disable preemption in drain_local_stock() with get_cpu_var(), as
consume_stock() and refill_stock() do. This is fine on RT:
drain_stock() only calls the lockless page_counter_uncharge() and
css_put*(), which releases through swork, and refill_stock() already
calls it with preemption disabled since commit 8f3f54d23507 ("Revert
"memcontrol: Prevent scheduling while atomic in cgroup code""). With
this patch the stress test shows no drift and, with
CONFIG_DEBUG_ATOMIC_SLEEP=y and CONFIG_DEBUG_PREEMPT=y, no splats.

Mainline and v4.19-rt are not affected: drain_local_stock() runs with
interrupts disabled there since commit db2ba40c277d ("mm: memcontrol:
make per-cpu charge cache IRQ-safe for socket accounting").

Fixes: 6026be2f750c ("mm/memcontrol: Don't call schedule_work_on in preemption disabled context")
Signed-off-by: Takuo Koguchi <takuo.koguchi.sw@hitachi.com>
---
v2:
 - Tag the subject for linux-4.4.y-cip-rt (against v4.4.302-cip115-rt63).
 - Rewrite the changelog to explain the race (v1 read like a warning
   report) and add Fixes:.
 - Comment: get_cpu_light() disables migration but not preemption.
 - No functional change.

v1: https://lore.kernel.org/r/20261125043900.3618611-1-takuo.koguchi.sw@hitachi.com

 mm/memcontrol.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index f9d80952723c9..adaedb369c26a 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -1933,14 +1933,22 @@ static void drain_stock(struct memcg_stock_pcp *stock)
 }
 
 /*
- * This must be called under preempt disabled or must be called by
- * a thread which is pinned to local cpu.
+ * Drain this cpu's stock.  Called directly by drain_all_stock() for the
+ * local cpu and as a work item for the other cpus.  Preemption is
+ * disabled here because neither caller guarantees it on PREEMPT_RT:
+ * drain_all_stock() only holds get_cpu_light(), which disables
+ * migration but not preemption, and the work item runs in a pinned but
+ * preemptible kworker.  consume_stock() and refill_stock() run with
+ * preemption disabled, so this keeps every user of the per-cpu stock
+ * serialized.
  */
 static void drain_local_stock(struct work_struct *dummy)
 {
-	struct memcg_stock_pcp *stock = this_cpu_ptr(&memcg_stock);
+	struct memcg_stock_pcp *stock = &get_cpu_var(memcg_stock);
+
 	drain_stock(stock);
 	clear_bit(FLUSHING_CACHED_CHARGE, &stock->flags);
+	put_cpu_var(memcg_stock);
 }
 
 /*
-- 
2.34.1


