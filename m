Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C98A0606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 02:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ZpwgYa3u
Received: by kanga.kvack.org (Postfix)
	id CC4166B05BA; Sun,  6 Dec 2026 21:38:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C9B906B05BB; Sun,  6 Dec 2026 21:38:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B63876B05BC; Sun,  6 Dec 2026 21:38:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 34DBE6B05BA
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:38:51 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id AC40A1407E1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:38:49 +0000 (UTC)
X-FDA: 85515629178.10.8FEBA76
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	by imf11.hostedemail.com (Postfix) with ESMTP id 7184540009
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:38:47 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=ZpwgYa3u;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf11.hostedemail.com: domain of cuiyunhui@bytedance.com designates 74.125.82.170 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796611128;
	b=bBdVGyDUAd6GPNBCeynsAZm4hgc4sJnjCgfK7PY0QE52mjd+NAgjaZsQW6631bBDnhwGi7
	RI4bX7z667R/e2hsflWTfDicuimWaxkNXVLFU0jECCKcTZS6sAQTcehgsLIGgZXeZebOov
	rTlK5M/osxT9er7CVW+gTxdBFZUSWkQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796611128;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yDRq7om2ZeDywF5Nf1ZMuJpiaIkLsBvqYWZkso3B05U=;
	b=uFmGhShtPWz5GiN92tKl4foePTs6BLUwSNOwHd2YdYtG5d+34xEQFeTxC0LXdKg1iTpeP6
	Ig4hq7e8cAbju7O48rob+gaLyiASh8EqIC4b0+zdbaR35hQm/ktoHnPAn0S3nF0gvMIKaZ
	XYkO8BHaGRKZM/G25frynbxhb304O78=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=ZpwgYa3u;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf11.hostedemail.com: domain of cuiyunhui@bytedance.com designates 74.125.82.170 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-387486ad5abso4847943eec.0
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 18:38:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611126; x=1797215926; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yDRq7om2ZeDywF5Nf1ZMuJpiaIkLsBvqYWZkso3B05U=;
        b=ZpwgYa3u8Pt4LX8i0/s7Uy8h0EyboNJxRRjOQu1Qh9RmJVYdNNSKLaIgVkGvTgzFp3
         gmVov3KQbffPTo43Bz2NMSVe88jXkR/YqpwzA54nlrDTQV3FMsRy7RvhxkAFI48yaGyb
         eOokK3SRJIdEIonPaFEiGT4in7T7Dp7Njil4+6Sd+9oiz3o5Pvy2HhrVzRoOZzxtXIgM
         aYM5XkQeQCXQgvketxjAVYsIVU/LQyH4MnOFRKkyseGMEyr1xN+p3N2aWJQ4mmhrkeFy
         U1wPy30QoQywZwSTn2R9g/Wv7iESaboWS1TuYbk/8J7vexJxhT850xg9uq6u3zDoeLuu
         XB4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611126; x=1797215926;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yDRq7om2ZeDywF5Nf1ZMuJpiaIkLsBvqYWZkso3B05U=;
        b=szrqfIXd4N3uasZly53A4oGMTCcNDyTUgGBdpAC1140YL6tyc3Fjm9VCar+eyp0gxE
         EJPAPEI0sxchXY94VJJcNsQ3e/sAMBc/sYcLnQvGgiXmTGNJunrKIOb0QENGYAUDii9A
         RZS4aCORygQVKT0bNfjawHG5YjZNLldoDfjbj6eMYEiBHQeqL3myXyRGLL8AmU6S9efo
         mBalVAbeKaQUyl98ohC+lfxziUdOiio9vpZ0qK/7QHM8FU2AGE5mCu4vCAQ4r1GBNtqU
         a+3NelzAJdlaOhlDwI+cl0Ek7xSSjKIBbsGq8YidyH3ZdFHa0Flqm56tu+AqkzUA4kIH
         /rpg==
X-Forwarded-Encrypted: i=1; AL+hErFKssmuAbnH9McFRcLYUYAEm5JfMuA/EZTqHiyJp0cWpAgIeJ4Ipo8yxMTRrlCHn80AFe5dXf1VgQ==@kvack.org
X-Gm-Message-State: AB4q+uGR6AGJ32RaL9CgpTbhhVMKrvasrng8MmPWulHnIinoOZllxtfL
	4htox6U03VCh0+YzmZ8K4NZLHIjO0mBt+b9YLCPas3At78mhqHF5/NV6UQxxq1N+lxY=
