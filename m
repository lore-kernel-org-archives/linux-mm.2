Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 09E39606CCFF
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 02:40:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PDSMd921
Received: by kanga.kvack.org (Postfix)
	id 28E846B061B; Tue,  1 Dec 2026 21:39:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 265766B061C; Tue,  1 Dec 2026 21:39:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0E2D66B061D; Tue,  1 Dec 2026 21:39:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D5ACB6B061B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:39:40 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 58CCB40188
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:39:40 +0000 (UTC)
X-FDA: 85497487320.16.5EB6CD3
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by imf27.hostedemail.com (Postfix) with ESMTP id 895D240004
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:39:38 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=PDSMd921;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf27.hostedemail.com: domain of 36YQPawoKCJA3D18E01D8708805y.w86527EH-664Fuw4.8B0@flex--jthoughton.bounces.google.com designates 209.85.210.200 as permitted sender) smtp.mailfrom=36YQPawoKCJA3D18E01D8708805y.w86527EH-664Fuw4.8B0@flex--jthoughton.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796179178;
	b=SiLrJv3Y8DtO6HFZfSf1Uloreou/DD4SibZKDAZoyCSX0/Ltor+ST0kP5W50BpMQPHF2/s
	OXnCK0mf+SVT89VkKWb7c0ek/R65324KROq36bYLJAotAAy/BqKfdILlPI1F/BFGypkB16
	aZ3E42ImU3GELWR2L2ILG8/tIYaaD/U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796179178;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=E442JYo85y3qiFHINqVIiTjIuoKvNijr60QcWJGv6Ro=;
	b=5It8LdLe1zLbm/1BIR/2Po1B00x0/XOXLdz/x1H4UbmCxMx4+TgF0Qalm/8srStGZc6v/B
	qIo+nP79yby6zpUjSElGjpz0fW0LsuaG8CXLXkriUeIwW/CrVFr36hmGmEbltYNRrZ6zaj
	z2HeOGQsXsb3wgibPR5vp4j700A06Oc=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=PDSMd921;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf27.hostedemail.com: domain of 36YQPawoKCJA3D18E01D8708805y.w86527EH-664Fuw4.8B0@flex--jthoughton.bounces.google.com designates 209.85.210.200 as permitted sender) smtp.mailfrom=36YQPawoKCJA3D18E01D8708805y.w86527EH-664Fuw4.8B0@flex--jthoughton.bounces.google.com
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-89fb6a45c48so9805223b3a.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 18:39:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796179177; x=1796783977; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E442JYo85y3qiFHINqVIiTjIuoKvNijr60QcWJGv6Ro=;
        b=PDSMd92119omjIZ3lj89wKf0dD9qyistxGP5JyPbJhuBALlLkbmPyJZ0zfiX9NlTzB
         ulclAAjBcZL47ZRjjgvOajVo2sLmpzjmyjyO9Tx6DOD7EPUqAi/OEUACKZvROK2xuMWE
         gVewszAWUOManwN/d5XK2knW7ljDGAGQMuzsIhP0FFwLSBUNkwWmBXRKr1FtwGkvQ6PR
         SpEleFdg9AtggNWv1QniY+BxPEGttL9k3qwaeMCLX2JJ+PzdriG4kPre1u7XhG0iP2Ab
         aZ7AEjc+AOL8lkrRQOfUUG/tKngzFXNNTrXJwgV9ZDwwlx1fb8ezyq8hGcVHIAYK50B5
         kvhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179177; x=1796783977;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E442JYo85y3qiFHINqVIiTjIuoKvNijr60QcWJGv6Ro=;
        b=rHQbs4tsvjcWwqkPP/5vKhImhj3sbFwntpkvzPnM9xgd3tbVowj5SLGKjQjcnwg1Yr
         jS8INU03M6iK9carM1MSajDzEVXVkSMn28Rux22s6drAOqsZGz1EPaGa1DKs2DFL6uwo
         0iiWxhTwL07xtATmiNoCY+QuXCl94ClQ1q13h1gHt6XcjHL6fLXZE3q+Nj+SIy6kOxGv
         wZlF3Ntica1vcKoYmSrpadWlZ3aE9iC9Z3wAbtMbWST3fUc92XGshwUo2eoCrIWDLUQh
         Migf4a6xV5/rejWoyTeozk4cmLRmt4d76dhmuVGv03cRlrqYtZebwuo+v8VYWXTEwRpQ
         Uvow==
