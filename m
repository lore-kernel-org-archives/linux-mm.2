Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CE748606A323
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 04:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b+GCpzzx
Received: by kanga.kvack.org (Postfix)
	id BD2BC6B05B3; Sat, 28 Nov 2026 23:00:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B5CBD6B05B4; Sat, 28 Nov 2026 23:00:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A24246B05B5; Sat, 28 Nov 2026 23:00:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0AA466B05B3
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:00:34 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 7386280819
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 04:00:33 +0000 (UTC)
X-FDA: 85486804746.24.2FBB34A
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	by imf03.hostedemail.com (Postfix) with ESMTP id 8937B20011
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 04:00:31 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=b+GCpzzx;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf03.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.176 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795924831;
	b=2+O3k799jgznBR2vKUZFGZAohW650bhv6uxUgSj8xhef2lzIhNWLz6tU25+vRolEUiC+u3
	wRR1Wi6/Ibhcoz9b+q2htGE9jtdKqxjiJ0RMdRVCkmSlkBCvSht37qtPFOv/lXs2jqHLvA
	I212KTa94H8Wgj1ZJkANxgF73LYzzZ0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795924831;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HmKcTXehvRa4e80u3vi22Qbhbikchs3hgoCg4yFj+3o=;
	b=QWkNToRQh76wf/L8M77JxhWoew3MiKpM9JnNtWdK/k19XpEhvlo9WQceaIzkGlkBqZs1Lc
	ogUW0dZmfSSEM80yFCsw6En9ZBTbH4vEQdNtUNveHtM/EdMSNLVlzIk60IUIWhEaI4Z6AT
	8tLgh/BfxLuhStBNLQ1iEZu6cLlQw/g=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=b+GCpzzx;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf03.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.176 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5366ae57896so95365961cf.3
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 20:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795924831; x=1796529631; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HmKcTXehvRa4e80u3vi22Qbhbikchs3hgoCg4yFj+3o=;
        b=b+GCpzzxHEISSnBx3pWcj8T08KSjoWv5/hALkw+SAK28jF6yQKzrEVwR8kC/tb+CDt
         lQn9NzobL0RHWZ2lR6jg8/F3o78oKwkhfKo9vDXr9HQ6i3UwjlUj8PP6QC91eF2E2P55
         6IxLC1tUk9YJd91260W5iMMoMJArxP7BFOEVwcqEhIXCKX1shd4mQDaq4mbPmlqK5hnt
         46/pvrqjsnQrb5+QI5jIKhdNxgeJpVqVFbXla3H36R+6exeQvGyqJtJUY9OqMcJ2c3Xh
         Z/uibG2G2r2UEmG7ZRMH9src9Xj67FM5nPTPfkaT9/ibFrAEVYelX1d4vw6mb7TXuZ82
         tmww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924831; x=1796529631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HmKcTXehvRa4e80u3vi22Qbhbikchs3hgoCg4yFj+3o=;
        b=TSbPOfKLrnw+WFhYEox18niGHHjyBVGeeadx3Bo8DQ3DIe/D6IY8tlHOtvDTZ+fR50
         iYGEieCxSiv0c96CU1eLlhnqkJunq8M+N/TSyUP5xWK8mLL8d8kIRuB74jMBY+4hOrGN
         XeNoEfEfNQiXNb8Ifm8Dnm+DAC4fAXCtF5pTmWwwyZqydEcRgxPUR4JHPqg5+vJ38wDv
         lPseMiTNV/q0xFbvJPB08vxSG0WEEIEiKxricoVpelrdcC/MWvnv+JmminIFWJb2hRck
         p5SxgeYBjLq9ya6nb1wrYNuoSHW7zLhdH47Zfz9hAMzUkMUPry5vrbO8ObSiIyY6f8rj
         K8+w==
X-Forwarded-Encrypted: i=1; AL+hErEyaf4gIQnZ1zI/l3X+v3x0ehNRADWIgFyyZRRG91SMsQRAj9vr7ZmhItU9gY9K7zL+4WV+VhbqEw==@kvack.org
X-Gm-Message-State: APuU4Z/hG+qSlEaP1tBV8rAHDcDwvO5tv83LbUo58V0s7PamliDI4pPr
	gxgBb70cgYK5tWGXEsGmzViC9926KJVyuHkoJk/i8He5aqdetsKxZNEs
X-Gm-Gg: AZFdTZevEGzbdt2AgtSe4T6q7NRMXI5L9c1eJ/M5eab1vsMuNcGcsgeD0ZPrLW2lMdE
	OPGnbWl7x5+/SwptXKIy25f+Vi5hBqwW66w3Tsw5EUVuySWKsjersTBLB7j2Sc9WK/9mjFUpoGO
	ocXlwd1Ymk4Zy9TxoUv82uUTTHIBNjepOrYYgjjTGNndHdWyNYi+OORXBZ0s8Jv3b5Y8PNAG6mu
	wN4RanY8rQYTxlVG1Wh+1NltfW2AWzXOOxMILdUKmMtiAJTOoMBrUVkXfiFLsTqxEGUncPBPjxg
	pN7P16sYsSRXlzeSafkehN/dQgxvI1hJAOuU8sQUezfDHAKb1s3ZsStwhRlOyddZC7MrXnG9Kx5
	ymzXvxTs9pcsHMn/GMY2tSxRAv4hsJGdI1KpUzz4vrDbXsUQPOQbjuwAWIFQSg+eKDSux16+psF
	saIi11Tgtv1xPMlhabh0SLtc5kZFfbCFrjW3w4PcEwX5eLz2spOVHgl7f3raNBtZBBLC7s0W5G6
	kEEJAI6ACseXnSAVdXgbsznfV6nVvZmSPbkw24v+1e2kfjrFT1np+lgWbscNsRyqZMnnGZCcSsN
	x5QqA68QCWhohI3/yiBWjeaLFgQS1ndVsbta5hvpqRkrniRnZ0GcTXSvkMvpaBwX6N3zBjRQlcP
	RWoRmZw==
