Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DD0D1606A332
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 12:29:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O3wnkl1t
Received: by kanga.kvack.org (Postfix)
	id 7C4266B05B8; Thu,  3 Dec 2026 07:29:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 74CF06B05BB; Thu,  3 Dec 2026 07:29:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 63D4B6B05BC; Thu,  3 Dec 2026 07:29:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 747E26B05B8
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 07:29:36 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id ED669A0657
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:29:30 +0000 (UTC)
X-FDA: 85502602500.08.BE7BD6F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 50219140005
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:29:29 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=O3wnkl1t;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796300969;
	b=bfVcv4JMpvOVu/DznHv+up9FCY4xU/vSuKo87HWnOS0g9FHbgOIH847HWOiVaF3RMAZ5if
	EeUiZ3IRfQzqm52gp2OMTouszwJZu4FnggBY31oSBTKN6HSpPRBadEu8hHGe+PUjILuYsX
	gn0zmIxGU0CBL2dMVOL64Lp07pYwJ2Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796300969;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=82zUnK6+MtwP3uzV6nFoO7w3IHgpbg0smb5nRijVjsA=;
	b=hK5LAm7aluCC3sMuZd6k+f5bc+Tn5rLi5RmAjrZLJoZmTbJ18mIbqaLKnBcTZzVTCMm+/c
	eNRN51Xw5KX/NzxaqVm2cT4s1CCOACjK1f4zNjH4A4HJ5WYHn4n9Phub0k/0qyZy/phN+B
	GsOVIoKGAw50luvVYuDRGB6EYePIIm4=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=O3wnkl1t;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8F37844054;
	Thu,  3 Dec 2026 12:29:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B5111F000C1;
	Thu,  3 Dec 2026 12:29:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796300968;
	bh=82zUnK6+MtwP3uzV6nFoO7w3IHgpbg0smb5nRijVjsA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O3wnkl1tTPtiujUpmTtz9BtN+8p8PJNwNxRlN2pmp4qzsubsxNGFWXfPEZ+xqDczv
	 8TgLktGQ8EVVHFfcmgODCXmrj9mI5vwJYC7jlNHSOZ6Rd6cXbn4Wz0a90M3S1lFhOp
	 kIJoZw5UKIO6c2VgHPfKIvAMqkz6+JC926j3/kzmiIhaisJamKlrgganS//9M8wVnf
	 SveXd2+sz5DdLbMpZH57dE7/S2YFJHeipNH8WTd+Bt88gabnVHOEOasSQMXed+xLLZ
	 p2tp+GrgTmueHJU7cyher83tzFblWX0A0o1x1mUoTidXHnqKrigFK7YW1j/zj2mZle
	 jy8CiJRMev+Cw==
Message-ID: <sashiko-outbox-247741@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 18/35] hugetlbfs: don't overflow the end of the unmap
 range on 32-bit
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Muchun
 Song" <muchun.song@linux.dev>, "Oscar Salvador" <osalvador@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Hongfu Li" <lihongfu@kylinos.cn>, "Jinmeng
 Zhou" <jinmengzhou22@gmail.com>, "Mina Almasry" <almasrymina@google.com>, "Davidlohr
 Bueso" <dave@stgolabs.net>, "Naoya Horiguchi" <nao.horiguchi@gmail.com>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Vivek Kasireddy" <vivek.kasireddy@intel.com>, "Mel
 Gorman" <mgorman@suse.de>, "Hugh Dickins" <hughd@google.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Dave
 Airlie" <airlied@redhat.com>, "Jason Gunthorpe" <jgg@ziepe.ca>, "Andy
 Whitcroft" <apw@canonical.com>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Barry
 Song" <baohua@kernel.org>, "Andrea Arcangeli" <aarcange@redhat.com>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Pedro Falcato" <pfalcato@suse.de>, "Jann
 Horn" <jannh@google.com>, "Guillaume Morin" <guillaume@morinfr.org>, "Yang
 Shi" <shy828301@gmail.com>, "James Houghton" <jthoughton@google.com>, "Rik
 van Riel" <riel@surriel.com>, "Harry Yoo" <harry@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Peter Xu" <peterx@redhat.com>, "Sasha
 Levin" <sashal@kernel.org>, "Kiryl Shutsemau" <kas@kernel.org>, "Christian
 Brauner" <brauner@kernel.org>, =?utf-8?b?U3RldmVuIFJvc3RlZHQgKEdvb2ds?=
 =?utf-8?b?ZSk=?= <rostedt@goodmis.org>, "Hongbo Li" <lihongbo22@huawei.com>, "Gregory
 Price" <gourry@gourry.net>, "Zi Yan" <ziy@nvidia.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Rakie
 Kim" <rakie.kim@sk.com>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Matthew
 Brost" <matthew.brost@intel.com>, "Byungchul Park" <byungchul@sk.com>, "Alistair
 Popple" <apopple@nvidia.com>, "Andi Kleen" <ak@linux.intel.com>, "David
 Rientjes" <rientjes@google.com>, "Joern Engel" <joern@lazybastard.org>, "Aneesh
 Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, "Gerd Hoffmann" <kraxel@redhat.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Chris Mason" <mason@kernel.org>, "Jiaqi Yan" <jiaqiyan@google.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-18-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-18-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 12:29:26 +0000
