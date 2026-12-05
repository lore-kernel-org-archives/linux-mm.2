Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3F346606A339
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 13:00:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WJ9hCuPM
Received: by kanga.kvack.org (Postfix)
	id 5B8396B05B5; Sat,  5 Dec 2026 08:00:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 568D16B05B6; Sat,  5 Dec 2026 08:00:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4306E6B05B7; Sat,  5 Dec 2026 08:00:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1C78E6B05B5
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 08:00:01 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 8DBA71A0617
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:00:00 +0000 (UTC)
X-FDA: 85509936960.05.31A2067
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id DD26BA000E
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:59:58 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WJ9hCuPM;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796475599;
	b=5nGAx97kHBnr+2/QQe2++Vzekxs7r5sA85dp+ULOeG5xXt7jJyEdXvzIHTkSykHIOICopN
	X98Q4eRijkscdSXIIKtRNG1MHzw9s48RPfe5lxmEWbB3qTav+Q1kgMUFPSSS0FQn4zHPhR
	+NkQpE1gyQxhLRe5C3Tw6JjdrPga5Pc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796475599;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8AlOn0RioG2UdiIouwL4M5cU4jLA7zUliPrzrJad3O0=;
	b=M7K4Y6ZZrv5sAVE3WECfbgtpaSHU/3sjzLAo3lFkpDfiBptX8V5P+3f9istuZnYPKz0Yfg
	RaN5Knid2lHn/EA0FHHN0zZyL7YhJugsp8iBYfI5Me5pOiBMTLRJXoMehiA2W7wXG2i1BO
	Hf+jwGZbV3ALgcZ56Nw4FBir7xdOUho=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WJ9hCuPM;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1B33B4576C;
	Sat,  5 Dec 2026 12:59:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4ADCD1F00936;
	Sat,  5 Dec 2026 12:59:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796475598;
	bh=8AlOn0RioG2UdiIouwL4M5cU4jLA7zUliPrzrJad3O0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WJ9hCuPMfG6QY+gP3f//1/A+4QWFBpnko2gXjpd3kCgR4atyxiUrtq9HaR4j6uNFi
	 K/3GWN4sT9+THDTEa6Tp4yQI+7RvdayoJxsRqGGNrUBiiBFKyHZKRxzFurvoEd7ZX1
	 GHe1TewqArggUC0jegZCm/mRT6CNsZQ3RA0f0rZ11B+N8x3gfhTyl2hMFQ1vNdB2Kl
	 my9Q9KXD6x40Z0tRW8RjeWfpUPLA594Jtm/BGv97YiLal4ZeRgp5lw0BS0ik6zuNoN
	 3VqhgCF3Oby0OO0u7pbgeCHOP3PxblJTSximRGFEm7ueqqE/y/H3hs9O4KmrFO+esG
	 tOrJWlSfZ7IXw==
