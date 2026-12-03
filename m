Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 73109606A332
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 03:07:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K20g1MGU
Received: by kanga.kvack.org (Postfix)
	id 19B0C6B00EF; Wed,  2 Dec 2026 22:07:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 172486B05B1; Wed,  2 Dec 2026 22:07:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0B0156B05B3; Wed,  2 Dec 2026 22:07:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 93FD26B00EF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:07:24 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id F1C6AA05A9
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:07:23 +0000 (UTC)
X-FDA: 85501185966.24.6B67508
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 0BF574000C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:07:21 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=K20g1MGU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796267242;
	b=u6l+H8t2o2+vYqJ/RGXVYZt/oN7ntsJChsLbH270d2fOSiZGVwmVckELcsjMeFTg3nzRE8
	vI1dFc3hvXKqZ/eyqhHgn/TsYAakySXLZNanfnjLouQmv/9HQ0jiDIKiv0alM9Lb8YvDf7
	KvzqcidnJ0XhKVIREKGeZo4NPo7LGDA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796267242;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KTF7aIrgS8fe36JgTaI4F40zX07VT1L6zqTSX/SyMjI=;
	b=4p5zLsSUX6PeYa6cqudCDQnWx0y+dqokMQ9va+pqNIANKG9avJ2B5dBQl9Xike/4E/+I83
	jf6MEZ71eBNseio3cB1kZi3dvJssOtxKKuytHCY1uPQGJpabU6OavTVamy3lM99Tyb+9eR
	XYGIvDtIvmTSGZP0Unl6m2Jjg0LSCks=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=K20g1MGU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D01704572B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:07:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BBA71F0092F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:07:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267240;
	bh=KTF7aIrgS8fe36JgTaI4F40zX07VT1L6zqTSX/SyMjI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=K20g1MGUuXfK0KooAdhdWTWQHomGMu4il1VX358mFQvClST5JmaDrpTgKMMAZHG6d
	 X/98yq2js/D5tEHt/azv9RJfqC8OLBaCQT2crQZD0OewOVFyFJqRtG50e3lTuRHTa9
	 7UUJ00WnsV9OHk3JQ7B1Wkp872yLMGAm2x8rSHHsfx9AWJWYUlYrpC1Fo9TbPJayty
	 ER+I9afn9Mne4MTukwk8NrtnlpmqEb5zcNm8EWMdfLXTBKM/EwZzEupLFUR8v9mjD0
	 Dj6RsfXw3lzW/uknwsk6DT8ec7zlfxEJm6PvDZGU1D8dAmI35TW7DGqjKnLKj9GfvD
	 gp03Ri/TNJIgw==
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-9495e8ae23aso1118078685a.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 19:07:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGk5EWsomMAZLPEZLicaFGdUF6Bf8ijcbXgQYjfDnwhimSfHBZtH9K0SIix7/4U6/QRAkoz9oHypg==@kvack.org
X-Gm-Message-State: APuU4Z837md1qT34Bt/wDsjQdOVSQQa180cM97/3IIuU81F9wLHOgaCk
	ZWRQNBC0+Ki9BcXi9u8eCAnF/g1TYGcbu02KLPKRiwsxvJbuknq8kI95rOjEfkSE0JG6K9MU1+M
	4GdZ5NeEXeW68/UHcUc7NHo7BaeoUNW4=
X-Received: by 2002:a05:620a:4625:b0:93e:c12c:43fa with SMTP id
 af79cd13be357-949bab78b0bmr7730836685a.71.1796267239922; Wed, 02 Dec 2026
 19:07:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202121419.4026587-1-hanchuanhua@xiaomi.com>
 <CAGsJ_4yayU6ukCS1gp-_dA847KxgpUnw_6BVq2rrgWSgXy9XWg@mail.gmail.com> <CAD0eUraapJF2DqC44g5J5VKuiOph6g2ao4SctWQwyXycL0QyEQ@mail.gmail.com>
