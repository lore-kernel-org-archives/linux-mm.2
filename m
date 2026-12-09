Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 494D3606A334
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 16:39:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dPmB3R8n
Received: by kanga.kvack.org (Postfix)
	id 1F3176B05C5; Wed,  9 Dec 2026 11:38:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1A3806B05C6; Wed,  9 Dec 2026 11:38:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 01CDF6B05C7; Wed,  9 Dec 2026 11:38:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7E2016B05C5
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:38:52 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 013F11A046F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:38:51 +0000 (UTC)
X-FDA: 85525003704.03.CFF3056
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by imf10.hostedemail.com (Postfix) with ESMTP id 4C105C0017
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:38:50 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=dPmB3R8n;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf10.hostedemail.com: domain of 3GIQZawoKCOUQaOVbNOaVUNVVNSL.JVTSPUbe-TTRcHJR.VYN@flex--jthoughton.bounces.google.com designates 209.85.215.199 as permitted sender) smtp.mailfrom=3GIQZawoKCOUQaOVbNOaVUNVVNSL.JVTSPUbe-TTRcHJR.VYN@flex--jthoughton.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796834330;
	b=DiVLyf7hsXg9QmRlm0SanYX/6qTXTvrNlf/xm6koDQRGXUuLqAW+/63ewocp8Gr7/i6Y8p
	UPLA0MMtgUcyZ8C4eHeZnFZr5U1a/yjXTUc42Vus8rkM7BYn+DrWcfzmYqqCSp2ZHezwTG
	f4j/CGnX2yqSaFXlEpv+3/Ha7U3s9ss=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796834330;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XhNrP9p31QORtfaVyVITA/L9u8d4QXOKnkLc1OSoMK8=;
	b=j/tv8/xERu4R7Z5YBTeJaMmfPQiDzxDRtLvnZ7pXY18YNOrcVws84EUZCEw1YODAZiCEQt
	s8KGwzSQMjfoBgUjlvteP5sbau9GPdUn4kXxsc7rnQad3puhp4PGkbumeevu9Qa7fa4uMN
	dKSKQLTp/WoBo0ZROEXuPJOzI/wMBHY=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=dPmB3R8n;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf10.hostedemail.com: domain of 3GIQZawoKCOUQaOVbNOaVUNVVNSL.JVTSPUbe-TTRcHJR.VYN@flex--jthoughton.bounces.google.com designates 209.85.215.199 as permitted sender) smtp.mailfrom=3GIQZawoKCOUQaOVbNOaVUNVVNSL.JVTSPUbe-TTRcHJR.VYN@flex--jthoughton.bounces.google.com
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd66551e02cso910230a12.2
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 08:38:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796834329; x=1797439129; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XhNrP9p31QORtfaVyVITA/L9u8d4QXOKnkLc1OSoMK8=;
        b=dPmB3R8nS8Jva6/+QzzRAl3wQFUNEH0+pCNbZTzlNncRUjbGfgI+qkotq/tCmGAun0
         zXdngbGt+aypSLjnJrh8rGb+yyW9fUkhjeSvzyjiOw80K9t8EmM9doKMKY0JKYdgOK2X
         /aSHZ3J3LVHw9s8kg0KTZekVticmSiyzj8ME3hwCyoLTXg2Q2RBZObBDYcUeq++UmJ4K
         IS9TOGEPSIjCJDpAtQw9CPQK7spm2IqadDxVsTmiBYJFvbvIELJqO5OwtsHqxjf/IbY9
         Qti0brb+f/nW9ucF3Yfyyi8ZrvRh/5wbr3BAMZATKFsn06lmgEDkejAuM1PlhuIWZ8in
         sMRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834329; x=1797439129;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XhNrP9p31QORtfaVyVITA/L9u8d4QXOKnkLc1OSoMK8=;
        b=Cve0V2L5VEFzoQn2Im0kNvJ7cJUKnCJWx+e90qP7ab6jlBpL85lhGKAXvNf/iVQ0Zi
         dac4gSWGURB8pRAc3THKfbXcRDALbS7isNG5qc5Kdo63m+EjRGPxZ0ehEGfmDtzFJCHG
         5x+RZy2Ev/NHjyFD3cisiVlMxQiXiOkNbnWGuJOP65Hp+gQ0GRUMJCgjh1gMDm+Gphka
         dmyapCyGYd23nqGyq9nfwH3Jf9vRKUZODb4iBSo7iGx5UlW1UkUIyAr5qrxrSNBJcGSy
         j/QcHc2BFj4fivrGW3kAxxz/M+/hXkugVZxmm7e6yJC2SPdSMxqYQX2TZELAW1yAb7hv
         GxgQ==
