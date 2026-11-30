Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94AF0606A32F
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 11:16:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=okDMJJSr
Received: by kanga.kvack.org (Postfix)
	id 74A4F6B05B8; Mon, 30 Nov 2026 06:16:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6D3F26B05BA; Mon, 30 Nov 2026 06:16:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 575976B05BB; Mon, 30 Nov 2026 06:16:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D46D26B05BA
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 06:16:50 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 4AD3DA874E
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:16:50 +0000 (UTC)
X-FDA: 85491532980.19.A5AAE1F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 684B91A0012
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:16:48 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=okDMJJSr;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796037408;
	b=X3q3UloKANkxrWq5/gCs9pU8eaP9HGCHVQPqqJxCebTJosc0NFvPKz0t4bNRolKIm0ejjB
	bNy8zzW3GBYLYP1lf3vEg7TJAXfAYn44+64OandxCajzr3yyIKChb8KGPAZ6WjLcKKh5TQ
	Jdb5PwRUdTkZajBdwNg8TdIEbmNTuFk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796037408;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2HH0YjloFpL7KtWHPa7vFsZWuUSeFCQ395TeUxVaQjE=;
	b=Fh4Y3aMXabKjHkvv31+kLHIFfQrm31B6OFqolIMLf+mRV2RXdhtiY4gYYZLSNGfdm5Lcxy
	/8+OXPVt/0rfBEMjUcUPrW81y1V4z4UAwbo9dDhip5IL2zv92T/3mwnaGcoNFvuDnVBIqw
	T+gg6CSG3UGFAvsgytDQVlO9P7Yy48Q=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=okDMJJSr;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A663143F93;
	Mon, 30 Nov 2026 11:16:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 645271F000C1;
	Mon, 30 Nov 2026 11:16:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796037407;
	bh=2HH0YjloFpL7KtWHPa7vFsZWuUSeFCQ395TeUxVaQjE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=okDMJJSrraLiTn8fSTPzY9grze4gwYVEid7mQ5rCSBygQdhc6htqh1LdZdJwjeqng
	 pYA97UacW6J1LupSIoR7W9zqrRzlKfuvpGl2DgEDG3R41DU7rS/MSrOVI4dNj19sW/
	 5A3B7bSF2vv+PP6gKWoV3DkSpZgixvtNRixaCVr1fXPg/oqxd4L8f8V4DVkLYniBw/
	 VlU+jtpVehwQcixDLT4xD2Ond2qMsasNFKfMUnh+i3DyqE4cmVoAN1XQa4SaWdEUY6
	 YQR/wV/G4JhGipJyfd2LShPW1Q5v3xjyYOTv7IiyRNWWdozreN2psG2yJqQsAr3f2p
	 vIXEqSaseX/9A==
