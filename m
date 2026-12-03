Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0E8C9606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 13:58:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=OtwTyXDR
Received: by kanga.kvack.org (Postfix)
	id 09A406B05C4; Thu,  3 Dec 2026 08:58:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 072BA6B05C5; Thu,  3 Dec 2026 08:58:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E7C2E6B05C6; Thu,  3 Dec 2026 08:58:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BE1876B05C4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:58:14 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 51BC91406E0
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:58:14 +0000 (UTC)
X-FDA: 85502826108.23.44BC79A
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	by imf08.hostedemail.com (Postfix) with ESMTP id 4BDC2160014
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:58:12 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=OtwTyXDR;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf08.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.210.170 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796306292;
	b=ir02+A1zgcy3pnac0fM9wP1KMN5nRt2p7m495vx2p9AmwWClPDxrjYPlGd3qPw+/uOCzD/
	+FLnfsmM2lGyTGjKS2vBZ5LmMKloXOX4qfsQAtd5PxZiWOKgnTmC9ZGTY8TAQ6DJJ6UYLx
	7FxKYXIVpIMHjeJvvmWIqVH1nuoSd/c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796306292;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oeujaHEKvOeYIQov/qGxCZC5PNWL384FOeXk8usl6zU=;
	b=rTbJkn/6tzcmDmRhG7KXy20amfAjv5uuKVGPHuHqvEVeVTAW/TEkGZvcEqrVSXTX7oh4nZ
	vjrhq2un1nw6aSntrlqvj86r0DCNCsMwV+hozZ1Dd6ApUTyPzdI9d3dWRHzdeRkSczXcjL
	wixN0Pl//zeWwF5FXbFqYUiued9UcnY=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=OtwTyXDR;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf08.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.210.170 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so418057b3a.0
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 05:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306291; x=1796911091; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oeujaHEKvOeYIQov/qGxCZC5PNWL384FOeXk8usl6zU=;
        b=OtwTyXDRMSZrjR0Rg3mYwBABJvsxfVj2rT3x1Uz3JSv8lA6xoT27eUGaVtSZEuL8bx
         OJZQF2+hODhj/LXP81WVJVRMAxEuZY0F4GqnwCeHROiqxx/sUCphGlPAhvxf30MejGE9
         0ZnV1Qvu91PrGXgVTxKn6VP+QbY6/WjoC9drera8FIj4t7EjRgiPHOli/Tt0B9CsdBbt
         q0/43swLExQ/J35/2ZRQ1ZyEAGV4mDw2Rn1DuqNbccPZ57KecWGDgqhLpBtjJq4m7Tb1
         WAFeOdNSMvoY/rRD0wn14sfNL7nblr/Cug4pQCg/plqNfdjcAaQ9gJamKtCjMJaXjNew
         qcKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306291; x=1796911091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=oeujaHEKvOeYIQov/qGxCZC5PNWL384FOeXk8usl6zU=;
        b=H5qaX6L4BTQfIqurwATaVs5u6BpB0TAe2rXdu2bRAtB/dZBZqQ9nD6atiTKbb9oWoi
         VHM4K8Ut08ifP472sIPwxz3xUtC9CkL1kTXDGI6W1A8SaRBGCM3wK7FmXRjRpJmL9y2K
         bypMnfrGcH3XNun2bq+ZWjEWS2QlyLES/hN5B+cuSbBxUQJC2Z1FMqyQAeKU+W0n3opO
         bgquKNlrvIcaDceH2blgVE5hjVX1sZiKmqh82g+WPx8KM5ISLwB6Xt27BtOl3txOiYpb
         ka0N7I2rmYICuJiB8tcK9Dp9f0uyE3GIDEoTT48OXtULCQ/7lKalb+bYsA811MIb/nDC
         NUtg==
X-Forwarded-Encrypted: i=1; AL+hErF2x6lyWDQoOciqNTUrx7GRm6Z2ai6/Yk9R3xTKdSMHl1xR3eC8elVR52K2S1ubEVKhdhl6TgttKg==@kvack.org
X-Gm-Message-State: APuU4Z8lZ+TKc1ftlPMMOERCJYfKKStDUmNWqD+eW0QpotBv/ZA/7GfI
	oBwvhDfPrfe/KVkK6U8C6CuTamMIvcVHmV+2LTH7qzg7jABo1nKqjbnIuq0Ko3X2W90=
X-Gm-Gg: AZFdTZeLhJxR+lds+5fnDH4tPGJbEwmzCBxcVPwqmPFs3V7AYBNZXaPRW+XeKMQr+nh
	FtsNyPUawMyIOUdnSun7WI/C233bDefbUMWebocjc9+EJgm7xIrnFW+OAao1qglQu8EISz71pvG
	JjDvpyTFdgPSeMb2ghQbmtNFr4Fi+MNkxaJkQYiJAN7jV7b1KzWDBPhbrpF+PbEmzJ4IJmCh6VC
	MTzVr60EFWnI4z4jD9ZLAbZLAEHMPyTAVpuaqx8E0a6UP1kLwD9PVNwZOxAr0wJpkzbRhJvLvKm
	UZohcMqm1ApnpM8r+v0w6wDkKonX+sk4pJjELZeZkiwjgVF0wsDgG2mYwvNHNFWloTayW45qHOw
	iGU27PYAZMV7I/AnJlvWK+Ni8igGXMmoasvEsA9l6s4Ks0eaxCMmlLcnH6tj56rkv4aeahv3Knx
	1e7EJ3cEQDAvPlE5TU/a9onvOyIV0VkBtDom53M9kjy2nlOpuRTsx59XrQiI0Gy9arpU4AnYUvM
	Km6na2HM9BTs2ATc65CLqffzOIy761gZg1yotpS9OlL0IhaBY+n0q+Tgu5bs6NVVMC2OP/XNIRo
	nQLt9lmWQ1EbodWUrNO/Kaq1Sz4Dx3jq+Eu7QszVZnZIkVbc5Vb0W44EJ1+3p0qDNyJC
