Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0A24E606A325
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 22:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oRuBuqqk
Received: by kanga.kvack.org (Postfix)
	id 1F9866B05B5; Mon, 30 Nov 2026 17:40:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1D1886B05B6; Mon, 30 Nov 2026 17:40:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0E7036B05B8; Mon, 30 Nov 2026 17:40:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 842356B05B5
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:40:01 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 1A098C0C16
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:40:00 +0000 (UTC)
X-FDA: 85493254560.15.E29A4F7
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	by imf16.hostedemail.com (Postfix) with ESMTP id 183B2180006
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 22:39:57 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=oRuBuqqk;
	spf=pass (imf16.hostedemail.com: domain of jiaqiyan@google.com designates 209.85.128.54 as permitted sender) smtp.mailfrom=jiaqiyan@google.com;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796078398;
	b=e2Xdz7KHV4dFuHJURgQlLg9q5IVoG/jWZ4Vl+LXUYMnhSnnX2lSA1V7SFkrqlDWpi+i5UM
	zmQbSbYVvyxDb+D90XGHno6lj0IQY2ZbeOZHyNa9nQSUvOre+0wfKJmDlTslMGBz+Q6nTV
	yi7YIwmx+J2A7MyVo2u+zN+Ho1g1dXI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796078398;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1YE7a7t8cpTnHrZ8tIZl5HX7FGY1t9dJpCLa2c+gOkY=;
	b=WWAm12w9Q+7Pbya4lgiyk9kQ9VB4ZCl64rhYOSlhC3ABEeWZsE8Hu9VxfeSjImScrNgpJB
	oqDys/CIwz73438XL82Dcmm69iqPNHZIoIbeDh5eoNKtvd4N1I5u20xeo+LgARbW/Gmmf9
	6i2p/tG40L7iCeEsegMyGkQjEfbA4DI=
ARC-Authentication-Results: i=2;
	imf16.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=oRuBuqqk;
	spf=pass (imf16.hostedemail.com: domain of jiaqiyan@google.com designates 209.85.128.54 as permitted sender) smtp.mailfrom=jiaqiyan@google.com;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb845433b8so394315e9.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:39:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796078397; cv=none;
        d=google.com; s=arc-20260327;
        b=ErCJql0R+wDdeoJkbCXmyQVHdC9xmCNNqpnt+sL1hbxy4a8AjhTyzNsyeJBdivmBWu
         NeqTvUw1LBPZW6a7yHufOPHonBkVwk+CbQJ6wftHhb0k0iMjlisIF8fYTNj9fQnazXAT
         KKys8cImZuh7wa5bDmdoOg/nrLS7KXGizuSrcr1o7xJUPhVvZiKnno5e8ehdI1ldHFfl
         cU0BoP5wXzSnj3Pv+6BntxPgoDNvvGwnExxKzJ44l8dsHsNTNEebiS+E34mvRWh9Ms+9
         7wm6XwVRXLzpBEsL9NdtJVRq8ZbRmEtreVg/pVI1zHPaMlKIt0ousxbjrHFiim1xdgp0
         WWYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1YE7a7t8cpTnHrZ8tIZl5HX7FGY1t9dJpCLa2c+gOkY=;
        fh=zK2qEf1UHS+zIheEXXrWRduP3RpW5PV42nJ2S0jiIdU=;
        b=lT2jwK4PuEdoN04x81ke1ELsFuz7SUeMjMABubUGWnKtbLG2Cqcc/ijM8Aucqof4WQ
         MH6WEodryDaCXedjEaI1sEq4EQl9R/4phIOaAD2Vrc0FdPpJGvWKyxW8zSzrpPKxVnIn
         C5sGgPEDtbb55XS67PCGscYZrgRv3UeXyolVWpLVroNzQM1YBlEW42XOUtQEPK1TNHUr
         HHmsrJQaGXt5cgYy+zSTqlE/VCPopam1TMBp8JCQq2+BaAxEHAVJIaKw1Uoe7MVTx89Y
         8iS9RnMmMgSEpSElltssYjsGXCpj4ydSkEHSf7Kp9q/7+CEqzffi4moo8BcVmVoTUv+1
         VxTw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796078397; x=1796683197; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1YE7a7t8cpTnHrZ8tIZl5HX7FGY1t9dJpCLa2c+gOkY=;
        b=oRuBuqqkMBqdWNjW/DRbJ8a8JOGD0w6H40jI47YAi07D5adB2ivtxE7gFVABxazf7Z
         AS3r0T7oN99pPlEv5zhLwExsAZxYdNPyTBUSCIYYY2xZbxq8bJHaj4LkzlU5TVx3/6ZM
         ZUZ+L7bUdwRrUfBBgu44cKiNqmNUYFvQr1RJmv86StQ/F5Yzov5LtmlalZtR2+XeWwJw
         XXrMwUxOLjwRQX88PzFuETkoa0Xfia860nbN1ddEOtzBK2Px2UOq1HY1G1o+m9+dq1gu
         QzC+Y+oa5pp5cSKWZm1tLsqb2lS7Et3QA2PyQTUCmzwdgVvMjGd6P5dd1BKF9t4Uw+Is
         T1cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078397; x=1796683197;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1YE7a7t8cpTnHrZ8tIZl5HX7FGY1t9dJpCLa2c+gOkY=;
        b=PzMonIi6RHem6hVDLAFMV+DDx6qH8gA0dTYLA/meO5HkBKi27fwTlKGrVwecqO22lX
         O/MuEF6faZHHj2BH4g0qv1/DTDMrAXuGsGeLXlihbSKdkauKQYVFtlGuT1pH780o2mcb
         YMPo1ny1lMwQmxyKYdqzuX3FFxGfWi8CzCHXYxRflV0OkoEr7f5dfPHRYg4ONa1+uYUX
         sn37AbAanEQHGIr7om9zhlB1/LE0+zpALmKSdc58qINlgiHnmipqbYw4bYPMDYxepwrm
         4lmqhmrPWhrMpBHXhmSuyzYidg9Ma8wpuuEtAHoHxHHXIkbd0UyCmXyI/devvFNe0UWN
         RwQw==
