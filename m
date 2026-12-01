Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 54C8F606A690
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJ/soeU3
Received: by kanga.kvack.org (Postfix)
	id 7B6DC6B0620; Tue,  1 Dec 2026 11:26:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7408F6B0621; Tue,  1 Dec 2026 11:26:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 630166B0622; Tue,  1 Dec 2026 11:26:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 35BEB6B0620
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:26:10 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id B5E0DC0A22
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:26:09 +0000 (UTC)
X-FDA: 85495941258.11.D165492
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	by imf20.hostedemail.com (Postfix) with ESMTP id DC9C01C000B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:26:07 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="AJ/soeU3";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of ndokutovich@gmail.com designates 74.125.224.50 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796142368;
	b=KeRF+rS97823MN2e4YhoTrWAjxWFpdJ+yWj/3RETHOc7VmeYTY52BmRPSmOq0Q5Mo0NDCV
	aV4AGk2EPVn9qbtCEtABtb6sS7DCJl4CYQxU++9hhKZFJBFuAKBXLseJtzTSKOLFKsBrd7
	wcc2LBUiJ59y0+AyAnEJlBkL1nvN2r8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796142368;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WQ7gSuFsJ5BGEV9QS1KAUDxDZhXWbdjDhzVwsnwRLAw=;
	b=VLKJhHHWJoJXAwQ7tiNx4o1IJ8Whh1N36qD5nF4lqUGwWLc1AQ0daW912rDxedlqo8qsK+
	1JBSCkksXcce5lswP2mstTFp5ZzgUGwDHs+0JMBu/TVD823a6NRAH4HGpA8njjydCxN5yQ
	nw5W6G30jkeSuqqvXVNFIGoJv3CXbA4=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="AJ/soeU3";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of ndokutovich@gmail.com designates 74.125.224.50 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67dc7eb1442so12904500d50.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 08:26:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796142367; x=1796747167; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WQ7gSuFsJ5BGEV9QS1KAUDxDZhXWbdjDhzVwsnwRLAw=;
        b=AJ/soeU3sRDaTD5CgjtBPfRsbW1vWaFodw8CN+KDPQKlPnv8B0C1mf2iivznpx9KrL
         EvMqWKcWSHjYxEzCkiDNNYzUmI1CS3rHUvOIOk9rW8R4zBnc5RNAf1a4z3WBq5ZXRYZg
         Ze/Wac12kRvF63fKm8m5v1dqErCHOMYnOC5mjt6zm3j1UGppmQc571kMHBa0H5ewNnh2
         QfcIHbinZx9KcnBklljQ6MPAzAE9stt+J4hiiskLzF862jRA3LJRvVUlabsSbKBBvmo2
         N261ChjVoXvn5usB14XJ5RQnh5zqgRQPPHOOGZXw6Pj9Njoq8DolLA5JZ52wdQNMrkf6
         KeTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142367; x=1796747167;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WQ7gSuFsJ5BGEV9QS1KAUDxDZhXWbdjDhzVwsnwRLAw=;
        b=VqLAseZocUVRphPD+p7ua0GJ7WolAblyKMOKp33yq5o9ArQwQYvVZLTbRTxo8VE9/G
         Ubn2GeacOJ/kPWqUnr8DpdkKHZwMvql/iTu6feVMoWK/9g+ryXmNETIQQYSrjPtZrmGh
         5j/RexcvQ51vecTnSnsXQ3B9k45QJL2vjJ0VthLYWUCce7sN97g7kdzRtU+ADmEoyQhN
         knvd3WHb6L0oXecvIGSXgQdnl3O5f6vdViiB8IY+EbWRmlqbl8C+QK2jJvoAaRk2rqin
         +d7rtkevRK7hUs3DrLn5dt3lkMvvhgW/LOtp43Y4FlrHZquw4orSmXx5MvWTl/ApNuS8
         tdTg==