Message-ID: <sashiko-outbox-251538@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 25/31] mm/ksm: look up the folio again in
 cmp_and_merge_page()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Hugh
 Dickins" <hughd@google.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Mike Rapoport" <rppt@kernel.org>, "Peter
 Xu" <peterx@redhat.com>, "Michal Hocko" <mhocko@suse.com>, "Kiryl Shutsemau" <kas@kernel.org>, "Manfred
 Spraul" <manfred@colorfullife.com>, "Davidlohr Bueso" <dave@stgolabs.net>, "Cyrill
 Gorcunov" <gorcunov@gmail.com>, "Zi Yan" <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, "Nico
 Pache" <nico.pache@linux.dev>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Lorenzo Stoakes" <ljs@kernel.org>, "Rik van
 Riel" <riel@surriel.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Harry Yoo" <harry@kernel.org>, "Jann
 Horn" <jannh@google.com>, "Yang Shi" <shy828301@gmail.com>,
 =?utf-8?b?WmFjaCBPJ0tlZWZl?= <zokeefe@google.com>, "Song Liu" <song@kernel.org>, "David
 Stevens" <stevensd@chromium.org>, "Kefeng Wang" <wangkefeng.wang@huawei.com>, "Alex
 Williamson" <alex@shazbot.org>, "Suren Baghdasaryan" <surenb@google.com>, "Dave
 Jiang" <dave.jiang@intel.com>, "Matthew Wilcox" <willy@infradead.org>, "Miaohe
 Lin" <linmiaohe@huawei.com>, "David Rientjes" <rientjes@google.com>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Jan Kara" <jack@suse.cz>, "Mel Gorman" <mgorman@suse.de>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "John Hubbard" <jhubbard@nvidia.com>, "Gerd
 Hoffmann" <kraxel@redhat.com>, "Vivek Kasireddy" <vivek.kasireddy@intel.com>, "Dave
 Airlie" <airlied@redhat.com>, "Matthew Brost" <matthew.brost@intel.com>, "Joshua
 Hahn" <joshua.hahnjy@gmail.com>, "Byungchul Park" <byungchul@sk.com>, "Gregory
 Price" <gourry@gourry.net>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Alistair
 Popple" <apopple@nvidia.com>, "Hagen Paul Pfeifer" <hagen@jauu.net>, "James
 Bottomley" <James.Bottomley@HansenPartnership.com>, "Felix Kuehling" <Felix.Kuehling@amd.com>, "Alex
 Sierra" <alex.sierra@amd.com>, "Balbir Singh" <balbirs@nvidia.com>, "Kairui
 Song" <kasong@tencent.com>, "Qi Zheng" <qi.zheng@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Muchun Song" <muchun.song@linux.dev>, "Dan
 Williams" <djbw@kernel.org>, "Rakie Kim" <rakie.kim@sk.com>, "Hao Li" <hao.li@linux.dev>, "Christoph
 Lameter" <cl@gentwo.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Sebastian
 Andrzej Siewior" <bigeasy@linutronix.de>, "Clark Williams" <clrkwllms@kernel.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Alexei Starovoitov" <ast@kernel.org>, "Xu
 Xin" <xu.xin@linux.dev>, "Chengming Zhou" <chengming.zhou@linux.dev>, "Shivank
 Garg" <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, linux-rt-devel@lists.linux.dev, "SJ
 Park" <sj@kernel.org>, "Chris Mason" <mason@kernel.org>, linux-kernel@vger.kernel.org
In-Reply-To: <20261204-fixes_core_3-v2-25-9aad65727632@kernel.org>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-25-9aad65727632@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 12:59:55 +0000
X-Stat-Signature: wgnmcwetgfbkoma6fn7ruhi5nfkumb4s
X-Rspam-User:
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: DD26BA000E
X-Rspamd-Server: rspam01
X-HE-Tag: 1796475598-869788
X-HE-Meta: U2FsdGVkX1845LU3WsPp4twBSTSFS5kdxGcQazQCMiefm+OoAZKb3JJSKSyuqigIrdW36LjqUINUivaLzW1BmY1mMON6dNiTDFS3XiwZ0BQ83hHM+070CLoeM7gpRTqmZocSSgHFWSZR58Rm6wIjDVUEWxI70zotuq/eNGgH2QHmWYKgNVd+5Uv6jOVeiIfGpPYDIZ6JM4S4Rb1FvcFelzkvp1v//rpUdNsLDI2KCFzlfdTdFFw9nALxCyD0uJc1m16yarn0tDKrXnW43qD8Q9sKzYVip6+l4TR1Mxe6i0N10UEPMak/LyqLcpECP7VhoVDsG9oy4oHeOqvorbX/XtAzWhqbHzfa5BrcOMr34Ye3lguPXgHeMS3f9UaotKEH+O11u96mLsuBurLU0PCzxhPKKHgZTdNbIOQob6/d/tDuag0YdPA4875WVElBWSXimLr+z5zHzPKkipNmCGHIKpF4uhePyKCOTEZiHmDQdkhrhhaiEKLdWVybXY+3PGLPdbur1CIKUA4Uhbzzs/MpmgxwHeh2M3bLJJs86Q6zqyKLJj/eL4CajE/gwI9XM3/LjNoDHhBbBhhRWvDJyFtrp1VSlTLfeo5CG1S+tAj7pFUIK4ugSv+dgP1OTzcpyDVyZ+dM4DK4uM80pfKauwHuQ2GhLZ7n1J/4lKAWg5cX1LSFrZVlfVZ3r3Z7y4UnNowp/BOZjoctgLkBFfgZwyj/uCFsxWhixFjZSqFRW2LH66b8piz/TwAzuqE440vgFEea+I6uUaAfIoTqjCSJr/jwCyCyf5atrHzqt+W8SoPXvL+DSUrGfXinCoWCquhQlgn8dUGdfNCGIbb7UvwSyc1TbnQQ80gPEcYZwxIN4WfqeOGS/liaV68qaxAov5HN7bu2y7cICg52CC/fWf8WYSkoqoyCxHL7lKf2bX8eKi6PlK2gVq0C045VaCLa2Z+au1DU0muwc8tVOOu/RODM1b6
 kO49JtBD
 6WuP8Tq2MHq28s6g4Or3G79Cgi+1Iv1Qwy6Z19vdaZuczUhRjF+F/GuOfBWl6vJFG72Dfxk4XrrInm0Za4wUB1YdL4yJCXQo/dEC+4J1XP0te9nQ1bAV3gZbS/nM+tVMQf58qa3qlLC1GVsXoPBV/brX2y1KYjl3vYt/fHU1Ti+UeQWe7yfdwQUhWo4O0/vBXSpTOabo88fxu5fKtA8Tza+dfrtMfkU3mNHZYjpGhbVitkVBJRdml71Pb3TAc8x9y7QCVnpREknqFX2YBzR7pCKaY0hgQtD3nm8DiFuXlzQ4P3gZ+UAzmoPMsCCLVUmrn8cUA2r9+Ls9R94rkLdmxnGdA8v6W33/y8lGGuvum1iNRuE2GrzYH+PL5APoOTjGn276xmRz3m0OsMrjawwRc8GKhZbmrBeq4y3BaZpCnyO8DSZzBZOUjFKOlN+qkYaR7TLL3ZG9LpiVdXBtQyCvzCuZ9wCr7KnCytYK058NAb0vSd6LghCmOP6pXh9zxW1xFmPCnP6TMSpokZs0Nz/KQZ9S7VAdoNPFXSzuFqgNTDT5ws4/PhQYEKEOmvrnVK8j3CMZDGIkXykXnWnx1xOAgA/+Bv29gM3zvmlWS3q477o5Z2v+ubDiukK4NvC8xg4oKbl0z+6TN0PR4b0lULi364jv8n/H18KEkSHd4JXoZdQ71AYYQLFexWm80wgf8yDL66jDNfbeIMfxm/AfCR1CmT+9Q9OIcyWhGdSJpDEQXSBoGVOnjuXsmbmDq77VgXIAYzsgxM+XAH/ac/pBmQ3aH4gUmRDXEOl9HsgqDNSLFIOFww0UtvjQa1z3QVOwiojSqhzjeRzDu60HuOvuD0N6BEIo+M0VjaOjSVPszF/x/RDbvnq0e91d2ahAo5V5CuYtf91T5CXUomvSmj7LAQqZ7pMk9j0k/iyMZ59xGs83GIsQeOz5bRGP1FAVFGHMogKMUkQGKZtxdJbweVGbVrcsR2q96toUG
 HG765xjL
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
- [Low] mm/ksm: commit message misidentifies split site in
  cmp_and_merge_page()
--

commit ed8f59006b0ed44569cb0213b72846e080677d95
Author: Chris Mason <mason@kernel.org>

mm/ksm: look up the folio again in cmp_and_merge_page()

This commit reloads folio with page_folio(page) after calling
try_to_merge_two_pages() in cmp_and_merge_page() to avoid comparing a
stale folio pointer against tree_folio.

> try_to_merge_two_pages() gets a page (not a folio) passed and can end
> up splitting a large folio in try_to_merge_one_page().
>
> However, cmp_and_merge_page() does not look up the page's folio again
> after possibly splitting it, but compares the stale folio against
> tree_folio since commit a35d8872dae7 ("mm: remove PageTransCompound()").

[Severity: Low]
Is try_to_merge_two_pages() actually the split site that causes the stale
folio =3D=3D tree_folio match?

If page and tree_page belong to the same large folio, ksmd holds two
references on it, so split_huge_page(page) inside try_to_merge_two_pages()
fails with -EAGAIN in __folio_freeze_split_anon() and leaves it unsplit.

If they belong to different folios, splitting page's folio cannot make
tree_folio equal the stale folio, so split is false and folio is never
locked.

The split that makes folio stale before unstable_tree_search_insert()
happens in try_to_merge_with_zero_page(), where ksmd holds only one
reference.  When page 0 of the former large folio is later returned as
tree_page, tree_folio matches the stale folio.

Updating the commit message and comment, and reloading folio right after
try_to_merge_with_zero_page(), would match the actual split site.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-fixes_core=
_3-v2-0-9aad65727632@kernel.org?part=3D25

