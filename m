Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 63838606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 01:13:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iJHAq1Wt
Received: by kanga.kvack.org (Postfix)
	id 65B346B05B6; Wed,  2 Dec 2026 20:13:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 632A06B05B7; Wed,  2 Dec 2026 20:13:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4FA8E6B05B8; Wed,  2 Dec 2026 20:13:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 210356B05B6
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:13:13 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A6A73160499
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:13:12 +0000 (UTC)
X-FDA: 85500898224.07.4ACD09F
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	by imf11.hostedemail.com (Postfix) with ESMTP id AC79140007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:13:10 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=iJHAq1Wt;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.167.43 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796260390;
	b=HiFpwJo6zL2Bn1Fo1PHNluFUdEDvlonrxn437RsgCfvPAwLK+KitgiH7IKHhGbrD+bdCo0
	YjMT76TXe/ltBU9QKV/rf1pTT/OW75jt96szTFKStiS0eNMG4J7dw8rdu1AGoZ1ImGu9vj
	wDwceg/PZq/gk+I8IGP1Q68Kpl7evhc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796260390;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pqwtI/13c+ZUfUj38+iV8zFQpNGTdHjqHgi7x0DwbOA=;
	b=7nPjQXzBDiW09RnBwmouzYj8jKbYEIQv5lzBIe0iXmKUFctAuTEaxhi9JsR3JcDKgIl58z
	PfJrmBxFAJn1Nwq+VMx3RRuQYxsGGUZleu2tZkJcA1FxFXTAu6jsox6MQl+RSsrJtKdMug
	/NXlmG2xQJbw+RdE8PVfurdBIndm018=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=iJHAq1Wt;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.167.43 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5be4716d76fso1399474e87.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 17:13:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796260389; cv=none;
        d=google.com; s=arc-20260327;
        b=B1//3YeFsfixm0sz1bDeIVZeTnMgUXJa8Zp0CzsM+7dd42jWQdM4ExorbImXMj7ZBj
         7xy9cG4MFI5RwsLJCFg2nuVlvWzOfBAt3H/Pms96t+dk+ZAvZ5AKLNJLJVxGTwLjM097
         G5NpiP18zobJBgPkeWdHFFEvW2qW2XO4ooQuhNNzW6JJ6pMY1IMvxBsC6CLfP/m10Xbm
         Lcg7BCRq/uAsNrx4m+5AHgfJ3ebqjvBJi1w83GYT/KPl14JHaIcxY3RKb2V9QANWjfYJ
         htJcCjdk6nCTqx7CMcID6fqoqRKYv87WgPxr+ziIH6QFfnxud+IcdrNGdUvFwpIDbPpS
         dkDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pqwtI/13c+ZUfUj38+iV8zFQpNGTdHjqHgi7x0DwbOA=;
        fh=dlOBh7ktV7+48wHN3DzoIacmjpNpq2ISUtvS02O6BtE=;
        b=m4nz7dLuDwB+TGzR7QgiWODf5QQ+ig+Ljo6T1gDeSPx+ujFyLwWqoiM6400bKxJf9/
         iJdX4Whx8xbK35MU6ipWwozQ0B6H1Pgh0sdfdl52PpwIY7L54+Bl1DcreUfBXwD1W2bg
         29uTTu2Bd96KmhKVkOcOvHVbcT3uXG9cpeAy9E7pbGXv3yfxp5n6a7BNsVB6DHTs8UsT
         R4oY/oHYx/IDliMDN0rHd7BRfeFQaiykuzDZtnGLbPmxrFtgnNo2U3GG5/63qNxhx4Zy
         iYXzMgQ144kxX9c+x0/3/kyFIfzwzI1Zk8tMDGDgUtNGBZbiEPVm1dmPLiamWMcBWBhx
         zbwg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796260389; x=1796865189; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pqwtI/13c+ZUfUj38+iV8zFQpNGTdHjqHgi7x0DwbOA=;
        b=iJHAq1WtzT9UH1IZB3qb6S27jGL0u+wGbyixLtNdxTt63ltUzQg2lPaBMDlRjTcjTJ
         VnYWsXLwclylWsYYuRy/215/ej9gx4p0++OpdLAtqsK9rFjjZgDVzxRVWO/OLZ6sfaWg
         b7DIlIiLdJsocRJPzvxVY5K9DtruqKLatZ2xvOmqOuymTLsSsWKNIGKkvnoSc0qE8Zwh
         T4uOfq4oPRo2JmpOgOeFNmwHqMW855JtCwX91gx40atJxEpf3nasUd5IAaU7O3nJkgN+
         4PpeFimp48l20i82fd57mC+TeHOCePJ9hQQmdzCJCIXnaXoTtie9jxKhtkQURhjoYf5l
         ihiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796260389; x=1796865189;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pqwtI/13c+ZUfUj38+iV8zFQpNGTdHjqHgi7x0DwbOA=;
        b=Y6PeT0wuxKN60uFcKgqmhDRJwkVJ95QvUDl42zd9OExbovI93cGyMwI6YhDolz2QQm
         Cr2xpOtRPm7M89NO7gS//3XRLRZjA8FA7EgngCjLPQaj/akCKIJy73EzTBPUQtBOhN6s
         thMP85HhVLOCs7f2azWazi9o3+V+C0X7CTsJyjdsZU+HJMa1G6bDv2EVgcHzq+LtVtri
         wlVluR5PUT7s+TeHoNKlV/Hn7X1WrzrXSvj0PAMla7h4ZHkJs37XLNmGWvquStAibMma
         eFPynCAe/vt0+sVCHxVZU7V7/YP16BWbJz7Gc2bkzwtcz6P443OYNNj8QvtFVq18Vke8
         V6oQ==
