Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 46B39606A335
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B5roxKAJ
Received: by kanga.kvack.org (Postfix)
	id 63C026B05D2; Mon, 30 Nov 2026 12:40:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 61AE56B05D7; Mon, 30 Nov 2026 12:40:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 528AF6B05D7; Mon, 30 Nov 2026 12:40:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2EB0E6B05CB
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:40:03 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id BF13E1A0A77
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:40:02 +0000 (UTC)
X-FDA: 85492498644.15.F4515D5
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	by imf29.hostedemail.com (Postfix) with ESMTP id E6E79120003
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:40:00 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=B5roxKAJ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.171 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796060401;
	b=IU36xsv360yPgkccjG9qUwGKVzfDONuO6KcPQ8EMjA3zXuwwAw2mpCIip4gk8FpgHLSYka
	Ow0CGeS/Q1ngAiKZRUW3fBCiGHR4qTnZC3aMIfsp2EfHQbzcyvXIxnLOsXeIsWQCwyga6e
	NV2gFRJ58ZPhxTy/lJwZ//YpC9VI/ng=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796060401;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=s0uxmBONXaQ6HzdTtsm0QEWz+ZSOyaWTRDbVi9l5cqM=;
	b=RCQ+9LDc33g1jQ6D0n+Tnz0KXf37PXAEJlRrLXWQpNUwXHP3j3bXFjHh9ar57eoEY2l9jD
	Q5nxz8huSdddsImKsiRs1rdH1eFVTVGi2ozmsaBJa5jmZQ1W2ajS4iFqH5rdBMJWuxL75w
	YjCKNpaOnS9t9tST5/E4CY63Y5EEOeQ=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=B5roxKAJ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.171 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55bd96affd2so138403731cf.1
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 09:40:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060400; x=1796665200; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s0uxmBONXaQ6HzdTtsm0QEWz+ZSOyaWTRDbVi9l5cqM=;
        b=B5roxKAJuOMdKfN2pUpuUcl9yRGp6tJRVhAS2efbZXVfHvHiidyoa9gLOk+6oEyMbz
         UBR8vM+YKWBabxLHTWJ6z70CrRadzV+dHxJHsYX7AzaA4e5KKtQfHTCWY5zN+40Y2NBa
         oenFO/thRe5bytufMx4DjKPaZrq9S3Pgochq4Ky2+IDF2XESa31yTRGitL72Wc/4un8+
         gUYfEmBBYuY4k9d7OT92942l69WTtCr+bylzD4aEHIIwxaLVpbZ5dhyPkK+lWCVijiT3
         PhGxOPUqK8wDeXX7q3mds5dvEfGTtKf/OMpC2pFGHGKDa6HDdVXM+VkrOqmgrYDDom8p
         J9ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060400; x=1796665200;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s0uxmBONXaQ6HzdTtsm0QEWz+ZSOyaWTRDbVi9l5cqM=;
        b=xNPUNvhDx3SV1B8AWOEwAmM2ZxroEm23ZIKTCPIs2Iz/Ijot7o/W0Si9OhjL4iNfOc
         IbFijHgLbYBvgPcTM0oR7TmZyUH4YZhnxKkbSLs2hB4QdBn4kgCys7TumlBafU/magGa
         uWUICzf/WB6R4/mnI1xTd4pS+WteIUwLAhqWh/BDlnpu4pjPtUwEdyszusbfS1WJY28n
         fK4SO075epTCIuetdC1bEH5JptSlp6L062awrZWev9DR26+N0Jt+lpyj/0AL7WsZdpcU
         iEz/1gYNCNpdDh3TSPAcONZ8ml3f68firHoaX6eyMyrJrFnL72PmJuV/1IZ6jREJYi9n
         VD8A==
X-Forwarded-Encrypted: i=1; AL+hErG5Kkc0zBFTYv5hpZPAue1H7maNwusevIzNL7qjgWSxBJhkX8Czppw63RBwxjlzPy08mCy6f+M19A==@kvack.org
X-Gm-Message-State: APuU4Z8gqaT5FWiXJykjvC5Q+vz4ivI/z1xxDHSQgEgYEEW/euguCywI
	I6XBqjTBFIjnQAmI1whKScrJu+rydkg+3MmpRIxDf1VMAnISoxDNVCH7
