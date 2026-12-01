Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EE469606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 07:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Zhd+weiF
Received: by kanga.kvack.org (Postfix)
	id 119F76B05B1; Tue,  1 Dec 2026 02:04:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0CB466B05B2; Tue,  1 Dec 2026 02:04:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F22E46B05B3; Tue,  1 Dec 2026 02:04:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CEDB56B05B1
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 02:04:32 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id ED9A7A801B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:04:31 +0000 (UTC)
X-FDA: 85494525942.21.084F1E4
Received: from mta0.migadu.com (out-210.mta0.migadu.com [91.218.175.210])
	by imf09.hostedemail.com (Postfix) with ESMTP id 3E3AF14000C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:04:27 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Zhd+weiF;
	spf=pass (imf09.hostedemail.com: domain of xu.xin@linux.dev designates 91.218.175.210 as permitted sender) smtp.mailfrom=xu.xin@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796108670;
	b=gpR6uJGYJQPFQNQG5bgIX1pjZPE1bdBYKt/h9OVoG4fEiGDY+mWvkOMbrJtVl3dyDEBXGE
	jWzl9bkbRQvC6e3rwo5ESeiEWwE4Vt27Iyyfh7NsApjtwK84lY7Li3lFa9TU2n6r4WlVW4
	jOTXL3QCa7zNgdVA4cI42MaH3uAwtuY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796108670;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8CwY2DpXKzAPFUkFoCyLlEVi7w2pVmbGuVPBvk6BLng=;
	b=u0ZTLuPZLnH7PV2oDIkZ6/4gkchloEjdxomSwL6GlIcI0cbWgS13q1066szQahyLWX09GS
	FtUZGaAnYPVMgPdp13goJgBG2Vt6KsvpLr6Po98Rt87BQpJcjiHFihKpXOf/U9yOrGyBaH
	FNY5x94pwtKpLeg3qXPgfFeeixc/IK0=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Zhd+weiF;
	spf=pass (imf09.hostedemail.com: domain of xu.xin@linux.dev designates 91.218.175.210 as permitted sender) smtp.mailfrom=xu.xin@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=kj5Bo+uAZvFJZgLAtTuwHsT5pieEf5u27mu9hS4uBXY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796108665; v=1; x=1796713465;
 b=Zhd+weiFijyoGuFjskMQ3qwyggU2bLTcL733WprMhNLfdmEwtlkPF1M861hs805f77n8xEUc
 5YZJghP3rK9QbxjPqv9hIuUiHPBc4LipCjgI2TgJJlUjpsikn6bHgVwjQMnXuNk2YkhIWq4p64X
 mMbwH6NOyf69g2K3aa4gYcmo=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id e537ee8a2394bf38;
	Tue, 01 Dec 2026 07:04:25 +0000
X-Mizu-Trace-ID: e537ee8a2394bf38
X-Migadu-Flow: FLOW_OUT
From: xu.xin@linux.dev
To: ndokutovich@gmail.com
Cc: akpm@linux-foundation.org,
	david@kernel.org,
	liam@infradead.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	mhocko@suse.com,
	rppt@kernel.org,
	shuah@kernel.org,
	vbabka@kernel.org,
	Xu Xin <xu.xin@linux.dev>