X-Forwarded-Encrypted: i=1; AL+hErEj8x8kFFUraMspns3pIc7vIAbqYxTJAHB4o+tWsrlhl09V4XdfXVAO091yCjY9gAucwF67EIUBXQ==@kvack.org
X-Gm-Message-State: APuU4Z8oQsWqmnuCWw+xcxg+J3oR+EXx6QTUn2x45EdrxFGQbzSKEp6p
	qQ2VV6nUHnQn1m6MiZ66K4fYMa14K/wqWKjx01+EThZuX8G/2kkvAr5f2PO+1xyxZ63xDtTzUvn
	V1ThPPPk91TkUGL94DNqPdVN5nCg42lVxZkdVzWsk
X-Gm-Gg: AZFdTZcFEzGpc1S03J8W/+nLIeMTRhfeYYuQepmM1pVMSWKCvAs9zQWE+sUZfRYhJo+
	yQZucnOhyYKC9MT2G6+jeyeGkeI93ZTQJIPjXeqmtXgXBQToUr1/jsNI0nMAKHML2GhVnHvKdrv
	VVLfP+tbgfpyaoG0ZQpsaxDmKL20aPb7Tip0v0w4VN5s8nL51XcoOcrHL4SuqUOsO6WvlqZgspg
	zF2ZKC2vc6aNwDnedfEUcZ6DkPavvEEgKj07XJfDM7skFJeQ9kJx1adPDkzP5GkFlNx9ugEaJLv
	FLXF8D+yrej6CRBiTYJ0/XL8judL/nxZKszbVVSP+H/y3hWV37aJQtlc8+SF1J9EK3d0eh8wcjL
	fL9kiwo14zqBvESOI6en5PXxJjhYbOdZV76Fh9KH1LCxCOIl7MSl+eHZRXJB/g7U1mJSa
X-Received: by 2002:a7b:c4c4:0:b0:4bb:a9bb:ba50 with SMTP id
 5b1f17b1804b1-4bba9bbbabdmr3130775e9.3.1796078395807; Mon, 30 Nov 2026
 14:39:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261110053331.2708996-1-jiaqiyan@google.com> <20261110053331.2708996-3-jiaqiyan@google.com>
 <ac843d8d-4415-85f3-6832-e3faf5cfd04f@huawei.com>
