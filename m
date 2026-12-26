Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 76379606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 26 Dec 2026 18:47:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fZbNWC+Z
Received: by kanga.kvack.org (Postfix)
	id 516E16B00EF; Sat, 26 Dec 2026 13:47:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4CDE46B05B0; Sat, 26 Dec 2026 13:47:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3B69F6B05B2; Sat, 26 Dec 2026 13:47:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A954E6B00EF
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 13:47:52 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 1524E14033E
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 18:47:52 +0000 (UTC)
X-FDA: 85587018384.12.3585F3C
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	by imf20.hostedemail.com (Postfix) with ESMTP id 3C39D1C0005
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 18:47:50 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fZbNWC+Z;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of nenkov2004@gmail.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=nenkov2004@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798310870;
	b=AsfU9GMcYWgDIBBHEdKy8RhoB1IHNeImDi2QE7OzSptV18yJiWzeyWSlqGG5Kech6w8rUI
	VgtNnqsMkbUjKGd0SyVY1HA4POxvC3i8ahywPF0F9w023D3h97WfPBKNbEnYE89re3GNJX
	DpDeZ6EpmpOLfVjgsqvr3xTGHOHRyA4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798310870;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=ZrTeP8yHA6AZl5QVQgguURN5OM8dFDydkYWsjFhZgQs=;
	b=GpiJYOb63LdOCD3kMo9bib1d1ZoT88MgS6adZTvqVdd6n8y/1HWbdQDPORvoUhuU5LF3OE
	Pg5T6uMtQMakAjjD3WKUfkYdPCqyrplGH0XDatGHYb6136+U43szq15e/FRrV3OLg0bav3
	eAru7uvxwBVuWoXHkbYlfCTYwUZC0rg=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fZbNWC+Z;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of nenkov2004@gmail.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=nenkov2004@gmail.com
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so38991105e9.1
        for <linux-mm@kvack.org>; Sat, 26 Dec 2026 10:47:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798310869; x=1798915669; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZrTeP8yHA6AZl5QVQgguURN5OM8dFDydkYWsjFhZgQs=;
        b=fZbNWC+ZMQoFWwITVWtCSzg89Xl7mjmKWtiY+rPs6sSBpbR88F9BDMbrP3jpwpguyt
         D86H+v3IXZN/6UO0wFXAk6CJaEDN1ZZy+4wZhKxs9fpOIW0NxvCnmQ4jm+6W3Qb3IgIJ
         ghpUbwFAymwsD3WVifeVxb2wSNrL/Vxb8h/Adpm40LaZSKV+pDxURD/eTPn9cN5zQNYN
         KxC/TpxJ4pPIutwli0x4nrflhglsKeJPvrbUdQKC3wrrM8R5/zvGWNIVsS4laAIgAG5D
         8KpLsU0+mFOoECks9axUg3/Sg0h0wOzlHgwTXGeQL8vppCJAZi2go9FTclyIaovN+GnN
         7/0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798310869; x=1798915669;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZrTeP8yHA6AZl5QVQgguURN5OM8dFDydkYWsjFhZgQs=;
        b=RLLDmX7JT0PJcrMSm1Qz3gX0jAFT1+dvdOOdfipLavtqs9JEroi0Rl1PiDpnvfde3P
         NAZQypv738EyYbWXCSY0KdKXiVU1KFuLqbAOql2yPg9xUDWaD/iSIB6nJQsIdDiXNZfe
         PdpUntu8LsAraMGZGb1UmQOhh8evc2Q/8mYXNrTEGIdS3nniTs8RmSZSspaG0yzuGVfK
         zf030lg9nso5F82bXdHbRgP5XHTSPrbiGfF1JxMzpVBjduAdQioxjbQSp6b3TWXq1sGA
         S7yHjLwyVZQtafGKq6D7IsKv7ju3hNZeWhCL1LnVFmbVhjTAgfWk6fhdOPMtz0H147V+
         CLDA==
