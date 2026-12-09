Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3F33F606A335
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 16:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CYfZJnzk
Received: by kanga.kvack.org (Postfix)
	id D64B16B05C4; Wed,  9 Dec 2026 11:38:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D15386B05C5; Wed,  9 Dec 2026 11:38:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BDCC46B05C6; Wed,  9 Dec 2026 11:38:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 385CD6B05C4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:38:51 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id B2CB81C36A1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:38:45 +0000 (UTC)
X-FDA: 85525003410.09.D53F82F
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by imf17.hostedemail.com (Postfix) with ESMTP id F1DB940007
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:38:43 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=CYfZJnzk;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf17.hostedemail.com: domain of 3EoQZawoKCN8KUIPVHIUPOHPPHMF.DPNMJOVY-NNLWBDL.PSH@flex--jthoughton.bounces.google.com designates 209.85.214.197 as permitted sender) smtp.mailfrom=3EoQZawoKCN8KUIPVHIUPOHPPHMF.DPNMJOVY-NNLWBDL.PSH@flex--jthoughton.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796834324;
	b=ZLhj6YN5HsJcxU+AH9w1UU80VgPYzjtS6WuUCoiF31joJVDIh+0xxTXwyCai6Y0a+Ty758
	tSq0S9Gf68YFYI4KzKf8S2fwRXiBCDGk3Ptr0qd6lyKUWTt705wgxlzL1oo7Y/jpWiGNZt
	Qa71b7yDxpKEBvGN4NzsJDjcPWb7G3c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796834324;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ECQF7PTdQ5IMqpZzKO9Wr4d57QlbJ/QN8fXFphfrxk0=;
	b=gogtBJTIenBrd3TQiI9uMek1gCPRHQlgT/yDmOe1K7fvxILGb2TVDBHCpl0Ap9PCUQoV1V
	hb34303jmV96psFAVm9tY2lBRDyM5NcDJAp0W0Cp9ZTpyuZu7P8veHyWoX1tQMkm42+ztw
	Z+MNbxV0jAE/c6gKBuZVtdAm+uxH6Os=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=CYfZJnzk;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf17.hostedemail.com: domain of 3EoQZawoKCN8KUIPVHIUPOHPPHMF.DPNMJOVY-NNLWBDL.PSH@flex--jthoughton.bounces.google.com designates 209.85.214.197 as permitted sender) smtp.mailfrom=3EoQZawoKCN8KUIPVHIUPOHPPHMF.DPNMJOVY-NNLWBDL.PSH@flex--jthoughton.bounces.google.com
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f04053e460so9791635ad.2
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 08:38:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796834323; x=1797439123; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ECQF7PTdQ5IMqpZzKO9Wr4d57QlbJ/QN8fXFphfrxk0=;
        b=CYfZJnzkepeHpZ/FP+rYH6kdJXE5vYkS3AUGNQWM4PK/z1zxYefd1pD5WLe3prtcEc
         zBW9vr6uAtK4sxoa72x8kFiipLX1ZH17Ttuz6YDxEKgvLj1CqQ5cJFuFXcWZywjiNd50
         JrWtmzeQZaq7Ris4NOzgA1q68FtRhV4aNfeL15fgrtB68ddsdFoydFLyCrGNmJdoTdRW
         oy+2pc7fXWtOd4w0Q9zZnGYd73nD+7HF0+jFOKng6jK4rFeJyWKuBn0vWxVHTZAy6waN
         smeMrvDWazuC951KiwnBT+kOpiDGHZ3bBChkKQWdXNojSbBBuW4kGTT2coDG/xwBWEsx
         qqHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834323; x=1797439123;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ECQF7PTdQ5IMqpZzKO9Wr4d57QlbJ/QN8fXFphfrxk0=;
        b=POv7xB35ip7SR2tnyzwUB9gHdyrBWXADC9V2bidHV13OJs71G7GhhXiqNON9ZGmiNz
         D3IsTk6aqgAOojZqLi+Q7+itt2R/Xdc1YYikOTzFSr8rXPWbU2Dnsq7htg87OcBkcmIV
         fSLQ1UwkvcaJ6Lle77r0cJQFRKb83wYxggmQZAAxhBAPZ5dEq2vRiESktEQDiwWfTRF3
         YUcllcd3432UveqCQbixh75eUZNEGsYaHdOkMyYfaA8qTNEt13UsvjJzVLHAZZWN0in0
         HdGbGEmhf7KbVE85tiLJe0Qjls449QxhagNY4xGuijixjP83jOJlkUKzabXBvQml/HGm
         9wyQ==
