Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CA2D7606A687
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 06:32:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=OpJtlqjt
Received: by kanga.kvack.org (Postfix)
	id B60B26B05B0; Wed, 30 Dec 2026 01:32:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B118E6B05B1; Wed, 30 Dec 2026 01:32:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A01126B05B2; Wed, 30 Dec 2026 01:32:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 20FDB6B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 01:32:13 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 93E321A0AC4
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 06:32:12 +0000 (UTC)
X-FDA: 85599679704.01.8ADADD4
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf11.hostedemail.com (Postfix) with ESMTP id 81AEF40005
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 06:32:10 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=OpJtlqjt;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf11.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798612331;
	b=EE1Sw9mZdfjsM//4kBLgXOYXPw/UWoVM8FD3Nh7cm7+6cCL8b87LyhB3TH+bxu53ugu0yT
	clC0KReioceYTOH6deU7SawkOxbtQeyFqsz+imcOWJtNpZWRnU5a9tU5E0g8321IEFac2o
	InNuy6lgeqiofXWW+6AmrFkeATIYssA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798612331;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FSbSB4sFfcHqT/r8qHBLzVztUcTtcvwhqAJZwMHJo+o=;
	b=e6cEJOtYu8wIwF1cf50iw3ZrIDKgYly4JpKl8iSUOOHzxGM7HmQoXmSDKtO3Cb5qi3+Mez
	uRYAMc3P8bh/TA7omMOi7XfvU/2VCUNb58amlzCgdQ77cQOoBUeFCZes+YMal1XRf1NIKA
	7I8n7ZO0WX+iOIS2aS2jmcED3LryPIE=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=OpJtlqjt;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf11.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C7727143D;
	Tue, 29 Dec 2026 22:32:06 -0800 (PST)
Received: from [10.164.19.63] (unknown [10.164.19.63])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C27453F632;
	Tue, 29 Dec 2026 22:32:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798612329; bh=mJp08mtYnc0T97yo1lE564brAC9ZfbAy2ICPz4aZjKs=;
	h=Date:Subject:To:References:From:In-Reply-To:From;
	b=OpJtlqjtuzUV/hk2aFNhL5RKx4k1I44iE5otA7F+zSZnENn0tNXoT3qGo7Ns0X2Sv
	 uT2nX2yQhsoCd/0MjR2VMtisgSV8YwaJ+j5PS4+8MOxNWzeiIu3aO35teknm6nl7qK
	 2HCmQ7JLgT5oG3KjW+GPR8mfRJuMkd0x7wv8Ddyo=
Message-ID: <1ad40d99-e616-4a7c-bfa7-7ba9d91092b7@arm.com>
Date: Wed, 30 Dec 2026 12:02:04 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/page_alloc: inline free_tail_page_prepare()
To: zzallirog@gmail.com, Vlastimil Babka <vbabka@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan
 <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261229-tail-page-v1-1-bf2edd86f0dc@gmail.com>
