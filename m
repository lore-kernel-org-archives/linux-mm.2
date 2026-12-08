Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6171F606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 23:18:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jR+7LMex
Received: by kanga.kvack.org (Postfix)
	id 6631F6B05B5; Tue,  8 Dec 2026 18:18:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 63AF06B05B7; Tue,  8 Dec 2026 18:18:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 551566B05B8; Tue,  8 Dec 2026 18:18:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3741F6B05B5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:18:28 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id CF4011C30A4
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:18:27 +0000 (UTC)
X-FDA: 85522381854.18.44CEDA7
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	by imf08.hostedemail.com (Postfix) with ESMTP id D881616000A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:18:25 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=jR+7LMex;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf08.hostedemail.com: domain of ryabinin.a.a@gmail.com designates 74.125.224.51 as permitted sender) smtp.mailfrom=ryabinin.a.a@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796771906;
	b=k08EUON1SjRn091ApSyBbx+AJT+lS1Hfuyf+hbYRgWaGg3B0neVoolB7q8NpdZ4NnNuMsf
	4o+IIzVpV17aGVomP85Kme15rWLjav8RNEadq8F1dXhnRG2ITnc0ivxpcLmTptxcHEmsdV
	B0MiQXxjMJlAGIrJIZ6Cy2nT3ngZnYo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796771906;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0h+Zez4NzbdhfZC5aaYAdXwbANk7YA7FyIaVnUzh32U=;
	b=PiqPP6pVEQ4N0w8SuifTimqkItf2uDNqmvXbFB/N1q7wOOsfcu0BzpX80Xj2QHeQZ0hM6q
	1+82XxCsOwg3gCihhl5eVWmqsM2EtBp5rM3bMD5YjeAJ38yNK3HUKjDINAJ80jYo30Aibr
	jNSIcgNIuJmlc9w7YzdMQ8rvEWHzS4I=
ARC-Authentication-Results: i=2;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=jR+7LMex;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf08.hostedemail.com: domain of ryabinin.a.a@gmail.com designates 74.125.224.51 as permitted sender) smtp.mailfrom=ryabinin.a.a@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67e722a6200so51090d50.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 15:18:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796771905; cv=none;
        d=google.com; s=arc-20260327;
        b=mZMjT38EX0+3NHkrSJ1MskquQmP8s/4DZrrRfOd2lUdZifV18fham4+wQ3nOApmBVd
         oPaySAOYQdMM3vRdO04DUVHgJXS31HqxbzznOGna6Frm0P80/mGxr/qoNfDWj+MrTUYj
         x03Q3OapwqbFgm51z2MBlcSfehmxjbqrzJ8MGFbSWeSbzqAiQFJmXGpJ+WL4KjUQ3E+r
         BNiIrbZcoYlri4Gt5IlOCYw3cu6zMcs1WnA5z+pE1l2rpa7jKSXBsLe0h5jTR60v/woB
         uzhBY/Qg1Fv3SIAxkryTqmjvE8v+reezQjoauABm7wFyJgWknroYMkuzfSo1UNd1Lt47
         K0Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=0h+Zez4NzbdhfZC5aaYAdXwbANk7YA7FyIaVnUzh32U=;
        fh=kb2WKaHGNdsjdRNEK9NH7/N+p9kLL/FAsjfolJZ78jo=;
        b=EhPzeYGGT+UXTUYW23Kl3P7uhKLfPgdLVAXsfZCsidS6MLR2WXuSXIu/uNmvzpzLfR
         AYoNUTXc5DHvRXgvmM2sA30nDnIesgqH0I8More0oyEZvur+zw0jHMTQf6Tmus8Du9Eq
         y/94e3tCIQc2KmBPiBKLfqqO82rGDQ9zrs7C2mzjuqxeLZgzfVje2iX621QIjKiaI2YI
         dPj/jE8cuFUeoVO/rYNvDIZRtjOrq4OFO+aZjykNjUigqmxw/pHMtzwY2DlT51u9/eiy
         nlIvv5aqxc5Se7jmje4nZvi0oPFJUMfDKaJpcrdR6wqkA/nWSs8CKVjZbBLYY9H741SS
         DjFQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796771905; x=1797376705; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0h+Zez4NzbdhfZC5aaYAdXwbANk7YA7FyIaVnUzh32U=;
        b=jR+7LMexyEPZkW81yqEGQE++UkWGxYMcKtB4FDqt/91W/Ql9KQVDx8z1Q5UNvwQJlN
         EtywDxYEXvDTVRJjgXSYZ+0pvKyyJNq7nCvgRPGBcjv4aaMZwJYBa5M0qtV5oCRYJZsY
         wwH8T2rvYojqH8rk2kKWuYsX32cXyNX5AincmpJScLI6Q2FjI4gprsday7ZLd3u3zn1c
         geI+B5F6ahV3zpi9ziK3CedNasCllblA97ZaV+UxmCPQqvlOSynf56IvPpQMjbitKmPk
         uksEfEI06LITIiJu2Pg35flhS6JnGky+bExzfTRQs8he+ty0+XkM2jCX7xmUbYi6G+OC
         HZKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771905; x=1797376705;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0h+Zez4NzbdhfZC5aaYAdXwbANk7YA7FyIaVnUzh32U=;
        b=UcUYHnfjouoQEXzek2qJL235vp9OJyhaYcfSLSvqMBc1ygSdY4aU4v1qeoJkStodC6
         3f6KFO4dsXsdr3MLaDbrQ1bf7sulVe6WNVbnozNyA5AQnWHmw2iJNW3xoXjaC2dDHJbW
         uENlc0A4tDqrs9fhQYsO780faKqb41VRJG9/mW4RxOzrpufOG3X1fRrXx0ebAqSHnKPV
         4UqpV6ex2gOnLmI25/VHn54J8vpWHqZUfdMGx9jFNmh+5DokAllWUfyx88JuUxWXQXZ1
         pLOjZZaPp2/oHS2eyhxQXhxTrSL5s4GOCXtlZuDK6v69MlcMM+AnZqjDy/TA97HycvKb
         qR9w==
