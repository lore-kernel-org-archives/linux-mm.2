Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CF72A606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 11:17:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AC/DVxDm
Received: by kanga.kvack.org (Postfix)
	id E51A36B05B5; Mon, 30 Nov 2026 06:17:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DDAC96B05B7; Mon, 30 Nov 2026 06:17:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CCA4B6B05B9; Mon, 30 Nov 2026 06:17:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 9941D6B05B5
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 06:17:41 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 1E9ECA0A36
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:17:41 +0000 (UTC)
X-FDA: 85491535122.30.0E89BFB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 640BC20008
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:17:39 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="AC/DVxDm";
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796037459;
	b=QCQwXkaS7+8DMGbJ/UfUgZqlCwadFjUU0gYVamzMM9S7US2q7raCTW1S+vpGZxx4ikL3+h
	ew41hQAjXvLq2X03qoL01Ejj0T+1lWEaZk44RrRXLSrYDNnaHxMd/SFpdGLdOfVVmsUS2V
	em2L3fU3M69C6Dvx2d2l8ypu2iaAO5M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796037459;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tMyzLMxoMNQeZOPPQM24X35Fl9qBwPzMI255vrjMdsg=;
	b=xVUQEqSEjTbln/yHz2MPo43cWHF9HBN0PrjLAQn6qCB0mvEpiuoN66WgCXXOJHWhLXp+Fg
	mm7T/sl7iI1YzSSFtDeVyy0Ku0oWpusO6SFx6WgLYpzrcZ9j1BJmB5tT5kthTCGUWSMXqF
	k2a8trkYwPzQ5ZSGKIp4ih/oonrGRxo=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="AC/DVxDm";
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E3AC160F7C;
	Mon, 30 Nov 2026 11:17:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4750D1F00896;
	Mon, 30 Nov 2026 11:17:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796037458;
	bh=tMyzLMxoMNQeZOPPQM24X35Fl9qBwPzMI255vrjMdsg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=AC/DVxDmCFw8Abqu5MYoDu+oaJeip+J+N4m+KZ6IS7uG126oT5PMCuzn2opA8HBiW
	 9fWZ+3Q50zwFMxy7peghvWkRkuQAu6TEjhsLoLHkrtXf5iBJHRBtf+bTeKhizboRL7
	 Xz1Vx8U2UVjDf8bPUCy9BficDoYLuhXw9+JzkawPri20rY20PK7E44mBqarQr4U/RH
	 /6VIO+9I5A4r7dcllCZKx3V8LNNuMxx6DLyKMXerOjoGxIUo7pXrFqbLFiBQU/6e/g
	 +qXzyvZRoqynfn9XOq+HZdBCA5LPunEMEnQNx2iWFLfPDs3FflfqvtLSUwQ4q+suLO
	 R4ASUVlD9vDlA==
Message-ID: <dcde5fc1-05df-43e5-af15-82cb20c923ba@kernel.org>
Date: Mon, 30 Nov 2026 12:17:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] selftests/mm: add a probe for FOLL_FORCE writes
 through /proc/self/mem
To: Nikolai Dokutovich <ndokutovich@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261129040025.37113-1-ndokutovich@gmail.com>
 <20261129040025.37113-2-ndokutovich@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261129040025.37113-2-ndokutovich@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 640BC20008
