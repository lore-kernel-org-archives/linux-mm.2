Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 845AA606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:34:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+RuzjjH
Received: by kanga.kvack.org (Postfix)
	id A3DB36B05B5; Fri,  4 Dec 2026 07:34:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A15276B05B8; Fri,  4 Dec 2026 07:34:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 954296B05BC; Fri,  4 Dec 2026 07:34:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 69BE16B05B5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:34:28 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id CCF40160391
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:34:27 +0000 (UTC)
X-FDA: 85506243774.16.3058FA9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 29E33180013
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:34:25 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j+RuzjjH;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796387666;
	b=kl/liJMXVHHnT/AjnfZ+iLEIsGs/OidWaqA4HKgniLVwqnFAZFQBdWYdVhVoFt8NibfQ52
	Mdu9sAez7b6jSzoBwnexWhtgrxXj3HnPifKTjZfzs9nCgwg1nlR+kuanGWUxTswdutLthn
	ziATHYY8S5XeviSBsP377kKsoC1dLYM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796387666;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nHJrkUlmBCHq/x8bFYhEAjS7EatZsoXpFqlwpVd1ABY=;
	b=a99F3NwNm6GENweKAerefojphlNjF/LD9GcgNXco4EuJ1Qxyvd6zDicTcob4+y8Hm78F8t
	KGrnUIB7XlHcWlZ4fXrLNCU4zR21gtXEzffCVMSzkomtfwJKRKRP+etSjcoBa+tp+ApCjX
	FvdeU6eOgTEsTFzmF/nbf2eE55rRFl8=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j+RuzjjH;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 95DC444896;
	Fri,  4 Dec 2026 12:34:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1502D1F000CE;
	Fri,  4 Dec 2026 12:34:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796387664;
	bh=nHJrkUlmBCHq/x8bFYhEAjS7EatZsoXpFqlwpVd1ABY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j+RuzjjHncg2Iw0dyuoju2IBCegMCJahOsdJbDjQEQQwGE3fpcp/iCyTmot07k/pY
	 /YGDA8tOv+VymCgIsW4Ra0IT0UQSpHcvRNVvQSS+rqNw3UTNx0EAn2m76KzOJt/mPs
	 BQtGryBgx5XGvETKjLqIvgH4Lw7dIERCUVu6XNPEuI3RNSUkusiI0QbT9k4IbqYdjI
	 wLK0hr3THl3/alMPUoi+Gduh+EHc0bUMZANP6ADruyyVou9c/jS/R5GcB5t7I7m9so
	 Zp3XseS79ba6buuL4wZMlR0ezv5rx5JPMFFU6YJDHJRX5bHNHFm4mPrm8AFWXnPm7B
	 QR78SO6ve787A==
Message-ID: <sashiko-outbox-249809@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] mm/memory: store the PFN of CoW PFNMAP mappings
 in the anon page offset
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Peter
 Zijlstra" <peterz@infradead.org>, "Ingo Molnar" <mingo@redhat.com>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, "Namhyung Kim" <namhyung@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Alexander Shishkin" <alexander.shishkin@linux.intel.com>, "Jiri
 Olsa" <jolsa@kernel.org>, "Ian Rogers" <irogers@google.com>, "Adrian Hunter" <adrian.hunter@intel.com>, "James
 Clark" <james.clark@linaro.org>, "Masami Hiramatsu" <mhiramat@kernel.org>, "Oleg
 Nesterov" <oleg@redhat.com>, "Andrii Nakryiko" <andrii@kernel.org>, "Nicolas
 Pitre" <nico@fluxnic.net>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Pedro Falcato" <pfalcato@suse.de>, "Jann
 Horn" <jannh@google.com>, "Jan Kara" <jack@suse.cz>, "Stephen Smalley" <stephen.smalley.work@gmail.com>, "Paul
 Moore" <paul@paul-moore.com>
