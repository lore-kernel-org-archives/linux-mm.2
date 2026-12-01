Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A5CD2606A339
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fR4f70MF
Received: by kanga.kvack.org (Postfix)
	id B1EB86B05B4; Tue,  1 Dec 2026 04:19:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AA8336B05B5; Tue,  1 Dec 2026 04:19:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 96FEA6B05B6; Tue,  1 Dec 2026 04:19:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 658FC6B05B4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:19:11 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D60BC1C4801
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:19:10 +0000 (UTC)
X-FDA: 85494865260.26.425C4E9
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	by imf03.hostedemail.com (Postfix) with ESMTP id 1C9432000B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:19:08 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fR4f70MF;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf03.hostedemail.com: domain of yphbchou0911@gmail.com designates 209.85.215.169 as permitted sender) smtp.mailfrom=yphbchou0911@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796116749;
	b=E8DGs93/TaoU4y/aDpDiKdlumVB6z8y/Q1+DrfqhiXUZKRAdiM7jG5uulYLJd5hzX4ePiA
	rHhWSDnPtwjlfGAUMK4QyA7mJdr+TtZ8AuXPK+tw6ve+5l37EFYKXMCQCQQOw3SGTYh+tA
	5RmP7sTxzT2Zt/JHAIrZQeZiJQ2WzGY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796116749;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=PuqGdUebGjaauxV9S4jk6QrHUxD+tSEJrXrLzLHOSRQ=;
	b=1HmZUwf184Ns8ypRX4slixL6fnMAur4u20aTq6V5EklvAXfRS9Lpzrxeta8FLnycR73e2q
	ZpAqGugZJpFwBAZtspJ/mL00fcmA3kjOfA7lOHq8YAA5qB6p7d8y0HjXw300EEGsTqi4ui
	f/6vDXfehcQQ5bsd4PUIOQj3BWaeqP0=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fR4f70MF;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf03.hostedemail.com: domain of yphbchou0911@gmail.com designates 209.85.215.169 as permitted sender) smtp.mailfrom=yphbchou0911@gmail.com
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cdab938dc83so4562946a12.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 01:19:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116748; x=1796721548; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PuqGdUebGjaauxV9S4jk6QrHUxD+tSEJrXrLzLHOSRQ=;
        b=fR4f70MF7/ZRupBR438kr+4+tzuevNAJH6CG6NY1EsTdERpFoOQ+GVcUo9T55ahVUw
         bjEmLXeF7BrwnczoIMB9YyEkUaacllITXONeZCVJyd23wZ7HO2H0UmK4fhVII24sCn1l
         TWMZiIYgw/kG5SoqYPYq16sEL7BEbJgVULNa7dWBt8FpkWxyCn77cNJbuJZdjj+9PKBC
         WJQ6i012zeVmC1VvogMfDdPt9M4AquHSPuLsaV3tW0J4eIcRwW78o+Hq66vkz3iu9taA
         w7E9O9D0htxqcd3kHOfBTWbShL8d8GhxS4ZhqNYpkqtFkuTTKc2jFwbrXWB5jlK5epEB
         nrKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116748; x=1796721548;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PuqGdUebGjaauxV9S4jk6QrHUxD+tSEJrXrLzLHOSRQ=;
        b=0/jE/oBxBp/tBzurk4H3jHobTTXF8bCcErndWQjAAdlWawvrjKTwgmLwk7zf6dN00s
         6cS11a9kPzZIH9sQMG9o97zHuofZGYWp37Ad513Ox14daJmftcdIY2c5ridh+5K4riQ9
         jXz89UPCNAyf26g51cd2S0nbinLnmmRieKAZKUJlykiQEdpI/fdfSBekujpFDv4r9gMg
         MWu9W1u4p2EBl1qSbw+WSdTAVY1FlTtIFhKyMhohck/AxyriynZXZXkkRybuybKEP3j2
         EXpbp/7qN0ZdssIR57PB8hCOPBMo1OrIpi+fYm52OC00DtZOIJudSJoiv/f51cSx4DR/
         nuQg==
X-Forwarded-Encrypted: i=1; AL+hErEHG3Iii33oH3zyMJ/N06G05dmsZdtGiiuyHkCo9y+es2W1OmTwL2l9vzDFzhfxQF6+1t3ZmGTiZA==@kvack.org
X-Gm-Message-State: APuU4Z/eV48Hstx3GzNP0K7qBUYZ1xKgTShAdQB1KNS8vfjTfFvjPYfl
	aFwkeobG+vnqFrey+LyY/36A3HphTnZBUk2Z/zdK2OgzsxJOZpKiprUS