In-Reply-To: <ac843d8d-4415-85f3-6832-e3faf5cfd04f@huawei.com>
From: Jiaqi Yan <jiaqiyan@google.com>
Date: Mon, 30 Nov 2026 14:39:43 -0800
X-Gm-Features: Aa3M54o-iPwsuWlxoUt-LnRAfSzP7UIziB90JdsMqK9aFV8EV8addPQtwB4-ZHA
Message-ID: <CACw3F51CU9XQDfUkdiOnb0OOMaQ=c=3vdrOBbAGipHdXmG0SUw@mail.gmail.com>
Subject: Re: [PATCH v7 2/3] mm/page_alloc: only free healthy pages in
 high-order folio
To: Miaohe Lin <linmiaohe@huawei.com>
Cc: osalvador@kernel.org, ljs@kernel.org, ziy@nvidia.com, willy@infradead.org, 
	osalvador@suse.de, jackmanb@google.com, hannes@cmpxchg.org, 
	nao.horiguchi@gmail.com, david@kernel.org, william.roche@oracle.com, 
	tony.luck@intel.com, wangkefeng.wang@huawei.com, jane.chu@oracle.com, 
	akpm@linux-foundation.org, muchun.song@linux.dev, liam@infradead.org, 
	rientjes@google.com, duenwen@google.com, jthoughton@google.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, vbabka@suse.cz, 
	rppt@kernel.org, shuah@kernel.org, surenb@google.com, mhocko@suse.com, 
	boudewijn@delta-utec.com, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 183B2180006
