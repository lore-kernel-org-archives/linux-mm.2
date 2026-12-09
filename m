Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 57F76606A335
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 17:17:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YQMm0KNc
Received: by kanga.kvack.org (Postfix)
	id 7EDEE6B05B5; Wed,  9 Dec 2026 12:17:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7C6306B05BF; Wed,  9 Dec 2026 12:17:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 703456B05C0; Wed,  9 Dec 2026 12:17:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 480626B05B5
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:17:38 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id DC5E9A7FB0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:17:37 +0000 (UTC)
X-FDA: 85525101354.05.4C0FACC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 49B93180012
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:17:36 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YQMm0KNc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796836656;
	b=s5BO5nEv1FILwoENWRG1zPrQQskCzDwK59cmFYRVY1DhLClD+VeHIg3LPYjZr/tvJbqd9r
	Qad0Vg5kiGmQYJCeSwshfiFp8LpqjeMy+AZdOjC8BfKSSHC4bGSvDAI4jitVPSI1IZ/hl2
	TpYMywwWG83BtO7NZ/tQ4FHk0N/w0iQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796836656;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6IHCdjTs7Rx8nFuqDnxt9BvDlmyETU0RW+MMLaAuaFQ=;
	b=7dhWyKnojzItvxa0ZtcHaUSBBFW7VF/KaLZlSMHTejFevIfTcWqmN1Ci2B2fSpUjBMDZZS
	p+b4Nf3AgSWuKsMzOsXfbmIAIkJSjC2Q+J95b5Bv3lgxhJU1K8BXEXsu42MncJlE8Wx96U
	6IOtrzAKPLoZhSG9O8TiGD/ljvuzaRE=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YQMm0KNc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 94CBE62245;
	Wed,  9 Dec 2026 17:17:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8423B1F00A04;
	Wed,  9 Dec 2026 17:17:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836655;
	bh=6IHCdjTs7Rx8nFuqDnxt9BvDlmyETU0RW+MMLaAuaFQ=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=YQMm0KNc+uvH5FvkqCCaE3bJeqznxph5+9PIlrzmWcOYhtKQqVta9XCji3jMi4dFD
	 YcFgYwvvVg8XTIt5KYXUoH//Eepel2JmTLc5iWpoLmJnFxADX9YtWya7niXXzVap8Q
	 bNQDGDkL1UX/9LMK85LdstXq1lucw8sedf20DO9LM9rwm0mOvWClBPxqsF7MKFZgny
	 /D7zKlrHfzp0WAEXkFhPh+OqZWJDY31lv3LQEl2HiyH/kZC7bI5oOR+kzo3mPQJT3g
	 aSIFjXC/gkWh4R68AxmRbl+Z4+zGtsiJvmhaKZvpZG/kqzZUCzR9JoCZ5VmL2Fp5Mq
	 N+wZlbuQn9ZNg==
