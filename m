Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 82BB2606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 11:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=okbFtYfW
Received: by kanga.kvack.org (Postfix)
	id 6B21A6B05B8; Sun, 27 Dec 2026 06:27:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 63B5C6B05D6; Sun, 27 Dec 2026 06:27:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 503916B05D7; Sun, 27 Dec 2026 06:27:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D9FE66B05B8
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 06:27:46 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 4F000140381
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:27:46 +0000 (UTC)
X-FDA: 85589538132.26.555B5D8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 9490080003
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:27:44 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=okbFtYfW;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798370864;
	b=xszB/fppFaTKmQJr3TgRFECrnmZFEnfAyt70pVwA0N5GEPr09G/j4NvpnWsgQaWoMjoidE
	/gOc+VJmIrO/nJAVci87y2eDtYNUCECJQTpyvFjFhN4hV88C/fm2bkyZ+2QLy7CnhgpggT
	j6Z/lMMpU+epCFivsgfBewhfvMta72U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798370864;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gAP42T45oflhq6Adwf3sNFHC777ZKRecMTA4sGjdlLk=;
	b=q3765BLRL5dG03YtcjPpZd12MDKpoibt8h54neRDo5pJKbEJtDW4doj2b6iHd1nq8K/AuG
	a22Ls+X/TY82VV9ePRAd3ZrD0HbHkebsyqx+odebAYhWeJith8O2qtKqu4W6FsEfgTwmUr
	GZjY/VzmveT4mgk/LM3ZPEzMqFiqsDM=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=okbFtYfW;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7DBCE4110F;
	Sun, 27 Dec 2026 11:27:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D40DF1F000D9;
	Sun, 27 Dec 2026 11:27:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798370863;
	bh=gAP42T45oflhq6Adwf3sNFHC777ZKRecMTA4sGjdlLk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=okbFtYfWHXPYvIeGqN+kFP+iWGj9oGq4FhItqi09hnqmyrhdGm5sYnBcR9IYOHLfw
	 dTj8YbFaqmb2XuL1s6kaxUsBAEV4iwAR8ot6VYuSujY6+xDNmMIW7XXmolaVJYie86
	 5T8boXKgIflQp5szAegeRDXJ7FyQTM6Zl6pYscD8vuOl7gORwd8A1d/HQTVT6cSByt
	 y5+05y6h9nZocdUv79tX5yprfmeOiGQggA9VcqM/rH57zfoXyGXzJJz5wDTerkT0fL
	 8jDcAnBlZpYG9odxgjgZ5BomabyV3BvRojW60vRLy25FSyeDngSgFFkWaNSnj1Ch9/
	 f2ANZdQmsCBwQ==
Message-ID: <sashiko-outbox-289551@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/mglru: update vma->vm_mm's memcg Bloom filter in
 lru_gen_look_around
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vernon Yang" <vernon2gm@gmail.com>, "Barry Song" <baohua@kernel.org>
Cc: akpm@linux-foundation.org, kasong@tencent.com, hannes@cmpxchg.org, mhocko@kernel.org, qi.zheng@linux.dev, shakeel.butt@linux.dev, axelrasmussen@google.com, baoquan.he@linux.dev, yuzhao@google.com, heftig@archlinux.org, steven@liquorix.net, suleiman@google.com, oleksandr@natalenko.name, linux-mm@kvack.org, "Vernon
 Yang" <yanglincheng@kylinos.cn>
In-Reply-To: <46ee7152-38b1-450d-a727-d248d3c71135@gmail.com>
References: <20261224063133.2723749-1-vernon2gm@gmail.com>
 <sashiko-outbox-287951@kernel.org>
 <CAGsJ_4zuzOLzhm4tW8NVOAWX5A8i9+54PfVtWZKuTFSS-mRUmg@mail.gmail.com>
 <46ee7152-38b1-450d-a727-d248d3c71135@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 11:27:41 +0000
