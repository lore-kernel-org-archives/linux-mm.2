Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B06AC606A6AD
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 16:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JtMUuOzC
Received: by kanga.kvack.org (Postfix)
	id 0BA726B05B2; Wed,  9 Dec 2026 11:38:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 043556B05C5; Wed,  9 Dec 2026 11:38:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DB1276B05C6; Wed,  9 Dec 2026 11:38:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B07D66B05C4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:38:50 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3FF6BA7FE7
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:38:50 +0000 (UTC)
X-FDA: 85525003620.16.7B761C8
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by imf15.hostedemail.com (Postfix) with ESMTP id 76259A001C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:38:48 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=JtMUuOzC;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf15.hostedemail.com: domain of 3F4QZawoKCOQPZNUaMNZUTMUUMRK.IUSROTad-SSQbGIQ.UXM@flex--jthoughton.bounces.google.com designates 209.85.215.199 as permitted sender) smtp.mailfrom=3F4QZawoKCOQPZNUaMNZUTMUUMRK.IUSROTad-SSQbGIQ.UXM@flex--jthoughton.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796834328;
	b=s0wMdr026jQISzvFX0ooZlYdYPlPfwBEeCF+iq7MWF1KF4nTmtSiTP6EzXofnKsqIBTn15
	m4rIeD5GWqvz1z5yD05m9JTISRf2bWvtmYrdzxJBrFvGwYxbApd818B0ZMI1ck5m6JgpQq
	CjDAkm0s2sw2Z4gm1daS45diAqqt+RE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796834328;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2ELZzUYMcAP731W2G6Aj3Jc+uNa6mWTc5hBSlnZxpaE=;
	b=WRcyayJdZ2rOcyPLkiNwEq3hchxdkI74xEmqJtbjKI8sGOd0EfIeytmIlFe2ddSbpU9dtC
	iZ+XGxg5vPdsbtJWATnkgMmdGInUrqdvEmfqejrMo7NAHBeoyz38sOO4fdJkGXF/N4TUGt
	GWb4/8pDvRwdjaWDwud4LlZZ+4PGTUc=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=JtMUuOzC;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf15.hostedemail.com: domain of 3F4QZawoKCOQPZNUaMNZUTMUUMRK.IUSROTad-SSQbGIQ.UXM@flex--jthoughton.bounces.google.com designates 209.85.215.199 as permitted sender) smtp.mailfrom=3F4QZawoKCOQPZNUaMNZUTMUUMRK.IUSROTad-SSQbGIQ.UXM@flex--jthoughton.bounces.google.com
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdebc913d7cso705812a12.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 08:38:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796834327; x=1797439127; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2ELZzUYMcAP731W2G6Aj3Jc+uNa6mWTc5hBSlnZxpaE=;
        b=JtMUuOzCo8W/voUcoNQAxB9aUXzJ/zcqllTHG9Po4w8J28Fr8z62fqB8I8rKyQJgQY
         HycIjHp6AUBXg/JOxczAX+rCcBQHh7rl5V5mGeu1S+inw7j+OCJN0YufXJd1ibCvf5GC
         /7G1UcJ4MnCu7ZXwGb/93A9B4NBut9N0QHvvqooWWOL43Gf3zpjMzoIMnJ8UhADij0c+
         0UJ63j5/o7d4Ut8uh8fB15nep2WE01FWfp7IFlokfPsQcyzENVIUqv7rr3ldp/efIUHc
         Ea+vV04rd4GlcKkzEktJvfQb5xctwvpYYgFWClEU3TeVPeRKwiDUawCIO++u7n7S1VgT
         BcIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834327; x=1797439127;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2ELZzUYMcAP731W2G6Aj3Jc+uNa6mWTc5hBSlnZxpaE=;
        b=eGNam1GiTifYUypw8P2UN+kXrc2A9qq7pElQV+6oiWnNDoCVHOUt3wSvCNVfShUGjA
         3YREPc5EJrbYjVGXCTopy8KwqRGqxUIC7VQSOMNQ3+90zf86Y45cADtrugsCC5iHAn+5
         DXOOUiw/WT5GO3J/YQkJ+n/yhMe2B4/5hISxO3GdM46aIEhM2MA1UjJBrayi5fFGhQMm
         FCAb9UYFbmff1cUjXflSuIwctT7CP4efG6IJIm2vssWX2Z5RkKbUvoU4W9ku7HAM+Pt3
         J8OZ7pxNOTEOKo2BOVVw7QTjHuywoR1RhBboihxKIBZZQoa8oyqXSihOgS+XTgLA7tW3
         665Q==