X-Forwarded-Encrypted: i=1; AL+hErE8W9pi1giSVGe/Z2EoDOQR6ebEV5IeJuemFOIHa0lIRj5IKRoszWCwstToVSaYZiSHDHEHKl86Bw==@kvack.org
X-Gm-Message-State: APuU4Z/hsc9MFWMnjV9/9aJtia0Nwj6on1OZCYdMKpsbW6QEeu12UQuW
	D/YO0KTG629HogCn7NuB/UIV9sunEzCw1+Y0P1daYoq3pODypPjRyW71fevUfwElpiT7NJ7tQpz
	KVmevbSiYqY6BVGhmJU6CCw==
X-Received: from pgaa15-n1.prod.google.com ([2002:a05:6a02:648f:10b0:cde:7fbd:d614])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:468a:b0:3e2:8f64:e4ff with SMTP id adf61e73a8af0-41c5aff5d82mr3461573637.31.1796834328899;
 Wed, 09 Dec 2026 08:38:48 -0800 (PST)
Date: Wed,  9 Dec 2026 16:38:29 +0000
In-Reply-To: <20261209163830.476066-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209163830.476066-10-jthoughton@google.com>
Subject: [PATCH v3 9/9] uaccess: Move the NULL mm warning out of line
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
X-Stat-Signature: nsugjmaxjnof6mmtgqcbhryg1m1x8hsr
X-Rspamd-Queue-Id: 4C105C0017
X-HE-Tag: 1796834330-261790
X-HE-Meta: U2FsdGVkX1/ARiIbD4J/SBOt95TErALQVJo/Ahz0grI9Rq6xj3zsyCHgxoSXdzrcOD6SMHRcfE4fso+NR6XQGH7dpHoAdPmgZjwu2hSKosI1T19suHHVjb2lJUy0grOtEdSetT87SmkQOyLgwrqFw5KqDxgExzSkQMgfQvQFJPKNjwDxVIuWbE3b67gIZOYfKTlrcGWlJ7zT7gfZnryEDpb7gLgswosctrTUh+QK27hhZy4vhaQXxqBD/f95PBln8SrYRGd1+9A28SzoY/ht79qJYAVAg+a3Mfjw0QcfSE+VKHI+ANrUID7rreLFfK3HtuSv519lJPZl8YkEahaL6DAZAnwNsDX49j1WGUbbiGWc/W20ba8myI28SEguosdN616fneAEZsAbP3tZ1Erwx7V8lx8Wr0TRKak056WIS5KsH08ePRRmUFJLeMXBwy6PiltepBlb0iBJDRBnrkxSBRNlnoBTUlQgQDfVV2OHBsu23RQ1RG/v3e39d5WuttItzCjdKdmIg0fUCwiGPiDVZekMgJH+NwcVu8mx1R1lIKPB0F/+SYyTgKyAnklFgzK+cVBmztQ8eBlC+j5j+iI+Fu34L89X08NdZmEeEVhIl/uU644BoMkh+9i54pUoFS9hcidLjy944AglfsyxykgWS/1QRcRjX+u5ZK56c8uZDxmaKx2wZdLKYxqpssNu2IjeM4b1dXmlMMlPzby2EuzE29LA1xTBbqEHr4n9eoHeIlXJwnfk5/5pbF9+XCkafO0i39ahTq++1n0OtBaOHs18YFe3xxPUg7PqAjntZF+O0fPfQm7XlsFaHJSfBbW2CujzthePln0oB8RD4FrJlBsAUV9YfisAMBIwNIqXubz7A3I1vmG7cPMWlz3k9586LHLAsszuIXKnQAYxNEj5G5eujR4AMRmXUWvuqAgtJAwC66D8UGKnUybk/I6hk/CaC9LyrNgQI4GfF68nLdmZhh/
 lOJq4xpY
 y3IegaXcLo02LMNA8dJMm6IQ4s2AEC27GB/25ncD0DTVU6BZHiVhy7K05uP8m1E+Iq7xHPctJvGhO8j675waw/C0IbqLeksAUmYj6KlDXQxCeMV4/JSrpCJTi1pzJ6BDNfmaFtYLBOxjlw5ApZzWAbXtMlinghZnwGVuJiKJHlACVFoYraxIt82MjC7JbPeFiI12MrB9gUbnGX5ElAAgIGrwwH+q/WEfy0gB9BhtjE/YsIccuncFW4DwEEJoWb9GJ9r4MuiDMh+or61CSsd/HQR4Gfmmm8iSUwC5fkrjVevONm4jMppSsp43RkyIjghASIJ/a7OgA5KsELCGLYvbDWJ5AtHAce5vy3b7Fx9dstyVrtNZQx0SwL9aD6mIda/wiKxR/2jcJ5WEGXfQTbiFrnhsxf8GLSHq7Tv7hZ3a34U5L174auJVI+4hjgn56EJw3dv2MiVZaI2Fc5nUjuTZJCiQtcRITqMKR5r2g20P6B3yhRB7IYdjtRdMMdlSyrJOfTllxek7yDEkk7aVJ+ApVgBuj42Ji5XR+bXkmOBK7c6tSD4dhfrRaOU+tO21yjYB29jwHbqfxj1xWH1CXe0ZeBuSv8EG+ao6K5tnf73UgJBsROVubK9KA5qsPMaoPMPi9hmQHuAHWVQB66PvLDMdF8HAbOilBwWiP4mT0notPlO1vVdkjsHcIITUJrLtoqRi7uEXTwKf0BNTuq48FPFdQQCYe5yW2dnWxmjowCTmsUM4Ol5CHvevz99vExiiIHgkoIV3j7lnWBBneafrtREROT1jC8jAgYqAkERxoKDgCXJC2GRqA/kLnJ/d9KSA26Fr8fi9NpzjhJw8Hhs36fr9DaudnPnhvfvbPXT2pBtGIWWk388DrR1Kj3Z/fDQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

