Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A1162606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 03:41:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SnA1oBDK
Received: by kanga.kvack.org (Postfix)
	id C4B306B05B2; Wed,  2 Dec 2026 22:41:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BD5086B05B3; Wed,  2 Dec 2026 22:41:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A761D6B05B4; Wed,  2 Dec 2026 22:41:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7A5CB6B05B2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:41:52 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 046AAA810F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:41:51 +0000 (UTC)
X-FDA: 85501272864.20.B0B75EE
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	by imf11.hostedemail.com (Postfix) with ESMTP id F075B40002
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:41:49 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SnA1oBDK;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.167.44 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796269310;
	b=WTVVAqo2QPSCnrn+QbwTconJ27Jp7qfdWD/Slzl0UwMgL4ABXdI2wpueYboeLWAmrctOA/
	sVgW5Fe/7VuSwIBpwahmiJ3V/RIXt7Od5/adQpgY4BWq9E0AzMVBm/yCCYaIzAp7zGEeSS
	4vrLxijhYR4illYsgghLiezxl8wTBEs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796269310;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gfhqmxuzzRH+44b72lXx/OU/sAfeW5HkFKMq/hTi6ro=;
	b=UHQs14U1nOSZee6KPyMvjUn2rbw5DJXyK9TmyO2bOwnvVzPwwKYCjwIu5oyea5ovXtYbt2
	wzQd7l2o6NURUb3TzOhzGATX1gAaOGd4ccmaWrFjVMjXc7BqpX2gMNit/qeYyVdOBYUiTM
	rmogcaUjWLc0iEr967p4phGMxqv+mic=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SnA1oBDK;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.167.44 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c1ad0d0b72so1244721e87.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 19:41:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796269308; cv=none;
        d=google.com; s=arc-20260327;
        b=ZrLbZE2iiVVGRh/a6yfoK9QVfH39MDxL3krzenMnTHuT7E9y871FubDC5/x6B2Md1o
         Ds+Y/c7yveLPa0nWfFx9j2ES7XmNJQLcABGIKZXrEYzLL4yZlVL8xlJxJ3PhNnMYg51S
         ArD9oHDWRD/xkFG/RlocSWHe49Urcr9iXDalZ3cKpwOb9OiiXvaiXFZj0htQArqBk+gn
         CrqxETSh4KwkQPi51oK1g/GN/3Y5v8RxcTSji9TrNck8irBfGu6c3R07ehMaZ3y4IQrq
         M+TcGUooz5NvxEAa1rH7DbioA1lvGywo4Xouv+WP7PA8KqBZRsHUidRzhGUXugcglZn1
         KJiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gfhqmxuzzRH+44b72lXx/OU/sAfeW5HkFKMq/hTi6ro=;
        fh=3qSyn0j5+8nvgEiDQbL1iLFqzIIopJEQc0nP8dPB4Jo=;
        b=ZEHA/dTaNPpClAbBTXtOAN8+eARXkJJKTSOfdz8DvCPZtNBEIDo8NMejWJ5AQchm9a
         1aFZjiVah/eL8XWa12YGqRpUP6ZlR4QtiJEf/d15hiBLEkjpex2kywPyEsukhfwl1/ot
         MnpqRMs1Njk9U1eZcXsn49L2HchzhzGo+tEio6KJIDKDydSMctvHeu+yfM5AraciB5Lh
         jMUWwtdKoubLEQngUe7dw2toVMFGrB2/B31wcVcKS5nx93+v6BxKNGGEpj2aUbzKmkFx
         HJEZIhBCbfdhTl5TrollTH8PxmOYhdwyK6D3VsNXBPv/eVE/8rwRbaYH6cmj0pPPHWLE
         4ICw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796269308; x=1796874108; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gfhqmxuzzRH+44b72lXx/OU/sAfeW5HkFKMq/hTi6ro=;
        b=SnA1oBDKiZLMh4OmLSu/+oCXOxNY5UXs9cucfysLv/BSAscztKSEkBOPkz5QhdkN4+
         UenUfRWDPXzHrhVTYgsqKpzJvtkweyF1+Vo852ckZhAZ+/N9G9tFvvH5c9ZW1OINwjtm
         O/dX+Ea7Q7vOVhukDrt62KdgpmGEypFbeJCcdC6ANT+id3U4yh2oHE1yLHMC9/QPttvh
         rnJ4hPiVra6VtSs51keNAgMFzTbq77ytlLHRf4/wXL0yLvWY+eCq4C7wteP1In+hCETf
         yKNDrtvbHN6D1iq9+brfUZl3FzCYTV5cf2Lw83+da8CPAzfTh2meu9iFYINxhATl6UTh
         NuKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796269308; x=1796874108;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gfhqmxuzzRH+44b72lXx/OU/sAfeW5HkFKMq/hTi6ro=;
        b=OnJkSKa2EcBU9hL6i4D10ACbLWt/fSrkmUMjMFOPZf0UlYJHCGiGR/MinQVV++UShs
         PKHLyuGwcf9qNY7CI/dhtaU0H70Xf9hQNKC0Rnl60IDgHOI7nHS6y//RWLs6GgeZz7P5
         woY0TMPciavanaaR9x9rSyipzt5ZVzzSkHKEw5c0V0ORLJqW4/XPEC994x/vg1hDG1Mp
         TlmpAlEuGnxJxhxX0FSBsLjX7VJG44io8ZdA50bY2fV8VE15D7leSEiFe4yaAZmNfrm3
         /uEWSy9vYrjOVabr/BrrY11hmqYFhmm7gI6zZPwkllLEgSIrwh9aas6Ueg5YkZnsMcUA
         Vj1A==