X-Forwarded-Encrypted: i=1; AL+hErGYtkBMWf4g10IWx14/GODC56Nkh5ObcJKOtUoMKEgZp0uasFNJ25VN0+jsIPaevX+OlMZm9MXUIw==@kvack.org
X-Gm-Message-State: APuU4Z+Brf1j6f08AjXHWORBAz9xfax8sKyR1fHfM+BdFJr3seHXyUyN
	6AxjJV3oyD33fv5ereKTQYocyWGm1lRR6iDG4S0X2JMr+tnW5T7dt+VMCRfSuLwpd/K8Y1HuZXJ
	4cx074gZsjcGMYkA83TXVBg==
X-Received: from pghv12.prod.google.com ([2002:a63:f20c:0:b0:ce1:5aba:2380])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:1527:b0:41d:7e9f:6d7e with SMTP id adf61e73a8af0-41d7e9f6eafmr461166637.88.1796834327126;
 Wed, 09 Dec 2026 08:38:47 -0800 (PST)
Date: Wed,  9 Dec 2026 16:38:28 +0000
In-Reply-To: <20261209163830.476066-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209163830.476066-9-jthoughton@google.com>
Subject: [PATCH v3 8/9] uaccess: Refuse and warn on more user accesses without
 an mm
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
X-Stat-Signature: um5qxkygncxi4ycd1o34yhcr81wgcoyb
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 76259A001C
X-HE-Tag: 1796834328-545624
X-HE-Meta: U2FsdGVkX1+zbHERqNZUFAy2dJBpUYZYucs80r50jRtJMtuD0+XFg4GTHua0q5wnCRmASkEREDWfbHvhyXEVgaqNdAgDlgY01cFHPPKk61GIEf5S+o6htXGHWdkD2eAY5yYlydGR2MutmuK7Z6O8E5X6dI7emyvs/fY7fCJKAFsOPx3IMc/akp8SMXw7B67OtgEsOGwuvjvDx30Z9clhpYKYb2U4B7vM2Ob+J/r9qx87vjWcDYa+RiL/0AUv/XQLy52NSgSmudbQf2vioyMpnUxUKcpPa0SDPuTF+/pf993OwChMpOAbNKn4IE7OTXT8Ski0jVT4l0sDqKcoYIjqWClD5ELAT28+T6PeICoPggvswK+j0bvBAbCsXo6QzLt5zWTIxjWrOfHg6GQ4CNlg1Oys15wS9+8U/6+F41MDOpKUqOoomgpRbrI18JbK1cbWZa9WYRMi3b0En2hhkpF6gi4+aX0JzSY1d4N/qWpC+ZgOWonnKh+gY2T5BFaC/HfbRwibiPcM9Aq9eizdYOa4KctQPhU3lQde4YZs6PiGBrfvf9HXDEHrsJlUzAB3OOXP1u9VxaJaVW2BZlulKz6ELkJXH7XWqsFkfCbb4m9YVX81TwvL1S2a8/tFKnfYHBrg5jopO7aHorPVhaIOK/tTnXhq04Zxg5iWbV64vSxIkTMGLDJKDW3IdzwivV0P4JKkuyWfgvEleVHE4H4TFvzjvKghT6rmbtTl11pOZRVrKsPVO1HzWoRyiRD/s5RQq5qG7uTacLS7lqQceSf8GGcm24KYvVXEiLEBmw8SFEjSKJrt7Jr+3xiqtQi6lJk75rVuMQdqR2u4p5qfnO294lFZq5c7PT8WRFlQTvrvfYwYnb2XbQiGbd4TBb6XedXdsqbKkz1T3e0nb3aDCmCo5T/YdeyKvt3IEXUzTEJksCghBsBCDv+NQ36qLB5EPJSjJW69iqS5NMmnVs/JKTWfV0Z
 9nMhYUxG
 OOMLvipS3cj5jxr2vATkgHGHYQ7IW2vCXMM4BSzHDk9t7RdYETOGQGoe0z4Y7izwo4EaAkZFWhXI1aLnpejp1g73ZkbjRIX5xnlVBHEJqE5WF7m0W4GKsyQvTmJbfOTWQ2EqLemg7BgXy+3V44cuU5eFT/nkZ8nOow9ZgDOl1brcXwTsOXTk5wIjTcfmrO8bAe/YmCgcRbHiVKUuKUScL3PAIyEj1l/8jJcU50Rrh6P5Ad3bnREh5Lb8IzLWcqzj+eGHT1IdskRPWW8viklyPc9whhm8MXVa4I8naN4II1IImp0iqRx5nQG/vAlOwJN2pWG4VOtoWBEb0jefMYowX65QMUaFxfHjueD4FQUSg/BwFywYq0ywtZxA1nR0em6MfgGxm7gE+QYnsI0lWQ6lngIYWw/7z0G2pMcC3kOM77hwtpa2uyMkef8zgIe00xLYcfp48Hju60IYpvo4xJUGR/CrwLn1lwsCuJ6fsqUWX+j/F/H9OPxXnTXjGpyvruW7LTLxTbhat8RUHWebuJ1W8xvtPBKTx2ae2xSmyGwuztgXJ9wq2w9OHpAkTsI+pBG3mdqXy/nRmbtVQ+Yzj+XnTygtnNl1adYsdw/fbdDDxOa0a7rvecgvIEWSWUjtBBM7kAYFafcForFX3mSxTrTOxQ1OFi0cqj2KiNBymBM+gR6gGK9aDZEbzfabLZngpy1nFhrCG5OlSqJxUxtCAl8TW4h/3GLTHH4ndSJHL4QTN+H+OY/ofeR2UL6cfZz44MxtBhD5uq9Jj6piqXhQ2C8kxZeMZ8Tdduc+DbAcUQ2BK1QDgSNtSLVW+cXEC1hACiHoo5XJ1UP0hDaMkK5Ku7TrSHpulrdNLgysCITrnxT84zUIUt67KZcxxKsFYDg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Several generic user access paths don't go through the copy helpers
