Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D094D606A324
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 04:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f/HNouYd
Received: by kanga.kvack.org (Postfix)
	id 56BAF6B05B8; Sat, 28 Nov 2026 23:00:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4A7456B05B9; Sat, 28 Nov 2026 23:00:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 36DEC6B05BA; Sat, 28 Nov 2026 23:00:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E26816B05B8
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:00:49 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 5352080812
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 04:00:49 +0000 (UTC)
X-FDA: 85486805418.05.E0B2DD5
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	by imf03.hostedemail.com (Postfix) with ESMTP id 798022000C
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 04:00:47 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="f/HNouYd";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf03.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.171 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795924847;
	b=1G8iNWjf/5gj0CBUVLXFvtlA0hju4vwX/2S639uU0On92NdFPjrW5AvmNr1CmlEFmsi86Q
	ZaRVL0gNN/1eeiRaaODMjrx01aJCTsusco0n0xFMXbnEg+k8nrfsLzttssucQi/QM8IaYE
	wNwOtZk3Y8BhnjjTaECiOlXD6l0lZno=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795924847;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HmKcTXehvRa4e80u3vi22Qbhbikchs3hgoCg4yFj+3o=;
	b=r7DTH/SCAQbQVJ3TxIyp8Oy1Y4i56XA3h4yCx3NgGgjUKo2R2StkJhsN7GvA16NWl3lJ31
	aDsBd4MqNPamqv/vRHYP06cW3qn3NThlc+OyAjGYriv9BxcOU56bbJ1lO3Xvtb/JwV/kYo
	A8mJzFcg9V5gbw9EPORuzl3R43tLYaI=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="f/HNouYd";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf03.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.171 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55c5b6584ceso68159811cf.2
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 20:00:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795924847; x=1796529647; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HmKcTXehvRa4e80u3vi22Qbhbikchs3hgoCg4yFj+3o=;
        b=f/HNouYdDlX7cgHMhkiz/5IhrqTkMWI0K7aLhHB5sOYgPIS9phlQYmABNbMwBTgssi
         5OPHyNc+vPWtdvLwnp6z1QAl6h0lQMZEqkIsVugk2wQoZRRrDX4xbMNN6/8lzVYw/vNe
         6cDBFa/gx8nMvNBSfd1ulIfMZ0mYCXN86WwraZEq/7OEvpTpda1oIQy8i0oc2sE/amOg
         3N6xU3kzxMvyvsTzpkVdlJwQwE9rK3v2QABPQ1cvsrCQAEN7O3Rd2beYrtrmB6Dyed2i
         QSQIwCzrv63LsPaKOaTK9JdklB47InMB1W8d6vwgi2Zeqklvs36RlEZ38RJ9gTnr+nQ1
         BCBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924847; x=1796529647;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HmKcTXehvRa4e80u3vi22Qbhbikchs3hgoCg4yFj+3o=;
        b=bySMVxI+eUYOjlyvQ7hID8IJnb3amJcQI6DgnPQcKHtJFGHgsaSuDb8K1m+pBIAJ79
         fP3rU5eLsWipjf16nkWOaVANbfUf05Be7Iy/T7hZKXKQfPw9CuTEPIsAnNyt5rxYext8
         v7oCjEuPp7xVcvGGC/UPayGUexNSKmiAyphNYiQKO8TC6FYotNLAf/ehaipdJd2TIyrb
         Wt90eOGT+GS2rw4MH0e9xQuCjB9Tf+V4TkfH2zi5hX5X3hIqiy7FI+nxOMKoIXZ3kWdm
         SJc1juAmLVfDHXp447ScccDr3yURjUMCcGOVx3aTYiqc8SBFWZ64joEDjh6HHHySOQpW
         /AmA==
X-Forwarded-Encrypted: i=1; AL+hErFq6DN+xfC6JpXM1+a2QDGrUvgQfkERM2UnTJhC/kQts/5+ryk/jzQGfM4wEBqrClyZ7cpkjM7Fzg==@kvack.org
X-Gm-Message-State: APuU4Z9zlhj9z3wgkZ8apSkGu1pkpZilLYi2vQ5Sk6XMx4mYiG27ja5X
	gMjRBDtw4C3pSOXLb/zxU0FAqRYg+FhmnGE68baRT0NBnjodBwS/SkPe
