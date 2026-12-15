Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A8275606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 23:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=JC4/vVgb
Received: by kanga.kvack.org (Postfix)
	id CE5E36B05B3; Tue, 15 Dec 2026 18:25:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C6F8A6B05B5; Tue, 15 Dec 2026 18:25:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B36EC6B05B6; Tue, 15 Dec 2026 18:25:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 84B576B05B3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 18:25:41 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 138781C4284
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 23:25:40 +0000 (UTC)
X-FDA: 85547801640.03.B9E5596
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	by imf16.hostedemail.com (Postfix) with ESMTP id F148F180006
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 23:25:36 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=acm.org header.s=mr01 header.b="J C4/vVg";
	dmarc=pass (policy=reject) header.from=acm.org;
	spf=pass (imf16.hostedemail.com: domain of bvanassche@acm.org designates 199.89.1.14 as permitted sender) smtp.mailfrom=bvanassche@acm.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797377137;
	b=f+6nn6KfbCjAs59Gh6RuVl9fynt12EmV64yinjMWTuMirdRVUXzifBdpqfQdnCA7lmImT3
	nAi37mxB0H+/3tga0nbIAsi5eidc0F5KTSwJhhNgGS+QdRCnUykgrvRbSLz6AY7+hHX3BJ
	G9AaqjNHSsSsCDIZXZ2IuV93M39qsxQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797377137;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=Lm6pjvKw+vfa2w6UlofaRXxlcyGtcpdx18/Pp2HHbzo=;
	b=YwruNlk2mFS3ozQwKhll8OicIzhD6PYYTK9Q1/YB7kNLhZCiRz+VmZXMsiuljDfNG1aKbu
	sJqnIc0JCykpHuFWsgngG0oW3H/AzaRP0OwJ3GhMuuQXFFjrKUOvoQEzUc4cXwbS7elZhB
	VgSgKX4OUsmkm4+rtrw03L6nGNbk6aE=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=acm.org header.s=mr01 header.b="J C4/vVg";
	dmarc=pass (policy=reject) header.from=acm.org;
	spf=pass (imf16.hostedemail.com: domain of bvanassche@acm.org designates 199.89.1.14 as permitted sender) smtp.mailfrom=bvanassche@acm.org
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jptSv6FZLz1XLX6n;
	Tue, 15 Dec 2026 23:25:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:subject
	:subject:from:from:content-language:user-agent:mime-version:date
	:date:message-id:received:received; s=mr01; t=1797377129; x=
	1799969130; bh=Lm6pjvKw+vfa2w6UlofaRXxlcyGtcpdx18/Pp2HHbzo=; b=J
	C4/vVgbf2qsSL6fWKWKCWUYSU+U0GyUoCBF2yIxgEkTmUSJ4cuCBknrnVxLyJB0l
	Ehjc4IA9VHS+ny6qmkJCvyiElWINvaIhZCEHuiiuwpn99KdDKCSWR5lG9ZwBlKHg
	rf+5bZRpPCRrEy6T8qFxLaYMvTqb6nyyCGBHHVEDahOIz6xKUhzlV/Rg24/uSyZJ
	7Sl4m28pELG0r0LFNjfOYF4ytgAKV9zH8d6AM8Ous/aaiWGaF90RSO2rxLHdbnbP
	iwDI4JYObzHdnp/Crsssi5Sh1FsyDVRE749zKhV3DjWThO4w1uU+wChGzV38Iy6k
	lpx3EsdMJWKEwPcyutFZA==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id C2Igkf9o3_2s; Tue, 15 Dec 2026 23:25:29 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:572e:9480:39b:1543] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jptSn07yVz1XMYJp;
	Tue, 15 Dec 2026 23:25:28 +0000 (UTC)
Message-ID: <3666576e-e12f-4811-8ebe-8c501691d463@acm.org>
Date: Tue, 15 Dec 2026 15:25:28 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "lsf-pc@lists.linux-foundation.org" <lsf-pc@lists.linux-foundation.org>
Cc: linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-block@vger.kernel.org, linux-scsi@vger.kernel.org,
 linux-ide@vger.kernel.org, linux-nvme@lists.infradead.org,
 llvm@lists.linux.dev, Marco Elver <elver@google.com>,
 Peter Zijlstra <peterz@infradead.org>
