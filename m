Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BE321606A6A9
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 02:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CNZrYaKJ
Received: by kanga.kvack.org (Postfix)
	id 1081D6B05E7; Tue,  1 Dec 2026 21:39:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0DC716B0616; Tue,  1 Dec 2026 21:39:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E9AA66B061B; Tue,  1 Dec 2026 21:39:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C0E806B05E7
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:39:36 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 52E0BA730A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:39:36 +0000 (UTC)
X-FDA: 85497487152.12.334D375
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by imf19.hostedemail.com (Postfix) with ESMTP id 9AD6B1A0009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:39:34 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=CNZrYaKJ;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of 35IQPawoKCIsy8w39vw832v33v0t.r310x29C-11zAprz.36v@flex--jthoughton.bounces.google.com designates 209.85.214.197 as permitted sender) smtp.mailfrom=35IQPawoKCIsy8w39vw832v33v0t.r310x29C-11zAprz.36v@flex--jthoughton.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796179174;
	b=ksP4fl6G84WZc5OOekvlBOiVE+nCeYkLzTKJVQV2uTYEgtCLJCUX7/iS7td+O4HZIhpfdx
	obB4D0JjuBtiD8jjx1WuiwLAFiScQF0/epSzgZ9IHQRhMTTM5HS6UdnPtl9HgZ0u2PQW1l
	xBs1FImT91BfGn6m82IuWJJJV8Zh6qE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796179174;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TMeReKoC4NvpZzCgrCHSVmIs0gx+dcl0dloObctf+IA=;
	b=NsnF5Td/VqO4pYKU6wzQIbu5HMNetPgbvS0Iuji+xfF9UNXeshGbFtM1F8LxZv8lbtsJS6
	PfwQzFso4REboZtyJ5m1Vy9vZx+G2+bxuCfXGSPj0HY1CuV9kUEh9w9cdn7GBllMqAyZv0
	7JgkarVWW/NFnhuRkWuPLzGv4g+RxtM=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=CNZrYaKJ;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of 35IQPawoKCIsy8w39vw832v33v0t.r310x29C-11zAprz.36v@flex--jthoughton.bounces.google.com designates 209.85.214.197 as permitted sender) smtp.mailfrom=35IQPawoKCIsy8w39vw832v33v0t.r310x29C-11zAprz.36v@flex--jthoughton.bounces.google.com
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0578f1d51so140381735ad.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 18:39:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796179173; x=1796783973; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TMeReKoC4NvpZzCgrCHSVmIs0gx+dcl0dloObctf+IA=;
        b=CNZrYaKJ1GeJIOohm2e7ZKfgepBOZxGaRThhL5CgWM5+pavjhlEb2v2XkXjlJDCeqG
         FGGY3ZKvhNJjGmFBDcQHMUdh8OLfhcJX+9sfcfejU60HnOK68EEjQc8Jegt7JU+uUH2V
         r/PyUWoDURE0x6ZPkIiuoX1kZNkz87U++I0SSgpsMZtK0BlDnlVL7nn1wizdItLf0W0Z
         iQdPIthtzstNYvxEHXJQHwln8eDp+TAqWtCymQf7J02chgZAnS1kvBSvkqI5cMnyyttQ
         E9TOtNJLEk9H4ifsKfeSPUxGRPSWgY8wOUISQR98LlxXrz7aa2m/7YouM8iXhMctSIyj
         5gsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179173; x=1796783973;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TMeReKoC4NvpZzCgrCHSVmIs0gx+dcl0dloObctf+IA=;
        b=KJU5b3wT0j/YFtGqcrwAWOtvW6NN+GQqi7bhZkJotDjcLA8AzlsviWPfoeQhgAzfMW
         rAbqmLq2u0A7vcjMeAnimTUI3bIhzWN1ZNE8FjYN65lEHMOgl1FAdz4OxOVZrYsFUkRq
         OkhkJ2ncLtUiy2rm8gD1E9AHQFjOHV8ywkplvfh1eM+1zN4W2VWsMUZ5K0bFBxLzkBDp
         hEO1ttjg4XJ5c/WenA6YUoX/6tucZd1kDnx4tjvTIsN8R4YGGpjC30er/ZzdH3XH3MBg
         sbVDWD6UvrXJ5sunRvyoUYa5gexTl/c0xxz/U7nNq/EkGWrZMl1kPFxHpmuEKNHyOneh
         pNvQ==
