Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 186FE606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 00:35:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CBCw8VP/
Received: by kanga.kvack.org (Postfix)
	id 99CC56B05DA; Wed,  9 Dec 2026 19:35:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 926556B05DB; Wed,  9 Dec 2026 19:35:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7EE076B05DC; Wed,  9 Dec 2026 19:35:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 458946B05DA
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:35:26 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B41FD1405AF
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:35:25 +0000 (UTC)
X-FDA: 85526204610.16.2A7CDDC
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	by imf02.hostedemail.com (Postfix) with ESMTP id BC2EF8000F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:35:23 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="CBCw8VP/";
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf02.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.50 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796862923;
	b=G9Oncniaeh7uQhvrXD893JAmbMTxbjDWQF5PqSSYIx0rUt5Dw9gOmFQUU7v3CaTJmj/qBP
	HtbOInEH8hCgwwbEuvOIZQZxJQ2m1ndWn9Ep2Pyorug2TBNJJbSRkv7QivT0ZfyKhALn7a
	xur0i4i+xWaZI946swMpt0yWcsUP4HI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796862923;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Vln8N5kjUH+m3Xmk083jaqAEkaVWRbmLn2BSulmFcOM=;
	b=kjNLHAIEabSHdK91fYtGAqfiGmNGpll9kt1cWr05bFAE6x8krwYrSJq8RMnr/zycDCOi/1
	DyrQdtUyapfnO9GDqrPPpyiaC29Zx31KpGcj05HffZjRvzICAgsRcdzc3DlC/ag74yURrI
	4/9tWSZWoaO6r7i+INwt6OOqHCzd0/0=
ARC-Authentication-Results: i=2;
	imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="CBCw8VP/";
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf02.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.50 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a357b1c649so971165f8f.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 16:35:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796862922; cv=none;
        d=google.com; s=arc-20260327;
        b=AWw/MTdnb+KgBZhn+E5DP2s5Iat7zLFL2xVMGMqGerHIgJh9l3XQ9RgrbDNPrpPgA4
         E/nNNIHybCE0fXc8SfsZa1mO5ZZFZG5wZkL1Cw3EV4mnfFv7yyULOttzx15n2ME2cZc4
         5P/ueg2fdX/FV2ZbPBGerelboIeXPXoi3RIGfHJvM71EBSZpdwUrG7QG3ODgwYwLOA2K
         Hw70VpLNJL7pe5p73GMi0g/V64yYDie7srJYGTrG8o4fcyVSNAxQ2j4E4YKYQBO7BmLc
         1N8kL63FErgHWxV9lbApZuHKSpi7zZx53vvpY4gdwhTozAr6dAQU5tqtXfAuQ84n/5QA
         7QNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Vln8N5kjUH+m3Xmk083jaqAEkaVWRbmLn2BSulmFcOM=;
        fh=SVhSYWN3PL1vjZS6vVOBUucRkivGhfe/gVPIT3Ngn+U=;
        b=TwA/gsKoQZ2wt36l/gLTN3CtJWiwNVckn259+XITjycOzSDd7ZSlDNDL0MzO9z0pgn
         Wn/GW/8C/OHNxCL3/AD8eegAWIJKp+iwwOsGceitrJ/pdhk02w1XLjg/FuIk7JCPd2vp
         1hsoiLoLmFWTkbvJiyGBl7vDZW9Kt7pVQFnhqjvEghqvhK/gXiCf+2hWMrscPxDXklbM
         GUpkwk/HJLL7qBBpXPikxaba9Pb/5IQS/GzV9qOFt9OgZ5EobOa3Up9jZBeaWHVbWk6P
         wjyphNEB3aD+MlYuyNgsGgdbDXlgYhkdEsrtts3rDzlBMIxFFnvnBkth8TaptlKjM9k2
         ho5w==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796862922; x=1797467722; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Vln8N5kjUH+m3Xmk083jaqAEkaVWRbmLn2BSulmFcOM=;
        b=CBCw8VP/WodidySk17FqenQLJ/ox0Tt2GTjhJMF44tLKcCLuB5/K/ZBTnGZcOVBj3d
         eQ/vLK+hTVWiVa/40Kcmwc0ntGQQq+gI8PI0OW4lVmotA4LF/L6XA+6TWm4IDDOX0l3f
         yn26WjwfydKs5DIBfSC3tPSp6fYgYiQM7Iw1pjGL489+PR5jBRODJmYAqY/2FMwnrooK
         ZWnczWSaWXCgBA1IPM3Seiv0jX5Aufh+D8h+61Nr82l1wwzuoquGLDUIIHx/CgrRO8tn
         Jf/KXqfL0FUPnuoGMZ2Js03mC9IvveIxtfGpIAhYOtsvCeM6efjGudrhPvV5nBmLxdMa
         1iGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862922; x=1797467722;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vln8N5kjUH+m3Xmk083jaqAEkaVWRbmLn2BSulmFcOM=;
        b=tjWWkFLUgavlOYkXdlGShCuX++Qiyd6fYjbE0lZzwl1sPtRx+YZmIokSaMT7fN2lQn
         QTyKFwbKh0sFP/suXPKAqxIODjx7tJ27xfXw3/vdpghP7rSgfRIrBNhfYTSzudAOWVbg
         Uode6hQoIu9Ne3AfcGW5Og/XxK6bj2q1ReUPW06SJN0i4pKUF272sFYrBu/04jVZcHOH
         idKm8fLEsK4bko1JhezFY/aGKkCCmaMur+WRvZPUcj/AiMRDbd4f8r0WzI8sk8Pg3yKf
         79kZpCZAPpUFSSjVj0XPtPxyiI9GC1o+IcVByfpI9f0tCMkc8YtqjyOgGLjM7+hJDfx6
         SVqw==
