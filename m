Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 905F4606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 20:07:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VTvuIF5d
Received: by kanga.kvack.org (Postfix)
	id 81AA76B063B; Wed,  2 Dec 2026 15:07:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7F2BC6B0643; Wed,  2 Dec 2026 15:07:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 72F7F6B0646; Wed,  2 Dec 2026 15:07:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 59E446B063B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:07:11 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id E5F59C04C8
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:07:10 +0000 (UTC)
X-FDA: 85500127020.09.31CA348
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 58FF040013
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:07:09 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VTvuIF5d;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796242029;
	b=CVn1L8zzWu/S2MULPHBLMv48Jf1WBO/7Vu5dqtIuG21uTG/IT1j8aFFqNIyVXM/MXoaO2d
	BFov2uyqknevI3TF5XsG2FChfDp5CsMfLMNgqVf3KTiowXiJxzRn6U0jYI3euLr44ndPBC
	rGOU5lJ+FNEECRQMNZL0SY5nc9clz3I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796242029;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FDe3mgVFcwQn17uy8mVfYgJ1JDv+cWBVZ7crIO0iNUE=;
	b=GaWPqq+B3ZMa0YHTbr2z49ZFYi9dnYwsfwmlSxEl9+1ziy/Mgl7KaMt0c3xb9wVc2pCPy0
	IAw80aJDB2ILhjW70i20EeLxhcfxOf27Aplt40qKery+GVf/8Zu0o9vXcY+xA+kjgo6Wjh
	wjgVSBcxwPgmEqbiQtWts0ctMDCn1po=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VTvuIF5d;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2414961F27;
	Wed,  2 Dec 2026 20:07:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B2BA1F00897;
	Wed,  2 Dec 2026 20:07:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796242027;
	bh=FDe3mgVFcwQn17uy8mVfYgJ1JDv+cWBVZ7crIO0iNUE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VTvuIF5dgK5zPabaMrL/8+X8Sr4y9vdg1pZCGkdht+o0SkOTabLcrCzWRf/yOxRSp
	 1VmUNXZfr2a01fz2JODpBC6Hcer6peP5+EBs2nMlqjXYOjW5gcP7Cn2KhNeKnOT0kF
	 npEZuw6H1rUe0zZZCjVXeNdXM2tsHWR8E2JMirxetdTOYu0RNJt/nvy8FqwezeM4Fb
	 UCA+WgSf6fMXbgRrHrMttRS2qL0vTbtM0wUdUIkifub0znVIZQNGeEj8k3AADAu1P7
	 pcTdUc+cnUI7+01TQ3WmUCjuHYS7vCm4jOEnl07HOKig7FeRKLtqxqc2w7EUV7a0Wn
	 f8cDU/0x5BH6g==
Date: Wed, 2 Dec 2026 20:07:05 +0000
From: Harry Yoo <harry@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>, Andrew Morton <akpm@linux-foundation.org>, 
	Jinmeng Zhou <jinmengzhou22@gmail.com>, Hongfu Li <lihongfu@kylinos.cn>, 
	Andrea Arcangeli <aarcange@redhat.com>, Mike Kravetz <mike.kravetz@oracle.com>, 
	Naoya Horiguchi <nao.horiguchi@gmail.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Gerd Hoffmann <kraxel@redhat.com>, 
	Mike Rapoport <rppt@kernel.org>, Mel Gorman <mel@csn.ul.ie>, 
	Dave McCracken <dave.mccracken@oracle.com>, Andy Whitcroft <apw@shadowen.org>, Adam Litke <agl@us.ibm.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Jann Horn <jannh@google.com>, Lance Yang <lance.yang@linux.dev>, 
	James Houghton <jthoughton@google.com>, Yang Shi <shy828301@gmail.com>, 
	Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Matthew Brost <matthew.brost@intel.com>, 
	Byungchul Park <byungchul@sk.com>, Alistair Popple <apopple@nvidia.com>, 
	Wanpeng Li <liwanp@linux.vnet.ibm.com>, Andi Kleen <ak@linux.intel.com>, 
	Kenneth W Chen <kenneth.w.chen@intel.com>, Hugh Dickins <hugh@veritas.com>, Michal Hocko <mhocko@suse.com>, 
	David Rientjes <rientjes@google.com>, Joern Engel <joern@logfs.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Michal Hocko <mhocko@suse.cz>, "Aneesh Kumar K.V" <aneesh.kumar@linux.vnet.ibm.com>, 
	KAMEZAWA Hiroyuki <kamezawa.hiroyu@jp.fujitsu.com>, "Kirill A. Shutemov" <kirill@shutemov.name>, 
	Sasha Levin <sasha.levin@oracle.com>, Guillaume Morin <guillaume@morinfr.org>, 
	Wanpeng Li <liwp.linux@gmail.com>, linux-mm@kvack.org, Jason Gunthorpe <jgg@ziepe.ca>, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, Andrew Morton <akpm@osdl.org>, 
	linux-doc@vger.kernel.org, Chris Mason <mason@kernel.org>
Subject: Re: [PATCH 01/21] mm/hugetlb: charge the copy made at fork to the
 parent
