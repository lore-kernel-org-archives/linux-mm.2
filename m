Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C9FA4606A334
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 16:39:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JoE/og67
Received: by kanga.kvack.org (Postfix)
	id 6FBA66B05C3; Wed,  9 Dec 2026 11:38:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6ABD26B05C4; Wed,  9 Dec 2026 11:38:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4D84A6B05C5; Wed,  9 Dec 2026 11:38:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 24DCA6B05C3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:38:49 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id AD1F81C3BAB
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:38:48 +0000 (UTC)
X-FDA: 85525003536.15.C048AE5
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by imf01.hostedemail.com (Postfix) with ESMTP id CC28D4000A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:38:46 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="JoE/og67";
	spf=pass (imf01.hostedemail.com: domain of 3FYQZawoKCOINXLSYKLXSRKSSKPI.GSQPMRYb-QQOZEGO.SVK@flex--jthoughton.bounces.google.com designates 209.85.214.199 as permitted sender) smtp.mailfrom=3FYQZawoKCOINXLSYKLXSRKSSKPI.GSQPMRYb-QQOZEGO.SVK@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796834326;
	b=vDeazwm2/xay3SqCVntQDVBZtt+ZKSgonHXDn7GB4dDD1qmB9LiRV8Y4bUQ8I2zqimzH9K
	3dWVyxhAjsL8krbs+d7u7yluKSzgnU56L1vr57xOOqmu4F/u1BH3SoXchFUdmcbfaESe/4
	x0QtjwMgJkVaw/H7w4xWtmWjmJdrBas=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796834326;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ng0qu6Bagiy5jMZMzDXvwAZ0oGECCj9jWm+KuL9mgDY=;
	b=RfgYTvxU3gbm9tcMfjyjBNSE+fqXEG4yQyYw1gycWR4d77FHDyziQd//Co5V5P41zvZZQO
	xHiDV9roXzZ7HiGj7DXeTMzVeYKdUDRADMOb3f0LY1FEK0+4SBWRvxRA6wCDeob8+86Lik
	a5gOZAcW1GnEF+y12QgcpV+UBrrWx/8=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="JoE/og67";
	spf=pass (imf01.hostedemail.com: domain of 3FYQZawoKCOINXLSYKLXSRKSSKPI.GSQPMRYb-QQOZEGO.SVK@flex--jthoughton.bounces.google.com designates 209.85.214.199 as permitted sender) smtp.mailfrom=3FYQZawoKCOINXLSYKLXSRKSSKPI.GSQPMRYb-QQOZEGO.SVK@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f04004edf1so7770115ad.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 08:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796834326; x=1797439126; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ng0qu6Bagiy5jMZMzDXvwAZ0oGECCj9jWm+KuL9mgDY=;
        b=JoE/og67vuTwNpq1Hgiy46Wsb2nTqBpGgZ4B/+3CvrbuL4kvufmyrh6pFyTUTxTz+i
         kt39nWOLMy0CbRV9/fpK1spP9PIeN0V1xuAizEsejfzOqjWaB98G7BKFeB9kgJ/YnQHE
         CaIHMV0Q73wtJPJzIqFJCs2p1naw5ZOKniWZhDmIT+q7lODR0PhPkwCNyhtbWU3w/T/K
         5MKWCltmb9c4beetx4kVHT0+F+exMQVTZzfb31JtuZc2/FTypX4JUP9NuDy/8Tq1Jpoo
         8iJXwtP7/H/x6sRI/kEbzWanLWXC3HK1ccQMCbJoe4MlA39qLh3+L9C6ESPTgg3KPQiT
         zvJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834326; x=1797439126;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ng0qu6Bagiy5jMZMzDXvwAZ0oGECCj9jWm+KuL9mgDY=;
        b=L8UTQKkXAsKk/7K4qi3DUwOfoNudiSlB1rNbzzqeCEpaIAav0NwxOF/G5HJZg73KoA
         Qwd3WsrogsD4qb6EKol+G7GThtT0mJ2tuFuf9/p5/wl3YghsZdbgXh5sCFk83V6d+XIV
         HqoL7D2AG2QhvMHYZZAQx90UaT+WvMvQWxyPEw2wQK4sK4TIG1ro/6nNWVWQ5WC5gXaT
         Ug5DDwaO0+xFsLwlmkWgv/iT/xZEsdbKfnkNyzW/nkzqHUgzAZyJRa9ShCbdATWyzW1N
         3LNInvINbMn8YuFnZHTjw8ursKk3BKIhs4xkUNcTpJlciETzJTRpjAWj/ly6INT5UOm/
         IuMQ==