X-Forwarded-Encrypted: i=1; AL+hErH/ncdCO9idVFmKtl2EPho828TCoMqhWNBGaXYH4xxpnJoM2fBteY1/lEkRFo8TQU0vvPF5oPF8Kg==@kvack.org
X-Gm-Message-State: APuU4Z8d3BL3HHeujO8LNX7I+GUWGt/NkM6N3tCnFX9Ye/HM2dNWKLlz
	L7gtiXTSvOohGCF9bPNmr4PzO5ErGQxf33u5mvad1P+IAbV59NszXezunqG4sANt3x6mtrmgrVN
	aCnPmr78a96/jMWDDiDUuwQ==
X-Received: from plrc4.prod.google.com ([2002:a17:902:aa44:b0:2f0:43fa:d088])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:440c:b0:2f1:4efb:5636 with SMTP id d9443c01a7336-2f14efb56c4mr81598785ad.61.1796179172966;
 Tue, 01 Dec 2026 18:39:32 -0800 (PST)
Date: Wed,  2 Dec 2026 02:39:12 +0000
In-Reply-To: <20261202023920.595207-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202023920.595207-6-jthoughton@google.com>
Subject: [PATCH v2 05/12] perf/core: Don't unwind the user stack without an mm
From: James Houghton <jthoughton@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>
Cc: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	James Houghton <jthoughton@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Queue-Id: 9AD6B1A0009
X-Stat-Signature: bfq68kw8fpbj3hct1g9zuhhznu188ea3
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796179174-509832
X-HE-Meta: U2FsdGVkX1+7Lr4ODQ/ipGPjgmiNUIYk9pdkGv72SB2zB+UpWN8s+hHe3XSh6l9/RuKJ8IjIRcH7Wuktmavw+wrPIQOHTiBlLtgqoYAecXWtywVylSF25k5DHzu1UXTC4QwLFTzKgMofqs18CDW61qV0nkr58i4IR4vxRccfk6OHXcH11TPz/0qlFL4Xlsfefx+rtAPl36OBU3sz4CL2q0i+7Mked0eM9jfF8VbXmjQjxjWUx0CfSGKSubI4Nt4W4F9vLu7+J5PFbOGaFzfKCa3a3zn57iUor4IIp3YVcpClKO0cua5hHqYewRe7dVs0QeA6wp4dpgJ9bZoLu6S4ahOYe9diXe9eoQmUlrDOkrVvc+aU4gzJO3i9oLQKfrwHvJslvQ5X7JPvho2vbq3yw9B0YZnaAzxqpP5EcOwRFwKfA6VDKdWvzZDQjPyKet5miiUFXDwIfVwVBdqzXZT3lHL4T+ClTNzrgGWNRIZa/hgonF6CSCuIxBSxWGYrbVxWoNnl7aw/IOJVRNMvgIl/ecCsfndZuCJetUg/pqPst5PJKuIbqhxrpaoL5pYNq+To/NqK8l3freNZS8+ZOhXkpSoGAd6VdVsG/2edPij7CSR256QVvmxc5ZTBoxV0cXcPusXvgXPIwUNJaj7oLkRghJNmeSxG2xtckh5ogDmCIYj1JYokZ7EOkRJqkG0RQ9NuF0R8ECBrIW6bgH94wxJTgIJ61zCp9VEaO7OwMdFc/orgsoQ8tww5BaTmcLTHt8VWBRloIYw8QUWoeyglwdMu+JjJcZpmwl5k+DRsqbzzx+YzBQoQ8RWt20IOMnogbZrNQ35RuOI22F0xr4UtN61um8eLmoSAPFE6uSltfEgEyk2wMDnFq0TMLSGbqZ58JDfiOf7FkkE5c0oJ1J57vkKrKyVIl7XXNQEhYWYINgBCA6h9j0x14/FQVhfHUnJSX+Xcipypb6m5qOf/6b58Ffn
 WK5c3GYX
 4Drj++oJQxzZ/lcx5ThDglRNkqfWinfZVUZ6fgNYhKULqJliOuM7gbImpBy0mlYuzOQwLfmqfHZ80zLLHdYUUe7EM6+aoYTlfljNM/9ZEpTVxKZ6blRgD3lvzdl3SNwoCbn7ceCn6qmOL212bSrGhojoAfURvIypzRLUnuww2taqHLTW0hNQGDMK+UgNapByw2JvpUA/IvrnNc+qWaeNOP0BypX30taeelS/O+rjw4SJtLIaLzIAjzEI/FJy1txDCYeOAQqvQzxEaH8hNSMjQx9HnypNmiU1Pg+ToPUvCS5BM9AlDlp8aLfehRjX6BmtL6RM5QxDpSglx4doJtdqw9eAwZR9Vk3okdk6Rs9Of5A9hjaLCpK7ya8pbLIYkCw4sfTvacHvGZFqWZ8sM9H7IAkw1bj1ev+sEhhhzMJeWMABLXHyX/sdUAr0fWatDNIKCrxhgr/yk6MlcJeb/6AdqJ+rAjgCDoODJA1j0uiEazIJiv5wX6P1v9UmxQr529KefyHe0HoMXgbsFKmyzRGMRK7wKALJ7+7j9Hk7hhpw2XmIYN9EXDH+lcDs4/3jqihhIlnH+X6hfiy2HY2uczwnHGzfOohOKt0Hrw8fdsfyDu5N4gHIO9ejwBx7w2vhx33BWqo3b+dMcoMZe5LmIC95b8zdSDfastlIXCR8JRhhT3/ljbgedXkuZq/4TlaJNiIRofUk29vrhe3NJzwjEXck5KxlI8cpmBLXk9IdOqlt2s3z86D4DxKVbCPsLTtx69EaCxmDJBGXnb5tMpBjoprSILYivEEVgCExoUD8cAcF+KZvGxbk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