From: Bart Van Assche <bvanassche@acm.org>
Subject: [LSF/MM/BPF TOPIC] Advancing compile-time thread-safety analysis
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: f3cyr1wqcj1e36fcgyyn4h6cwqmofm4d
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: F148F180006
X-HE-Tag: 1797377136-434119
X-HE-Meta: U2FsdGVkX19Kv/4VqG45FIK4SjOfu0zzYiGOFRsNwXtkweVyhv/cRbWpT3SNWXwVcRV2I+5EKn9wGT0fxpxPl04hkpdHdfJ9XB6srtcNeArhFCFSPRTMb/vieTIwR9A+HYY7VYnvXa9qO1JoviGl0BnFNyS/JYIp2Xj8neQL1ndNRixqSzdH1Yp69GQVztZx3IyF/fX/6tsJz2EQEBfj7MA1ZLAG5EON/MyadaYvZvjaeNqRGjtGrNjH0ApMvGRextwvDuqRO1SUTiw7mOeIMG//ddq15PV4uLNqkXvzWhdgeTJFqRPslmZUw3d8ZBw2wSV+Wid0TKjHdEk0Qf2dkkw8ZMD+wpLTA1HCpEOijhC6Q3rYPUziwWB0Ue5OnpLVmtdNyKucJNKw5YqqKl+lPHzEmZCkgS4uevcLV7a9aTk5fxkKAYR06YBsG/RwqVSaM55vOG2J8ISmBFI3YQUUa6T7LNuWx+hh8nHxCpUaDEXZ4eZX7Sv6iOTxpS2eWmQvsC1/eyg2yptFyhm8kN3NS+lVxkKEhtn6X3puajLDKNhdmHazP3j0267n2vEQQA17rUqInoUtAkgukGCOjLpKUoHyjFNBwvHe9GN67c3g2iVDWeecjMoNFns1CoA7B9CbEu+2erCeYyIKzvleaVJxcnaRDba573M8h8T/isLJzjNWgP/6NUzH127v69PUllNF6uIzixU7BTxPkv0+fm03HeFLVVJUW1y3ko5OYqTHqBgOeCq60p/ku3bM7+t5nE2OKdMgGpxzaZkcMVj4cOVHNIs8Yy3ifA0uIejn19NKs0UVtTF0Gh7sdhjJ+RoGyT9M9AjDLj0vlVI8Ut9uNrYCZQW070nIdsPRvFfJWRNqi6SnnY+DK+apvem0+7uH/biy6c32ZL6glfbe9Jt6gkFQQxlpkjwZmGGa1w+w4S6xIianPNPwBr/QX+BqY8buguaD64oBQVb+7WsK0LrgOyI
 HO/XiRXZ
 NfQ9AxAFkjuNAFBH1/3yKFxRwttYqxQz5NqEQMw3SgxfAJc5xPY1dBsdiF1jMMw5lXyRXqxKs+pOuR/tM0huDe88S/xyx04a5PdkX81tsgxWysQ96aZCLCA5nR+HQOkibl11g3YTy+fkvle8yu6PIvtNv6+u1sqFGiF6FpbLO6ZdznvD6voAOWiLGEJTPd0z+0H9WMXDmXvM6LSGwfe1uIhgBiF2/JJPIdxQ45D1Y6+K2UDn+m/UBDNy7Og3+PdA0wVvcBwEx68dDvcQPLBVPUFYZ+87CUsSYSi4FYdZpNlw/sAJ4IbgLgumHlbqznfzgaD/gCL45xbf2njJIlKhadaASYu2EoM0NMy//jHj7MIWe7K+FNvX8E56ofGtCOPpeDtwCvUI+QV/Pdys4/oMMRlxHIt1NG9JDFekxLtteih149bYuwvpjac1eSxw9tiekWLXgzU/1zmdLzuhiSI/9s1gxkabx6LuW6djpSHZqNXuUuwngwz4ZxIxlctd5LigPJkh11AuPqbqyHigsEd5AfoM/w8g19cU3IOlioUD9N6bAjoWBMqYuXxccSasu16lBNElY9+lyqUF51+Cehvuq0A24ZMEpFacvd2Yq36lmuHeSVD22mlnGt2B3SXmdd30s4yiG5U95HQcCNIzBOkcljfmN7AA+jZsDbY60YbyHnEgY7ni6ep7YamtQu5GvIZ4PMU9sD4fVfLL4Qzlx69Zo99gNpECkOlHWxsQQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During the Linux 7.0 merge window compiler-based context and locking
analysis was merged into Linus' master branch [1, 2]. That series
replaced the Sparse context tracking with Clang's more advanced 
capability analysis. In addition to the existing __acquires(),
__releases() and __must_hold() annotations, __cond_acquires() has been
improved significantly and __guarded_by() has been introduced to support
capability analysis. Since my 2026 LSF/MM/BPF topic on this subject [3],
adoption has grown from 7 Makefiles to more than 70, including block/,
drivers/scsi/, drivers/ata/, drivers/nvme/host/, drivers/ufs/, and fs/ext2/.