X-Forwarded-Encrypted: i=1; AL+hErGUPxAA4NUB/ONsOr6zowG0mRO1xozd6JEj8P5/rhMpJ2x1eCW+V0oWUt6v1L/TWzuUieeULJ482Q==@kvack.org
X-Gm-Message-State: AB4q+uGEu9NsSsl+5memqMNOfL9tlLsMGTiiSvrqH20k6hfOQxUEdWrU
	1Kc/U+eDBW53w+8RtKig6Mu+dVa+0hukHfGggBmChFZYtoQexfAUw309GDGGo+zxNGvXTFazM0F
	dHkN7p2uDu+gAE/oaV6PFmQ==
X-Received: from plnw8.prod.google.com ([2002:a17:902:da48:b0:2e9:84f0:65ba])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:ce10:b0:2f1:8fcd:80eb with SMTP id d9443c01a7336-2f42c34fce1mr34660905ad.8.1796834325430;
 Wed, 09 Dec 2026 08:38:45 -0800 (PST)
Date: Wed,  9 Dec 2026 16:38:27 +0000
In-Reply-To: <20261209163830.476066-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209163830.476066-8-jthoughton@google.com>
Subject: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when
 current->mm is NULL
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
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: CC28D4000A
X-Stat-Signature: nmzsfpd1szd6xhx98j6mb7aebtsupxq6
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796834326-649008
X-HE-Meta: U2FsdGVkX1+b6JqGO3VXuRoxHzn6zvLb6tq91+9KjxMwf3aGsRFe9BjaIQYKYFBzd5qud3MCpSahnU7id8tTwrYPSkvYnxdr8vh8jsj/lwoCRz4CK3t3PNfEKZm573FNQ0oUr+QEe9u4orJO8VTKz4Sm97KR/KlGsQbzMQbSXq7F0z3F8IfOXPOzei8Si/69ljKiGuKadyruJFlY7JFmHq0zPDerEmEt5kEPsW+15jTXhCHj1CRRSBmAGfYCeb/ffTeD3tR1RZtDvhB+bpB7yuBAs4nr33oI5AWrWgQduzKbuMZTQhbZauYU64hUQnSFUIG+7d81bawDX4plpGhkriDn7u25d4KSrEo5jtp6TiMVccmyorEuc9lFuLxHQoBC45nuvqyhclwnBtLWS4upV2bDx+7zCjsSZifVz4RbkO+rd+lkm+OO4A1BgBN/TtmMQo53rWkB0cSfe/EcvzOQ5vBXnFDnwllGxs9T6VQY5VrV51i5z2VCPcy7mhOUyxz0SMfA3Dx7milEzD6WJdOGyPnoCfzm9+pXLXZpuxM6juXVzOTJ7082Ku3QxO/Q6ezlaJeUW1lVmT1HFfIzJrDl6dsRqj+4zuA8TabNxYwjX5wY+UbYjwMLED3FrxFDSeQfY37KkqW7FD6pS+nTmbkGLw4/6NdxjxWHSmieeKTlLKmk3anDB6xwdLk7K28CrFtkgzb/jcfEF/TekOGDT9M/d+WL15Lppem+/Et0Tzk5ifFYlVCzNsaHWW9fsWFnIMR2wKQIA9KygD1wVOyqFtoHvP2LP9N8zQ5CRy5c0YFdUUYVhtMHLh4Y4zEWQoIcDQT7xXtzByavKM8sSqk9JOxp6QvWT48EPX+SYcoOtRyFpQijD2wbvKVs0421mjqYQTHcZ1wiR7+3NkhVQfI4mi2BC44OULZyWQ8wVHaaAbxMIEXrqus9E19fJRdvpMhBA1KG4tON+85jWjG47Ci1P5w
 cdDxl0Xr
 IET2H7z+I18nktYH6OUIn96PCn2Sfhl7NeyvZA9XdQtXWvpr14N2wJjl4uG+m0f/Sdy+hqlCmXjegaIKkBNmICkOg2L0Yu9ScZehsU621K/JXGJbo/Wk/Lp7yosU0iCTmI+BUfYgT/VOFJi/OxMcy2QxiElBNPBk2vatNf1y4LX7rmYzkz0X2jR1b8EX9lY9TZz5UJvTxlYlKuX4jx/TOhmxRz0U/Hm6mkZr5D0wBjIDjPnoDmbXir3CIzUD6rpqUaNAOWzWo6zMrDWp2n5Iswu4h1fC07Qbr10Ay1wgTOJLYUKSdlzNJTPf0Q+kUPysAj4GpySLIrSpl0/6N+zwS9JNuMl90HNkVof4FZookJZCQXqW4qS27Ov1acFR0RA6E3KEgx7/DBlMmGrsifw8ww3fWTvu3YcuCeZpLyXRfI8LiHzYSsjyVQRjAo6MDLqhfQCsUQxSUJLZnOSpFdl/69xJf74jTuKL1EgdRxk/OcB8No1xIao7vxStxqRpKTw8vf5i2QF0a0/hNTgVLHD26PWBjtm3OVhBcb2mhvBZvTPIypqmED9BBf4vGXi/57iBJI0Xe5hLhhnq/TwqrM1FUvstcKomsHPQQM775e+XudMtDqYVCa9wAjLbsc96xUTZVuvo2a6k+tG0Pfd95YbgfYCYvdO/rRRk8zK5KGdB4fJ+fVrZkNAkMEoLOKA2bIwStUq9FR3p+eMIimtLRCa20p96qtHVXidlwaa3G+viSDxWLDUQluHJ98N5/hr2fpMkyOLAevW+no6otOudXndOMANfil5vWtEa/lUEi7nZK8wZerKP2fXSZxl2N/8QiIDoyIBHAuFkOQlDdf5z1cw0voG2+ZseTsC70a8xSjRB4An5A1PHgDO6Zjsuijg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Accessing user memory from a task that has no mm is always a bug. This
