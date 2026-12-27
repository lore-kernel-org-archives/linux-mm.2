Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A6263606A323
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 11:20:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BQix5f62
Received: by kanga.kvack.org (Postfix)
	id A23A16B05B5; Sun, 27 Dec 2026 06:20:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9FBF96B05B8; Sun, 27 Dec 2026 06:20:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 911366B05B9; Sun, 27 Dec 2026 06:20:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1BE916B05B5
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 06:20:18 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 7A7D4140381
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:20:17 +0000 (UTC)
X-FDA: 85589519274.03.88C3478
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	by imf13.hostedemail.com (Postfix) with ESMTP id 8478B2000E
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:20:15 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BQix5f62;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf13.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.208.170 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798370415;
	b=g4rSmvL5n3CQZZKfxeHwVDHQTYrhicBbhY3Vcn5TI1dfK7qHT1whLEyYGjcQd1Jd0MsJBh
	NQwy4x0zXoktDpqIA/Fws6qTqC3KQDOVm6O2+1muM6mLCv9ei+Nn9QhtB8GZ4BIzfsET9J
	0hX8l+yKhyFwde8vzJ2IhB7QETN1C9Q=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798370415;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Otsp1X+UZf7sOQSMsSIVl1ghi/+cqebhYami9ZvP/lk=;
	b=IClPZx5f7VVy8Gmf45WaAEIJkwF6EXD8dr4HpwNMi/L1JyBIO9MlonHl88ksGEXVqrLcBL
	WBlveYYEnsyQvb+TjorPPapBoST5ifaPl6rbdbkC+DPnpGEcmKjlV7Ar9K+HzYV4v6JISZ
	YPgHCw3B9O7KnN/zYu8qFIf4PwIqxVQ=
ARC-Authentication-Results: i=2;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BQix5f62;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf13.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.208.170 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3bec6810a57so41272661fa.0
        for <linux-mm@kvack.org>; Sun, 27 Dec 2026 03:20:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798370414; cv=none;
        d=google.com; s=arc-20260327;
        b=SF/aKpVu+xhBzHuSlzjF+M/ddhFDhyPOD6JlwcBw7vW3Oy4EPtny2IK/qE6WKpbExE
         L3inI6jvRzudRkh/nhGTx3InuW5ryg/RhyAQ6fT/GW6IkvTW2ish4HjPqLcLtfHQ6dSq
         Ieyfa/DgYaxRy3g6XfwQMdVFD0CzDpCgvqKSLsUjNzwelHmSg4bfmAVSTS0QWWtltu4M
         xl1/AlUAGd3iX0EAZ8YjWuJLNcH1y1bvuSeR9siBnDIBUng43OiD+2iBRuPpWR1G8YkV
         +vgsjmp7jp+EAYxvMtgiJ5LJ4M1AKtEnK7WfYB7DdmgVCTW6gY/WysF1U+PIYilzXJKg
         QiuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Otsp1X+UZf7sOQSMsSIVl1ghi/+cqebhYami9ZvP/lk=;
        fh=gUoItd9vJ6C/ndnsdjM4yBvKvKcWfrh2GkD7ev6dvfg=;
        b=DW7o6KGcCWEOPs5HvU5wg3fIFZF0mfRKcfDbgjpIOJB/sZrSAJ403F+5jyuqfO4+E+
         P8D4D0aruvoGN6AxmllvSGFZop3mg2UwCa15q5aU7wAfxG1Byo7JFMp1VBs6r0cxZHrD
         LPK7xAID0kEWAo+cbAjMuvqH2/BlAwbtdAm7is8rYNh4gpTCAaG+CzyHqxujMGBuOm/Q
         0ZLl86DT7RUbYGmiHx/bOTGNa0FKri53YkRz9GRqTG8+arF2GAFk+2iaLj/SMJdd+kMd
         cOttIWsdXv2pby4MYzRxQJSFWwyvmKbm0ofhm+yx+VfYh1J8GNx2z0zu+5OWeABID6EC
         eeIQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370414; x=1798975214; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Otsp1X+UZf7sOQSMsSIVl1ghi/+cqebhYami9ZvP/lk=;
        b=BQix5f6295SWiAnPprV8wsVtOv4NRyEDwZg4znKKud5D22uwg3CtjQFVxk1HyRyZys
         qYrS+g+IHV1gIjfdaoQ1UuViJNFAV/SqFHG7SCa3ZOpEDsQNXsYVa/piKjuW6VGlHY+P
         RO5RcoykbU+YiJVMIsAE7mGenML0SIRnvK5Lc/8jmWqEdTIEpiLUJ6nBQyZuYnpFwk2/
         JGNluJG/MUblaE08oSh2Bvn7Zagc4YvErcVYgM201yT6A9TnsVpjCP09CPdgpaTAPQGR
         1sEvTvjHWaG0J0vkMZdZwTc2SODHMyFRgQLggz5+RDxSoLKLjTQQBfW3Xc+EzgqLKNm9
         nTLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370414; x=1798975214;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Otsp1X+UZf7sOQSMsSIVl1ghi/+cqebhYami9ZvP/lk=;
        b=Y2mhzDUMRy3ZParQBIkMciFc+kDrRAV2bS8Y0769ZcN8Cl7XfA0D0/+6FibOYQr/L3
         522dmjF/qnFlUaUXjHa3jL671lK5kyHM0C6mWOFBjZeP7v8IYJed0M9TFKkOGZvegaPe
         AXlohnkVFLQuIHJL5cr7eFaxjqX8x3temrJWc2BLwhoSb4Jy/qpJGj/w13z+qj1OEM89
         bhoEky+h3nyOt/yiVIGzDgoyXAigqY1pOf/qqyt2mg1yltOHpf48iAfYkczf5aokTmdA
         SdqpOsxLGmF2WanSOieBGwuwc8tmmUoYRd5GCOyUOA9O6FYdkMURnIhmoFFzIGjctnan
         8cuA==