In-Reply-To: <CAD0eUraapJF2DqC44g5J5VKuiOph6g2ao4SctWQwyXycL0QyEQ@mail.gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Thu, 3 Dec 2026 11:07:08 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yMmraantFJaQ20A=uJhMQ4Co1b7Wm9oMrm+J3Srzi0BQ@mail.gmail.com>
X-Gm-Features: Aa3M54rtigg3bi7X0Ud7a8zxKEmy3UYV808MorZONE3tNQMehY1r9KTAv2PBgoI
Message-ID: <CAGsJ_4yMmraantFJaQ20A=uJhMQ4Co1b7Wm9oMrm+J3Srzi0BQ@mail.gmail.com>
Subject: Re: [PATCH] mm/mglru: document swappiness for the aging command
To: chuanhua han <hanchuanhua802@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Kairui Song <kasong@tencent.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Baoquan He <baoquan.he@linux.dev>, "Liam R. Howlett" <liam@infradead.org>, linux-doc@vger.kernel.org, 
	linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>, 
	Qi Zheng <qi.zheng@linux.dev>, Randy Dunlap <rdunlap@infradead.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Shuah Khan <skhan@linuxfoundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Chuanhua Han <hanchuanhua@xiaomi.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: dosrcdaxzc6e6wg4yi6ezy5ybzt8gkog
X-Rspamd-Queue-Id: 0BF574000C
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796267241-836896
X-HE-Meta: U2FsdGVkX1/zUOfUodaZ4OgLB0lDiddhD7wocFbJW+hMNqf65ZEDWhS+QaLVq7b9Rj6Eb7TcjDgN3OZwrqYOu085sqQVcTLl6eZl9q8eS43LKf1hHqa2XTjhQ5BPNOI6FFU4rLqGS87M1H//oVxgBXKVaOa6doQclMau1uUei3yYUmz1gObcPFsQmRO2iLVhabqelUkchR4u9jMA4I5uxWoylAUR3eqpsQh07dTG45lzaFmqjHh0Y/Wu1gUGSxADjIsG0GhNoYlYVQAEbYtTaPjwVTo8nDuQefDsK5X4d4P9sZVq0bZmsMsUXfM03zflI+quMlIIXUiAj06e4iNKdYeUSN+O+ze9DCIHNud1lxM6iL6VQDPa347ypVXy1QdzM+7ofbmwP+J07YkH+ewiylMgWGYO3b0AcneRWC9BhOroB1WxU0Y9gVH9FM+Q6N9EL5/SPTycPUSLijJSr3LD6pPyYx2FWCETIRitl5wy60YJiPsHiyAEfTlLJnHN+0EkNI3+t4mBFPVyj49rQAnacOB4yi7ZsK4Z/wBB18KaDXbG79W0F3vbYSmbrLYrfkYIp/N6qIuSYkSUyM0cdiuhqCrJsq97O68FpLoRFfP7YuAQxa5zO6b5JIf3YW7SUtIogO6ceWV0A8qJ4SLVfCnwGeKLxmQYonaLQb281JbTPHe8P2HD7WYzA2BzBWeAykncuMLB4yJytNJ3m1gut3zkVDZTPyStVq/tiln9bfQPsrIAt7Vsu1fYdN4kEqDlaPcP2oTlb9QOX1mzyRpnfFhaXtVkfSE9B5y/dTV0Q5dWY4olMSm1XKGSg2uUZUmrN7jFdB79V3q8WAaxPV3ykE2BSUuoK/nItDTFFt4g74LKVvFiMTaGhSU652aqpDPIEAXZq0dh3onVTr7KDhDdrli78kLSTBcFv2ZHd9R3DIpne1rEtcMhDHLDG9gtWM2g18cO/Vy9wjE8UZOgAN+5c2Q
 /kR8yrdb
 sqMbKAyZDBASysM9MSHO8JKm6P8Os5d5kgfKVGWh7SRtF3T6aCsMnSy1J5yVYr+FCXiWkCd/T6WuQGwKBnXAW1UZv792H3rew5i1DgLmsDKQdpSfHeJt+gP58XN7Mi0CatvIN6ZAmbBmA5dCqD9n+ZHthNcOuVq6lRWhdvMn/9HJWJ/dXmmSv5aH8FJCYosfOOsFq9w2TRwDm/nHs8b2S1+ni7UMCWeZcmd4JaO8ct6UcOLVhEgZeYqDo/nKI0dufIiQl9bq++nIXuziocXJDqyG99P3ZK5wO7ujnYmwy7QpiwSVU4LHBwrdaqr65kgI6Hm4EMIppxnFofI0VU1xcn2AOrMBm2S0w2Azv2QZkzB9wsww9xkwMvoyOmwurJ+hbkheded6iLKWjAni5QazmaMDtjVCfHUnCaIKFMN6HvZQd/Az8hFQmMgV3Glk+9nqpWtMMWc3rWnajYPq2TIx2Bh+uq1Jt5g2B+KGLUk/OUB/A8IJ5ksGr+lgJ7RKHMX9sCBDgH1ULWPJ3WiLubyTTcxEO8GCqeRiJJ4Ww
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 9:13=E2=80=AFAM chuanhua han <hanchuanhua802@gmail.c=
om> wrote:
[...]