X-Forwarded-Encrypted: i=1; AL+hErE76HSVC+9zg4GUzafhadD7EtYWfFhOyzJSerKL4WgopHj5LhSFOu86PbuhQbJMvLmJht22IRyJEA==@kvack.org
X-Gm-Message-State: AB4q+uEDL3HCPXNS0ssAwX/rs0UXCVpZhMynxXynV9/t22RMYmGP6Cmp
	IoafcMxSPHmBosLIYWAksabWAvrU/BCSfN1+BmSIMDjrSG1tbIUNKuEwyEHEuTo20+QYgcVUrBL
	uOIucbJmGwQ1qE/usv130aXisQgxWzng=
X-Gm-Gg: AZFdTZdBxpcsv3ucqFGIfMQONcV0dfsby5UzurzmgalkU+7d1Ap4lr2F63gQBukcSDo
	OoKrd0a9yzvdhAZkLD/EvFn+yXDR8WPPG2a+GcBKT29S2id63p1vakfQw3MohIYGCO4h6kQvGVA
	mugHHh3FVEXKmSD8ihVrl8AJIbMeGQXCEoAbojLDiU4ptT6Iz93idQLNNVX3Vqd9BG0wlQBA7/D
	27znlXWueHntBE1//0jHSDnUdGoXFk8pVu+8HRgfK/UFYT3VymKPeQkYWic3DUz6GIPCEphcRVo
	NCl6qe27z6fD7ZMtWEwa8zxBHPChNxIolXeBP7MJbRWIJeOy1XqcdVu/jrHvGw8htPYEPPDy2e1
	84K+BdH3r0E4sKNvJraYoz27ZtN8oe7OnQJkZ
X-Received: by 2002:a05:690e:1186:b0:67c:f0d:82e1 with SMTP id
 956f58d0204a3-6802d96dd96mr588522d50.2.1796771904935; Tue, 08 Dec 2026
 15:18:24 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 15:18:23 -0800
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261203191148.331955-1-jeffxu@chromium.org>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org>
 <7ed1f755-5759-4b5b-ae00-a814f16b7903@kernel.org> <20261124195455.164425-1-jeffxu@chromium.org>
 <CAPAsAGwQ7n1jDjtpfwNsphmBGs349XuQKbu+WQ2V4VUcM7ae5A@mail.gmail.com> <20261203191148.331955-1-jeffxu@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 8 Dec 2026 15:18:23 -0800
