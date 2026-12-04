Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D27A0606A32D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 08:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=P0QrmnWI
Received: by kanga.kvack.org (Postfix)
	id CEAA56B05B1; Fri,  4 Dec 2026 03:59:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CC2EE6B05B4; Fri,  4 Dec 2026 03:59:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BB1C06B05BA; Fri,  4 Dec 2026 03:59:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 2D6B86B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:59:49 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id B803FA02D2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:59:48 +0000 (UTC)
X-FDA: 85505702856.21.6C139DF
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	by imf25.hostedemail.com (Postfix) with ESMTP id 2AA10A000B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:59:46 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=P0QrmnWI;
	spf=pass (imf25.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.214.179 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796374787;
	b=T8hSkjiJTjR9v5xonyUPMx0l3sG3Fi1OeTeuoIP92GGDV0VpmDnKAK6+E7uQWyqCCzRm3Z
	BVclb5IcJjAZqJGX7zE/uMoVm593M6Vh+2LJPctxRkmeaXOABN1SAPAo0o9bLLdc3KO/EH
	5ywujBjv66Vkiko3gLRE5ussuhHlQMs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796374787;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=BfZUG0kEyQl1Zv/Iu/R/F2ibus5/GuptFucuT/FIuYA=;
	b=Wdb+vUBNRwhfk5bDVetMM7DRVTjhgcGqR9op7k3tIOgrW6vJ1TJCrIPdPjfuoK1RFwJ0H2
	QUldQbnyPL87SD49Y/FRijtyDnXifNwlffURrE8fbeowOBx8fptVoSzB8cTEmjNw5Tk1oo
	oDhWzh/hJSKg74ww9UNqvlo7vxFIqMI=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=P0QrmnWI;
	spf=pass (imf25.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.214.179 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f0213202fdso4437905ad.3
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 00:59:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374784; x=1796979584; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BfZUG0kEyQl1Zv/Iu/R/F2ibus5/GuptFucuT/FIuYA=;
        b=P0QrmnWIoFj2xhNt/lwdRckgMaM94ReIpuWJIENsssrF069YjrqjlQm3x+oRUIlaMu
         zsrP3rmFvO6NmDxo/5+vVL1Hcthg5Gy0MEG9HXaIsdqR50eUzRwMSPvDVvo/mqvjTjZI
         di/aBVTvSauBc4BVszyNPuxKYKiWPvpWEzVRAq992gA3kFSrd8JZ0P8zzMm3kyPxL7k3
         ctliZVu3TdL2HRco8q12/VISy5aimGHflc2v7lNMV1UwrtsHgcDfbrN4KQ2nV96vdE2d
         8yfROoVXyB4T2CU6nTyJtuHhysr3ahP2rkA7gfpRyynyUT7HUr7Vsa9SsgjnVQjrxDfc
         vu0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374784; x=1796979584;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BfZUG0kEyQl1Zv/Iu/R/F2ibus5/GuptFucuT/FIuYA=;
        b=1RG8DkZt8z5qqFT3YajQG+yeHKrA5cAkwSJC4PhmRbL98+FAGOk3T1laJJvdGHopqo
         u+FfXV3eJawnsntQZFCW/c8Ip8eoBg9ZzjO5UTuNaAQEewkCmzsWYiKQDWh+NQNB9JS2
         viTzkBmZBNpYZdVcOdXVHM/yXp8YxtWxuw+1akxIdpoWH1J7btDziBQo5J01V+GJ9FdK
         FUM/69kKJZyj5WxGYDiEdZxQuhuqTim733/yTM1ldobrL0XyqDTsTjF/vJCp5C2wNr8r
         ugYzdaaDpYTTfCa35lanvRIWRpCwFSnlFBMjCifN5epmAnTa6X3gP0O0kK7McPxPrTD4
         C0Fg==
X-Forwarded-Encrypted: i=1; AL+hErEu+DY0Dg3RMoI/qGa7a61ETGTFk5/NSuY/AAbGL07yO1v3u0pKDJrgjN4H//YFMwgbeZmje3AUHQ==@kvack.org
X-Gm-Message-State: APuU4Z877qMc5W9QmJP5mPG6X/YHghiSul/OXJ2mNjUnby8XmUGTLOaE
	FtfMBQKOGwLDq0Ohbwt99NAfzn9Z8Gx159hAIRsOxI9CqMYEOjnU4552JCZX1BMf3sw=
X-Gm-Gg: AZFdTZf0FqDSE2Ge55zBX0PxW1cXHnJ7leOkfbXuKMx6UukcB0Gcj+p2Vz2P1xRyZ3t
	5MvdNqEYSeb87ufrhLl2CIT5i2figreiYmiD8XZav3EP6ESUSyFxVb1s/gJbIAxy4FthWBdZ0rz
	qZKI+MUhMeLwUHK/yh/6jpojEy634POZOh9uL4TEEMdqvmhPUxcypxXtJLhkn43/UMWkFeR+AzB
	IZKrYNsECnJYeJijgpxu5ZtryP3rdqVItS75mHI1Ms3bKf/5XhOArbA9qK0I4gYhgkMuDL1rbAW
	suzY49iwL5Qfv8yHMbrx0Qqm6JYkOQlxCTZi6JQvK95uji9Ljarpqxh9FPSvwSr6qLEBmwXwJwG
	3+/CXWnjwFyJgxdoQ1410CPlLbKK8yxsRQNHwIoBaxC0hTmT9HuzzBrrzeCN+QkZZL8eKLwPAVk
	xr2KS6SpgAeqqpNg1GrTrA+z6y7bqf7ClpvKLT4oFuMr8jgkS9iQ2faKDoJvyv+OBJeRIsaPVu+
	id2yOVB1i16mrVXc44Q8MAlP362Z7EY+C1PAB/2zp+1TUSW2TvQzDPORPn0p6Y7jrrWJM8BnzKB
	rqAtCyw2p4Bfn0iOiJQCWSBNnajJxSB9oQJaCQwn+nxzuWRovwZzVF2MzHOzWjP7Z2U=
X-Received: by 2002:a17:90b:448f:b0:3b3:ab8c:c7e5 with SMTP id 98e67ed59e1d1-3b5e06ea3a1mr1164111a91.56.1796374784139;
        Fri, 04 Dec 2026 00:59:44 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.00.59.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 00:59:43 -0800 (PST)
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
Subject: [PATCH v12 00/10] riscv: optimize percpu access
Date: Fri,  4 Dec 2026 16:58:48 +0800
Message-Id: <20261204085859.42277-1-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 2AA10A000B
X-Stat-Signature: spw61f7injr18w3q8hsxh7k7x63rqc4p
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796374786-193062
X-HE-Meta: U2FsdGVkX1+CzVRMJuTkI036JzPTxklr5iOgr5lB527bVbMAGJ4guKqpH3wK2VtE9ha7WDo2MObS2BKT7O+DwPi5P/aWxvA4Hydpic/eugXmjw4fzLfRvP6kVeBpEFnBrahk6CIW98lzCSf9Hh/3NsU3ywTGofC13wm8PDza/wvNb5JRK01//1YN6B8REkWK0VUsn5E9pNNTrSVhZYFOvk735XNb+v8SKA3FJewyVUrMr3MQ8ieU4fXV7pixtTWHv2Bqw9fEpHbb6aqMV1ywVlRC9ltNZ408v0fbBgLNa0Cd9x6LNTT6IR27e6UXY2lLVwT8PKUZQksspUNLLX+XN3Xbo0Sf45b4lQyuzrRDiUk8feeuELTbzOkdSzxAP58KUcEZTu0BxIq3y7wHRYD5ZS57EleMXsp7Au8+bXLWV0DnxfSBkPf4Alxwi7+4d3w1lkAS6SjoqjqwUhSEjsXLNP6RFrqxwnhTKX73G7HhSnt3evbcrkADcbsEYejDh+X3IwQMtFNqB07LiCijAiQl22HYX56W/tmzSIi+VFQOL1Hem9HHXcDxKkiMWgs8Hiekg+0uYpM2Lu81XlptMXeyO4Sjq+ZglCY622QC3h0/KWkWAwD+LN3olPst0QysC3u2nVOFhpw+O2hKfCicsU7yCd7sRwLiPxr6saJilhhZrhRwa8VOd8+fz7MnlyegFI4YOqNeL/0Jy9MspNfW3yQpCXOsSABuYVSN10P2ofqLKMVMF5JdVF+wyjN1Lhve1TmTLb8eOrE98JyOsP8tKOSWIuMq+6T8oUALASbWFUASRKvnRWU9/5DHm7JWh44fErOQ4j94xFLp7w2qAd6j1pjNrSPCcKnKDOOJ4lj1MLxawO+uqu5z6NsqCmnoTj7T3cF7exu20GQYw8F8SvD+OpW2FnNGI5VnYZL6gnm5QQyGOwQzYvy+6kKbaXcNkmJQK2XVU4KvbZI3J2hpQtuXM71
 1WoqhOP4
 +bc4Hvx4aiRhZRqp0FSYc8CL/ud2pBvouYkYJdF77h6l6g1XbuCBUnBiksLzAzyKfI4nKf6h3yaqRVgQXq0ZxGl+T+N62Q1DpuEiE7iMMtHfGj98kH9wHgAmeVyk7C/woISL15BsRxzM4uqSOlwfn95Se2NWIwki+rh5f8eMl2XyELsf9vpmVJtJUcWuLuPrXrpe695es+KIeGt7gKzZQDtVO0JZ+g2WnpspZo7/GpG3UfZAingz28JSrfjh8iTYTXoCz9NLH+g3lQzKH/rH29Zpen4dKQ9LVOUcih4I5bT+5aGDCeXQDFlOv5X0oRZi9vNVgTMGGqQ6jdYCWiP6OQPGgdnvRWGsQ/ObmbacmvyvV+uEQdxS7fKoWH8K1WkUT1dnP6gfSLjuU0lPA6OQeGvMkMRKLoEjDmRk+hf9LaPLQ9O8E5y+Yo7eA+Dq9QFY2m3EO69WR6YfUosZk/bGoOhhwAuohiSi2zI8cf0EPMhSNJ9ttJVnH1Qt7lUdkEECAJCW1TnAoH3Wbg/qsMFtkuN1kTRvczB8cxOKV5+NXPSIcOduhjlv7prCJdmz1PB66kzVXNzvOinZfLVjgPG8hFtjF1+B3o3vr5QDKElf17vTlTPCLZgGF+3QXa8sO+Pab/G2y6RGQenTvVGSHRHlCA3djL5i8lwAAR/TUuRa1H5ymhBa2MrF+7UIVdwVHXBL9BvDh5rV4WXvX7Y+vbBJOnAYPSNrylrvqxjp8
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RISC-V derives the current per-CPU offset from the CPU number and
__per_cpu_offset[], and uses generic this_cpu fallbacks that disable
local interrupts for read-modify-write operations.

Cache the per-CPU offset in thread_info and implement preemptible this_cpu
operations using recoverable GPR critical sections. Record the registers
used to form the per-CPU address so exception return can repair them if
the task resumes on a different CPU. Use native-width AMOs, Zabha for
subword operations when available, and masked LR/SC sequences otherwise.
Select HAVE_CMPXCHG_LOCAL for common per-CPU counter users.

The recoverable-GPR scheme follows the arm64 design. Only the protocol is
common, however: RISC-V uses a cached offset in thread_info, its own GPR
encoding and exception entry code, and AMO/LR/SC operation sequences.
Factoring these pieces into generic code would share little beyond the
field layout while coupling architecture entry paths, so keep the
implementation under arch/riscv.

As with arm64's SDEI path, independent NMI-like entry paths must
participate in the entry-state protocol directly. Keep the save, clear and
restore operations in common RISC-V assembly macros so SBI Supervisor
Software Events (SSE) can preserve an interrupted per-CPU operation. SBI
SSE support is developed separately and is not a dependency of this
series.

This version is based on next-20261203.

Previous version (v11):
https://lore.kernel.org/r/20261203135328.32990-1-cuiyunhui@bytedance.com

Changes since v11:

All changes below address issues reported by Sashiko:

- Fix the remaining RISC-V BPF private-stack prologue to use the cached
  per-CPU offset.
- Fix the migration-state layout to preserve existing thread_info field
  offsets, remove UP overhead, cover stack-overflow entry, prevent
  instrumentation of the noinstr return-path fixup, and avoid a redundant
  zero-state restore.
- Fix the GPR operand interface and avoid shadowed locals in common and
  exchange subword helpers.
- Fix typed wrappers and pointer-valued write, exchange and
  compare-and-exchange conversions for sparse.
- Fix the 128-bit compare-and-exchange fallback to preserve generic per-CPU
  pointer relocation and IRQ-state semantics.

Changes since v10:

- Rebase onto next-20261202.
- Share always-inline GPR helpers with exception-table handling and keep
  x0 distinct from the epc slot in pt_regs, as reported by Sashiko.
- Pass GPR protocol operand names explicitly, as suggested by David Laight.
- Share the RMW implementation between void and add-return operations;
  use the common AMO primitive for exchange as well. Preserve typed
  outputs and the original pointer-to-integer input conversions.
- Split common helpers into patch 3, followed by the operation classes.
- Update the cmpxchg-local support table in the same patch as Kconfig.

Additional benchmark results (v9 vs. v10):

Compared with v9, which disables preemption around per-CPU RMW
operations, the preemptible v10 implementation was better in 125 of
174 full-suite results, worse in 41, and unchanged in 8.

Full-suite results:

+-------------------------+----------------------------------------------------------+--------+----------------+----------------+------------------+
| Benchmark               | Result Class                                             | Better | v9             | v10            | Value change     |
+-------------------------+----------------------------------------------------------+--------+----------------+----------------+------------------+
| lmbench/lat-mem-rd      | size:4MB P:1 stride:128B rnd_read_lat (ns)               | Lower  |        26.6190 |        24.6890 |    -7.25% better |
|                         | size:4MB P:1 stride:128B seq_read_lat (ns)               | Lower  |        14.4920 |        14.3700 |    -0.84% better |
|                         | size:16MB P:1 stride:128B rnd_read_lat (ns)              | Lower  |        32.8840 |        33.3580 |     +1.44% worse |
|                         | size:16MB P:1 stride:128B seq_read_lat (ns)              | Lower  |        14.1460 |        13.5610 |    -4.14% better |
|                         | size:64MB P:1 stride:128B rnd_read_lat (ns)              | Lower  |        60.6420 |        60.4600 |    -0.30% better |
|                         | size:64MB P:1 stride:128B seq_read_lat (ns)              | Lower  |        22.6720 |        23.6330 |     +4.24% worse |
|                         | size:256MB P:1 stride:128B rnd_read_lat (ns)             | Lower  |       112.5330 |       111.3480 |    -1.05% better |
|                         | size:256MB P:1 stride:128B seq_read_lat (ns)             | Lower  |        33.7700 |        35.6260 |     +5.50% worse |
+-------------------------+----------------------------------------------------------+--------+----------------+----------------+------------------+
| micromm/fork            | fork: p:1, d:10 (seconds)                                | Lower  |       0.009629 |       0.008324 |   -13.55% better |
|                         | fork: p:512, d:10 (seconds)                              | Lower  |       0.005628 |       0.005571 |    -1.01% better |
+-------------------------+----------------------------------------------------------+--------+----------------+----------------+------------------+
| micromm/munmap          | munmap: p:1, d:10 (seconds)                              | Lower  |       0.049843 |       0.044534 |   -10.65% better |
|                         | munmap: p:512, d:10 (seconds)                            | Lower  |       0.016619 |       0.014086 |   -15.24% better |
+-------------------------+----------------------------------------------------------+--------+----------------+----------------+------------------+
| micromm/vmalloc         | fix_align_alloc_test: p:1, h:0, l:500000 (usec)          | Lower  |      730413.00 |      728697.00 |    -0.23% better |
|                         | fix_size_alloc_test: p:1, h:0, l:500000 (usec)           | Lower  |      474259.00 |      465960.00 |    -1.75% better |
|                         | fix_size_alloc_test: p:4, h:0, l:500000 (usec)           | Lower  |      563186.00 |      550898.00 |    -2.18% better |
|                         | fix_size_alloc_test: p:16, h:0, l:500000 (usec)          | Lower  |     1155390.00 |     1101303.00 |    -4.68% better |
|                         | fix_size_alloc_test: p:16, h:1, l:500000 (usec)          | Lower  |     1155940.00 |     1104025.00 |    -4.49% better |
|                         | fix_size_alloc_test: p:64, h:0, l:100000 (usec)          | Lower  |      663881.00 |      616397.00 |    -7.15% better |
|                         | fix_size_alloc_test: p:64, h:1, l:100000 (usec)          | Lower  |      665416.00 |      617008.00 |    -7.27% better |
|                         | fix_size_alloc_test: p:256, h:0, l:100000 (usec)         | Lower  |     2916658.00 |     2643424.00 |    -9.37% better |
|                         | fix_size_alloc_test: p:256, h:1, l:100000 (usec)         | Lower  |     3041097.00 |     2802723.00 |    -7.84% better |
|                         | fix_size_alloc_test: p:512, h:0, l:100000 (usec)         | Lower  |     6653643.00 |     6193891.00 |    -6.91% better |
|                         | fix_size_alloc_test: p:512, h:1, l:100000 (usec)         | Lower  |     5768634.00 |     5254692.00 |    -8.91% better |
|                         | full_fit_alloc_test: p:1, h:0, l:500000 (usec)           | Lower  |      704128.00 |      687529.00 |    -2.36% better |
|                         | kvfree_rcu_1_arg_vmalloc_test: p:1, h:0, l:500000 (usec) | Lower  |      645524.00 |      619581.00 |    -4.02% better |
|                         | kvfree_rcu_2_arg_vmalloc_test: p:1, h:0, l:500000 (usec) | Lower  |      649019.00 |      629164.00 |    -3.06% better |
|                         | long_busy_list_alloc_test: p:1, h:0, l:500000 (usec)     | Lower  |     5795539.00 |     5465925.00 |    -5.69% better |
|                         | pcpu_alloc_test: p:1, h:0, l:500000 (usec)               | Lower  |      112804.00 |      106390.00 |    -5.69% better |
|                         | random_size_align_alloc_test: p:1, h:0, l:500000 (usec)  | Lower  |      874236.00 |      838639.00 |    -4.07% better |
|                         | random_size_alloc_test: p:1, h:0, l:500000 (usec)        | Lower  |     3025540.00 |     2821929.00 |    -6.73% better |
|                         | vm_map_ram_test: p:1, h:0, l:500000 (usec)               | Lower  |      152701.00 |      128499.00 |   -15.85% better |
+-------------------------+----------------------------------------------------------+--------+----------------+----------------+------------------+
| mmtests/hackbench       | hackbench-process-pipes-1 (seconds)                      | Lower  |       0.254000 |       0.263000 |     +3.54% worse |
|                         | hackbench-process-pipes-4 (seconds)                      | Lower  |       0.781000 |       0.809000 |     +3.59% worse |
|                         | hackbench-process-pipes-7 (seconds)                      | Lower  |         1.1930 |         1.1500 |    -3.60% better |
|                         | hackbench-process-pipes-12 (seconds)                     | Lower  |         1.8080 |         1.8340 |     +1.44% worse |
|                         | hackbench-process-pipes-21 (seconds)                     | Lower  |         2.7880 |         2.7690 |    -0.68% better |
|                         | hackbench-process-pipes-30 (seconds)                     | Lower  |         3.7400 |         3.7250 |    -0.40% better |
|                         | hackbench-process-pipes-48 (seconds)                     | Lower  |         5.6080 |         5.5810 |    -0.48% better |
|                         | hackbench-process-pipes-79 (seconds)                     | Lower  |         8.7140 |         8.7000 |    -0.16% better |
|                         | hackbench-process-pipes-110 (seconds)                    | Lower  |        11.9490 |        11.8520 |    -0.81% better |
|                         | hackbench-process-pipes-141 (seconds)                    | Lower  |        15.0550 |        14.9920 |    -0.42% better |
|                         | hackbench-process-pipes-172 (seconds)                    | Lower  |        18.2490 |        18.0760 |    -0.95% better |
|                         | hackbench-process-pipes-203 (seconds)                    | Lower  |        21.4070 |        21.2500 |    -0.73% better |
|                         | hackbench-process-pipes-234 (seconds)                    | Lower  |        24.5750 |        24.3840 |    -0.78% better |
|                         | hackbench-process-pipes-256 (seconds)                    | Lower  |        26.7710 |        26.6390 |    -0.49% better |
|                         | hackbench-process-sockets-1 (seconds)                    | Lower  |       0.511000 |       0.520000 |     +1.76% worse |
|                         | hackbench-process-sockets-4 (seconds)                    | Lower  |         1.1670 |         1.1760 |     +0.77% worse |
|                         | hackbench-process-sockets-7 (seconds)                    | Lower  |         1.8470 |         1.8320 |    -0.81% better |
|                         | hackbench-process-sockets-12 (seconds)                   | Lower  |         3.0650 |         3.0500 |    -0.49% better |
|                         | hackbench-process-sockets-21 (seconds)                   | Lower  |         5.4300 |         5.4170 |    -0.24% better |
|                         | hackbench-process-sockets-30 (seconds)                   | Lower  |         7.9250 |         7.9030 |    -0.28% better |
|                         | hackbench-process-sockets-48 (seconds)                   | Lower  |        13.0520 |        12.9270 |    -0.96% better |
|                         | hackbench-process-sockets-79 (seconds)                   | Lower  |        21.9220 |        21.8600 |    -0.28% better |
|                         | hackbench-process-sockets-110 (seconds)                  | Lower  |        31.1200 |        30.9530 |    -0.54% better |
|                         | hackbench-process-sockets-141 (seconds)                  | Lower  |        40.4780 |        40.3250 |    -0.38% better |
|                         | hackbench-process-sockets-172 (seconds)                  | Lower  |        50.1010 |        49.9360 |    -0.33% better |
|                         | hackbench-process-sockets-203 (seconds)                  | Lower  |        59.8770 |        59.6810 |    -0.33% better |
|                         | hackbench-process-sockets-234 (seconds)                  | Lower  |        69.7730 |        69.4610 |    -0.45% better |
|                         | hackbench-process-sockets-256 (seconds)                  | Lower  |        76.7300 |        76.3810 |    -0.45% better |
|                         | hackbench-thread-pipes-1 (seconds)                       | Lower  |       0.283000 |       0.260000 |    -8.13% better |
|                         | hackbench-thread-pipes-4 (seconds)                       | Lower  |       0.856000 |       0.870000 |     +1.64% worse |
|                         | hackbench-thread-pipes-7 (seconds)                       | Lower  |         1.3550 |         1.3250 |    -2.21% better |
|                         | hackbench-thread-pipes-12 (seconds)                      | Lower  |         1.9980 |         2.0130 |     +0.75% worse |
|                         | hackbench-thread-pipes-21 (seconds)                      | Lower  |         3.0800 |         3.0970 |     +0.55% worse |
|                         | hackbench-thread-pipes-30 (seconds)                      | Lower  |         4.1150 |         4.1310 |     +0.39% worse |
|                         | hackbench-thread-pipes-48 (seconds)                      | Lower  |         6.0770 |         6.0240 |    -0.87% better |
|                         | hackbench-thread-pipes-79 (seconds)                      | Lower  |         9.3780 |         9.2730 |    -1.12% better |
|                         | hackbench-thread-pipes-110 (seconds)                     | Lower  |        12.7690 |        12.6950 |    -0.58% better |
|                         | hackbench-thread-pipes-141 (seconds)                     | Lower  |        16.1010 |        15.9940 |    -0.66% better |
|                         | hackbench-thread-pipes-172 (seconds)                     | Lower  |        19.3980 |        19.0990 |    -1.54% better |
|                         | hackbench-thread-pipes-203 (seconds)                     | Lower  |        22.7110 |        22.3700 |    -1.50% better |
|                         | hackbench-thread-pipes-234 (seconds)                     | Lower  |        25.9580 |        25.9340 |    -0.09% better |
|                         | hackbench-thread-pipes-256 (seconds)                     | Lower  |        28.3330 |        28.0820 |    -0.89% better |
|                         | hackbench-thread-sockets-1 (seconds)                     | Lower  |       0.496000 |       0.468000 |    -5.65% better |
|                         | hackbench-thread-sockets-4 (seconds)                     | Lower  |         1.2080 |         1.2010 |    -0.58% better |
|                         | hackbench-thread-sockets-7 (seconds)                     | Lower  |         1.9020 |         1.9130 |     +0.58% worse |
|                         | hackbench-thread-sockets-12 (seconds)                    | Lower  |         3.0880 |         3.0740 |    -0.45% better |
|                         | hackbench-thread-sockets-21 (seconds)                    | Lower  |         5.4020 |         5.3330 |    -1.28% better |
|                         | hackbench-thread-sockets-30 (seconds)                    | Lower  |         7.8620 |         7.7810 |    -1.03% better |
|                         | hackbench-thread-sockets-48 (seconds)                    | Lower  |        12.9010 |        12.8100 |    -0.71% better |
|                         | hackbench-thread-sockets-79 (seconds)                    | Lower  |        21.7640 |        21.6060 |    -0.73% better |
|                         | hackbench-thread-sockets-110 (seconds)                   | Lower  |        30.7970 |        30.5640 |    -0.76% better |
|                         | hackbench-thread-sockets-141 (seconds)                   | Lower  |        40.1350 |        39.8600 |    -0.69% better |
|                         | hackbench-thread-sockets-172 (seconds)                   | Lower  |        49.4890 |        49.2010 |    -0.58% better |
|                         | hackbench-thread-sockets-203 (seconds)                   | Lower  |        59.1620 |        58.6650 |    -0.84% better |
|                         | hackbench-thread-sockets-234 (seconds)                   | Lower  |        68.7690 |        68.3610 |    -0.59% better |
|                         | hackbench-thread-sockets-256 (seconds)                   | Lower  |        75.6150 |        75.0600 |    -0.73% better |
+-------------------------+----------------------------------------------------------+--------+----------------+----------------+------------------+
| mmtests/kernbench       | kernbench-elsp-32 (seconds)                              | Lower  |       866.6114 |       865.3174 |    -0.15% better |
|                         | kernbench-syst-32 (seconds)                              | Lower  |       994.1059 |       967.4799 |    -2.68% better |
|                         | kernbench-user-32 (seconds)                              | Lower  |       24849.41 |       24837.62 |    -0.05% better |
+-------------------------+----------------------------------------------------------+--------+----------------+----------------+------------------+
| mmtests/sysbench-cpu    | sysbenchcpu-1 (ops/second)                               | Higher |       631.7800 |       631.5800 |     -0.03% worse |
|                         | sysbenchcpu-4 (ops/second)                               | Higher |        2526.93 |        2526.96 |  +0.0012% better |
|                         | sysbenchcpu-7 (ops/second)                               | Higher |        4422.28 |        4422.45 |  +0.0038% better |
|                         | sysbenchcpu-12 (ops/second)                              | Higher |        7581.49 |        7581.41 |   -0.0011% worse |
|                         | sysbenchcpu-21 (ops/second)                              | Higher |       13267.27 |       13267.25 |   -0.0002% worse |
|                         | sysbenchcpu-30 (ops/second)                              | Higher |       18948.00 |       18952.26 |    +0.02% better |
|                         | sysbenchcpu-48 (ops/second)                              | Higher |       20198.14 |       20181.18 |     -0.08% worse |
|                         | sysbenchcpu-79 (ops/second)                              | Higher |       20191.20 |       20189.42 |     -0.01% worse |
|                         | sysbenchcpu-110 (ops/second)                             | Higher |       20190.79 |       20197.18 |    +0.03% better |
|                         | sysbenchcpu-128 (ops/second)                             | Higher |       20193.14 |       20193.02 |   -0.0006% worse |
+-------------------------+----------------------------------------------------------+--------+----------------+----------------+------------------+
| mmtests/sysbench-mutex  | sysbenchmutex-1 (ms)                                     | Lower  |       169.4300 |       169.4100 |    -0.01% better |
|                         | sysbenchmutex-4 (ms)                                     | Lower  |       180.0300 |       179.9900 |    -0.02% better |
|                         | sysbenchmutex-7 (ms)                                     | Lower  |       180.6400 |       181.1000 |     +0.25% worse |
|                         | sysbenchmutex-12 (ms)                                    | Lower  |       181.7300 |       181.8200 |     +0.05% worse |
|                         | sysbenchmutex-21 (ms)                                    | Lower  |       182.3100 |       182.2200 |    -0.05% better |
|                         | sysbenchmutex-30 (ms)                                    | Lower  |       180.6600 |       180.5600 |    -0.06% better |
|                         | sysbenchmutex-48 (ms)                                    | Lower  |       248.5800 |       249.6300 |     +0.42% worse |
|                         | sysbenchmutex-79 (ms)                                    | Lower  |       417.2400 |       416.1900 |    -0.25% better |
|                         | sysbenchmutex-110 (ms)                                   | Lower  |       581.3000 |       581.4300 |     +0.02% worse |
|                         | sysbenchmutex-128 (ms)                                   | Lower  |       685.5700 |       654.6700 |    -4.51% better |
+-------------------------+----------------------------------------------------------+--------+----------------+----------------+------------------+
| mmtests/sysbench-thread | sysbenchthread-1 (ms)                                    | Lower  |       0.340000 |       0.350000 |     +2.94% worse |
|                         | sysbenchthread-4 (ms)                                    | Lower  |       0.460000 |       0.430000 |    -6.52% better |
|                         | sysbenchthread-7 (ms)                                    | Lower  |         2.8600 |         2.6600 |    -6.99% better |
|                         | sysbenchthread-12 (ms)                                   | Lower  |         4.6500 |         3.6800 |   -20.86% better |
|                         | sysbenchthread-21 (ms)                                   | Lower  |        15.2700 |        15.5500 |     +1.83% worse |
|                         | sysbenchthread-30 (ms)                                   | Lower  |        23.9500 |        23.9500 | +0.00% unchanged |
|                         | sysbenchthread-48 (ms)                                   | Lower  |        84.4700 |        81.4800 |    -3.54% better |
|                         | sysbenchthread-79 (ms)                                   | Lower  |       186.5400 |       158.6300 |   -14.96% better |
|                         | sysbenchthread-110 (ms)                                  | Lower  |       297.9200 |       235.7400 |   -20.87% better |
|                         | sysbenchthread-128 (ms)                                  | Lower  |       397.3900 |       356.7000 |   -10.24% better |
+-------------------------+----------------------------------------------------------+--------+----------------+----------------+------------------+
| perf/futex              | hash (ops/sec)                                           | Higher |     2067692.00 |      304671.00 |    -85.27% worse |
|                         | lock-pi (ops/sec)                                        | Higher |       541.0000 |       541.0000 | +0.00% unchanged |
|                         | requeue (ms)                                             | Lower  |       0.017600 |       0.016900 |    -3.98% better |
|                         | wake (ms)                                                | Lower  |       0.037800 |       0.047000 |    +24.34% worse |
|                         | wake-parallel (ms)                                       | Lower  |       0.002500 |       0.002300 |    -8.00% better |
+-------------------------+----------------------------------------------------------+--------+----------------+----------------+------------------+
| perf/mem                | memset -k 1GB -f default -s 16GB (bytes/sec)             | Higher | 36656487161.92 | 36609462638.74 |     -0.13% worse |
|                         | mmap -p 1GB -f demand -s 32GB -l 5 (bytes/sec)           | Higher | 47179232199.05 | 51227254981.66 |    +8.58% better |
|                         | mmap -p 4KB -f demand -s 32GB -l 5 (bytes/sec)           | Higher |  1743560227.42 |  1559118225.60 |    -10.58% worse |
+-------------------------+----------------------------------------------------------+--------+----------------+----------------+------------------+
| perf/sched              | messaging -l 10000 (sec)                                 | Lower  |         2.5860 |         2.5500 |    -1.39% better |
|                         | pipe (ops/sec)                                           | Higher |      409742.00 |      482570.00 |   +17.77% better |
|                         | seccomp-notify (ops/sec)                                 | Higher |      173488.00 |      175578.00 |    +1.20% better |
+-------------------------+----------------------------------------------------------+--------+----------------+----------------+------------------+
| perf/syscall            | basic (ops/sec)                                          | Higher |     8613932.00 |     8534993.00 |     -0.92% worse |
|                         | execve (ops/sec)                                         | Higher |        3177.00 |        3197.00 |    +0.63% better |
|                         | fork (ops/sec)                                           | Higher |        8837.00 |        9098.00 |    +2.95% better |
|                         | getpgid (ops/sec)                                        | Higher |     8627107.00 |     8622726.00 |     -0.05% worse |
+-------------------------+----------------------------------------------------------+--------+----------------+----------------+------------------+
| sockperf/echo-lat-tcp   | ping-pong m:64B t:10s, avg_latency (usec)                | Lower  |         6.2880 |         6.1970 |    -1.45% better |
|                         | ping-pong m:64B t:10s, latency_p99 (usec)                | Lower  |         6.4940 |         6.4050 |    -1.37% better |
|                         | ping-pong m:256B t:10s, avg_latency (usec)               | Lower  |         6.3740 |         6.1720 |    -3.17% better |
|                         | ping-pong m:256B t:10s, latency_p99 (usec)               | Lower  |         6.7850 |         6.5700 |    -3.17% better |
|                         | ping-pong m:1024B t:10s, avg_latency (usec)              | Lower  |         6.6480 |         6.3580 |    -4.36% better |
|                         | ping-pong m:1024B t:10s, latency_p99 (usec)              | Lower  |         7.0250 |         6.7740 |    -3.57% better |
+-------------------------+----------------------------------------------------------+--------+----------------+----------------+------------------+
| sockperf/echo-lat-udp   | ping-pong m:64B t:10s, avg_latency (usec)                | Lower  |         4.8730 |         4.8540 |    -0.39% better |
|                         | ping-pong m:64B t:10s, latency_p99 (usec)                | Lower  |         4.9690 |         4.9340 |    -0.70% better |
|                         | ping-pong m:256B t:10s, avg_latency (usec)               | Lower  |         4.8530 |         4.7940 |    -1.22% better |
|                         | ping-pong m:256B t:10s, latency_p99 (usec)               | Lower  |         4.9250 |         4.8750 |    -1.02% better |
|                         | ping-pong m:1024B t:10s, avg_latency (usec)              | Lower  |         5.1370 |         4.9760 |    -3.13% better |
|                         | ping-pong m:1024B t:10s, latency_p99 (usec)              | Lower  |         5.2200 |         5.0500 |    -3.26% better |
+-------------------------+----------------------------------------------------------+--------+----------------+----------------+------------------+
| sockperf/packet-tp-tcp  | throughput m:64B t:10s, msg_rate (msg/sec)               | Higher |     1148912.00 |     1009929.00 |    -12.10% worse |
|                         | throughput m:64B t:10s, throughput_mbps (Mbps)           | Higher |       560.9920 |       493.1290 |    -12.10% worse |
|                         | throughput m:256B t:10s, msg_rate (msg/sec)              | Higher |     2008960.00 |     1983810.00 |     -1.25% worse |
|                         | throughput m:256B t:10s, throughput_mbps (Mbps)          | Higher |        3923.75 |        3874.63 |     -1.25% worse |
|                         | throughput m:1024B t:10s, msg_rate (msg/sec)             | Higher |     1491569.00 |     1488793.00 |     -0.19% worse |
|                         | throughput m:1024B t:10s, throughput_mbps (Mbps)         | Higher |       11652.88 |       11631.19 |     -0.19% worse |
|                         | throughput m:1472B t:10s, msg_rate (msg/sec)             | Higher |     1262055.00 |     1278946.00 |    +1.34% better |
|                         | throughput m:1472B t:10s, throughput_mbps (Mbps)         | Higher |       14173.47 |       14363.16 |    +1.34% better |
+-------------------------+----------------------------------------------------------+--------+----------------+----------------+------------------+
| sockperf/packet-tp-udp  | throughput m:64B t:10s, msg_rate (msg/sec)               | Higher |      485145.00 |      490886.00 |    +1.18% better |
|                         | throughput m:64B t:10s, throughput_mbps (Mbps)           | Higher |       236.8870 |       239.6900 |    +1.18% better |
|                         | throughput m:256B t:10s, msg_rate (msg/sec)              | Higher |      482665.00 |      487222.00 |    +0.94% better |
|                         | throughput m:256B t:10s, throughput_mbps (Mbps)          | Higher |       942.7050 |       951.6050 |    +0.94% better |
|                         | throughput m:1024B t:10s, msg_rate (msg/sec)             | Higher |      438805.00 |      455347.00 |    +3.77% better |
|                         | throughput m:1024B t:10s, throughput_mbps (Mbps)         | Higher |        3428.16 |        3557.40 |    +3.77% better |
|                         | throughput m:1472B t:10s, msg_rate (msg/sec)             | Higher |      431885.00 |      448922.00 |    +3.94% better |
|                         | throughput m:1472B t:10s, throughput_mbps (Mbps)         | Higher |        4850.27 |        5041.60 |    +3.94% better |
+-------------------------+----------------------------------------------------------+--------+----------------+----------------+------------------+
| speedometer/v2.0        | score (runs/min)                                         | Higher |       104.0000 |       103.0000 |     -0.96% worse |
+-------------------------+----------------------------------------------------------+--------+----------------+----------------+------------------+
| speedometer/v2.1        | score (runs/min)                                         | Higher |       103.0000 |       104.0000 |    +0.97% better |
+-------------------------+----------------------------------------------------------+--------+----------------+----------------+------------------+
| syscall/getpid          | mean (ns)                                                | Lower  |       132.0000 |       133.0000 |     +0.76% worse |
|                         | p99 (ns)                                                 | Lower  |       140.0000 |       140.0000 | +0.00% unchanged |
|                         | p99.9 (ns)                                               | Lower  |       140.0000 |       140.0000 | +0.00% unchanged |
+-------------------------+----------------------------------------------------------+--------+----------------+----------------+------------------+
| syscall/getppid         | mean (ns)                                                | Lower  |       136.0000 |       137.0000 |     +0.74% worse |
|                         | p99 (ns)                                                 | Lower  |       140.0000 |       140.0000 | +0.00% unchanged |
|                         | p99.9 (ns)                                               | Lower  |       140.0000 |       140.0000 | +0.00% unchanged |
+-------------------------+----------------------------------------------------------+--------+----------------+----------------+------------------+
| syscall/invalid         | mean (ns)                                                | Lower  |       125.0000 |       128.0000 |     +2.40% worse |
|                         | p99 (ns)                                                 | Lower  |       130.0000 |       130.0000 | +0.00% unchanged |
|                         | p99.9 (ns)                                               | Lower  |       130.0000 |       130.0000 | +0.00% unchanged |
+-------------------------+----------------------------------------------------------+--------+----------------+----------------+------------------+

Focused follow-up results:

+------------------------+----------------------------------------------------------+--------+---------------+---------------+------------------+
| Benchmark              | Result Class                                             | Better | v9 median     | v10 median    | Value change     |
+------------------------+----------------------------------------------------------+--------+---------------+---------------+------------------+
| lmbench/lat-mem-rd     | size:16MB P:1 stride:128B seq_read_lat (ns)              | Lower  |        5.5695 |        3.8965 |   -30.04% better |
|                        | size:256MB P:1 stride:128B seq_read_lat (ns)             | Lower  |       32.5340 |       32.5300 |    -0.01% better |
+------------------------+----------------------------------------------------------+--------+---------------+---------------+------------------+
| micromm/munmap         | munmap: p:1, d:10 (seconds)                              | Lower  |      0.047575 |      0.044289 |    -6.91% better |
+------------------------+----------------------------------------------------------+--------+---------------+---------------+------------------+
| micromm/vmalloc        | fix_align_alloc_test: p:1, h:0, l:500000 (usec)          | Lower  |     754962.50 |     736697.00 |    -2.42% better |
|                        | fix_size_alloc_test: p:1, h:0, l:500000 (usec)           | Lower  |     483472.50 |     477528.50 |    -1.23% better |
|                        | fix_size_alloc_test: p:4, h:0, l:500000 (usec)           | Lower  |     571667.50 |     559921.50 |    -2.05% better |
|                        | fix_size_alloc_test: p:16, h:0, l:500000 (usec)          | Lower  |    1160889.50 |    1106664.50 |    -4.67% better |
|                        | fix_size_alloc_test: p:16, h:1, l:500000 (usec)          | Lower  |    1159897.00 |    1107734.00 |    -4.50% better |
|                        | fix_size_alloc_test: p:64, h:0, l:100000 (usec)          | Lower  |     665350.50 |     618978.00 |    -6.97% better |
|                        | fix_size_alloc_test: p:64, h:1, l:100000 (usec)          | Lower  |     667655.00 |     621521.50 |    -6.91% better |
|                        | fix_size_alloc_test: p:256, h:0, l:100000 (usec)         | Lower  |    2901193.00 |    2657711.50 |    -8.39% better |
|                        | fix_size_alloc_test: p:256, h:1, l:100000 (usec)         | Lower  |    3031306.50 |    2770959.00 |    -8.59% better |
|                        | fix_size_alloc_test: p:512, h:0, l:100000 (usec)         | Lower  |    6608133.50 |    6233210.00 |    -5.67% better |
|                        | fix_size_alloc_test: p:512, h:1, l:100000 (usec)         | Lower  |    5731815.50 |    5373078.00 |    -6.26% better |
|                        | full_fit_alloc_test: p:1, h:0, l:500000 (usec)           | Lower  |     763408.50 |     745992.50 |    -2.28% better |
|                        | kvfree_rcu_1_arg_vmalloc_test: p:1, h:0, l:500000 (usec) | Lower  |     632521.50 |     640865.50 |     +1.32% worse |
|                        | kvfree_rcu_2_arg_vmalloc_test: p:1, h:0, l:500000 (usec) | Lower  |     624654.50 |     629378.00 |     +0.76% worse |
|                        | long_busy_list_alloc_test: p:1, h:0, l:500000 (usec)     | Lower  |    5936540.50 |    5615995.50 |    -5.40% better |
|                        | pcpu_alloc_test: p:1, h:0, l:500000 (usec)               | Lower  |     113027.00 |     106170.50 |    -6.07% better |
|                        | random_size_align_alloc_test: p:1, h:0, l:500000 (usec)  | Lower  |     866112.00 |     851073.00 |    -1.74% better |
|                        | random_size_alloc_test: p:1, h:0, l:500000 (usec)        | Lower  |    3036474.00 |    2842874.50 |    -6.38% better |
|                        | vm_map_ram_test: p:1, h:0, l:500000 (usec)               | Lower  |     148239.50 |     133500.50 |    -9.94% better |
+------------------------+----------------------------------------------------------+--------+---------------+---------------+------------------+
| mmtests/sysbench-cpu   | sysbenchcpu-30 (ops/second)                              | Higher |      18950.26 |      18949.75 |   -0.0027% worse |
+------------------------+----------------------------------------------------------+--------+---------------+---------------+------------------+
| perf/futex             | hash (ops/sec)                                           | Higher |     569218.50 |    2437354.00 |  +328.19% better |
|                        | wake (ms)                                                | Lower  |      0.041650 |      0.038600 |    -7.32% better |
|                        | wake-parallel (ms)                                       | Lower  |      0.002100 |      0.001950 |    -7.14% better |
+------------------------+----------------------------------------------------------+--------+---------------+---------------+------------------+
| perf/mem               | mmap -p 4KB -f demand -s 32GB -l 5 (bytes/sec)           | Higher | 3403421742.79 | 3510746533.07 |    +3.15% better |
+------------------------+----------------------------------------------------------+--------+---------------+---------------+------------------+
| perf/sched             | pipe (ops/sec)                                           | Higher |     485044.00 |     507518.00 |    +4.63% better |
+------------------------+----------------------------------------------------------+--------+---------------+---------------+------------------+
| perf/syscall           | basic (ops/sec)                                          | Higher |    8615089.50 |    8535332.50 |     -0.93% worse |
+------------------------+----------------------------------------------------------+--------+---------------+---------------+------------------+
| sockperf/packet-tp-tcp | throughput m:64B t:10s, msg_rate (msg/sec)               | Higher |    1068231.00 |    1070331.50 |    +0.20% better |
|                        | throughput m:64B t:10s, throughput_mbps (Mbps)           | Higher |      521.5970 |      522.6230 |    +0.20% better |
+------------------------+----------------------------------------------------------+--------+---------------+---------------+------------------+
| syscall/getpid         | mean (ns)                                                | Lower  |      132.0000 |      133.0000 |     +0.76% worse |
|                        | p99 (ns)                                                 | Lower  |      140.0000 |      140.0000 | +0.00% unchanged |
|                        | p99.9 (ns)                                               | Lower  |      140.0000 |      140.0000 | +0.00% unchanged |
+------------------------+----------------------------------------------------------+--------+---------------+---------------+------------------+
| syscall/getppid        | mean (ns)                                                | Lower  |      135.5000 |      137.0000 |     +1.11% worse |
|                        | p99 (ns)                                                 | Lower  |      140.0000 |      140.0000 | +0.00% unchanged |
|                        | p99.9 (ns)                                               | Lower  |      140.0000 |      140.0000 | +0.00% unchanged |
+------------------------+----------------------------------------------------------+--------+---------------+---------------+------------------+
| syscall/invalid        | mean (ns)                                                | Lower  |      125.0000 |      127.0000 |     +1.60% worse |
|                        | p99 (ns)                                                 | Lower  |      130.0000 |      130.0000 | +0.00% unchanged |
|                        | p99.9 (ns)                                               | Lower  |      130.0000 |      130.0000 | +0.00% unchanged |
+------------------------+----------------------------------------------------------+--------+---------------+---------------+------------------+

Changes since v9 (v10):

- Rework the this_cpu operations to remain preemptible using recoverable
  GPR critical sections, as suggested by David Laight and Jisheng Zhang.
- Put the cached per-CPU offset first, then split the exception/fixup
  infrastructure and operation classes into independently reviewable
  patches.
- Keep GPR-state save and restore in reusable assembly macros for NMI-like
  entry paths such as SBI SSE.
- Keep masked LR/SC cmpxchg operands XLEN-wide so RV64 high-byte and
  high-halfword comparisons are not affected by LR.W sign extension.
- Force both halves of the AMOCAS.Q new value into fixed registers so the
  implicit register pair remains valid when either half is zero.
- Use TYPEOF_UNQUAL() in wrappers and fully parenthesize this_cpu_write()
  values.

Changes since v8 (v9):

- Drop the PIO helper patch, which has already been merged.
- Rename the first patch and update its changelog as suggested by
  Davidlohr Bueso.
- Use value-returning AMOs instead of rd=x0 for CPU-local operations.
- Remove unnecessary memory clobbers from the new relaxed AMO and LR/SC
  code.
- Use .option arch,+zabha for the Zabha inline asm, matching the
  existing RISC-V cmpxchg implementation.
- Isolate arch_cmpxchg_relaxed() behind typed always-inline helpers to
  avoid macro variable capture while preserving atomic instrumentation.
- Make the cmpxchg128 fallback use the already resolved per-CPU pointer,
  avoiding the same macro variable capture.
- Copy the cached per-CPU offset from prev to next during context switch,
  as suggested by Thomas Gleixner.
- Initialize secondary idle tasks in the common startup path, covering
  parallel bringup and CPU hotplug, and remove the duplicate initialization
  from smp_callin(), as reported by Sashiko.
- Select HAVE_CMPXCHG_LOCAL in a separate patch.

Yunhui Cui (10):
  riscv: store percpu offset into thread_info
  riscv: add infrastructure for preemptible this_cpu operations
  riscv: add common helpers for preemptible this_cpu operations
  riscv: implement preemptible this_cpu read and write operations
  riscv: implement preemptible this_cpu void RMW operations
  riscv: implement preemptible this_cpu add_return operations
  riscv: implement preemptible this_cpu xchg operations
  riscv: implement preemptible this_cpu cmpxchg operations
  riscv: implement preemptible this_cpu cmpxchg128
  riscv: select HAVE_CMPXCHG_LOCAL

 .../locking/cmpxchg-local/arch-support.txt    |   2 +-
 arch/riscv/Kconfig                            |   1 +
 arch/riscv/include/asm/asm.h                  |  27 +-
 arch/riscv/include/asm/percpu.h               | 565 ++++++++++++++++++
 arch/riscv/include/asm/ptrace.h               |  26 +
 arch/riscv/include/asm/switch_to.h            |   9 +
 arch/riscv/include/asm/thread_info.h          |   8 +-
 arch/riscv/kernel/Makefile                    |   6 +
 arch/riscv/kernel/asm-offsets.c               |   8 +-
 arch/riscv/kernel/entry-common.c              |  30 +
 arch/riscv/kernel/entry.S                     |  17 +
 arch/riscv/kernel/smpboot.c                   |  10 +-
 arch/riscv/mm/extable.c                       |  18 -
 arch/riscv/net/bpf_jit_comp64.c               |  15 +-
 14 files changed, 702 insertions(+), 40 deletions(-)
 create mode 100644 arch/riscv/include/asm/percpu.h
 create mode 100644 arch/riscv/kernel/entry-common.c


base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
-- 
2.39.5