> >
> > >
> > >  Documentation/admin-guide/mm/multigen_lru.rst | 8 +++++---
> > >  1 file changed, 5 insertions(+), 3 deletions(-)
> > >
> > > diff --git a/Documentation/admin-guide/mm/multigen_lru.rst b/Document=
ation/admin-guide/mm/multigen_lru.rst
> > > index 9cb54b4ff5d9..431013f098de 100644
> > > --- a/Documentation/admin-guide/mm/multigen_lru.rst
> > > +++ b/Documentation/admin-guide/mm/multigen_lru.rst
> > > @@ -122,10 +122,12 @@ the former is the largest and that of the latte=
r is the smallest.
> > >  Users can write the following command to ``lru_gen`` to create a new
> > >  generation ``max_gen_nr+1``:
> > >
> > > -    ``+ memcg_id node_id max_gen_nr [can_swap [force_scan]]``
> > > +    ``+ memcg_id node_id max_gen_nr [swappiness [force_scan]]``
> > >
> > > -``can_swap`` defaults to the swap setting and, if it is set to ``1``=
,
> > > -it forces the scan of anon pages when swap is off, and vice versa.
> > > +``swappiness`` overrides the default value in ``/proc/sys/vm/swappin=
ess``
> > > +and the valid range is [0-200, max]. If it is set to ``0``, the page
> > > +table walk skips anon pages; if it is set to ``max``, it skips file
> > > +pages; otherwise, it scans both, even when swap is off.
> >
> > I'm pretty sure we don't scan anon when swap is off, as
> > can_reclaim_anon_pages() returns false. So please drop the phrase
> > "even when swap is off."
>
> I'll drop the phrase. As far as I can tell, though, the aging command
> doesn't go through lruvec_evictable_size(). When swappiness is given
> explicitly, run_cmd() passes it straight to run_aging() ->
> try_to_inc_max_seq(), and the page table walk only checks
> walk->swappiness in should_skip_vma(). can_reclaim_anon_pages() isn't
> checked on this path. My test ran without swap, and with swappiness 1
> the anon pages were still moved to the new generation. The old
> can_swap text ("forces the scan of anon pages when swap is off")
> described the same behavior.


Sorry, I was wrong. I was mixing up the eviction and aging paths.
You're right that the aging path still scans anon VMAs.

However, please avoid saying "scan anon pages", as the aging path
skips VMAs rather than individual folios, whereas the eviction path
operates on a folio-by-folio basis.

> If it is set to ``0``, the page table walk skips anon pages;
> if it is set to ``max``, it skips file pages; otherwise, it
> scans both, even when swap is off.

Please replace "pages" with "VMAs" in the above description. Also,
please mention that shmem VMAs are skipped when swappiness is 0.

static int should_skip_vma(unsigned long start, unsigned long end,
struct mm_walk *args)
{
        ...
        if (vma_is_anonymous(vma))
                return !walk->swappiness;
        ...

        if (shmem_mapping(mapping))
                return !walk->swappiness;

        if (walk->swappiness > MAX_SWAPPINESS)
                return true;

        /* to exclude special mappings like dax, etc. */
        return !mapping->a_ops->read_folio;
}


>
> So the phrase isn't wrong, but it isn't needed either. I'll remove it
> to keep the text simple.

Please keep it. Values from 1 to 200 scan both anon and file VMAs.
With "max", anon VMAs are also scanned unconditionally, right?

Thanks,
Barry