X-Forwarded-Encrypted: i=1; AL+hErEXKlGdM4ee+2PMH0TySIEYIU+2mVAwMlbV7O4P13P0mZ/kcemEXIUn3p9Ae3pzKaYMq1CIHOemyw==@kvack.org
X-Gm-Message-State: APuU4Z8AFh6bkPtcwUDUOQPnQVBr5Q7MUobbZhfi/D5FMmPrrrBVP5Uf
	tzqyyJJM2veHeda1/vhIN1Ff07QWYnbcYsKqZUHIZKoNoXyxhPoj0l2HKos68Etn/FK1sBFAhB1
	BEXnV28bCHDSHhtAfycaX6g==
X-Received: from pfbld1.prod.google.com ([2002:a05:6a00:4f81:b0:88f:f68e:660b])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:4407:b0:89e:cfbb:e8a2 with SMTP id d2e1a72fcca58-8c8793b7dd6mr36946682b3a.4.1796179177082;
 Tue, 01 Dec 2026 18:39:37 -0800 (PST)
Date: Wed,  2 Dec 2026 02:39:15 +0000
In-Reply-To: <20261202023920.595207-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202023920.595207-9-jthoughton@google.com>
Subject: [PATCH v2 08/12] powerpc/perf: Don't read user memory without an mm
 in BHRB decoding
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
X-Stat-Signature: wedza1kig1sipt4dewu6poxrfsd8sbg1
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 895D240004
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796179178-577132
X-HE-Meta: U2FsdGVkX1/a610WF5ll/QjBU7ozknxuewbu+gAqUpPIRArWZwAMWdD2U2S9siwugG3W2MpNfam3ZDuMbe42NMVLOu4FQpjPvaNFbGEGBIy1q6N7a9gUT5ARvVtcZS29QEGNP0k8xhvIrLV7zKYL7IVBVRCQm+BdaB9OEfkTLS1t6XRv8whwNkCK9qN5ZU2pad/qXTA8PVYt4PWSEcWuH1vRV8t0d6WmtacP8z4inOJ5leTEbE442qo5tS4WtJT+fK+Dz6DBp78kHDMivum2T/4Si/CaEjFGun8kDPE2khUa8QUWQH/mrypmS7HUHHF1RwclP9r9A7wxL8Kd+R2dQfJF1x8u4VYLUEOxYgIMuIqbFK7VapPvDDzOhLqC5cSlBSnlUZK9Ucv6hP1uZOUI6P5zzhPHtBDpwpx9W90zBN3V3Z6IifntrfIMTPF6FGX1mJM3/TqRlDpPrkonEnrxeZOmfuanxKjygXmr0dsLtJCP0YEss9v1RcqTivEtsWWwS6Ej0NJ+f9aTocCujU2b0vI3+ao+DUkgI8yrIkbfcbZBoOZ3QwIz3Am4tk2D5+DjwJbqy422qJUB/sQZ1wxbClRM7iHY3epZhnjcK1VhKdhQNwur1BCJS25EWLYLKOnvE/cD+Aa/DYHPUqCINNUr+gPK/9sdFatksLh0lKTqregQ2JD47r9xu2XL7y2lX4GAfH4X3T/WD/N94UUoiVPGl2Vz1+zcqxqUPEQVwE1iVQtNCx1ZNT4vi54B71mPQJptcMmzfABmiZxHVxcjE4YFc3y5ih2ugbr+U7JgO2VSbA3N0R0nzHHMeVv8mwbmUZN17jhwDTlwGRzj06t3SZ/83V666t9scrm2gkX0w1izd5NpVvNfSzjKp2zq09ZjGBKrmKQOEhd4NLW/VAxGdQ68/EDLNeeqaOxPPuqj5QMbv9zmw5wGq7MMa9ZQ0z+jTI/YeAvaIvR1ap0G8j0T+bb
 DpEkQElC
 fSSKCsctZDzMImK17JPXDRVxSxm1+ZOlxwt6oaTDkqVWmY2hco6STcMW4HGOrDihy9M97K9ZlbEQI/EoZwkL6RTV8q2LFwI1+gJE2x3dYXQzI8vQFKtyJWDcCqI3faNhEj4zeMobXp2cAMoSIB64EYbi4eYgxrrfdssxw1o/zRY3+Pmy+thUqZTUdRFK5CKvPubUTg4rhV9cu/NhDCnm4wFpH7p7+mTKilrmrKWxw5k+ut/hsrfyg2QvsK/6RP8vcXdzrsvOrgghReNvTetNRZsJszaMqylnK5KRRm3fUTQFu+6gvyrsm3OUicw/O3Z+feQo6uPQyva4s8VFYYaZzU8apbq6U/S/A68tSUrUHqCYQbpt7SP8lxcfMwKmoNZMP6W5iKut/wPl8AytoZJv3CAw7y/1+Nj/8gIOIMPRnXMM+Y3s7KPMXEGHcVIwwhpNmlJlhpaOUhkqfTzT/7/Tn8+z/8gbKBRyESgGulEJVT0HN6zLGUOAT8qu73hElL1zUPqm4fSex85OSocqiBDrnicQrNgEAEFLCl4r7feOOPoMILXR0/d96xpGOwWg3IZJIZVBfov1FczEOf+ht+m9MdsKJ9Hb8IxxYoLVlEDWXWNHecmncdYz0867gz9Hborx7MnrKCW3UdJMjKQ1H4J4yl9+dv2TDBcoriaSuWUqd0b3u9VUd5mD4crbhQETvF/O8T2SMNrCe4v5f6lXreFPJLD5mEaUYBt85eHGoQjwuoWKPg5QYAEIPKi4bM0cBX84oGktFQTtf4nDz+L/WyrpIG9LmabayEAsJ+as8kQZSd4q2T90=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

