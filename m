Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F1E2A606A323
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 20:01:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N10o37vf
Received: by kanga.kvack.org (Postfix)
	id B4B046B05B0; Sat, 28 Nov 2026 15:01:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AD5596B05B1; Sat, 28 Nov 2026 15:01:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 975116B05B2; Sat, 28 Nov 2026 15:01:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 657216B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 15:01:46 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B7E5740740
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 20:01:45 +0000 (UTC)
X-FDA: 85485598170.04.C0B6F88
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	by imf20.hostedemail.com (Postfix) with ESMTP id B6FB01C0015
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 20:01:43 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=N10o37vf;
	spf=pass (imf20.hostedemail.com: domain of jiaqiyan@google.com designates 209.85.128.42 as permitted sender) smtp.mailfrom=jiaqiyan@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1795896103;
	b=vpXy18NyiCrHVagOLsWD9qWHiZJfzf6xhOKZOoBvTP/v7Lj0W7Ib2azkkJPHVDoZLMhjrd
	I+UnOinov9QDB7XyABH46DMqDw+By5AE4hJUYq8sOBAxOn+Apq95UKCBxEetddHzht6i3X
	Iqxkn7nv4yEdJIkPWC/mpZplA0SNGMw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795896103;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uf4mmNKgKW9taVn1FfHFbhlFQd+U+4+Cu1Pl6vSy6hE=;
	b=BtcS6bhM333lJRTZn8yQyuiKPpCbErF+2i/mvYDzeOo8DNg//TYZm1PLNhjDx4Yyn09e3V
	plPhXlZJAZQBxaPhpPJ6lyxyqT67gRjD6yt4KyRKJdWyVeaBnRLpr9mseL85g35mbpMh2c
	xPVPok/ngHHFHAX+o0J8lQ+1XjmWKZk=
ARC-Authentication-Results: i=2;
	imf20.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=N10o37vf;
	spf=pass (imf20.hostedemail.com: domain of jiaqiyan@google.com designates 209.85.128.42 as permitted sender) smtp.mailfrom=jiaqiyan@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb845433b8so326255e9.0
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 12:01:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795896102; cv=none;
        d=google.com; s=arc-20260327;
        b=a7eldAers0Xoqo5Qpgr937kbBX7FGB4kkxJpL9Eix26OUk7C7gY4NzkLypMhRGnKbM
         h033xGd1PS0Dm2XtYUYQ0QqjM3r4G4n1t62KJJnHWvyBA6FOYqwKX5FEGadYQBdeUiTs
         8HclShBIxSh3o8U3vcwRlGhvgv4KpgHbRhulNuOQoyMOnrJJN7/wLsn0sbQ+uNuBcuKv
         X9/bnV0li0MwJTvT1qNXcQcrgPQk3SN70iVqr4rj+Ya8e5xcQ2L9GllaWgCx2PgxlXIP
         IEJytV/PDrFG8kvW3XV3UP9qPsFmAYKlX+WRzCrlyS1nmnghwazC5MgOpNwWD5rYQ8HJ
         zpKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uf4mmNKgKW9taVn1FfHFbhlFQd+U+4+Cu1Pl6vSy6hE=;
        fh=xEtyH8QyLJun3cfYUHPHafs0kTM5+ZHaqGeheTcd08Q=;
        b=T5TiQwvQd5quGAZBlo/082oAMj4EJLvR3N2l2tsepkkr2ry0dbgPG82sTYpZch1DUl
         q6DVQLYeVQvu57UQS0lTgzfNJjYxpURVvpm3ZBv3dtPj2wLSDHGRjL/CH3qNjY6K2R20
         4iCAVgB8CqVjXAFok8irdVN7yeX7v778Q8P+WxtBvYtWlCMw1F6Vgo9eyPvACfsJcaQ7
         xVfxdhi5jCPt6ealYMTzJq73WhgPQucqesc+VnwqLYllR0jKsKv1R5dT2dA8do43bouH
         ZTpHChGIIi7Lb7NC60nluUFGkp11HcQVEI85SWznbcqI8GlfeQlo5QscNAurM/uaClNt
         Vd8A==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795896102; x=1796500902; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uf4mmNKgKW9taVn1FfHFbhlFQd+U+4+Cu1Pl6vSy6hE=;
        b=N10o37vf1zELK/X5aVZH1p8e31hsaOuh+mzwooZUqAbpidjgbs7oRVhhp6u/KmVuho
         SApyTXhYA2QvcR4OSkddEe9yzkBXPbVDR38y+ZkBDygbgn4umM127KxorL38tJQMTzvX
         ZRYRZIWvdnAg6jrbo+gu8BKYRaPn69GAyaNbVTcWMo1Q6COHDqNBOC1GyxqH147aoWOg
         IxJDYDJkAf3UpvGqyVFQ5DW5yCj+83jfMWf28HRNbTmYfUUM9EbBexMS+a/+7V+tXoCD
         FLwTO1KBoY8uJ/DVFhMR/JBv3Vjdx5DJb69Z3coa4UOsAbknYv/rpdGK4DPLW8TtRyD0
         XHKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795896102; x=1796500902;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uf4mmNKgKW9taVn1FfHFbhlFQd+U+4+Cu1Pl6vSy6hE=;
        b=hFUztS+3FF2N9BuqOO8Y748oTWJ15X5iWME+wYr8O5l3afsXy+97Gtt9YQfhoAQP9Y
         E4X1rsYshYlAgM6VIR2M4+JgKfRmRrouAcfEAmiMEm+wMd/RbzLcWbe7hOPnkv0zMAEl
         SyIf5TKNMG4myvL8S5BBTaKZDJr4oRpxkzhYJVNd9SSVrhoiUCFoJoaaemHW/bQU8CRc
         8M9vimeXoCW++EK0JfKz3Z8Umq/BK+wRop4Cm16aSo/MMon+hTWhlPrhoOzv3mBJzFA9
         UgQT+NJPrOwm39EjSo47djRdq6SSFK17PMyxAxgRCsDN3LWs2ciiKxrRRCP2q51Q1GzE
         GMwg==