X-Gm-Features: Aa3M54rgXZqU3r1vnCrzkbIXyTbw1_U3lJQuBL0evADN8uNMTIFPgVuqEJZMkK8
Message-ID: <CAPAsAGym1iLFMyBw=RMvdTOa3qUYrf9spYB=1uvL+LUHa9PT2A@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
To: Jeff Xu <jeffxu@chromium.org>
Cc: David Hildenbrand <david@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Alexander Potapenko <glider@google.com>, Andrey Konovalov <andreyknvl@gmail.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Marco Elver <elver@google.com>, Boris Brezillon <boris.brezillon@collabora.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Chia-I Wu <olvaffe@gmail.com>, Dev Jain <dev.jain@arm.com>, 
	Ian Rickards <ian.rickards@arm.com>, Jann Horn <jannh@google.com>, 
	Jeff Vander Stoep <jeffv@google.com>, Jeff Xu <jeffxu@google.com>, Kees Cook <kees@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Collingbourne <peter@pcc.me.uk>, 
	=?UTF-8?Q?Pierre=2DCl=C3=A9ment_Tosi?= <ptosi@google.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, Tomasz Figa <tfiga@chromium.org>, Will Deacon <will@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	Miklos Szeredi <miklos@szeredi.hu>, Baoquan He <baoquan.he@linux.dev>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Allison Henderson <achender@kernel.org>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, linux-mm@kvack.org, kasan-dev@googlegroups.com, 
	linux-arm-kernel@lists.infradead.org, linux-fsdevel@vger.kernel.org, 
	fuse-devel@lists.linux.dev, kexec@lists.infradead.org, netdev@vger.kernel.org, 
	linux-rdma@vger.kernel.org, rds-devel@oss.oracle.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: D881616000A
