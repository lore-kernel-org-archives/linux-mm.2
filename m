Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5BA6A606A69F
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 16:39:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oxByANrg
Received: by kanga.kvack.org (Postfix)
	id 7BF2B6B05C0; Wed,  9 Dec 2026 11:38:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 748616B05C1; Wed,  9 Dec 2026 11:38:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5E8F66B05C2; Wed,  9 Dec 2026 11:38:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EF4D66B05C0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:38:41 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6B37616045B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:38:41 +0000 (UTC)
X-FDA: 85525003242.27.513C019
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by imf19.hostedemail.com (Postfix) with ESMTP id A10581A0017
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:38:39 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=oxByANrg;
	spf=pass (imf19.hostedemail.com: domain of 3DoQZawoKCNsGQELRDEQLKDLLDIB.9LJIFKRU-JJHS79H.LOD@flex--jthoughton.bounces.google.com designates 209.85.216.70 as permitted sender) smtp.mailfrom=3DoQZawoKCNsGQELRDEQLKDLLDIB.9LJIFKRU-JJHS79H.LOD@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796834319;
	b=MbbZ46DQbCWlZR3shihBRXO42Ii4Karqla6rMeGNC5gbJskUsIV6Iyn8rczCG0GySeyEbE
	liOABQrQ1WFGZeGJGnkBK7A6S+U7MVbLdB9+l2O6sMZPrztmx6Z+0Z3zl8BwCFUpSgdavn
	BlYIYlou41lkFDUCLVgFn7lZSsI7nD0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796834319;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=n1thK4Gy7BTfLDbBPv/OXqln1s9pjZLLAcE+x81kDi0=;
	b=plyuKZgGpgP+gXAbNS8J2BzxiwS+vr5CACQ/L5BDz7zUGjNEJjUWa7lA44iIyyubs+EAG2
	cgaEBDgOv3hdTS2BoECEuBBs/A6sYVEYa3L94KELUVBVl2S3dX8npw/NR1ncrjXxvc0ivR
	tFXvdpd8FQfDK6r8E9x/1tfzHVvBaKA=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=oxByANrg;
	spf=pass (imf19.hostedemail.com: domain of 3DoQZawoKCNsGQELRDEQLKDLLDIB.9LJIFKRU-JJHS79H.LOD@flex--jthoughton.bounces.google.com designates 209.85.216.70 as permitted sender) smtp.mailfrom=3DoQZawoKCNsGQELRDEQLKDLLDIB.9LJIFKRU-JJHS79H.LOD@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so1646292a91.2
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 08:38:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796834318; x=1797439118; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n1thK4Gy7BTfLDbBPv/OXqln1s9pjZLLAcE+x81kDi0=;
        b=oxByANrgBjdU3AN/FdecddeneKnVFlTegBi/OSYAheyyM7SdyL6GOg0axfIUM4rmsD
         ZuMwZsiKhZjP6HHa1XVEmiDIVz6HlpAkN2+UUV1YpYHHSchdaso0J+4WAjZ9YVKUiWhO
         6VVOHSYRSkUznb18D3zKarFT6Rjt4GX5bMAzEPw/E7zZ0AbOha95YgJENwGgkfDZeZab
         A45R5XXjaajwkCE8TkIhj1YakY5c1eghb5/JQ+Z6OnKQSjqZfELt76JoL63XHyDQun+P
         ImQ+j971wlS2Kw545+eWeShw4rn+zqEjiFlxBJGBrENWbBKKSAqvTm1J/kw2yoGJbFm/
         kMdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834318; x=1797439118;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n1thK4Gy7BTfLDbBPv/OXqln1s9pjZLLAcE+x81kDi0=;
        b=LxVaF7eqBTBdohi4hrgujRhLUFcLgcc2xmEXLEx7AyvD9EvovEDHnaWjE47WjarknA
         /x+7G1ZM/DSDM3EpaH1OcvZlkw873I9G8hNx1jCEJPD9TvH3iX2QSyi3tbMuMT+1C14e
         UUVMobk53OXZjJYzprHYjmdwup0qXfBggyL01pvaZE4/EvJNMXVd7Ll2RilSJD+XM6ps
         fz0Ilr+hO5fAQf5qkdsQBGnV4mlxxooMgHwPEjnw0qtS33zxT8Bjx6/UUjMhOIriAMaT
         Fm/cRiN1tB9hXux4+Szg0OKxyWa/13IQ/bfn/S5AnsWu+HRhCE5CX3rHOMMWNyPeBlrN
         yGDw==
X-Forwarded-Encrypted: i=1; AL+hErFi/m8QktU5HXJO/YteLJq8l8Us+OwzVF0wr1WWlVloYyT9D0TMOD2onjV2WuaZW4ogDknJzSQQ3g==@kvack.org
X-Gm-Message-State: AB4q+uFgk6cMH3vk3ZpGb+zKYHGWjXkaw/d18AsElFFjocveMDMfgWPx
	k/Xvcv/SeR5aJMsbfSMbyG3qqFInVvdJJMYe0LWCpaIcQZpFLxx4bO/ZmPJkw02IkFD4BG2gTDN
	LwH46ykEvrSLh0nXtKSUf/A==