X-Forwarded-Encrypted: i=1; AL+hErHw46boC5nb/QGiMu8ULdU5BDNgOxouhGpznkB4Hwvn9ohBUu4QaFglHW7I9a0eTbZhWKK1Cu7+UA==@kvack.org
X-Gm-Message-State: AB4q+uGq5BfNJ0rQhuN647nDyg0YxLwbs8GECnNBbHrrTljDbMkL4t6R
	j1CpBDaMdm/xxbvvvCUaMLgbmdFkhzlxHosCuIjWn3iJ80hI7NETqYRfiHROvBcH22Aa3B1Rn4y
	dh/cv//Vy6tQlDq6cuSodjWr5RvhnEafugS5HFK0=
X-Gm-Gg: AZFdTZen6BMstuIH6uqzyOYzJ2x4bGksaG0dJhnMcq+K5odde3X7czlqP3swK/hDmxD
	GAVbAVnei5FG7jka05wtIYPQ9Nr5qa2yq39hdSEWxZaPI9dOx9hHQHZczHtlzvf1TYThX5KjV0u
	Zl2fsffZXS9qKvLHeZ1oy3w6dEJzTzxp86OrPcCYmDaszyc96Km8BPGolgX5ObKpRbYWFeyI/Vd
	rV7oLtB5gGhncO1qUjBR+MAhf0jWHalwwJ4LYvbGp6FcWN5ihRWfuzPaCmM652r8YawgSn7AxXO
	tJCAlydM9catQVPfFM/O1mDxvlWuUb2Gyh0nVGB0Vxp9JM9oayLBCD+eo3PqCRUhVyjDcbBUq6s
	lhzphteKRSUVCJYmrx+k/W/pK9Al43uXeLeo8ZKtQ6Ha3QV5M/RofZ2cNedv8brgGlU4nhMr4xH
	iZ6bId0X4JLTX2F+slKImykMKekAHu8CBGGdENQ4T0uPyzRM0clKiN
X-Received: by 2002:a05:6000:238a:b0:4ba:e268:831a with SMTP id
 ffacd0b85a97d-4e040bf7578mr8100648f8f.6.1796862922323; Wed, 09 Dec 2026
 16:35:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209194716.661271-1-yosry@kernel.org> <CAKEwX=PTbwv=FKpK9PtWvez+YVnyeMN+xKyL9dxse4dQUx-ohA@mail.gmail.com>
 <CAO9r8zNU4MUPqzn4nGMmFaTTR=DuX01_yQwQX2q=-5SAf3L2pg@mail.gmail.com>