X-Stat-Signature: ocqypnbquep8u4yg1nhuj3df1g4toq4h
X-Rspamd-Queue-Id: 50219140005
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796300969-934949
X-HE-Meta: U2FsdGVkX1+5Iza+8hWdt+3SoY4e5sddy0mP8scy5Ms9Vle57Rc8gCvi6Yi4O5VHqKCB8WRVCuu9suNjmmTNKN2KuVICGaX0QINrJMuwRBmhx3DyvFgHyYanf7es3ZK8fj3SMlC94DNNyG5fPFjcgxnt0AKCeol+dy9rpvdB6fFZyv95EJSEOUhZEJVJQC1RieibPmIAcQ3ozm9vGCn10/3Q8ZCPz9zGZYqAMyNcXGvlNR6atvUyVR/Z65y+aiXseMUhrkqziDE+gEnJKJYMBLFPKt6E4LiME3VNAkhFBQfGv8Y2adyCd1i6jO64oxRShq3TGWKw8zwNOFPdWw8YPwhEVs4Jxfq3+sJaER1QLhEB5jyHHF+pS7ohfjApCGAPK8BHGinNObjm2VjI6B5+HQx27FXpNTdr3t5wpPqpre/+rLYD9qBecVG0Nn2ZCLcdDF1oB1w04bRp0g54jP5BfWKv+7NvnSh8x0Agxlb8atxKP4Pmox8xZR7kAy9SLNaJqy4O7QVdhXaEESL8Eo6ZCdaIg38gKk7djj3nQsDEPhTEBaJ126TR9Dgw++kXjc2eEOfnwMrBcvJ4up4e0Ual9ncprJ+KoB6vyQEvhur/UhzQ07Xu1dXvTUgikEQLbS+97S8a6WZDAQcwSaopIl0GWJ4eqx5SEwExbj/BddVLTA26MjuYKZp8V46g+kp6meANQ2n9xSqRgmfJajMQVcKJzvCGac1en7RGvmhWm1UNTGd2q8kGLJVvKfdgycfnLysrWOCbaNIIwcYJACbfRN79iWOSs5/NzGy8Q9KviIAwfjMZYNdZsPhdW9wmo3cdEKuxq8Nm3dhI11W1pRzzt9KSzkqwz37xt2hkoZXR6E2S4SOsgNpBgFTiypqczgJB7ZkPxrvMw0proI55RnvJLeCtesHFhITiWVuupdKyxLQVyQIvxQVFL9LXRCygInFK9c+53V8l6SnW8Y++lVs0G7V
 fhKo87Ms
 Ij1aTttwpJTRN8pglS+ERyxUacWlIPfk28RSOYYTI4ggaa7pb/LENKd2P6jvM7jyjxkDje43Pn9HhAYZQ6j0zDCefCJDTnm2UnCPFdMgu0zks867c9zSzjg+kKITDOrbj61K6crAsnrHUs2fldZfJ9e9v8tHKOsp5r0BNVlHP/Ujbze+BhILxG3iN+Mp93NEhQ9O0+yLWQFUXCjSVbkMvXSpm3YXAaiQ3JeRV8g3jZ07k5LE+X8kn0ZxLaRRSjnkkRck48Bs1AmZ+BfmW8Qot/WZ7l1TjWI1rK67meNeiTV/xd5oynQCpOP2Odf2joiL+Zi1eMGYXvZx2zEcWWruay7s5SozfJoCoFkYHPmH4us97luXjm09GDee7Sb87+q7jsRORQRGAoHtt86sU/FZl0sLiaIb2TRi9xVl2exjjxpTe8udNjZOJgp/5yzV7ihcCb9LCv2ggntq2Y6LPkR/Fze4uNb9sJi1GWziuMQplQyopXypbWZDXHZ+vXYKwSntunjnylYfUYqx/Z2h8B7rBDnqSs5d5PQs0MQSuvJTdNT2GpJlx4GJP/3xrteno4vmBqWDW7Je1Ml+bARCG+y0JQezCvz7sCUXcsd8/s1mSpSeEZm1SdR1Ne/rca1ufp47lKpTO8Kyw2UHW8vZjYz+TsC5KIGSc8goRLQHRBNK+AUg02KOchU0utg4d7l6YTXxegGauLesAV78zdpfx+7hHKRNtDHGqQGIqdECCjkTogZtFk16YnpX0wszQ957AAXpExm2rOffWxozdl2bXYD+fMweaEaV3pAx6qKgPpgbVDfmzF/PNHKG6OfShltQqlTHqSMoIzz04hB9NLNp1JjD1B71X0TEXXiMUDmmCcQnTERSpZPhflswehh3cVIL9Hca6LKr6BZzcDGhLPxc0JoKVTj3DVOKAj+xe91+TglWrUcnn/yo=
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
- [Low] hugetlbfs: stale 32-bit overflow comment for vma_offset_end()
--

