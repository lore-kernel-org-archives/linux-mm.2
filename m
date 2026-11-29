Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DFFBA606A324
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 04:01:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQRJ7is2
Received: by kanga.kvack.org (Postfix)
	id F2F396B05B9; Sat, 28 Nov 2026 23:00:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E92A76B05BA; Sat, 28 Nov 2026 23:00:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D598A6B05BB; Sat, 28 Nov 2026 23:00:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 988F36B05B9
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:00:52 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id EF768A84B5
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 04:00:51 +0000 (UTC)
X-FDA: 85486805502.09.13B6784
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	by imf02.hostedemail.com (Postfix) with ESMTP id 2B81980009
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 04:00:50 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SQRJ7is2;
	spf=pass (imf02.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.222.173 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795924850;
	b=aaCw4Unq2DNJnSTA7QSgIswKHV0nS0lXAkzunnsRkQGD1dI1SUfciUO8y/IxnSA95+ia5q
	P0+ONNgs5oBrfrKGK3fSeRgGQ2HmS+3byr16nHRhKuSq6HBHmAMAs1NEh80FVlz+RmPsWB
	/WIxK8RpI2jJW9zQEIykN4iu8ykGf68=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795924850;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BMfICwFrn18rZRjtJ+tOjxbMNKDf2YtLQPFB+LFbbHc=;
	b=S6Morz9q/mKFgbSpMjb8/JsLjXh87jzBaKjkDGVnucAEUgIRO0+i6X0SHTVqNC8Ztr0JFk
	X9wgDLEHdYPyePvip/M7r6CWXPbngqJ5W2DYc6QC8Pb2j7lzBScXQyEMHFhFaRMG4gIL4t
	1tkS/SdS37iB5JGXKg95a9NriZE60G0=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SQRJ7is2;
	spf=pass (imf02.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.222.173 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94958650b09so894068485a.1
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 20:00:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795924849; x=1796529649; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BMfICwFrn18rZRjtJ+tOjxbMNKDf2YtLQPFB+LFbbHc=;
        b=SQRJ7is2+kj3bOSrAT3KgCJy69zRkp7rp+6sdW7RE/oYdFS8nO1mw/cVg9YTdJcSeO
         riLC4+2i5DlkPZWGPhotWJEF35GXzhqJ1/5ieAoSJ9DkYzRtSPC6sTPNkhv8+1lTjzCv
         nPVo6q0DgIlqeCregz8geOzxUxLjd6dWZspPAVm1aCdcDXQf9OFgjl7xxe8qjpztyagj
         uaM12C/+r6ljfYQr9TPXC38RymJbnPSN+5k2U1OkHVQhWriIxj+Kj9B25RLhaXT3dckq
         hjrgVLRWm1YJnBfaSAsZpY5MGZFz7n4vFtEO012917bf4K/nwBijnZY+fesQSps6o5/d
         aRfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924849; x=1796529649;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BMfICwFrn18rZRjtJ+tOjxbMNKDf2YtLQPFB+LFbbHc=;
        b=p2Eo0b1hpBxULT1YY/9EGn5A7lv0V0mIdZfEz0ASjwF1BHA8q3uxOTSwILRCrlo6mU
         Y70vIONbaTUtcLDICzuwiqY30OyLfBqjUGJBMx1dH4GRtzMNfv6JFnIBvZRlcOwYYBm5
         IdIsc0CVdCs+K0b2EJus6hKKywD8Kb+4vEj6w0CfstBq8TW6vqwc3CCLMkm33NazF+3v
         bpSUi4a9MaAYdMi3C+kLjInX6tqhOikBqua4h4fZxgxhiR70ICTQtIFXD4uHuhRBC72N
         RnreIjPDfjMCM7oThNpl2Di/skD/rLubzdQoJzhGp+0ZJZN3lsjlpaUY8cDC4qN1XAFk
         MSKw==
X-Forwarded-Encrypted: i=1; AL+hErH6fmKoW1qlgQEzx1XSZIRL4HQtbpPRIQPgFmcCPimTuPpK+Sw4n2SH9ydMUiUhTn9zi9mWJbyd2g==@kvack.org
X-Gm-Message-State: APuU4Z9NQiC+1Yp4yNbrDNOdjgyi3/PmpAQC9FpZUWWzvWm9roj99KsV
	Xgl7mZobH7r5h2IrxLLMxSTTspRk4ylWIkmPrSAMl62f6DjyLOV0Nf6L
X-Gm-Gg: AZFdTZeu78ZHig3hbNgTJVHCLGNRUyeqbPu+AX0jRFDkP79BuZSg8EBUaVSOY6SH8CI
	bco+HB/+JrTMdVLC6y+sPDRQ8SXC7srMwliPtxnVhIV8nFXbXvWyeaH7zozpbwBm/5xQFWQFW46
	nR7CPNBn+gQj9SMEhN8xCmDa+3aSK85+EaRWgtNTsXqbOQaagDr2NomOE2JLLtS6EWghUyQz4x6
	/b4VLVQ8ojO7xHif1sSA/kj+AX7esAFK3apo9rxnSOftBOQnGxqi3TZA/nyS6O0iBuQl5RDJNCv
	xuK7d3ooWUunXS9LENcXlFUWfuxw0BgYR228MIzxassYLD4wD4LVkUjervufMHlNOTXxNpm7ZBO
	e5A4JWK35QBzmgqzRIgUBbBTapk/CoKCdpEP6PTMT/BYOBWmz7eupOHdOOjUAmk5cVzUzGtBGxA
	umwXRnBDC9vrcO+V38BPyl4wGIF3cGVlE/anr/CKQ0E4WklTLRVTkMiHU5/jQamQXQ3Iaa43kGQ
	4fkJOjDEuzflYjDY6XriVfM37wOjRZZBw4Fpf8OFDruI1wiCkJa8E0dtqa0sW/NiD1MGyHSXe+1
	7g3FbbEKnwDFWeDG0qTCdJihZ+IUgQOISNmO5NFlKBccUfzyw8q1rAHzTsEktuYS4uCs9IXqK4l
	G7a+L
X-Received: by 2002:a05:620a:8001:b0:93f:2aa8:c555 with SMTP id af79cd13be357-949ba9fdb81mr4863413285a.57.1795924849108;
        Sat, 28 Nov 2026 20:00:49 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb40ea12sm2224162185a.35.2026.11.28.20.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 20:00:48 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH 2/3] selftests/mm: skip the mkdirty ptrace write tests without FOLL_FORCE
Date: Sun, 29 Nov 2026 07:00:40 +0300
Message-ID: <20261129040041.37139-3-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129040041.37139-1-ndokutovich@gmail.com>
References: <20261129040041.37139-1-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 2B81980009
X-Stat-Signature: fsui1uwt8dhhp65i5ej4bw7sx8crgfk1
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795924850-204651
X-HE-Meta: U2FsdGVkX1+Wvwd0j8JJ5vjZ1cgvM8R6c7bVQ028AGyiHLQGLLLcx80pvdI4zxfMmxx05OHMpnqKHvQn6qlxelmN2CEB4U3n/syw7BAPRxeFgBpqeYTrS5XmvfJ6PfY+fkIzBKvKr4X4I4/tVer56OI1/ZaZq5f3oE/BYZWu5ELajmrT6WU5tXbRMAGNOx6ERGRoKM9yHjQrxOnnnCTMEUZTD8eWUZrKUowDxPEstCnbDCk/0mqV1bHUaTHHl0AgFHM4EsqM4WRtMUjb6fBNqzENmeFkrN+gNHFBK07ueo93MKWcVPpVO1JT9xfA0cq+rhQNnR39O1ESkguxBfoWYMvJI8oc8/Qe0ZrsxwwgJyQR74209+zADeWqhJJHqdGC+p/OmGBM2nRz/5vtFjaXUR5KkLaddnLUlEfISe0T4oN74rKfnB+CoGYdbBix11kwxbHP+XCAtytZOpOgjyOqCXH2H0ARP8HF8ZOmujf6dZK+w0VY4/Oc2S8H67znYo2Xjo1JHHed+zotz5PBlyltm8k4m56D6ie5+foP29QxW5mc00DFfTMNwRfQj51gPzzS8jSAfw835eqnOgVSWWAQmLArBsOQektISXHw4yqETZ4Wbc9kVpLTccKIzhVw2vf66Lqkm4dsbLP7XrcK/qvKrFAI146XH/OJsPjIdmLIslLMGvWmAQq1fLTXihsp9DI2v8KmY2nAQ0gzC2xFYgjPknNSPU5Vk9FXkvz1r+me9lAh79O6EpCfMiiZ8oRra/NR+7gglF6boM9kEd8RtMBb/yoARriYrwAgTc8WZVqciI34bAgS6p7gaB/P0m/zt/iTHzpjScdExtMIYgriTWM58clcvTgDmKosJp0bmx0U07um1UxNopLFKCJ2R41g2oNjEz6zWxjVrKQpp68QOerrWE87Usfhue89sU4UpMGCaLhRNaeT9LG9SufvzVZWbBIAj3Mf9QcoKlauA9JTLEE
 16ofvOPt
 AVFnOjAAC2cxHH5q1RJY70ARYi6R5uYnRCei5MlasZaJQ0BO5o9F8PfTHkEePEL37pYlx3foNgaQMwIn5sXvrq/Mp+/rGu5b0jOgJAHVT5HEPPRqSBjIyiC2jlz3fq7fPYqsNrDdq3xqdWsAcGkAR8W9UfrXUAeJvxySPDde8lPYynzCTeMW4Ajd/gCZF1lc9q42fE/wmkAsCBqCHKIFcQg0jUDU2pPM3ternLWF2Lk+G3W7YkZQliP//rqNLzAFL1RJkJdT0CzPAUzHs4wgQxJTeRkKpCvqP2FQa4xHvXkC1ns3YYaCFRN8rA5QX3UaqvTfP2/oKnq7NKzCKWzg+ztVkjiUjrvawSYm83FXjB5++dxtfONDN2+vqI1XlSAgK5B2veAK7QnwIWJaDr9fmWPUnsq8SGsRmYD+Z2SkeCAnLPPw4zgdQ33wHHL8K6PJVKvFFffHVRzHeoeweXjp0fmnQMaRuu95Ot1ga1+kXM7YDMKOgGIui5tRoRN2yghrm2x/BW1SyWRRq9GhmjpURNLSqm11tnxIapXp7Vzxv2rKgyjv1SiAUdFSdGlyMD+gZStlOiU7KgAloYIZRmKURZV/tJ/XXOMKQiwIQc14i6e0w6l/2PovonpnXWdzIA/6gcPWJ4Xx74eqRmoe0uh9b0hnufzTGuxv9pwC7d7//tTEsmxTrK1e/4tEwRgWqDo6vShZoP7JyQxVtViz8N6dlQSdY1EPU3ynhNe8x
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mkdirty writes through /proc/self/mem into read-only PTEs and expects the
kernel to force the write.  That is only allowed when the writing task is
tracing the target task, which is not the case here, so on a kernel with
the default CONFIG_PROC_MEM_FORCE_PTRACE the setup write fails and the test
reports a failure instead of skipping:

    not ok 1 write() failed

Check the permission once in main() and skip the two ptrace write tests at
their entry when it is denied.  A kernel built with
CONFIG_PROC_MEM_ALWAYS_FORCE or booted with proc_mem.force_override=always
still runs them for real, so a genuine failure is still reported.

Commit a3907a3169d0 ("selftests/mm: specify requirement for
PROC_MEM_ALWAYS_FORCE=y") asks for CONFIG_PROC_MEM_ALWAYS_FORCE=y in
mm/config, which applies once that fragment is merged into the kernel
configuration; this skip additionally keeps an installed binary from
failing on a kernel that was not built that way.

The remaining subtests do not depend on the forced write and keep running.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 tools/testing/selftests/mm/mkdirty.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/tools/testing/selftests/mm/mkdirty.c b/tools/testing/selftests/mm/mkdirty.c
index 68dd447a5454..427436330d9e 100644
--- a/tools/testing/selftests/mm/mkdirty.c
+++ b/tools/testing/selftests/mm/mkdirty.c
@@ -29,6 +29,7 @@ static size_t pagesize;
 static size_t thpsize;
 static int mem_fd;
 static int pagemap_fd;
+static enum proc_mem_force_write foll_force;
 static sigjmp_buf env;
 
 static void signal_handler(int sig)
@@ -91,6 +92,11 @@ static void test_ptrace_write(void)
 
 	ksft_print_msg("[INFO] PTRACE write access\n");
 
+	if (foll_force == PROC_MEM_FORCE_WRITE_DENIED) {
+		ksft_test_result_skip("FOLL_FORCE write into a read-only mapping returned EIO\n");
+		return;
+	}
+
 	mem = mmap(NULL, pagesize, PROT_READ, MAP_PRIVATE|MAP_ANON, -1, 0);
 	if (mem == MAP_FAILED) {
 		ksft_test_result_fail("mmap() failed\n");
@@ -128,6 +134,11 @@ static void test_ptrace_write_thp(void)
 
 	ksft_print_msg("[INFO] PTRACE write access to THP\n");
 
+	if (foll_force == PROC_MEM_FORCE_WRITE_DENIED) {
+		ksft_test_result_skip("FOLL_FORCE write into a read-only mapping returned EIO\n");
+		return;
+	}
+
 	mem = mmap_thp_range(PROT_READ, &mmap_mem, &mmap_size);
 	if (mem == MAP_FAILED)
 		return;
@@ -350,6 +361,8 @@ int main(void)
 	if (pagemap_fd < 0)
 		ksft_exit_fail_msg("opening /proc/self/pagemap failed\n");
 
+	foll_force = proc_mem_force_write_probe(PROT_READ);
+
 	/*
 	 * On some ptrace(FOLL_FORCE) write access via /proc/self/mem in
 	 * read-only VMAs, the kernel may set the PTE/PMD dirty.
-- 
2.43.0