X-Forwarded-Encrypted: i=1; AL+hErEEzKN+FLqdGojxXiyxFia6UQj0TUenEYPaj3gINRCDGm+gjL6KpRcCm9kynbGHA7E3KA3cK/MQ2Q==@kvack.org
X-Gm-Message-State: APuU4Z/clCz1EOBsYx0B2AmLhy08fUVE9Mg7HzApGpT8hoWudqXaK7Qv
	ng4z6owKPPz3fK8rR8CSP26F1h6ntujpXb2EPG93RjYvSY9DF8oFxatYKJmdErL4B5pglJquHou
	G08yOcZ4pkQcyxQoQ+X36JcuW7pcELTI=
X-Gm-Gg: AZFdTZfq3adi1wtWrG48BzDfR1LOCkqWV4ilE2i+i5IJ/FJmLwzxSzvl5M1zyvoEmtN
	OLl/BmRnoLLbwyfy5oGJBF0ksVw9/8N/hDz/Z+yUzmiSexHKZZ3iREaS9GmvDEadMLfhZbm91yq
	S9PmwK3Lq3MoAUxccY2YKDTYhTjo/vOVp9goePEb1e9SoZag9FazX6s9KSK6bkOIXz6dDil0Rg3
	BcY27532lJOneVuxDEqqcC/GJ7Se/qaz9Zb45uvVVDIM5kZL/mjIv9fuml8KUIWMYEhUNVhkQN8
	SC/GC5Ph+TfbJ1HS6mtupuUQkCnBERnkqkjxLrn43z4BdjrWd720HB0XA4v6xEdzt4fDH60o7TD
	7EyOtKqnz4j17baPxRzQKPubfqm7QHKXjaKQ2ig==
X-Received: by 2002:a05:6512:250c:b0:5bf:fab6:c41a with SMTP id
 2adb3069b0e04-5c37b1a7a30mr173374e87.3.1796269307843; Wed, 02 Dec 2026
 19:41:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202121419.4026587-1-hanchuanhua@xiaomi.com>
 <CAGsJ_4yayU6ukCS1gp-_dA847KxgpUnw_6BVq2rrgWSgXy9XWg@mail.gmail.com>
 <CAD0eUraapJF2DqC44g5J5VKuiOph6g2ao4SctWQwyXycL0QyEQ@mail.gmail.com> <CAGsJ_4yMmraantFJaQ20A=uJhMQ4Co1b7Wm9oMrm+J3Srzi0BQ@mail.gmail.com>