X-Gm-Gg: AZFdTZdaJ5x/0j3tLQtku0+Uo4yf/Fa1dyojyShEredjJbtsbAuHIhLPNGmkBCHeIOB
	lM7KJOa3oNdpCYvDtSALkGbFoRp7Ab11S8gZlV2GykAWVuUn9NWcaR9LnY/Abppk+NTuE8yJziT
	pGSMixMS25G8YVYKWnAw4bJvFIj0E17o41Q80f6MuRM77za1u9M3Ma11k6D5L446cNb8LJEWIwm
	9P5126Jr7o4gTSO3bdQgXj3RG7eiQoWbzXjXMLC0x1f6RoJGTw7WTmQbCTsOuTjcz9AiYXQRBIf
	6R0/cOx2XZlZTrZSN6sV/sBK5+yIzOE+/r8fbIkx2hh28vf9SqnGljW4Cvuk1YrJZN4Vqg2trbj
	o0tyTFOqr1W/ztqhQdARI/hsSdkn2bU4qZS02Km57wdgJEo62mOHIMaEly+U2qLbQs7lRkrFsl2
	rT5BJxLi5k6+gpkrkV4ZGPhBmJWGf/GWNwffvB8599DK/iIqJdHrqs9YjGqoo8NzzlQlWhpN1om
	aCO2b0wKijTdjFVU+Iqz3LSflJj5WEDFPjW6sbtqjorq6HLXPRYx+J/2RW3FAFf4809UoYoenpB
	+y/EauVa5SLl4pmkjPNGWxR8o9zKwRu/u2cr2/cZ62n0ctzNTbZRPU2vKnqH0/R2GN8PUP4oVdE
	TGSpy1Dp5BIRbFxMblpRo
X-Received: by 2002:a17:90b:5109:b0:3b4:e3e:650 with SMTP id 98e67ed59e1d1-3b41c9c40a1mr37023654a91.67.1796116747662;
        Tue, 01 Dec 2026 01:19:07 -0800 (PST)
Received: from eric-hp.. (36-225-94-109.dynamic-ip.hinet.net. [36.225.94.109])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d63728sm63580544a91.8.2026.12.01.01.19.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:19:07 -0800 (PST)
From: Cheng-Yang Chou <yphbchou0911@gmail.com>
To: sched-ext@lists.linux.dev,
	Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>
Cc: Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	"H . Peter Anvin" <hpa@zytor.com>,
	x86@kernel.org,
	Arnd Bergmann <arnd@arndb.de>,
	linux-arch@vger.kernel.org,
	chengyang.chou@mediatek.com,
	Cheng-Yang Chou <yphbchou0911@gmail.com>
