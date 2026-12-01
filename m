Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E3D7D606A32A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:23:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C9A+c5D6
Received: by kanga.kvack.org (Postfix)
	id ABD886B05E7; Tue,  1 Dec 2026 11:23:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A46D86B05E8; Tue,  1 Dec 2026 11:23:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8E7D56B0607; Tue,  1 Dec 2026 11:23:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 253EB6B05E7
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:23:09 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 9FB1DA0F55
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:23:08 +0000 (UTC)
X-FDA: 85495933656.04.525FE7F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id CD81D40002
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:23:06 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=C9A+c5D6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796142187;
	b=TB9berWKTXPYvoPfUd7eVQ13dW8lhIIBBPiMvJgy5DKB0hrxsNQoRLxWkGKT/WPb8LuY7h
	qmPGLJZ3J26sc3uBSwPx2RL4CbASUBUvOjIce+gKuZyOAv0U4x0HBkl8XbBai6opTNVCnq
	Z82j5VJDEoDir+x54l3JVTnn3G7G7o0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796142187;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=niOb7Gu+ZuG3u19npSovUHw9NtCGxM3bJDA8d9uC4v0=;
	b=ogvbw/1SHVdBtxD3ZnfRyv7iTSLg3WXtc5ljkG2t9qbGZloSQdsdnwF79Y/a3hMA/sdvOW
	v1POh5K1STDYX4BfW/4/6Dr3WYzgSrVOAesn5iezLjpeQMgWDIVmgcatNdK2wOXm9ySfCd
	gFppLV8a5fWjv18abfu3tH9LyHK+oTQ=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=C9A+c5D6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 20AC640C03;
	Tue,  1 Dec 2026 16:23:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04EF81F000C1;
	Tue,  1 Dec 2026 16:23:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796142185;
	bh=niOb7Gu+ZuG3u19npSovUHw9NtCGxM3bJDA8d9uC4v0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=C9A+c5D6Rt69zxu3S8YMUO9s3Kcq7KC1wIqTkURjnh5Z6aBv8ahhMZMWWg52cm7Q5
	 dtxQHDeNF6kyd/038PYRKcHthwxDBQgKpTXWjtzm/SF+wdWRvMC/PY2kpToerltuRK
	 zd35S5Uc/jQJ4C1tpMJQ6rvT9LuB8IPJUv4ARATu8sB2J/v2GvSdnZ+eytHAh3c5nJ
	 CfueXrN63DRgNr7hX5qL0QaNLNez8zSO4GPSWhL2zshBk/DkqVnULRt157pXSSfngc
	 ioi95pf8uVJ2czNs6nZjApCe65kfM8Vnfrkb1Cvxd4Zq0Bbx3gTVDHNNOtTALhhqMG
	 5XsThUGIohwbQ==
Message-ID: <b8bba70e-f60a-4cba-8fac-61b1e39417ca@kernel.org>
Date: Tue, 1 Dec 2026 17:23:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/3] selftests/mm: skip the mkdirty ptrace write tests
 without FOLL_FORCE
