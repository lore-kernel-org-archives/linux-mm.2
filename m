Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A4FB7606A331
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 04:00:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=drwhQL2Q
Received: by kanga.kvack.org (Postfix)
	id CE4956B05B5; Sat, 28 Nov 2026 23:00:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C6E186B05B6; Sat, 28 Nov 2026 23:00:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B5DBE6B05B7; Sat, 28 Nov 2026 23:00:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 0FA8D6B05B5
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:00:41 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 0270C1207DA
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 04:00:35 +0000 (UTC)
X-FDA: 85486804872.05.1A704A9
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	by imf08.hostedemail.com (Postfix) with ESMTP id 2AA68160011
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 04:00:34 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=drwhQL2Q;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.170 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795924834;
	b=E2Fh0GprQ2ufBnrfDdActIdNnxft2IXzAw2ctNRUXmhqX7voF2kulHv+GtKxUBeOKLv4Hc
	Q40d/8uHWlYPeA4Fs2vtmMlEfrrb2Y6fu1//z/bdTauK+zwuLixwPX5ZpdCY1OEQXFmmW2
	xj9Jmm9IdWGsPqgyvkpZLP+OwsOLplg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795924834;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BMfICwFrn18rZRjtJ+tOjxbMNKDf2YtLQPFB+LFbbHc=;
	b=yWIKqOvHgVajei0DV3XafV79ms5Sp0W3AIlIObQH3EOqcdGzdtwC0RNPCxjQ2OUqb+5lqG
	/BrKjvrfNISZqn9N6J4KkKVNTk1OjscQ3pRMSkAlvYuXJzgZ6Io+wk1FFVaISNGn54oINb
	76xP+QVIcBbQXUzHZljZVOSCC6phvUo=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=drwhQL2Q;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.170 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55bd96affd2so123244621cf.1
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 20:00:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795924833; x=1796529633; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BMfICwFrn18rZRjtJ+tOjxbMNKDf2YtLQPFB+LFbbHc=;
        b=drwhQL2QydqEJc98aMFXj3DYOidQV+bZOewcBqCgyfC0qhjgrP7wCMBfWD3BxVRlK/
         T3Bd4c+5snVq2OSwBQAep20jbBRqyDAqAg4ERcujpw8dnO8AyqJ/GhPydLy26hwZyJfm
         m1eVl6xTJ0J0LTpNBBirS0drGCivx/3rJ3uEMIartHXzULPPf8znj7PMoqGShkD52/uU
         ev361jdcdZoO28tMm+zGvuVuo4ibx6HNnM0b/4cyUifhi+UtwKeIbbV75NNFO2ZXm6xA
         Brq/37CaFV6Erfbmu8awP592mt3T6ZQCmJ10K45zsy+I+dGAkKMG2HFAhgOuvjt7Q9jG
         m3MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924833; x=1796529633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BMfICwFrn18rZRjtJ+tOjxbMNKDf2YtLQPFB+LFbbHc=;
        b=T65796Vds5J2atlWjhI4nDNtCXGu67Aw9MU/NeRMrVoe/BHIu7aCBH9s+jVce3uG92
         GvYq3ljtA7dPmDtivnKetm3vr125F4wt/lkd2G7qYRMXsS1GULkGe8mliyt3/8/Ot66F
         rytutak+D8iUimFYc8LZ/glTs4iBjduh96Ihe57DwdrmlPA6TPQkIcxWP0fYvSLxx/TF
         4J9pWzdAZMuKDSKEGq7UgagTzPLTjo20eMYJZWTwuZoBqSqlBRM6zU2BJClyBR2e01B+
         pyn4ERut0mKkIqHRqUH6Ki0fIn5+OiioOTNH7e4lUsOydu170bjsI9CXjKc/Ur/HcdUv
         qMPw==
X-Forwarded-Encrypted: i=1; AL+hErFwSh6EZyrVE9HY9GYUJStBgn6ElEQGSFM8SvdhkzpCm7E0teui2TWYzaNJwd8hKaCcC1nbtR1n9Q==@kvack.org
X-Gm-Message-State: APuU4Z8G6AsDgiZoTy0kl1t3nKCf0WbVRp4GvN3XqBPqL3ncyHQyqpOB
	8QyS3ojrZ8NuM6QzpaDK9BK4qBJ/lSkMinHiairSMBUccrLkOM+EXr07
X-Gm-Gg: AZFdTZd1pzMDdTFAAtN+oPgbWXHt46DuQz5Szdxuf3qR7p+VmaiJ0bcNdZJ90ohqSuC
	lzfFGLtPI+W/ruK9bT9aTeiROJ5OquN2oKD3KJCuQeoNL51IHXVqXYcptcAQJuUP/iUr7OXL5Eo
	ZfD4tKhkY5d/qBiBCe1sn7GcZ0+jZCjW5scZUeuYdEnk9XAFyRDGhdnLG8Us/24vTQIScih7TPL
	KQDckvK7y0/YBwdOkO5OpzcZ7bYW6yRzMbywJ5aYPBDoFRn65KvfV9ToXYrucTNP8saOtGR6y47
	Ogib1TKJEG1bmYONEw0HJ9poJK+56Fjy1D8qQivVT4J0SXr4TXvCMMiq8AV82+XyEuyIrZ4K4Qb
	ou9vgwKCcxEOv1P6vYMXiBp0FB6BB+/ernanGJv3b1zV39MCU58VfA3BwnJLFz1Qwn8HgTqsYcD
	MUvMSSBW8yocjbzMt7kYg4Ngiua9Xp8n7N4Jy0kKaPmIu9ItH8sE8E4RUNdmkUNr4H0B9briZmF
	UbzahkWMK8g1Y/HJqiMynKpHKrW4brFf3iqU2zXQfLhav2qA4EnGE2kIBafoYR0NkDMAHCt/X/a
	xziTdywLuk8D4FRtmkq0hMOHIM7EvT4MO2/hc5AG04LOkBxZsfwLcjB+Bsm4xF7QXEpaWEA5af8
	s0zzc
