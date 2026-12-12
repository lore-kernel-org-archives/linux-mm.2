Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 83E03606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 03:51:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HSo+Zgrq
Received: by kanga.kvack.org (Postfix)
	id 36C316B00EF; Fri, 11 Dec 2026 22:51:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 31DC96B05B1; Fri, 11 Dec 2026 22:51:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 20AF46B05B2; Fri, 11 Dec 2026 22:51:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E7BE76B00EF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 22:51:51 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id DA35740C0D
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 03:51:49 +0000 (UTC)
X-FDA: 85533957138.02.E91A3CC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 3935F100013
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 03:51:48 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HSo+Zgrq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797047508;
	b=uTPU0+HOadUW/NVitTWg/P8Glidt6IKbJnIlzIurl5nSGYXagFgM5Qxpf1eSf6wovbuoi9
	yE386sxrSajGEiqKvqzSl5qXh1XsqHskkWY42uIOdwn7cjLx9yoLWu1pkH9LnB6g/RylNq
	smh9oWbyDNIxY2SvC5ZWdhWkbYI1u8o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797047508;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dm9s4YkqjjzsW+abJWl7uEbbWayg96hzlvBB0TXDHMQ=;
	b=OV6TUi16LSo1HA3valPq79OX2Rtne/xn/CVl+7AJZDVA5NO6LBAliHdBea7EwUnPuNXDba
	NDX0pN9rdUqSduznJkOpxdwEdZmXtLyveq1uAKU14X/6PdfbxrxhVxow252qmRMsCq/5mL
	OGwfQlz04XLRsqQaSH6vj3mpRQh1alQ=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HSo+Zgrq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C288B60DD1;
	Sat, 12 Dec 2026 03:51:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DF8E1F00936;
	Sat, 12 Dec 2026 03:51:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797047507;
	bh=dm9s4YkqjjzsW+abJWl7uEbbWayg96hzlvBB0TXDHMQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HSo+Zgrqt7LMo4jJkhn3H6K85g2FY6rPzZ/PG9xdlRpx9w0JZRdhoaqXZ8gr4FjHo
	 PA88zqXnIxCKValWfRqcv2WUBWmVjicGDR38AHRccnSYBb3XnjE+zNWAznO1Ga9Vfp
	 uQn9migLwJFnpfTBgF0NUCQN44UIMLHGI48EEjzygTiL+zCH5l17DyH0U4c++Ds9sP
	 86O/qhPBC+y5Jg5G01Mrr+hWsSBi5JfZBdHAdF6WB0plaXmZEYSra2U2Cae8OH+QwV
	 sPH08dlPO8un/DZPgq9w49eQA+vuMT27yijzCdkOTkROjlXla//diAeR1UuOsuCZEH
	 ESfs5dDEmfWsQ==
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
To: alexghiti@meta.com
Cc: akpm@linux-foundation.org,
	baohua@kernel.org,
	baoquan.he@linux.dev,
	cascardo@igalia.com,
	chrisl@kernel.org,
	david@kernel.org,
	hanchuanhua@oppo.com,
	kasong@tencent.com,
	kernel-dev@igalia.com,
	liam@infradead.org,
	linux-mm@kvack.org,
	mhocko@suse.com,
	nphamcs@gmail.com,
	rppt@kernel.org,
	shikemeng@huaweicloud.com,
	vbabka@kernel.org,
	youngjun.park@lge.com
