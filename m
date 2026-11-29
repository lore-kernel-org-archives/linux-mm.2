Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BA309606A325
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 04:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gE44bp/E
Received: by kanga.kvack.org (Postfix)
	id E926D6B05B4; Sat, 28 Nov 2026 23:00:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E43076B05B5; Sat, 28 Nov 2026 23:00:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D33196B05B6; Sat, 28 Nov 2026 23:00:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A026D6B05B4
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:00:39 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 10F381607D8
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 04:00:39 +0000 (UTC)
X-FDA: 85486804998.08.6C97D66
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	by imf29.hostedemail.com (Postfix) with ESMTP id 46610120003
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 04:00:37 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="gE44bp/E";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.219.54 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795924837;
	b=zDb5U/Zrk0sva502uQeA9kfnozHcvNMcgCczrp26kjNv6nS2rZ5FWOlbFy1+kccnhT2gh2
	pm+qq6L8aln23XKvImt5w/lsce77jn2UQKF0Sqs3qSq6RgFLFwVz0rubu8DTZUHXcjtQrp
	xEErEtG37n+y+cLzGUsOjsf+H7Jp1zA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795924837;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=COl0RfvTzA2WS0+dirJxieZFNddtICe+XiYFcpDJ8x8=;
	b=kGkexzcCDq7XbRxZ8TTAZV0eYspXG8NaCZ3uDvQfhuvpRuUDyXVWMIjs1ESa+eskDCZabD
	63rnu9qpjnlZEh891mI4LA1GyLKkA4UrRUsStTxZ99E4v6Q1wmRR1KbDdWg45QE/OzX7Ef
	q36E5GIuCUZ5DXBN50GXpr/YnOxUHg8=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="gE44bp/E";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.219.54 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-9214032a2fdso79418016d6.0
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 20:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795924836; x=1796529636; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=COl0RfvTzA2WS0+dirJxieZFNddtICe+XiYFcpDJ8x8=;
        b=gE44bp/EWXjcia7F/BLZf63lTXcLo/021mTPPUAULzxSw0jxY3AwCFM5KBCqB9QpTc
         VhTekdTU1XZJfUwnU/daFA+xdzQO2eunHDdeFW3uTWKF7RoFBDx5A6TEWjZEYH0CLlNj
         8MdMYSGSVezCSQ5/BzdnOMFRbcfoY+MH+DwtSAM2QZXSiVlBRRRlFHA0eBUaQMQyzOlU
         Rtj5dka8w2mIX0Wa49TQOCmsSw0MW4j+4LJ/9c3raCSHBFaGvuuBmGj96hP4OOAuw6s+
         gxXGpTEZbAQE9Qx/v5Pm8KsfgMEYUi0HfdR6QsYfhDX1AvZZ9cp1YxlLcWSY5Yx0Otdt
         p7sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924836; x=1796529636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=COl0RfvTzA2WS0+dirJxieZFNddtICe+XiYFcpDJ8x8=;
        b=nxY5Q4Z2P1eUTwc6xyBFgyQiE/4hIukYY3GglhjtkFpGWPey0PTz/kiYZbykLUeM1t
         /twa5P5ITrH61Ioxs05PDmgAoBOU4rxbqPiWindn17VeK+A02Gx6CsP1IaJXJjmGaa2R
         kou1ZLMkCguF0wfCta3mReOfDVOnaXYxpCnwxX3USsWC2uVbrrKiAaawAQ5Y5NNqO7Uh
         QFtCLidEmx7PbrzdTSRQinpu/WAoryvrMbhG5TcNZ7B2fVEHwQN2OW2V4+qj+HB85TUI
         X51YPDY04Wz8MH5UnDae+d6WalkCL1bnL34Sr13jkfX1GjGgAuhAn4BvX5w66IoB4bHy
         WGIw==
X-Forwarded-Encrypted: i=1; AL+hErE0NpqjhvnejbUNkKZmXS386Mdg4IydRw+NtHR6UM1vjAwl1HLMyRTLHWtuXdbFiMN27fufzoUFjA==@kvack.org
X-Gm-Message-State: APuU4Z/FwjVSvFJlQP1h53YvYyGQOsTXCV8NVb/3PlTN1Ri7eTgUprih
	HVqjEkG/K1b8hgsbCthcgE7fiuuNoSzF2PeD6R9pEAfHovudZsGvKhyW
