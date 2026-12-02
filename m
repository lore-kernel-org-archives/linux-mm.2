Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C2CE606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 13:32:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UKNm+0ko
Received: by kanga.kvack.org (Postfix)
	id 36C036B05C9; Wed,  2 Dec 2026 08:32:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2CEB26B05CA; Wed,  2 Dec 2026 08:32:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1BD546B05CB; Wed,  2 Dec 2026 08:32:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DE9256B05C9
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:32:12 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 2E9CF80309
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:32:12 +0000 (UTC)
X-FDA: 85499131704.11.5A3E1A4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 4F982180011
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:32:10 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UKNm+0ko;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796218330;
	b=f1fB/hOSH65GaFmyeWzoGh6jBMqUhcBQbIMnJ2uqE/c+MYQy9hKKOe7tQzzRsMaz3sfWOM
	sl6pjplPH+j5l1tRWnxBMlc/kGFhsq3bfXvrEkezUl3FDi10ZOfDPLndU8hK0n8ttU/XfJ
	HFv3LiJdg1OTct80NlhR/PU5kK7xTeo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796218330;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1ZckVtxB2F/6KiCAmc7lY4t6qOr76T9BMDMEpdyb7yk=;
	b=QV3bWbwSt1t/Y3SkA0AlV7Wx+c81KxcLXhm0c5RT/WP/VlXxvCjp6Z7dWJzPqSVp3fKnTi
	HK94ueXnBStC/IeggPClZbvXH9cngYr6+hYz+mvCqmDpiuKngb8a2EzPbMQLdRd0pNNGHe
	YiZFw5Et8i1/gQnQl5C+NKzn1ir2mJk=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UKNm+0ko;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C8EC8625C0;
	Wed,  2 Dec 2026 13:32:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C6001F0092C;
	Wed,  2 Dec 2026 13:32:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796218329;
	bh=1ZckVtxB2F/6KiCAmc7lY4t6qOr76T9BMDMEpdyb7yk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=UKNm+0komaAvExvGa8Z7SlqVY85zJufeJHnEO75yKNaiZDjk9lDqzMaDIlH80k/wW
	 bh2yQkjPZ/UE5xCJR5nVMfhAq4ongaKk/TCcZSOR8oIeHaEPad0U46EbQbO/7hkxz2
	 2OJQQYpmN4uixdIVOENb2tXDS8Eselubg8evDin6BSTY4J9Kfez5M/dIv2UuKELD1A
	 p4wd6YkxKdIwLUDnk8M+vpD+hJIE2nRRPTSnlUegjOSPyHQz7gS1+CWztOXZvqb70D
	 2qFDiRSU9GNAYvLrME0Rm08Vm9Ou2YmBtm77vL/nxIk7g0g+D7z8AbAswUCf1lqTpO
	 sie5YxXQ012fA==
Message-ID: <097ad610-8aac-4af3-8d86-f15fd96a59d0@kernel.org>
Date: Wed, 2 Dec 2026 14:32:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/maccess: Check nmi_uaccess_okay() in user nofault
 helpers
To: James Houghton <jthoughton@google.com>,
 "Liam R. Howlett" <liam@infradead.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: stable@vger.kernel.org, Steven Rostedt <rostedt@goodmis.org>,
 Masami Hiramatsu <mhiramat@kernel.org>, Ingo Molnar <mingo@kernel.org>,
 Andrii Nakryiko <andrii@kernel.org>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, linux-mm@kvack.org,
 bpf@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