In-Reply-To: <CAO9r8zNU4MUPqzn4nGMmFaTTR=DuX01_yQwQX2q=-5SAf3L2pg@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 10 Dec 2026 07:35:10 +0700
X-Gm-Features: Aa3M54pzTvDZJPxXreY3L3wZdIjWPx2t1S5ckn1y_Kjq95B_ELUZ-oX2zJ1pvCk
Message-ID: <CAKEwX=PujKxAp82gAzpus5hPiuk9oDB74PMCRVHPNgmsjiN3AQ@mail.gmail.com>
Subject: Re: [PATCH] mm: zswap: avoid OOM kills during zswap writeback
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Chris Mason <mason@kernel.org>, Alexandre Ghiti <alex@ghiti.fr>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: n45pzmcrh4x49hm4i75fbnrigop65nkp
X-Rspam-User:
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: BC2EF8000F
X-Rspamd-Server: rspam01
X-HE-Tag: 1796862923-71026
X-HE-Meta: U2FsdGVkX1+4B79fKHObJkCeIShbdvtZaTCt1wI840yzQ618lrb4+BDYge2/n2LCQMTK39GsQt0crXotAcV2FsRk8RG/qEc//EaKsSczHyUM+cfK67lewJ8UL8/jxYW/kzUikbxo2jH8h1/m6TpOzAPdVfqDSaYvkTpR4Y7SUf3Uek34f0gAvQTXErzN7o8Hbe8sijGxqgPfE8Ct12MR/d0g8cyPFjbgONdovQ+3z85T7Vj1+ImqknXcHuRVjTitrbXp++55xtiDIvmu6NjMvIhgC5AUp6oU6lZcMvGOvtbMslU+5PupQinz1cJtXUy5kdwFdBIQ85ZmspvQfSHhmlV6EhV78dQ/C2bBCYVR4XMbyP+lfQhJtZ2sNscrcPMrseRhv2zMvhM3pbZ/JvS/xQhNpMGUMIBwJPGzigDfXfNWiEzAAOEnjjart7Wnje2EOt/tXhAK8eY8EEB0ONAit28cZXYvryn2CsKq7kDwb6xO0zET3YSmDarpx+6IsMq1iu0nG731dQXgYeu763Xct0QjZYe4nm4YFfn0KuqzDR8XyYBxk8TSxo8TMP+NKmy9Lk1tkyMlc1E3TeuXknDKNai4V+5FygTJl9BNTagt9+JC2gxEOFpcr7KW/Q089dAmWWGbkqIBDFaa1yVZK5je4zGVYfNf99c0qSqxon6JeM9I+0ZwkBLDdxTdbiH7KfZzzGzd2EufuHuA3UfoaW29h+ur2ol9rQy/tC4Sk4jDjG724ocSDluNFxHW37kN7o4niX/7SiBMG+IHc7T0QLps4pP52FkEROfvEHx+/M6x3kRvV2apDBEH8Ci+eQgPS0jsLOgTIxqwFvx7qBphEcfFy2jkuEBlINWnzB2UOPISvVc794mme5KMLvIFFKfS2kSwnLK8S5zdW705z1opI3Vfx6Bi8ec6Jluj8Owfb2RiEM6RUP83dknDeDIeMnNRz4sF0wDJP5U0yhWgviVOsJC
 a7Esaj00
 StuUEp+N9xWSqZD22mbdDHzzPAD5kdTUMKDKuADEsST/AVytRhyMHFUZ1AqOwDkJKQ+fmrgyETlT4Fl9pCtn3ubnpAxAOj0Jmdtdh4IIvojA4bBXkf6zh5eh63GpT4sWDwNT2yOt+Pa7Yn0DkI5Ly7kCHsnG/BsVOC905nLMmJ+4CMmDn78C6IRluacrDdg19Jj7YfKucir0USVUvLQlHKxq3O3WYInxUOuFmejoTHmA2HQvtq77imvSm/yTrqHhKC256grF9wYGk+lN8A4sCaUfmFnuZNT7dPbjSu44mvihLk1XRbm32qliRoQvMk8z1evkb5yG6o3ZY104M388xPyHKYkn+V0aJXsvQ6H0ILpeA2evqrA7G+Shj+v0vg57SKcr8fu9Ari4Z9q2tGck/6SXRt6HspSVG15xfCbGj2BPfNbETzeaN3qRZAFHhcoohSZTnqUc1SOfiKIsLQjDsZAoZs09GJ6vBtMGF9EeCoXxiOb6IZeB9gU69JlLC1G9SDV4aM2uMze9k9P4PRWhcmfg9v2iPx4ziIIZIrtH9tXuGbI7ZYxlFNWA5QOrfAx7QYCrzmqM5fHH93bU0N6oqsgmRx97lCDu1OSV7ZoPgq6XNUytQhz70ywv5bkGY2Xd4N5I/A7sOcUV45qU1ViqZ89IHN/7SctT/tqH/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 7:24=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> On Wed, Dec 9, 2026 at 4:06=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrot=
e:
>
> I don't think it matters much. For memcg charging, PF_MEMALLOC is
> checked before __GFP_NORETRY anyway.
>
> In the page allocator, the only difference I can spot is this:
>
>           /* Caller is not willing to reclaim, we can't balance anything =
*/
>           if (!can_direct_reclaim) {
>                   /*
>                    * Reclaim/compaction cannot run, so defrag_mode's stra=
tegy
>                    * of enforcing ALLOC_NOFRAGMENT cannot be fulfilled. A=
llow
>                    * fallbacks rather than failing the allocation outrigh=
t.
>                    * Not for __GFP_NORETRY: those have a cheap lower orde=
r
>                    * fallback, so failing beats fragmenting.
>                    */
>                   if (defrag_mode && (alloc_flags & ALLOC_NOFRAGMENT) &&
>                       !(gfp_mask & __GFP_NORETRY) &&
>                       (gfp_mask & __GFP_KSWAPD_RECLAIM)) {
>                           alloc_flags &=3D ~ALLOC_NOFRAGMENT;
>                           goto retry;
>                   }
>                   goto nopage;
>           }
>
> Here, the difference would be that writeback allocations will no
> longer clear ALLOC_NOFRAGMENT in some cases and won't allow fallbacks.
> So if the memory is fragmented we'll prefer failing the zswap shrinker
> than fragmenting memory further (e.g. by falling back to a movable
> block). Practically, since the allocation has access to reserves, I
> don't think a fallback would actually be needed.

Neato - thanks for digging into memcg and page allocator code to double che=
ck :)

Acked-by: Nhat Pham <nphamcs@gmail.com>