X-Gm-Gg: AZFdTZc/I2wne5hwjxFso6A8h3thRAm/f7R2YhB4fOBLsRo2EvT7dub2YQxWeEKtrKD
	kGKnv0c9dPiQe2EwOTVmb9P8Dy3/6NoznQfW9ElqtgZT7w/FZCLt69cq/gJpANcnOvydyIgAB3e
	DzcULPeJTTfdz6066MAUQBdPOkV/uBd9xJwGaIsbpMywocaEvLItiuPCe49LfuktgvWf3Ab7XU2
	yPnJkYGCrfSJuhGoA/HX7Jq494b61hLVfXVzQf75XliVkJiMC1YEfXN2zZyQ67E1DE+kna1Xsgx
	I4SEy1G215fF1TDN0gvTiVxXjbriJiq/p44Ld8QLlD+ujkSAMSUFEAkbS45Cqia0xRxJ2yJEcko
	U8x1/jQBfy1d4shWpbEIvcBq7lsF8cFON4tJzlueBS7Fe8dO0uSV28uvnT9/lI3fTbad6imZW3A
	eVOYpzXCq+dM2ygYJmXgU3mQcRhLIsQssu79ejBE4GvYygrSXLX6ERSh2Yse8E0pOBPfhPyC904
	kA9mj/zDOoxqef71vAN0Dzs3DbiOE3FHl9IZB0T0xsnL4OSutUl+ndrRnRGfH1pfPTrVTZtBNr2
	8bL7zsEuZvZ22iJ/m2DHRFXeSgNYdFsN6G5e7pXPwQ9PMDr9GBuTGlHvE/Et2Ek0bAP4V4SrqDH
	DOO1a