Content-Type: multipart/mixed; boundary="===============0761648592483735517=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org>
In-Reply-To: <20261209163830.476066-4-jthoughton@google.com>
References: <20261209163830.476066-4-jthoughton@google.com>
Subject: Re: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when current->mm is NULL
From: bot+bpf-ci@kernel.org
To: jthoughton@google.com,akpm@linux-foundation.org,viro@zeniv.linux.org.uk,arnd@arndb.de
Cc: seanjc@google.com,pbonzini@redhat.com,jmattson@google.com,axboe@kernel.dk,chleroy@kernel.org,david.laight.linux@gmail.com,david@kernel.org,chris@zankel.net,jcmvbkbc@gmail.com,dinguyen@kernel.org,schuster.simon@siemens-energy.com,dsterba@suse.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,kpsingh@kernel.org,matt@bobrowski.net,peterz@infradead.org,mingo@redhat.com,acme@kernel.org,namhyung@kernel.org,rostedt@goodmis.org,mhiramat@kernel.org,linux-mm@kvack.org,linux-fsdevel@vger.kernel.org,linux-block@vger.kernel.org,linux-btrfs@vger.kernel.org,bpf@vger.kernel.org,linux-trace-kernel@vger.kernel.org,linux-perf-users@vger.kernel.org,linux-kernel@vger.kernel.org,kvm@vger.kernel.org,io-uring@vger.kernel.org,jthoughton@google.com,stable@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed,  9 Dec 2026 17:17:34 +0000 (UTC)
X-Stat-Signature: 3prjj55uyxqdhjdmxqxz1ugcq3a8p9b8
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 49B93180012
X-HE-Tag: 1796836656-388164
X-HE-Meta: U2FsdGVkX1/ycA7K0GPtmRLhw8dEG4oxxidLCyy1Az7ydyEXX1uQCVr+SoW3FozinORuatb4gTotr/ZMOjcDtNMhjatDNAonaLPp41ULhR/o8PcNiYrUzs5q2SKRuo6j9ZrEbtispVgj229mD7tK4RHA2r1gDr89lMbYR02W6rf0HMWnEsCL3HJUNd10WVY/ZZJRNHxi3VZggADn5zlB2PkhKdJbdH743xkqEqmH3DH5MeqyIjnd2O52X6TF0Z9y2iAH4yHJOZXm7mc6N85Gz8yCHunSB6+Zz7ezs2rIWM2yLQQMfAjmmfLXEMmBZYCaiuaqFUZAVAP7IqwzskYKBuDsyufLL83eKC650OiBly7lY8Y6TQxDUuhMx+jgBCK62v+y++tgsZyddYzpCkZJ7NrCjiwyvHamNyRTOvjEJ3YBCOIRNBscYDA/5+G5tqQJfQhZ67eo73SGvm6YaixDcR45GPSyG1Tbv+vSGfNQRcn/cu7+4BrfRPi3vGHib6Zya3pwRBhidFgDzldmFsLbApteNHJF7vX8Lj9vI31D7i+bFDxvkksLnYwT00hORlYM6wSQ942yAA4QszaoXRiwqNWyca7Q8bBa4CrgmvBx/4i+4X+0yOpAMiGiTqGYItKzRRQc8s7b/or6yYKhlLVUBlw+xvCN7bE9VptvB5eKdj4rHAeUidZLX8AKoNT8pf1QjLkRhFK6weUKbi6V0ETz1OXF53dPSY58EB3cJSDJvC+XMWOFvtzcKa3lPHLAakb0r9I0ZaO7Q0ktq64fJy7GJGkqgEDVIGYiQStkBo4a/Tv1XnwlWwmWU4+5/iBOpVHbljrB1Xgy6P4DoBa4NXgF5nnSV0cxV0tHy2XcyX9crk9tvUBOyFi2EPuzYLP27PYCkrv2OMFNsaNwMfkiAAqYFyW4kRYCiFS+bMzRwazKeuRRkibk5VWjtL8qdZtOajs0Fvs4r3IalIQSu1MCjSe
 cv84fnaj
 nr/sPYNMMKAClM3BvaZxoUTcHx9o2oqQNVBV2lObK9IQf2f340YNCOoKelypZB9qG/YnvjW8eZHKPQSTEgasBiWoZkO+ehKor0tsX+RaiGGHZAau12AKoOL78VXpGPLwdxHyjpOeOS97S4DOShgjwWDcJRCrM0W462axt0UbQD2wqhsIq5T5xC3Wa7kTGMe47i/fc1rT3srtMyTQ+Cv21XsiZWPJBmlessMiKGs0nnV4DIkAdUSBnA4vJ3VppZ2NtODSSGjm03dp1tdh76edUdsXozkzw7ekziVEQeouxkdkDaZcU+xHzee+AWTGdzspJ0xKuqOYzXIdlDz4yF7oynGqUChfgRQhSUA4nuKcMn8B55sxk+v1JZedJoi1aAPc7lAuKNrdPQthenl92GppnGvtO7Z4l6PC8oMZBeWjwjnmOYigMmkncCP9vLqWUkh9NTPPNXfdA9aciH2Oa7sBVk7FlUguBI/FpQFX3vK+qEPZvjydfEUMYl8JnpFVxHDbggQA8nj7ZO51XDIjoGgpkpjYuHkvc4u4CcJ5Nro7PGK3cZuYP3Frf85QlrF19hFfY+VhpY6Kh0HS5vG0JuYJ6JIZGwNBrISVePi2Q4rQstef5Qa9g78bIvj9LNXyxGmUGGbXV/CT8ejWvuYhiUZXBgQmCbUANbI1Dw4VopICY1U1f141j4M70/V3auY8iSwurHfccmxtGyUCHXc+pWQYt2ZOHBg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0761648592483735517==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Fail sleepable user copy helpers when current->mm is NULL