X-Rspam-User:
X-Stat-Signature: 4y7ndc438eqhqc7spw7bd54bhxz4e9ak
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796078397-958493
X-HE-Meta: U2FsdGVkX190cQYkoKVCb8q/WPBtXqS5aLwksuJw8C9BBNbgiuUJ+g73f9+U8BHW7W+PpR86S8px5CEhuJoqDPHtno+76WpXbC1aGsShfss7sRjaIffTmxFm33MCXM+xBBtOmXjmFADpgiex5HPy50+zS4l+5c4tfa8ZUtvzhMpXzfmyRzzJf7o4p3Upf347qYsFnGUJZCNQCpcozTGuf9Rl53fPrU71Pb3TiMRQIAnwbI3HVegljlCoY8RHPD5E0ueYk9YY09eGTi6vTCmw7YCUo4PWF52tLCRFnLZVW6EyVG81dK4JqS1kHL6yGko/yUa3lcbBu2jVw+Zkx4dP8cqz/mwc5Uq2dEHANgII4A6AB1PgkewbcsZ7DW9VdkLIxUqRPWKc1ECC+gO83fa8hS967fOGMm/GIJZIa8OJ4Lp5i4HokDuH0eDj4UGBiP2baChVZLy1pOmoK4+LQZqTQjqBqzJ3RqlphNkT0zOqClWEvULsXvtiL71H8/IQEfiFUlRAyXzHaRRqjrsHPo2Dm+4olm/ZBlNn+lKSTVoWSdPqczGTZ3qqVZ8jzXAIY8huxpVqzmicUm/OPYZxeP4uBBa7QCEjefm3+E4YvHlVfh8GzxrxZUQBTleunHsM6XwdptkV3PfZy94Ed1euTTEJFPHhTWIiHJ6WFVAxUwgy5d7nyC9xyb1AN0XlSVLs77CAWj0f5iy/TT1T3o+UJu9mNzXpO5f4F3W8Z6E0O0o27rYLdN9wd1IYo82m0D+fX69oKHIJZkn7Q9VZ++uQzdaR18rrAVWJkU8DrE5WkA6IYIIFygwcIXILlMJN267lj6g6DeFL+FyNaWjrzTU8kZ77LQ5cwvNuRN7EARoK8PhCQvKNM41bM/pzkV1F1eb6m2A8wiNwaXryRcodgbC3N+DcedSr4WAkOXCcgbuIaTB0u0OQ6U+YjssGv2LHYjAyNxmgOYOJ4X80fBW1v2vsleN
 NCNRfAow
 8BR4JxU2sCZ5E7u9P1rvka0/BZ7JRu2+ndYsRbjYy+8fZJ7w6LKhXbemgzEhNKgD7mHVOEh8TQF30reAEHqvsRdJX/dDRGK4DcnIwi/nAVPwzOXC3I1X0N8DoCP90W8b2Vu5tsFs5Rv4JMVD/e6wArdiKQNpYKV35m69T/dwB+3Ab3rF96owLGHuLj3LlxtGR0Nd/EsM4aU1pGoX+rxoCE/eakPlVGNk/0kROp+hzsZ7JEUj85vPJzqvY9hxIRwLZ5NKBrAx1YADfgk1S+GzRn7Aj9lqAe/i4d8bkoronah7Z+40EP6Wo3ONv3rJtNOtqg/5JuTTpfCmhdyhX5qGcoDpXwf/G6JTfY620O/RGOGcGzrHykxlx4+dymNWW66InJplFch+mEsYaombxwQBtoxJShP15jAK2aPpQRoE4S/v6Z2UPZYUYjHoj276lae1DIodHELXjOuE0FEJrQ+Jza0D9TNuVGAnwHVQjxkHQs57fjKM3G2YGB4GRFMyxhtpH32Zh9QcfFaxUenk/mBzTFkXzOhiezeRR7ihD5WMRmpcXcaTxgF8FxJQu4uKQaKZEtLcbDzmu4EgiWtD+SpAtlM/RXzMoeABh2wtL0ntYSunRtpP2LBPoygR3c8285Bg9IYBB+phBi442mviUtFdg7e9Y4m6K/3yYfLWmJ05S/4w2FVuf6ajQH3qsGN1LJ6hnVkBloseOiG3HWDbH/jq+97pMI7Zg7N1xy0iuADOM/yovpPn3pCpx1/1AGFyyLk1ykOPMgzs9YMBIJG1yBh6FeHW3FNrAb8LR1L4S
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 11:16=E2=80=AFPM Miaohe Lin <linmiaohe@huawei.com> =
wrote:
>
> On 2026/11/10 13:33, Jiaqi Yan wrote:
> > At the end of dissolve_free_hugetlb_folio(), a free HugeTLB folio
> > becomes non-HugeTLB, and it is released to buddy allocator as a
> > high-order folio, e.g. a folio that contains 262144 pages if the
> > folio was a 1G HugeTLB hugepage.
> >
> > This is problematic if the HugeTLB hugepage contained HWPoison
> > subpages. In that case, since buddy allocator does not check
> > HWPoison for non-zero-order folio, the raw HWPoison page can be
> > given out with its buddy page and be re-used by either kernel or
> > userspace.
> >
> > Memory failure recovery (MFR) in kernel does attempt to take raw
> > HWPoison page off buddy allocator after
> > dissolve_free_hugetlb_folio(). However, there is always a time
> > window between dissolve_free_hugetlb_folio() frees a HWPoison
> > high-order folio to buddy allocator and MFR takes HWPoison raw page
> > off buddy allocator. Worse, a free HWPoison HugeTLB folio can also
> > be dissolved outside of MFR, e.g. when shrinking the HugeTLB pool,
> > and then nobody takes its HWPoison pages off buddy allocator.
> >
> > Another similar situation is when a transparent huge page (THP)
> > runs into memory failure but splitting failed. Such THP will
> > eventually be released to buddy allocator when owning userspace
> > processes are gone, but with certain subpages having HWPoison.
> >
> > One obvious way to avoid these problems is to always check
> > PageHWPoison() when allocating pages, which check_new_pages() only
> > does if page sanity checks are enabled. However, it is against the
> > past efforts to reduce sanity check overhead [1,2,3].
> >
> > Instead, keep HWPoison pages out of buddy allocator when freeing a
> > high-order folio. __free_pages_prepare() already walks through all
> > tail pages of a high-order folio to check and clear their flags, so
> > counting PageHWPoison() pages in that loop is cheap, as pointed out
> > by David Hildenbrand [4]. Unlike PG_has_hwpoisoned, which is only
> > maintained for THP, this catches HWPoison pages in any high-order
> > folio, including dissolved HugeTLB folios.
> >
> > If any HWPoison page is found, then after all checks and
> > preparations in __free_pages_prepare() succeed, take a shortcut to
> > the newly introduced free_has_hwpoisoned(), which only frees the
> > healthy pages and excludes the HWPoison ones. __free_pages_prepare()
> > then returns false so that its callers don't free the folio again.
> >
> > free_has_hwpoisoned() iterates through the pages of the folio to
> > identify contiguous ranges of healthy pages. It uses
> > free_prepared_contig_range() to decompose each healthy range into
> > the largest possible chunks of different orders, which are then
> > freed via __free_frozen_pages(). Knowing the number of HWPoison
> > pages from __free_pages_prepare(), it stops scanning once all of
> > them are found, and frees the remaining pages without scanning them.
> >
> > Sanitizing pages at free time (e.g. page poisoning and init_on_free)
> > may write to page contents, which must be avoided for HWPoison
> > pages. So factor it out of __free_pages_prepare() into
> > free_pages_sanitize(), and skip it for a folio that has HWPoison
> > pages. Instead, free_has_hwpoisoned() passes the new FPI_SANITIZE
> > flag to free_prepared_contig_range(), which then sanitizes each
> > healthy chunk right before freeing it.
> >
> > Each excluded HWPoison page is treated like a page that
> > memory_failure() takes off buddy allocator: it is marked
> > PageHWPoisonTakenOff and holds a refcount of 1. Its alloc tag
> > reference is also cleared, as is done for an order-0 HWPoison page
> > in __free_pages_prepare(). This allows unpoison_memory() to put it
> > back to buddy allocator via put_page_back_buddy() instead of leaking
> > it.
> >
> > As a result, memory_failure() no longer needs to take HWPoison pages
> > off buddy allocator after dissolving a HugeTLB folio. For a free
> > HugeTLB folio, or an anonymous one that becomes free after being
> > unmapped, try_memory_failure_hugetlb() and me_huge_page() call
> > __page_handle_poison(), which disables pcplists, dissolves the folio
> > and then calls take_page_off_buddy(). Since the raw HWPoison page
> > never reaches buddy allocator now, take_page_off_buddy() would fail,
> > and memory_failure() would report MF_FAILED.
> >
> > So add __hugepage_handle_poison() for these two callers. It dissolves
> > the folio and then checks whether the raw HWPoison page has been
> > isolated, i.e. is HWPoisonTakenOff. It doesn't test any HugeTLB
> > flags, because the folio may have already been freed, e.g. by
> > folio_put() in me_huge_page() if it was a surplus folio, or by a
> > concurrent dissolve. If the folio's raw_hwp_list is unreliable,
> > __update_and_free_hugetlb_folio() leaks the folio and the raw
> > HWPoison page is not isolated, so memory_failure() still reports
> > MF_FAILED. As free_has_hwpoisoned() already holds a refcount on
> > each isolated page, the callers no longer page_ref_inc() it. Soft
> > offline keeps using __page_handle_poison(), because it marks a page
> > HWPoison only after taking it off buddy allocator.
> >
> > free_has_hwpoisoned() has linear time complexity wrt the number of
> > pages in the folio; the worst case is when the last page of the
> > folio is HWPoison. While the power-of-two decomposition keeps the
> > number of calls to buddy allocator small, the linear scan of pages
> > to identify PageHWPoison() defines the overall time complexity. For
> > a 1G hugepage having 8 HWPoison pages and if the last page is HWPoison,
> > free_has_hwpoisoned() takes in worst case 15x the time free_one_page()
> > takes for a healthy 1G hugepage, measured on a system having 56 Intel
> > Skylake physical cores. The cost is nontrivial but far from triggering
> > soft lockup, and fair for handling exceptional hardware memory errors.
> >
> > This commit message text was reworded with an AI assistant, then
> > reviewed and edited by me. The code changes are my own, but they
> > are reviewed by the AI assistant.
> >
> > [1] https://lore.kernel.org/linux-mm/1460711275-1130-15-git-send-email-=
mgorman@techsingularity.net
> > [2] https://lore.kernel.org/linux-mm/1460711275-1130-16-git-send-email-=
mgorman@techsingularity.net
> > [3] https://lore.kernel.org/all/20230216095131.17336-1-vbabka@suse.cz
> > [4] https://lore.kernel.org/linux-mm/8e48c288-2183-4d58-b69d-5f78344b5d=
a5@kernel.org
> >
> > Assisted-by: Antigravity:claude-opus-5-5
> > Signed-off-by: Jiaqi Yan <jiaqiyan@google.com>
>
> Thanks for update. Some questions below.