X-Received: from pjbbg17.prod.google.com ([2002:a17:90b:d91:b0:3b5:8012:67bd])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1d43:b0:3b3:b5b8:1f43 with SMTP id 98e67ed59e1d1-3b86f57a0a3mr3593279a91.62.1796834318250;
 Wed, 09 Dec 2026 08:38:38 -0800 (PST)
Date: Wed,  9 Dec 2026 16:38:23 +0000
In-Reply-To: <20261209163830.476066-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209163830.476066-4-jthoughton@google.com>
Subject: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when current->mm
 is NULL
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
	James Houghton <jthoughton@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Queue-Id: A10581A0017
X-Rspamd-Server: rspam03
X-Stat-Signature: fqsiupa3dth18g8w913axzrb99y9fmia
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796834319-342753
X-HE-Meta: U2FsdGVkX18LhB96ve0+4Q75rdXQKSwX3uv34hYQ5m2DKICScaNMPvbZML78Tt4XKvDRJ79phEIH1bWdHbDs+WQNvM3jRUa/0WpfK3ISoBSPYZ6N7bqjUAO6AjtRATpWG8CuorvG1wgRf084N5zk39UraclnkZoRqvnhfgz1jXqOy+TD9s/bGAoA6h311lgs0KgczE+NBwRwPBwdthtp1e6t1tf4c3cQj9xSdVxT55wp0veL3UiR5K0upeDy/AVShsrY6071yOPBhoyE0sfacFOOuYNfIcTMykpfPPyLAWbXEG7OW/YFs5KPy/Mgf703tHmCfh6bNn6Dc5pGYbj/UWAki+F+uuGWmFGbKyZZpuRe1ibbSxHjPjFY2P/cYX+ePtnBFET7eOczSZfsL4nubGQHLIdS6OeNTkEiKhphFBkDx/uZtcR+NZDbArSEeBvQa4Pkzuo1sK+QvuqprsTzBGvP4qfkMmJ8OJTQ4ATclwqTmK7MZjyBNHPaAY2cA1DSS8TLC0c4+mI0HCLFmvymqKQX4/aQtmJ+EI7m9+Dd/Upv5U4UOM/4uYMMEQ7nNhqsR8w8aeJODv8E8zXHrNTH1RqpFdFdeiEAnYceOSZCY8KQzopXnfnmrLRBjEwH+FydXOXQLH/FEDOuxxiBWjDylP4R9uFxPftuwnQUOuc+fJePTonxmJr36cWD6iSxBUq5+rWpcCiI8np9CEVtjvwtcHTsqZUNkXJMY3W2JcM6q6HBYJ5vBDG5H0A0eKW8NTm/u2hi0ShxUtshbR8pPaXODYLMcz3M4tonbO2jlkoszze7D9rzfDC2UBnJfEwW84lDSAvWAPGI4HD+w55bNsKx8yhh4rkFpJFTZOK9toP1bBYEkxXZACwe5ztrwRlEEOcXRhxR4KVH7NrGrgLknFxW4HjucSML2l8ThldxVaUJvjneUEo02q4AOkuY7gEx8OVsVlSMY/rOa+u6Eb0BcYl
 TbQq0Eui
 EFBgmvOvTSJh1ZvK2Bugw2HTrSGV4r7DkZnmxxa9DK7Mo53ZG2Jxjybe2IgQ/+mJXPib2lHTCdS1TxH+L+qCUJzcqcAjyxcLaGZe2WiMxmlfOML1FSg64Uy5tP0qPq2l/OxQBdZ0OVQNGITme7S0g3FDBA3c0oCvwiiQNOWuyWYxCRX3xi8CoWOBO2IY38nXothtFRoE1worJfutk7blRJV415fYyrp6kZRJm91h74Tny6CpIqGECn7w4akaOeuSV1iJBe44fRXuxEGHSGdhDf7m7iydeNhGBhL+HJoHog2dU+bQ9KxLEXBZOpPPWg1gzcMRbUn3oeaLk6x9BPGlFtIizvewlFZvX+cq/TwiLIiRkX59+TVwJ1lVRssivXOXO2is7cGWYG5gNPRUCfnJ63hjxg/RmjgaYPBVS9chNP6hS3ZXDpsh4OsbzrXAOCU/CyQfALi91I9QXasbV5tykE0wx3SWqxVnXdith/C/aJE+mquHezxX/raf3dIZVUwLFPsIVrVC3/LaqKrVvTodcRdNco/Q2mQKRMkPbmOOATiISE1Tczl+8/WTc9w3QGdvVESMw8tXecHIUg8kgV9MStDs5ZhSV54cqMmtL0ym46TA3sOS5xd1nAJ7trb0sO7FXOG/PWz7pt3ATzG0cc9lp4WG7bHtHpvcv0HAQlKZLrHP9BdnQAkm1SJwW38LrKJIFAyiDzwNw3HDmiXkn71IHQ9FkykVuMu9OFxA1Jgis0YqwdiE2ApA6OBJ8A8dSnB6VEMBVHNf1QQuS/YCu/FmpC8cyOpKgbVjcU53p4sguAp4/ju9kOGhJOHKR9s6Ks/lZg47r1KlUNENn7fC0m5cJKYKikE+oDYTJ3JaMU2C0H6g43T0r3KIPLWYSiqcXlJuSwLX8CsafsSEC8ys=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sleepable BPF programs can run on behalf of a kernel thread, or of a