X-Received: by 2002:a05:622a:428a:b0:535:f92d:5c00 with SMTP id d75a77b69052e-55d76af8921mr549310601cf.76.1795924830347;
        Sat, 28 Nov 2026 20:00:30 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7c654585sm241489991cf.5.2026.11.28.20.00.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 20:00:30 -0800 (PST)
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
Date: Sun, 29 Nov 2026 07:00:23 +0300
Message-ID: <20261129040025.37113-2-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129040025.37113-1-ndokutovich@gmail.com>
References: <20261129040025.37113-1-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: rq8bosh3now8sfjto3nugbnxw1e7jg1s
X-Rspamd-Queue-Id: 8937B20011
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795924831-978966
X-HE-Meta: U2FsdGVkX18glQLK25i0kmrY3UH4A0zht62Fdd4WFDKeB7NMVDq0keknnkJgU/pffa7bHxZyYA0nGsiT7RVb9PNDkdbLP5c88EuAbTBYFc/jyIdyXLmQDbs/FD8gEJ7WBnlmcEJybH9BGACdBoIfHAlAw2SU63HMa3xFwmPJZFjXF/WPvlvjL3RYr6bACEw1XeQZ7CXXntfPomAK2z7Au6PjkbHT86mwXqWTlLJ/2CzG6PHepERmjnotZLSrw/iINzI3Nroj8xe8htXDnifWMHfAWqbRpc9UrO1g3TVdhCpenG7pFrWUg3uCqhyLXHnXVhbV7TZ4KrW4olFmuxw0TuGloxgYGymY5EMG1gheIsX2TQBsFJF0xCcdxXddl7SQKkpxS7AtJ6QKExjNDXKkiQAiS8Yi7Fzm/iH3qeUHwILivaReVm495s+RoU7cfYxeSROUcWxiAs7vNeCeQ05C54nU6zl/nhZq7f9bAfINFLTGSIqWd25XdPW6dEbIKbGY2bkyxA3XlukFJVQxy4vhoYqc5nfCq+iDHM6rJX1o4FeL52X+YTFlZriPRfRu/ex/hxlOGgi2i+VXW8Vd+InN/TOMiPD0vLRsoMtoCcCMA6AyRPZ7yJGu92jRpYEYhUs14QK2ccrlXBJBrMef3+0Q6Zxa+GmmdZVHvlBjRS80JGIGVVSsxW9RF4XSf9W/HxctK8pEbs6lbJFJN/Ufx0ud0ZHr9MjwPgV5nNXZ0C3cyG09QOcc82uth2lDjlpx2h4ptjdkuzm7W7y7CXqWXMYQpW5fOTcKD0klzWusjMqV5joCdyhjPYAF1bLeKcuGzLIuxsiF6eJzirJ28fHTQqo4/viCkte5o1nv7Mv3wbElGuI9KJ9f6NKv/3AHQL3EUub/j79NqDKv5McYBK99C8RLJxzMVoZwoeDXRmwhasISd7V462IzZtSw1xrnni0SWFRK6l9ahCNEk07Q0ZJxvJM
 yd1LAquq
 DQL429OK/ZYZ3hXnxSxLAjJz3rJn4MEIAy73insppnPlpFXO0wOWqf/beZ2SycqNF6ank5+pIDE7nK1luUg0uIgXGSd2piIj0VOlZ7XZfGl1IhLFWI+M4oUtOyOVFe0DyWoHezl26DevnJRFDqV5x973LBx7hF567p3smeZLqyr1sBWVrtG1iC0NvMc+k8Qv46peuWydyAN3HVJAfZ8Nb1VFhMopRTuNjshPgBjwY/GoqWK6QJpTpUlmQlYbBsDvbMy3Ip4TZewJVoSOpG5PHz+NG52yjHWto3pKGf0hJ55VrDBAN0KUQzDR4ItOSbkwvaZzvbN6chlmVzezeDpdTNQ3MK2a3sPxRyctJ3+bKsSXyRI0ZU5KaWkJ0W6LXxono5aBB37/KAB5UFKj395jdTZVBYISiKbtWG3i9rQC8obAKYJ1GgO/5MLXzXWFFOLkru3TXcf8e92TzElmcUPbzNL/G9sQh8SMQ5fKey5QdJTAfmj/gwwHaHVUUr6LgS5ElNg971kgRaL96hX/5CbwrfcTSpRNpfUdQmmOeo1uQDYw9wUfYjx9d9xBwjl/jEGedO6sK8ElhucOEY7PmngU0dc8B+c13CR532TYUx+RIVD8cZ8wS32UfVEHCv7G+daCAA54QHPXm7+jwyDES1J7sD/KwLyqU6uaHks5fcSmXgi2Owcy2kjojTiSQbOKWNGUVXe9Oor+Rc5C9Uj3URz+LgMrZkyd/ugw9ZNhj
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