that the previous patch made check for a NULL current->mm. Add the
uaccess_without_mm() check to them as well, so that they warn and fail
without attempting the access:

 - strnlen_user().
 - check_zeroed_user().
 - The iov_iter user copy routines that call into architecture-specific
   helpers: copy_to_user_iter_mc() (copy_mc_to_user()),
   copy_from_user_iter_nocache() (copy_from_user_inatomic_nontemporal()),
   copy_from_user_iter_flushcache() (copy_from_user_flushcache()) and
   zero_to_user_iter() (clear_user()).

Like the previous patch, these are all paths that do a whole copy or
string operation, where the check's cost is negligible.

Only check for a NULL mm here rather than using uaccess_should_fail(),
so as not to start injecting failures in these paths.

Paths implemented entirely by architectures, e.g. get_user(),
put_user() and clear_user(), and direct users of user_access_begin() or
masked user access, are still not covered.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 lib/iov_iter.c     | 8 ++++++++
 lib/strnlen_user.c | 3 +++
 lib/usercopy.c     | 3 +++
 3 files changed, 14 insertions(+)

diff --git a/lib/iov_iter.c b/lib/iov_iter.c
index 61055cce3f42..1738abf9a613 100644
--- a/lib/iov_iter.c
+++ b/lib/iov_iter.c
@@ -204,6 +204,8 @@ static __always_inline
 size_t copy_to_user_iter_mc(void __user *iter_to, size_t progress,
 			    size_t len, void *from, void *priv2)
 {
+	if (uaccess_without_mm())
+		return len;
 	if (access_ok(iter_to, len)) {
 		from += progress;
 		instrument_copy_to_user(iter_to, from, len);
@@ -277,6 +279,8 @@ static __always_inline
 size_t copy_from_user_iter_nocache(void __user *iter_from, size_t progress,
 				   size_t len, void *to, void *priv2)
 {
+	if (uaccess_without_mm())
+		return len;
 	return copy_from_user_inatomic_nontemporal(to + progress, iter_from, len);
 }
 
@@ -296,6 +300,8 @@ static __always_inline
 size_t copy_from_user_iter_flushcache(void __user *iter_from, size_t progress,
 				      size_t len, void *to, void *priv2)
 {
+	if (uaccess_without_mm())
+		return len;
 	return copy_from_user_flushcache(to + progress, iter_from, len);
 }
 
@@ -451,6 +457,8 @@ static __always_inline
 size_t zero_to_user_iter(void __user *iter_to, size_t progress,
 			 size_t len, void *priv, void *priv2)
 {
+	if (uaccess_without_mm())
+		return len;
 	return clear_user(iter_to, len);
 }
 
diff --git a/lib/strnlen_user.c b/lib/strnlen_user.c
index 4a6574b67f82..45709798eb8f 100644
--- a/lib/strnlen_user.c
+++ b/lib/strnlen_user.c
@@ -96,6 +96,9 @@ long strnlen_user(const char __user *str, long count)
 	if (unlikely(count <= 0))
 		return 0;
 
+	if (uaccess_without_mm())
+		return 0;
+
 	if (can_do_masked_user_access()) {
 		long retval;
 
diff --git a/lib/usercopy.c b/lib/usercopy.c
index e2f0bf104a59..9146c729c47a 100644
--- a/lib/usercopy.c
+++ b/lib/usercopy.c
@@ -48,6 +48,9 @@ int check_zeroed_user(const void __user *from, size_t size)
 	if (unlikely(size == 0))
 		return 1;
 
+	if (uaccess_without_mm())
+		return -EFAULT;
+
 	from -= align;
 	size += align;
 
-- 
2.56.1.987.g2ec0ab4260-goog