In-Reply-To: <CAGsJ_4yMmraantFJaQ20A=uJhMQ4Co1b7Wm9oMrm+J3Srzi0BQ@mail.gmail.com>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Thu, 3 Dec 2026 11:41:35 +0800
X-Gm-Features: Aa3M54rFZTRJPS2AHkNLVUQ9CSEvyyuEbXlGNXJ4mIxfxsUujjDk5AEWw8heues
Message-ID: <CAD0eUrbtc=6c6hdWZeOCJGh=E2qdn1=EezDPoETq41VyRKMZbQ@mail.gmail.com>
Subject: Re: [PATCH] mm/mglru: document swappiness for the aging command
To: Barry Song <baohua@kernel.org>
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
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: F075B40002
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: m996z3wogfa641qpbtt9hsqkyarsbu4o
X-Rspam-User:
X-HE-Tag: 1796269309-945292
X-HE-Meta: U2FsdGVkX19iI+AjsZn13wkgK2BcTKMcQlyuQggtd5ajBCqqk0ww0mKOAhn1rZE38POfZHnxqF7DGFdbx/0JaHUhxI4EJ4GEnZu1jjB3I6XmapfhONjpZNOSJd+x0vHYilKY0x/aH01Ly1hEoTr4nGEMAYC534IJ0iuPXdQfOJQlWAowI51XZ9Q7um9VV7tsW8u0pxanfm91BuowV8KLz19/4JnddDvaTUSJH87S+HVKHjIA+UvkS1ebZyKucOFrlamU1byqr8p5RzqGS0+tJ1rr9kRoJdfTjpReKrpaJMeO8jQedjkL0eYM3m5V8ionx/TO2nzLrTwx26MCpkvWrT0z8kDVB1Wu3nuj1jthJ2Jv3m7kj75at6wMJOdAGdPn/byIbZ4ytt8Px/KRSrnAih9MzucQOlLhVzu6FqxHoS8vu2EUUAVgQdRSE+UjBB2kzUZZjCtfRa2w5KefgoMKrizTiTp2N99dRfnzMaaZYRf28lykcHV4R0WwoXp8E7jZUJcfinBDVMWsiJpDEKmmaylsYtxo6d8dnfRpquiaH9xsDu7WCG8awrqz/UyME7NiRekL+0w2zvGvuTrJg/nq4zlyueIFQSuuFs9nMU2JaUXQ/sKYpFSx1PG+uisnwJs+9RVdy2JLRO1B24giWm1elVcKC7aC22bYCpnPfkoBhigYjDK1yvGKXO/eTn6UlsLpFrCX/2nypUc9KsdyywCs12hqpW3Y+O3LwI4kV/+RBfdtfSyOsypfRynC8GpidnwtXu5RsVXFBUQ08FfYp/Zy2400g0sTPZaQoJIBLVvtmhOGaJze9J8j6tdIHbYCP9jqHobXtb/nXQr9gJPSn3yvKFfo5uGasbVsX8ETEva17iS0OpTBEERYPggRjRTNuhHlXqT/Op2Z6KfQ78WKI9hRRS7EC0DJdQ+GBYkiX1ciizqHbbCVSjGS/+IWtovf8VX9Yr9ag7c6BLR0xz34HrL
 IXaHB1FE
 JMw8rCqKlLhYvR/TqrJ2dARK/45Z3E3gHqF6Un8R+swoBRfXUnOFykMtIyGZN0Xxrjbn3Io5maSWog/VHXmqqyE+TVET+XQEyK8G8Y+3caP8IK+ShqSJlCExjEnNwn27wkZytnhcitxRt8nfVCzQlwlS32N6/GrpDaXbzo85fNLl8mYWPZyNodGm+4mu4FLojTYwkhxNvhCF7KlGvGm7bwHBOM1B70CiVigL2zXC9MwSYFeieO4k51cZmq5bpyfdHbPB86pOiXKhS4Zkux6gtZfp43V/zX1Yd/RGHump7TwaVaoNPZ+XRrRLabyZKwEwANCqeNlCddvSk2al1syuoZHYflEVMeD1cZxoU8xQB1HyecD4nlFcUs2PjeYwP09EavYeIpJc1UTWBymstIwsoj7DY1FKKOInX1x8IORKBAKLX/k5glpdDR9KKpj2TODkXlaku7iKXXeaxHFgqkjaKzaXvc5cbwCphhflRKW/s/G7SzzdIfKJV8L4u//6FSQXL99yaWLl52cx92wK+Left8hFgOyb7z3IzMVGzzBried6gcfM4eMgVglnQRPeNaFjo5alt8simqV7OmpAOyZ04BA+TZF+/bcm5puggk7nIXKPm06MoPuZlZTl5OUNBExIhASgdm39Jtwu0SzwrZKlwygqRZ0G1b+lNuZ1GvjWScw0VRUhNpnaiBxMoOS5t39ib290K
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 11:07=E2=80=AFAM Barry Song <baohua@kernel.org> wrot=
e:
>
> On Thu, Dec 3, 2026 at 9:13=E2=80=AFAM chuanhua han <hanchuanhua802@gmail=
.com> wrote:
> [...]
>
> > >
> > > >
> > > >  Documentation/admin-guide/mm/multigen_lru.rst | 8 +++++---
> > > >  1 file changed, 5 insertions(+), 3 deletions(-)
> > > >
> > > > diff --git a/Documentation/admin-guide/mm/multigen_lru.rst b/Docume=
ntation/admin-guide/mm/multigen_lru.rst
> > > > index 9cb54b4ff5d9..431013f098de 100644
> > > > --- a/Documentation/admin-guide/mm/multigen_lru.rst
> > > > +++ b/Documentation/admin-guide/mm/multigen_lru.rst
> > > > @@ -122,10 +122,12 @@ the former is the largest and that of the lat=
ter is the smallest.
> > > >  Users can write the following command to ``lru_gen`` to create a n=
ew
> > > >  generation ``max_gen_nr+1``:
> > > >
> > > > -    ``+ memcg_id node_id max_gen_nr [can_swap [force_scan]]``
> > > > +    ``+ memcg_id node_id max_gen_nr [swappiness [force_scan]]``
> > > >
> > > > -``can_swap`` defaults to the swap setting and, if it is set to ``1=
``,
> > > > -it forces the scan of anon pages when swap is off, and vice versa.
> > > > +``swappiness`` overrides the default value in ``/proc/sys/vm/swapp=
iness``
> > > > +and the valid range is [0-200, max]. If it is set to ``0``, the pa=
ge
> > > > +table walk skips anon pages; if it is set to ``max``, it skips fil=
e
> > > > +pages; otherwise, it scans both, even when swap is off.
> > >
> > > I'm pretty sure we don't scan anon when swap is off, as
> > > can_reclaim_anon_pages() returns false. So please drop the phrase
> > > "even when swap is off."
> >
> > I'll drop the phrase. As far as I can tell, though, the aging command
> > doesn't go through lruvec_evictable_size(). When swappiness is given
> > explicitly, run_cmd() passes it straight to run_aging() ->
> > try_to_inc_max_seq(), and the page table walk only checks
> > walk->swappiness in should_skip_vma(). can_reclaim_anon_pages() isn't
> > checked on this path. My test ran without swap, and with swappiness 1
> > the anon pages were still moved to the new generation. The old
> > can_swap text ("forces the scan of anon pages when swap is off")
> > described the same behavior.
>
>
> Sorry, I was wrong. I was mixing up the eviction and aging paths.
> You're right that the aging path still scans anon VMAs.
>
> However, please avoid saying "scan anon pages", as the aging path
> skips VMAs rather than individual folios, whereas the eviction path
> operates on a folio-by-folio basis.
>
> > If it is set to ``0``, the page table walk skips anon pages;
> > if it is set to ``max``, it skips file pages; otherwise, it
> > scans both, even when swap is off.
>
> Please replace "pages" with "VMAs" in the above description. Also,
> please mention that shmem VMAs are skipped when swappiness is 0.

