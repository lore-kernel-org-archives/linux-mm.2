Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B24C606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 15:09:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Do5O+rmS
Received: by kanga.kvack.org (Postfix)
	id 77B116B05F5; Tue,  1 Dec 2026 10:08:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 752C96B05F7; Tue,  1 Dec 2026 10:08:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 667876B05F8; Tue,  1 Dec 2026 10:08:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0FBC06B05F5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:08:25 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 827EE80EC8
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:08:24 +0000 (UTC)
X-FDA: 85495745328.08.ECAEDCA
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by imf21.hostedemail.com (Postfix) with ESMTP id B926C1C0016
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:08:22 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Do5O+rmS;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf21.hostedemail.com: domain of 35eIOawoKCEYr1pw2op1wvowwotm.kwutqv25-uus3iks.wzo@flex--jthoughton.bounces.google.com designates 209.85.216.69 as permitted sender) smtp.mailfrom=35eIOawoKCEYr1pw2op1wvowwotm.kwutqv25-uus3iks.wzo@flex--jthoughton.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796137702;
	b=8exYLmid9V8wzkMo3uypUwkVS5VuB+UbXeohlvEDi3wxOKkva9kYccXcDSL/yd5xr7FctT
	uYOkl+coxS/ZGiizndUVIzaDexiAd5o8k8DNfHGZdWh9HolFMb0WFSGg1l70RxPdcXDPq+
	aaMwGFkDe4YiQr+Crhcs4yVoMyNDL6E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796137702;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1QsmTJfcTTtgBySgvPYVll2vR+VXT019fVmwZe13OLI=;
	b=QNaevdH5F0hwgFXPXSs6URYQ5p+zFewOlXmnF7+soZDyQK3zFlqfxIR+gzCdATYnp9s2K1
	DkI28H6UzFz5CP0mHXjw+xA0uWNHIToLolGwUPnMI2V5zyMrgIZktMi4I1lNy9IrLHVL5p
	rLK9bNjVhkR3knbzqtzaZl49ic9g1is=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Do5O+rmS;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf21.hostedemail.com: domain of 35eIOawoKCEYr1pw2op1wvowwotm.kwutqv25-uus3iks.wzo@flex--jthoughton.bounces.google.com designates 209.85.216.69 as permitted sender) smtp.mailfrom=35eIOawoKCEYr1pw2op1wvowwotm.kwutqv25-uus3iks.wzo@flex--jthoughton.bounces.google.com
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4cd0f7abfso9823630a91.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 07:08:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137701; x=1796742501; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1QsmTJfcTTtgBySgvPYVll2vR+VXT019fVmwZe13OLI=;
        b=Do5O+rmSv1LYnYfzZAB8YOUHUS68BnbgWSpWG9Oe361peCNswNl8BZEADIbdM4MjR7
         LpUOodCtB0EPtY9ko2zu53NpOFKNPwwajCLlpyYUs1vI8X8nRPz6ntiqw+zXEEej/2R+
         2xL3WD2p8F9Fcy0PXkkmxb5WtUUGiLirb8jZiDS2n/aGdEm+dkhNA4Dv6k6OLYCOg4mJ
         hBNPc37NEH5AhwxKxK9kBEiH1d2fYiBSRez57jhAcsVZqONKMW3yQyJdSJj1sRIKIxxl
         qVKZgh2XOX5uyCzNuT+Lf+8vIj/Ta/c7wK1As0Poff9MCt3Hjiit7BKWDJ0iKKXowZ5X
         l4Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137701; x=1796742501;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1QsmTJfcTTtgBySgvPYVll2vR+VXT019fVmwZe13OLI=;
        b=ewscnXMNERnAosl47mHSH9iAUV8ElpWzleMTCAF71uESP/EKXDcMtDuAoNN9ftcpLL
         0d/j8ki+UeUtgZXOoaK0QSD8ssIoIJgR5T0kYpwCML8yzKStj4MiBlf/RyblLvPgyNO1
         A9wq0JVW65TwfSnNCA21hythoSQgdAwo5tQzEzGSR2mYP+z7vEQ3ZIbaDCc8FeN5U7RL
         Ib7JlA9MQ9WCXfnAq4QhcrBOsyNk/RsbSiAcQLk0JGZJl4GY72iZ+4Icvl0M9Zqzz3X4
         iwkzHrdUeIM4VZwhTJLzPklW8fM1VLNbftpavAKiQ3WuxymBtRkqtWNfnjOC5gtuN+t/
         U6wg==