X-Forwarded-Encrypted: i=1; AL+hErGcUGadWlO+62KfUwxKk+7+VZUMb4MrSPeRzdL1ApDhyRUYEkeoJZ2nz5WmFo7eJHUZKcvEmMc89A==@kvack.org
X-Gm-Message-State: APuU4Z9UIEMo83aSS+RHcUVyylmQMn9vHT0RvT4tHp3+UZB4bmZHyHNt
	PeOgbBBNa02Vhlv6z/w/cQy0vmYJdjhGirGOEMXvQlEw7UpIc1gOfbak26gLzIQ5B4d8l/9KeWJ
	9KIcraTeICYZ8NoE7u5gAebuNND6HQ6Y=
X-Gm-Gg: AZFdTZcoH/vbhCdc9x5L2z0aavTGuBfRqNM8ufwKdm46A/xzMqKZiHr+d4ExJQbUa4q
	RxwvrkHbqV9mLe3erHjocy7+o6d/m1l56Uoxw6lh/bda9+JvkhV57IVHS5R2+kFz5d95fdcrpzL
	ZLHN00g91UNHQJHE/CEigbSF/selODb+o9j5dds3jwrKcqkTEHXJJ2hqIhfvt29UdqN5uLRKJ9L
	BFh8gyr3PzOLEqSMdZPqkA5Ixg9ru3iO4UHBLEz8WsmHamwaAhkLrVbpsBY5NXbvvo+XeDa035Y
	cAcbrLWTO37j3sjq+186Cz0V4wdx//xoskEW5qbBtVVjRMYF+ah1ceXwggSRJo7tDdicyFwKpCq
	sZD3bU15eFqVuietuqOOMtceyNfsnfvA1GFhefGO+8rziXwOPAh5ImWsXcgA=
X-Received: by 2002:a05:6512:234a:b0:5c1:57b6:c731 with SMTP id
 2adb3069b0e04-5c37aeaf196mr62526e87.0.1796260388653; Wed, 02 Dec 2026
 17:13:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202121419.4026587-1-hanchuanhua@xiaomi.com> <CAGsJ_4yayU6ukCS1gp-_dA847KxgpUnw_6BVq2rrgWSgXy9XWg@mail.gmail.com>