X-Received: by 2002:a05:622a:8888:b0:536:54b3:157 with SMTP id d75a77b69052e-55d6fd0763bmr556556921cf.26.1795924833227;
        Sat, 28 Nov 2026 20:00:33 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55dbb8546ecsm104356991cf.4.2026.11.28.20.00.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 20:00:32 -0800 (PST)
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
Date: Sun, 29 Nov 2026 07:00:24 +0300
Message-ID: <20261129040025.37113-3-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129040025.37113-1-ndokutovich@gmail.com>
References: <20261129040025.37113-1-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 2AA68160011
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: fsui1uwt8dhhp65i5ej4bw7sx8crgfk1
X-HE-Tag: 1795924834-729749
X-HE-Meta: U2FsdGVkX1/IlZa8+MBNZegoShYGZJuw4yL+kYNXZwqrqdG40rP6Duqp2Vjqx6FSDCT/vO3C+QcJ/+yANLq7Zrf0RQr3B6J+uM3/X8a5hhKmVUc0Jg4e9MVgD7/KifjllY3rcOa7/BMyFGcbe2/QBGO6yGU7elRVN2AOrykI2VhURjK3bnF8z0Wtr+hM6h9oxqlMFWetpz21qy8gWFBydi2cA2UzHEY6kURP/Q28F0QRi4aDC6NuJ/e4rKM8hFu8wGe0i2I8JkAV+03MIE5xEZLsvTN4t0UXPMwkKEP2xI/xkZbYZZR7wOOwoPCuFC9857p0LQ7WoyWkLesSVtN+3qpVvFcGAlvNJcvHpxJYzrTs5p3E8g94l9G91JQtnOtm9H3G3BAZ4gRRI2sQi3Z9j5IgAYh2CpsajwDA4GoF0JhmR0X6PhQeJ7r8+lhKo6LxF04Ti8PqVNGtZFWGeJDrXu+oK1k0wxYkRnLr2qk7j+bKJAcER3YGh2Z09zgaYOYHnatUD6yjOybIAUnL6SzzGWCQKO8k1LU/n5yV9Ompy00eFaRPIV7nYR1I/bpN2M9G5715kPKF4tJmoSg2/A2z+swMUCwvVGVbKMxH2x81LCqWk7rMinwEZ3whFdxKbVcmTDXBBYuWry9esS0I2QZY7tI4gLvdEm17a9pm44n2nAkay7cr1vGb6oom33O2w5eH4lHgpNTcSWQ3s2P/B+OvCbEyLdMwLpyK+z0ua4ORvRPpneMca8oVrL6mwjCTPnysi+R4OiJs4xFW1iz7Jh6oog+y9/zE49phg4NLyQ1fi9bv2Ma1CF31YvpFZoHHOHGke5g62zFOPpPiGDIPDfFff5W8j8vxmWCfeZGP7wN16MJytT9uVD9Jm7i1vfkEK9op2Wjv2w+E2vZZFB6BEZ4iFH89qkhyTL5TmCFtbsL4XAUwZGDhF3FgpOOTszTTFpdcgs5JBtVLsVmWSCCA5Fc
 PIJTQasZ
 ntIdXRYa95zqHp/bPh5bFeJVhH7mEjBwzUDoo0YU0pv8Iof+0g45h7Al9IGEwKrTQu4Hu/s2jnp+VnsrU4jFlM7MeKdrIfQfEXNyMylMjBpZ3vyjIDdds0d+kVKMHbHVMUHucmRbhdWa1cudyzVKO+bc4erZO5gVwjxswk1LXGmeLL7Qi1zXYHDpMCwYwb8vyigwHCKcen6DCBLWg39KcB46RuFVq4qhDAUpogmuMfPiFGAqodIdWsMbkDCdjkbUSa6MkaDKFlPeWIQYl9tOS2ZGzkcYg9kOaghfbAMKrqZLEb84j4Uz/m4vrocWSpef26jT/jTRS3GFJBZSqeITBO1x7cJ3y63braNkTq74whrgyh9tuG/xCjmnZ9K4n44bXKz7GBwdM7FpUhGLn1fpG5mI/oRaFM4Qwp5lRurdkgRGIMnftRVhFwdYnS7gVzbsBqUZ+WyxEvp0GrTjD+wijxZVBdi5OyFYnXodNsm9GNYrIZNVnXeqyR3TdayhO7Kce3Qgl4p09RM1pX+9jB9PWEVmYhwM0dLKaxI2W/XFxu5hR3jGW4VDzjl20PWXSNTas1Tc6FTteo3C81648c8KZ/U/xWH0xtGzGy6Xweu/blqq6Mg0sS0DlqUZbxF0rWsWWbAEIv9bQWLDwxbb8hb/Ep9f6n+f+6eLBLSvIMz4AtVjfDONZ3tD0UaS63DoZEawySRPqSAmA+CFw7Msmq3JeSeZ2h9LCd5zGzyjc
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