TL;DR: Behaviour question: with current->mm NULL, bpf_copy_from_user() and the
dynptr variant may now return -EFAULT for zero-length copies instead of 0,
unlike the _str and task variants. Not memory unsafety, but the patch is Cc:
stable.

> diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
> --- a/kernel/bpf/helpers.c
> +++ b/kernel/bpf/helpers.c

[ ... ]

> @@ -664,7 +664,11 @@ const struct bpf_func_proto bpf_event_output_data_proto =  {
>  BPF_CALL_3(bpf_copy_from_user, void *, dst, u32, size,
>  	   const void __user *, user_ptr)
>  {
> -	int ret = copy_from_user(dst, user_ptr, size);
> +	int ret = -EFAULT;
> +
> +	/* Sleepable programs may run without an mm, e.g. on kernel threads. */
> +	if (likely(current->mm))
> +		ret = copy_from_user(dst, user_ptr, size);
>  
>  	if (unlikely(ret)) {
>  		memset(dst, 0, size);

Does this change the result of a zero-length copy when current->mm is NULL?

bpf_copy_from_user_proto declares the size argument as ARG_MEM_SIZE_OR_ZERO,
so the verifier accepts size == 0.  Before this patch, a call such as
bpf_copy_from_user(dst, 0, ptr) from a bpf_wq callback running in a kworker
reached copy_from_user(dst, ptr, 0), which returns 0.  Now ret stays
-EFAULT and the helper returns -EFAULT.

The dynptr path behaves the same way:

kernel/trace/bpf_trace.c:copy_user_data_sleepable() {
    if (!tsk) { /* Read from the current task */
        if (unlikely(!current->mm))
            return -EFAULT;
    ...
}

so bpf_copy_from_user_dynptr(dptr, off, 0, ptr) now returns -EFAULT without
an mm, even though bpf_dynptr_slice_rdwr(dptr, off, NULL, 0) hands back a
slice and the copy size is 0.

The zero-length result now depends on which variant is called:

- bpf_copy_from_user_str() checks "if (unlikely(!dst__sz)) return 0;"
  before the new mm check.
- copy_user_str_sleepable() checks "if (unlikely(size == 0)) return 0;"
  before its new branch.
- bpf_copy_from_user_task() returns 0 for !size before it looks at the mm.
- The tsk branch of copy_user_data_sleepable() returns 0 for size 0
  without an mm, because access_process_vm() returns 0, which equals
  size.

This is an edge-case change in the return value, not memory unsafety, but
the patch is Cc: stable.  Would it make sense to do the size == 0 early
return before the mm check in these two places?  That would keep the old
result for them, and it would also avoid the warning that the later uaccess
patch in this series would trigger if a zero-length copy reached
copy_from_user() without an mm:

ba06d4e01a1a ("uaccess: Refuse and warn on user copies when current->mm is NULL")

No later commit in the range 322f85d41002..1efb8e5831e0 changes this.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/48354561412
--===============0761648592483735517==--

