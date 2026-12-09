Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 37E79606A68A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 16:39:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MVA9fvOH
Received: by kanga.kvack.org (Postfix)
	id 7BEE86B05C2; Wed,  9 Dec 2026 11:38:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6FA926B05C3; Wed,  9 Dec 2026 11:38:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5C3A46B05C4; Wed,  9 Dec 2026 11:38:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2E6FF6B05C2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:38:44 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 71010140461
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:38:44 +0000 (UTC)
X-FDA: 85525003368.05.618A0F9
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	by imf21.hostedemail.com (Postfix) with ESMTP id A54131C0004
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:38:42 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=MVA9fvOH;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf21.hostedemail.com: domain of 3EYQZawoKCN4JTHOUGHTONGOOGLE.COMLINUX-MMKVACK.ORG@flex--jthoughton.bounces.google.com designates 209.85.161.72 as permitted sender) smtp.mailfrom=3EYQZawoKCN4JTHOUGHTONGOOGLE.COMLINUX-MMKVACK.ORG@flex--jthoughton.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796834322;
	b=N7Vi+4fo7C+TWgESwRjMY4/HmjMdzkyGShDhIuV0tPFj7Wa7VEpxuu7OGEVItsfYQ1dt5L
	5ZOYPUHuZSGi3JK4kzW3CBwyWT2rSNP7pkGgPdGzYMSLJGS7Zf+vL7hccPs+amSXj+tTPq
	pHxWBnp5SvlqwOtOxrdUnsNXXhYWjRs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796834322;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pzKt1bmoHLJewaU3PzPKEL+kAR1qlY88fnVpUZ5p3Pk=;
	b=Vc4tqQYl8USOy6pXBRImGmptjwC+oA4I74Y3EInZyJ3/rZOfDp/wmBc5AI+8VUGGYV4TYY
	z7H05b8xiXusgw1pG4Shv6N/NKlefSUUg7KntTbs69+hisCoC+XJyX4uOmaP3J4QvCZ6jM
	SsnGaCYRGY3EDIrEeUKEWXExOIXYGs0=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=MVA9fvOH;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf21.hostedemail.com: domain of 3EYQZawoKCN4JTHOUGHTONGOOGLE.COMLINUX-MMKVACK.ORG@flex--jthoughton.bounces.google.com designates 209.85.161.72 as permitted sender) smtp.mailfrom=3EYQZawoKCN4JTHOUGHTONGOOGLE.COMLINUX-MMKVACK.ORG@flex--jthoughton.bounces.google.com
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71b16de75bbso684751eaf.2
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 08:38:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796834322; x=1797439122; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pzKt1bmoHLJewaU3PzPKEL+kAR1qlY88fnVpUZ5p3Pk=;
        b=MVA9fvOH14LW5dB/8Wow0vJ6/PR9JDjM6e4IEEqmaRIgWktqcCJglBSdC3GS2qjXI2
         Rekv4JOA+08uE2CGJsKE+UZEiPWHxX88h7qud6oroW4zA6vOynyVuWB43op/MseewDhi
         /aPGA4wtIVbLQi26psFa+3NvQxjnDxTk+cDrQtpUi3Zu7b27IH4cUoFi5UcI9vKQpZws
         EzXu8Is3Y7UTBMcEpv9fal9ZLKzfhKN61dP0V2Xa63C7MTp7+I1Ume6S8fJvDI7s/XXi
         SJxsI0QVAsWm+uuc8Np/Sic6EQtU/HgG595gD6gM9sMfmL1WTpo3gIVpROKUKFV3GWhL
         xIUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834322; x=1797439122;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pzKt1bmoHLJewaU3PzPKEL+kAR1qlY88fnVpUZ5p3Pk=;
        b=MPNSSdKKFf2BVKTand43b8x2luL9J8qmYooR9SheVkNB5lSMrI8Wo2EsS8p2H1BiyL
         wKDWBNR2cEzS2c9KsiIk4xXCa0Km5v8Y5NAbZJAUnw16di/pCUk56PR/ZlVcrrMohpMm
         8HFhlDCZ0aRnuj5aSYruAj7/FYM1GqdJ6hTKNcWk5dVfEr8S2M7uso//34KmDHQdtKr+
         TY6ezCWUzhNyRZligB4EZZcKvbNJ61BQXBYse+VSeIC3p+Ny+jT0J4dFUUYh4Fk2IWfB
         rGDCRb1owhx/3uQYjIRnoKgga2Gie+6U9TMxqoopNlaf8a6D8+Vpw0HjWnNrSEf8LB69
         +S7Q==
X-Forwarded-Encrypted: i=1; AL+hErHNIrH+bQTKc6i2hUKoNwY2NnrZjQkXvCXbMqOwUxQ9K3it4x1wcmb6jts8lRO8L9heS2Dz01RknQ==@kvack.org
X-Gm-Message-State: APuU4Z9OP3oguePuTqmmSE5mQ7ypVpAB0METM8P/aYFvGc5IdxjnOW68
	dvmcEqzsU8d7tjj7I+lFpojmYyqFXft6jD29/XMSbSq9imbrA3QT0+bP9bQ77uaPfYzbpGzUuqC
	+ptypk0pCCHU9Bn8+79NVHw==
X-Received: from oohm7.prod.google.com ([2002:a4a:edc7:0:b0:717:b43a:e9c0])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:a70b:10b0:71a:e091:7368 with SMTP id 006d021491bc7-71c29653750mr1636413eaf.3.1796834321403;
 Wed, 09 Dec 2026 08:38:41 -0800 (PST)