X-Received: by 2002:a05:6a21:798c:b0:3f9:9114:8048 with SMTP id adf61e73a8af0-4014c253962mr41619162637.43.1796306291061;
        Thu, 03 Dec 2026 05:58:11 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.57.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:58:10 -0800 (PST)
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
Subject: [PATCH v11 10/10] riscv: select HAVE_CMPXCHG_LOCAL
Date: Thu,  3 Dec 2026 21:53:28 +0800
Message-Id: <20261203135328.32990-11-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261203135328.32990-1-cuiyunhui@bytedance.com>
References: <20261203135328.32990-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4BDC2160014
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: kuxy5hn9f4jjaq1f4kqcmrphfpt884c4
X-HE-Tag: 1796306292-158031
X-HE-Meta: U2FsdGVkX19eMVoYU1Ifko/kwBpCzOOX4E+/dvJaRvNvpifodHR4oP0WJ+BC6Ak/veAzJMMIVv7GUMU9L1sN6qBSAleX5pT5yaGpVat5F+7Yczm9h0gZ1DECVZMfPelj8vGB57B550PwnClXG23CUeFEiU1ae0HzLlp4VkFw+3Xhy9KRZ/LAvgc3Z9HEzDU3RA+Ox6xs13MRO18cf7+dLZJTmbkTi3BtszvV87mqq1XKg6OqkSRJMDH95MhN0/ArW28IRmpupN+Nk5tiyo05iqAhKdjix4SMEBkAT4HkFzUFVnjkaNW4O1qF4kCg7P1Fpos8V/iRINGaW8spFz/mrY1nYwkXu/qAR+/H6vBsCDXbnPsDQ8z3Qe3ioe5+znwKJw35I+u6LkTwSHdEo84JV9yVhnJyjhl5nyCta5+ak8OPytXPtVSxLpSO98yBiwH3tfHWlnJ5rTwjCDCCB+sW027+gM9M5X1U5LMR1+sxSYcdB6tARYFs0GN8wsPfFUFpUbnTpd5ArmGqk3GKzMQMVT1msmBGenklWQjjiU2+nYGk3CzxX/1jQNK8tD7ZB9eLnPcwcLh79CG8O0ZP/Hhk2nlqcUg1iiY56lhAy+pEzNkKPevivIp7hu3ZpLC9A+LlqPOpam/7OVNeWPal2gyToyAF0qRg2hKj1tQNY47DamYsgnbGJIBTj8KTALy4VoqUpou81wHbhdgQ4BJQuux+HZ7WEx14GmceL/Yc4akYnG24SuFE/2wU/bO5kwRjn3XriHmw0QgZD7ULsQq8tRKm5CdTMZut2hVYgcHBIR9ol+R0qqySSLNzSFAtE5+rMePlVBZB/KGghPYuuHREoI/MiV56ZS2AghLNNtsue8Sp83olwUSLquYPP4FCbJ7SoxngDYYNe9DxRggIyTNzmg0CMkVzsJabPeBpj0cRqtnRDqCbcmwHmoaoB5qwOjh9vHfSTeeQ284htCkkkgJCyZr
 EH5E1Vwt
 1kv3iywj8+L0SAEeh/kkV8v1fVjtv7zcj1pa8wmIy3yp9etUa5v0HOO5/T5ndQPYXXPYXVsBSmotrT1PAw+pfLXuiD5vTqEWcMbO4/BHniFx15ovCSkIiTCls4bWG/QMiYeNJuA8flP97IrKem5MGW+USpa+rhDnGjpHEzqI5RWj0PirireNCn+dgddXyuxJ9+Vr/rPqyx2evrdmKEEDaUARPn56ziTAiKZyz3foZRkfjW26coUGEytOuq/4ns2ZnVNUAz/qMjb9Drg53b18vz94oo5W+7k3XqfM7huIzqygDJOPKXUPp7U4w03UUCGKvxBrDI2m08Dg+AKJy3LMuFWmSXCpCrzlD5fGJsEx+63lYopi/uPYmJxvsDJCyfBdRR8TSXrk6JftpNhlueSHh439LFSHZOf+tBm3hC4H6UihOFKPdF6Wg1praVvwTZWZP4NePgl8k1oD0XHsBtQtG/NuAoqvonY9Kgu1zm5jMefNBisZHzNLpu4JwuXJJgVAJ4Rqh2TovWEUOvO+TKzKAJOQirVpwU4EFB0LPvEUz/TYnwRppMsRovFU9tPc+cB723eE/MFKT8R7Gwl0yPCB0WadAAzWLowkemxXpdss+Cip4oU2ktNdGbuV1AWcw1NSefL/bvHVPQJFRpstrDXXCdWqwg+0K/QcSb4EwhLSjCE43OxI6YLY2ownJ9bABt7xpG9kaBHNU4xb1+x452drE4cxavrGtRl3tf249ZjfOT5ARvSiQD02KLXfKSPzt8KhLjcJi3hjZc6jpgCc=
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