X-Forwarded-Encrypted: i=1; AL+hErF9u2KSetCi1mcBYS3TFNQXj66Wx8oX197jau0H62J2YjywJbwMXL8Z+L29tAufqdd6UDlFFsuijw==@kvack.org
X-Gm-Message-State: APuU4Z/SirTPxmOaxdreeobqHD5tBogGeG3JSOZ6Lzz7Ns/SRjRxeiKe
	GMHf6B+Uu8k4lzL9kqcwMqrZ5Wa10+t6PyGrVbX3I3yQnEfE2HPsSsg5ZtnkomlJjtykGh0KgRH
	9QRA/Ka4VpFKAT7dxr9ScZQ==
X-Received: from pjbem21.prod.google.com ([2002:a17:90b:155:b0:3b4:e95:dc6])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4acc:b0:3ad:ce34:f63c with SMTP id 98e67ed59e1d1-3b41c9e4b1amr39311585a91.30.1796137701163;
 Tue, 01 Dec 2026 07:08:21 -0800 (PST)
Date: Tue,  1 Dec 2026 15:07:58 +0000
In-Reply-To: <20261201150801.2239894-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201150801.2239894-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201150801.2239894-17-jthoughton@google.com>
Subject: [RFC PATCH v4 16/18] arm64: Drop BBML3 requirement for HVO
From: James Houghton <jthoughton@google.com>
To: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, 
	James Houghton <jthoughton@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: ewrmq63qhpyo6pzs1dm9qbgf45zjz3fd
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: B926C1C0016
X-HE-Tag: 1796137702-754356
X-HE-Meta: U2FsdGVkX18Fy27KEAy2V0Aw0DtlwI6DVUXuTdDXC2ZjpqknNIFAcQWSEVk/dYf61TsmPJdzzV4/ikS/F9GFAY1iRgAZc0hb3HwEISEoWDx3rSLimY5v2Z6vJMLDRsYTQ9GGPZZfgZCZbi6LqoxCHMvMdf/wGAUbrp+uratAw5TSJckNJg95Lam7nBjEjMJyx/aIaqqqZSLmqkKLWPR2Z6pKo369BF3Ywczxdc2mjot/d79cbY4Sj1eJ6RVWj36U7iidN0KhAnKDbSL7sB391zAz8qumDEW5kYiMsEJQ8mIIDhQqIMBa8R5/e191Awl2IAaJRde2wo7GuE18fcTvhD4R1uO1RCR59l6jHhHjjHVB6v8GQO6TmziEPgJehAvSOdfD+Cz7QFdxCTWDxJHe/zp1aQbQ5PfDv2G2pc6JB/V0EiY1IDRnySMT+2uHuEfhg3mMomZKIlFNU3ZPw2dIpMgg79/xsyl0bikE3hWOECZM/DNyBN4bLn+4F1z9y6oadRxxByvDPBHiL61t58ErYWXuyYRNtNJBW1ze6s36vZlF/8fPoexXdqkpUgZzuoJbHXob7DVhJ/ILkh1CsS27E6jHuxgS7WCT2z/pKrTEq0X+lSlwqgohBcxGnJYUeDSuJAeStVK7UQ0fl+1QFcJOAkaqGGzdLSsrV1FdoYv+pGlnKxgzsv6TnuWoNbwWC09D3gQUqQ/QduYrLRdco04+JbO4ZLnW0fdtPXXG+aB+vLTFdhjauf/gKBOXgeNxCOE/HHRcjPCIbi0rt2YtfRbTUU+IO91qRW+WJgQNL3+K0P2UMEMyHoqCnXuca+5PdgRMHzIYGOHV9E+P8zZl86M34rA8wtelCDGseXd1C7BaC5V5zY2KtFOd5F2XZ7dKdSBLhB6GrnIMhIYFF9tgi46fq4mSZmEUtNeGxB+pEk/NS/EbeYAnVSbUgAUYYETSYDeKYfkN7oJ+Ypd0wl8zsMn
 y5fjMLAp
 EgwcOhMDtCe1Gul4VA87uhahVboeO7oZDPbqNvr11NuE3l1i9fhHlNbycD8lcR9Nv6Wd2xXOFyf7x0STwa+3mBxyYz/xqlFHLbYv1RahMP/aVhIusX3gU8a2NEsXSZgRoTrRUlpdAWjclSfpZcpd1ahwwPkwwNUVhNp/87YpNfy6RMe7fdkiVU6NpfRA7ZrDhooDi48xWX4FKqLPxKLvsrbx4iwrkpVlQ+vBa0d99hdUpRDjWzAv9dxB9177saU9Mi3xZ7GA8f3K8fJkyxzRk2RikO3KKBbmftlxxZ7GrYlsK6L8dV8blZig7ciJwbfLjeisj8qpgP9b0mbV4wSGZ6JD+d46trUtG35mFyTxkcS1YDnrQKNKbnbGpmmyXp+ZHPoffag8IohfEW9hq9WFQ13BTw8yh5DHhXcIblBj3ydRcLGxAvU97qMLgJsq8+wDOlxx9t4LysaFL69WYFRxkNGC2eaS2F1y5Mhi8IUzKp2lPHGBeU4biIMyNLMsQfuNfiXGiB6fyqCWbpl4L6FgMyun3QtL5fRxvvXID27MNrUUofSVBaaHs4xNyvCaQZip/Q5l/JLQEi1Mc/UqxUAAr9+VSxnohr+B+yoObm2nCy9P1jmJhOYU2Sj56p0Wdl5KK5H2Fij1kRkr1Xr6BW+rLlfRm+zpQqwq/k3E4H5eGWAKcOe0yO8lx/qi+lWkEyPIJrB/BTsueWbImZ8IFgFC4dLFsxX50hos5crHs+Zxgkf4Q3RzDeltmi17X2JnDodJfnV1/zSQQED25nDClRTDOB9D0cGw1KYUruyuQxVNYhYv2b2M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With PMD updates being done with the Access Flag trick, BBML3 is no
longer needed.

Dropping this requirement vastly widens the pool of systems this
optimization is valid for.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/arm64/kernel/cpufeature.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.c
index 5259c620c0ac..73b5f0130b38 100644
--- a/arch/arm64/kernel/cpufeature.c
+++ b/arch/arm64/kernel/cpufeature.c
@@ -2076,12 +2076,10 @@ static bool has_bbm_through_af(const struct arm64_cpu_capabilities *caps, int sc
 	}
 
 	/*
-	 * We need BBML3 to support Block -> Table transitions without taking
-	 * faults, and we need HW AF support to support changing the OA without
-	 * taking faults. Both are properties of the local CPU (BBML3 support
-	 * may only be known from its MIDR), so this is checked on every CPU.
+	 * We need HW AF support to support changing the vmemmap mapping level
+	 * and OA without taking faults. This is checked on every CPU.
 	 */
-	return cpu_supports_bbml3() && has_cpuid_feature(caps, scope);
+	return has_cpuid_feature(caps, scope);
 }
 
 static void cpu_enable_pan(const struct arm64_cpu_capabilities *__unused)
-- 
2.56.1.839.g22a8290db9-goog