From: Dev Jain <dev.jain@arm.com>
Content-Language: en-US
In-Reply-To: <20261229-tail-page-v1-1-bf2edd86f0dc@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 81AEF40005
X-Stat-Signature: rbfxotie3u465kkspscj8co8we7fes8d
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798612330-462561
X-HE-Meta: U2FsdGVkX1+z3WtGRVKqDgoE578ipihOqEulLVYB3jb68GIh53+fSz3z+VAlqwIIWE2+dn4m8Zk4xEFHYPft2Xwzp7TxV5ZO6rrBnbEmo7FrEp4TYe20y9u5bL43StqhSAcEtoATiQ5QHsBmFWuOXg8Tn85Fk0r0bojUlJ3BpfWUujVQP6Gzzjp46lALpdm5IzkpH4w1EAbNvmuNsfnjuXrz3I8cqrYy/QUjHCeUkUUWEt/jt/gwPtSIg52XDvQ/Jo7dr6P9XsHCZYDJREmRyaAva4LBoBrWEUS8g96/LX93/SVQ5t5wDaEnr7pmhmDQ6QeMoQl1gZ1H05z6hz96ZaLFQ3BeFFhPGcsPtnzCIn5ts1xPIGKGKqstLs5lVuo4Kv7xNFTSU5b52mujMjYcnYfnLqZ8WfccYr7rdDxZ3XZIZq3KqvpBL86DKCe0L7qttqKM1W0V8+ez3VkUtE6/1QmC+ZlAIiXt2uuKyquLVf58oevcLAeJGIpOBEFFCUiHYPJZxoJMY0ZyfSx6MpDT30XSjrRpbZ11QasaXQElZZKClHdyMfrY/OtM/wYQfEvQmNiIc3f73hJ8xHz96L8ByxlY4bBzQLsbWdfT7f+us7net7F6FlvQE7ixX8lzeWWjLpP7rvmHqcFzbOAqvr/v7qmsFhvVZXRE8eR/3n51212ewOLzkD2FXFY8pOJ2LTrSWob2zhgaA/Xjwp5QxIT+ZDliojEO6ASW2v/1YvTvFuRTBtSk/hcWZNppL0kJBDPsdLCjsKQshjbcu+U5V/R8hqLS24dK5y7CARgjK8j6ub/sxMxsTKAHlWEdYshUlMPgmF3eeJWgs1iAk2SxUH5QpDMDjy8dSOl07sfEywL86FsJA6pu575lBZqXZdZdWIYZ73Qe0CrdrRNxMg90dgOeL4F+HJ26nx2gzYOdsIdkUmMxMFjToD66QB4/z3uJCMi/HOr9kUCN8ZAETiMntrJ
 jDhBfYaE
 mmh/5W2DRkPsWAMrtJ5tOhqtdRWWbyNPUAfwfldCOc4QZW6ZyeT5lEN3ypxD30IT8rZRHj5ihrwBFpslubKMtXUm/GPl4VGJsxuHbSdyAGr9WbRnq4ywbAEbLj/4fFHqB5W5DRhEjt0gAls2fYNaUAfBz27dSzI/CWuDJbPabk7V6U40SXtVn7ysaWuKrEWGzgD0eoMhegVC1s6iyAHN10Sx8mqCu/Q7OsyNx8LJWldgNvfgAMPRggXlRh08t5uhGq4jsV62u19ksmwU8i2oMLbE8BSBWsKXHB8FRUCpT4paBOuJKdP/haP1Sn329BxUhca/o/IWLCF7eK9PUNp67pHsccbxtyZxx9yGRyoQpaM+Zd/mMvsd8ks/lSZ2pnrmevSE2sh+XoT7CNf+N8ABkGI1AquVN5X/bmaAPpXGe4NH5X900qAAAa5drViO8qc5YcFgEI3raEk/BCJVfS+e8VddUbCY2CzRaUEFW0kLwHTJ76eB3SVIr5jyony66nP5ingFDAX4WvxiFoK1r6XKSG40oibBSoviij24p
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 29/12/26 8:42 pm, Ivan Bush via B4 Relay wrote:
> From: Ivan Bush <zzallirog@gmail.com>
> 
> Freeing a compound page calls free_tail_page_prepare() for every tail
> page, which is 511 times for a 2 MB folio. The function has one call
> site, in __free_pages_prepare(), but that one is inlined into four
> callers, and gcc 16.2 keeps free_tail_page_prepare() out of line. For
> all tail pages but the first three it only runs a few instructions,
> with page checks enabled (init_on_alloc=1 does that) and without them.
> 
> With Safe RET, the SRSO mitigation of AMD Zen 1 to Zen 4, every return
> is mispredicted by design, so the loop spends most of its time on
> these returns.
> 
> Mark the function __always_inline, like __free_pages_prepare() which
> contains the loop.
> 
> MADV_DONTNEED on faulted anonymous memory in a guest on Zen 4 with Safe
> RET, CPU cycles per folio, median of 12 boots per kernel. The change is
> the median over pairs of boots, with its 95% confidence interval:
> 
>                            before    after    change
>   2 MB,  init_on_alloc=1    21440    11654    -45%  [-48, -44]
>   2 MB,  init_on_alloc=0    15968    10441    -36%  [-44, -34]
>   64 KB, init_on_alloc=1     1804     1492    -18%  [-19, -16]
>   64 KB, init_on_alloc=0     1607     1433    -11%  [-17,  -7]
> 
> There are 511 fewer branch misses per 2 MB folio. A whole cycle of
> fault, clear and free gets about 4% cheaper with init_on_alloc=1 and
> stays within the noise without it. With spec_rstack_overflow=off the
> difference between the builds is within the noise.
> 
> The kernel text grows by 1.6 KB.
> 
> Signed-off-by: Ivan Bush <zzallirog@gmail.com>
> ---

I could get approx 16% improvement on an arm64 machine with this patch,
with init_on_alloc on. I did not see a regression with 4K folios. The
kernel text increased approx by same amount you mention. So:

Tested-by: Dev Jain <dev.jain@arm.com>