Subject: Re: [PATCH v3 1/3] selftests/mm: add a probe for FOLL_FORCE writes through /proc/self/mem
Date: Tue,  1 Dec 2026 15:04:05 +0800
Message-Id: <20261201070405.516855-1-xu.xin@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130173950.41003-2-ndokutovich@gmail.com>
References: <20261130173950.41003-2-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 3E3AF14000C
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: as4gughiaxxrwjj5k5h1z8qqtj4gtr4q
X-HE-Tag: 1796108667-939884
X-HE-Meta: U2FsdGVkX1/RAzME/7EONAtLppE9ZzRyZbVIRgvd76WqUu0SyyBRdQGKMD3QYXuk2aMFImYK15hZveNgiOBwKp6p68ElIasYvkxo218OvGroyNcY5gvb7QOlynRn8PgNruRExd0fNHigCllBhRVu0T4oMUs25SOZPjTwwgVWR+qGybI0ReF3J3etFapnXerGY9idvOQ8H14EGqghhJ60HmmAdhj+ifeJybQ1sIVSx1PJ1xV/dFJMjTZNFStw3GbWTuHkDyBskmZT0NGTrI9h8bcMdwwOGhJsCD5axydlwVTDK+G1mQure3LoZ+XQmYEAxhQIArUBZ1nak+g4y1+tv+0JjP+SLyvDqZ5pg8T2THI2m/kzGKxlv+RgZWNwLukGP184MtEDrcrLeY6WEm9O94v9m1j1sM4tu2r9npotSQ+saydvZO4djxC8WYGU5ech+bc8zTHx2t+EpF92m3JMlaJmOf7dCBE1ZOWdKQmPLN7gYR18MYg+EZR/JUxCeOHHTJ8fIJiFy9DjyBCGVCA6MU4FQSFaEuWnhL0P98cKyzqC+XKd4xnb1nUZjNHQBMRy5Oye18VMeZ3KTLQF/XhE4GpG5ZcFd5xiF12CkYqoC7vNP+MVYyDF6tJVGSB9sYXlN4rbpGpGrbThzKwfktrAhHQrKIHFIfYq4rRIEZIzXR6lmRqfSIlSbWa4bieEUuJWBi/AEGOzEddhy/nVjL99AUGkW0NKXkmnBjLfiCFLPBCLj35gXTH6T+CyD0Fb30OTLAYjM/CpFAiMCuoobiDA1iqh21SpPygJWEY7X+efo8IjPEy0iRVVSUQKPyfTf7PyHbpF3sYRdRL//5g4waURM/p6crBUUfoimMlEgEjmsy2gyVWW0kZPO3Ce/5dLuwVFapgu9fv2UgxVf+J41waWjCoVpWMQLR8PA8AvGO2cHDS3EmAavnm4d3yEMhzb5prDiW8D9MS35Vq+pwkwWLi
 vcRtMlaE
 m1mFu2F9guRZH8ZkbM57xXQ/GWSYpfxfhn8qSE3OoqEpeJ0nkns4YW408OfZVQgkEAmVRb6bQ4mEYQaupwnhg1J4F4Ydyu+Kkb8b/04PO6AkdrXfcPZSpE7H5S62U88Uw4VYGCxVyp0yrz/r56uzm6L5GVNBNMWJG1Cl0G8XxcWhkNVP6xWxpdVCRsLAR0+F0oZefBdFh3kWIrC/Ko1juAeoHFRGmq0AbD+hXnnIKy9qWO53sDQQbu4e7owfEcLAYWnLhAO5Ds/CAsljfcIcPedpTTJwzBHBsJoWQLCTSn5G7J6CBinN8JtQsM1ZcJ5tCEv0eQpBJkxNSRnrKkg+KUMrnqz/sQFgF46rRzivIJYzRCOU/v29AHTMb6neDexz/TCKOHgNV8pqbNMFugqRIuT764sAlsI8UzONLEqweIDUpyZmD6otesZQCry1lW/ax80CVd5/l964iEmA0AGVcmIgTAgSvgsbNgw8br73AjesumrJxeYs+uav4kQ9y1kQDIovo
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> A write through /proc/self/mem into a mapping that is not writable is
> performed by the kernel as a forced write.  Since commit
> 41e8149c8892 ("proc: add config & param to block forcing mem writes")
> such a write is refused with -EIO unless the writing task is tracing the
> target task, the kernel was built with
> CONFIG_PROC_MEM_ALWAYS_FORCE, or it was booted with
> proc_mem.force_override=always.  Commit 599bbba5a36f ("proc: make
> PROC_MEM_FORCE_PTRACE the Kconfig default") made the refusal the default,
> so it is the common case on distribution kernels.
> 
> Commit a3907a3169d0 ("selftests/mm: specify requirement for
> PROC_MEM_ALWAYS_FORCE=y") set CONFIG_PROC_MEM_ALWAYS_FORCE=y in mm/config
> for dedicated selftest builds.  That fragment is merged into the kernel
> configuration only when it is requested, so it does not cover a test
> binary run against a distribution kernel.
> 
> Add a helper that reports whether such a write is permitted.  The
> permission is a property of the kernel and the calling task, not of the
> mapping, so the helper probes a read-only mapping, caches a decisive
> answer and takes no protection argument.  A refused forced write
> transfers zero bytes and mem_rw() reports it as -EIO; any other
> zero-byte remote access reports the same, so -EIO can indicate a refusal
> but does not prove one.  Only the two decisive results are cached; an
> inconclusive probe returns true and is not cached, leaving a real fault
> to fail the test.
> 
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
>  tools/testing/selftests/mm/vm_util.c | 47 ++++++++++++++++++++++++++++
>  tools/testing/selftests/mm/vm_util.h | 17 ++++++++++
>  2 files changed, 64 insertions(+)

LGTM.

Reviewed-by: Xu Xin (vivo) <xu.xin@linux.dev>

> 
> diff --git a/tools/testing/selftests/mm/vm_util.c b/tools/testing/selftests/mm/vm_util.c
> index 515031b8283d..5ccf1e2e7ec9 100644
> --- a/tools/testing/selftests/mm/vm_util.c
> +++ b/tools/testing/selftests/mm/vm_util.c
> @@ -1119,3 +1119,50 @@ void shm_limits_prepare(unsigned long length)
>  		shmall = val;
>  	}
>  }
> +
> +bool proc_mem_force_write_allowed(void)
> +{
> +	static int allowed = -1;
> +	const size_t pagesize = getpagesize();
> +	ssize_t ret;
> +	char data = 1;
> +	char *mem;
> +	int fd;
> +
> +	if (allowed >= 0)
> +		return allowed;
> +
> +	mem = mmap(NULL, pagesize, PROT_READ, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
> +	if (mem == MAP_FAILED)
> +		return true;
> +
> +	fd = open("/proc/self/mem", O_RDWR);
> +	if (fd < 0) {
> +		munmap(mem, pagesize);
> +		return true;
> +	}
> +
> +	if (lseek(fd, (off_t)(uintptr_t)mem, SEEK_SET) == (off_t)-1) {
> +		close(fd);
> +		munmap(mem, pagesize);
> +		return true;
> +	}
> +
> +	ret = write(fd, &data, 1);
> +	if (ret < 0)
> +		ret = -errno;
> +	close(fd);
> +	munmap(mem, pagesize);
> +
> +	/*
> +	 * A refused forced write transfers zero bytes and mem_rw() reports
> +	 * that as -EIO, but any other zero-byte remote access reports the
> +	 * same.  Cache only the two decisive results and leave anything else
> +	 * to the test.
> +	 */
> +	if (ret != 1 && ret != -EIO)
> +		return true;
> +
> +	allowed = (ret == 1);
> +	return allowed;
> +}
> diff --git a/tools/testing/selftests/mm/vm_util.h b/tools/testing/selftests/mm/vm_util.h
> index b5d59729d432..0a1af711e0f3 100644
> --- a/tools/testing/selftests/mm/vm_util.h
> +++ b/tools/testing/selftests/mm/vm_util.h
> @@ -68,6 +68,23 @@ static inline void force_read_pages(char *addr, unsigned int nr_pages,
>  
>  bool detect_huge_zeropage(void);
>  
> +/*
> + * Whether a write through /proc/self/mem into a mapping that is not
> + * writable is permitted.  The kernel performs such a write as a forced
> + * (FOLL_FORCE) write.  The answer depends on the kernel configuration,
> + * the boot parameters and whether the writing task traces the target,
> + * not on the mapping, so a decisive result is cached after one probe.
> + * This holds for the self probe only: another target or a policy that
> + * could change during the run would not be safe to cache.
> + *
> + * A successful write returns true; -EIO returns false, although -EIO can
> + * also mean another zero-byte remote access and so indicates a refusal
> + * without proving one.  Any other result is inconclusive: the probe
> + * returns true and caches nothing, so the test runs and reports its own
> + * failure instead of skipping.
> + */
> +bool proc_mem_force_write_allowed(void);
> +
>  /*
>   * Plan 9 FS has bugs (at least on QEMU) where certain operations fail with
>   * ENOENT on unlinked files. See
> -- 
> 2.43.0