X-Forwarded-Encrypted: i=1; AL+hErE47M9OMsGWR59r6FvjiSykg1jZDVuM+XVpEFOyz7B3EwpdkD+vmNV2/se3DgO1HmSpigZLXQbm3A==@kvack.org
X-Gm-Message-State: APuU4Z9FUkHGzkuPpjZsxM5MyJpIdBZxB4qDgjAllwhExEawX9sKDqkg
	XsUsaGk1TUjVVhKCkw/g29RMdmcSvbK+VSMwAjxIjQNUYuUqIHo8KQfVTLbu+gBtQSdRTD2BWAa
	ogwwFFbBhJZY8K6Oo0Xsiu93EaxF52oOMcXH1Okc8
X-Gm-Gg: AZFdTZfo0fuEQlIkJ+8JWnFPXiEXOXTacpBAmcmaYMGfImNhyBeFeqS3F4qD9joX/Qc
	b9rhz/4V6kH6YR7zwpJGt/PRyk2ghLfW6338WpHQId06HmA2QX/AeSu7fJankJfF3W0R9KqRY4E
	tzrgBjwNn7rkFWUtBwUVsvwjw8Pqiy7+3aGsxexxfhmDdgpSf0oCYS73BUu5xIzuKYPRbk+DwfI
	WZbYWVa4enFBglS+wQZ1KKNtm+W8e2jOdXk+BaEErLsSH23YWAzM966EfDFQlDdBep1QgK9ndNg
	TmP7hR8LuTE3lCNjVm+LKz9orEjZ5pWKaRfttqIvZqphD/Ya3tE46TaVkrNaTUwWxZA9q0uUcem
	TOFI8dhnm+BbHUcLGdeQ/4EaYCQqRB3il7c0AtNeydMWrbaFNFBcLqPkE4TZaB2Rtt8341Mu+1Y
	MF5TTyGPpHcVJKyGu3
X-Received: by 2002:a05:600c:4e43:b0:4bb:6040:3726 with SMTP id
 5b1f17b1804b1-4bb90bd9faemr8057495e9.5.1795896101816; Sat, 28 Nov 2026
 12:01:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261115160105.2507650-1-jiaqiyan@google.com> <20261115160105.2507650-2-jiaqiyan@google.com>
 <avvdFHtnw2BlE5Vq@chrisdown.name>
In-Reply-To: <avvdFHtnw2BlE5Vq@chrisdown.name>
From: Jiaqi Yan <jiaqiyan@google.com>
Date: Sat, 28 Nov 2026 12:01:28 -0800
X-Gm-Features: Aa3M54oLN1h6y64f-qo2CyZ0twaAUkYhIZG0NEXwKlPxgPS9dXuuqPOaq1hmY7g
Message-ID: <CACw3F53Q-h0jHH_JChMqojp6R_Zwx4DuD_Mte3Ve5CWc=01Z8A@mail.gmail.com>
Subject: Re: [PATCH v4 1/3] mm: memfd/hugetlb: memfd-based userspace HugeTLB
 MFR policy