X-Gm-Gg: AZFdTZebZVvdeJ2U/HvI9mMRa01OSBBkSdXUfgRUvv2NddMI7mIPmwB/OkvnSmTfNdf
	3hWgcBdVDzQxrAxIiHQY5s6xCvLa/u4/1BSYA8dNc0umTQ+LlXE/30WaOl+4cH4VvSmDz0O6uXf
	NjgSF1elbiKujwW9RVrEQcCWHsWrvaRvvDUv6tYrM32a8VJTMjIN0EmYOJJeIKaZnJeWF1Gnwb4
	F3kIo6YgFR/PjwWuRYPOYQnFzGIQswcryJEEhv9z9WFmhvI5EFRqqZu2OZHqtYv4TeaiMcmm61F
	wj7dNM7K8cFaCuDsQOv3/oZ7SGIgQWWwHCy4YAflgIroAaM+1Gc+yJ1V2rSDEt5s//NYpo4C71t
	nVSV+m7bgoPA0oNDpcRW53el7+qt7a818mYvakhKV8m/3IM7gT8lZzJ5rG33OyEAQgkSvkMqPBc
	7BB38Pmwl63b3kPpm5tLFC2I4JKB5JmhL2bl6IA1EiBL3wPTW2lSqRK1ozing9ek/Z4lQgpMsFC
	wSPuA2cIS6UlWN1ZJS7CF5DfdXS1jZCtxneKIIjpTQWR0a8aX4cgjZytDDhUOcrQOn17w3CGAw9
	okrLII69CdZQuQEzhtfDn4tt7mpHAJGAIzrXjVrrecuOrPBrt8pk92cm3mLFQs04W3IocqkS1bQ
	HaRIFBPtoZ9joBqXpXMJIXuxjrQ==