X-Forwarded-Encrypted: i=1; AL+hErGZKUQzGEKK9jZwjf/Ns9aww1Bu3mCeI1SatbYO9sedLEC/6C/t4Fj2a5Rx+JVwmTLyaNBv5Xv38Q==@kvack.org
X-Gm-Message-State: AB4q+uH4dX6z3LxWi7cPFRF3mCMrMxVL+vAyelOMXkv4fSADqGBHcUMt
	ubtX1M2xClSf567V5B7apXwKCTN89dQQbzDc+KKM3ghQT4kuv6c48hJuP2+yqPpT6G1wZKR7k+4
	h6cY9LhQmfpdLIBWvPbWmFSEQ8jjeVQU=
X-Gm-Gg: AZFdTZca3p4VXPkPT7d2GZWlP3A3VY45M5dd8sJlDwPDEEPrAQQint4AG+vfWbB2Kfj
	AlfYrNVhAfehcQErJlJreDdNH5ya2yA215xn6nb+8XXTYVWl5+jSxSCdcZ1wJUDUBUrFOBHauTG
	qe7Ija2BNaU6sjfYCDL/pE98vWXanah7TwcM6eeAa9ZYZKnYDaLQeHrs1OBGhq8sKRNffK7kSQb
	1fI7fLBPp4oeMSCmCgtt/fAngkkfIp28UyotWBz6zo1OuP0ir2j0wJnVqKJR3jS/I/NrMRL8+WA
	x9kRI2caohd4ZUFdOO3dyjNo/+jbWODlWDeH+U8yUJh3JPLXhgf/hJdDWGB8VfNnjgVzAXAPzdd
	wiNki2JHt2ly+KS1MnClSWnbz7msM2uklXus4WtghLD8Fhgj6RwCBbTSzBhxyQmXMkFTQtuFNoV
	dATOY=
X-Received: by 2002:a05:6512:10ca:b0:5c5:8575:6e45 with SMTP id
 2adb3069b0e04-5c5a3cfed20mr3618378e87.33.1798370413831; Sun, 27 Dec 2026
 03:20:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
 <20261221064238.7333-5-kanchanapsridhar2026@gmail.com> <sashiko-outbox-283876@kernel.org>
In-Reply-To: <sashiko-outbox-283876@kernel.org>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Sun, 27 Dec 2026 03:20:01 -0800
X-Gm-Features: Aa3M54pE67CKlbsOLuxFp4ZU1r-lb2rliokqJHU7szUrdH7SVgxn_Z_foH7eNSg
Message-ID: <CACpmpoeq=sSPxGYeig11cxRkYwXKh2ZAdmdw8F4LLgBcvQk4wQ@mail.gmail.com>
Subject: Re: [PATCH v8 04/10] mm: zswap: Batched objcg charging/referencing
 and pool referencing