Will do.

>
> static int should_skip_vma(unsigned long start, unsigned long end,
> struct mm_walk *args)
> {
>         ...
>         if (vma_is_anonymous(vma))
>                 return !walk->swappiness;
>         ...
>
>         if (shmem_mapping(mapping))
>                 return !walk->swappiness;
>
>         if (walk->swappiness > MAX_SWAPPINESS)
>                 return true;
>
>         /* to exclude special mappings like dax, etc. */
>         return !mapping->a_ops->read_folio;
> }
>
>
> >
> > So the phrase isn't wrong, but it isn't needed either. I'll remove it
> > to keep the text simple.
>
> Please keep it. Values from 1 to 200 scan both anon and file VMAs.
> With "max", anon VMAs are also scanned unconditionally, right?

Right. should_skip_vma() only checks !walk->swappiness for anon and
shmem VMAs, so with "max" both are still scanned, with or without
swap. The MAX_SWAPPINESS check comes after the shmem check, so "max"
skips only file VMAs other than shmem.

I'll keep "even when swap is off" and make it cover "max" as well.
The text in v2 would be:

``swappiness`` overrides the default value in ``/proc/sys/vm/swappiness``
and the valid range is [0-200, max]. If it is set to ``0``, the page
table walk skips anon and shmem VMAs; if it is set to ``max``, it skips
file VMAs other than shmem; otherwise, it scans both. For any nonzero
value, anon and shmem VMAs are scanned even when swap is off.

--=20
Thanks,
Chuanhua