uaccess_without_mm() is inlined into every user copy, including every
copy_{to,from}_user() call site on architectures that inline user copies
(such as arm, arm64, s390 and loongarch). Each inlined WARN_ON_ONCE()
adds either a __bug_table entry or an inline slowpath call.

Keep the NULL current->mm check inline, but move the warning into a
single out-of-line, __cold function, uaccess_warn_without_mm().

The trade-off is that only the first offending access in the system
warns, rather than the first one from each call site. The stack trace
still identifies the caller, and the access is refused either way.

Compared to the base of this series (vmlinux total size):

                      inline WARN_ON_ONCE()    out-of-line warning
  x86_64 (def+KVM)       +894 B (+0.002%)         +919 B (+0.002%)
  arm64  (defconfig)  +40,948 B (+0.095%)      +24,601 B (+0.057%)
  riscv  (defconfig)     +888 B (+0.004%)         +881 B (+0.004%)
  ppc64  (defconfig)   +2,836 B (+0.007%)       +2,413 B (+0.006%)
  arm    (multi_v7)   +62,832 B (+0.195%)      +18,521 B (+0.057%)
  s390   (defconfig)  +67,899 B (+0.222%)      +48,896 B (+0.160%)
  loongarch (defcfg)  +58,496 B (+0.122%)      +51,381 B (+0.107%)

This saves 44 KB on arm, 19 KB on s390, 16 KB on arm64 and 7 KB on
loongarch, while costing essentially nothing on x86_64 (+25 B), riscv
(-7 B) and ppc64 (-423 B).

Signed-off-by: James Houghton <jthoughton@google.com>
---
 include/linux/uaccess.h | 8 +++++++-
 lib/usercopy.c          | 6 ++++++
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
index 067f919e4732..bb8f5a111b3f 100644
--- a/include/linux/uaccess.h
+++ b/include/linux/uaccess.h
@@ -25,9 +25,15 @@
  * that keeps user addresses belonging to a specific mm must check
  * current->mm against that mm itself (see e.g. KVM's kvm->mm checks).
  */
+void __cold uaccess_warn_without_mm(void);
+
 static __always_inline bool uaccess_without_mm(void)
 {
-	return WARN_ON_ONCE(!current->mm);
+	if (likely(current->mm))
+		return false;
+	/* Warn out of line to keep inlined user copies small. */
+	uaccess_warn_without_mm();
+	return true;
 }
 
 /*
diff --git a/lib/usercopy.c b/lib/usercopy.c
index 9146c729c47a..3d547ecb74df 100644
--- a/lib/usercopy.c
+++ b/lib/usercopy.c
@@ -26,6 +26,12 @@ unsigned long _copy_to_user(void __user *to, const void *from, unsigned long n)
 EXPORT_SYMBOL(_copy_to_user);
 #endif
 
+void __cold uaccess_warn_without_mm(void)
+{
+	WARN_ON_ONCE(1);
+}
+EXPORT_SYMBOL(uaccess_warn_without_mm);
+
 /**
  * check_zeroed_user: check if a userspace buffer only contains zero bytes
  * @from: Source address, in userspace.
-- 
2.56.1.987.g2ec0ab4260-goog


