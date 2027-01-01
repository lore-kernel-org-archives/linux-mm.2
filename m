Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 206E5606A683
	for <linux-mm@archiver.kernel.org>; Fri,  1 Jan 2027 11:05:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kq25UaCi
Received: by kanga.kvack.org (Postfix)
	id 2F3166B05B0; Fri,  1 Jan 2027 06:05:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2A1C96B05B1; Fri,  1 Jan 2027 06:05:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 191206B05B2; Fri,  1 Jan 2027 06:05:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E5DDB6B05B0
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 06:05:17 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D567EC043E
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 11:05:15 +0000 (UTC)
X-FDA: 85607625390.26.9D6F551
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	by imf09.hostedemail.com (Postfix) with ESMTP id 22D1E140010
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 11:05:13 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=kq25UaCi;
	spf=pass (imf09.hostedemail.com: domain of ahmedsabri85@gmail.com designates 209.85.128.43 as permitted sender) smtp.mailfrom=ahmedsabri85@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798801514;
	b=O7YMlZX+oEKWcfDhZbDOhl/swoauQgVfszX6lAAOb1dYhR7c94G4kOfEX9h3fLpQ/n/LFu
	4j+38yIDb4UUxMCXmHqOweag1sGf0zRVSJRE0vWEX6jEzsqM/j1gUF9d5gLAmjEEMoL/04
	ds5/e3rRaAOIAK9EKF4JVYkbADsIbm8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798801514;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=Q5upaRT71hnlE6clwzEnQtJ7bozDkQC+zBImBf9UOs8=;
	b=Lyz2/wGiMS5+ow2s10mtSVot/V05JvMkbOXfrFlF8lKXhsorhY1obHn6VHWd+CgW59wG/r
	YrS6WMp03PmjHNW82uiwgoaN0Rlq6CAKMfHSYa3yUpESpCwk1S5Qbse80RS6L9bqmfWTuf
	pRmB8n47/ImVj5TKuuLYJhshDuqy0wc=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=kq25UaCi;
	spf=pass (imf09.hostedemail.com: domain of ahmedsabri85@gmail.com designates 209.85.128.43 as permitted sender) smtp.mailfrom=ahmedsabri85@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so73730715e9.2
        for <linux-mm@kvack.org>; Fri, 01 Jan 2027 03:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798801512; x=1799406312; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q5upaRT71hnlE6clwzEnQtJ7bozDkQC+zBImBf9UOs8=;
        b=kq25UaCi+wmwm+ajPilhC2YiWDn2dhv1JjlujQCoqBMu2fz+eE7Qd+QoZOj4/qO/IU
         8SdUOsIjxJYrRjPfVOf0JaG78GKQbspLS9RanC+vpvcRUxnwT/3Hm65zH8uFwHO9JlMG
         KNQZBEb31W4mO8w6fImTMM7Y5oNjRvdSmksfz9M0xWO88+wA1al6M53keg35fr64eW9W
         4duz/EekdzO7qysCg1eaASDOKBioFBzGIZTQy2aiLpBkves8xxVoKl6uGWtOlrFyUdQL
         h59+ZLq3cCBFmyce9Fpj9s40pL3a+NoZAKjqHQZGv9QZ+9ohOl5fljjeQkIz5+at+Puf
         Q44w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798801512; x=1799406312;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q5upaRT71hnlE6clwzEnQtJ7bozDkQC+zBImBf9UOs8=;
        b=mUsmcenjkpNcrV6AI/hXrjdEy9hq9Qor9KxwbMLY7gE7bLi/8hNkYeaRFkYBfpfg8m
         iyB6aj2B4FbjvIbCFKJRPfgR3hQhbGm05Zt1c1bYYvvErrZSlf3aeDF/Oi3MVrTcHl6T
         hllhbVaAzhBLfbhz9Dy+BLjeaFq4ZNAa1fYN2XiBk0zL4ScOjw+cEP0UHWPiaxeRAu0S
         DEEiMhYI8dmOFA8reAF70894jn+HjDlX/mTJ5nvze+E+70VXj2mAucxh6iU5rJ+Mcje6
         b1Wr6ze+ZL99Im9isxkNA8jyhEi/CoJZcbDSzYQkxw2gUTpBINirJrPYsGgNCoSNVDjM
         v/RQ==