X-Forwarded-Encrypted: i=1; AL+hErFTIjdkG0gz+jUY6u8brJ1195oJgK5pLd5JqqqkEClwvS9q9OkxZ+epkLDXnKdUOtFqcTjcdnQjyQ==@kvack.org
X-Gm-Message-State: AB4q+uGnwCJR+yXDrTyHLokB0eoeNusUjwXMMW8tYXxDg0kjWjUz/po4
	qF23uS2OaVsVSkYJwhX2j9IUPSV2RaZso3NrfairDyBt3PZfKm8MSVSM/zfJoCMECENo0A9mPpu
	RYG+GF2kxZKKhNUs9uTfi4g==
X-Received: from plpn24.prod.google.com ([2002:a17:902:9698:b0:2e8:bfd5:b889])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:1585:b0:2f0:943:118c with SMTP id d9443c01a7336-2f42c577074mr31566135ad.25.1796834322652;
 Wed, 09 Dec 2026 08:38:42 -0800 (PST)
Date: Wed,  9 Dec 2026 16:38:26 +0000
In-Reply-To: <20261209163830.476066-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209163830.476066-7-jthoughton@google.com>
Subject: [PATCH v3 6/9] uaccess: Fail user nofault helpers quietly when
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
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: y7m8ofgb5r1edacb84nio9ybytodp7oj
X-Rspamd-Queue-Id: F1DB940007
X-HE-Tag: 1796834323-256787
X-HE-Meta: U2FsdGVkX1/SVxZUcNuPvgwaC4gGU/CN6+X4dZngffEvtdXLo0dChySL7zx4xtPcbxUrkkD1rXnaBCwEt5z9HvxLfPA1FJPDTOchGFyIMs5tM1gRZjLfq7f04KVMPVPiit+Mz0gE1Tf/uKMhyOkafQYiUgtjqGbUrdiqcgZNqMalrMpXLghHmLUWfOX0Vk7emwZVF6VTIfByMrGVXiLhy+zNTgx18OIUmhO14CWVA8iBfrLl2R4OYrujCbBowLPmBHEmF9G3wHa7HRcdrG5khnehwBQp24X9VYQdWrxiPpkfXu6D+wbVWqGKlzRB75YrdaQY7yKsJm0YB/YZgwhY4fcehEDejRbwdvg5PUdAYJ03SgCD3/4k13vccGwkyyifIwktgSW53Ii1UXvU1UkllG2954TsSKQd8AIiyEe3ejokFe2g1JSCahmay2Hv44MVfP74MQpT2na0LPO2/p1o22hvkhfatWIpPHpxgt9bFSRVDMQhl4ooLP4kCJEHHu7Rjk/d5z7bw7ibV2327MHsbSiZ1c7hTZZ9w0PcxHte52jx3awXErwwHd0EYXcwNgK9Sr8P1ICWE5g+/3OakxKEfPWr9fHUwpxU52Ul4wxRkLPbucqtismGrY8KYJhSiZG+YSrReSMuTICjp3wef18c3b+njjuacpUMqZgkH7hxyubG6+OMFt55jMQ1MzioVLen1FnD27vNNciE7gtlQYR/m/HFDv9iEf9TpY/15qr9BLecs4qBmdAUu0CdCWWJJcUnEnDdymqzlCamt2WxgHCZeucG0ok+yc2YdqLTVIhjyX+p3srKGD/pnrPz13sUTPflHvB25TKWakMA8MTL6Z+eOy4Uy5qlPzj0NHbyfyEf32LAo70X1SmQLHjSaPyAD7Tkh7bL/prGA+z7Rj5kN6oBaV36K2QoY5gn79nWDu0UAkZ1DRW2VpkT5pHrpSJsaGnPySJYTudRUZ+kyuNWXai
 FtesK7ys
 ccYR0Nozj0vPwr7SgsjWQQfAYaaNWxSy+Jv+c2C0fWopv1ysgiSEtG+dThqbAX7yP6qL2G7h8dY8Qd/ITxcNmGqTtG3gwbhQE1hXzxABckh6iihyVOEZLDqu1/2xHZgQ7bXzbSY8hlCvvUS21ggzKxLCADamTAIuGwiOYgdBUta6e7uqDDdUmWeeoouyJ2WO/MvYL/enWbo+cZkVUVNa9Jzj6hKnRksEQgckNVLrhkKPchS/ujaOcRSI1PCCVzYGRsBTDjhANanIUWcfmnIGE1p/mxir0kJlBmuyMj/DqrnRVlNokqMlA+X4SkbDeL1x+kdjDjgyLuwH9CYMS7C6hObORRCOdHGsloBO6LDL7HU1r+VvbFxqXtvJQr+suEZV5CTDoC2MjNCmYqWJt2D9JCpRp0xOnjy/uRvsjDvUScL/W6MxHNo2e6yRObT53n0/tEIeAIwdNncgR7V5SluxtiYNG1poTt7WBar4wr5z5K1sqvUg3a9ndENZTusdx8rmrUz0R+KWHM5+0MicpYWYH3RPndWoZU3rN5PdGdt9MBLWIj8fMhaoUT7PJ8tsv9IgjofGTvplJQgNgFryCnzVkoJYqq+WdENXkR6Dd4RP/rA7rIosCKTfVhoLYO77W2voklgmnq/cOWZDq9JgeCgsMddyUu6Q87vtezQetRAYMYUSpHGNQD9Uq1ovKL4hvzzjIFuzCnOILI9QNiAxyeGYF/vqipC1zrAyTs5tOV1PBlfq7oLjrpNytDpDO1ReAufDOqILpmH2kkvXKoGrdt65Tlikdufzjhw6azkEHPZUvJQFflravBWsVFeTdqq4hBRyZJfquRWMrfEiv61hcoT9Z47PeBJXDDX9gPl+8FFhZwBYfGeILCvG4+cgpJyxQjUXAI0lr0NrTEVZyO6HyHsnfEduGH+7+/9GuqX6h
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The user nofault helpers (copy_{from,to}_user_nofault(),
strncpy_from_user_nofault() and strnlen_user_nofault()) are meant to be
callable from any context, e.g. from BPF programs, probes, trace event
filters or perf, which may run on behalf of a kernel thread or of a task
that has already gone through exit_mm(). In such a context, there is no
user memory to access, and the right answer is simply to fail.