can happen from a kernel thread that is not using kthread_use_mm(), or
from a task that has already gone through exit_mm() (e.g. when the last
reference to a file is dropped from task_work at exit). KVM has had
bugs of exactly this kind, and other drivers may have them too.

Such an access does not reliably fail. The user portion of the address
space belongs to whatever mm happens to be lazily loaded, if any. If
the access faults, the fault handler refuses to handle it and the copy
fails, but if the page is already mapped, the copy silently reads or
writes another task's memory.

Add uaccess_without_mm(), which warns and returns true when current->mm
is NULL, and uaccess_should_fail(), which combines it with the existing
should_fail_usercopy() fault injection check. Use uaccess_should_fail()
in place of every should_fail_usercopy() call in the user copy helpers.
The copy is then refused as if it had failed, so no access to user
memory takes place.

This covers copy_{to,from}_user() on all architectures, including with
masked user access, the user-backed iov_iter copies and
strncpy_from_user(). It also covers the unchecked
__copy_{to,from}_user() and __copy_to_user_inatomic(), which rely on an
access_ok() done beforehand, possibly from a different context: e.g.
KVM checks a guest's memory slots when they are set up, and then
accesses them from whichever task happens to run the vCPU, or to tear
down the VM.

__copy_from_user_inatomic() never called should_fail_usercopy(), so only
add the NULL mm check there, rather than start injecting failures that
some of its callers don't expect, e.g. __wp_page_copy_user() warns if
the copy fails twice.

These checks are only added where a whole copy is done anyway, so they
don't affect the cost of access_ok(), get_user()/put_user() or masked
user accesses.

The user nofault helpers fail quietly without an mm (see the previous
patch), before getting to these checks, and the generic user stack
unwinding entry points (perf_callchain(), get_perf_callchain() and
stack_trace_save_user()) only unwind the user stack of a user task with
an mm, so neither is affected. copy_to_user_iter_nofault() keeps calling
should_fail_usercopy() for the same reason.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 include/linux/uaccess.h | 41 ++++++++++++++++++++++++++++++++++++-----
 lib/iov_iter.c          |  4 ++--
 lib/strncpy_from_user.c |  2 +-
 3 files changed, 39 insertions(+), 8 deletions(-)

diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
index 67cdb0a4f583..067f919e4732 100644
--- a/include/linux/uaccess.h
+++ b/include/linux/uaccess.h
@@ -9,6 +9,35 @@
 #include <linux/nospec.h>
 #include <linux/sched.h>
 #include <linux/ucopysize.h>