To: Chris Down <chris@chrisdown.name>
Cc: linmiaohe@huawei.com, muchun.song@linux.dev, nao.horiguchi@gmail.com, 
	william.roche@oracle.com, ljs@kernel.org, vbabka@kernel.org, 
	tony.luck@intel.com, wangkefeng.wang@huawei.com, willy@infradead.org, 
	akpm@linux-foundation.org, osalvador@suse.de, rientjes@google.com, 
	duenwen@google.com, jthoughton@google.com, jgg@nvidia.com, ankita@nvidia.com, 
	peterx@redhat.com, sidhartha.kumar@oracle.com, ziy@nvidia.com, 
	skhan@linuxfoundation.org, corbet@lwn.net, david@kernel.org, 
	dave.hansen@linux.intel.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: B6FB01C0015
X-Rspam-User:
X-Stat-Signature: y7s5t13a37i91zerrsocb33w8k1ebdrb
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1795896103-792599
X-HE-Meta: U2FsdGVkX19NRzZ0JeBnFCfv1EgeLF0+HK+KWlxk9iIgY0d1A3WRqA0GDE2SeDfb4qW84kQbHPy+mU8uUHDt4mLS4I2iR0+cC0Jld5Ein4BanyoFI5Dc/lc7R3/oBoP8hW2ieykSI6tiu9R6kxqdwQaTFrH1pINQBn2oaeYB9ZL6X53e0dxIbCwaQTLhOnOF1z0RvM92NZoDkCGAyoFACnG9TBkgH57GZSNOoJ9VKeYrFSfv/ENX7NnoBIO8FozkZMGTTwU0cXvK9Ow433xa2B0yXyLL5c5dyhnxeqtLDeEMiq46uexXTEXP6+Fmqv1L4hxKFfi0W+P6bjEo5DGCZ8Ct72pAUP27JjoSfNzg8pRTLdsDJLRc2IChrvxq/4j7jhl9q2UWsa+P9cQJihAfG32TucMOe5Zks86R88TJbOJplgXtSt3YZHmTffSZxBiRRKrUaCldS5r0wASnybWLx5wqnpbYQrPL/eDMAXYM0oUnUUnq6BdHl2HkEGwihA3LYppkoUD0c+RKu1BBhRJfH+6+ElhPCc7CBW9qK9UWRO8Mkc9KUUlSkm4C9oOG5TUElDMkG3qstyyy9JKCCyIOoyoKrqhQ9uqAlUEnYZSfeYZHGsrhYl6NjF/ErFPcFULzHQvxQ4NUrCqmJ1ushqmY1SGKvL+F9NwlAGcCgGYDpdJ5OmyNTnxSNxTqUIz1w2X7kPmgpnu2694DfDWEX9pbaKtVe4H3HY4Yf/DofEaMLtDGlBn4Qa6h2n3YL9Hs1xMr1ixUuSBGEnzvIZZ3cWNsLpXmW/1Jn2CtKTltcIRRRjsVIm/r+NjaR00rGx91aMo6Sk4lApqLVp2mu12OGNmuurrysVO+gDCjyunL0xCAySWME5ChOKoRZgZUTfaTKYbHDnUfhTvUdRsDbdDcwizU8uOozTswkw5lFNaVgqKQjZrk4UIEjj/lf+7vrSRvN8E8kPqXkULL7aBitQUU4hM
 jOr2L8qg
 ua0OhuzdRLrhUZsA9dqE22Hi08hADZd4t2A8tjb2GW55H5M5OufjBfjlvnRSnn2P1f0THXPgRwwESv0MEfwt27Xa+rv6Qn47d+48QMxMr92KIgltAT6K5pQWOGAPOlByb9Kgxx3xe02LofWVh7nNESacNN3KTMiLLiepdVPrSzzCWX0lrZ3uMFFQ/FACuvTYN2Wz/soyu+GbNOHI1337MZ7+M4vRSYhPR+czR84G4KOs2i/1yiRk0fqFwv1LIOOpwz9XiU8G++WT69vFFKtHyDR1KGwdRnF2X6sOApZbmGM63wp/usKREu+b+DXJeWPVKPtkMe4OW27OIb5Y0VRlpoHSUGFxwWMsCZ6L4aQLbEyhuMwiR/rKwEnPnJVQmm/R3mPcesUJcJz7xXuBXx26iFWCBgC4fWPfuo35AOokJh4zM6QO04nAxebEakqY4ukEhl1ocLUCXFV4fHKdNN7A/gopFMGjSfyPAuhMWpvrsR90qKAb2H0aCUYc8HzOAR3WrvpEQw9+x2CLBLctA90GUlY8QocvM2MZYDNHks8k5CipzBITQH4sCwMJ9ajwZ2pE6ot4bKawosNt2uFC1QvHH5DA8S7KFCOx1CEo7u+ni9fH3bgA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 16, 2026 at 8:50=E2=80=AFPM Chris Down <chris@chrisdown.name> w=