Cc: "Chris Mason" <mason@kernel.org>, linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, linux-mm@kvack.org, selinux@vger.kernel.org
In-Reply-To: <20261203-cow_pfnmap_pgoff-v2-2-2e06735c100d@kernel.org>
References: <20261203-cow_pfnmap_pgoff-v2-0-2e06735c100d@kernel.org>
 <20261203-cow_pfnmap_pgoff-v2-2-2e06735c100d@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 12:34:22 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 29E33180013
X-Rspam-User:
X-Stat-Signature: mn9w9ncopws7u57ic44bnua9usdfd76t
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796387665-650696
X-HE-Meta: U2FsdGVkX19ZFn8qi/pU9Jz+Cz50bMiIhg3wfrxkkHOT+qSOivRrWcIbiJh7uPwUMeK5my64vQxUxjgeC1iYX9YM/ctllJmvJvRncUE/Y+zQdlNQvTAGbI4lqqyiC0bSbmYnwv7qvygJBitHA2iX9JY3nrdK0sQHmD2R+jF3x6+UYLQOGTXiCe5Azv3ZAZ+s1vle/39+gEBeumi8m5I2bGGxt8YOmvyLmyYr0DvOcaWTOilf+F0TnIzm/YL17j7fbIhRRSxbJS+NEucEkgpaS8W32hxucU1WDy8ih2NaeHD0219qiAA8FXTRRH6F1bjTxws72UVNCqHZ8flqswoB1xQzW6vR1uGzsbKSVciYG0vPWDvd/3j2Favkm/SpfTNSMSVnOpU72LGwuyx6Ot/XOhXuaJndS7isAaES6PuYqm16b5X0grKR01rclzOITNbBXQGs+NTRGspwFD1vfcFkJ5lziasbfjCcHrTRotJyvPa0eYE0z1jYzm7KDMs/DEXb1xsdhH8gcYGG/AuLZNnKSrIMhJKa4qH54KszXtclFhXQxVVMJo1Yap90nJZfzXhE0UC10ZN9N9zXtnW5VMKJcGLSpExSsEbuGJQIfCCfYgs0fWEZGMzDclxRuB1HjzWj/w/oVarEF++J2Szxh+EzVG5aaxA3angLtbF3P41w9Xn0d5w6+G6eKO4JmeLJKeNtEhGeP+qRjJDhAbZkHz1gSVl47N6ze8yeNdahJM2Z470v8Kmyx1teiEfvW7nz+oxEcPT+NY7YJ5q6+8zbVxxYXPYJqi9IH3HkX3R3wE0qPS8+MkeLwATDjEWCxteus32a+Q2zDaXsFBdjGBPxYGJyPverca3duYQXhwRGzhFY/f0F1LVqq7KIV5/84pHkrFobT2lJMFsZimSLl7Rv9/f153zRGbNZ/iQ9HtsW5lQ7S3NenE3sdEZH7/yQrDTxGrObsN9p+zuw595XkrKgLUi
 aMc6Yj7i
 Yry1OzWtN8T0L6mBMoAkCEkuawIqFGjtIicHghOEEtI3WBoe01ah+T07iYaSIkMOnDFIcQ60n4X1Hw3Zl46OUZRU/mPcEu81nykq8VIq9L5Vuo2rLGavSjkJyFaHqpwytEkl14FFxBS3pg6ZWcpi2i/N+6wTQVx5hNXxolvQljttFG5IHjSUGXXnGoT+HGu9GPdjNaoHZKChjuhOLaglpqhTo21hf9bT9VOtdd025DiLGejU6cF3oaBKu7DMgz/Xr6iSCuD8vqAVs3tss/m766bwIp0l4lTRExQIOtEUmWag1vCuA89G+ulPMThayu3Yzgeogkbtz9ZIFJhwlJk+tM/94ptrtG8qWaNEygo1YklIUQhtXSJ/SIpdtlqTg6JQOM9KDg9/t3Q7NZHZ0jrrndMNAZr0UrJ/6N3xzcrPsWI646lvotyw4jjiByaDK/mzcC9BbCKk18DkAS+/yzvwAhgdgEpBJWvXKs7jjbZ2KWTRXzksTGY6ThSQ1Ub+ORwtIBM1ZP2aE4dUTVnVH8uaHHFN5C56VsyU7bsNCRqZEYmEBSGfHup9EBLh6aahb49UyjGHzffKnnH7FJ1aLvbiw3G+yUv1G2gx6uhXCq/uNoU2B2RpEihUQ9d4Aa/65DKRnL99Sx/Go9JoHnxP5NiIQ+XW5D44q4onlqwDJbyuNKfL5qxz6RFr9IV3ikXhcmEpt2onHu2o4piBHz+sYRgmoJWinQJua6LUVH3HQcJDTNuVModVoSgmW9pwkGtwXnOAUf+5GvNoCV/lv44xff2AMimZzrpzRPL5iE0ng+g3Q+5bvjNbS8AzABuIzx13Q3ZfhjQGdLdAdxMeCsvU3sXvusFJ4Wrtil2TMX8dNNiCjnoTS05GXLeMs9QnrRFRmK1xMqnamAX60D57Y4Khnhkl9Smn+z0j/rUiANYIO+FM8UN9lWpg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: vma_cow_pfnmap_pfn() calls linear_anon_page_index() when
  vm_ops is NULL