In-Reply-To: <CAGsJ_4yayU6ukCS1gp-_dA847KxgpUnw_6BVq2rrgWSgXy9XWg@mail.gmail.com>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Thu, 3 Dec 2026 09:12:57 +0800
X-Gm-Features: Aa3M54p474g3IyZvOFhABwVTZ-Bzw1YvVeUF0zlBsd4niFj_7xbeMWmYhbzs9Kw
Message-ID: <CAD0eUraapJF2DqC44g5J5VKuiOph6g2ao4SctWQwyXycL0QyEQ@mail.gmail.com>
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
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: AC79140007
X-Rspam-User:
X-Stat-Signature: ozck45c3i1xfznr4pxiwqpqcpi568k4i
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796260390-969579
X-HE-Meta: U2FsdGVkX1+uv60S+RrWT62JbHHxEVa0+oh8ATpy77xrxOT3tjBAXaZvY2eLixxKWdLbptM8khxxF7Jop3WtPL5O7Wig/rJJcoLeXfz5/Yn+GlhcExX3XSRS3efHx65f941LCAKXkrxepYhKLsFdV2Lswjs6O9aFkIb+82L/cXz6N+6VxYhtrQ6iE9NCTq2MzDVmpLUW9XM7xihxHwGmSWLOUwS4KaQ7B9DeHsn894IAFfd2XIOcRk33zsnZKO7weTBZBQdVkCdjO1MAhHy9zin6k/GLW9efrz+F/aWvGSxL5m8BrM/tJDGw85h7pgGa2/+21AeGIXyhQAyNqTsPxXNx0H+Vi/TfhCV8BwuyxV+tblmelffey09Ivh01PM/SisgWTRsZro7KPQPoOqGoebd0hFy3aRTrHu8rmE6khWFXWWxx9eSyXUpIBbU/GyY5Mj5KfecQM+67HR+n2fSAHiQhj+MMjgJX11j+Ne/N0zJcXPaj+poYTNq1wc/Bg1ieTXTUAFKJYxzd7MZX0suIGv1Tz8v/6c2O69ejpP/zmpeM1VFQhHiRJuyV8/38HjEHujl6QxkeTUO/1UyVNAAgRvv33e/KpPhV5YaY4gcC5dIxp0alTLx4jFDGwuEIwEZC3k6QGiyCxq01jSHFNUjxFaoTVc3ZphIlaFky4iuB48mtdCJKMQgUfSYfT+ZuVLli8kqeScVkGZywLGENC3J5M6qZtdiHSPvUk5qZvpe6/2+xe10M5LhAYB+CXHRmChMicvTNXt4YlM2MrQXz7sHBhqOh0UmL5y9GZmj4eKVQns35fSZebIaiEYmmjUurbvDNI1bSLc1C0JEwIVtonQ+qzMFnE5U0Wt95/RKJNyVl52XN859G2DL+p30xJ7WV5lg9Br2J0uRsvrcsdFnG1DAqslZk3N1PD2GmbyTX18BuysL1C76//9QpL0ggoFFlefdWfMx977QxdMGGEgwxg8W
 7xrUwaE/
 VRb/3gqJxy+SC1wZzgDUwHTpAGJd+kB8mPsfae09kiBydWXCpRflPtZ9HyLXJFbNdlyfvSfATxev/D6HQJdyW+rOgoruGGIPWx+czA2OYx6T9Hejli2lamWX6g4C/M01Vw+oZbVPKj7AIVZp/n3G97/fEIz9qYZt4FHL8CaFa6Q5jOHd85N+fR79JBs2GllUbZy4NN6TUNN2e1Vex1xegQ8NharyT3fKjlYR2Vlxp7soJdKcDidi1Ka4lyzE1UdaprmwCLxp7mRQ/jNfKXHSqNrdcSWQZIkDm5yOcqEyGWEXBPGlmJK4xlDl7iLAFLhMedJqDhGN0JtpdyHDuh1wqB4Pblvk7vmP8zT2F2O/9whTFxajPKFJJlsbfl7wZ9QGa3cjaXeWEhSl0tqIy45ZCLeE63ry+XvESjlYKrpi7j+cqjxHTtW0tinkhx6NFNZZmXEVpKVg63bARCvmR+LkjtPsDCn1WlQGNUyYtclesxdwyz/Fplpw7M1HCe7d1067hFxwCiC3ByxekXqeF5wIpCQ1OrP75gUTI4NlDltStskyljW6bT2T1IlWSUOf5VWPmf8sCTR/TO8QZL+10I5r2HdviTuGWRSd0rz+NUIfUydyBc3lau/Ymdnf3sZmxU9FOFZ6+8VPAZ38LwRQ+A0442ld4XJHwB0Mnpq/Vhv46nn+U6Wz0WlGcy2f4h4B5FYKJG1oIjdR6jUVRgZLXU5hCxso6jg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Barry,

Thanks for the review!

