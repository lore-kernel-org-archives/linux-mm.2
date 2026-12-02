Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B43A2606A32C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 19:03:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=YFYoeWuK
Received: by kanga.kvack.org (Postfix)
	id C965A6B0623; Wed,  2 Dec 2026 14:03:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C47E76B0627; Wed,  2 Dec 2026 14:03:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B5C546B063F; Wed,  2 Dec 2026 14:03:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 54B336B0623
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:03:41 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id EB5CE120472
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:03:40 +0000 (UTC)
X-FDA: 85499967000.27.6854193
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id 29D3D1C0012
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:03:39 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=YFYoeWuK;
	spf=pass (imf18.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796238219;
	b=az+WDThNEL52ENNfDN2ECHpw1/MDQKZmOTzuhNxIFO1ehyQWrfD6wLDJ7n//zfsEKIl2xK
	QQRKMbb81VJWHwSXKrYWuNIVqUsHgIU+4Mrc4XpN6go+uXAGwfDJnZFPw+lEiTSVqGxMV9
	UoB8v+OaADtIS6YhXrlpRL3nhmyl0ns=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796238219;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZFTXBHPx6QaLXx+0N3+DB7ZLV0gU2x3zeXbqaOfHhQs=;
	b=0zPnTFfI5fSp/TDI3YE/aN0wxPNab6Vkd8uBPFAFAndFtFoz4msDNanqxBRDFlUbIdvu5D
	XbSFuTQyM1TvdPlzcf9jZ7slhCDy8XrysG8fVcJQ06gd3rtmSA/3gK+BtprlXWTyXOIpSg
	xjCKLftmrdPR7Uxrx3/4yvpex9H0ZRs=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=YFYoeWuK;
	spf=pass (imf18.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 85E5C40BF8;
	Wed,  2 Dec 2026 19:03:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C66F91F00897;
	Wed,  2 Dec 2026 19:03:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796238217;
	bh=ZFTXBHPx6QaLXx+0N3+DB7ZLV0gU2x3zeXbqaOfHhQs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=YFYoeWuKG8SrAw/Z0iJhG5ZROjodT9J1Yhi8Hs2nWH38jmKP+BVRhYD5TWUl08lnT
	 RnCSypoOeHVpdTU6Js4RyIGKt4rwAAXmezUeSbbSrn0p2UwwG/7/TMDQGmpyvBQDwO
	 kUaRoDDKSFKQjxT8tySLPteRJrbsrZ4d/ZxXIDcw=
Date: Wed, 2 Dec 2026 11:03:36 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Vineet Gupta <vineet.gupta@linux.dev>
Cc: dennis@kernel.org, tj@kernel.org, cl@gentwo.org, chris@chrisdown.name,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, bpf@vger.kernel.org,
 ast@kernel.org, andrii@kernel.org, daniel@iogearbox.net, acme@kernel.org,
 yonghong.song@linux.dev, eddyz87@gmail.com, martin.lau@linux.dev,
 nathan@kernel.org, ndesaulniers@google.com, morbo@google.com,
 justinstitt@google.com, llvm@lists.linux.dev
Subject: Re: [PATCH v2] percpu: do not put btf_type_tag on per-cpu variable
 declarations
Message-Id: <20261202110336.89af512bf2a336c18e11556c@linux-foundation.org>
In-Reply-To: <20261117220824.609017-1-vineet.gupta@linux.dev>
References: <20261117220824.609017-1-vineet.gupta@linux.dev>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: gssy45derqsws1k7qgaw9q4xt5c1x699
X-Rspamd-Queue-Id: 29D3D1C0012
X-HE-Tag: 1796238219-78219
X-HE-Meta: U2FsdGVkX18eBVIeSR9nPZJJz9Cr0kw4uf1bBiZb8ohc/pVQPyp6mGDBGRL6Q1+8EL8VT2w996CwNbjhfYWC29cMjfs+avHw7c7PH+K7Bj3bs98HsbSXkdHjpkCNteLgrx2kvnbfu7ItuauD3A6E2Y6y3Z1BdXRWPEsT3C+4hz6fUGf0tqDz+uNHtnKWccZUbLOj1TECzh7f02p38W2H1XUN77buGBU5Niv5eZXXCeuncmpGn7fxYUN2+GCFAGXStDz7jQeTDINvPXlnx4b+olfCNPWvYXF9aatmD3JXn8Lu6DbOed/MO7zOAHqowcxDdYgx0UDgLfgHWIKXduYATt0DAXKXgUYOZh4qt2tVF8BD1yR9lzuTA8idXlIW5eHoAPVn3sWVRSSdfxV5il5fkgwL0hJxgCzbda2YXTM0fV5umFYk3XW+bzzGUUNSy2qtd0U9aRWAsGJIf6lc6htZkwBKiNNwk/y83XJTShD3ZYbhYWagQsk+yR+n+EX8vdx2Ng1n0oDNAin5roVS4AHzcIhhCE1kDQmgcAAIuaXaiC56z2y2S/x7lv9fO2x8kxwN6PaydDFyyptYYwRkMBdczffBsSAKdjoT1jKHZRoWUxb2GhX0OThuVuwscGKl8hG+hl3AZl0O4YMi08ExN4QF2hQRjgKtv0fN7cAwEUjtEWVDekSqZXp+Fze3+iYeCuTNRvY54rb7uo316MM19tLi47HOQVs6xdS0veZUe/GG+IHoLG1+DXV63sNIHPKhNQOyYbI9gXmBCJ0KRjrGshubBXoUWJxx/Or2AWhQUyZIPsTJ0tE3NokcZ9P0OJT5ydQdzT43To9zO48QD6N5JxhR/tlxK/Fn7J8GFKyPRyf8s00fIGXcyE4DS0cz9xyjtw2AaWLFzflThk218/JkumOLmenVpLf7dm6oodncadKDO7TgTzGl48OrCFBfCMiunbKr9m5kRKujI/h0wiXjeU4
 dBo3PDpH
 9G/AtaJjIPa4rGH2PM2nq73Txq0Ukg5xniaShlJgN3kOHnavOEuU25/b/2b6CTK1dT0JkbeotzHISLIAehNTSthAOwaAcqIuG0QLyq2TaVBz0KI0Ss9TNTTfABYoBdbDPo0VhDwBGmcB2GVnvKXOfZZIpVD4Z3fcgGaLREj6PheqXX2gWWnxRHJxYMFz250vfRAL54Adr8Io1DBJ5mWNCeudGVQs60jLsXkybTUuS8C5w7Xkutz0m139eMtD1kk7YTNnlafataENr9256kO+obc+uxvl22zW5NWNLpytq6p1tdAGi58uwCvf0aenSL7JgSSIVZHRIFXIF7OZrdJoe+MMy0+6lZnyjUs9H60DT9eMgZy8cHTA6jchMenPBQcK+34rSI0tEly7bsSh3B79ztRUhMCqGg6SNGcAWx3RN40MhvLXU0hvMK92qA754TJGgRqRFjemFUk8JbSMBonClwesdMHYarNgBnJ5v/Wylar2VWlw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 17 Nov 2026 14:08:24 -0800 Vineet Gupta <vineet.gupta@linux.dev> wrote:

> __percpu carries BTF_TYPE_TAG(percpu), which records that a pointer
> points to per-cpu memory. __PCPU_ATTRS() applies __percpu to the per-cpu
> variable itself, so DECLARE_PER_CPU() and DEFINE_PER_CPU() put the tag in
> declaration specifier position on the variable's own type.
> 
> arch/x86/include/asm/processor.h has
> 
> 	DECLARE_PER_CPU_READ_MOSTLY(struct cpuinfo_x86, cpu_info);
> 
> which an x86 defconfig preprocesses to
> 
> 	extern __seg_gs __attribute__((btf_type_tag("percpu")))
> 	__attribute__((section(".data..percpu" "..read_mostly")))
> 	__typeof__(struct cpuinfo_x86) cpu_info;
> 
> and GCC warns:
> 
> 	processor.h:232:36: warning: ignoring attributes applied to
> 	'struct cpuinfo_x86' after definition [-Wattributes]
> 
> which -Werror turns into a build failure.
> 
> The compiler is right to object to a type tag on the aggregate, and the
> issue is fundamental: every variant of an aggregate shares one DIE, so
> there is nowhere to put it. clang drops it silently and GCC warns.
> 
> The tag is meant to record that a pointer points to per-cpu memory, and
> cpu_info is not a pointer.
> 
> And this gets worse: for a pointer-typed per-cpu variable GCC attaches
> the tag to the pointee, so
> 
> 	static DEFINE_PER_CPU(struct bpf_hrtimer *, hrtimer_running);
> 
> comes out as PTR -> TYPE_TAG 'percpu' -> struct bpf_hrtimer. The truth
> is the other way round: hrtimer_running lives in per-cpu memory and
> points at ordinary memory, while that record says it is an ordinary
> pointer to per-cpu memory. clang emits no tag there at all.
> 
> Add __percpu_var, which skips the btf tag (__percpu under sparse) and
> use it in __PCPU_ATTRS().
>
> ...
>

Sorry, I've been hiding from this patch because I don't understand the
BTF stuff at all :( Would it be more appropriate for a BPF person to
handle this?

The patch does address some real problems so I can queue this for some
-next exposure, would prefer not to be the one to upstream it!

otoh, Chris had a good look at the previous version so that and a few
weeks of -next exposure is enough.