References: <20261201211926.3463573-1-jthoughton@google.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261201211926.3463573-1-jthoughton@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 4F982180011
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 7kub4behnio6zefo1ubkuqe15xpy5hm1
X-HE-Tag: 1796218330-592823
X-HE-Meta: U2FsdGVkX1+Rlif5C9TXYA7ZF/oxN3Jn06Do3/fjsV13Id+plJnxjFCO1dnjLBQShiNqYjYbN3RNzbu93iNwk2KxTvesxzekezgjbwUxRhXCwMesuCepOZTwBCGRE5nVBeTfarFeLlhcxcrOoibnKN/k2quEJfxeFiZQLwvyq4xKB8NMSR8jvliK6gXHO/dVGwGc5Gy0nZkDpRWH4/j9LjiP852hwhV07kVzsFBMJQ5odzyk1bqtsJwdAlZMDJDzcf6GwBdWyxG3T4MBIkKLYtltdUxIqokSjoJ6SvZbSLNZWi6P+Hp0kJuLtrxypkNqXzHxtmbHX1WuKwFx/B6DsFrW7o14oxi7CmQdC2stTtuxhOoa+QEx+alPHveulAt+VfQX1m0JwN603f71MbhDxc6iTDreIktTBHggenh/P3Axx8eOLemVLTF6AYdugzJ49uaDR1ZloEOb5Wvu5+N9m4BBoGdYikRSvwr/a4K+bRVs5OI+PNnghxct3TMFhZZc/VhhqQ71DdzeK25G/TsRdrOUFJngcn3rrSbJhWkR9Gc5e86f792vDkrqZIBCgE201Kwp3AoDukRd+2RCq2sYzezpc84yK3s0GgzTY5UKAGk4he+Ul5ktLuZ6uoKMee06apU/dKY0YxL0Dy+Poo1dIkJzqnoACf/VsHtOg1tpeASlWiEbqTujOnWBZLnzaCDcjoeKCem36piSWy5Nl5cwTYIKZhvUAh9/oOjfKT/VXZjskOTtWlwfCtLSvBz02VijTzxpN2RXENDKE/2K/1chsxawCcaWLHyVGRxb/14AB0QZoptXUfRF99dr09ZAbspHVq2PWr53qCaN29p4rsYYOHSfbneHZe3SF7i+HsghkJFauqqofUQ7pFVJDBPhSNFak2BrcHJ6raNQeGoj8So4eG6e6AAK0BqOyoJVXzTml1zPLVicuRx5zwuXrDL+d56r0gnf9vwpFSwNfMtM8bS
 ANbrI8XI
 LLOvRuLe1O7VtrxBvShmxnjDZaYbCFI/H9jUvAVR8DaShAr3XTGmcyaR1SmSH/TdRY31pCe54y6cHmlW7NpP17wteANcJlitYnz2AQ3qGgYRR3jK0yWYR6UWzRMoUo7sWQZJPUaa8QwsC/0pRljq3JkVuYUp147jRjpFyI7QLDTIWq8iUKO3frEBGjLKNz+N0fq/SK8KEk9R0apN8kPpEdG1soW/392zWfCuz0IkWsyXV6feEsdBWsxWuW9SYwG4fnKTL8B9VTErCW2SRhS1Zdm46EOjX2FbHf66AE8TXmiJzSo+csSxB9c003xIMdYQL2kUPtAc+rXCOAlD8ENHJUa6DiPwsUIP+8puUMjHIciZhNSzE4uoPVjBeiqXR8kxF9NsTU4GVDDlahZe1JmAgZas2xP+ZcAJYEFsWXmUbQhUVFLxZM4i9NmWPkKLho/mwBEjrrVF0JxtvX5Fx3MD0TQ78d9k+kcDgKAOv/+oZlOuXVi9a6WRb37sq/iWbp/Lr5Pmyd8hU1b72yWRFGsBVY0UBbG7/7y+oDnLOOE+vjVYZ0fOTfmbmNz5sQxYrFmPcT+lUl/KdJ+HakGF0qI3qgH8Gao3VbsgPJ2ntxtEWsigi8xC0elpB7FGWkwQGWTuoIJgb
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 22:19, James Houghton wrote:
> Unlike copy_from_user_nofault(), which checks nmi_uaccess_okay() before
> accessing user memory, copy_to_user_nofault(), strncpy_from_user_nofault(),
> and strnlen_user_nofault() do not.
> 
> On x86, nmi_uaccess_okay() verifies that cpu_tlbstate.loaded_mm matches
> current->mm. Even when current->mm is non-NULL, the active CR3 can point to
> a different address space in several windows:
> 
>  - during context_switch() between switch_mm_irqs_off() and switch_to(),
>  - during kthread_use_mm() between assigning tsk->mm and completing
>    switch_mm_irqs_off(), and
>  - while a temporary mm (such as text_poke_mm or efi_mm) is loaded via
>    use_temporary_mm().
> 
> When an NMI, kprobe, tracepoint, or BPF tracing program invokes
> strncpy_from_user_nofault() or strnlen_user_nofault() (for example via
> bpf_probe_read_user_str() or fetch_store_string_user()) during one of these
> windows, the access proceeds against the wrong page tables. While
> bpf_probe_write_user() already checks nmi_uaccess_okay() itself,
> copy_to_user_nofault() is exported and should provide the same guarantee as
> the rest of the user nofault helpers.
> 
> Check nmi_uaccess_okay() in copy_to_user_nofault(),
> strncpy_from_user_nofault(), and strnlen_user_nofault(), failing with
> -EFAULT (or 0 for strnlen_user_nofault()) if the loaded mm does not match
> current->mm.
> 
> Fixes: 3d7081822f7f ("uaccess: Add non-pagefault user-space read functions")
> Fixes: 1d1585ca0f48 ("uaccess: Add non-pagefault user-space write function")
> Cc: stable@vger.kernel.org
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-5fcfa8c4-b00c-4ee4-95c6-4b24ec497bca
> Signed-off-by: James Houghton <jthoughton@google.com>

Acked-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