Subject: [PATCH v2 mm and sched_ext/for-7.5 0/2] Skip nodes without CPUs in the sched_ext idle walk
Date: Tue,  1 Dec 2026 17:18:01 +0800
Message-ID: <20261201091829.16311-1-yphbchou0911@gmail.com>
X-Mailer: git-send-email 2.48.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 1C9432000B
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: gix6tpdfnh8m34tmu9mb4xfodt313cm4
X-HE-Tag: 1796116748-299431
X-HE-Meta: U2FsdGVkX18lgrFGbb3IRMliatBSwtTDQdg2/SD7IaQTgSuOKJK9Za/+IiwGToXQY+MNWowNsTYnLsSmD+5Y1N0llQH2F4IrHrqHUXYyaFiwaOHwJcN0yQuxqa1epeS09di5z7HKF/fJOZmAXHw6bbGdLwX+aBe+WQZR5oPSMk+eSvVU+Qb4TsB8ksi0rvCjONc+sKwEhlppNRQ3JBI9AxXVk1C2ky3sQgx/I0/QYDHttkaHhNv+t8X0HeSIVlzpFTiOPyESGSSlpGNV2lrroa4A6vK1EK5Sk2tQ19tgEdQ2Km86ASmeyntZEwfdHpteyPt5qbLkR8y6z2bdxI7lYfz77WKL7nnCNPptyDVUYTFlcZnB2gw2bclmjImMA7/K5zXEP6B3aHbV6kGz8tgLJxRZzirCoXV+3i1QoZKvGgOox+6XYatp/LP/y5HfQOjbTjNwuYXMUBL3p7QeSUyeW+pmTA8kwZyvADGiqkUBBQlHXD9Qd6sNISpFRdxrF9fK/rJVAXEwAy6ZuOU3vCZLjRPe6El6Un2yGrE5M6NoNf89DJbz9dDl8rPFZ9gvByHb7xQTJGOLL6KWilV4qzXkSht3GwAtoZJMnE9kgHQHrWwb03PWRfhNHT/kGIhAA1oD6smtGQnnU4fOfXYOBh1SrjpFj7JVUIT7Dp4zP03uwUtfZcIU2IhaFPYiaerZ1J/rXdMARnh6DzOF95jOTCknRNeUjnEAuMwSTIm6cU9ZORuBQnXfvn1Zy1pb1Tc1+/ZKRjjz21O7nkajLRTh0OGTfXkqDDUczx2hVKUOyp/Nf+yJgxA4gcMLcFUSQqxBuN6rS3KZemyEj1fDY/nGmmeZe38ZqcquwBwJYi29svUU9PAviQau6m3QRaOvQqOugYkQ5ZVoPhlLni+yuRTDcauhK+by0aRyVzJS0XRBYpMom+PIFSx38Rq7GeMAcPrQdcRLKc10jE98bVCZhs518bj
 Wwi2k9l3
 nIH2fXgr/yF+VNEhtJGYKZ7sesSBussnkG29kzBPPrKdIdlUOEy/GIQOBar3zKHY8WaBvUYGVnzKlhbz250le5WcAn44Dn2Nwcnvua3k+XRwan2nNMBOroqZTOTY/Xn2gyrZ5LLAzZY0ZmZD6oe8FqcAaZLxtCRoiXlG8I9KHf9iA9wdlB+IHnX5uQUfwzFBV478DLcO0DG6+gMJFhpzsiMVMP1EkUcMN7vWsxntOn40IMU4UBGhL9ppwhBDHjockzFwtw2UWGAsm5FFws5F1z0DrO0nwHqF3jHli+kpZWzYZtamvSSFk0/acFoUVWtuMwjn/LgBbSpJMFxl9ZC5nIdh5cGR6QCYBYG25rAQcnhyDxvgyAeS2JVXv5oMnGhr2hXXmP4aBJ1nvqJLg9KVDS2+60h8/TyvXEo3ASovhR78cjYU4mAPpEs5RJdJof4fXJo82cNnSTs66Vc+QHy2/uevbCmt7ZJbI+dMQya+0ePLsiz8fYDg1D7g8/rMf6fPtem1UDxyfMEI820bV70zYQIWK/BwV+N74j0xglwwCXPAnmw/gVX8/R0Z1XfRuPgxW+0IHLsaZShupHCVD5lrRTY9YNObqavVxTK6MYv/AibPt82XdeKQd+2vTVNtzFFh6kHwvJbqnKLTeUm0LUhqDxxVF2UQ2P9yEQvoiPIG7RO47GkgTCecIHBOOAkg4VsPjxnPePfJh3PmtCTBHBegYYJvcjX7bf3QDaoa3
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With numa=fake, NUMA emulation sets a CPU in cpumask_of_node() of every
emulated node on its physical node, while cpu_to_node() returns only
one of them. On a Raspberry Pi 5, whose firmware adds numa=fake=8, all
eight nodes list CPUs 0-3 and have N_CPU set, but cpu_to_node() is 0
for every CPU. sched_ext's per-node idle walk then visits seven nodes
that can't have an idle CPU.

As Tejun suggested [1], patch 1 makes NUMA emulation set a CPU only in
the cpumask of its own node, and patch 2 makes sched_ext walk
node_states[N_CPU] instead of N_ONLINE.

On the rpi5 under hackbench, the per-node ops.select_cpu() time goes
from 484ns to 141ns, against 139ns with the global idle cpumask.

This series is based on sched_ext/for-7.5. Patch 1 also applies cleanly
to memblock/for-next.

[1] https://lore.kernel.org/all/e89bc79ed200cc40699ad62bb3d762b7@kernel.org/

Changes in v2:
- Fix NUMA emulation and walk N_CPU instead of keeping a separate node
  mask in sched_ext. (Tejun)
- Link to v1:
  https://lore.kernel.org/all/20261129163536.15478-1-yphbchou0911@gmail.com/

Cheng-Yang Chou (2):
  mm/fake-numa: map each CPU only to its own node
  sched_ext/idle: Skip nodes without CPUs

 arch/x86/mm/numa.c         |  4 ---
 include/asm-generic/numa.h |  4 ---
 kernel/sched/ext/idle.c    |  4 +--
 mm/arch_numa.c             | 26 ---------------
 mm/numa_emulation.c        | 67 ++------------------------------------
 5 files changed, 5 insertions(+), 100 deletions(-)


base-commit: 95a4df9944cd5d57a92662269114ba99cb972394
-- 
2.56.0