On Thu, Dec 3, 2026 at 5:36=E2=80=AFAM Barry Song <baohua@kernel.org> wrote=
:
>
> On Wed, Dec 2, 2026 at 8:14=E2=80=AFPM Chuanhua Han <hanchuanhua802@gmail=
.com> wrote:
> >
> > The fourth field of the aging command in /sys/kernel/debug/lru_gen is
> > documented as can_swap, but lru_gen_seq_write() parses it as a
> > swappiness value, the same as for the eviction command.
> > Commit b40599930f00 ("mm: add max swappiness arg to lru_gen for
> > anonymous memory only") added "max" to this field, but documented it
> > only for eviction.
> >
> > For aging, the value decides which pages the page table walk scans: 0
> > skips anon pages, "max" skips file pages, and any value in [1, 200]
> > scans both. Document the field as swappiness.
>
> The description is correct, but the subject is misleading. You're
> fixing the documentation, not documenting swappiness for the aging
> command.

Agreed. I'll change it to "mm/mglru: fix the swappiness description
of the aging command" in v2.

>
> Also, please fix your Git configuration so that the From and
> Signed-off-by email addresses match.

Sorry about that. Gmail rewrote the From header. I'll add an in-body
From line in v2 so the author matches the Signed-off-by.

>
> >
> > Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
> > ---
> > Tested under QEMU x86_64 without swap. A task in a new memcg touched
> > 64 MB of anon memory and 64 MB of a mapped ext2 file, leaving the anon
> > pages in generation 2 and the file pages in generation 1. After
> > "+ memcg_id 0 3 swappiness", lru_gen showed (seq age_in_ms
> > nr_anon_pages nr_file_pages):
> >
> >   swappiness 0, only file pages scanned:
> >             1       1013          0          82
> >             2       1013      16394           0
> >             3       1013          5       16448
> >   file pages moved from gen 1 to gen 3, anon pages stayed in gen 2.
> >
> >   swappiness 1, both scanned (200 gave the same):
> >             1       1017          0          82
> >             2       1017          1           0
> >             3       1017      16398       16448
> >   anon pages moved from gen 2 and file pages from gen 1, both to gen 3.
> >
> >   swappiness max, only anon pages scanned:
> >             1       1028          0       16530
> >             2       1028          6           0
> >             3       1028      16391           0
> >   anon pages moved from gen 2 to gen 3, file pages stayed in gen 1.
>
> These words don't seem relevant at all. Please drop them in v2.

Will do.

>
> >
> >  Documentation/admin-guide/mm/multigen_lru.rst | 8 +++++---
> >  1 file changed, 5 insertions(+), 3 deletions(-)
> >
> > diff --git a/Documentation/admin-guide/mm/multigen_lru.rst b/Documentat=
ion/admin-guide/mm/multigen_lru.rst
> > index 9cb54b4ff5d9..431013f098de 100644
> > --- a/Documentation/admin-guide/mm/multigen_lru.rst
> > +++ b/Documentation/admin-guide/mm/multigen_lru.rst
> > @@ -122,10 +122,12 @@ the former is the largest and that of the latter =
is the smallest.
> >  Users can write the following command to ``lru_gen`` to create a new
> >  generation ``max_gen_nr+1``:
> >
> > -    ``+ memcg_id node_id max_gen_nr [can_swap [force_scan]]``
> > +    ``+ memcg_id node_id max_gen_nr [swappiness [force_scan]]``
> >
> > -``can_swap`` defaults to the swap setting and, if it is set to ``1``,
> > -it forces the scan of anon pages when swap is off, and vice versa.
> > +``swappiness`` overrides the default value in ``/proc/sys/vm/swappines=
s``
> > +and the valid range is [0-200, max]. If it is set to ``0``, the page
> > +table walk skips anon pages; if it is set to ``max``, it skips file
> > +pages; otherwise, it scans both, even when swap is off.
>
> I'm pretty sure we don't scan anon when swap is off, as
> can_reclaim_anon_pages() returns false. So please drop the phrase
> "even when swap is off."

I'll drop the phrase. As far as I can tell, though, the aging command
doesn't go through lruvec_evictable_size(). When swappiness is given
explicitly, run_cmd() passes it straight to run_aging() ->
try_to_inc_max_seq(), and the page table walk only checks
walk->swappiness in should_skip_vma(). can_reclaim_anon_pages() isn't
checked on this path. My test ran without swap, and with swappiness 1
the anon pages were still moved to the new generation. The old
can_swap text ("forces the scan of anon pages when swap is off")
described the same behavior.

So the phrase isn't wrong, but it isn't needed either. I'll remove it
to keep the text simple.


--
Thanks,
Chuanhua