Subject: Re: [PATCH 1/2] mm: swap: do not try to swapin folios larger than SWAPFILE_CLUSTER
Date: Sat, 12 Dec 2026 11:51:42 +0800
Message-Id: <20261212035142.88062-1-baohua@kernel.org>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <CAEmasaVGWCA7qZXhy594mCJ9sWH24cca7FQFfqxC7hJc7=xWmg@mail.gmail.com>
References: <CAEmasaVGWCA7qZXhy594mCJ9sWH24cca7FQFfqxC7hJc7=xWmg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 3ox9jjue4xpczna6tix11yet3d4cmqri
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 3935F100013
X-Rspamd-Server: rspam07
X-HE-Tag: 1797047508-366020
X-HE-Meta: U2FsdGVkX192CMLmXnqexvG5/imjQ4opEX7q+vQ4cRk5Gzw+f1e7ADpA0tJxW8+r3ZvkcRMmlLFq9sqcJIXz3b7SMqJ62rZguTFzeR3E+1/q3yynoy6nfXTDSdsoEs9kezN8C1vrjaQVyhMHAkndCX7Nyl2QEtTz0dQVeE99zx8karZ47XeV9em6JWTDraamJ+wwIw1kLrkEIKpmNeP0Ur+Crqff0E+uZ8yQutQ7VTYsoueApoF1zCRX5y77sbCQ+gRa8l1F4SYCFMuBqakEROhA2Rj4W4aPM8PX912zYFFMVy7SrlQl6i0vwgzIf/G2D4cV1qJhuy1Y5Nzr6VY4WXx2XmxWCeaxnqDYj/+zrrNqIwJHt0iAwf7f1B9iAisVR+eY4yz7VSjFDmLyrwDjpOs5fYMLHgLaMpXEwkKb6/CdJno8x0+fNAGlSMMSSXFf4H3+lP5Xuuysirs0ToLO6119BcgAz40iEiNX7fKDJkCGIsfAYSp8H6KO7oRTgA3dhAqKwQjMiTmtoMGH+TJAkCXfl35CQLxdVKwMU3JlO7AxNOIukqUAF4jmKPcC5l67y3ZsocfGkPqO4VjCuzB2Zw4T3RC2UhI7MRZ4Rvy4gPI87CN4EcbMObYaL+stx3IeFdKsJEIEGp+Kou+wPwTRZMrtxQGL0g6BW6BfTdqGY8qXzzXv3KMscUlAZZR7MFtJgUEfUZE8pQEXKe2hYD85pwMrLBUZj1+ovMLS3NcR/Ag6WaPJlwffdNoDafPFKIynGi6ayQmPfkT4Xafbd8m5tUa0itbKnoRnajFqli4x0QC9iqCE3EJAqW302syR234MdLnbysqi70xRtxjdaO8I0QI64ZlRFoVbhBjkq5qBv2yGa1phXEhVkFYXPcjM7mMWVsI2j6e4uFZeWkiLRiy29TAmc/qFmdcRNq6u7qUHkbQzQRq2lvy+pnpML4pB7eB4src3Qt23u3/EINaC2QB
 nHk5XpDy
 cZhfNn2I0jH2CoMK7TaUoqMB2SW2eDMww8l/ZkuwUbHOTicn8wDlNFzKulDL8jZ9LvdCtErzmjtxOkDfLuU01yYmmfKqY8OJExRTYme1zFeOgQ7L4Y7aIzWlcLixlRp/7qi49CEIIAFa2kJdNESNpNcg9LV64RrDFHwLaLrgpH3HuOnMi9hOQm+bG8pUGYz+tT0QUMQY8i2UW/SIjE9PO8Yj8I2u+IxsQDQioYs/gFCSxPA6Vf4OCFgm+XVIgnyyS8KbDLrtRWB8XxTmHCSQFsI4OLy/ECwsbavmNyWYj0KJo76nNk255V+ClWXSIiraUKjeOfl5Csg1RR9/cO++sKH9L1U34HhAeU5vid1JeriCgCRSIBP3A3V36Y8IGY3buvFVwS4+ZoI1eVvhXcAxpIBwmdw5c79362qifChueF2i9oFHDfJmAFhD4uYOxs0UVeP1KMWJvoMpWBw8ILdD+3uTFhlkZ7pOOYHmSnWGjOH7M9eXqyJYpAUYPHbIZ6OD+fdUwgORKGN2OmkLkkINC/sMP63jL5cipFXYAx3SAI2jpavHGUI1iI6U6yQSSa/icZHLfODvC7vxmDH9/WKij81uC8qVL6KuGddFtAQUF1cPtoBrGtDr6SSmZMMyObnDRgMuq6UWDNOrIINnJ2K+IslMLrg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 11:21 PM Alexandre Ghiti <alexghiti@meta.com> wrote:

[…]

> >
> > Yep, there's certainly a chance of swapping in a large folio,
> > but I suspect such attempts would rarely succeed, as this relies
> > on a contiguous set of pages happening to be swapped out in
> > sequence and getting contiguous swap slots. Meanwhile, we would
> > still pay the CPU overhead of trying.
>
> I was surprised by your answer because even if the large folio is
> split, the slots for the contiguous pages are allocated one after the
> other, so I thought there were good chances for them to be contiguous
> too.


Hi Alex,

My point is that with THP_SWAP disabled, we won't be able to maintain
swap clusters with order information. The key mechanism for preventing
swap fragmentation is associating an order with each swap cluster.
For example, a cluster that has served 64KB folio allocations will
preferentially continue serving allocations of the same order, rather
than being readily used for order-0 allocations.
In a real system with a mix of mTHPs and small folios, without
THP_SWAP, all clusters will soon become polluted by order-0
allocations.

I think the right approach for a system that wants to support
large folio swap-in is to support THP_SWAP in the first place.

I actually tested this using the simple microbenchmark that
simulates a real system with a mix of mTHPs and small folios.
I modified tools/mm/thp_swap_allocator_test.c to also report
swap-in counts for both 64KB and 4KB folios.

diff --git a/tools/mm/thp_swap_allocator_test.c b/tools/mm/thp_swap_allocator_test.c
index d4434df3dcff..516ba7519213 100644
--- a/tools/mm/thp_swap_allocator_test.c
+++ b/tools/mm/thp_swap_allocator_test.c
@@ -44,6 +44,8 @@
 	"/sys/kernel/mm/transparent_hugepage/hugepages-64kB/stats/swpout"
 #define SWPOUT_FALLBACK_PATH \
 	"/sys/kernel/mm/transparent_hugepage/hugepages-64kB/stats/swpout_fallback"
+#define SWPIN_PATH \
+	"/sys/kernel/mm/transparent_hugepage/hugepages-64kB/stats/swpin"
 
 static void *aligned_alloc_mem(size_t size, size_t alignment)
 {
@@ -116,6 +118,29 @@ static unsigned long read_stat(const char *path)
 	return value;
 }
 