X-Rspam-User:
X-Stat-Signature: te9ctrase9msoq7mcipwxpizkwgwqzfn
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796037459-933386
X-HE-Meta: U2FsdGVkX19n4vz88s8WilY85OCcTyVSV0h3CO5o+S/AiUrXxI36SYWx5uJrbBV+/Et6jTYGm4M7E1CoBHAT2gPevSR/sj89fhrvPZWosk5F2PkvcnJ0KI3iRGiDVjPWDTVUb6eRdShwHJ1GP3csvBmurteg1vM4GHpCEEaRWEhOSOqKNGxL5xE1yKy44RGPL2P/bOAJRQqqsH3kZOHOoCk06hGs1qSqKu0+yyMlSwUAGhirIP+4petreecbws8hscu/Sv3gJOCJWBRnuKc5ctDEscnVckCv5kaXACEcndKDWLRWzQq8WNdrYNK3Smy3RQEj2DSb7b2VnqYY2ZPIZswm4CglF2ZS/rViygO4BWJW+cT2ka1VNXczZGAG3WLjjDnE9VYKbgUJHuYAGxHrtCC6is+6Lb3a6zOZXocAw7CGN+N1gpVSb1NAPtR/lKtWFQxLx+gw9k1McsgV5jiIf27jslOUI87047Wk/3czxObsNcGkAas2VDJ/xb+cCOe0KwbHhHezmOcy9t+J6FyfimsyhgRaGr3HyE93FCQSdBCbRnatqf0gIQ7NAEiMUH+krUVk6dslHkI2tRh701XP3Ovp40FKrgeOw9pvXbqbEpJwwxQsX9LiUnvOeMSYU8/JDjWLFhRbS/M/MMjdHMI6NsxiMy4x5rhvf02hagg5amlFGthFBdONDJRZDOzboT8ETSQDR8SBAR9KjAaanUnteVg38WYcjXe5aHACBhBWNSo2H8XeTtqRpSgv/xMBkqL1ga0fo7L4RJBst+Tg/QetFE+bqMCrzkSD4LTVcUvp2v+t465GL7waHEgMGvq3R3A6FhesJryuV8r+JjZzZJqoRfP12+jCXUQXv4ijo0n+f1R1gXZr+dXOFvloUcoi6G2ymxxIdzaZSOpCq8Cf2nNBt9C1i10Qwk1KWMwiFeFwimpV0+bQe6NhdxNGTuWqYRCpUvcOlbCpaTRQHWY0qLP
 JZqN3oaT
 5BqvrQ4Ke3Gqjmu65o+W21t/P/ap1txBMvoouyW1SDQlJfu1PKkiP/6Pv7d4Vt12Lx8yQL/Ejw99wo1KtVoIFYRlbSQYl3pSbOD0/npg8A+6IohY5HrORmhOiJw/dC4z75hNzogDlf1S41Bjsm1kSLUTL4mxi+iVTDTIp9utJFVbqOuY2lk+jSFWQYYOQclyZmW1hcpW8/FE8A0NqYmjTe2TOzGM/o/Cj7tKS0A3nJ1r9H7LRVxvt4mGJq8cOA/DdqT6dhacdy7zcaNXIJIgehVSKsnYVceTvVUX7S0zoSRmidTBtrEzvyGTTx6lKU63unQP1qwNc+0eZ5cERweI402QIzFdudamdTo/IIwyDKTm6lcx0WJlHEhcj5OtWRSHWgDAM0n9ZxINDM/BCqZAD7qPdlBEzq7qKUycFh20M7lJZ9dz3/GllgbKgCpHXtw4lyCeSQD4leAtors4NoH80F0tUjaSeuK/9MIXLSiR43lBH3brWAdRR7hGy584OABPOLYPYYG119NHAwhYsjpoTuOSlp2pcS6CltQPdNhclcVyWrcg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 05:00, Nikolai Dokutovich wrote:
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
> Add a helper that reports whether such a write is permitted.  A refused
> forced write transfers zero bytes and mem_rw() reports it as -EIO; any
> other zero-byte remote access reports the same.  The helper therefore
> treats -EIO as a refusal, but keeps every other outcome separate, so a
> caller skips only on that error and a real fault in the test below still
> fails.
> 
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
>  tools/testing/selftests/mm/vm_util.c | 42 ++++++++++++++++++++++++++++
>  tools/testing/selftests/mm/vm_util.h | 16 +++++++++++
>  2 files changed, 58 insertions(+)
> 
> diff --git a/tools/testing/selftests/mm/vm_util.c b/tools/testing/selftests/mm/vm_util.c
> index 515031b8283d..f80188f500a2 100644
> --- a/tools/testing/selftests/mm/vm_util.c
> +++ b/tools/testing/selftests/mm/vm_util.c
> @@ -1119,3 +1119,45 @@ void shm_limits_prepare(unsigned long length)
>  		shmall = val;
>  	}
>  }
> +
> +enum proc_mem_force_write proc_mem_force_write_probe(int prot)
> +{
> +	const size_t pagesize = getpagesize();
> +	ssize_t ret;
> +	char data = 1;
> +	char *mem;
> +	int fd;
> +
> +	mem = mmap(NULL, pagesize, prot, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
> +	if (mem == MAP_FAILED)
> +		return PROC_MEM_FORCE_WRITE_UNKNOWN;
> +
> +	fd = open("/proc/self/mem", O_RDWR);
> +	if (fd < 0) {
> +		munmap(mem, pagesize);
> +		return PROC_MEM_FORCE_WRITE_UNKNOWN;
> +	}
> +
> +	if (lseek(fd, (off_t)(uintptr_t)mem, SEEK_SET) == (off_t)-1) {
> +		close(fd);
> +		munmap(mem, pagesize);
> +		return PROC_MEM_FORCE_WRITE_UNKNOWN;
> +	}
> +
> +	ret = write(fd, &data, 1);
> +	if (ret < 0)
> +		ret = -errno;
> +	close(fd);
> +	munmap(mem, pagesize);
> +
> +	if (ret == 1)
> +		return PROC_MEM_FORCE_WRITE_ALLOWED;
> +	/*
> +	 * A denied forced write transfers zero bytes and mem_rw() reports
> +	 * that as -EIO.  So does any other zero-byte remote access, hence
> +	 * the refusal is only recognized, not proven.
> +	 */
> +	if (ret == -EIO)
> +		return PROC_MEM_FORCE_WRITE_DENIED;
> +	return PROC_MEM_FORCE_WRITE_UNKNOWN;

Also, just cache the result internally in some static variable, so we don't
cache it in the callers.

-- 
Cheers,

David