X-Forwarded-Encrypted: i=1; AL+hErGQxwsItxEaiEJTAic6UYPkClf49ttsFtJIJfoqvj0l120woTTLmk4HPVi55i49ttOkZSjmhxHKVA==@kvack.org
X-Gm-Message-State: AB4q+uEd6X7cDL84rvPn7eVlPuYe3jBv8A2AhTaWr6+1z3gnUQtHh2B6
	5AoLc9RITBPyp3Gz8tZHCOKwFWoKXGDT8HAZ7+cTsvh2AgAtyttFvAcq
X-Gm-Gg: AZFdTZfgqGcyg6soGcdlNoi3Y/qsVMAtxfqaVFW20r4R0xp0/LKeFnBgupkUdT8D9F3
	QUvMFB8I720NYIiAV0R8hEzmV3XjAusGgnL5FvtbQwfjvb7oN2VahVQAZaZ/503Qnb2n4OEi2Ds
	lI6i+eB5+NAUnhcs3yv4T3OZ6mFCmRzBQDPb+qc+V3zG4Mn11OnnUHWeWDiH7jfHUResvg3wuth
	fU1/4DTh2p6K0TotabOHL6J5nPSUZQVZFmTGZFgSHp3B7XDTr6tYmGihMUkOmDO5SGTU5Yud5wI
	OfizNel5bAmcL8z4YD23USbeX/58ZqV6h961UwHRRD4w2eDLhkmZtsSSWmMLmU+IMeWNksDz60R
	rap2SsbRi5EOp0TFheif+Gfp7mOtlECH55nIFN+Dz/rE/2Hmk4ULnI1Jgx6nlxKKnarNvNZD2r3
	5sLcjFmo+/1gZidPwns11ACFCnPDwFKlQ/LmExBIsZ9FI6Jr+MHikW285WyurWg1OqzzeeW02Qq
	HAVRN//NoThXhKD1yyYEPVFkzw8vcRhsRecWptwwAEXGovUWRVVjUJSoj28AP0p5jJsQ6X8+eFQ
	GaSK1+dCE/cE3gw7eVyY4c4p5jsa1HRPg8dGUhKZXFq4Fzv8T7f6ve7ZfVfDBkdobrJ4KYESSIA
	0xVma/cEo4pKBpNZoT4OJBnWqiqKyD7wUjRxt2qcfCvV1owKz60icazeOf9XUOKh6qKu7IUD1I2
	JMBoSDrtXrA5ti3iXm2SNE805EkwAYjfo=
X-Received: by 2002:a05:600d:650f:20b0:4bd:972f:d351 with SMTP id 5b1f17b1804b1-4bdcf891513mr310939865e9.7.1798801512231;
        Fri, 01 Jan 2027 03:05:12 -0800 (PST)
Received: from expensify-bounty-vm.epromvcn.oraclevcn.com ([130.61.113.139])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm1196072695e9.3.2027.01.01.03.05.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 03:05:12 -0800 (PST)
From: Ahmed Mohamed Sabri <ahmedsabri85@gmail.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Kees Cook <kees@kernel.org>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Daniel Micay <danielmicay@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-hardening@vger.kernel.org,
	linux-mm@kvack.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: let stack randomization follow vm.mmap_rnd_bits