Interestingly, with init_on_alloc on, I also get approx 6% improvement with
the following change, without increasing kernel text (there is obvious
improvement with !init_on_alloc, which I didn't check):

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 2fef4092c913..8c8095807e9e 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -1096,10 +1096,6 @@ static int free_tail_page_prepare(struct page *head_page, struct page *page)
 	 */
 	BUILD_BUG_ON((unsigned long)LIST_POISON1 & 1);

-	if (!is_check_pages_enabled()) {
-		ret = 0;
-		goto out;
-	}
 	switch (page - head_page) {
 	case 1:
 		/* the first tail page: these may be in place of ->mapping */
@@ -1377,8 +1373,15 @@ static __always_inline bool __free_pages_prepare(struct page *page,
 		for (i = 1; i < (1 << order); i++) {
 			struct page *tail_page = page + i;

-			if (compound)
-				bad += free_tail_page_prepare(page, tail_page);
+			if (compound) {
+				if (!is_check_pages_enabled()) {
+					tail_page->mapping = NULL;
+					clear_compound_head(tail_page);
+				}
+				else {
+					bad += free_tail_page_prepare(page, tail_page);
+				}
+			}
 			if (is_check_pages_enabled()) {
 				if (free_page_is_bad(tail_page)) {
 					bad++;




> Found, written and measured with the help of an AI coding assistant
> (Claude).
> 
> The cost of a return from a small function under Safe RET was shown by
> Kiryl Shutsemau in "x86/mm: Remove the zapped-entry checks"
> (https://github.com/linux-mm/linux-mm/pull/6030).
> 
> Moving only the is_check_pages_enabled() test into the loop gains nothing
> with init_on_alloc=1, because the checks are enabled then and the call
> stays.
> 
> The gain for 2 MB folios repeats in two more builds: -49% with all
> functions aligned to 64 bytes, and -43% with a config based on
> x86_64_defconfig. The 4 KB fault and zap paths, fork and exit, pipe and
> loopback TCP show no slowdown. Filling new slabs with small objects is
> 1.4% slower [0.7, 2.2] in one code layout and unchanged in the other;
> aligning the functions of the unpatched kernel moves it by 1.3% as well.
> 
> As a cross-check, a test kernel can bring the out-of-line call back at
> run time, so both forms run in the same boot and the same code layout.
> There the calls cost 10850 cycles per 2 MB folio with Safe RET, and 1690
> cycles (16% of the free, 0.4% and within the noise for the whole cycle)
> with spec_rstack_overflow=off.
> 
> Setup: Ryzen 9 7940HS, QEMU/KVM guest with 2 pinned vCPUs, "Mitigation:
> Safe RET", gcc 16.2.1, the config of a distribution kernel without
> modules. Boots of the kernels were interleaved in random order.
> 
> Built without new warnings: x86 allmodconfig (objects under test),
> allnoconfig, tinyconfig, i386, W=1; arm64 and riscv defconfig with clang
> (mm/page_alloc.o). With DEBUG_VM, DEBUG_PAGEALLOC and PROVE_LOCKING a
> tail page with a corrupted ->mapping is still reported. The mm selftests
> split_huge_page_test, khugepaged, madv_populate and transhuge-stress
> give the same results before and after.
> 
> This small program goes from 4277 to 2134 ns per folio here (median of
> 10 boots):
> 
>   /* gcc -O2 repro.c; prints ns per 2 MB folio freed, needs THP enabled=always or madvise */
>   #include <stdint.h>
>   #include <stdio.h>
>   #include <sys/mman.h>
>   #include <time.h>
> 
>   #define SZ (2UL << 20)
>   #define N 128
> 
>   static double now(void)
>   {
>         struct timespec t;
> 
>         clock_gettime(CLOCK_MONOTONIC, &t);
>         return t.tv_sec * 1e9 + t.tv_nsec;
>   }
> 
>   int main(void)
>   {
>         char *p = mmap(NULL, (N + 1) * SZ, PROT_READ | PROT_WRITE,
>                        MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
>         double t, best = 1e18;
> 
>         p = (char *)(((uintptr_t)p + SZ - 1) & ~(SZ - 1));
>         madvise(p, N * SZ, MADV_HUGEPAGE);
>         for (int r = 0; r < 50; r++) {
>                 for (int i = 0; i < N; i++)
>                         p[i * SZ] = 1;
>                 t = now();
>                 madvise(p, N * SZ, MADV_DONTNEED);
>                 t = now() - t;
>                 if (t < best)
>                         best = t;
>         }
>         printf("%.0f ns\n", best / N);
>   }
> ---
>  mm/page_alloc.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index eb64be8f8..dfea6aabb 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -1106,7 +1106,8 @@ static inline bool is_check_pages_enabled(void)
>  	return static_branch_unlikely(&check_pages_enabled);
>  }
>  
> -static int free_tail_page_prepare(struct page *head_page, struct page *page)
> +static __always_inline int free_tail_page_prepare(struct page *head_page,
> +						  struct page *page)
>  {
>  	struct folio *folio = (struct folio *)head_page;
>  	int ret = 1;
> 
> ---
> base-commit: 1d13ac1521613f14596217d28de93389b3cd2924
> change-id: 20261229-tail-page-7d33338649fc
> 
> Best regards,
> --  
> Ivan Bush <zzallirog@gmail.com>


