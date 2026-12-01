Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 08E76606A6A4
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:27:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NEcHcIPI
Received: by kanga.kvack.org (Postfix)
	id 216006B05D1; Tue,  1 Dec 2026 11:27:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1ECD06B0612; Tue,  1 Dec 2026 11:27:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0DB826B0617; Tue,  1 Dec 2026 11:27:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D342A6B05D1
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:27:44 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 77D2C40F4F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:27:44 +0000 (UTC)
X-FDA: 85495945248.09.DCD45CE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id A28B640005
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:27:42 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NEcHcIPI;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796142462;
	b=mDMI5whPGSGtSpbrcc3XIvlrFfwadcf0Hm62bmy2pzQVlaumuSMtEq17HpKxFBCJkWUOyb
	j3wc6N/Gk5AZsrPPffINOIEUx/2KgdmiCQrh3A6PnhO53UsRHbUAcGLUqgcTUStM77HyDE
	Xz/q4BjCN6uj1OskKYkcYg+bZRUpZwA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796142462;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LN6m2s8L0MtOr4VoLaw3yNST1jQEDCMenRqBM5Bmh98=;
	b=jbU/XrccsQiOq0F4xk8s0lS0DYiX1oZB0SgEirU005N5HDDV5f/Rguq/PeZ+xh7HJW71NR
	SRBFO9hncDOKd6b06CrocgtDI4YWs219fNN8r/WlP+4xiLe7zEHfri8zeioNJseLOvobqo
	VO5PhhXXUkm4bnnSBMijY9j2n3YSIzk=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NEcHcIPI;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C8EDA40728;
	Tue,  1 Dec 2026 16:27:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAA631F00899;
	Tue,  1 Dec 2026 16:27:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796142461;
	bh=LN6m2s8L0MtOr4VoLaw3yNST1jQEDCMenRqBM5Bmh98=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=NEcHcIPIQJlcG/ZxvaPPlIB96C7wJPFn17yMA+hLZRYJiv0Nd/3dqKqFCWYDlD3si
	 O/MBTDU23QS/2F8W3ozf8SoeJig4J8kKYd7V3abnYYFHYKswMKodcZTo2Klo4XEZID
	 YYfHCz3/KII/leKUSP1tj6WMv/y8Aif5E7Nx/xmlOssN67E1DIzJ/LBFI74VZYD4M2
	 PFGNLooBVpIUjEvqN5Yk1lwvgvS4WtgQlrHdCYAS29vLtN6Dz7raNUREt9Eeqp4zdu
	 gSGQ8jpJjO73xAbvvt/blpwIO21ja76lT7f9kMe40TC6r1pNTyhf8l1zoS3NT+Rs4I
	 9vd/maydPWbcg==
Message-ID: <8484220d-2c65-4143-a798-e5d293ad1e7a@kernel.org>
Date: Tue, 1 Dec 2026 17:27:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/3] selftests/mm: skip tests when FOLL_FORCE writes
 are denied
To: Nikolai Dokutovich <ndokutovich@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Xu Xin <xu.xin@linux.dev>,
 linux-mm@kvack.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261201162600.42818-1-ndokutovich@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261201162600.42818-1-ndokutovich@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: A28B640005