X-Rspam-User:
X-Stat-Signature: wfu6bautz46ojnps54k9rd9zxxx7mjqb
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796771905-411028
X-HE-Meta: U2FsdGVkX18HZ3sZkA903nP0/L+qWFvkDN6YVeZEsgzXieMsRxDgoETV8Z4XJzEU9YFMFSP15C0J7euQAIrFuzj8efc9PxsG3QaxJCX9dpkMTtFLag0kgMhFKf6Z+lUmQ+6eCP64aF6OmeH/NUiKQhZ/lsqAUk5x43foWELNN5OjZ0yELXKjKCa31j2256+cSk0unaRDLphjPETjuz/6w2K0SN5jAvkRSbWtKWbQJGae/zPhrFY3NO1ItGEwlK6vXUOWWe8omrJCXO5mnxdZE+UQ5L1wph5tsUFbakKtzLHQUEZj5BE6PozCY7d0oOgvcnEpXdhvkkcF1Wm8eVsJpxLPFuX+r4TEkDVPEviiGW/8mw+GAhm98Enz7Rce8NZC2xhQNfC+vj1Q7mIUER11LRr9PX+cxSv+4+53QRYJsqzZABZRF9FF8cHinzCZA/yTGbdQ+Wr2kiqB090vJhAuzi2XNby1XxYP1SA2j/CwseewiPNthnukAYjcgb47MHgrKluRjfAoZYVbVqochqcgD3hqmy5wU8wIYrMOz5ODK+CZtwY6DqkKza1m57o8MB5q6MWr7vpUvOKOL1ph90DXh9m96+b4kQJvRbbCj1mIppeLgzleEw8TCAseEWybVMbuVrc+MwEHtqpy7naY19fiplyM0eGHO5W79n5Wf9/tpTe4anFWh/kbWSc991EbRjZT9mp/pmzdDtXPhIbpkT/3VM1W9/WV8f24V3C4sV6H3Lpn0dtn8VAM4aWH6dDrv7sCKVrryzE1IgOpj5YShyCvg6HsfOJza3ky0DLHuEkP4L4xQtpa3c6tlIDTHqblYvEMw2XwQwkIQyL8bq+J3700fVQdTxLkKQrGQNRl6mgw1lHQiZCHXpgODXWcNCvBAruquTCFsh5rvQlGDfYWlKJdw0GH7JrYBULTRQZPuUoJaRuC/9RhAgm50CvvM5i4+RabWY8knBnyoZCONrfrLw6
 SfY4xGui
 ySBUCiARuKCgHyYEs0HbElt8xDD7fvCuQl+7WnU4DMbIVPVNOa/aYsJUn2y5kkIzNBNcqkCGZUepbFzfCQUf4mA1loJhLhHqS5CEdu7+KjT3MLswBPH6ty6ebRUvY84ETg8JB4insSxpTaVYfYE6DyecsxEYNJ/hZhFpR24yh1KxTDIog0lHW2g5q2f9K5OKFtBII/R6/Pt5cDI+nhfB9r5TMY7fo/qTHK6oCndMT4RBSGZMunXkYCGmS1dPmTsKDtqYXK2k0L3+yV0vEQOIje6ae/5uzbLIgnIlN4RzIB4LOcbOMdcmLGJJMv1XfGAsDreWZXBszDHg1AoDr5TJr6W826/VqHF6deZaWSc16uRpYVbqSOGxJUWTmj1G8mGNbU2jxjxBNNPRICV054CPNf4Dl7CWLamvz9nmm0q9eZsi3RJ4Ahxp82K5m2k+wqbLqYXClpm1oeGO9jvOgPD2ucA1kCid83qCUYgCxQRXjlp/Pazca4g79T08YPtR2xoSClLZpPBjXwZKnWRnDtj2+7WgaRkwxidME5RpPoRmhSwRnJV6ugkXx/IRtZVIlLFlByb6zvrki57u+1tK8Za+ZJy3nfZ1l53fjp9/MboWN2W54rsGqaOrMooM6OqS+iZBi3ZpLjwipIKm0UWdul48n2KkbddMvRkVp+w1U1OsygVd9C5BwFwF4Kn8y8T993L2vacjf6fqV9YHh+4tYCi03o93hRwTvLPVSaMUsQuLcrZlv6ajf79CHsu116k6bLz1oAT+bARuZmBr8rDjFSv/QP8XDyA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Jeff Xu <jeffxu@chromium.org> writes:

> On Tue, Dec 01, 2026 at 12:55:53PM -0600, Andrey Ryabinin wrote:
>> Jeff Xu <jeffxu@chromium.org> writes:
>>
>> > /*
>> >  * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
>> >  * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
>> >  * free. These pages are meant for userspace data (e.g. anonymous and page
>> >  * cache pages, DMA-BUF, GPU/DRM buffers) rather than kernel data structures,
>> >  * and tagging every granule on allocation and free is expensive.
>>
>> I think the comment should say that pages which user space
>> can map with PROT_MTE must not have a KASAN tag, and that __GFP_SKIP_KASAN
>> is what guarantees it for these allocations.
>
> Makes sense. How does this updated comment look for v3?
>
> /*
>  * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
>  * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
>  * free. Pages that userspace can map with PROT_MTE (such as anonymous,
>  * shmem, and HugeTLB pages) must not carry an in-kernel KASAN tag,
>  * otherwise userspace tags will mismatch page->flags and cause KASAN false
>  * positives; __GFP_SKIP_KASAN guarantees the match-all tag (0xff) for these
>  * allocations. Skipping tagging also avoids expensive per-granule MTE
>  * tagging on large userspace buffers (e.g. DMA-BUF and GPU/DRM buffers).

I'm not sure that the last sentence here is needed. It's rather obvious that
without KASAN it's faster. Otherwise looks good to me.

>  * Security impact: under CONFIG_KASAN_HW_TAGS, kernel accesses to these
>  * pages via page_address() or kmap_local_page() use the match-all tag
>  * (0xff) and lose HW_TAGS out-of-bounds and use-after-free detection.
>  * Callers that store kernel data structures in these pages should not use
>  * GFP_HIGHUSER. Generic and SW_TAGS KASAN are unaffected.
>  */
>
> Thanks,
> Jeff