To: sashiko-reviews@lists.linux.dev
Cc: hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, baohua@kernel.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: 8478B2000E
X-Rspamd-Server: rspam03
X-Stat-Signature: 7w8i4m67k7r9fepx5ns9mjwwu1t4qc36
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798370415-322066
X-HE-Meta: U2FsdGVkX18hRuDOs5phA9TQu3sAGQvmfqrtBMSTYB2qDdBC/TOYMif5aJq1NPP8GaXQLuHQeLWcnpsivpbKtik4pASO6rlN3g9C3cHFYSozv3/moK8PM4Zgd/7wliO2Ej51EiUPAOGvQ5QiO8dsDYpDob99AQXmE9SjCzme3OpB6ogUtPMuAF8tXLrKqKiPx3pv72gM8sk6HrHcQEMaYqk7vY/Px4Lzne7lUbQpsMgdM8pYQmawgtJnTtljfJ6QiOuVSmkKhGR6Vjy0odKoQCAuyRPVzuQXRfmy7HcgK51D6Rk8eBxrgKplnWYrnfA/UBZVpre2Fs1gcqq0ACx4UtG79wcEwuFi8ot7XQmMNfwkASm2ytrI4TvJpe+mM8cH9WwJ1mWt4elxzfkgbq4Cm6ldFAPPI3beZmBLH9sKeNrZpRBUuWqgv+h31fdEEBPCsoPaHs1GxBiit1DxExCAMht2cfpLmx6tOUYZl15+SKCpFYSN+ehXDtgZZ5AXzN4H5CuWJbPuStkkJthy+NIfpq3ixPdQGyW9VUiDMZYE4nJueXJY+34pmd1kLGI3ndV6mQWRaY/6HG1RfLAajI2V2UlgP94WKWoN63tE8zUC+BUiwD4Y7GVWlZlAiNDkkfKTmN3cefNzc9FMTa+J+qXwEjSv0EIR6VoTEoThfN2eqSqZ0gyIMlA/ZA9Ty1oYHmekKdNQ7Sv0Akjf0hy7FFU8aAup57LzCrFuTBknaThylekq4BFfKoEfvhMJxKax8tc2NNdimsTGp/wB/5++bw8T1MQ5cl7XAOMy1EgOjHnWWtToTr//iXiPaiNaHbvdtW1UM2c1pW/3CXnC1zrYUiKJBE8wA0R288o/DcT/AGSzUiZXnJuYcAonFUBEMJ/roMyTenokmwK4cUlhvHfaoqapgtzL0dREATkjUS9+khzl8gesAJe2Z6I2X1kRhfA6g2PCnGGeLy/eDPndnJdVSHl
 PuvV6lE1
 R45TlqjoASXhBTeV7bzu9q9h/pApgYOn17yX5nqx6Nss+h8drEMlhfSjc0R5JlaNkcIf1VXqvtxC8VdWj+5hgiz/j4aoqfRQh4GBlvJFiNl7EbTAppT4D2CqRnHr5zmQY/HrKjEQfc0gnNfIcf7AsussDRmrC7QaNiW652U9Cf3EPlVnFsfuTB3g8VtrnwpdSqiddfrthNY4gNpw97zO58mQEtKLbZ+gTev9hMlqEDhDZpFGSqWb7omPLa3NhUyWwV0RJSEdVAZ9A9KpShg1DO3yc7Gftjx82aRFbArt8ZjLJXGQwTc1fo/K0fq2MGRUBRe2Rf3t+IBWY42UGpB4GspHIZlR+R0TcRqyhjiNWbAXtUdVYdwc/x2I3vH768f1NtRp3juLx9VGyxztR3+YkwzMykwEfMe/jLhjBbwgUp++oVkrCBpP/VFGBigXHErtHkltbeWuh3kJDg3+2lBLBshy+lEL9PWTgl6NeSgH27emlzu9ZX6Cqkuv1eCC5CfdWcziDvAKGaWhvaNmjBlKrTGLufuj9rT1t++cbw/HEitJhaXifT6A3l/ruyBvy9aBrEkQIfGBmf18K4OfTM9bhDDisSdvSrfosHpAdT7NbEeecLNea/x1IdUn/DQXS2kSHYw5d8+L8eXqITkdHldPY2HxNh72Gelyv1OnIS7DlzbEVK56YXv+iVAhJ/ZKTwi/49o9DIi1cMFGm7cDyn9KVuCf3hwr2jHiWAR6L
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 10:43=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: memcg: obj_cgroup_charge_zswap_many() splits batch into
>   two page charges
> --
>
> commit 3fc2617b940ffc283bc5ad70bf59401fb6ec9be0
> Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
>
> mm: zswap: Batched objcg charging/referencing and pool referencing
>
> This commit batches pool referencing, objcg referencing, zswap atomic
> counters, and objcg zswap charging in zswap_store_pages() by introducing
> obj_cgroup_charge_zswap_many().
>
> > diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> > index f077e59a339fb..13bbbaf5b75f9 100644
> > --- a/mm/memcontrol.c
> > +++ b/mm/memcontrol.c
>
> [ ... ]
>
> > @@ -6367,16 +6373,26 @@ void obj_cgroup_charge_zswap(struct obj_cgroup =
*objcg, size_t size)
> >
> >       VM_WARN_ON_ONCE(!(current->flags & PF_MEMALLOC));
> >
> > -     /* PF_MEMALLOC context, charging must succeed */
> > -     if (obj_cgroup_charge(objcg, GFP_KERNEL, size))
> > +     /*
> > +      * PF_MEMALLOC context, charging must succeed. Charge whole pages
> > +      * directly and pass only the sub-page remainder to obj_cgroup_ch=
arge()
> > +      * to preserve the per-CPU obj_stock byte cache (which is u16-bou=
nded
> > +      * on 64KiB base-page kernels).
> > +      */
> > +     nr_whole_pages =3D size >> PAGE_SHIFT;
> > +     rem =3D size & (PAGE_SIZE - 1);
> > +     if (nr_whole_pages &&
> > +         obj_cgroup_charge_pages(objcg, GFP_KERNEL, nr_whole_pages))
> > +             VM_WARN_ON_ONCE(1);
> > +     if (rem && obj_cgroup_charge(objcg, GFP_KERNEL, rem))
> >               VM_WARN_ON_ONCE(1);
>
> [Severity: Medium]
> Does splitting the batch into separate obj_cgroup_charge_pages() and
> obj_cgroup_charge() calls defeat the charging batching here?
>
> When nr_whole_pages >=3D 1 and rem > 0, obj_cgroup_charge() misses
> consume_obj_stock() with probability rem / PAGE_SIZE and issues a second
> obj_cgroup_charge_pages() call.  Under PF_MEMALLOC reclaim,
> try_charge_memcg() skips restocking memcg_stock.
>
> For 4-page batches in the 2:1 to 4:1 compression range
> (nr_whole_pages =3D=3D 1), that averages 1 + rem / PAGE_SIZE hierarchical
> page_counter_charge() calls per batch, matching the unbatched baseline
> and leaving atomic contention on memcg->memory.usage unchanged.
>
> In addition, on 4KiB base-page kernels, incompressible order-0 pages
> (size =3D=3D PAGE_SIZE, rem =3D=3D 0) now bypass consume_obj_stock() comp=
letely
> instead of consuming cached bytes on-CPU when obj_stock holds at least
> PAGE_SIZE bytes.
>
> Checking consume_obj_stock(objcg, rem) first and, on a miss, charging
> nr_whole_pages + 1 pages in one obj_cgroup_charge_pages() call followed b=
y
> refill_obj_stock(objcg, PAGE_SIZE - rem, false) would cap each batch to a=
t
> most one page charge while keeping obj_stock within u16 on 64KiB kernels.
>

