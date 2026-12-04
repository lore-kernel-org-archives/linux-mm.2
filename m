Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8158D606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 09:02:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=MgKQimra
Received: by kanga.kvack.org (Postfix)
	id 06E696B05CB; Fri,  4 Dec 2026 04:02:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 01DD56B05CC; Fri,  4 Dec 2026 04:02:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E76146B05CD; Fri,  4 Dec 2026 04:02:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id B0D736B05CB
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:02:34 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 098F3A02DF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:02:34 +0000 (UTC)
X-FDA: 85505709828.08.0823320
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	by imf21.hostedemail.com (Postfix) with ESMTP id 2BBBC1C0006
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:02:31 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=MgKQimra;
	spf=pass (imf21.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.215.182 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796374952;
	b=Wq1bxs6NKKa8G6WlTMIG3gn0KcFPUIr3XgEkk19LGVmvBHbYVhE/CBoWIvL44EY3wrdNze
	7JSaC7IXWQW+LwAQvRI52/S9054jxScty56tz9QZ7Eh2G/DhtLR+rEkinjRHYjdoRoeP24
	7Prfy52ms5UodsppDzhOIiCyVu90dYs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796374952;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7pDwzjr17WQ9aUnkTHfItLY1s/LURmngYIa7Mvqu3cw=;
	b=nT5EMIn8GrZMB0TQVFEi6zMGVfHOOOMOrnwUz2o4+4Mw9C5ep1Hb7GKdoBZnfDXQm+2T+2
	4M9mXpp8HH+8Jb3S5Tp481Tg4YKW7skrdiHl98mTXzKybf6w7Y9IvWGtAOa9G27kdjkpQa
	QC2YcZ6IW+o5N0D8ssRDmJioO65LywM=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=MgKQimra;
	spf=pass (imf21.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.215.182 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cdeaf4ea5e0so309844a12.1
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 01:02:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374951; x=1796979751; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7pDwzjr17WQ9aUnkTHfItLY1s/LURmngYIa7Mvqu3cw=;
        b=MgKQimraMavNe+K6+hUMcpF1c/Z6IV/1CiPjuvNdNN3PB/I0Mcxna62H3fTjnObj2E
         dR24juTLsgnxPQIQEO1Z/TkpMDSjbTlKUHuylxKNiROQWHIYlsXX4ufWWlE6GC9wmByn
         rSSp8MARSAYmOuPXh7tw1dFEhdHLLAq5+9lw9JFy0XEO21oguz5NdGCMlqPbx3JvgYnN
         /PlpnBED6sMiOrvfSSkjteZgI/WDEJuuNOgmFEwFoWJeye7cLAPNvcOaVZi0XBK5JCyv
         kUbSmDpFEpQe9ivBQy0Qo/IbZA5k7Pp+DY4WZBW0evO5sjay6cfsqhsk0N4eqC94/aPG
         p+aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374951; x=1796979751;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7pDwzjr17WQ9aUnkTHfItLY1s/LURmngYIa7Mvqu3cw=;
        b=0bndKxPjzBAqd63cW21d0J7RKqiI3+ofktdnhwT06fsk+he9cCdm8BRW/4x23ntlho
         mnaVFFqHOlWYBRxBlpkbsTiTkaho1OfxorgmH7Lj8Dxz4V7sRLfhDBng9SAd5rUyuh1W
         2GPCQuLjMieVZ5rLGgL2OgqzZ/CemzNA1dMKAiBYJZEkMR0fMrqoI36mWXFKXzEHTy83
         8V2bbFJHnj7Yh+CrOhbTPHUPNM/znRLHsXFsS4h1n1iSoSOPZqJ1Qo3/kNEhgv8e6Mc8
         nER/35M7LtXqLLx5QFRBjFR9oCAAHOMohRvMFbV12gwLIAAyI4EM5UgJKM6vgzjYgLUN
         I99A==
X-Forwarded-Encrypted: i=1; AL+hErGp5RxOWdArYWz1LPC72KCRsuM7ln/WMhCEGbvcGatAn4VYeZRiw7drGIUoF31HLZE2SBenGIVzQA==@kvack.org
X-Gm-Message-State: APuU4Z8Mbck7jn/ILYWCQfTwbNpUU8vo6dn8/Ahe/wCV0sz2De+jQtGu
	VnIS9rrJn08h955q+aceMU8sHUgHl9wP3xf3Efw4aBCqACc1/Ykg9lnG2a900D9Qfe4=
X-Gm-Gg: AZFdTZdtjLu6dgX+qkIeC+yOeg5utLDfYw7gV8RLoGKyrs41NltdIzTtQ6tazdBC5A8
	cC1K9cx+sNgkWPMKNTlMdu2GoMzf7VfQcbs5Ksolui3+dMgVLXf1GX17mslZQ/Bfo50WAF0S2uZ
	k7/BLK5YiJkOZ07Zkhl0VXklMzSN9+VyNjL0xPd7TiiqekixvE6R40QoR22TQVk7NzKEak3q5FC
	xtQHPnBGMtzj8vvaHudGnQEMFlvMRGqjOfp1SE0JjSwp90AKFktWE6zPYFKkVac9N+WzI/VXZZo
	mqSkWPmrORKd/CRejqk6ctJjJqj4PUqDmTcv98qpA+vxzzjIsjbq/r6Y6HdgJGgQ9Hio5oBWv8b
	nRUxtlScyu/GXqkNSAXm2brO74vqDOQtanLqHTtJKXqSA2s4Kvblco90D8RwgFEnMao93fTyQ0T
	MM4YnieJhwm7BXrcpsg/bI2APug0GK4DqEzgw/U4SdYoIDJU2xJK3/8bdit2G5fuf9vm6VHxsLg
	STuxidcnLqJGpOGZVfbw6zVN/0AWQSuqCKQYktuSxUqvurHPAGfFrFkiBKwqOUIePAX0ZUzrgoN
	U6CiASDNOkQ/FdoZOf0GI6QIamSEle8OlHDIZ8kkod4JNRNM5tCCiABkbjbk4qCAeLw=
X-Received: by 2002:a17:90b:4c02:b0:3b5:32db:130 with SMTP id 98e67ed59e1d1-3b5e0619bd3mr740139a91.13.1796374950639;
        Fri, 04 Dec 2026 01:02:30 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.02.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:02:30 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	dennis@kernel.org,
	tj@kernel.org,
	cl@gentwo.org,
	oleg@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bjorn@kernel.org,
	pulehui@huawei.com,
	puranjay@kernel.org,
	broonie@kernel.org,
	cuiyunhui@bytedance.com,
	dave@stgolabs.net,
	david.laight.linux@gmail.com,
	jszhang@kernel.org,
	tglx@kernel.org,
	conor.dooley@microchip.com,
	thuth@redhat.com,
	ajones@ventanamicro.com,
	ben.dooks@codethink.co.uk,
	rkrcmar@ventanamicro.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	debug@rivosinc.com,
	seanwascoding@gmail.com,
	andybnac@gmail.com,
	menglong8.dong@gmail.com,
	cyrilbur@tenstorrent.com,
	wangruikang@iscas.ac.cn,
	atishp@rivosinc.com,
	apatel@ventanamicro.com,
	arnd@arndb.de,
	nathan@kernel.org,
	nick.desaulniers+lkml@gmail.com,
	morbo@google.com,
	justinstitt@google.com,
	qingfang.deng@siflower.com.cn,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-arch@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH v12 10/10] riscv: select HAVE_CMPXCHG_LOCAL
Date: Fri,  4 Dec 2026 16:58:58 +0800
Message-Id: <20261204085859.42277-11-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261204085859.42277-1-cuiyunhui@bytedance.com>
References: <20261204085859.42277-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 2BBBC1C0006
X-Rspamd-Server: rspam03
X-Stat-Signature: ngwrm7gmgbw6cap5endb1rwor1666zax
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796374951-599647
X-HE-Meta: U2FsdGVkX1/fO+IRTB0gL7KINyNeJuGkSa4vvoDbcctzEID79nQ6kTigbbLOLmQcbl1pS6Rj4UWp0ZcLEtXWb1nRp/6ITaxqiMeEVTLJ8aEOK8X22KO9jXfxx7YRwXdhDhoGEZSemo24bFPGTHr5PPrjqShyy0u/ckfQNs1BL9a1UgJfLIsGqCagNqiTOP4VClGI7pPr/bHlNdBWjulvm5n5FtZHy5H/WIMR3VNJNMye/6QgHv8Vws8ikcR/Seo1GpEBWxhgv50iREuW/TSDOmWnQXkl3Po9vOZJuDidR5lGeIYqWGTGeDD9YqwS3D8984H1QCvJQFQTFsfC4iiJTbr5FH8HgMXc8sIhKOQ98LvUH/lQXjPpx9QL7ivMdvLlGjxx5q2uiQS+7n+yOBhUEH8d9BpZpRtGRctxW8N7MEpN3g3eGmxzNtoeRw+ivqsfhkpqVbpeQakG/omzoP467bccVDEyCjW+RanFtV+W0OInPInnZumNn8fux8unPwHbphT+MzGww9UN7tCh4dI7ELBnnhUEWV15q4FgIABpamCeJVcqu8EQGG9zEPybs6xqSCfbrYdtmuMG+s5tPq4LIDK/xrRkpuNoO2fOBqdCNSke250s/zwneEn0EzCUJCUC6FCXh+2yY7EJBgr3Hjgw325HELYFRP2/JyZF4i36C/yAHCP+vgU/2Fxh3nde5DF3gCiFIC1krnd1ktUHE50O+xz0jHlAqcpb+PqX4NKTODjYgTmB2la8EIFd0LH6C8TUSHdfRJ+QORWRERxjPqkCtW30xzfeu+mQ5sMlw7ecXdxQ+GlJOyw0Wz+znX3JSjAbIJTpcT3UYx72D5NbXIxfyYfUhbQtYFcTABV7PtBDcpyhFnnRMZz0NKnWKV9uyAuGhZXbnatk7Xtm94eV9i5URtuX/YOpbL3YC+9kq4om0f28uWRXXAye8HT0b/Op74odIpdtHssNmL3kJQ+dkxW
 jEMmJsLT
 APBcXJ3Kx91wPcuKMM9XQxoiBUXcQXDCwVfRroBTmTFqvdY9wiOGL21pXQb7V+7yrFZNhtRxnoOWCWGBYhQEIN9ZbMoy4/70CPPaT5S82dSfd4KkZGoFUkfBQoPsatjbVSQwOxc2/sw7123qFSHW5CByGaNdkQhYQkC30r7TEG5j7jOsumcWa6Aj5P6p1uujkvJkAyjhC63aF60W63GGrszgeNoYOLbYgPrT3OjvJPtFC8EtWPEii58L+I6WwuYmpNjx+IDj6lzNsPLDXGI3WBFJtLsUijJE18oFkejecBwdDQHqsiQ9XSxaB+MmKmlfvqYp8utC1wDVUaxhQ6Y1QHI4e9oSNgNmq6+W2/6DbUrrtiwAK+9EOip+uweG0ZcsKLPhLFjj27jN776KmtQVl/tjqan0+N3zmprpxH1PklnGxliXVaKqTRNMc+KrdZ0leXozMCAK8QAe5Oz32NS0r6AGj5CkE7xM+5i9DTyKK8mQpUeC6VXKv6CJE5guNF7dEyvgP41/VNjNqHevIbXZZvUfEiHCVNgNqw+SSNJzrzsTmV7a3li6PhHJDPIdE2O/kCPFjlRR447JX9iBPJ2nrBiVoABRyzrv9VKR15G6Mk6VXpJI1dwTtKEyHdXwalcibsGG7COWYXlhkTZY0waFK7b6FGYEeiDgnbhUWFRQijpKwXU0spW8FBYHdpq0wTSOtx+b759ujMgHnJwXhNZwaxUG78EIJ/G1pBpOv8fZ7/ubcJp04NSOPwPh/gw/MVO8p6dM2r4na0JXVVX0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Select HAVE_CMPXCHG_LOCAL so mm/vmstat.c and lib/percpu_counter.c can use
this_cpu_try_cmpxchg() for local counter updates instead of masking
local interrupts.

Suggested-by: Davidlohr Bueso <dave@stgolabs.net>
Link: https://lore.kernel.org/r/20260826010748.zphu3wh2hlm4t4o2@offworld
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 Documentation/features/locking/cmpxchg-local/arch-support.txt | 2 +-
 arch/riscv/Kconfig                                            | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/features/locking/cmpxchg-local/arch-support.txt b/Documentation/features/locking/cmpxchg-local/arch-support.txt
index 127e8159adaa6..c9811fb5ddfd4 100644
--- a/Documentation/features/locking/cmpxchg-local/arch-support.txt
+++ b/Documentation/features/locking/cmpxchg-local/arch-support.txt
@@ -20,7 +20,7 @@
     |    openrisc: | TODO |
     |      parisc: | TODO |
     |     powerpc: | TODO |
-    |       riscv: | TODO |
+    |       riscv: |  ok  |
     |        s390: |  ok  |
     |          sh: | TODO |
     |       sparc: | TODO |
diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index 5d1bab5ff3316..11cbc682bd628 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -163,6 +163,7 @@ config RISCV
 	select HAVE_ARCH_VMAP_STACK if MMU && 64BIT
 	select HAVE_ASM_MODVERSIONS
 	select HAVE_BUILDTIME_MCOUNT_SORT
+	select HAVE_CMPXCHG_LOCAL
 	select HAVE_CONTEXT_TRACKING_USER
 	select HAVE_DEBUG_KMEMLEAK
 	select HAVE_DMA_CONTIGUOUS if MMU
-- 
2.39.5