Date: Fri,  1 Jan 2027 11:05:11 +0000
Message-ID: <20270101110511.2901389-1-ahmedsabri85@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 22D1E140010
X-Stat-Signature: mjstqyzb15qp8q3unte7p4pih9pqgiz9
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798801513-68176
X-HE-Meta: U2FsdGVkX1/8YIALHSwdGs01caNSgpjflupjOmJGXLk7FLSKWA6ZBwAuq799D/n0TJmHXhsiHX9aWp7+CycSPq98DTqJCFRDiGRt6IOFcSwD+2ontShrf91pGV5RhIywy1pqxqjrf/VeEztP/fxFfc0HF4bG8ywwnUTQL3zApimrO7yza5hAafB8E5jc1V4Fbw6HDqaQFE/w4SIymT4J+gfm/1VL17WJn4sWKsq23qgxwFNtBUZrPBG10NAHDF6fPj0mO4bny23GplX0Mo+FySE1RK0gFG3eM6diFk5Di+6d8xNlkpUS6Zjh77QQ49riCkn/dmUm2bqnZh2vBetMUUFtySlf76iiEGNFyefVY4NOFCzo5ucUr5Ej7gEohtFQvO7mESUJm5rUhRd5BisE9+GvtXwXlCqW5q2a317oZJIQmELYFHcihGVVUrso5ar61AZ1uY3XSCt/gu9OR0I513UhjYew6fwQzNqN6Wha+M5l851yFLmhNkgTRtgVwHyqtOagUQACLFxhN5nWWva7GJsJ7ryBcfrFZmAgNb6qnw4kWJmea058DVeV2mrm7lewW3IgigN9MeLgFcmsHfp8rX7NFfdzfh21lgUn70TVxc2L5fgeR1fC8seHkZNBLpSTgm0es0wl/hErcjGetasyZyteiYc7qpFJspBgxFOuSG9lrxr9A2sI2D4ag4Z6GhSZgJBBnBOoVVZcOF94VNDisnZ6cZookmoRtJcgJoxE32AEHvlfKrClDwAnd0Uf4ZQs6nHwNmI+L2v327dmI03jhqvIX5p7hGcrOiHfNuOKGvbdI94zWPWzVZzAMD1gy/MCqUpwcfSpyJ7ux6luQCXhhqwKsWSDyKCr+g574hQdEn4pM8AZuV9dabVkxxFyaCucwLC3E7QYHYnZbmjRhRVSv+XxLkzYO70THmZJmrnzXDByl1YobWJOq5HP41gVY29lEIy3dvuVhxxRGbfnsYI
 b5ihyC4f
 09ZR+a0C6RlBNm3B6pYIBzelHeTlbd6MRqAul7RVxBt2irJU09HrjuOby3CeIng/GCmxDkzS75LVKZyjeS8FKhlqVNUGK836LpdCH2N8L9oXOhDksOeRBGfnqALKSxm9y2gyeguOtSfzX2He0jq+NErWaXeIeupOvWsXjr2Wy4WcNejxgkpoVtsIkfFkDRNlFKCeVqSFiWtpFad/wZTV97fSwFrnPsEW0SKrR7EfxTtOi2jl9PgJ9HygtnzZRzD8DozU1MXC54WBdjs2q48z/HpzaItXzKY+z/1wwdIOXNqO+jmwMryRqFocE29DnmUVtVUozBq7/YS6sGNh6Kah07Ef/hRqT4DJRlDFZDJkHylcyHlf8Jz2W+2z5MRlPm8f1gqbYiR4OQOaOAbagib6xUvKCA9gW7/jOIaUjthH39obXS7/d5BdHQbvLmblIX3FrgfbU9Du9SWQug/+ozR3hs9s8HVwZvv9+JoKR3KlEhQNRWJbY9T5LB+vKzOSBF5sahaOmhRIYFC+UVwyznziNXbzWMoGP93AVDBbw6AkB/a1hPDTdFImKOF8vZD3bgZYGS5MUGGr4ynHfKhZuIuz62lF16mjrbGSYL6MzQ+oY8QxVX8rES+Eh1DaDy/dcleujSkgptUqiJPu8bima0zcMUXXlIHsQsLE3mqMz7pUgJ8LLQFraeBL89xxZ1Y6XPRmvXbQu2xe5gAsBWJPjHvbnhJwZm4GLNzid/3eI8bUMo4pn9+Oq5qHG496yOcLE8l4bXXQMVNvB5txn0LE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The top of the user stack is randomized by a fixed 18 bits of 4K pages