rote:
>
> Hi Jiaqi,
>
> This generally looks reasonable in principle, but some comments.

Thanks a lot for these super helpful review, Chris! Below are
what I have changed and tested locally over the past couple of weeks.

>
> Jiaqi Yan writes:
> >+                      if (!mapping_mf_keep_ue_mapped(mapping)) {
> >+                              ret =3D VM_FAULT_HWPOISON_LARGE |
> >+                                    VM_FAULT_SET_HINDEX(hstate_index(h)=
);
> >+                              goto backout_unlocked;
> >+                      }
>
> This doesn't look right to me. For example, hugetlb_mfill_atomic_pte() al=
so
> checks folio_test_hwpoison(), so UFFDIO_CONTINUE on such a folio still fa=
ils
> with -EIO. Also, do_migrate_range() calls unmap_poisoned_folio() on any
> mapped folio with HWPoison set, so offlining the memory block unmaps the
> hugepage after all.

Agreed, I am adding the support for both cases:

- hugetlb_mfill_atomic_pte() won't fail with -EIO if the HWPoison
  folio is in the page cache of an MFD_MF_KEEP_UE_MAPPED memfd,
  which covers UFFDIO_CONTINUE. VMM during post-copy would need this.
  A HWPoison anon folio from a private UFFDIO_COPY, however, still
  fails with -EIO.

- do_migrate_range() won't unmap_poisoned_folio() on a folio kept mapped
  by MFD_MF_KEEP_UE_MAPPED. Such a folio is in use and no
  longer migratable, so after do_migrate_range(), offlining the memory bloc=
k now
  fails with -EBUSY (dissolve_free_hugetlb_folios() fails on it) until user=
space
  releases the hugepage, the same as with a long-term pin. I think the
  policy userspace opted into should win over hot-remove here, and I
  will document it.

Also added two new modes in hugetlb-mfr.c to cover both cases: "uffd"
checks that
UFFDIO_CONTINUE maps the HWPoison hugepage from a second mapping, and
"offline" checks that offlining the memory block fails with EBUSY while
the memory stays accessible.

>
> >+      folio_put(folio);
> >+
> >+      /* Refcount now should be zero and ready to dissolve folio. */
> >+      ret =3D dissolve_free_hugetlb_folio(folio);
> >+      if (ret)
> >+              pr_err("failed to dissolve hugetlb folio: %d\n", ret);
>
> This isn't a good idea when somebody else still holds a reference, such a=
s
> a long term pin from io_uring or iommufd (Jason was asking about the latt=
er
> in [1]). dissolve_free_hugetlb_folio() returns -EBUSY, and when that last
> reference goes away later, free_huge_folio() puts the folio on the free l=
ist
> with HWPoison still set. Now, while this sketchy page may well never be
> handed out again, it is nevertheless counted in free_huge_pages, so a lat=
er
> mmap() can end up getting its reservation against it, and as a result, a
> SIGBUS when it faults. That seems like a real problem for a VMM with
> passthrough devices.
>
> I didn't check in detail, but since the folio has to be dissolved when it=
s
> last reference goes, wherever that happens, perhaps one way to fix this
> would be to do it from free_huge_folio() instead, and treat a HWPoison fo=
lio
> there much like a surplus one? That would cover the pinned case, and I th=
ink
> it would also let you drop filemap_offline_hwpoison_folio() and the
> folio_batch changes in remove_inode_hugepages() entirely.