X-Gm-Gg: AZFdTZePnNbHReLAE+XS/75fNa+Q6hbcg9BFsD59UL1lMyMaBaGV/LNLTYg6S2KV0Py
	IuXYaV+/QdQlaaNgq4HvVZKokv6ycODTqoiA6bE4THe3i4wJo6S+T/lYqGbFzwxiRlZ+s6+Ubjs
	Gd6BhQZJ2M48rxinCWRhNzkkAzSL8lNRiNky/dmPSW9ljqKCYs+Yo5dqR5QkUQ+YRl/CMz6X0mK
	0SjfdYA6KNW2u09WPiV4YibZaSKncj7FNVWoGZVN0Vz7+OGlYkiEvBtShFwcICsuVFI7cliZLwI
	JuYOCLZLr0Nbg+G3mArvhbpj9Ve4G9blPrcKv5hpqhaDuisC8aULkM98ElHiyuibUvy4tRdj0gZ
	sezv6p4DJRB3EWGFUk5EH73ilUb8H4u71U5wJhCRmcyAonnCQnL12Z4vkEWfff94ifownBHy+IC
	qVfnFfZY+NP/LlhYvsSa7WB9mvVeegxdHj5eq68zgkZ2HxfwLGEEHP7KmLBenRpJ6jY+zQMUBC4
	sfxB9+kLJ1YvI6gOW1BTbIVAsJyr2h1wNByn4CpJdEzv4ZTSv2znSS8lR7eU5yeoLo4qig18nvO
	EUSf+FBVCy5KHXxyv/+6//LL4hG7vONSBftp5mKRjw4R/ffT51SOq1beq7IBDOXRaoXYJbYH5tN
	OHSFPnr8Df6ZbBDTMmwFmS3b9FQ==
X-Received: by 2002:a05:622a:8ca:b0:55c:303f:622b with SMTP id d75a77b69052e-55d76740464mr559125311cf.0.1795924846612;
        Sat, 28 Nov 2026 20:00:46 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349f8c34sm259537606d6.32.2026.11.28.20.00.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 20:00:46 -0800 (PST)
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
Subject: [PATCH 1/3] selftests/mm: add a probe for FOLL_FORCE writes through /proc/self/mem
Date: Sun, 29 Nov 2026 07:00:39 +0300
Message-ID: <20261129040041.37139-2-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129040041.37139-1-ndokutovich@gmail.com>
References: <20261129040041.37139-1-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 798022000C
X-Stat-Signature: rq8bosh3now8sfjto3nugbnxw1e7jg1s
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1795924847-771829
X-HE-Meta: U2FsdGVkX1+hS1vo2V9XFZwMjbXEuu/JIL8DbxUHWcPs5G/uOidkHAAWhg0TyNqoPbU+IkhVTniQOjLTYVNVUyajUfHpDbDjcWyirB+wM9gJBjiIO1R0fUTvSMvXcz4oNX9eBmGhUztZJZdAH4mPqUT5HF/vYUfeAs/cDBnGVNYanXaPTJOUCtSyUojZJDA9J0Orm8xb5MJbek3gR+N4W4o4dzgbaSqbv4rq/Ki0e6HdtQfqzbgcrU01cHdpqZ4tk2nu3FR13VIhxPYlI6PrKd4/oJSJa7ukLbFgz8aQpKQmJ0uqZnG5gaYpslWceVtpu7ybjjEMlElT4WSbYcr2hbvUZpyMg6cPmzWOLtQDK9z7PorwcbEL196SRoLpxPGY6Nx8nfWmy/gUgFxpsrTyiAV9wQOu/1WcZWJb5FPEAZXzdokbaoavYvyi51IHO/b1Q+jE7YP0eFv6nxjJgk1iteFTxH0ZHz8mIXMfLXQKyqJDH5dfqVSZ9OfrpLLsNJqA6J1TGRcxTfZtNQI5q6bepaLYlOURuC1CTRPGs2NzMrnJGw/5+H5UfIx13uDbcCtk3010/e1//BWjHYvl1SMsSBF+jDYVwoX6me/kbc6bAtTZJlTCejLYBXxYRAERjEEGUPe33jMWM/UctzzToGxSlDR6CseS/woq4oTFnW8fjDHrnV6lkErXRFzt238sxrW7plvJqCHvM2wjLwMhVLfIJQDGgZMygOiR7oFSGjzg8KL5999RydghlaoLEc3Ld5zNa7keGy17pa7z9zJZm6MIKf7o8rR3k/loFmok8oszCK23isGRBF+K5xj6OHcvbszWtKBOph5AZ9izQcFWxluMXqrEKSALMnF+mKrlLvfkiFGtfv688DqLwgjWHIumKz8sNGl0hCaB9Dz8yhx94sS70vkG8a/ptdCifwkzDFYCOmIjZenTo656ORRdpW72v6ZIRLuEd6m15t4pFnqhECC
 2UbdkDVa
 9JEvNaJZBKBQA3e7Ou2N5IzDd5u3i1KkF3vhJbAHQ0NCbln8iOxeweUOXOk77+j0zuCxkLH1WWZKNVNHEUVfYE4PwzLelVGanzv98l3zBnEx2aaaFgjgMKqD5wvFOVB+IibmnsVaOAr+FbxO9V5D6x27E3QvH6wQ9jtAi8F8i2Y4ftAFZQM6C7/y+LW1F3e9PxGniSVIRvERF9D2wDQpeN3qUwUTg//qsvHNtMHxEjYbpf21ZKirO388ZrxLGa3d3vGMOaMPFkyhQeZQNuFFN3tOG8569YR0mpUFiH3c4AVwBo0Jyk0Hhgw1W865k2CkmI64lxc5s5zaa+4njT4ExiX0zVzUtl47ogRslxfEED8E6WFUmNqkYPCuWZjRiZVp7GegU5B36CF6IiNoona0TbbbYMzBuZJcD/zHnEuexmVhGVpWv64DaabY6I0uMhSI4beY40e8oQwPS5zGAHiZseMeCOLLwX8qiowgHpcOT1gQxqLwILB46+13SMG262SxEw7jr3VnpMvMmcjqZ0jknMYZo0W2zK/bVEfqqtJN5Kq6eKQUSxVYxg9pTGZ5YvZVPPXSF00HSZbT7APa1aR/hkMt0bUnIubPW2sZnRH8008on9SFyMcxXkQiiSgbtEBQEsy90b/hixCEs/+8WbMJngwReLZnknDEhuTghYFoCTtYRaZ/naC/B4nBHr0C3Ih8VPWHDNpKkze3ka4wUKYT/F7FjqMqM/fWjJCk4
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