While Clang's capability analysis has already proven useful for
finding locking bugs at compile time, experience with enabling it
across more subsystems has revealed that several features considered
essential by the Linux kernel community are still missing from Clang's
thread-safety analysis. These features are:
    * Annotating functions that return an ERR_PTR() value. ERR_PTR() error
      values fall in the range [(unsigned long)-MAX_ERRNO, (unsigned 
long)-1].
      This is not yet supported by Clang. Today Clang only supports two 
sets of
      return values for conditional locking functions: zero and not zero.
    * Supporting idiomatic return value checks such as
      `if (mutex_lock_interruptible(&lock) < 0)` without having to
      rewrite existing callers to test `!= 0`.
    * Verifying that the implementation of a function annotated with
      __cond_acquires() or __cond_acquires_shared() is consistent with
      its annotation. Even with the latest development version of Clang,
      annotating a function with __cond_acquires*() suppresses analysis of
      the function body, just like when adding the __context_unsafe()
      annotation.
    * Expressing that a function requires that at least one of a set of
      synchronization objects is held. Since Clang 23, __guarded_by() 
accepts
      multiple arguments for variables.
      Reads require holding at least one listed lock (shared or exclusive),
      while writes require holding all listed locks exclusively. By 
contrast,
      __must_hold(...) and __must_hold_shared(...) already accept multiple
      arguments on functions with AND semantics; what is missing for 
functions
      is OR (disjunctive) semantics.

To support the first three use cases, I am proposing to (a) modify Clang
and (b) add support for two new thread-safety attributes and the 
return_range
attribute in Clang. A Clang prototype that verifies the consistency of
conditional locking code with conditional locking annotations is 
available in
[4]. Additionally, I'm proposing to add the following Clang attributes:

* try_acquire_capability_range(first, last, cap, ...) and
     try_acquire_shared_capability_range(first, last, cap, ...)
   Declare that the listed capability or capabilities are acquired
   exclusively or shared if and only if the function's return value lies
   in the closed range [first, last]. For example functions that return
   an ERR_PTR() value can use [0, (unsigned long)-MAX_ERRNO - 1] so callers
   checking IS_ERR() are analyzed accurately. Functions
   returning non-negative values on success and -errno on failure can use
   [0, INT_MAX].
* return_range(first, last)
   Declare that a function's integer or pointer return value is always 
in the
   closed range [first, last]. For example, combining 
return_range(INT_MIN, 0)
   with try_acquire_capability_range(0, 0, lock) on
   mutex_lock_interruptible() tells the analyzer that positive return
   values are impossible, so both `if (ret < 0)` and `if (ret != 0)`
   work without modifying callers. A range cannot express that
   mutex_lock_interruptible() only returns 0 or -EINTR, so callers that
   test `ret == -EINTR` still have to be converted.

During the session I would like to discuss:

* The design and semantics of try_acquire_capability_range,
   try_acquire_shared_capability_range, return_range, and a syntax for
   expressing that a function requires holding at least one of a set
   of synchronization objects.
* Next steps toward broader adoption across storage, filesystems,
   memory management, and eventually tree-wide checking.
* Whether or not to introduce support for OR (disjunctive) semantics for
   annotating functions.

Linux kernel code annotated with try_acquire_capability_range*
annotations is available in [5] (return_range() annotations have not yet
been added).

Thanks,

Bart.

References:
[1] Marco Elver, [PATCH v5 00/36] Compiler-Based Context- and
     Locking-Analysis, LKML, 2025-12-19
  
(https://lore.kernel.org/lkml/20251219154418.3592607-1-elver@google.com/).
[2] Jonathan Corbet, Capability analysis for the kernel, LWN.net, 2025-03-10
     (https://lwn.net/Articles/1012990/).
[3] Bart Van Assche, [LSF/MM/BPF TOPIC] Compile-time thread-safety analysis
     for C code, 2026-02-27
  
(https://lore.kernel.org/linux-block/d132a95f-8a24-4cea-b09f-68db804c137b@acm.org/).
[4] [clang][ThreadSafety] Add try_acquire_capability_range, trylock body
     verification, and return_range
     (https://github.com/llvm/llvm-project/pull/250738)
[5] Bart Van Assche, Linux kernel annotated with thread-safety attributes,
     November 2026 (https://github.com/bvanassche/linux/tree/thread-safety).