X-Forwarded-Encrypted: i=1; AL+hErFeHfF/iI/8XgUeCWGHntVd6bwrdHYPvegBX5v+b5iZc9HGYIZBCYdzds+yUFCSrzeNPqYTRbvR+Q==@kvack.org
X-Gm-Message-State: APuU4Z+8U6S0+lseWo1sb9ev80YLhRzx643NK/zcV9Hv09WuUeLKM1En
	BLQaCG9FfBZKd7V/hSpbEHahp6h3hQ7/0XhbQBNE68Mh36SZmNV3yST78iaqM/O4UaGYLA==
X-Gm-Gg: AZFdTZcnVPg3cd79HCMAD+sGjwP7BppBh8nsMIowqG161xtOqC30sXvpWnyWFfLD2/1
	OpmSJ+7WaPWSGN/bgvGRmH7L1Ya3NsDakwgmOsEa7ZewTl8cWoIgQ/J5pNI7yQROuQuVMKxdaga
	hi9OcB4UxsMUpFfup7ncGe0qWAOak42OxF4NozjmBxFUvF3ihmaZ55h+s1eJIOYeCAdcEE6BmB5
	OKs1mwaOf9yb18EtqPwBdYsGooRqru136+wYYxoRF164uyz+hp3NDHV+/Vmxtx1CZJMc6i7F0eF
	JcM0VxaAHXCq7teJXugRgOzPfXVCtBFERLuy8r/XzzHbNk4lzNJGwl5hgesr+q6W3fNEGrLHRA+
	iavW4i5cpiaK7idBYo5VZWHKi97JWHyHUZD/F7k6PMwEvCNizsyyh0TpJkL9rT5bFevD2v4Hizc
	zMeMtGV+OIZATQXylEBfvJQkjtMp3Ne/UcZ/hzlB0HKaodwfim+fnaxFYYW56cWYQx9DrnRcfTF
	5+pQ8uaPWQ0Gip08PUnZ7HvkzhAjJJQVbii91PgWXVpr3Tv6HU91x4+uT0qnMrShdows68sVNLT
	Ue9EJsto6biDmw00kneDo1Er33Z7xZOq28qX6UGW8Grja816K08QJ0PrdCtigJ5xTurXusE0rnb
	eSYPb1A==