Message-ID: <axB19FLEQFJUYZK2@thinkstation>
References: <20261125-hugetlb_fixes_2-v1-0-db27fd2f71a8@kernel.org>
 <20261125-hugetlb_fixes_2-v1-1-db27fd2f71a8@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-hugetlb_fixes_2-v1-1-db27fd2f71a8@kernel.org>
X-Stat-Signature: 11yuzfwn51dj8kbnhrkpx9hbihj79ceo
X-Rspamd-Queue-Id: 58FF040013
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796242029-601821
X-HE-Meta: U2FsdGVkX1/oCi99a8n2MpMlsZv7TTV7Ii7fDrwur3XWto0oBjRu8gM2PEO5e6PXBEhrVpritekXM51Wk8nKm2B/qtZZ5h4TXznlQCeKEx/EQAfm+VE4Svg5ykMo4qBxMI5Bc+bL8p65PTHK912+6PT1EMGKH9idVMHAd1N+9knYrMEtvyfmRWiun1+uqScrpf1pB97itMjNLzS6H9VZl9SvYCRW6pbKSw5U54HR9iNwbtlp/IqfsR/DmfBQYhDdmMr1WuGm21GeAyDJGdK1+qas+FL/8izkrgt83PuSxIeo1cbYJKDfsVy5BVs/20R3gBwntx72S+0GIsnWxcgS2ny2cbbBedLAWE+MpGp3+wkolLQWjB41+TWPu7hfBmJITs74CmR2x0Q9DENcaLv8SBCMcEBLkpu24Nwlu0N/bL2qWy+RyZ8N+z8XWsaEjKVZKBHaJOUmO6BEtDTD83e5odOIvqhhbAW2e/sDgUnuo1jG+kJUMP8gaSS0xfIJ9+IqL33447gGHQFm7j7Rl2ce+78GiyF0p/PWXLQF0JK8KXTSEpI/bAAeJRu8FWNtWDu3IoNByiwb7BkEimtIozIYxpm3gXYZc/UJLufYiJ5CCR3seh676bNe706FviWMd+2qJwqGfanUOhVP7na50ulFowcX3X4uluFc7A78pIUmLW/HgT7x7LOIMNi5GhjApld+exVpVFuClWiE4chP972RNl7ZkPraHfKea8ZydPT/h9H8iKxRuduY5M0PGOQueAECnNM9CwSyABqv0iVi2p5kyCB0oPwUNFWhyOxjCzTby9F/uvRSwLQXPLEw1bNTMNNQJXwKguZgSSv7wPm+zItSud1jkWMeLF9ksKeCu/rqO2h6Yqxyl/lFh9qGKg81YTrrIcWyl6LnDCpBKLUwwwRHE8FTgq6rjyQfyx78ISYKhoUYHKzmDFNh0UNwlRrBY0jtkfQuBkWqK62nRDrLtqM
 0nNBqYZT
 rPKTdaFxmgBDuJd9/q7Z+f43SGZtZRRFFTMZaBC8WgGPIKwCkMQIRSjv/ZFjm780wsjKKKclV3DGciULvEeeKIbYSKjbdYKkPcGPgcusqeYZElXof1k2/RdR4P11jPAL+PHxCCmVA9inMOyy8VuGQo3ZEuu2u13K3+rfNFezEiZels+VGoFjNANoxC3CyszFYopvHe9ljdpdfGpDbqmIEvjfPjB77gTglZujdwmsmH1wA6EzeGoIfMpVEydDwH0L9ELxWLcEOFZnY/6KGWuKMUcHPSnLrcEQIATsnn45Go3wJQTN1qYsw9hwXjG0eT+62B7MCXQ9Kiv+ggP0Hk2mLftgp/zWT824tB0d9NIVpunCHkZifbu86Vdd0nm5oq4pRuYMkvuZCRaJqwvJM6k3+GojBilE0U3lNEXxId5r64+vfK945dctQfJ9Ej+MPNt5C/uIM+ftPlRlOLOQqkGx9Rb2Qi4kBfFnphxeFU/5LOZl7OLCme7g+1w90fPhKkvyfgSc3iqd0qBt68ZFfPiN/9jYTNW9NkVZSNcunTjXCs3hxU5fajbX372Q1VS2LyjUdMgc6iHn5NseXU1d8YtLZRmCQboFhgjsB5qlkn4DBOE0wH8I6cDqhAa2+6EqvuJCfam5p
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 11:32:59PM +0100, David Hildenbrand (Arm) wrote:
> When copying page tables during fork(), the child is not yet assigned to
> the right memcg. When copying possibly pinned anon hugetlb folios, we
> must charge them to the parent's memcg, otherwise we can end up
> allocating more hugetlb folios than allowed.
> 
> Let's fix it by charging the copy to the parent's mm, like we do when
> copying small folios in copy_present_page(), introducing a new helper
> function alloc_hugetlb_folio_for_fork().
> 
> This is a hotfix for v7.4.
> 
> Fixes: c2deb1356d82 ("mm/hugetlb: charge folios to the target mm's memcg")
> Reported-by: Chris Mason <mason@kernel.org>
> Acked-by: Michal Hocko <mhocko@suse.com>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---

Might be bit late but FWIW...

Looks good to me,
Acked-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon

