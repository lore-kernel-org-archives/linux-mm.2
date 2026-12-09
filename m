Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A641B606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 02:26:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMb1GFWL
Received: by kanga.kvack.org (Postfix)
	id A6F796B05B3; Tue,  8 Dec 2026 21:26:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A47646B05BC; Tue,  8 Dec 2026 21:26:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 984696B05BD; Tue,  8 Dec 2026 21:26:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 66D3B6B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:26:23 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 68342402A2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:26:22 +0000 (UTC)
X-FDA: 85522855404.10.2568FCD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id AE359120005
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:26:20 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QMb1GFWL;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796783180;
	b=phMssAJszm/x/K0e+TReq8pHaudoWLRivoRuzYg9T4KiTJWW9/vE/qKJnMYDOcV0MDA0c/
	raTCbCPABZGaWY3PvVfOdlArv4MBT5l+O8gO04KeV9u+RQPcHeNneRUUbo2+9Z+Nc7HwoU
	XMIkXGPwyxUEhcSFPGMsMV9/kY0zgL8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796783180;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qW8i9AkyWq4idwdyXAEq5vp0j8uPM9CjsEhmRwF5gfo=;
	b=6tn0Hmv+7y2ttpoVAROtSmP2mipVQrQ+6Wt/iqCoUBi3fovaA69vkHe/BjUeTwrDrvMpsU
	37X/5EjL10J8NhVwbCUlQ8fK013G8+mvRtxbrmKUxUnLjxuCSGF+F58vBTlahDkZj/c7Yp
	5Hl7uPnrvmKyJFsfCwkXdR91suYo6p4=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QMb1GFWL;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ED07E44771;
	Wed,  9 Dec 2026 02:26:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 419531F0092B;
	Wed,  9 Dec 2026 02:26:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796783179;
	bh=qW8i9AkyWq4idwdyXAEq5vp0j8uPM9CjsEhmRwF5gfo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QMb1GFWLBaMK8QghlhUP8fnGZ3E7vcoa6oALARoRo0/08vNAtu3qoR1GWRRbE+uSH
	 uB/BXaFW6nbV1PxLNpegRtqlQyjCwOP4gUzLrvjGDJlVZvWHgL4Vm48nH4uB0+/Mnb
	 mLbuF4/ZmTmG/bMVnPD1GIwFTZ3bXZNwRC4bk0RWqOP4jhs8Vgaqt4F6MU3MvODoO0
	 cfUSZoIXi/NRF0DfF4h+JccICGjKUjPNsTeFJxoDQEmqlxYV4x7xjy7DBQnMlnb9zC
	 8h7MXdHKX9lOSH/hBHSgIGVDGbh5ZtVRNbJrFymZduvB9SOsTs6hp1UNI+22Z5VRXl
	 kD8FDcENG/Lbg==
Message-ID: <sashiko-outbox-257863@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 14/33] hugetlbfs: don't zero poisoned pages in a hole
 punch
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
 Weiner" <hannes@cmpxchg.org>, "Chris Mason" <mason@kernel.org>, "Jiaqi Yan" <jiaqiyan@google.com>, "Jose
 A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-14-c58829b0625c@kernel.org>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
 <20261208-hugetlb_fixes_2-v3-14-c58829b0625c@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 02:26:16 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: AE359120005