+/*
+ * Return true, and warn, if the current task has no mm, in which case user
+ * memory must not be accessed.
+ *
+ * Accessing user memory without an mm (e.g. from a kernel thread that is not
+ * using kthread_use_mm(), or from a task that has already gone through
+ * exit_mm()) is always a bug: the user portion of the address space belongs to
+ * whatever mm happens to be lazily loaded, if any, so the access could
+ * silently hit another task's memory.
+ *
+ * Note that this only catches a missing mm. It cannot catch a valid mm that
+ * isn't the one the caller expects, e.g. when a file's release or ioctl
+ * handlers run in a different process than the one that created it. Code
+ * that keeps user addresses belonging to a specific mm must check
+ * current->mm against that mm itself (see e.g. KVM's kvm->mm checks).
+ */
+static __always_inline bool uaccess_without_mm(void)
+{
+	return WARN_ON_ONCE(!current->mm);
+}
+
+/*
+ * Return true if a user copy must not be attempted, either because the
+ * current task has no mm, or because a failure is being injected.
+ */
+static __always_inline bool uaccess_should_fail(void)
+{
+	return uaccess_without_mm() || should_fail_usercopy();
+}
 
 #include <asm/uaccess.h>
 
@@ -100,6 +129,8 @@ __copy_from_user_inatomic(void *to, const void __user *from, unsigned long n)
 {
 	unsigned long res;
 
+	if (uaccess_without_mm())
+		return n;
 	instrument_copy_from_user_before(to, from, n);
 	check_object_size(to, n, false);
 	res = raw_copy_from_user(to, from, n);
@@ -114,7 +145,7 @@ __copy_from_user(void *to, const void __user *from, unsigned long n)
 
 	might_fault();
 	instrument_copy_from_user_before(to, from, n);
-	if (should_fail_usercopy())
+	if (uaccess_should_fail())
 		return n;
 	check_object_size(to, n, false);
 	res = raw_copy_from_user(to, from, n);
@@ -138,7 +169,7 @@ __copy_from_user(void *to, const void __user *from, unsigned long n)
 static __always_inline __must_check unsigned long
 __copy_to_user_inatomic(void __user *to, const void *from, unsigned long n)
 {
-	if (should_fail_usercopy())
+	if (uaccess_should_fail())
 		return n;
 	instrument_copy_to_user(to, from, n);
 	check_object_size(from, n, true);
@@ -149,7 +180,7 @@ static __always_inline __must_check unsigned long
 __copy_to_user(void __user *to, const void *from, unsigned long n)
 {
 	might_fault();
-	if (should_fail_usercopy())
+	if (uaccess_should_fail())
 		return n;
 	instrument_copy_to_user(to, from, n);
 	check_object_size(from, n, true);
@@ -167,7 +198,7 @@ _inline_copy_from_user(void *to, const void __user *from, unsigned long n)
 {
 	unsigned long res = n;
 	might_fault();
-	if (should_fail_usercopy())
+	if (uaccess_should_fail())
 		goto fail;
 	if (can_do_masked_user_access())
 		from = mask_user_address(from);
@@ -195,7 +226,7 @@ static inline __must_check unsigned long
 _inline_copy_to_user(void __user *to, const void *from, unsigned long n)
 {
 	might_fault();
-	if (should_fail_usercopy())
+	if (uaccess_should_fail())
 		return n;
 	if (access_ok(to, n)) {
 		instrument_copy_to_user(to, from, n);
diff --git a/lib/iov_iter.c b/lib/iov_iter.c
index af005ef5cb82..61055cce3f42 100644
--- a/lib/iov_iter.c
+++ b/lib/iov_iter.c
@@ -17,7 +17,7 @@ static __always_inline
 size_t copy_to_user_iter(void __user *iter_to, size_t progress,
 			 size_t len, void *from, void *priv2)
 {
-	if (should_fail_usercopy())
+	if (uaccess_should_fail())
 		return len;
 	if (access_ok(iter_to, len)) {
 		from += progress;
@@ -47,7 +47,7 @@ size_t copy_from_user_iter(void __user *iter_from, size_t progress,
 {
 	size_t res = len;
 
-	if (should_fail_usercopy())
+	if (uaccess_should_fail())
 		return len;
 	if (can_do_masked_user_access()) {
 		iter_from = mask_user_address(iter_from);
diff --git a/lib/strncpy_from_user.c b/lib/strncpy_from_user.c
index 5bb752ff7c61..565b3125e752 100644
--- a/lib/strncpy_from_user.c
+++ b/lib/strncpy_from_user.c
@@ -115,7 +115,7 @@ long strncpy_from_user(char *dst, const char __user *src, long count)
 	unsigned long max_addr, src_addr;
 
 	might_fault();
-	if (should_fail_usercopy())
+	if (uaccess_should_fail())
 		return -EFAULT;
 	if (unlikely(count <= 0))
 		return 0;
-- 
2.56.1.987.g2ec0ab4260-goog