(1GB), while the mmap base and the PIE load address follow
vm.mmap_rnd_bits. With 48-bit and 52-bit VA that is 28 bits of 4K pages by
default since commit ac9de62b1902 ("arm64: raise default
ARCH_MMAP_RND_BITS for 48-bit and 52-bit VA"), so the stack has 1024 times
fewer possible positions than the mappings around it, and raising the
sysctl does not help.

Use mmap_rnd_bits for native tasks. Its minimum is 18, 16 or 14 bits for
4K, 16K and 64K pages, the same as the fixed mask, so no configuration
loses entropy.

mmap_base() reserves the whole stack range. At the maximum value the stack
and mmap would each take one eighth of the address space, and mmap_base()
could fall below the highest PIE load address and leave brk() no room.
Stay two bits below the maximum to keep mmap_base() above PIE. One bit
would also do, but leaves only 1.3GB between them with 36-bit VA; two
leave 3.3GB. The one exception is 16K pages with 52-bit VA, where the two
ranges already overlap at the maximum today. The defaults are not affected
by this limit.

The cost is address space: mmap_base() is about 1TB lower at 28 bits and
8TB lower at the maximum, out of 256TB. With 39-bit VA it is at most 16GB
out of 512GB. Compat tasks keep the fixed 8MB, because their address
space is small.

Daniel Micay wrote a similar change for linux-hardened in 2017, linked in
the issue below. It has no limit at the maximum and also covers compat
tasks.

Tested with 4K pages under QEMU, by reading the [stack] line of
/proc/self/maps in 250 (48-bit VA) and 120 (39-bit VA) new processes per
setting. Random stack bits:

                            before   after
  48-bit VA, 18 bits        18       18
  48-bit VA, 28 (default)   18       28
  48-bit VA, 33 (maximum)   18       31
  39-bit VA, 18 (default)   18       18
  39-bit VA, 24 (maximum)   18       22

32-bit programs keep 11 bits, and no stack randomization is done with
randomize_va_space=0. A program that uses brk, large mmaps, a deep stack
and threads still works, also when built with AddressSanitizer or
ThreadSanitizer on 48-bit VA at the default. ThreadSanitizer from GCC 13
fails at 33 bits with and without this patch. Other page sizes were only
compiled.

An AI assistant (Claude) wrote the patch, this text and the tests, working
from the KSPP issue.

Suggested-by: Daniel Micay <danielmicay@gmail.com>
Link: https://github.com/KSPP/linux/issues/279
Signed-off-by: Ahmed Mohamed Sabri <ahmedsabri85@gmail.com>
---
Not addressed: mmap_base() and randomize_stack_top() each read the
sysctl. If root raises it during an exec, the stack of that one program
can end up below the gap that mmap_base() reserved for it.
arch_mmap_rnd() reads the sysctl the same way.

KSPP #279 also asks for x86_64. This patch is arm64 only.

 Documentation/admin-guide/sysctl/vm.rst |  3 +++
 arch/arm64/include/asm/elf.h            | 13 ++++++++++---
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/Documentation/admin-guide/sysctl/vm.rst b/Documentation/admin-guide/sysctl/vm.rst
index 18dd0ac9e..a2dc844c6 100644
--- a/Documentation/admin-guide/sysctl/vm.rst
+++ b/Documentation/admin-guide/sysctl/vm.rst
@@ -610,6 +610,9 @@ resulting from mmap allocations on architectures which support
 tuning address space randomization.  This value will be bounded
 by the architecture's minimum and maximum supported values.
 
+On arm64, this value also selects the number of bits used to randomize
+the stack of native tasks, up to two bits below the maximum.
+
 This value can be changed after boot using the
 /proc/sys/vm/mmap_rnd_bits tunable
 
diff --git a/arch/arm64/include/asm/elf.h b/arch/arm64/include/asm/elf.h
index 5a0bd3d38..fe78c38ed 100644
--- a/arch/arm64/include/asm/elf.h
+++ b/arch/arm64/include/asm/elf.h
@@ -131,6 +131,7 @@
 #include <linux/bug.h>
 #include <linux/errno.h>
 #include <linux/fs.h>
+#include <linux/minmax.h>
 #include <linux/types.h>
 #include <asm/processor.h> /* for signal_minsigstksz, used by ARCH_DLINFO */
 
@@ -178,13 +179,19 @@ struct linux_binprm;
 extern int arch_setup_additional_pages(struct linux_binprm *bprm,
 				       int uses_interp);
 
-/* 1GB of VA */
+/*
+ * Native tasks follow vm.mmap_rnd_bits, whose minimum gives 1GB of VA. Stay two
+ * bits below its maximum, so that mmap_base() remains above the highest PIE
+ * load address (except at the maximum with 16K pages and 52-bit VA).
+ */
+#define STACK_RND_BITS			min(mmap_rnd_bits, mmap_rnd_bits_max - 2)
+
 #ifdef CONFIG_COMPAT
 #define STACK_RND_MASK			(test_thread_flag(TIF_32BIT) ? \
 						0x7ff >> (PAGE_SHIFT - 12) : \
-						0x3ffff >> (PAGE_SHIFT - 12))
+						(1UL << STACK_RND_BITS) - 1)
 #else
-#define STACK_RND_MASK			(0x3ffff >> (PAGE_SHIFT - 12))
+#define STACK_RND_MASK			((1UL << STACK_RND_BITS) - 1)
 #endif
 
 #define COMPAT_ELF_PLATFORM		("v8l")

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.43.0