task that has already gone through exit_mm(). For example, bpf_wq
callbacks always run from a kworker, bpf_task_work callbacks queued late
enough run from exit_task_work(), lsm.s programs may be attached to
hooks reached from kernel threads or from exit_task_work() (e.g.
bpf_lsm_inode_free_security() when the final __fput() of an unlinked
file runs from delayed_fput() or from exit_task_work(), or
bpf_lsm_bprm_check_security() during a usermode helper's
kernel_execve()), and fentry.s programs may be attached to
error-injectable functions called from kernel threads (e.g.
btrfs_should_cancel_balance() from the btrfs-balance kthread).

In such contexts, bpf_copy_from_user(), bpf_copy_from_user_str() and
bpf_copy_from_user{,_str}_dynptr() (when reading from the current task)
call copy_from_user() or strncpy_from_user() without an mm. That access
does not reliably fail: the user half of the address space belongs to
whatever mm happens to be lazily loaded, if any, so the program may read
another task's memory.

As there is no user memory to read from in this case, fail with -EFAULT
without attempting the access.

Fixes: 07be4c4a3e7a ("bpf: Add bpf_copy_from_user() helper.")
Fixes: 65ab5ac4df01 ("bpf: Add bpf_copy_from_user_str kfunc")
Fixes: a498ee7576de ("bpf: Implement dynptr copy kfuncs")
Cc: stable@vger.kernel.org
Reviewed-by: Arnd Bergmann <arnd@arndb.de>
Signed-off-by: James Houghton <jthoughton@google.com>
---
Tested with a small bpf_wq reproducer: a SEC("syscall") program arms a
bpf_wq whose callback (which runs in a kworker) calls
bpf_copy_from_user() on an address in the loader. With the uaccess check
from later in this series but without this patch, that triggers the new
WARN from bpf_copy_from_user(); with this patch, the helper returns
-EFAULT without warning. I can turn this into a selftest under
tools/testing/selftests/bpf if that's useful.
---
 kernel/bpf/helpers.c     | 11 +++++++++--
 kernel/trace/bpf_trace.c |  4 ++++
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index cebf9d8dfe36..35f59fe203d8 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -660,7 +660,11 @@ const struct bpf_func_proto bpf_event_output_data_proto =  {
 BPF_CALL_3(bpf_copy_from_user, void *, dst, u32, size,
 	   const void __user *, user_ptr)
 {
-	int ret = copy_from_user(dst, user_ptr, size);
+	int ret = -EFAULT;
+
+	/* Sleepable programs may run without an mm, e.g. on kernel threads. */
+	if (likely(current->mm))
+		ret = copy_from_user(dst, user_ptr, size);
 
 	if (unlikely(ret)) {
 		memset(dst, 0, size);
@@ -3726,7 +3730,10 @@ __bpf_kfunc int bpf_copy_from_user_str(void *dst, u32 dst__sz, const void __user
 	if (unlikely(!dst__sz))
 		return 0;
 
-	ret = strncpy_from_user(dst, unsafe_ptr__ign, dst__sz - 1);
+	if (unlikely(!current->mm))
+		ret = -EFAULT;
+	else
+		ret = strncpy_from_user(dst, unsafe_ptr__ign, dst__sz - 1);
 	if (ret < 0) {
 		if (flags & BPF_F_PAD_ZEROS)
 			memset((char *)dst, 0, dst__sz);
diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 19e6b51bb2f0..0279169a37af 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -3594,6 +3594,8 @@ static __always_inline int copy_user_data_sleepable(void *dst, const void *unsaf
 	int ret;
 
 	if (!tsk) { /* Read from the current task */
+		if (unlikely(!current->mm))
+			return -EFAULT;
 		ret = copy_from_user(dst, (const void __user *)unsafe_src, size);
 		if (ret)
 			return -EFAULT;
@@ -3628,6 +3630,8 @@ static __always_inline int copy_user_str_sleepable(void *dst, const void *unsafe
 
 	if (tsk) {
 		ret = copy_remote_vm_str(tsk, (unsigned long)unsafe_src, dst, size, 0);
+	} else if (unlikely(!current->mm)) {
+		ret = -EFAULT;
 	} else {
 		ret = strncpy_from_user(dst, (const void __user *)unsafe_src, size - 1);
 		/* strncpy_from_user does not guarantee NUL termination */
-- 
2.56.1.987.g2ec0ab4260-goog


