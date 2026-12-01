Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C3F4A606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZFjs6Pt+
Received: by kanga.kvack.org (Postfix)
	id 8A1A96B05D5; Tue,  1 Dec 2026 11:26:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7DE0A6B0621; Tue,  1 Dec 2026 11:26:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6CC566B0622; Tue,  1 Dec 2026 11:26:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 37B5E6B05D5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:26:18 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id B71F21C49F7
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:26:12 +0000 (UTC)
X-FDA: 85495941384.14.EDACFF4
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	by imf07.hostedemail.com (Postfix) with ESMTP id DD13B40011
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:26:10 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ZFjs6Pt+;
	spf=pass (imf07.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.222.177 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796142371;
	b=oTEs+wxBmK/B+LD2RoxFF9KW/7Cpm25rPh/0onYuDrXCari1cXESb4YplXsSZonxj4G1q3
	QTQMMvVeVQVZhabILf6VagZPn3PDA7p5Yv8n4OTSxgXXmkPVVrk+sNNqBMwiANSLyB73uI
	MutjE9e+3SJMobN1kKa8WNKJsmaLlJk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796142371;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cmToFX8oaRK6ND1aRVMrV17eDBB/EFOvcc0WVIzYibU=;
	b=64iKrj23KE/ndj529t9WpnOGCLfh7BwZ7FXhXMvBQMTKiBxXOoY5tSjO2Exge8nPAzCoE5
	4z/exBP/v5o2YGAP9JCFimH5E87+Oq1TIaUJl3mElTIe87O2lh3L40Cl1dkXDQLxn1jq1i
	eYinjPRbxXJE/VIjXpqPQdl9I7TSZzQ=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ZFjs6Pt+;
	spf=pass (imf07.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.222.177 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-9496317b730so1343545885a.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 08:26:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796142370; x=1796747170; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cmToFX8oaRK6ND1aRVMrV17eDBB/EFOvcc0WVIzYibU=;
        b=ZFjs6Pt+tfo7ZeSFr2A5e8QBCnds50F6xJVpj/n7eMREFgfL4YVHNEy6yXEfwqrlq4
         8oKL4Ts19mb9y3CQK5XUTOSGQLEJUqbdcfSPJRDtKU/Dr/4EsY6Ie7Bfw7IG1Wjpi37L
         s6RweDThPuU4rHavNV4hGb21Fbay83XizUOKvZiMSqp/rcRU+Cklc5pAHsDi56Xw8DKc
         5LiDESqWRs3LyGbvN6OHXlcqrLwh/kRhwwEGpSA6LRwETwqCeMGGrTWnM2hD6GWWHwxC
         Wjd3xjnO28E47SXW4kZIzbPDC3SGH2nxZbfOU7ty1w8jKy6N3RswXeNR5k0B/jU7/XEF
         vTaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142370; x=1796747170;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cmToFX8oaRK6ND1aRVMrV17eDBB/EFOvcc0WVIzYibU=;
        b=lOroYt0DRZOrQ6ac8t7w+pGNhK3P/sxW2MCAP/nV1EYcI8ge1VsXfhRSUL9isoAYxF
         +gjb9IzanSDgeGKKsPuJIvGSNNghXL6EQSMed/2Id2BsZBP8PtAPZYMShLgNbZAHaOZl
         lYsNRpsp44psXcpb/I4+qqApHLH4zFlAnHRdvbXSIx72y/6XktHSqbVQeiPXOMVlM/qA
         bqCPYxDkn3FYfegfpWWUOFeR02xmHL3H1rvugcg08TsrE/gS5HSH+7objUYT21jxIO+h
         XzEg2ffuB+6jcgo6WX6QG6oQoA4uc9i0ylmrFhDQbFVhQG6kvEXshaqrcME2oZu7LtsL
         EmIg==
X-Forwarded-Encrypted: i=1; AL+hErFRBMJod8foThcfw9Wk8Y2egUvw2DqM4PTwVL8eiyD2cjqQ5beFtmcOeCFvOD6orpsc6HfSHbsFWw==@kvack.org
X-Gm-Message-State: APuU4Z/1+AB7DliMd9aF+epB3UVjQE4LnleVDoM1/XaygrQKvJksmfpe
	KcxUqpz6P3Pe4hXtaKNXxLjkp9tjRpFqTQIsy9DlJh5RgDIWP0+IuO7x
X-Gm-Gg: AZFdTZdfG0Xl3oWLTLT8mhzR3UWkKm+lI5VU6ghJLAf0lz2ux045KFzxS5vKr7euK1r
	7m4aq6Bze4mN0llS7PqyIfMXEyjeq/obE3+4x7MKux7aCDDmY6cFet5z3+0VBXrm1RmDttwLsfy
	O/MRbAY9LSXtuFsC+GQtKS5utoubI1l8yODhuuhLGxyQo2v8QTbYMgKSK7ZGy0FxeULSNNvXRNc
	ihR2WFK2BB4QexZTzvi07ken4SCmdfC9r7sNw/hg5SL5TOxtzt3WJqrhekUk1Hw3FgotDKBLrCL
	5bLadRJyBJer+t62o+Ccq90Vyv/loi0DVRFpdP02317fPhSYXscGP1Yyzm+lpQCGDA3P8xf4/+O
	5XaV6qw1qaMpe0nJ+bOeX8ztuMf3jm3UebhCzeF0PllyzzfjftHsEmlYqpJ5JU2i/LsWJb8GV0a
	L0zpyz5fbbp27mhA4/uswVNp1L5YOILDgZghSrv8aM4R3HP0Fr2JqlHLVxf9TPpmPsMrUzpOYbz
	RigcNolL2Ub47WOiWr8OIbuFoDxiFohIcScttp/qGyCH0620Zw12P3NfFgJ8UG3WkdZM3opj7X2
	QJvv+7y81mThlQjAU0ZWAtpVxk/94e363A/QDB4lNfXopqpXOJPK9foA1cmfwkUgCcGcFm/H65D
	Z1BpjyQ==
X-Received: by 2002:a05:620a:2b45:b0:949:a7d0:9fbd with SMTP id af79cd13be357-949ba9e2668mr6891012385a.41.1796142369965;
        Tue, 01 Dec 2026 08:26:09 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3a646fsm2886665785a.22.2026.12.01.08.26.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:26:09 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Xu Xin <xu.xin@linux.dev>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v4 2/3] selftests/mm: skip the mkdirty ptrace write tests without FOLL_FORCE
Date: Tue,  1 Dec 2026 19:25:59 +0300
Message-ID: <20261201162600.42818-3-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201162600.42818-1-ndokutovich@gmail.com>
References: <20261201162600.42818-1-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: DD13B40011
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: xf7m6yqej5qpie7onmx67fhb87fd5htr
X-HE-Tag: 1796142370-447293
X-HE-Meta: U2FsdGVkX18LDHt7/5/HiD8EEkayFKRRzLrrTAhZjJD+iFDqy0LuaQ/YTiqlGYnrvBgXOT8hdDzAt8jKDTE1mbiV4IGUfkDwtZTWAmmadfilFuORK0AhN92pNdZp9IABt3ZOCfRnRhs2J4rooDKDmZIFKE+RwBew5knHrgbCXz7KmKOLZ7zZ71TMz80nEOdju3flWXNud+CGNcJxwDyehBRp6OCQ9jP7sHh0wkOXKvkVVnC4nhaYz5p3v5jBpfTn/FJTV1zZMaALDtVYfoUtD05imYUY9vTJqr7iGXj5TuH5X6FaPyV1jxPiYwwmDE8/wQp3g8wd6AnF6yjMUqv39tu/7cWmGWvK5O6EhakLqHyg+MYcxOhq8LzO9yQKtD7dlqyq53qs0I4Qiri9zdPfW2pZ4XuJm5SdJUj3sroAAWsl34s7sYedqrQNjDPH8INTAFW5j+UaLbhL/zR2UbtsnZjx09bobHKx02OqWZ5I84r9Tv06E6y+xYRLM8WymWB60kV0+XHIABGVdqnhZiImmZZPMCssHJAJ/O93tOgW9p5ou4Wst0Zcr06bndVr5SSoEzEaiLQOSvjUviaSdmpcyizRSgsASznur8V2DdJfpriF43Sd/Uw40M7/1qCeA/RWrXlkFeHY5klyHZYXV9rSgRzyait03jErf8aC4bptGssH6uocotCYelOt1ioRLqy6hNlHLCfa6j1Q2prB/la2HzEh2k5BJ9uEBg1+I0ih9wBAWBGmmZBCjQYU0qiyj886Y8XYY9eieGo49jb762s13wU7PiFBNp62GLYTqDwgOXoLeULwg/JSN8lwBn3x0WN7loCVp4KWFxuFj5lOrfVgcGn/OIlIxeC3q2rlGCRsz9e+hSFaUSnW+BvZKtl05g4NwQ7AQYQYZR0zvEksO7Mupa7fn+kTgu9VeuG57Y5u+j15Nql9fjSVYOviQTcqCKbRhBLb0CXy5w1NtwIClT5
 mrEfpuQ7
 dMDLr0Cvv84ta8ju0QGM/rO0TW3hYVL9PFOswyjvljIq7zBeYXRaWQO0uIGDxMi7FrcsNerjawjIJrq8Y57cOs8yoSks5X3tRJXSJq5pJHS/p8FeOsHfAJYlfNf9i8Iw3vq769XJoqo8LwBce5dGljcjIsXOjxrjefgEcDeudf55rmi6VvWEuEPy4RSEF+cFDHxv1QaO/nTsJEpd68V1VX5zGdl1KEfzJbOq1RyG4C98iegIyhestXoyNt0vUKbtO7bH3DBMVbzSYCg7cVarGci1msAjDH5mIPVI48kqyRlFlXmQMBuh8fNmSd/r/AzYtGzfAyv0sufiOgUgtTUHW3WB7TzRzMfhklMlnTnsPeAONkzkLbmveMguwkD0aXVGms7AlJ/EKRugV8WoP+JkujKUs6HDNkdzjE/OK400+grM5kmNN/tJLrZz4YrVtDC1xge8P4PtepHxd1jt+nkglxjQux3z+yV6JEwcC2Kuak3cr9dmMkodWwPS/1wVotteTHrwA4aPOvb36EJX+HKoeRiqYzXWDlHmN6auNssyPnFR7aG1CR+AigIJWv1bdQFHck5112l0i5lT3H+EzYurtqgOauUBG3z50O9NaE4P6xNWpp5psHVxMljDJJXEySKXtPgopesG+8YbmIJMgSEagF8hXKQSQ7TLLlmpJ8s9U1gzwbNXVuovB/DiUCTkMtrhgeSpd0IZHxLvssFik1dC095lvkkqWPT/eNy3x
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
index 68dd447a5454..1b79657d89da 100644
--- a/tools/testing/selftests/mm/mkdirty.c
+++ b/tools/testing/selftests/mm/mkdirty.c
@@ -91,6 +91,11 @@ static void test_ptrace_write(void)
 
 	ksft_print_msg("[INFO] PTRACE write access\n");
 
+	if (!proc_mem_force_write_allowed()) {
+		ksft_test_result_skip("FOLL_FORCE write got EIO (CONFIG_PROC_MEM_ALWAYS_FORCE)\n");
+		return;
+	}
+
 	mem = mmap(NULL, pagesize, PROT_READ, MAP_PRIVATE|MAP_ANON, -1, 0);
 	if (mem == MAP_FAILED) {
 		ksft_test_result_fail("mmap() failed\n");
@@ -128,6 +133,11 @@ static void test_ptrace_write_thp(void)
 
 	ksft_print_msg("[INFO] PTRACE write access to THP\n");
 
+	if (!proc_mem_force_write_allowed()) {
+		ksft_test_result_skip("FOLL_FORCE write got EIO (CONFIG_PROC_MEM_ALWAYS_FORCE)\n");
+		return;
+	}
+
 	mem = mmap_thp_range(PROT_READ, &mmap_mem, &mmap_size);
 	if (mem == MAP_FAILED)
 		return;
-- 
2.43.0