X-Gm-Gg: AZFdTZeJo87FN+hAp2AX7YWSuKxXZmGOg5R5vqAfTUtw+DMczj/0za1E5T+6PCTZECk
	rCa6oYv/NmVQTlxPGdep+ITeuHOcqyqmLOgQ21SWHnvG+lMUo41oCilTVaZKnAbUVYO/YvjGkIP
	0mflTtsHFCnU0IKVpNLbaD1acs8BQt3K4ZSDGwGijXg2GW86/eZ95dRFhXDFyswIwoL6AWASS1p
	iqIQYMQxcmelgmqHeBtDHmGHjx7V0u6vbik2MHPhv3KB2whhOHuF0MFdiPujGzxUovihHypI4HP
	SVfGMMLbyAid5ZlBkj7yelHQTOTA4rByT23FKIggUCypdlx7YTgWfoOZW5ptc41rG0R13xT65jJ
	2BSc44ZRcI3wHoYS0e/8sDEAxzf1uxoG+XdtbbIftv917lekW/3elNoKbk1myWTURs3B41WPZa8
	bcQjEgYZN9itJJi/uejY4mQdmc1dpMEHOTYZZvh+HTcvDEPVaDHE7hDOLO6qMZ/hekIdBAYTC3M
	mYqk+5L35hkJtHNUjDoqLZU3lEBlFpLxtu/mzkKpAdDBX3i76Wqy21V1CrQvSPue+PoOkLn7GLy
	SEHxTFdsWEh+7fkkLi9CpYa4DOV8qORhp4PS55ABvjBUrHLP55GVUZYxsJXsYaGeH2Yi
X-Received: by 2002:a05:7301:424c:b0:386:b801:cd06 with SMTP id 5a478bee46e88-3875223ac41mr8125813eec.40.1796611125967;
        Sun, 06 Dec 2026 18:38:45 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.38.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:38:45 -0800 (PST)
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
Subject: [PATCH v13 04/10] riscv: implement preemptible this_cpu read and write operations
Date: Mon,  7 Dec 2026 10:35:47 +0800
Message-Id: <20261207023553.4591-5-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261207023553.4591-1-cuiyunhui@bytedance.com>
References: <20261207023553.4591-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 7184540009
X-Stat-Signature: eknn3j65cyu4tpzreukorexsc6ickb1o
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796611127-811229
X-HE-Meta: U2FsdGVkX1/JvZLqu+bazSybXBjkjk+LAF72eFB0YhEDZAQ5eMrOdhSeHX7BNTy6Cs+yDfJdSvyW8InlKGDF+mXwkL/AXBh7mG3zKiVB2MQSqSKiNetcToQ/0kZmaWaOCw0uo9vKlcbXAEUFVoso0FCY7BldM5hSyUkKIEty5i3DJvNftoWxLDuaqA+UH4lWrhZvB0FzMwbmGoUS1W2Vv/D+wvff/QErvKS+nC1qAERlfsyMnUD7egg6f6ZTi1NgjZ17aB24meMon3OfOmnpkcU2Uxu6CNl5JH3uRCAcYXTVvX1T8qyOSdvHx8yWTm65J3TGLG2jC53ZJCH/cswkYcd4mvDjlJQZDAUSJMN/QbKPrJQVnQ2r8Ipd9kVNZzHmKXWclayTW3UVkHbi/zeAsxNPhe9wB1QkicUhQkfaRu5Vu1RLhck2EAqINLD1Q7cICzO7zvf7+4Zl8TNdmwKBiFhY/BsqzUmqOP1WlDCZhgEsmsho3jZQbYLOtuH+j0Cj7ewQsztNDkXrt9i9xEDUMawruSoBVrcjJANL1vAWRCcZvIqrvGr/p2C1swZy52zVmVr8zaw89vvPtKfQViBqYd/NBhQ3eHseCh99nl2367GkTLaArHQZYVLsrA61WPFdCxoRjTZZprjz6HKfDwpbuF/I+ug+SbzYd7pcdCHTPaxjmgUMCl6qr51CdZH5vVGUkNa3lKp56+tbUg6jm2OVPP+daNJ8zfBaPxFD4+um9lX0hXYOxOckY1oGCJE6k9nOwlfbr2jDRAvrTSv0Sy1Uj4lRoO/PqYR5UBL9lkrRKV7FO6eLIqK1n+QJ/Jjjs0S8SfUwDPxCPBrEgC1a6KosjVBlVjO3mj+5f5tc+yDBPqjaemqsMgWOX5fldfDhs/uKtKhuDKudCZFchF1HI2R30GPAk9MwERAi5bOcziSEeJxLJeGq4yHEid2uTSAg4Wg0zP/lgL+lbEwh76w1K62
 nBTFtJR9
 53s2Zm6EThSblqRfc0U7lyPUVuzVugfLg19ajwyOW0bcWYnc8USp5s8T68ztLMvYKkOIxKxR0RnIa2vh/9d9eIqyGn9WetlPW91MzaP8IaqZp0L0aeIJKwK3SB5jL97NDbwumX3W+guvrUlQA7VjDv6Egyz43YhotbH6811OMPqin4wtUQwpIaaEExaOI2dLNCJHbb7zzoiOSixC98lHQoBLYxxwcEPQBbYxt/NTLm/jfx13jrrXkRVFVWwMJD5v7HkW8/paMXu9bFAyLFkAaPEJtecTe6C/boTfHIxUX6/gxnQX9/KQyVFFtQIrqUJh+5uw/ZCS7VFB3Fgm95lj28aTB9z3FDT22jYcsjXraR3tF/U8k5bTNgizBi86mRwA8u8nMDwpHTRASuPgXo85RgzGEkhafSPZerJmcrJplZr8dldtnNtGZPEjPZ1hI5h83KEeaqK98bLo4E8n8VIi1jBLWd3b8j9RydzITi+HZk4jUsq/9iqBoMmIBsahy4gjT76xnkdoYeXIIM+OipP10ZFakK1qbdCNfvTsN2l3/auHeX606F42/Yv0wf7JHnLZbGsuCSbLA+YLQ5jFj2svitaRMkbT4vkPlqhGaZvdq0KDdX7Z3/xfLdgpU6hO+L20WdzUoyC9HgHrjbkhh9KF+ZzMQjcKbfgLwyjjcscXm2mnHejd6cV/dvQ5nIYM1K3KGL22y
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Apply the recoverable per-CPU address handling to read and write
operations so they can remain preemptible across CPU migration.
This avoids the preemption or interrupt masking required by the
generic fallbacks.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 66 +++++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 5f5ea62566350..b1ae9dd7f8b27 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -183,7 +183,73 @@ __percpu_##name##_case_##sz(void __percpu *pcp, unsigned long val)	\
 	(__force TYPEOF_UNQUAL(*__pcp_ptr))op(__pcp_ptr, ##args);	\
 })
 