To: Nikolai Dokutovich <ndokutovich@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261130173950.41003-1-ndokutovich@gmail.com>
 <20261130173950.41003-3-ndokutovich@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261130173950.41003-3-ndokutovich@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: CD81D40002
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: b4gdiyaftqimd1e5ihkyr35u45trqxjk
X-HE-Tag: 1796142186-92508
X-HE-Meta: U2FsdGVkX18eF7V2lPGK/3qRfqE4aGCu8M/ADrsuH7pof1YLIbUyj1F0UNPBJ7Y0YnonumTG0v9uTHHUB7voLiUnXMNAL2qN4eedzzGs51rPtAT2EyooouXQ9zqF0mUmVH7+5LUAMMF3tUlJiTf7HD9zapDBGqvCqlIKhzpxaSlhWpMCoDmQoGiPUfWqGEVG6XKLdi+tbEQ+n2+4KtwaGaENOdWj3bTxh1ns6jQlzkQGZvhUze7PlDEqtKNg3OVbxnNmGtm65rGBcNvpUiObsg34s0K807AVRYf8L6PQkRTBvMypjuMUtfHLSyXJRYXe66rA6p855VvmqjlCxoCt8FxkQTyvQmTpB3rS1fhpwzCXNX1HHSw9gYprH2qXXPCsY4bsd1WfO+pys5VbI03At++asgheuKXpdu8xIaRj3ryASOdjwv+2bdcT47IQ77TTHiOLJRsTeYDsjj88cIjt9E8XvtmKdFrHtxL+ti922+6EbcuXJeL/gtwYFaN5LBI6ZcoHTkISohdIpuYRu7m0KohgCTWTB54JTnU8i1u4cClNj4LTFNhSb1uQguryPrn5sruT7NY9hZPMRPgbv/kLE2/SCoOYo7Umz2SzhZGImdyk82KbDl0jM47/YLEJF7GjjtXvq8eh+aWO9Qx+N0PYO7l5tk1JJaSZqNsv6G+pApAINvw7xJHvRrk4J+Es/oSfDo90ifWwGSGqR7+oBUwmmBKVYqvRrZms2HxQEGtyFq3sj4ccfdp3uNQ526lHZYt8qRsaJjEEODsC4xrx/0+sK+DqsUgoVZmAwD2Qz2bbvxhdNEbrA3pzHUlq4dyg8vBlE4HCLhbd79fdUWjV/AuUEndKRIWBQcBAjlQIEK5qjjgxGR/jAuPxKYjns6jUKPUxyOuUqURVEVK+G73aIS+HeamwAbH6nLffQKUK8DhBXe9ECLIrvMr3Dd4zyNsq9i91FhJtYOaeW2SOBka7Qc2
 1T/kdcq2
 x5PlrgtUTJmo8o4CidoaXf4Y20YynsMwnIwpHK7vJRTXq8df2gF7gxO28svs3UCIK6j0wePefMld+GQzA7WGVNo6uXJo8U0j96qFeG58XPvTSrg4gav1bkxLWHJHYuK2i1b4AUXVUHtKc1ytR/g913laDd0Bz1yYXmngQUpToWk2FiuKqkcoxgUHJS7PZYn/4k8c3AboYc9kIhgpAAHpoB5iEhCnmNCO9nScXu+e9gA0tyqqBb2Ba6dEGdG4qgrVVLzDy1lP3gkBgcT4hwpmWk6o5fkTxiVxySZyp4QJwaYJF/4nu4s6ImAJ8EK28wNH1aryzCYMSYYN0bu5QPMX9DgEwC64vprx8oAvS9scmhwWWTCpxoo7iTzJX7qItbiu1FfHO4UPb0S5EG2XZpzX4FZrVi5MAaFGnKzNS+Qxk0MVrn/iGWTxzelUS3xfGgxvmHAgaE4GslwLcWZtcA2P7/bL4jn/trlC0ZoPsWgtMYTcFDde/O4q9DlqV7KPUdLf32ewzxx/BxOF1yymLuCCkfl9+rPEEp6shePRLuEd+gFQkeEDoVxvB6tuHrA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 18:39, Nikolai Dokutovich wrote:
> mkdirty writes through /proc/self/mem into read-only PTEs and expects the
> kernel to force the write.  Under the default CONFIG_PROC_MEM_FORCE_PTRACE
> policy that is only allowed when the writing task is tracing the target
> task, which is not the case here, so the setup write fails and the test
> reports a failure instead of skipping:
> 
>     not ok 1 write() failed
> 
> Check the permission at the entry of the two ptrace write tests and skip
> them when it is denied.  A kernel built with
> CONFIG_PROC_MEM_ALWAYS_FORCE or booted with proc_mem.force_override=always
> still runs them for real, so a genuine failure is still reported.
> 
> Commit a3907a3169d0 ("selftests/mm: specify requirement for
> PROC_MEM_ALWAYS_FORCE=y") asks for CONFIG_PROC_MEM_ALWAYS_FORCE=y in
> mm/config, which applies once that fragment is merged into the kernel
> configuration; this skip additionally keeps an installed binary from
> failing on a kernel that was not built that way.
> 
> The remaining subtests do not depend on the forced write and keep running.
> 
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
>  tools/testing/selftests/mm/mkdirty.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/tools/testing/selftests/mm/mkdirty.c b/tools/testing/selftests/mm/mkdirty.c
> index 68dd447a5454..333d450d4ff3 100644
> --- a/tools/testing/selftests/mm/mkdirty.c
> +++ b/tools/testing/selftests/mm/mkdirty.c
> @@ -91,6 +91,11 @@ static void test_ptrace_write(void)
>  
>  	ksft_print_msg("[INFO] PTRACE write access\n");
>  
> +	if (!proc_mem_force_write_allowed()) {
> +		ksft_test_result_skip("FOLL_FORCE write probe returned EIO\n");

"FOLL_FORCE write not available\n"

Same below.

-- 
Cheers,

David