X-Received: by 2002:a05:620a:6886:b0:947:7f5e:2b63 with SMTP id af79cd13be357-949ba99a9demr5135274785a.34.1795924835652;
        Sat, 28 Nov 2026 20:00:35 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb397b4bsm2219730285a.21.2026.11.28.20.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 20:00:35 -0800 (PST)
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
Subject: [PATCH 3/3] selftests/mm: skip the ksm PROT_NONE test without FOLL_FORCE
Date: Sun, 29 Nov 2026 07:00:25 +0300
Message-ID: <20261129040025.37113-4-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129040025.37113-1-ndokutovich@gmail.com>
References: <20261129040025.37113-1-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 46610120003
X-Stat-Signature: rphmqxskz36grpu5zzhoqqiia4dyi1g4
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795924837-543782
X-HE-Meta: U2FsdGVkX18LSz8yrq6pB4mOt5qnFql32+AVrGgAmam6K38QYCZ+aMTsLcd945V6UfwMyPQWzloNQK/8sCTAUT7vkD8EP7VR4rdIEAtAlDvrnqhi2e2CLxyjr/3Hj3YIXE75dHQCHRoZ1K+rSgKb5DsUCizXIne9j9f4rDIsjoPPso1u0+3b2KXSBMHhMjSxOcgtOhsU/iPy80FDAgnpC37CewLoyv3okw/O54vxBKWvWhIDS04KAOftY4N8SZK9Zb6b4Q1q3pxKg2gn61LIdVI5Odvthg993Sq+2AOF4ro/QtU/nRdK4Dt9ZLHHGPg+LeMkOiEqDS3AtCNOTsJKOKiGbmroe9TBuvm8cXdXbG4WpgeNFlBaCEiu21XWZNpI7UWLdoOTxT6hXlwwgREg9rR2vu1L9oMEM3csw9h0e+5q127Y+zitNFXzlI7kZ6jZwnUSOyM3LWlDZpkNtg+ywQw06CUJN6qnupO7I2u7OIdOb43cour5j4LHx6mckoG+QNCMCjaJTebX+VgAOdK9uCIZviQb1s2qIrqB+c2mpgd9coMXfOEOWeGqbVPRhaXeNI5fpcPVemfTA0eNJyVmTUXwchkAsoSXjucvW7hzuibCQa3YElcL11ARy4TCI+03Qq/Hchlnw7ERmWlrmQt0MN7rNJJ7CuAoboKKLUihhdXVOpywVM+jJ75cLFBkQnyGYHm9Q/RRQ4FYiT45eeKa5qOxwGWTJqM/H5VoWwpKzU2CX1BPUW9jF3cazRINB1hIJvS9flMTDqj8BkZjDYHksdYTz06hQDgGT7AeNktoOuUzq/3f3Q9y5TbTnkeKsuIxF8go4qglfQgUwquUTdx5bNjasR1eSvTcAVF/YZ0JDRma9jf7SlIooxGCTAuE3a/sS3saqQ+HESfd2b1jCD0ZPL3fg328WL1vRMh4Ph2bJCfYD3jD0lj0Y5z66xiMPYXTkIwkN4X0yBz77CiXDtK
 octOHXWE
 /PMerG0z7tDaNL6/Gf7YuYRy/HcIatWsZg14aOi+tNYTpK23kZPEaB1xo/yK8wCoNUVayZ5WW+q91h0n2mUjlvKwJXiyBXUlYVbwEfNSicvAuULKUAWFXPhcA9LNkN96gkp8VdrWRSnL5KvpMwdXvzFac91mXazWo9lD3KHwfWMu40TPdJppuaj7PNsSWpxWb1HqqCPQV5O4oyWjt3QYqFg+d01nq0SDH5ZJJdZwinbrotBhQSkAi1GmH1ju4mKg/+oebcoty4KIrSckVjbIGZfwjbqA7mxRMGtlvwYf+8XY5jvQClGgau1sknJ922+E0WyJzFvmup2br+SLGxu96wL2WJJ6l8kdz+khpmCuXXZhXqPy1LmlsP0JQagoocRUp3gAVlQxEAGslDDxVZp0axaXPcylCMQLMRG2nZlZJflrXxPmGAxk98OB95IjkWHu9XbOEoR1gmaGZ8nsQQ6X6Meowo7VR7EXyjZG0ylijLG5QQKKya36X4fvQLcDt/8w0oAFIGBSSGoYD0OexJOF6joCyCtDX7Gl94h+UhDi2GJMxeTcjy9CsnO5bA530rnM6nYrU+XXQXlc+boKsy1cVQLn2UGKxpzTyxGECYMliEwsaATWb6wyWUJSdgNQLw0okXhzoxVsXZUa95UEbETvpGx4dh9rOEZ8NIWjv/VNgLq5zb0hcZJBrp5wac3a1jlH2t/ySKibtoeHl4rwcWUWZp3gYDN8ARckVe140
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

test_prot_none() stores a unique value in every page of a PROT_NONE mapping
through /proc/self/mem, which is a forced write.  With the default
CONFIG_PROC_MEM_FORCE_PTRACE the kernel denies it, so the test reports

    not ok 5 ptrace write failed

instead of skipping.  Probe the permission for a PROT_NONE mapping at the
start of the test and skip when it is denied.

Commit a3907a3169d0 ("selftests/mm: specify requirement for
PROC_MEM_ALWAYS_FORCE=y") asks for CONFIG_PROC_MEM_ALWAYS_FORCE=y in
mm/config, which applies once that fragment is merged into the kernel
configuration; this skip additionally keeps an installed binary from
failing on a kernel that was not built that way.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 tools/testing/selftests/mm/ksm_functional_tests.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/tools/testing/selftests/mm/ksm_functional_tests.c b/tools/testing/selftests/mm/ksm_functional_tests.c
index 31c06c72203f..5d9dd533a575 100644
--- a/tools/testing/selftests/mm/ksm_functional_tests.c
+++ b/tools/testing/selftests/mm/ksm_functional_tests.c
@@ -629,6 +629,11 @@ static void test_prot_none(void)
 
 	ksft_print_msg("[RUN] %s\n", __func__);
 
+	if (proc_mem_force_write_probe(PROT_NONE) == PROC_MEM_FORCE_WRITE_DENIED) {
+		ksft_test_result_skip("FOLL_FORCE write into a PROT_NONE mapping returned EIO\n");
+		return;
+	}
+
 	map = mmap_and_merge_range(0x11, size, PROT_NONE, KSM_MERGE_MADVISE);
 	if (map == MAP_FAILED)
 		goto unmap;
-- 
2.43.0