Good catch - thank you for the detailed analysis!

You're right on both counts: splitting the batch into separate
obj_cgroup_charge_pages() and obj_cgroup_charge() calls could still
trigger two hierarchical page_counter_charge() calls when rem misses
obj_stock, and it caused order-0 incompressible pages (size =3D=3D PAGE_SIZ=
E)
to bypass consume_obj_stock() on 4KiB kernels.

In the next version, I'll drop the split in obj_cgroup_charge_zswap_many()
and call obj_cgroup_charge(objcg, GFP_KERNEL, size) directly, while
guarding the consume_obj_stock() fast path inside obj_cgroup_charge()
against the stock->nr_bytes[] bound (OBJ_STOCK_MAX_BYTES: U16_MAX for
PAGE_SHIFT <=3D 16, UINT_MAX otherwise), which is more along the lines
of what Yosry suggested (I think):

  - On 4KiB kernels, batches up to U16_MAX (including order-0
    incompressible pages and typical multi-page batches) hit
    consume_obj_stock() first, and on a miss __obj_cgroup_charge()
    issues a single PAGE_ALIGN(size) page charge and refills the
    sub-page remainder into obj_stock.
  - When size > OBJ_STOCK_MAX_BYTES (e.g. multi-page batches on 64KiB
    kernels), obj_cgroup_charge() skips the guaranteed-miss stock
    lookup, issues a single obj_cgroup_charge_pages() call via
    __obj_cgroup_charge(), and refills remainder <=3D PAGE_SIZE - 1
    (within u16) into obj_stock.

This caps every batch to at most one obj_cgroup_charge_pages() call
while keeping obj_cgroup_charge() simple for generic callers (avoiding a
rem-consumption rollback path on -ENOMEM) and keeping the handling
centralized in obj_cgroup_charge() as also suggested.


> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221064238.73=
33-1-kanchanapsridhar2026@gmail.com?part=3D4