X-Stat-Signature: zo6k95s4unguq5jnx8drz5nqiedaccz6
X-Rspam-User:
X-Rspamd-Queue-Id: 9490080003
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798370864-41317
X-HE-Meta: U2FsdGVkX1+8P7qHuoZx5L85rN2qG2SxxoBW6NXmMCBjKw8M6VWGr5R3rpt2FxN8RK2flHEqQIwPa4BV6rIgq8Va5/hdNed2WVg56SYDWMrsDOnu+FtVjTZA7o2307ybDTDoAvXgpQn60HUIWwKhBy3SGAZCZknndnM11rZe4jVaZd6TeptSyo62Jcr3MZr3KkGUmiLsikcD3jd3L4WVkpN+TSZSynmD/FB3qfiBvV7zbVDtOpnKRUJJ614WrGsWAgR4nJjHc0i+9JCIN+65laAmM9zQh1I4khWXEa+ciezNOZGRTiJRmZWYUpMFnPhECk74LD9aFlBkMRmuivFFEJS47dRShu6QHCXqia4rfkIuCBspkggJi1MMx0RXsNrYgXK8IWAkoVR9mQe2R1MWIkdg+ndsmDgvwoFc6aT9cPc2WjRrQzdnG6R7QH3mO/7N6KBhDMui74PNVQ4FXCEFiiaVmYls9wNi6cZxGViIU9SFTzMGoNzosE1nVMgA5m+9RqWKrtQbrMfZU/GPFY5HuxrBKR9vWQhj/f1zD8Oo1tjivLUqeO/D3kubBEW7o6AuUnAh0AkNvtFW+HJLM5NwmIS5spx8QUI4sxjJ0azlU4i/HJbXnmIooG4ZIlHxeZ5KCBN1zwmzmqm+NfiMyxF0YV8TFWCUPbNQ9KrOgr6yZ2E5n3+rWy5lBXsWG3KMg9pNHo3hEhcL6faKI8CaASvgPvDa+BHszUvQbICwFXH45nKBXO3A1htlDFuv+LKDfBj1/cWsUt8un3YHo+mYwwQ82VEbx45tJmktyXYmHe8Mj6MSDmBr3QCBNjC1yS57oLKk+3jWcYdiSzFsHUFbLN4lu+rCm8Mdi8gXgLR+DXyen9i4a2FPJOQ9BTzjuPgxd31YQeLr1rmZbgj64OTfhQ/cvSyuPeLNZB6BzonqlYJLWMwu94DiJ2mNGJuUREuuU7JHhPmqmwY7N4go+p0pnSr
 ROuX0pE6
 ylD0TtgP0fRQd6sKALZxSZBVDAVwM8/RzYeeCZfRzYYbo/KLz+CgcR4HkMyFKeh8pIzSqOw7lxqMFAzKCKorgYy5g1wetyM+Idy0aeeMWuR5J87j4phjlY4TSWCrMbmANQxBbTer8HI7EbUfcNaJz5dF1oGlyjS0XXGMc4phajIAR54/OaLwR/A+0rTv3+26fpqL4ASonD+JEIQ57nA9P/4biZmD0vjWJYR0gq46sYuJlS/IeYRYDFKBZLveFwo03GJwcrP5oLWHYa7sBgtudqWlg9VLC5LYQpv9rDHOr+0DLM5xALewO1AxJ5OfKhx5q21yFsaa+YqrXDVVsvgYdcqEWpvIpgbUmf+GlGKNAoGkiRBX2XFHuB7vHkXSxKHPCePUnoP4iI1QAfPGZ25o5h33F6/B3vFFpSnyskeMjD6bAxCuAr6n9exTA3fpeYZxcf6VfAcks2CwWK9vhTDqNLK7SapHCasR+FGSZ2F60zgfjfnlmTL9IyEQDoXpkD2EoO0cxveosLrmGtLk6sOhfDKE3M43kozLx/u9oemv4BEdwBotWhjql2rjsJUJAiHFBWYduyObD9N0n8kppj6um4BVh2uft1mYJuB0uyTaXxLifyoqDLOC+swzzgB62/50jt7CcTKOfDaQE4J5Rtuds0QX5H/Xfk5lWy3gZxl135v+xIqiKPbU+TaWPn6CVDlkDsBc0ypCYmwVN/wrDQSCEU/4KsV8i0rHNROULp9whTCgoSm4AMkjhhLYPSvTa1i+Cn0qSydl7own7l80YpREBd/a6rZi6jvdHkyzy8rvOyUDyg/ubLTnksY9wyNUZ4yEXxegr
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] mm/mglru: NULL deref in mem_cgroup_is_descendant() under
  cgroup_disable=3Dmemory
- [High] mm/mglru: missing Signed-off-by trailer in commit message
- [Medium] mm/mglru: mm_match_cgroup() lets child VMAs pollute ancestor
  Bloom filters