commit 1066e25fedaf1d0622de39c29514e6fdbc96098f
Author: David Hildenbrand (Arm) <david@kernel.org>

hugetlbfs: don't overflow the end of the unmap range on 32-bit

This commit fixes a 32-bit address overflow in vma_offset_end() by
checking whether the unmap range extends past the VMA before shifting the
page count.

> diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
> index 81c5a3efdc4dc..9b2c61339f830 100644
> --- a/fs/hugetlbfs/inode.c
> +++ b/fs/hugetlbfs/inode.c
> @@ -363,15 +363,12 @@ static unsigned long vma_offset_start(struct vm_are=
a_struct *vma, pgoff_t start)
> =20
>  static unsigned long vma_offset_end(struct vm_area_struct *vma, pgoff_t =
end)
>  {
> -	unsigned long t_end;
> +	const pgoff_t nr_pages =3D end - vma->vm_pgoff;
> =20
> -	if (!end)
> +	if (!end || nr_pages >=3D vma_pages(vma))
>  		return vma->vm_end;
> =20
> -	t_end =3D ((end - vma->vm_pgoff) << PAGE_SHIFT) + vma->vm_start;
> -	if (t_end > vma->vm_end)
> -		t_end =3D vma->vm_end;
> -	return t_end;
> +	return vma->vm_start + (nr_pages << PAGE_SHIFT);
>  }

[Severity: Low]
Should the comment immediately above vma_offset_start() be updated as well?

fs/hugetlbfs/inode.c:vma_offset_start()
/*
 * Can vma_offset_start/vma_offset_end overflow on 32-bit arches?
 * No, because the interval tree returns us only those vmas
 * which overlap the truncated area starting at pgoff,
 * and no vma on a 32-bit arch can span beyond the 4GB.
 */

That interval-tree argument only bounds vma_offset_start(), not
vma_offset_end(), and now contradicts the nr_pages >=3D vma_pages(vma)
check added here.  Leaving it stale could mislead future readers into
thinking the overflow guard in vma_offset_end() is redundant.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-hugetlb_fi=
xes_2-v2-0-9bbeabb555d2@kernel.org?part=3D18