+static unsigned long read_vmstat(const char *stat)
+{
+	FILE *file;
+	char name[128];
+	unsigned long value;
+
+	file = fopen("/proc/vmstat", "r");
+	if (!file) {
+		perror("fopen");
+		return 0;
+	}
+
+	while (fscanf(file, "%127s %lu", name, &value) == 2) {
+		if (strcmp(name, stat) == 0) {
+			fclose(file);
+			return value;
+		}
+	}
+
+	fclose(file);
+	return 0;
+}
+
 int main(int argc, char *argv[])
 {
 	int use_small_folio = 0, aligned_swapin = 0;
@@ -173,10 +198,19 @@ int main(int argc, char *argv[])
 		unsigned long final_swpout_fallback;
 		unsigned long swpout_inc;
 		unsigned long swpout_fallback_inc;
+		unsigned long initial_swpin;
+		unsigned long initial_pswpin;
+		unsigned long final_swpin;
+		unsigned long final_pswpin;
+		unsigned long swpin_64k_inc;
+		unsigned long pswpin_inc;
+		long swpin_4k_inc;
 		double fallback_percentage;
 
 		initial_swpout = read_stat(SWPOUT_PATH);
 		initial_swpout_fallback = read_stat(SWPOUT_FALLBACK_PATH);
+		initial_swpin = read_stat(SWPIN_PATH);
+		initial_pswpin = read_vmstat("pswpin");
 
 		/*
 		 * The following setup creates a 1:1 ratio of mTHP to small folios
@@ -215,15 +249,23 @@ int main(int argc, char *argv[])
 
 		final_swpout = read_stat(SWPOUT_PATH);
 		final_swpout_fallback = read_stat(SWPOUT_FALLBACK_PATH);
+		final_swpin = read_stat(SWPIN_PATH);
+		final_pswpin = read_vmstat("pswpin");
 
 		swpout_inc = final_swpout - initial_swpout;
 		swpout_fallback_inc = final_swpout_fallback - initial_swpout_fallback;
+		swpin_64k_inc = final_swpin - initial_swpin;
+		pswpin_inc = final_pswpin - initial_pswpin;
+		swpin_4k_inc = (long)pswpin_inc -
+			(long)swpin_64k_inc * (MTHP_FOLIO_SIZE / ALIGNMENT_SMALLFOLIO);
 
 		fallback_percentage = (double)swpout_fallback_inc /
 			(swpout_fallback_inc + swpout_inc) * 100;
 
-		printf("Iteration %d: swpout inc: %lu, swpout fallback inc: %lu, Fallback percentage: %.2f%%\n",
-				i + 1, swpout_inc, swpout_fallback_inc, fallback_percentage);
+		printf("Iteration %d: swpout inc: %lu, swpout fallback inc: %lu, Fallback percentage: %.2f%%, "
+		       "64KB swpin inc: %lu, 4KB swpin inc: %ld\n",
+		       i + 1, swpout_inc, swpout_fallback_inc, fallback_percentage,
+		       swpin_64k_inc, swpin_4k_inc);
 	}
 
 	free(mem1);

Unfortunately, this is the result:

With THP_SWAP:

~/mthptest # ./a.out -s
Iteration 1: swpout inc: 948, swpout fallback inc: 0, Fallback percentage: 0.00%, 64KB swpin inc: 942, 4KB swpin inc: 234
Iteration 2: swpout inc: 955, swpout fallback inc: 0, Fallback percentage: 0.00%, 64KB swpin inc: 952, 4KB swpin inc: 221
Iteration 3: swpout inc: 950, swpout fallback inc: 0, Fallback percentage: 0.00%, 64KB swpin inc: 948, 4KB swpin inc: 226
Iteration 4: swpout inc: 953, swpout fallback inc: 0, Fallback percentage: 0.00%, 64KB swpin inc: 951, 4KB swpin inc: 224
Iteration 5: swpout inc: 953, swpout fallback inc: 0, Fallback percentage: 0.00%, 64KB swpin inc: 948, 4KB swpin inc: 226
Iteration 6: swpout inc: 945, swpout fallback inc: 0, Fallback percentage: 0.00%, 64KB swpin inc: 940, 4KB swpin inc: 229
Iteration 7: swpout inc: 946, swpout fallback inc: 0, Fallback percentage: 0.00%, 64KB swpin inc: 944, 4KB swpin inc: 228
Iteration 8: swpout inc: 948, swpout fallback inc: 0, Fallback percentage: 0.00%, 64KB swpin inc: 947, 4KB swpin inc: 224


Without THP_SWAP:

~/mthptest # ./a.out -s
Iteration 1: swpout inc: 0, swpout fallback inc: 233, Fallback percentage: 100.00%, 64KB swpin inc: 0, 4KB swpin inc: 3842
Iteration 2: swpout inc: 0, swpout fallback inc: 232, Fallback percentage: 100.00%, 64KB swpin inc: 0, 4KB swpin inc: 3831
Iteration 3: swpout inc: 0, swpout fallback inc: 234, Fallback percentage: 100.00%, 64KB swpin inc: 0, 4KB swpin inc: 3822
Iteration 4: swpout inc: 0, swpout fallback inc: 233, Fallback percentage: 100.00%, 64KB swpin inc: 0, 4KB swpin inc: 3814
Iteration 5: swpout inc: 0, swpout fallback inc: 225, Fallback percentage: 100.00%, 64KB swpin inc: 0, 4KB swpin inc: 3825
Iteration 6: swpout inc: 0, swpout fallback inc: 228, Fallback percentage: 100.00%, 64KB swpin inc: 0, 4KB swpin inc: 3804
Iteration 7: swpout inc: 0, swpout fallback inc: 223, Fallback percentage: 100.00%, 64KB swpin inc: 0, 4KB swpin inc: 3833
^C

Obviously, I get zero 64KB swapin without THP_SWAP.

Also I can confirm from sys:

~/mthptest # cat /sys/kernel/mm/transparent_hugepage/hugepages-64kB/enabled 
[always] inherit madvise never

~/mthptest # cat /sys/kernel/mm/transparent_hugepage/hugepages-64kB/stats/swpin
0

>
> I missed two things:
>
> - the tail pages get their slots in reverse order, which make
> can_swapin_thp() fail.
> - sync devices prefer non-full clusters first, so there are more
> chances for the order-0 slot allocations to be scattered
>
> But Kairui actually fixed the reverse order here:
> https://lore.kernel.org/all/20261114-swap-thp-split-v1-7-dfa8d4fa448d@tencent.com/.
> That would make large folio swapin more likely, making Thadeu's patch
> more relevant?

Right, we definitely need Thadeu's patch, but in a different form:
simply return order-0 for swap-in attempts if THP_SWAP is disabled.

If Thadeu's system wants to support mTHP swap-in, it should support
THP_SWAP in the first place.

Thanks,
Barry