Message-ID: <5dc75efc-7141-4e6d-afd4-00699a62dc07@kernel.org>
Date: Mon, 30 Nov 2026 12:16:40 +0100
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
X-Rspamd-Queue-Id: 684B91A0012
X-Rspam-User:
X-Stat-Signature: fxg51hnfan9z6kzfd59c3wxs6msghtze
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796037408-731594
X-HE-Meta: U2FsdGVkX1/pc3tkxhvuvijzsGmvxozabBbFHYRNrelgRraEZBvlN/+jHXfIKXNp0F1uUjzrR7NH4h3ybJbZWvF4w8FKkImeuu9z4G1G/aQEHXv3l/8v2VIx3c7v2fVz1sLZ6wUSdKYGb5+fjZLCGljzJTyrmA111W8PGCO8PxG9+NOuGOVJ6nHvUI8vVUsCu7x0kqQWKNhCZbgiY8oorhTJKK3E63G0P+Ty6wavp9gxKox3ZZrj+EyR+kJd5vSe57/JcuOVgTEiySLWf4N7nle/htElrGxoOZUmCieZx8Ne2BgWn26AshmDV/LriR/vAdV/exCOdMFrL9Ng93mXgt7NDbCZ0HcHsSsHQKu/O7m9gr0WkbIW1sCQhc+AntmY4ev512taLHP2EyEjTnX+L1KNt+QjmCSOmcbHDH5YzFr5Ij0HBee94FRq+2t4AyJnUTskJhVRhj1t1RtPRAmMLbIdimGXa1AZeNrPJgr18Aw6/Rovd0+guf/WtsOD+hdDjcb9jZXjoSEuSH4Bde2ZvO1ns4kjHPAeR0qcsJSBooDb2JRdkvKRicNe6CrATDIqlsQT04zDw5u983FHE5QFOqvXSQ4mGHBLo3cnvqdR5INp5YJLNQ4AcgC8a8mzKypacX54Xiv8N5HuJG1f+WHs3jhXzSdGB2hzRFJpFDBRMimI8xgP2ITbsilRro20mWKC50w/M5Xk11Im5kd8CjMyFbdvBDdx/bmBfFk9NPSB4TG/6tCyBoebjPwnrOo5NhgsElLpgVNn7Vwq/eSyipQ7dn/WitKgFS71t47TQ6bHZJfZMKbmsNQKJZGy8Awm1u0BJLHebF2AceIPKHDZlTbhEMrI239fEZR38cempt8+1EJ3FQ3n6/RWu0WBrh+yif/Wl22K7i75njfuJmHnWBKsLoQu2s3zxDsKSjy5DQDWHqGF7yYCxfSnePIw0rEoGlrU95g3Zj2x4tV5TyWI267
 s4jCZNyW
 4EgwPeHuwk0X7NoswxSkCqw61wZwucz/YoSEq4drJdpA5dN3dy/HTqPbEvDLa8CgVuXOgYOJ0YD+xA6jtSrkhLMtV937puzlT0Taxd0NnoWl6vnCqdLJGqLoCKpusK+GRP8I6cXKPpVhTPTyDMWYitatslPXLX9zi2O3GnGkmOppu51vYcUWpJEljeTYz19P/zIsGlK0NoMR+1qEpYKwCTksjZ5Q2KaF1MRGu1DTdYphX1YeuntMW9WJINpttAECGpbVVayBKtoi/8CRSsEiKPvxnj+xg5npouFHxZDprIjGY2mKC3oQQBTledZ2nCzAkRBKRiBo/73e7bNfg1yq0+xzWD3qGXMliI2gU9ITyGYwen9HqBtBmMS8oyYm4Dl6u279lItG4DDC5H0MEBrAhN2DQZs3fOlVM/nvbcV5AqitZ1OvlptPtyvXbN3NB7NjkS1mBvSTOvkFh5302YmB8QzaRk6oLoJ24SXyykVsVQJBuUq1IGHn5WVrKCDZMN9jjchNbNG3qXZUQRksYG2+hCggA4p6z8Gt0DcSll6ro/JEk213tK7VSDWdWXQ==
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
> +}
> diff --git a/tools/testing/selftests/mm/vm_util.h b/tools/testing/selftests/mm/vm_util.h
> index b5d59729d432..5b05763945da 100644
> --- a/tools/testing/selftests/mm/vm_util.h
> +++ b/tools/testing/selftests/mm/vm_util.h
> @@ -68,6 +68,22 @@ static inline void force_read_pages(char *addr, unsigned int nr_pages,
>  
>  bool detect_huge_zeropage(void);
>  
> +/*
> + * Result of probing a write through /proc/self/mem into a mapping that is
> + * not writable, which the kernel performs as a forced (FOLL_FORCE) write.
> + *
> + * proc_mem_force_write_probe() takes the protection of the mapping to try;
> + * it must not include PROT_WRITE, or the write succeeds without going
> + * through the forced path.
> + */
> +enum proc_mem_force_write {
> +	PROC_MEM_FORCE_WRITE_ALLOWED,
> +	PROC_MEM_FORCE_WRITE_DENIED,
> +	PROC_MEM_FORCE_WRITE_UNKNOWN,
> +};
> +
> +enum proc_mem_force_write proc_mem_force_write_probe(int prot);

Why not KIS and do

bool proc_mem_force_write_allowed()

?

-- 
Cheers,

David