X-Stat-Signature: boymq8596bjgqxyjf8tzj5bcby1wo9iq
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796783180-792037
X-HE-Meta: U2FsdGVkX19wdLKA2IyZ/abK5A8J27xWRlXCgD0X6hfsxYbBZNclwebQqcgChheg1hRNRML5TDhLbO/61SWvR0WKGwKyw+zcHNl51l1uLnFiRE6Jgi3dzQtz8ESUI5rj7uDifEKUA95voWea76VhHqP9GQqp7kiK5O9ZrEx2/2bOumRLcmWARwbPUzl+7UTAAeY4ZH7jBrsAhlzWVROKe2YfKlO/ZiW7G35RD5lxmO5jVeOzK4LWSCH7GYWtnvVSrH3Z+RYgNLCAaqyfg+H7+fAwlI9UG8Wp8QwXtUziHvyCPzmJxU8t0YVzBoZTlhfQrhMhpVHDJY2Go+HA7E2Mkf0ocmCseUhgwn9n5s6NFtMuc5qTXG1YjHyz+PI0STRg6yjj94pAvb//l3KmaZlbx8WucRxiauxEVIdOCjYtyTVHpsZC2wJ3UorH4ZaNyH1Tunyxeeon6ir696pyjFk2zaBAhnt8sAmiBG/qlMwaKRErJGEzlkuqsJJOEQHtQq9Qa6YxqFQQLjilnQLlmO8daADGK3bel6HXzmFZlT+VVxpi5sqP8c4CWqo6eJvp33HzrFpRYqCvT54EJJD85W3POMiJj21agYhB5XkKi5iVhZD3Qqiw9JBnqDjJ/lT5tVaJqHw7SrGvWlPL/xBIzkL+10Wofqt1RWQPTGZyijAgIDJjQqDXbfaxK0KY4iKhWvtX9c8ySDhy7q2RxFWVSQJxPoAcS6o1ymzjuqvs3sH1FseRzexUIVGOV+Do4j/vWBLt9HjHztDH144H0l1twUyt1F8tfvzON8ONMcfXRoPd5GabFY1yQeKCbpTFxu8qb+PE7eFBsqVt0XlVXqJ1Oh++EXDCQSN/2nDcyaguxtCLoyj2N/USs0zgTuVI6LJWfkVb6ghqf1eiWWu7cdxhBs3jI6MvZVdSFmavutin6zi8reGaB1qCWYLUNEw7Ym2+W1qNjiuS6Fg3/DCepies3cX
 P4NxPoXs
 Bp4mMSTqKPx/5z2TJWoqu4EV4AtZcD79PNEVQ+VgDj1m0j6YzppiDWHKiRbi73FOK16oW+peol5bTgDYLJrsukYlq5RDIVP+aJs4wM5zLTKYiUgscfkvglf3XNRv8xYIvaBOJYTGebxvDqohCVYnyj0kH0O6+WfCDVXgITfmYcFATjnoY/o+Dz+J8iv94AXEDB9OBafMegwtF6mQyPwEa4WanQhwhJSLs1uHWO7kuBSdXMQAjpd8ddkfva+16Y1giW4Ifl2BZ7pBZxvRukaPgis2x2c8+VGGdHF0vOpEQTB93ulw5Z67bqAikist6L0QvQTxc6TtyKF+S8upqd8WY648cWGWfvsLBJnN7Hpw/4t1bUuYb7+P/wdU2ntRYjoQ1k0xzQP2m2Oif18ln8RZOdT+lU5ZfRwpA1JC91c7nsvjbEbnW02D40lkTKrfAsZ2Obbcc7QPvb21IHoY+9FRhRYEtoYJmoZVBcpQmASGsguBgiRTmrWPsKpWwmL/JX41uuKgG+CSNA0ImIZD3qea6iDVuxbc7JWWbBhVVY9FlcqiGCfJkL1m81YmYeWiScWY8d1qgmYAPCxOP/hk8KIOirYNt94gLLatbt4ccNr9M2obYELVD2oophAVGRbKzZrlxvyf3LctYgNNeyebYM7BRiqK1y1hckkOxNIg6Cdjtyr5bsTRwOt+y6J07+FciKDx3Dtf9rk8R6lmdiMkC+odfZp7IZTfGrckGZBnX0R3pumNGrA4pieEDn0i+lgPd9URXA0HAMWE9bYGzpg9sXC5CBYF1UzTnMK3eRfEB9gcAZ0IwDpaY0oYQEjCqFks8gQcQKbAgkvX7Y0h5rATSiuNj2wsttxlPZhNL2mK1pLYAY2dz7Z++5X3pmqI6kxyT/dHv50zT
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] hugetlbfs: hugetlbfs_punch_hole() returns 0 after skipping
  poisoned zeroing
--

commit 10e594970336fba5e54c0460340f4363d308515f
Author: David Hildenbrand (Arm) <david@kernel.org>

hugetlbfs: don't zero poisoned pages in a hole punch

This commit skips calling folio_zero_segment() in
hugetlbfs_zero_partial_page() when the target hugetlb folio has
PG_hwpoison set.

> diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
> index 8ac8925d7ad8b..dd0cc0384a181 100644
> --- a/fs/hugetlbfs/inode.c
> +++ b/fs/hugetlbfs/inode.c
> @@ -656,7 +656,8 @@ static void hugetlbfs_zero_partial_page(struct hstate=
 *h,
>  	if (!end)
>  		end =3D huge_page_size(h);
> =20
> -	folio_zero_segment(folio, (size_t)start, (size_t)end);
> +	if (!folio_test_hwpoison(folio))
> +		folio_zero_segment(folio, (size_t)start, (size_t)end);
> =20
>  	folio_unlock(folio);
>  	folio_put(folio);

[Severity: Medium]
Should hugetlbfs_zero_partial_page() return -EIO here so
hugetlbfs_punch_hole() does not silently report success when zeroing is
skipped?

PG_hwpoison is set on the folio head whenever any single subpage is
poisoned, so skipping folio_zero_segment() leaves healthy subpages in the
punched range with stale data.

A later pread() through hugetlbfs_read_iter() -> adjust_range_hwpoison()
scans from offset / PAGE_SIZE and copies healthy subpages before or after
the poisoned subpage to userspace, exposing unzeroed bytes after a
successful FALLOC_FL_PUNCH_HOLE.

Returning -EIO from hugetlbfs_zero_partial_page() and propagating it out
of hugetlbfs_punch_hole() would avoid breaking the hole-punch zeroing
contract and match hugetlbfs_read_iter().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-hugetlb_fi=
xes_2-v3-0-c58829b0625c@kernel.org?part=3D14