Thanks for this great suggestion. Incorporated it into my next revision.
free_huge_folio() now takes a HWPoison folio out of the pool and frees
it with update_and_free_hugetlb_folio(), like it does for a surplus
folio, instead of enqueuing it. With "mm/page_alloc: only free healthy
pages in high-order folio" [2], only the healthy pages go back to the
buddy allocator, and the HWPoison ones are taken off. The folio is
never counted in free_huge_pages, whoever drops the last reference,
including an unpin from iommufd or io_uring long after the memfd is
gone. As you already pointed out, filemap_offline_hwpoison_folio() and the
folio_batch changes in remove_inode_hugepages() are gone.

This is not specific to MFD_MF_KEEP_UE_MAPPED: an anonymous
HugeTLB folio pinned when memory_failure() runs hits the same problem
today. So I am moving this change into the next version of [2], as a new
patch on top of "only free healthy pages", and this series will still be
based on it.

During implementing your idea, I found two adjustments to memory_failure()
have to came with it:

- free_huge_folio() can run in atomic context, so with HVO the folio
  is freed later by free_hpage_work. me_huge_page() used to drop its
  refcount and then dissolve and check PageHWPoisonTakenOff(), which
  could now report MF_FAILED (and make MADV_HWPOISON return -EBUSY)
  for a page that gets isolated right after. My solution is to make
me_huge_page()
  test folio_put_testzero(): if it drops the last reference, it waits for
  free_hpage_work and then checks PageHWPoisonTakenOff(); otherwise
  someone (e.g. a pin) still holds the folio, and the result is
  MF_FAILED as before.

- If in get_huge_page_for_hwpoison(), folio_try_get() fails because the las=
t
  reference is being dropped concurrently, I am going to call it
  MF_HUGETLB_FREEING, instead of MF_HUGETLB_FREED.
  Unlike MF_HUGETLB_FREED, for MF_HUGETLB_FREEING
  memory_failure() no longer locks and dissolves the folio, as it could rac=
e
  with someone else freeing the same folio to buddy. free_huge_folio() pick=
s
  its branch under hugetlb_lock, and hugetlb_update_hwpoison() already
  marks the folio HWPoison under the same lock, so memory_failure() can let
  the other pending free takes care of the foilo, and report MF_DELAYED.

To provide coverage for long-term pins: the memory-failure selftest
now gets anon_hugetlb_pinned (the hugepage is freed at unpin, and all
remaining free hugepages can be reserved and faulted in without
SIGBUS) and anon_hugetlb_surplus, and hugetlb-mfr gets a "pin" mode.
The pin comes from an io_uring fixed buffer, or from gup_test
(PIN_LONGTERM_TEST_START) when io_uring is not available.

>
> >+              if (hugetlb_should_keep_hwpoison_mapped(folio, mapping))
> >+                      /* A new raw HWPoison page in a still mapped huge=
page. */
> >+                      ret =3D MF_HUGETLB_IN_USED;
>
> This also looks a little wrong, because a 2nd error now gets past here an=
d
> reaches the hwpoison_filter() check in try_memory_failure_hugetlb(), whic=
h
> calls folio_clear_hugetlb_hwpoison() when the page is filtered. That clea=
rs
> HWPoison for the whole folio, earlier errors included. I'd suggest instea=
d
> that it only undoes what this call added.

Right, a filtered 2nd error would undo the earlier ones too. Undoing
only what the current call added is doable: it needs to know whether
the call set the folio's HWPoison flag, and to remove only its own
raw_hwp_list entry.

Considering hwpoison_filter() is a debugfs testing aid, I don't think the
extra code is worth it for that; I simply skip hwpoison_filter() if a
folio is of
an MFD_MF_KEEP_UE_MAPPED memfd. If you think the filter should
be supported, I can reconsider adding the precise undo.

I drafted the next version and ran the new memory-failure and hugetlb-mfr
selftests with HVO on and off, 1G (boot-time) and 2M (runtime) hugepages,
errors injected with both corrupt-pfn and MADV_HWPOISON, and the HWPoison
hugepage released by truncate, close of a sealed memfd, unpin (io_uring
and gup_test) and after UFFDIO_CONTINUE; everything passes, including
200 iterations of the anon HugeTLB test with HVO on.

I still need to take a look at the comments from William and Miaohe; hopefu=
lly
I can get something ready to post as v5 by Chrismas Eve.

Thanks!
Jiaqi

>
> Thanks!
>
> Chris
>
> [1] https://lore.kernel.org/r/20250120172626.GO5556@nvidia.com

[2] https://lore.kernel.org/linux-mm/20261110053331.2708996-1-jiaqiyan@goog=
le.com