X-Forwarded-Encrypted: i=1; AL+hErH9TxUyKtHmrQ7zJUuAr4rmGZfH5Sz7ANMNjjGWLCbulzIv/ZYIXcsTyulq6Y0J9U7zPcZJX4ynuw==@kvack.org
X-Gm-Message-State: AB4q+uHuadnXoDvZKiyvNP4l/Kcp3NBmwe1YCvRlsNgXjnnVXaa9L+J9
	Qm80BNcc6ulqFd26ITWxm9naCycbKM8oTh89YSBGa07kJgqwUCYf/q5r
X-Gm-Gg: AZFdTZdL/MShnndUAb7ignLC0SUEkt9y0xSpjTBab4s8HyDJUmyDDVJZXV/Z5ySBBEC
	Q8yheo5RW3Yz4v7w/3vqMyKQuErtkb/TAVySKnMO3mcQR/MF7XzM/ENXCjQUYFKkXIY3DQB4eGS
	Xj3oMXXeJ6TXaHRKlR21mO6reCch9/7ciQosewqxq3kioigaJGVI+FB6r99uKlWleyDeNpeUmfS
	Z5Iuv2YGHjwf4+ZFfcZTUdK6dFSniZS34OIhw3Y87kakG48/jy9J7lGt0MfA94R3n6AMRWrdoAu
	z9XA/j02hif8GRORKTVLqw3Ic4+lRudRPlrg1Vx7mvGto33fUxsxHOFFRLpZzLRjXMGDUNpwQFc
	5ndDLQIBmTiExukraytaIuwcQ650PE42U2ulUuR9o9dDSt2z1gzVhk421CX3pQPJciWvjgseqR7
	o4KIaoXlQ2oIKbCiKKVDjSbLVcVwLash/tPgWNGXl93j0E8sLeGpORCxEJ6KtXQ8sk2cRKlNzYX
	vv2GZs3NTCACPvphbAmd80eF3vfkyKA0AtHzUSN/xtHMWjV6pMxe+83nH8wmrVjNcPQulEgO/xF
	ZDVCP0DkOgq+qy6aZSbYll1vlwEm0ow+6OTdQO/Auj7PZvw0LaB5zbofZ9Pkg/0U5F4aKiA5
X-Received: by 2002:a05:600c:4fd6:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bdcf8b1971mr243326185e9.22.1798310868479;
        Sat, 26 Dec 2026 10:47:48 -0800 (PST)
Received: from DESKTOP-OL07BOP.localdomain ([87.116.177.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm254291795e9.4.2026.12.26.10.47.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:47:48 -0800 (PST)
From: Hristos Nenkov <nenkov2004@gmail.com>
To: kees@kernel.org
Cc: viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH] binfmt_elf: Batch argv accesses on native x86-64
Date: Sat, 26 Dec 2026 19:46:13 +0100
Message-ID: <20261226184613.441731-1-nenkov2004@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 3C39D1C0005
X-Stat-Signature: 7748ws8pxyh8y1nfo9a5dae3btqbcndt
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798310870-243663
X-HE-Meta: U2FsdGVkX1+NZpVrtUw0gpDQFBITkAwR37LboABwiue3iSuodegOFMljpHAxpdCBzh0KKYgO/9k9Jo3o0nj+eiVOKPDpDZWODSzpoomr/KT38sxTWXSoMnNWgjIybDbTt8+TYYyiA0Ky5gEaLNOrNdXbWSxmPWlkX0mil3XSsYEkM15POI5mixx54Os9sDmrCO8ybuy3XWjs7tiJZQA+eSDXag1+cV0vUneHjwdwb8zYPKIH3hFhxUiySSTEqb9VvgMaev4erVWR20y6Pt++yO4PyruxjCvzqsZzdlbQuYXz02szMxoTU/+IpL4RM8o9thSVkKYrXD/WYavaCULJ29i5ogn6h1R/m6ghjkyum4HEcarEXHjdc7FqzygLMTEXMg/2l8FDILNzbxnPYh22e6ZAgoQ86iBzfK8IcnGEn3cLLrGwc2yRloRCKgqxenDEhtap09F9OtSqXGUPfB/tYtV8ob2Zf27jN0to03hCbN1vAnH5Zq1DdkfvVgJ7++p7Q5+5Q81e6R3IGSxKClJsxvYyc1gtVeH68iQyoJP2p8mjc9K8Nau7LXQwq6trSlodccUv6rXvMtFl7W2IVDaU5mFME4cMa/wYE3ck53mmLJREhUPk9wDxrCJQSs9oyCLwqYOLAIbadmmSRlzMQ3VJAxrw7lxqfLsrQiuz9JBauCztUse/rQNkubCpxGlrH9IfkJVte37NeilQVBGilkuh3pqalAu7dYKN6CM4NZUV1a7AZX/wUMJ34BQmcfT4Q53yk5WS3/cFndwIAEOCUWrn8EisL/F5yqtFFXb4T9wMNREIS20/nbv1WypRozLSDYcXIb+2FKn+Sf+6df2RHAjSUrPcBcmFxdKXIz8UIAMKSHaelWGWCbnETR5d56W7Rvz+TMul1rS68sAC/XacafN5a+MAUyTDVXnRWISjnZltf3vy9s0AjroU/qupHeJeYNGrlFn55ota33Oyqk8wkka
 OEumohyJ
 T0p5Gc6LFV2E2LlFqne/0i6r6MsOJMdfan0Q6dD0pOXhUOiYe7U6fkeRbSGaS69u9ZcvLKMfTvuBxrsAolZf8wPJgF9f5ucPPapjvLXPVoj1C0gFd2Nh27fmoNsaada8FKvWnqQTwq3im7cPil9nrtGbDcjl3p0bQEXy7Jc7Wg6SOn3Scm7pM+D98BUpXeRkZyCLGtj7Fhl0dq9xl9rg58WqGJg4OvQZjJqPIVe7tgEdN65ECfK/697qRlV3kw5/aiOeHnytDMMzjNxnRVeZCoz6b5dW53KtKE/r8cC5Opa3/2rs2+eyoicNtcu6EgqA1OL5TLIpsBocnrXJIk0r0EeOxg/HbauwY2V+2bgKk1NjMgy7lQ8yDm4ZPrLCzGKEgPeD1AmHN40Uv5SjZaJ8+t9sIsrNXXMyGD9kJSuOkdXLoGlxdZ7QrHd06n7OL2BYOg6guILWNiPKQnCbaSXIIALxB8IU4ADLtfMJfrajNrk3Xt4kX1qANyZGoNa+02IpjJO9RZ6epivmR8UzywZQrT/MvU+ZA5UDtvU3uxZcfVw2JtPJUeQcnEj+BHM1uzJHm1LEqpoNZq5iaZm4E8/v6OPwrHKVPi3X0SADq7b8Ua8e1kMZ0JxLKd0B7vj+K0y7wlgMHfXHAEDlwVmUIwLcZeUIDSgWYHyFhVtyxSkkVTY7Nr2XtfU5ecNZ58Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On exec, create_elf_tables() stores each argv pointer and walks the
corresponding string on the new stack. For long lists of short
arguments this repeatedly opens and closes user access.

On native x86-64 with at least 256 arguments, validate a range
covering up to 32 pointer slots and the string data through the end
of the current page. Write each pointer before scanning the string.
Reload the aligned first word of each string and mask the bytes
before its start. Close user access before calling strnlen_user()
for a string crossing a page, with the remaining MAX_ARG_STRLEN
budget.

If the range check fails, resume the existing loop at the first
unprocessed argument. Keep the store and scan error paths distinct.
Leave copy_strings(), envp and compat handling alone.

With 2048 short arguments in a one-vCPU KVM guest, median time
savings from exec to the entry marker were 22.7% for a raw ELF
binary and 22.4% for a static PIE. The median saving for a whole
basename invocation with 2048 paths was 4.6%.

I used OpenAI Codex to develop and review the bounded argv scan,
generate test cases, analyze the paired timings and draft this
message.

Signed-off-by: Hristos Nenkov <nenkov2004@gmail.com>
---
Tested this change alone against linux-next 1c7085b7b1c1 on a Ryzen
7 4800H under WSL2 with nested KVM. Both arms used the same config
and initramfs with SMAP exposed. QEMU ran on one WSL logical CPU.
The guest used jiffies/PIT and tsc_early_khz from KVM_GET_TSC_KHZ.
Host timestamps bracketed the guest TSC before and after each run.
All 144 boots passed the clock, 86 exec and 160 output checks.

There were 64 comparison pairs, 32 per order, and eight interleaved
baseline pairs. Positive percentages mean shorter elapsed time.
The columns give median savings, individual intervals and intervals
adjusted across 80 exec and six separate virtio-fs I/O endpoints.
The ranks are 24/41 and 18/47 of 64 pairs, using the timing bounds.
Wins count comparison pairs.

Workload               Saved %    Individual      Simultaneous  Wins
raw 64 KiB to marker   22.685  20.480  25.283  17.529  27.471  63
PIE 64 KiB to marker   22.369  19.900  24.869  19.511  26.324  63
dyn 64 KiB to marker   11.478   8.757  14.792   5.239  17.706  54
basename 2048 whole     4.570   1.861   6.627   0.672   9.918  47
ld.bfd whole            0.975  -1.056   6.471  -4.887  10.567  37
PIE argc 33            -1.426  -3.364  -0.474  -5.031   1.138  22
raw argc 255           -1.023  -2.434  -0.011  -3.245   2.493  23
raw argc 256           11.971   9.867  13.529   8.801  15.451  61
sha256sum 16 whole     -2.121  -6.496   4.332 -13.322  12.700  31

The 64 KiB cases add 2048 strings of 32 bytes including NUL. The
argc cases measure to the entry marker. The primary whole-command
test times fork through waitpid for GNU basename -a on 2048 paths
under include/. It takes the median of seven measured invocations
per boot after one warmup, with output checks outside the timer.

Two individual intervals indicated slower startup. Both tests were
below the helper threshold and had negative medians in both boot
orders. The cause remains open. Both adjusted intervals include
zero. The adjusted lower bounds leave a 2% loss possible for 59
of 80 endpoints. In baseline-only comparisons, 30 endpoints had
signed medians at least 2% from zero. All pairs are included.

In an earlier 16-pair KVM run the ld.bfd median was -2.71% and
raw argc 255 was -3.35%. Those samples are separate.

A QEMU TCG debug guest passed 418 native/i386 stack cases and
96 alignment checks with KASAN, UBSAN and lockdep. Compat
disassembly matched the baseline.

A separate focused KVM run used 32 pairs, balanced for order,
plus eight baseline pairs. Each boot used the median of 15
round medians of 31 launches per case after five warmups.
The two prespecified endpoints use order statistics 10/23
with clock bounds and a two-endpoint Bonferroni adjustment.
These observations are separate from the 64-pair study.

Case                 Saved %    Low %   High %   |A/A| %
pie2.argc33            1.459   -0.327    2.291    1.571
raw2.argc255           0.319   -0.360    0.895    0.840

The last column is the median absolute difference between
two baseline boots, as a percentage of the first boot.
Both intervals include zero and exclude a 2% slowdown for these
two cases under the focused protocol. This does not resolve the
remaining uncertainty in the broader study.

 fs/binfmt_elf.c | 84 +++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 84 insertions(+)

diff --git a/fs/binfmt_elf.c b/fs/binfmt_elf.c
index 600c72decd36a1dc5064ebfc7ad8524ef3926bf2..75a76bd8b31b3d07049286fb6afd191578f1986a 100644
--- a/fs/binfmt_elf.c
+++ b/fs/binfmt_elf.c
@@ -50,6 +50,9 @@
 #include <linux/rseq.h>
 #include <asm/param.h>
 #include <asm/page.h>
+#ifdef CONFIG_X86_64
+#include <asm/word-at-a-time.h>
+#endif
 
 #ifndef ELF_COMPAT
 #define ELF_COMPAT 0
@@ -161,6 +164,77 @@ static int padzero(unsigned long address)
 #define ELF_BASE_PLATFORM NULL
 #endif
 
+#if defined(CONFIG_X86_64) && !ELF_COMPAT
+/*
+ * Write at most 32 pointers per access window. Keep the usual store
+ * before each scan and fetch the words again for every new string.
+ * Return the number of entries consumed, or an error.
+ */
+static noinline int put_elf_argv(elf_addr_t __user *sp, int argc,
+				 unsigned long *pos)
+{
+	const struct word_at_a_time constants = WORD_AT_A_TIME_CONSTANTS;
+	unsigned long p = *pos;
+	int i = 0;
+
+	while (i < argc) {
+		unsigned long addr = (unsigned long)&sp[i];
+		unsigned long end = (p & PAGE_MASK) + PAGE_SIZE;
+		unsigned long tail = 0;
+		int nr = min(argc - i, 32);
+
+		/* Check both the pointer slots and the aligned string loads. */
+		if (end <= p || addr > p || nr * sizeof(*sp) > p - addr)
+			break;
+		if (!user_access_begin(&sp[i], end - addr))
+			break;
+
+		while (nr-- && p < end) {
+			unsigned long word, data, start = p;
+			unsigned long offset = p % sizeof(word);
+
+			unsafe_put_user(p, &sp[i], fault);
+			i++;
+			p -= offset;
+			/* Only the first word can contain bytes before this string. */
+			unsafe_get_user(word, (unsigned long __user *)p, invalid);
+			word |= aligned_byte_mask(offset);
+			while (!has_zero(word, &data, &constants)) {
+				p += sizeof(word);
+				if (p == end) {
+					tail = MAX_ARG_STRLEN - (p - start);
+					break;
+				}
+				unsafe_get_user(word, (unsigned long __user *)p, invalid);
+			}
+			if (tail)
+				break;
+			data = prep_zero_mask(word, data, &constants);
+			p += find_zero(create_zero_mask(data)) + 1;
+		}
+		user_access_end();
+
+		/* A string spanning pages still has just one length budget. */
+		if (tail) {
+			size_t len = strnlen_user((void __user *)p, tail);
+
+			if (!len || len > tail)
+				return -EINVAL;
+			p += len;
+		}
+	}
+	*pos = p;
+	return i;
+
+invalid:
+	user_access_end();
+	return -EINVAL;
+fault:
+	user_access_end();
+	return -EFAULT;
+}
+#endif
+
 static int
 create_elf_tables(struct linux_binprm *bprm, const struct elfhdr *exec,
 		unsigned long interp_load_addr,
@@ -326,6 +400,16 @@ create_elf_tables(struct linux_binprm *bprm, const struct elfhdr *exec,
 
 	/* Populate list of argv pointers back to argv strings. */
 	p = mm->arg_end = mm->arg_start;
+#if defined(CONFIG_X86_64) && !ELF_COMPAT
+	if (unlikely(argc >= 256)) {
+		int done = put_elf_argv(sp, argc, &p);
+
+		if (done < 0)
+			return done;
+		sp += done;
+		argc -= done;
+	}
+#endif
 	while (argc-- > 0) {
 		size_t len;
 		if (put_user((elf_addr_t)p, sp++))