+#define PERCPU_RW_OPS(load, store, sz)					\
+static __always_inline unsigned long					\
+__percpu_read_##sz(const void __percpu *pcp)				\
+{									\
+	__PCPU_OP_CONTEXT();						\
+	unsigned long val;						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)	\
+		load " %[val], 0(%[addr])\n"				\
+		__PCPU_GPRS_END(gprs)					\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
+		  [val] "=&r" (val)					\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp)					\
+		: "memory");						\
+									\
+	return (u##sz)val;						\
+}									\
+									\
+static __always_inline void __percpu_write_##sz(void __percpu *pcp,	\
+				       unsigned long val)		\
+{									\
+	__PCPU_OP_CONTEXT();						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)	\
+		store " %[val], 0(%[addr])\n"				\
+		__PCPU_GPRS_END(gprs)					\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr)		\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp), [val] "r" ((u##sz)val)		\
+		: "memory");						\
+}
+
+PERCPU_RW_OPS("lbu", "sb", 8)
+PERCPU_RW_OPS("lhu", "sh", 16)
+
+#ifdef CONFIG_64BIT
+PERCPU_RW_OPS("lwu", "sw", 32)
+PERCPU_RW_OPS("ld", "sd", 64)
+#else
+PERCPU_RW_OPS("lw", "sw", 32)
+#endif
+
+#define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
+#define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
+#define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
+
+#ifdef CONFIG_64BIT
+#define this_cpu_read_8(pcp)	_pcp_wrap_return(__percpu_read_64, pcp)
+#endif
+
+#define this_cpu_write_1(pcp, val)					\
+	_pcp_wrap(__percpu_write_8, pcp, val)
+#define this_cpu_write_2(pcp, val)					\
+	_pcp_wrap(__percpu_write_16, pcp, val)
+#define this_cpu_write_4(pcp, val)					\
+	_pcp_wrap(__percpu_write_32, pcp, val)
+
+#ifdef CONFIG_64BIT
+#define this_cpu_write_8(pcp, val)					\
+	_pcp_wrap(__percpu_write_64, pcp, val)
+#endif
+
 #undef __PERCPU_AMO
+#undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
 #undef __PCPU_AMO_OPTION
 #undef __PERCPU_8_16_OP_CASE
-- 
2.39.5