power_pmu_bhrb_to() reads the branch instruction at a user address to
compute the branch target of a BHRB entry. It runs from the PMU
interrupt.

The BHRB is cleared when a task is scheduled in, but not when a task
exits, so between exit_mm() and its final schedule, an exiting task can
still have its own user branches in the BHRB. On ISA v3.1, which only
records user branches, they stay there for the rest of the exit; on
older processors, the kernel's own branches push them out after a
while. If a CPU-wide event with a branch stack samples the task in that
window, e.g. during exit_files() or exit_task_work(), power_pmu_bhrb_to()
reads one of those user addresses with current->mm == NULL. (The task's
own events are already gone, as perf_event_exit_task() runs before
exit_mm().)

This doesn't read another task's memory: the mm that is still loaded is
the exiting task's own, so the read either faults, if exit_mmap() has
already torn it down, or returns the right instruction, if another
thread still uses the mm. But a later patch in this series makes the
uaccess helpers warn when current->mm is NULL, and this path can be
reached by anyone allowed to open CPU-wide events (CAP_PERFMON, or a
low enough perf_event_paranoid), so it must not get there.

Check for a NULL current->mm first, and treat it like a failed read.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/powerpc/perf/core-book3s.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/powerpc/perf/core-book3s.c b/arch/powerpc/perf/core-book3s.c
index 10ded865583c..88425e40854c 100644
--- a/arch/powerpc/perf/core-book3s.c
+++ b/arch/powerpc/perf/core-book3s.c
@@ -471,6 +471,13 @@ static __u64 power_pmu_bhrb_to(u64 addr)
 		return branch_target(&instr);
 	}
 
+	/*
+	 * The PMU interrupt may hit a task without an mm, e.g. a kernel
+	 * thread, which has no user memory to read.
+	 */
+	if (!current->mm)
+		return 0;
+
 	/* Userspace: need copy instruction here then translate it */
 	if (copy_from_user_nofault(&instr, (unsigned int __user *)addr,
 			sizeof(instr)))
-- 
2.56.1.911.g883d8bcb20-goog