X-Received: by 2002:a05:690e:4803:b0:67d:c29e:944e with SMTP id 956f58d0204a3-67df441f41bmr11187440d50.48.1796142366842;
        Tue, 01 Dec 2026 08:26:06 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921366d853esm320155196d6.27.2026.12.01.08.26.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:26:06 -0800 (PST)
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
Subject: [PATCH v4 1/3] selftests/mm: add a probe for FOLL_FORCE writes through /proc/self/mem
Date: Tue,  1 Dec 2026 19:25:58 +0300
Message-ID: <20261201162600.42818-2-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201162600.42818-1-ndokutovich@gmail.com>
References: <20261201162600.42818-1-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: zpjc3aa5uxfnuoc668gp4aiqc5rb9suq
X-Rspamd-Queue-Id: DC9C01C000B
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796142367-427339
X-HE-Meta: U2FsdGVkX1+A85bnASDcqRChsaOOwm3tc0Dd45BUV/5NW+Jnuq1VAHUYdtzr4gVQ3oIUFoI2ZRZM/Y73fnIWpD3YCMUvrCe4KrQ7SrWgEgOI/5RqciAWWHekI4k8BBuLcnXBVONdj9bTm8Q4E33O+mn78beZoEZMV1qaxA5hvL89DKUd6cp8Ay1/B4NO6oAWnDWBfpq9Om6KY3w2ZdnqJNlYp/d83ZPS+j/CcKbF8P7uFdjtRyLiGynlQOMw4osi0XSfuERTBUfvGIWMx18cZNWEiFRoKP8wYs5ZnvvRoxGNPas5l+Mi3D9HdmSy+kODzgI2X4uWLEtI54p3QmTf78OHVfZDQs5Tp9244B4X2fehiYKgx04hb6Js1537bAZdDIArDgUz6O4kWa9zkrk+2zc+V9JC9/P/TntX4mskn54kINF64Gds0a5LBYrQFruFnbiMrnP+HI6nqvF3O9vozt2/a7simHP0rPdgaYeQrB0PuqlO1Z1idNPpdQx7PPve0wO1nZpnTovtJN5/nZP2YFrTquTxpAzu2w1Pd6yGhzAlZ13353jIPGUzPWVGVqdAQbjvYVd8cd0hmKWObUOw70pBKxVxVTJPgVuRE1xulJ9J3BYHqcTfkYRECzM8UfQHNWNRcI8zBvzC73/tbXNwsLzpxfZXqOwRPAC9koU23PMYJE3Gnr//OzeCZjNmet4DImrlVf+AuwNuarudpNfnJgEDHf1BGaJFIq7bc64frwvVpgY1me5ghjllImgzDYXcmb1AtMMUX7im3kacpFM8+2J9QqtPuy0b/Dcujg3MkQVTL66LAeRNoAFj5ArsB3sVHoZgocuRK/GbHVfHpIaB/EPDCf2lq0kWw2xHuYsAAnk/LJiurBkSo/4Wv2+/FUjmJNgdxYG2xrLBGKAPX/2954HEA7hNK/8X1o2wQ7h4u1LIdh8IGIui1fEkhgomNYq5dayQANjkLG2EL/coS56
 qPgj08vA
 St/q4TEKDvQN9cEiboo8STk0XyAwNH2UbCbpWhyKAYxaTUHINY1rYcBvTeI3VW4IVpgIwSDpqBdoJGcW7lUfN8WvZcT5EwZxNaoFUSNGMTkoEH5fQajD5ASfxjLLqKwwUl7xWOaSWis+do5Fanuado+deRYj683AhnWWFfjl5Okbt9RebiXxvypNVy1LZ22ohmqfLDg6E6qVhtHaSb4VHuf1IaUiMvAlq4q0kFKG+TiMoVx23JTagQyEuEhW3w+9u+FRTaW89cl/GJd12TQ6vO4eNEMxV7IYyctArc+X93pxhhFMuz4nS6s1gDJEKjY2W1llNeNCJUasILaY44Iy0/wi/wJw2P8AB+QdBLAPdVg7hPHyBPl7YPcF3x4YrqFjyBfa5zjT5VWuL7lfdtllQk+DVa7iIzWl+uq0zkMZemTmWE+EMB5Ut2qWCurrsDUzOA932NEbS3VsHZjFlRlhOBR9F2nu0DGmNn96UeMVknonmwtg3uN8ymUod7V5tuWf9AG9bd1yVr3cnFiyJ5b1ulAOiDKmIlWJTKqMxJMLCcAmgNqMcSIE+48TabEViNGLP0ACFj4IN1lGJC/GYZvB6n93/UI2J3olQBIfQIafPs0h4rd0ObErfh9lffSO9i+VBa5wiaEUhM7RF+XPk0wcQRYQEeiG/u0anlOX93t6/VimEOnVBGNfmKiMFys3VKm3d4+YS1EJKjyJOwNQJfPpjqZLuPnQpW48Vhfvt
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A write through /proc/self/mem into a mapping that is not writable is
performed by the kernel as a forced write.  Since commit
41e8149c8892 ("proc: add config & param to block forcing mem writes")
such a write is refused with -EIO unless the writing task is tracing the
target task, the kernel was built with
CONFIG_PROC_MEM_ALWAYS_FORCE, or it was booted with
proc_mem.force_override=always.  Commit 599bbba5a36f ("proc: make
PROC_MEM_FORCE_PTRACE the Kconfig default") made the refusal the default,
so it is the common case on distribution kernels.

Commit a3907a3169d0 ("selftests/mm: specify requirement for
PROC_MEM_ALWAYS_FORCE=y") set CONFIG_PROC_MEM_ALWAYS_FORCE=y in mm/config
for dedicated selftest builds.  That fragment is merged into the kernel
configuration only when it is requested, so it does not cover a test
binary run against a distribution kernel.

Add a helper that reports whether such a write is permitted.  The
permission is a property of the kernel and the calling task, not of the
mapping, so the helper probes a read-only mapping, caches a decisive
answer and takes no protection argument.  A refused forced write
transfers zero bytes and mem_rw() reports it as -EIO; any other
zero-byte remote access reports the same, so -EIO can indicate a refusal
but does not prove one.  Only the two decisive results are cached; an
inconclusive probe returns true and is not cached, leaving a real fault
to fail the test.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 tools/testing/selftests/mm/vm_util.c | 47 ++++++++++++++++++++++++++++
 tools/testing/selftests/mm/vm_util.h | 17 ++++++++++
 2 files changed, 64 insertions(+)

diff --git a/tools/testing/selftests/mm/vm_util.c b/tools/testing/selftests/mm/vm_util.c
index 515031b8283d..5ccf1e2e7ec9 100644
--- a/tools/testing/selftests/mm/vm_util.c
+++ b/tools/testing/selftests/mm/vm_util.c
@@ -1119,3 +1119,50 @@ void shm_limits_prepare(unsigned long length)
 		shmall = val;
 	}
 }