The next patches make the uaccess helpers they use refuse, and warn
about, any user access from a task without an mm. Without this patch,
e.g. bpf_probe_read_user_str() from a BPF program attached to a
function called by a kernel thread would trip the new warning in
strncpy_from_user().

Check for a NULL current->mm up front in these helpers, and fail without
warning and without attempting the access. Doing it here, rather than in
each caller that may run in any context, keeps the rule simple: the
nofault helpers are safe to call from any context.

On x86, copy_from_user_nofault() was already refusing such accesses, as
nmi_uaccess_okay() returns false when current->mm is not the loaded mm.

Some callers only use the nofault helpers because they can't take page
faults, and always run with an mm, so a NULL mm there would be a bug
that this now hides instead of warning about. They still can't access
another task's memory, and none of them can see a NULL mm in practice:

 - btrfs's tree search ioctl, and vread_iter() through
   copy_page_to_iter_nofault(), run in process context.
 - KVM's steal time update already returns early when current->mm is
   not the VM's mm.
 - riscv's and powerpc's dumping of user instructions on faults, and the
   Freescale PCI machine check handler, only access user memory when
   the faulting context is in user mode.
 - The architectures' perf_callchain_user(), e.g. powerpc's, which is
   only called by get_perf_callchain(), and only for a user task with
   an mm.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 mm/maccess.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/mm/maccess.c b/mm/maccess.c