--

commit d7059d46ab28e030b7a6940fa6aec3969604cdc8
Author: David Hildenbrand (Arm) <david@kernel.org>

mm/memory: store the PFN of CoW PFNMAP mappings in the anon page offset

This commit stores the base PFN of CoW VM_PFNMAP mappings in the VMA's
anonymous page offset instead of vma->vm_pgoff, avoiding leaking physical
addresses to user space.  It updates __vm_normal_page() and
remap_pfn_range() accordingly, and keeps copy_vma() from resetting the
anonymous page offset on non-mm-managed VMAs.

> diff --git a/mm/memory.c b/mm/memory.c
> index 90fc7c3951247..d11074b461e14 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -649,6 +649,30 @@ static void print_bad_pte(struct vm_area_struct *vma=
, unsigned long addr,
[ ... ]
> +static inline unsigned long vma_cow_pfnmap_pfn(const struct vm_area_stru=
ct *vma,
> +		unsigned long addr)
> +{
> +	VM_WARN_ON_ONCE(!vma_test(vma, VMA_PFNMAP_BIT));
> +	VM_WARN_ON_ONCE(!vma_is_cow_mapping(vma));
> +
> +	return linear_anon_page_index(vma, addr);
> +}

[Severity: Low]
Can linear_anon_page_index() trigger a spurious VM_WARN_ON_ONCE() here when
vma->vm_ops is temporarily NULL during an in-flight f_op->mmap() failure?

Legacy f_op->mmap() paths like drm_gem_shmem_mmap() clear vma->vm_ops on
imported dma-bufs and call dma_buf_mmap() -> system_heap_mmap() ->
remap_pfn_range().  If remap_pfn_range_notrack() fails partway through a
CoW mapping, zap_vma_range() runs before mmap_file() sets vma_dummy_vm_ops.

On architectures without CONFIG_ARCH_HAS_PTE_SPECIAL and with
CONFIG_DEBUG_VM enabled, zap_vma_range() reaches vma_cow_pfnmap_pfn() while
vma_is_anonymous(vma) is still true and anon_pgoff (the PFN) differs from
linear_page_index(vma, addr), firing the warning in linear_anon_page_index(=
).

Since vma_cow_pfnmap_pfn() already asserts vma_is_cow_mapping(vma), calling
__linear_anon_page_index(vma, addr) directly would avoid this warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-cow_pfnmap=
_pgoff-v2-0-2e06735c100d@kernel.org?part=3D2