+
+bool proc_mem_force_write_allowed(void)
+{
+	static int allowed = -1;
+	const size_t pagesize = getpagesize();
+	ssize_t ret;
+	char data = 1;
+	char *mem;
+	int fd;
+
+	if (allowed >= 0)
+		return allowed;
+
+	mem = mmap(NULL, pagesize, PROT_READ, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	if (mem == MAP_FAILED)
+		return true;
+
+	fd = open("/proc/self/mem", O_RDWR);
+	if (fd < 0) {
+		munmap(mem, pagesize);
+		return true;
+	}
+
+	if (lseek(fd, (off_t)(uintptr_t)mem, SEEK_SET) == (off_t)-1) {
+		close(fd);
+		munmap(mem, pagesize);
+		return true;
+	}
+
+	ret = write(fd, &data, 1);
+	if (ret < 0)
+		ret = -errno;
+	close(fd);
+	munmap(mem, pagesize);
+
+	/*
+	 * A refused forced write transfers zero bytes and mem_rw() reports
+	 * that as -EIO, but any other zero-byte remote access reports the
+	 * same.  Cache only the two decisive results and leave anything else
+	 * to the test.
+	 */
+	if (ret != 1 && ret != -EIO)
+		return true;
+
+	allowed = (ret == 1);
+	return allowed;
+}
diff --git a/tools/testing/selftests/mm/vm_util.h b/tools/testing/selftests/mm/vm_util.h
index b5d59729d432..0a1af711e0f3 100644
--- a/tools/testing/selftests/mm/vm_util.h
+++ b/tools/testing/selftests/mm/vm_util.h
@@ -68,6 +68,23 @@ static inline void force_read_pages(char *addr, unsigned int nr_pages,
 
 bool detect_huge_zeropage(void);
 
+/*
+ * Whether a write through /proc/self/mem into a mapping that is not
+ * writable is permitted.  The kernel performs such a write as a forced
+ * (FOLL_FORCE) write.  The answer depends on the kernel configuration,
+ * the boot parameters and whether the writing task traces the target,
+ * not on the mapping, so a decisive result is cached after one probe.
+ * This holds for the self probe only: another target or a policy that
+ * could change during the run would not be safe to cache.
+ *
+ * A successful write returns true; -EIO returns false, although -EIO can
+ * also mean another zero-byte remote access and so indicates a refusal
+ * without proving one.  Any other result is inconclusive: the probe
+ * returns true and caches nothing, so the test runs and reports its own
+ * failure instead of skipping.
+ */
+bool proc_mem_force_write_allowed(void);
+
 /*
  * Plan 9 FS has bugs (at least on QEMU) where certain operations fail with
  * ENOENT on unlinked files. See
-- 
2.43.0


