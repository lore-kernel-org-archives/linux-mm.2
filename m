Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 56EE9606A32F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 21:25:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Y/hqysQl
Received: by kanga.kvack.org (Postfix)
	id 36FF76B05B2; Sun,  6 Dec 2026 16:25:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 320516B05B3; Sun,  6 Dec 2026 16:25:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 237326B05B4; Sun,  6 Dec 2026 16:25:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id EA5346B05B2
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 16:25:42 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 5E74F1A06F4
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:25:42 +0000 (UTC)
X-FDA: 85514840124.22.4957A04
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 68A5AC0019
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:25:40 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b="Y/hqysQl";
	dmarc=none;
	spf=pass (imf10.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796592340;
	b=r5USKO0K5r31VvpEFOoWLiVMdqOvczLs2yWRTPi94KkJ1OjCPQxVsHJepS/8biBeZVzp7G
	9rYpyM0B7/aetxnavtg+yRD8A4KVlJ86atiU+ehhEJncW0tyJPVZaUkL9KFrD4+QZOsgA+
	c/oaTXU29aky9aSUoyAJrxAF21bhlXc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796592340;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1FBar36nhfxQ9jWfmwlIjmC7dXZPn/mAbAQqcC2sPGU=;
	b=v+vX5gIJGen6tB1cB83S87AwK7EgrjQWiowvfAhZidHYZylW7bkjVHWAn9ZfkBCt6yDmS9
	BBFWnZ+oTI3C9nqonw13qaMFVkbohr72rmy29B7NnzF0G0R4vxCDK4CwkgmWS4GS8C6N2R
	D2Nwcf1f6KvtvSrPyr82Q3jldBdSHz0=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b="Y/hqysQl";
	dmarc=none;
	spf=pass (imf10.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 46D2443DC7;
	Sun,  6 Dec 2026 21:25:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D6E81F0092B;
	Sun,  6 Dec 2026 21:25:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796592339;
	bh=1FBar36nhfxQ9jWfmwlIjmC7dXZPn/mAbAQqcC2sPGU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Y/hqysQlalwh6ED8EeceQvd6aybBSR1okQ0T5uoSF0bkeNAr4QsXbBkNPbrkQpv9l
	 EM6yvsEU3uy86ci4XrFqzzDXnk9fC/3OPppUXMVV/+qZaHu5r6pylyD1r7Pb/69561
	 4OHzqCTsZWbuJ0buPQM1tcf2oJyoap5Z/ALh2Zyk=
Date: Sun, 6 Dec 2026 13:25:38 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Cc: "Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes
 <ljs@kernel.org>, David Hildenbrand <david@kernel.org>, Shuah Khan
 <shuah@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, Jann Horn
 <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, Mike Rapoport
 <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko
 <mhocko@suse.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org, ts930@dgu.ac.kr, alx@kernel.org,
 linux-api@vger.kernel.org, linux-man@vger.kernel.org
Subject: Re: [PATCH RESEND 0/3] mm/mlock: make zero length requests a no-op
 and reject wrapping ranges
Message-Id: <20261206132538.f1ff239bcab8e3350ac358e0@linux-foundation.org>
In-Reply-To: <20261102074412.189554-1-azpijr@gmail.com>
References: <20261102074412.189554-1-azpijr@gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 9srdy3uwf99otmxqpe134p4wqmtnxfof
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 68A5AC0019
X-HE-Tag: 1796592340-189739
X-HE-Meta: U2FsdGVkX18mCgU+6reCUpjAk+j3mlAMF6WWYsjr4HRg4jMoKVwBX2LD4IA7Aooy+BMlUapGYk6xnf5/14lNInOIfH5BdoCRMIuT9lNuuCg/s85uTllotf5wyPCO8t27iULls+WgCLE/YdnU41kJxoqzJGFOlFtyy/lvK8dMzJfOtbdPJE6la8FzHp32dvekJcgq8BWHSj0w6eSnpbopfoBHpOk8/KjTEMPzeGf72XRZIpEGD3SI7iaAay/7bVp8bk1O9T7peZAix1rev7+Ig96JPKquT9BvlwoTGIINY4iUnlBZQvCzpy5ViDm2YHsR22toFayEqAqrlVrQzzxBRXvWF44+bOnvjsfch5HdwaVZCwGXgThqAOQ50pqUfBtMWmkNQ/yhscvW0ntNHh7r0ptxewF0SkDAPX9+SYBVnYLBcLCkFthHBJ7M2t6xHhe7oHKsCWFnPzRUktmt6UyElxiqD1Mx+EYHnAkDFYpy2bD2I8vYM0eEhawmDN6RYpg0eqK5GX8jXY1/NNCttjdrIWXNJyi4rkBTG8+65/7+cWNj0UcibSmkvuLCKgaFmY1qZZeEuQRu0exElRbZgqzqarfpRfy3Hs6DB+cdkhqaQnk4OJ7FeVDG5w6WT03q3HOTMpWslVmyjI80mdJpQ0VRWsf7dz0axh4p2V0drKM0/WYCSTlLb9mc3Kmt6RfMz+ikDVDsc8KBsV+PX5rGrTdBGQ0vsOwD87OVIe1UdEuEe/PJ9sCj6U1cGsQjwzC9b3jM6rYv8qY7732mGtank9cGFLcGbBSdm+DcKfx1SS9DrsPrx4VUSt3CtRjoSvAT29eFR5Fi2MtiTfI6GKeHbMu3CL2Q2yFKvzyQcdCvpPqgSUkgWCq8XXXonA4RV98GyG0sZ5Tr/ioLXI+0B5Y0sd8timbl/KOU3WpK84sFqEYJvI2ViL4Lw7qRc6a7IjYiPuYYduyHzaGKqmledWDxq14
 NhLTetTh
 S9qhYm60PjjU10hWFp48wFixacYaRpAG5YXYOtq8YO7AOFyDjI4Tm+Q1+qluSZi1k52T+6MMXazgEtG9hr5fFYGV1UKb6p2SgvkTrOLPRLuBnj0VTIqr94cfGIiJixHGmW6EblqOCEq/9apPKujdmL9dUAOJuEH6iKkccnhLWOMz/Ck/AWcx+Fv4UFTUuSRhNFYD+S1tXS8YuiN9YnR2vnBAijLenINIoGCYBm4aDm2VaV+XranW1KbNRNjtCpKhpO53vq5gbvQ9ZWT5qES/o6OGAX3rcK8e3XLZz5R6qA+j+HIM/ROVOLdp7Sp4dRKfi3XfPvFrIiN3JAs5WKsqYRwz1PwBwQHyh6idhzrCmGwHdgUiqgm8GFBlF16wC0TraOuiqZRDdwR8VIl2FMVnrdNu+QJSXPH0asK4CXd4E2um7YVGIqbVY3MU6qIGwrZ/GTgV4PLcJ5FgZVjXU75gVNgIsA4ntFn2Hh6m+d1qGzPN+bB8+Sm4zG4d9A2EGmhK29iV1tlMPwx9SWu0l5yVL6jNf1DaDz+1xe9U89Y/5gUWmCMKGkaGKh5BA8awG9EWWU81HdWUpiN9xkaI+R19UBzUIL5XaG6In22aUZl04VGWYXrzMxSq3be2JJWC0gxfU6fLptrMSg9uWqB0zEKpy2P6zbTg5szcbttIyOZd5qINW404lRnMreqEQoQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon,  2 Nov 2026 08:43:58 +0100 "Jose A. Perez de Azpillaga" <azpijr@gmail.com> wrote:

> Follow-up to Park Tae-sun's patch [1], which was dropped. David asked
> which of the cases it raised can actually be triggered, and for selftests
> that show them. Two can.
> 
> Patch 1 makes a zero length mlock()/munlock() a no-op before the address
> is rounded. Today mlock(addr + 5, 0) locks a page and munlock(addr + 5, 0)
> unlocks one.
> 
> Patch 2 rejects ranges where start + len overflows, or where the end
> overflows when rounded to a page. Today these get a silent success, act
> on a single page, or get -ENOMEM/-EINVAL depending on CAP_IPC_LOCK.
> 
> Patch 3 adds both cases to mlock2-tests.
> 
> I could not find the commit that introduced either behaviour in the git
> history. Both are already present in the earliest history I could find,
> so they may predate the imported git history. There is therefore no
> commit to use for a Fixes tag. I have not added Cc: stable since these
> changes intentionally alter UAPI-visible behaviour.
> 
> The mlock-random-test failure CI reported on [1] came from that patch,
> not the test: it assigned 0 to do_mlock()'s error, which has to stay
> -ENOMEM for the over-limit case, so mlock() over RLIMIT_MEMLOCK without
> CAP_IPC_LOCK returned 0 without locking anything. With [1] applied the
> test fails 40 runs out of 40; with error set back to -ENOMEM after the
> check_mlock_range() call it passes all 40, as it does with this series.

Thanks.  A/B tested and all looks good.

: Before the series, unaligned zero-length mlock() and mlock2() locked a
: page, zero-length munlock() unlocked one, and wrapping ranges could
: succeed or affect a page.  With the series applied, zero-length calls
: left VmLck unchanged and wrapping ranges returned EINVAL without
: changing VmLck.  The native mlock2-tests passed 31/31.  Additional
: checks of page boundaries, RLIMIT_MEMLOCK, privileges, overlapping
: mappings, concurrent unmap and replacement, and the new overflow error
: paths found no kernel warning or incorrect locked-page accounting.

I'll append the fixup which we dicussed.

Below that is a fix for another 32-on-64 compat thing I hit.  Please
check.

Seems that 5 or 6 selftests are needing to find out "am I a compat
process".  And a few more should do this but forgot.  So a general
selftest-wide is_compat_task() is needed.  This one which uses
/sys/kernel/address_bits seems a pretty good way of doing that.



From: Andrew Morton <akpm@linux-foundation.org>
Subject: selftests-mm-test-mlock-and-munlock-range-normalisation-fix
Date: Wed, 25 Nov 2026 13:05:16 -0800

ULONG_MAX has the test binary's width. A 32-bit
binary on a 64-bit kernel passes 0xffffffff, which does not overflow
the kernel's arithmetic. Requiring EINVAL can therefore fail on a
correct kernel.

Require the calls to fail on a 32-bit binary, while retaining the EINVAL
check on a 64-bit binary.  The mlock tests continue to check that the
failed calls did not change VmLck.

Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Jose A. Perez de Azpillaga <azpijr@gmail.com>

 tools/testing/selftests/mm/mlock2-tests.c |   19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

--- a/tools/testing/selftests/mm/mlock2-tests.c~selftests-mm-test-mlock-and-munlock-range-normalisation-fix
+++ a/tools/testing/selftests/mm/mlock2-tests.c
@@ -286,6 +286,13 @@ static void test_munlock_zero_length(voi
 	munmap(map, 2 * page_size);
 }
 
+/* A 32-bit request may not wrap in a 64-bit kernel. */
+static bool overflow_rejected(int ret)
+{
+	return ret == -1 &&
+		(sizeof(unsigned long) == 4 || errno == EINVAL);
+}
+
 static void test_mlock_length_wrap(void)
 {
 	unsigned long page_size = getpagesize();
@@ -301,7 +308,7 @@ static void test_mlock_length_wrap(void)
 	vmlck_before = get_vmlck();
 	errno = 0;
 	ret = mlock(map, ULONG_MAX);
-	ksft_test_result(ret == -1 && errno == EINVAL,
+	ksft_test_result(overflow_rejected(ret),
 			 "%s: mlock() with a wrapping length is rejected\n",
 			 __func__);
 
@@ -313,7 +320,7 @@ static void test_mlock_length_wrap(void)
 	vmlck_before = get_vmlck();
 	errno = 0;
 	ret = mlock(map + 5, ULONG_MAX);
-	ksft_test_result(ret == -1 && errno == EINVAL,
+	ksft_test_result(overflow_rejected(ret),
 			 "%s: unaligned mlock() with a wrapping length is rejected\n",
 			 __func__);
 
@@ -345,7 +352,7 @@ static void test_mlock_addr_overflow(voi
 	vmlck_before = get_vmlck();
 	errno = 0;
 	ret = mlock(map, len);
-	ksft_test_result(ret == -1 && errno == EINVAL,
+	ksft_test_result(overflow_rejected(ret),
 			 "%s: mlock() with an overflowing addr + len is rejected\n",
 			 __func__);
 
@@ -369,18 +376,18 @@ static void test_munlock_range_overflow(
 		ksft_exit_fail_msg("mmap error: %s\n", strerror(errno));
 
 	errno = 0;
-	ksft_test_result(munlock(map, ULONG_MAX) == -1 && errno == EINVAL,
+	ksft_test_result(overflow_rejected(munlock(map, ULONG_MAX)),
 			 "%s: munlock() with a wrapping length is rejected\n",
 			 __func__);
 
 	errno = 0;
-	ksft_test_result(munlock(map + 5, ULONG_MAX) == -1 && errno == EINVAL,
+	ksft_test_result(overflow_rejected(munlock(map + 5, ULONG_MAX)),
 			 "%s: unaligned munlock() with a wrapping length is rejected\n",
 			 __func__);
 
 	len = (size_t)(0UL - (unsigned long)map);
 	errno = 0;
-	ksft_test_result(munlock(map, len) == -1 && errno == EINVAL,
+	ksft_test_result(overflow_rejected(munlock(map, len)),
 			 "%s: munlock() with an overflowing addr + len is rejected\n",
 			 __func__);
 
_


From: Andrew Morton <akpm@linux-foundation.org>
Subject: selftests/mm/mlock2-tests: skip overflow tests in 32-on-64 compat mode
Date: Wed, 25 Nov 2026 13:05:16 -0800

The range overflow tests fail on a correct 64-bit kernel when mlock2-tests
is built as a 32-bit program.  The largest length which such a program can
pass is 0xffffffff, and that does not wrap in a 64-bit kernel.  The kernel
sees an ordinary 4GB request and returns -ENOMEM.  With CAP_IPC_LOCK,
mlock() first locks every mapping from the address up to the first hole,
so VmLck changes as well.

A 32-bit program cannot pass a 64-bit kernel a range which wraps, so there
is nothing to test.  Report the nine range overflow results as skipped.

/sys/kernel/address_bits has the kernel's address size in bits so use
that.

A 64-bit program, and a 32-bit program on a 32-bit kernel, must still get
-EINVAL and an unchanged VmLck.

Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Cc: Alejandro Colomar <alx@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Jann Horn <jannh@google.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Park Tae-sun <ts930@dgu.ac.kr>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Vlastimil Babka <vbabka@kernel.org>

 tools/testing/selftests/mm/mlock2-tests.c |   43 ++++++++++++++++++++
 1 file changed, 43 insertions(+)

--- a/tools/testing/selftests/mm/mlock2-tests.c~selftests-mm-mlock2-tests-skip-overflow-tests-in-32-on-64-compat-mode
+++ a/tools/testing/selftests/mm/mlock2-tests.c
@@ -293,6 +293,40 @@ static bool overflow_rejected(int ret)
 		(sizeof(unsigned long) == 4 || errno == EINVAL);
 }
 
+/*
+ * Return true for a 32-bit program on a 64-bit kernel.
+ * /sys/kernel/address_bits is the size of a kernel pointer in bits.
+ */
+static bool is_compat_task(void)
+{
+	unsigned int bits = 0;
+	FILE *file;
+
+	file = fopen("/sys/kernel/address_bits", "r");
+	if (file) {
+		if (fscanf(file, "%u", &bits) != 1)
+			bits = 0;
+		fclose(file);
+	}
+
+	return bits > 8 * sizeof(long);
+}
+
+/*
+ * A 32-bit program cannot pass a 64-bit kernel a range which wraps.
+ * In that case report the test's results as skipped and return true.
+ */
+static bool skip_overflow_test(const char *test, int nr_results)
+{
+	if (!is_compat_task())
+		return false;
+
+	while (nr_results--)
+		ksft_test_result_skip("%s: 32-bit program on a 64-bit kernel\n", test);
+
+	return true;
+}
+
 static void test_mlock_length_wrap(void)
 {
 	unsigned long page_size = getpagesize();
@@ -300,6 +334,9 @@ static void test_mlock_length_wrap(void)
 	char *map;
 	int ret;
 
+	if (skip_overflow_test(__func__, 4))
+		return;
+
 	map = mmap(NULL, 2 * page_size, PROT_READ | PROT_WRITE,
 		   MAP_ANONYMOUS | MAP_PRIVATE, -1, 0);
 	if (map == MAP_FAILED)
@@ -340,6 +377,9 @@ static void test_mlock_addr_overflow(voi
 	char *map;
 	int ret;
 
+	if (skip_overflow_test(__func__, 2))
+		return;
+
 	map = mmap(NULL, 2 * page_size, PROT_READ | PROT_WRITE,
 		   MAP_ANONYMOUS | MAP_PRIVATE, -1, 0);
 	if (map == MAP_FAILED)
@@ -370,6 +410,9 @@ static void test_munlock_range_overflow(
 	size_t len;
 	char *map;
 
+	if (skip_overflow_test(__func__, 3))
+		return;
+
 	map = mmap(NULL, 2 * page_size, PROT_READ | PROT_WRITE,
 		   MAP_ANONYMOUS | MAP_PRIVATE, -1, 0);
 	if (map == MAP_FAILED)
_