X-Received: by 2002:ac8:5d0e:0:b0:535:1d5b:a7fa with SMTP id d75a77b69052e-55d769fe4ddmr638921391cf.14.1796060400001;
        Mon, 30 Nov 2026 09:40:00 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7888fb27sm283476251cf.25.2026.11.30.09.39.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:39:59 -0800 (PST)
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
Subject: [PATCH v3 2/3] selftests/mm: skip the mkdirty ptrace write tests without FOLL_FORCE
Date: Mon, 30 Nov 2026 20:39:49 +0300
Message-ID: <20261130173950.41003-3-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130173950.41003-1-ndokutovich@gmail.com>
References: <20261130173950.41003-1-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 8xtdd6yyg6g9yfq1jc7rnt4fj89e4ikp
X-Rspamd-Queue-Id: E6E79120003
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796060400-959181
X-HE-Meta: U2FsdGVkX1+2zUb524HlIESH5bpAnlDCUKHEyunaNf+8upu5r5Z2pX7gyFe+3x/2mwYuMbaOONzp/z3aBktKdhHqgj99xxhPT2SWXeFVgpaHjObdniDwLwFp7IsHuDq1wyIOMCj//b6WbG0+iF3KhRkhIYY2zECw3EBy5hfILaUcM0mck/m21h7bfDVHf010KX5SdB6GTC0n7FsY386n+QZ1zT9L6Pfo5a6LMFEqKvCBZ1iFoTQtEe7Pfdip4RajcttnVqieobSFUumB8+DMgzlVuJM0mK1NKatz3EDZvQRKE603asJlc189QxVy/GZwKLU71rxHCFP6kFcgrGzh4Gw0GlGBc40izvc16naQsY2B3doXALx/aKRuo1nLacbxiLWWQJtk5YD1VQyH3412vxRQ2ltUeoc5CJDKFYXL1OdjczeSvS9EGe6i8Ov014aybh6yuyLBpwGK8JczostX3XNwlSj8EGXMCXJTSlhEHNNTNUZXywIqRg4oNFDDUXgndptZy3aIaRjDlnNmzqGRwWIzpP7F5t0SijWiWifZu7Vz3i0pqhQVyIor9mJOlk3lkz9N9ctOfxmmOfN6YEoMuYdv/glYtQalLqji2YcZgNMBuqOZ5E3Q7KcNCwGAQ1+mIJjgwi9hA5HO+rEZB/UhvrUVWfkgZ7PAC91X/5gj1VBOLQ1I84Tky8+v2HoAcIUde888CxRRfnJyYh/btp/k9uzP4569ogU5mKSMIyGr9oW4d/iQRVKp2fuPkRxvKiB3a9JDn9j07khfCaFXwl8daxxY/3DC59AHq9N7GBBTGwLLU8MutlMhQkd4alX5cOZwxAEcB7/4RzkwasZGVr7trW8FbD55xyFnlgqAuLHa8bOs1TSOAtDPFarCvr00QgTz31w2Ex8jP1cUJ4c6htZB3uX/FDcN5lA18MuENQ/MC3Q2FjgY8+X+4U+wbQw/LDHlZfrnJOFC9iJS8ZYNM/+
 nD2r58P5
 G+vUEfRy+x3YD/dJFNOxvJbX6QQrBBUWezfeiZpJ7GtQ15ij/Sc3+zMC0GAMlqm28q7sCVjDP7mb7t36RwJY1GdZKxm4rrvZCplHxP4ee8D77ufcZJQWtk82c28On0GhPnWlrZvpulojNU1FpGNx4TEDVsWhPs/1qjQG6V+sf+7DUgMKfJRlLI1SE+fuqgJZESSiAiNG1ln5TlthIRHr4rjj+IqNNF4g1/t9PBONX4cK4A0+jORPMrzoepjbarWspnh0tO5NYbTOC2VJy+8PwvY0lPPH4yZ+hafM53GSRGVrOa7RaCx7qMDO5QcMahcsjkGOmoXZs02qgMJWMiPnzlDQ3tURYi4XwlJaohmZeXUiRxn2Tjo3rNtvTmgipG2WbUQyJd+hVKgTzBAhgFiI/TJWpxFpv9L/e9JkB1sbn/6EoOsqYhz7cnVmY2/+YPd8Jjnjq1Y01xBa4da3g6EmLKI7lxjwpNf5+Dr4FmXQkdXUhAxRT//OmR7GIP7XT+c9oSWCMR6msBM0zW9HnP4t2mp1NTWL8R3Ur2M6zaxLAr0eJOKDSXplsNvLDPc6kIGmWA7xmaaCvqQWrfvyhkfU5Fs+8gvZLg0RbcZwCD54/OgFIejau6OZFAEMWfwwVDBm2eaJYHavrXQk9PU2kzNS0i7X5/29PgjZQ4jwVR+D57sS/CkC/aEdf5tz22Ax/h3XQOmriP/HY1sE/bPN9wBSrAE6NqhHc3wO9zM7f
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mkdirty writes through /proc/self/mem into read-only PTEs and expects the
kernel to force the write.  Under the default CONFIG_PROC_MEM_FORCE_PTRACE
policy that is only allowed when the writing task is tracing the target
task, which is not the case here, so the setup write fails and the test
reports a failure instead of skipping:

    not ok 1 write() failed

Check the permission at the entry of the two ptrace write tests and skip
them when it is denied.  A kernel built with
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
 tools/testing/selftests/mm/mkdirty.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/tools/testing/selftests/mm/mkdirty.c b/tools/testing/selftests/mm/mkdirty.c
index 68dd447a5454..333d450d4ff3 100644
--- a/tools/testing/selftests/mm/mkdirty.c
+++ b/tools/testing/selftests/mm/mkdirty.c
@@ -91,6 +91,11 @@ static void test_ptrace_write(void)
 
 	ksft_print_msg("[INFO] PTRACE write access\n");
 
+	if (!proc_mem_force_write_allowed()) {
+		ksft_test_result_skip("FOLL_FORCE write probe returned EIO\n");
+		return;
+	}
+
 	mem = mmap(NULL, pagesize, PROT_READ, MAP_PRIVATE|MAP_ANON, -1, 0);
 	if (mem == MAP_FAILED) {
 		ksft_test_result_fail("mmap() failed\n");
@@ -128,6 +133,11 @@ static void test_ptrace_write_thp(void)
 
 	ksft_print_msg("[INFO] PTRACE write access to THP\n");
 
+	if (!proc_mem_force_write_allowed()) {
+		ksft_test_result_skip("FOLL_FORCE write probe returned EIO\n");
+		return;
+	}
+
 	mem = mmap_thp_range(PROT_READ, &mmap_mem, &mmap_size);
 	if (mem == MAP_FAILED)
 		return;
-- 
2.43.0