X-Stat-Signature: gi8ceigffnetrj99jsysu1rmpit6irzc
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796142462-863292
X-HE-Meta: U2FsdGVkX18gd/PxpZEMV+HcldI68rRNP3WUtwjcTzU0uKvOJTXnTtJvRl1jfO4XY/EO7OQBm9qJW6RxofYPeSUxcJ9BD5xv5cl78+vrOgnHvkWrSpT/tFhdnT7QEr/8eNi+LpE+ZdNRWpWhAFP4z8prRNlPo3cfcqUvqwj3imsYfq3JI2E+m815cNzBVGlew4R/2Wi6FWe8CvTCymQdmEt/xUbIvHnmjZqRSb8BH0Hyb97dau8GlAhZ3ZFNWxFj8VWopG2+VSR1GBhZS7wDa1Rum48ws8nLg/lFwz+bHniNsRl03yBYXDaYHKeUJyeUeynZ29EGBiZKxqN6kU247uQq2LvatrkeL7fv7FXh/6HA+DgzgyEHLO2vt8pEkQ5h4BFW40lC4Jy/CygmizasOZY1O3ua3VpsPtTu8wtDKPegHOs5limtMekdj7MYMOCUiCmMhbxNrqRMSbvt3prKeH+CnXxJ7QwgHM8i2Zqw0MF3IrznJl/nGu/i0hfdtFYjGif8vG4En/h4baVYmFNz4cEPqY6zrKaGM2+mI76ANXB8bIOCRh8QI1w6dq0P46egGx4XUwLytreTHWHFtUciZLc4CEI2opj8N7BAcjG09f+Lg76h2RUr56ZTA/HeqX0+yKkV/udWWbnNXQv5W5tqdET2jPHXT6tbm2QmYMcwmYJmd/v25noY/01vSXQD73k8vZ1IsG4c2Z/kmqgQmg03lHz7H7JJSq3I22lBT79iWONYdVHfF81bxGPkTzGT8gwePdG+tQc6597WCublXLOwbO1C9WXc012KbvnSlUhHb1yHXrtOBEbTQTQbd3kI22/DL+mTWEH1oEhwtprN8yzHiiaRi4XESe0rlTUeXlWmsx8Zw88pG/ZrWNcn6UTcaOeIUwtrWsHj3Ww+xSF5HgTs+C0OLOq5vDLV0FTfpwNVoD7cjYyTg+I18BpbTcHV4Ir5s3fK4ApVHGVbXGVxFiI
 WaTOIMwX
 JY1hqhh9DjiEDJ8x6ScT/JIsbqM9k/i6Rn/cb825zJ725wwdaCgZAZlA+kXi9kh7DXw0eXydDDOfdhoEsDK/Qawa2aMcGBcCmLHBi1qnguFMXsKdg5+Za34NtwkSGjYOEN+hPJJefMkdSGUoTdJg5NiO/98OVNpU6RX+e7USb7GPvHc/0Zvl69HaUhgscQIzeRyUKfFic8j2+ZD95kNosUdQO8OI/A94yEBr8LgN3y+BrkpBReq9a6uySvMSwnqRvoEkNhuEHJJbyx/LTvdqkBKzd+nkrpKNj7oyGp4334ZHICySgNmV4sffcsJVsDBzEJTZySyBj2wdk6XWKYpm/6mbsPQQhDSvDswRZhmb96orys+LRx6sp90xHH0MKNtMvZJCqjUtW7rH0k8loHBkNsilpCIl7Qm+niSIccjd0qp1ab8+f4LDBKFd4bHq8Pd9KYVzxReW7midtqPHvpT43sVtOa48dLowm63s0llr0PMGtfo9gcAsj6RQdMSqJtPInWvuFnXK5sqSsY3zePG20kDQPBg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 17:25, Nikolai Dokutovich wrote:
> A write through /proc/self/mem into a mapping that is not writable is
> performed by the kernel as a forced write.  Since commit
> 41e8149c8892 ("proc: add config & param to block forcing mem writes")
> such a write is refused unless the writing task is tracing the target
> task, the kernel was built with CONFIG_PROC_MEM_ALWAYS_FORCE, or it was
> booted with proc_mem.force_override=always.  Commit
> 599bbba5a36f ("proc: make PROC_MEM_FORCE_PTRACE the Kconfig default") made
> the refusal the default.
> 
> Commit a3907a3169d0 ("selftests/mm: specify requirement for
> PROC_MEM_ALWAYS_FORCE=y") set CONFIG_PROC_MEM_ALWAYS_FORCE=y in mm/config.
> That fragment is merged into the kernel configuration only when it is
> requested, so a test binary run against a distribution kernel is not
> covered, and mkdirty and the ksm PROT_NONE test then report failures
> instead of skipping:
> 
>     not ok 1 write() failed
>     not ok 5 ptrace write failed
> 
> The first patch adds a probe to vm_util that reports whether such a write
> is permitted.  The permission belongs to the kernel and the calling task,
> not to the mapping, so the probe takes no protection argument: it maps one
> read-only page and writes a byte through /proc/self/mem.  A refused forced
> write copies zero bytes and mem_rw() reports that as -EIO, but any other
> zero-byte remote access reports the same, so -EIO can indicate a refusal
> without proving one.  Only the two decisive results are cached; anything
> else is inconclusive, returns allowed and is not cached, so the test below
> still runs and can fail.
> 
> This is deliberately not a check of errno on the tests' own write: that
> was raised in the April discussion of the mm/config fix, and checking the
> result of the operation under test cannot tell a policy refusal from a
> failure of the operation itself.  The probe isolates the question, and
> the test then either runs unchanged or is skipped at its entry.
> 
> Tested with this series on x86_64 against a kernel built from this base
> whose .config has
> CONFIG_PROC_MEM_FORCE_PTRACE=y, CONFIG_CHECKPOINT_RESTORE=n,
> CONFIG_USERFAULTFD=n, CONFIG_KSM=y:
> 
>   default boot
>     mkdirty              pass:3 skip:3 (2 probe skips, 1 no uffd)
>     ksm_functional_tests pass:8 skip:2 (test_prot_none, 1 no uffd)
> 
>   boot with proc_mem.force_override=always
>     mkdirty              pass:5 skip:1 (no uffd)
>     ksm_functional_tests pass:9 skip:1 (no uffd)
> 
> When the probe causes a skip, the test reports "FOLL_FORCE write got EIO
> (CONFIG_PROC_MEM_ALWAYS_FORCE)", and no other test changes its result.  The
> name is a hint rather than a diagnosis: a kernel booted with
> proc_mem.force_override=never denies the write even when
> CONFIG_PROC_MEM_ALWAYS_FORCE is set.
> 
> Changes in v4:
>  - Extend the skip message to point at CONFIG_PROC_MEM_ALWAYS_FORCE, as Xu
>    Xin suggested.
> 

You sent out a v4 way to fast and created a mess.

-- 
Cheers,

David