index 486559d68858..b84d279c2f86 100644
--- a/mm/maccess.c
+++ b/mm/maccess.c
@@ -116,11 +116,22 @@ long strncpy_from_kernel_nofault(char *dst, const void *unsafe_addr, long count)
  *
  * Safely read from user address @src to the buffer at @dst. If a kernel fault
  * happens, handle that and return -EFAULT.
+ *
+ * This may be called from any context, including from tasks without an mm
+ * (e.g. kernel threads), which have no user memory to access. In that case,
+ * it fails without attempting the access, and without warning.
  */
 long copy_from_user_nofault(void *dst, const void __user *src, size_t size)
 {
 	long ret = -EFAULT;
 
+	/*
+	 * Without an mm, there is no user memory to access. Fail before the
+	 * uaccess helpers below warn about it, as that's not a bug here.
+	 */
+	if (!current->mm)
+		return ret;
+
 	if (!__access_ok(src, size))
 		return ret;
 
@@ -145,11 +156,19 @@ EXPORT_SYMBOL_GPL(copy_from_user_nofault);
  *
  * Safely write to address @dst from the buffer at @src.  If a kernel fault
  * happens, handle that and return -EFAULT.
+ *
+ * This may be called from any context, including from tasks without an mm
+ * (e.g. kernel threads), which have no user memory to access. In that case,
+ * it fails without attempting the access, and without warning.
  */
 long copy_to_user_nofault(void __user *dst, const void *src, size_t size)
 {
 	long ret = -EFAULT;
 
+	/* No user memory without an mm, see copy_from_user_nofault(). */
+	if (!current->mm)
+		return ret;
+
 	if (access_ok(dst, size)) {
 		pagefault_disable();
 		ret = __copy_to_user_inatomic(dst, src, size);
@@ -179,6 +198,10 @@ EXPORT_SYMBOL_GPL(copy_to_user_nofault);
  *
  * If @count is smaller than the length of the string, copies @count-1 bytes,
  * sets the last byte of @dst buffer to NUL and returns @count.
+ *
+ * This may be called from any context, including from tasks without an mm
+ * (e.g. kernel threads), which have no user memory to access. In that case,
+ * it fails without attempting the access, and without warning.
  */
 long strncpy_from_user_nofault(char *dst, const void __user *unsafe_addr,
 			      long count)
@@ -188,6 +211,10 @@ long strncpy_from_user_nofault(char *dst, const void __user *unsafe_addr,
 	if (unlikely(count <= 0))
 		return 0;
 
+	/* No user memory without an mm, see copy_from_user_nofault(). */
+	if (!current->mm)
+		return -EFAULT;
+
 	pagefault_disable();
 	ret = strncpy_from_user(dst, unsafe_addr, count);
 	pagefault_enable();
@@ -217,11 +244,19 @@ long strncpy_from_user_nofault(char *dst, const void __user *unsafe_addr,
  *
  * Unlike strnlen_user, this can be used from IRQ handler etc. because
  * it disables pagefaults.
+ *
+ * This may be called from any context, including from tasks without an mm
+ * (e.g. kernel threads), which have no user memory to access. In that case,
+ * it fails without attempting the access, and without warning.
  */
 long strnlen_user_nofault(const void __user *unsafe_addr, long count)
 {
 	int ret;
 
+	/* No user memory without an mm, see copy_from_user_nofault(). */
+	if (!current->mm)
+		return 0;
+
 	pagefault_disable();
 	ret = strnlen_user(unsafe_addr, count);
 	pagefault_enable();
-- 
2.56.1.987.g2ec0ab4260-goog