Date: Wed,  9 Dec 2026 16:38:25 +0000
In-Reply-To: <20261209163830.476066-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209163830.476066-6-jthoughton@google.com>
Subject: [PATCH v3 5/9] perf/core: Don't unwind the user stack without an mm
From: James Houghton <jthoughton@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>
Cc: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Laight <david.laight.linux@gmail.com>, 
	David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	Dinh Nguyen <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>, 
	David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	James Houghton <jthoughton@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: dtryniwn6o6ij5q9fkmjpnzg5knz3ooy
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A54131C0004
X-HE-Tag: 1796834322-694359
X-HE-Meta: U2FsdGVkX1/jQt/NKFM3t+kyQgTY+tit5DaUxVEBpftfeQlDTQ54mLGcSrSwLgvsAM3oVn4Ij4S2m7qjsj2Vaj4RLhXzfOaayFqsh40/JPtUJ37hq058Avfr/HQWE5rQU5o/Qo6S/NiPHBn4NS3baGmD8d5LCksVEt56GhHJeHR8NyxSn3hdtGSZ3Ci18HqH5jUMybCUhAovvSSgPEA+NxKggAcrABjm3KeG+PkA3mJWxerfEY53RrX3zrTXgrBr+E4eeUzWnGH77AgGIpuHY1DeVTTB3r+FqpBjLz3/XL8Zv6TqEuW3in8K1J/SY7lkKeb+t2L42CGnhzDVXQqi9VHLsctvT3F8Z55Fgtg3hMZUBHKh6ddm5LNpR8HTR9o1xPwnKKeERrALiU7MAmv4UY4WZVVh20Qbpu2QHrjMpl95egEY65lYEGm5IAjRqn1i4LHXkJtmuRo9+iw6NPi8BqzVuPtlkT5Pdc8wsaoY86/qGjU/7nUWSvsNDdJ1oNgb5KLXGRiTBNncBk91fQ4KVNksh85AjSTvw84Ryo0tn1g4WiXIyCMWFLL82WMUE8ndM4ZFIqblkDMzIP64ykvV08/175JF9dmiAAD8axlK6vxPKfHefxO61EARpP/6W83JnT/4iEmMZsaMo35fF1D+h0/fxMKNBYgmpkP6XD/am+9xruO0bUYffxGtIuR9q3whYE+wb5xZ93sHwB4X6+g2uF08rrwZm/QdbftKLhzhUprMBHGwl7lNlaIUPuVFuRbdAnxhqUvJvzkzSRTGbs3BQe2ZFumNkxCQjBCFBu4s6CGHjXSmMZaNKimMgBWhlpWBjMrxTQQhgN6GzsUl29NhN3+QcXGtR0ZgvAWzOLr+y6RaoFDZGZABHaRNlEE84TxN/feQDW75rSYElC94O6QMSyaWwvFT0GZ7A0JJZ3MdcIec2WITljkAHVQsV+jizMaPtYSP7LtOHcAr9NsH64I
 XK+W2SAH
 R7gbTtZ8CQkHirTJh9dDSxP0Ts2OJe9pes7lNtLZtzr6UZ9/x67A+aiR0DCoFVn4ydEVTZRj+6tQdVtIasVJ6lyBWN5hbFngZKLjyVKZTUCBWsG2Ws6ZWMPJL9fK+ZXpr2h+CO/lzZwuV15qlI2xpPbUuuFFltcjKCFp4ciyJ9qgrSw4l1qD+IUqBTmtyZdXwoUTAw20UWtMVBCuC2dKIHKOsWNVEPsqCoz+YHuCDcs/UlaqCxxTpUPAVY5+nOMKjZoJAvZiy4H97aRHRnIGpwt0tHT3pxSGmCOoMf58Pl/yPlf8a9aQYJpX4NXfsgCvGnPbK3Gt8um0zaAmFs05kOb9u5/mgRgN/X0E8Nt3MOHju288SQe6moxclfoarNFyur1W6VPRSKx+rghqObHY5ycQNwf+MXeHNY/BgpUcF7eDbMGPbxNwdXFnS6zA6SwG9ayzlGXnwoY4FAzHkku/uKruRkqi9truDDmxth0GaPlUgxLyA+NhqL77HQZl/UE1a4KX1piRxeuYWpPNgx0f0M3jUjHjZozxOr84EXD5wRu5yMlzl7in1vpJB4BSfrDE7BzsQx4LPOV3sqbjGCPSGQEm2MU4VsaPXd0/vVHK+elTtsAgqkXMFUtueQmol6zkekQI3nIrEDo1xqF30G1xHeGLLGbShzJ73ckWCjBYGheh4+hoNvSbcEtGv6ZiaEZcZAWOv+Ay1JZ42LA/xqcwwzoANlCINpIbGlCGrjhO4+HxMpW3cdr8FHi2kAcmI+xso5ZSB+fdsg5gWAoaXnqXnU0ZDP0pXGWnlFW7wQ2eLW/Q2zo6pdAe4AVB/PU9o46bVhnnXTHLpdWc4wJTaDKFx6sloc2bzDSx/WI0bQ4fRXBrEYJA+nn492d4lDQ==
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
Reviewed-by: Arnd Bergmann <arnd@arndb.de>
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
2.56.1.987.g2ec0ab4260-goog