Add a helper that reports whether such a write is permitted.  A refused
forced write transfers zero bytes and mem_rw() reports it as -EIO; any
other zero-byte remote access reports the same.  The helper therefore
treats -EIO as a refusal, but keeps every other outcome separate, so a
caller skips only on that error and a real fault in the test below still
fails.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 tools/testing/selftests/mm/vm_util.c | 42 ++++++++++++++++++++++++++++
 tools/testing/selftests/mm/vm_util.h | 16 +++++++++++
 2 files changed, 58 insertions(+)

diff --git a/tools/testing/selftests/mm/vm_util.c b/tools/testing/selftests/mm/vm_util.c
index 515031b8283d..f80188f500a2 100644
--- a/tools/testing/selftests/mm/vm_util.c
+++ b/tools/testing/selftests/mm/vm_util.c
@@ -1119,3 +1119,45 @@ void shm_limits_prepare(unsigned long length)
 		shmall = val;
 	}
 }
+
+enum proc_mem_force_write proc_mem_force_write_probe(int prot)
+{
+	const size_t pagesize = getpagesize();
+	ssize_t ret;
+	char data = 1;
+	char *mem;
+	int fd;
+
+	mem = mmap(NULL, pagesize, prot, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	if (mem == MAP_FAILED)
+		return PROC_MEM_FORCE_WRITE_UNKNOWN;
+
+	fd = open("/proc/self/mem", O_RDWR);
+	if (fd < 0) {
+		munmap(mem, pagesize);
+		return PROC_MEM_FORCE_WRITE_UNKNOWN;
+	}
+
+	if (lseek(fd, (off_t)(uintptr_t)mem, SEEK_SET) == (off_t)-1) {
+		close(fd);
+		munmap(mem, pagesize);
+		return PROC_MEM_FORCE_WRITE_UNKNOWN;
+	}
+
+	ret = write(fd, &data, 1);
+	if (ret < 0)
+		ret = -errno;
+	close(fd);
+	munmap(mem, pagesize);
+
+	if (ret == 1)
+		return PROC_MEM_FORCE_WRITE_ALLOWED;
+	/*
+	 * A denied forced write transfers zero bytes and mem_rw() reports
+	 * that as -EIO.  So does any other zero-byte remote access, hence
+	 * the refusal is only recognized, not proven.
+	 */
+	if (ret == -EIO)
+		return PROC_MEM_FORCE_WRITE_DENIED;
+	return PROC_MEM_FORCE_WRITE_UNKNOWN;
+}
diff --git a/tools/testing/selftests/mm/vm_util.h b/tools/testing/selftests/mm/vm_util.h
index b5d59729d432..5b05763945da 100644
--- a/tools/testing/selftests/mm/vm_util.h
+++ b/tools/testing/selftests/mm/vm_util.h
@@ -68,6 +68,22 @@ static inline void force_read_pages(char *addr, unsigned int nr_pages,
 
 bool detect_huge_zeropage(void);
 
+/*
+ * Result of probing a write through /proc/self/mem into a mapping that is
+ * not writable, which the kernel performs as a forced (FOLL_FORCE) write.
+ *
+ * proc_mem_force_write_probe() takes the protection of the mapping to try;
+ * it must not include PROT_WRITE, or the write succeeds without going
+ * through the forced path.
+ */
+enum proc_mem_force_write {
+	PROC_MEM_FORCE_WRITE_ALLOWED,
+	PROC_MEM_FORCE_WRITE_DENIED,
+	PROC_MEM_FORCE_WRITE_UNKNOWN,
+};
+
+enum proc_mem_force_write proc_mem_force_write_probe(int prot);
+
 /*
  * Plan 9 FS has bugs (at least on QEMU) where certain operations fail with
  * ENOENT on unlinked files. See
-- 
2.43.0