Thanks for your review, Miaohe!

>
> > ---
> >  mm/internal.h       |   3 +
> >  mm/memory-failure.c |  52 +++++++++-----
> >  mm/page_alloc.c     | 170 +++++++++++++++++++++++++++++++++++++-------
> >  3 files changed, 183 insertions(+), 42 deletions(-)
> >
> > diff --git a/mm/internal.h b/mm/internal.h
> > index 9b8864a8540a..3ccbf7e4439a 100644
> > --- a/mm/internal.h
> > +++ b/mm/internal.h
> > @@ -1195,6 +1195,9 @@ static inline int unmap_poisoned_folio(struct fol=
io *folio, unsigned long pfn, b
> >  {
> >       return -EBUSY;
> >  }
> > +
> > +static inline void SetPageHWPoisonTakenOff(struct page *page)
> > +{
> > +}
> >  #endif
> >
> >  extern unsigned long  __must_check vm_mmap_pgoff(struct file *, unsign=
ed long,
> > diff --git a/mm/memory-failure.c b/mm/memory-failure.c
> > index b215312f261b..b456e0996ecd 100644
> > --- a/mm/memory-failure.c
> > +++ b/mm/memory-failure.c
> > @@ -214,7 +214,40 @@ static struct rb_root_cached pfn_space_itree =3D R=
B_ROOT_CACHED;
> >
> >  static DEFINE_MUTEX(pfn_space_lock);
> >
> > +static inline bool PageHWPoisonTakenOff(struct page *page)
> > +{
> > +     return PageHWPoison(page) && page_private(page) =3D=3D MAGIC_HWPO=
ISON;
> > +}
> > +
> > +/*
> > + * Only for a HugeTLB page being handled by memory_failure().
> > + * Unlike soft_offline_page(), no HWPoison subpage makes it into
> > + * buddy allocator when the folio is freed, so take_page_off_buddy()
> > + * is unnecessary.
> > + *
> > + * Return values:
> > + *   1:   the folio is dissolved and the page is isolated with
> > + *        HWPoisonTakenOff and refcount=3D1. Caller must not take
> > + *        another refcount.
> > + *   0:   the folio is dissolved but the page is not isolated,
> > + *        e.g. the folio's raw_hwp_list is unreliable.
>
> If folio's raw_hwp_list is unreliable, I think it cannot be dissolved. So
> above comment confused me.

Ah I think "dissolve" is ambiguous and confusing here. For
raw_hwp_unreliable folio, dissolve_free_hugetlb_folio() does return 0
and deemed "success"; however, nothing went to buddy due to
raw_hwp_unreliable. How about I say: "the folio has left the HugeTLB
pool but the page is not isolated."

BTW, I am working on a change to free_huge_folio(), which can remove
__hugepage_handle_poison() entirely. See
https://lore.kernel.org/linux-mm/CACw3F53Q-h0jHH_JChMqojp6R_Zwx4DuD_Mte3Ve5=
CWc=3D01Z8A@mail.gmail.com.


>
> > + *   < 0: failed to dissolve folio.
> > + */
> > +static int __hugepage_handle_poison(struct page *page)
>
> ...
>
> > +/*
> > + * Returns
> > + * - true: checks and preparations all good, caller can proceed freein=
g.
> > + * - false: do not proceed freeing for one of the following reasons:
> > + *   1. Some check failed so it is not safe to proceed freeing.
> > + *   2. A compound page has some HWPoison pages. The healthy pages
> > + *      are already safely freed, and the HWPoison ones isolated.
> > + */
> >  static __always_inline bool __free_pages_prepare(struct page *page,
> >               unsigned int order, fpi_t fpi_flags)
> >  {
> >       int bad =3D 0;
> > -     bool skip_kasan_poison =3D should_skip_kasan_poison(page);
> > -     bool init =3D want_init_on_free();
> >       bool compound =3D PageCompound(page);
> >       struct folio *folio =3D page_folio(page);
> > +     unsigned int num_hwpoisoned =3D 0;
> >
> >       if (fpi_flags & FPI_PREPARED)
> >               return true;
> > @@ -1376,6 +1437,7 @@ static __always_inline bool __free_pages_prepare(=
struct page *page,
> >                       folio->_nr_pages =3D 0;
> >  #endif
> >               }
> > +             num_hwpoisoned +=3D PageHWPoison(page);
> >               for (i =3D 1; i < (1 << order); i++) {
> >                       struct page *tail_page =3D page + i;
> >
> > @@ -1394,6 +1456,7 @@ static __always_inline bool __free_pages_prepare(=
struct page *page,
> >                               }
> >                       }
> >                       tail_page->flags.f &=3D ~PAGE_FLAGS_CHECK_AT_PREP=
;
> > +                     num_hwpoisoned +=3D PageHWPoison(tail_page);
> >               }
> >       }
> >       if (folio_test_anon(folio)) {
> > @@ -1425,34 +1488,20 @@ static __always_inline bool __free_pages_prepar=
e(struct page *page,
> >                                          PAGE_SIZE << order);
> >       }
> >
> > -     kernel_poison_pages(page, 1 << order);
> > -
> >       /*
> > -      * As memory initialization might be integrated into KASAN,
> > -      * KASAN poisoning and memory initialization code must be
> > -      * kept together to avoid discrepancies in behavior.
> > +      * After breaking down compound page and dealing with page metada=
ta
> > +      * (e.g. page owner and page alloc tags), take a shortcut if this
> > +      * was a compound page containing certain HWPoison subpages.
> >        *
> > -      * With hardware tag-based KASAN, memory tags must be set before =
the
> > -      * page becomes unavailable via debug_pagealloc or arch_free_page=
.
> > +      * Pass FPI_SANITIZE to only free_pages_sanitize() healthy pages.
> >        */
> > -     if (!skip_kasan_poison) {
> > -             kasan_poison_pages(page, order, init);
> > -
> > -             /* Memory is already initialized if KASAN did it internal=
ly. */
> > -             if (kasan_has_integrated_init())
> > -                     init =3D false;
> > +     if (unlikely(num_hwpoisoned)) {
> > +             free_has_hwpoisoned(page, order, num_hwpoisoned,
> > +                                 fpi_flags | FPI_SANITIZE);
> > +             return false;
>
> There is free_page_is_bad check above this:
>         if (is_check_pages_enabled()) {
>                 if (free_page_is_bad(page))
>                         bad++;
>                 if (bad)
>                         return false;
>         }
>
> It can return early if bad is true. In this case, free_has_hwpoisoned can=
not handle
> the hwpoisoned subpages. Is this expected behavior?

Yes, that is expected and safe: the whole folio is leaked if any bad
check fails; neither healthy nor HWPoison page reaches buddy.

>
> >       }
> > -     if (init)
> > -             clear_highpages_kasan_tagged(page, 1 << order);
> > -
> > -     /*
> > -      * arch_free_page() can make the page's contents inaccessible.  s=
390
> > -      * does this.  So nothing which can access the page's contents sh=
ould
> > -      * happen after this.
> > -      */
> > -     arch_free_page(page, order);
> >
> > -     debug_pagealloc_unmap_pages(page, 1 << order);
> > +     free_pages_sanitize(page, order);
> >
> >       return true;
> >  }
> > @@ -7059,7 +7108,14 @@ static void free_prepared_contig_range(struct pa=
ge *page,
> >               /*
> >                * Free the chunk as a single block. Our caller has alrea=
dy
> >                * called free_pages_prepare() for each order-0 page.
> > +              *
> > +              * If the original compound page has HWPoison page,
> > +              * free_pages_prepare() has to skip sanitize at that time=
,
> > +              * but now it is good time to do that.
> >                */
> > +             if (fpi_flags & FPI_SANITIZE)
> > +                     free_pages_sanitize(page, order);
> > +
> >               __free_frozen_pages(page, order, fpi_flags | FPI_PREPARED=
);
> >
> >               pfn +=3D 1UL << order;
> > @@ -7141,6 +7197,69 @@ void __free_contig_range(unsigned long pfn, unsi=
gned long nr_pages)
> >       __free_contig_range_common(pfn, nr_pages, /* is_frozen=3D */ fals=
e);
> >  }
> >
> > +/*
> > + * Given some contiguous pages that have num_hwpoisoned HWPoison page(=
s),
> > + * free only the healthy ones.
> > + *
> > + * Used at the end of __free_pages_prepare(). Even if having HWPoison =
pages,
> > + * breaking down compound page and clearing metadata (e.g. page owner,=
 alloc
> > + * tag) can be done together during __free_pages_prepare(), which simp=
lifies
> > + * the splitting here: unlike __split_unmapped_folio(), there is no ne=
ed to
> > + * turn split pages into a compound page or to carry metadata.
> > + *
> > + * It scans every raw page of the compound page and causes nontrivial =
overhead.
> > + * So only use this when the compound page contains HWPoison page(s).
> > + *
> > + * This implementation needs rework in memdesc world.
> > + */
> > +static void free_has_hwpoisoned(struct page *page, unsigned int order,
> > +                             unsigned int num_hwpoisoned,
> > +                             fpi_t fpi_flags)
>
> There are codes for order =3D 0 in __free_pages_prepare:
>
>         if (unlikely(PageHWPoison(page)) && !order) {
>                 /* Do not let hwpoison pages hit pcplists/buddy */
>                 reset_page_owner(page, order);
>                 page_table_check_free(page, order);
>                 pgalloc_tag_sub(page, 1 << order);
>
>                 /*
>                  * The page is isolated and accounted for.
>                  * Mark the codetag as empty to avoid accounting error
>                  * when the page is freed by unpoison_memory().
>                  */
>                 clear_page_tag_ref(page);
>                 return false;
>         }
>
> Can free_has_hwpoisoned also handle order=3D0 pages? This way, the hwpois=
on-related handling code
> can be centralized here.

Yes, free_has_hwpoisoned() can handle a 0-order page. I can do this in
a separate commit, not folded into this commit, because once we leave
free_has_hwpoisoned() to handle the 0-order page, its end state will
be refcount=3D=3D1 and HWPoisonTakenOff. This is a behavior change from
today's: refcount=3D=3D0 and no HWPoisonTakenOff.

The end state matters to unpoison_memory(). Today unpoison_memory()
only calls folio_test_clear_hwpoison() as the page's refcount is 0. So
after unpoison the page is not freed to buddy. In comparison I think
the new end state is better: after handled by free_has_hwpoisoned(),
__get_unpoison_page() sees PageHWPoisonTakenOff so unpoison_memory()
calls put_page_back_buddy() to free it to buddy.

>
> > +{
> > +     unsigned long curr =3D page_to_pfn(page);
> > +     unsigned long end_pfn =3D curr + (1UL << order);
> > +     unsigned long next;
> > +     struct page *hwpoisoned;
> > +
> > +     while (curr < end_pfn) {
> > +             if (!num_hwpoisoned) {
> > +                     /* No more HWPoison page in [curr, end_pfn) */
> > +                     free_prepared_contig_range(pfn_to_page(curr),
> > +                                                end_pfn - curr, fpi_fl=
ags);
> > +                     break;
> > +             }
> > +
> > +             next =3D curr;
> > +             while (next < end_pfn && !PageHWPoison(pfn_to_page(next))=
)
> > +                     ++next;
> > +
> > +             if (next !=3D end_pfn) {
>
> We reach here with num_hwpoisoned !=3D 0. So next can not be equal to end=
_pfn?

Yes, we can take the block out of "if (next !=3D end_pfn)" and remove
"if (next =3D=3D end_pfn) break" too.

One thing I want to add: unpoison_memory() on a page whose refcount is
0 (its ghp =3D=3D 0 path) does TestClearPageHWPoison() without any lock
the free path holds. If that races with the free, the scan runs to
end_pfn. So I'd like to make it visible by:

    if (WARN_ON_ONCE(next =3D=3D end_pfn))
        break;

>
> > +                     hwpoisoned =3D pfn_to_page(next);
> > +                     /*
> > +                      * Avoid accounting error when the page is freed
> > +                      * by unpoison_memory().
> > +                      */
> > +                     clear_page_tag_ref(hwpoisoned);
> > +                     /*
> > +                      * unpoison_memory() will put_page_back_buddy()
> > +                      * for HWPoisonTakenOff pages. Increment refcount
> > +                      * to avoid VM_BUG() from put_page_testzero().
> > +                      */
> > +                     page_ref_inc(hwpoisoned);
> > +                     SetPageHWPoisonTakenOff(hwpoisoned);
> > +                     --num_hwpoisoned;
> > +             }
> > +
> > +             free_prepared_contig_range(pfn_to_page(curr), next - curr=
,
> > +                                        fpi_flags);
> > +
> > +             if (next =3D=3D end_pfn)
>
> Ditto.
>
> Thanks.
> .