get_perf_callchain() only checks is_user_task(current) when the regs it
is given aren't user mode regs. That's fine for perf events: a task's
own events are torn down by perf_event_exit_task() before exit_mm(), and
samples from CPU-wide events go through perf_callchain(), which already
skips the user callchain if current isn't a user task with an mm.

However, BPF's bpf_get_task_stack() (and bpf_get_task_stack_sleepable())
call get_perf_callchain() directly, passing task_pt_regs(current) when
called on the current task. Those are user mode regs for a user task even
after it has gone through exit_mm(), e.g. when the helper is called from
a program attached to exit_files() or to the dying task's final
sched_switch.

perf_callchain_user() then unwinds the user stack without an mm. That
access does not reliably fail: the user half of the address space
belongs to whatever mm happens to be lazily loaded, if any, so the
unwinder may read another task's memory. This affects e.g. arm64,
riscv, loongarch and csky, whose perf_callchain_user() doesn't check
current->mm itself.

Check is_user_task(current) regardless of the regs' mode.

Fixes: fa28dcb82a38 ("bpf: Introduce helper bpf_get_task_stack()")
Signed-off-by: James Houghton <jthoughton@google.com>
---
 kernel/events/callchain.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/kernel/events/callchain.c b/kernel/events/callchain.c
index 9d24b6e0c91f..a451ca2a5573 100644
--- a/kernel/events/callchain.c
+++ b/kernel/events/callchain.c
@@ -245,11 +245,15 @@ get_perf_callchain(struct pt_regs *regs, bool kernel, bool user,
 	}
 
 	if (user && !crosstask) {
-		if (!user_mode(regs)) {
-			if (!is_user_task(current))
-				goto exit_put;
+		/*
+		 * Even if @regs are user mode regs, e.g. task_pt_regs(current)
+		 * passed in by bpf_get_task_stack(), current may already have
+		 * gone through exit_mm().
+		 */
+		if (!is_user_task(current))
+			goto exit_put;
+		if (!user_mode(regs))
 			regs = task_pt_regs(current);
-		}
 
 		if (defer_cookie) {
 			/*
-- 
2.56.1.911.g883d8bcb20-goog