- [Low] mm/mglru: check suitable_to_scan() before mm_match_cgroup()
  under pvmw->ptl
- [Low] mm/mglru: commit subject contradicts diff and body is an
  unedited email reply
- [Low] mm/mglru: missing Fixes trailer for commit bd74fdaea146
--

commit 74c0e93ae95ae27e1a47df7c5071e7602f9ca4f6
Author: Vernon Yang <vernon2gm@gmail.com>

> mm/mglru: update vma->vm_mm's memcg Bloom filter in lru_gen_look_around
>
> On Fri, Dec 25, 2026 at 07:00:30PM +0800, Barry Song wrote:

[ ... ]

> If we also want to fix the pre-existing pollution the folio's memcg (on
> a cross-memcg VMA such as a shared file mapping) in v6.1~v7.5, we can
> simply send the following fix, so that it will also be easy to backport
> this fix patch to v6.1~v7.5, and then just remove it in the cross-memcg
> aging series. Do we want this?

[Severity: High]
The commit message is missing a Signed-off-by trailer, which is required
for kernel patches.

[Severity: Low]
Does the commit subject match what the patch actually does?

The subject says it updates vma->vm_mm's memcg Bloom filter, but the diff
still updates mm_state for the folio's memcg and only skips the update on
a mismatch.  The commit body is also an unedited mailing list reply ending
with an RFC question rather than a standalone description of the fix.

[Severity: Low]
This fixes a bug intended for stable backports.  Should this include:

  Fixes: bd74fdaea146 ("mm: multi-gen LRU: support page table walks")

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 1d4c8219814ce..e3283b4cc9acb 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -4849,9 +4849,11 @@ bool lru_gen_look_around(struct page_vma_mapped_wa=
lk *pvmw, unsigned int nr)
>  	lazy_mmu_mode_disable();
> =20
>  	/* feedback from rmap walkers to page table walkers */
> -	if (mm_state && suitable_to_scan(i, young))
> +	if (mm_state && mm_match_cgroup(vma->vm_mm, memcg) &&
> +	    suitable_to_scan(i, young)) {
>  		update_bloom_filter(mm_state, READ_ONCE(lruvec->lrugen.max_seq),
>  				    pvmw->pmd);
> +	}
> =20
>  	mem_cgroup_put(memcg);

[Severity: High]
Can mm_match_cgroup(vma->vm_mm, memcg) cause a NULL pointer dereference
when booted with cgroup_disable=3Dmemory?

With CONFIG_MEMCG=3Dy and cgroup_disable=3Dmemory, get_mem_cgroup_from_foli=
o()
returns NULL, while mem_cgroup_lruvec() still returns &pgdat->__lruvec and
mm_state is non-NULL.

Because cgroup_init() still installs root_mem_cgroup on init_css_set,
mm_match_cgroup() calls mem_cgroup_is_descendant(root_mem_cgroup, NULL),
which dereferences root->css.cgroup and crashes under pvmw->ptl.

When memcg is NULL, MGLRU uses the single global mm_state, so Bloom filter
updates should proceed without calling mm_match_cgroup().

[Severity: Medium]
Does mm_match_cgroup() still allow descendant cgroups to pollute ancestor
and root Bloom filters?

mm_match_cgroup() checks mem_cgroup_is_descendant(), which returns true
for any descendant of memcg.  MGLRU's mm_list and Bloom filters are
strictly per-memcg, since lru_gen_add_mm() and iterate_mm_list() only
associate each mm with its exact owning memcg.

For shared files charged to root_mem_cgroup or a parent memcg and mapped
by child cgroups, child PMDs still pollute the ancestor's Bloom filter,
inflating false positives in walk_pmd_range() and causing wasted
walk_pte_range() scans.

Comparing READ_ONCE(vma->vm_mm->lru_gen.memcg) =3D=3D memcg under CONFIG_ME=
MCG
matches mm_list membership directly and also avoids the NULL dereference
above.

[Severity: Low]
Should suitable_to_scan(i, young) be checked before the memcg match?

lru_gen_look_around() runs under pvmw->ptl.  suitable_to_scan() is pure
register arithmetic, whereas mm_match_cgroup() enters RCU and chases
pointers across mm->owner and cgroup structures, adding unnecessary lock
hold time when the scanned window is sparse.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/46ee7152-38b1-450d-=
a727-d248d3c71135@gmail.com?part=3D1

