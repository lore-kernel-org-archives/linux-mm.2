Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 40CFD606A325
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 05:25:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=XBWW20Hz
Received: by kanga.kvack.org (Postfix)
	id 42DF16B05B4; Tue,  1 Dec 2026 00:25:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3B8586B05B5; Tue,  1 Dec 2026 00:25:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2803F6B05B6; Tue,  1 Dec 2026 00:25:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 065656B05B4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 00:25:00 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id B2FF41C47D7
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:24:59 +0000 (UTC)
X-FDA: 85494275118.15.ED36BBB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id DBAE4A0005
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:24:57 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=XBWW20Hz;
	dmarc=none;
	spf=pass (imf15.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796102698;
	b=DJx/fnzKtwKjAjUOcT+aGVqc+FhKwR80E4Jdo533OlO9mjtDvtw9r2nUbri7nh7U3OYRD2
	9Pd9S+32ALoEfhmYnYoYZnMQkzyKqaIa4Fb4SWNbpXh4UVRwIYftSrTggtDaACE1RDSJVJ
	rCr53L0hFsLVpjLaKxGdPkkWrzWSvrQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796102698;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0E+OW9JdjG3LwoTT9hTYwejJsaQsC7NuuOi+M5FHEag=;
	b=g25ZILnJhQSV8w+6WtaY0BK4md7xDRB7ng9YGpyFM7nsTznJh76rlRsiR7gUsxj6lJvnok
	OUIA62PjB+k4xMoXQzmcn9PRqmSNkSdRSHXB/ZN0brOps8w57cPihQCUsw1TfFcU0uMzcG
	2WqKLTSMmPXmBLrgtH79aoNrG1Jg8aI=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=XBWW20Hz;
	dmarc=none;
	spf=pass (imf15.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 78DC641196;
	Tue,  1 Dec 2026 05:24:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AF3B1F00893;
	Tue,  1 Dec 2026 05:24:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796102696;
	bh=0E+OW9JdjG3LwoTT9hTYwejJsaQsC7NuuOi+M5FHEag=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=XBWW20Hz8iX4sNhV4uByNXZIWavuvMlqLqRs/uqkHp/iJaIEH6ijQ6yQL6f8tBMYH
	 qKrRSGBJcdpmaBCm8jGt82VI104woM/aD6j6Ruxzpao6vzHLfkMx0Cx+ZPYKczwqso
	 VX7KAj7P2shj+w2AvbEF3u0P0sylNZGmOTfR0FIM=
Date: Mon, 30 Nov 2026 21:24:55 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: "Zi Yan" <ziy@nvidia.com>
Cc: <daejun7.park@samsung.com>, "Tao Yi" <escape@deepseek.com>,
 "Johannes Weiner" <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>,
 "Roman Gushchin" <roman.gushchin@linux.dev>, "Shakeel Butt"
 <shakeel.butt@linux.dev>, "Muchun Song" <muchun.song@linux.dev>,
 "David Hildenbrand" <david@kernel.org>, "Matthew Wilcox"
 <willy@infradead.org>, "Baolin Wang" <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, "Nico Pache"
 <nico.pache@linux.dev>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev Jain"
 <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance Yang"
 <lance.yang@linux.dev>, "Usama Arif" <usama.arif@linux.dev>,
 "Kiryl Shutsemau" <kas@kernel.org>, "Vlastimil Babka" <vbabka@kernel.org>,
 "Suren Baghdasaryan" <surenb@google.com>, "Brendan Jackman"
 <brendan.jackman@linux.dev>, <linux-mm@kvack.org>,
 <cgroups@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: Re: [PATCH 1/2] mm/huge_memory: set memcg_data before a split page
 leaves the folio
Message-Id: <20261130212455.6ffff196d7fd8d4cb2be2cd3@linux-foundation.org>
In-Reply-To: <DMMKKOIGA9UJ.353PCUUMFLCCJ@nvidia.com>
References: <20261104-kpagecgroup-split-v1-0-f70e947fec85@samsung.com>
	<20261104-kpagecgroup-split-v1-1-f70e947fec85@samsung.com>
	<DMMKKOIGA9UJ.353PCUUMFLCCJ@nvidia.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 1eotze11aqssudma4qznw4tqtnnnnpr3
X-Rspam-User:
X-Rspamd-Queue-Id: DBAE4A0005
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796102697-608501
X-HE-Meta: U2FsdGVkX1+tY7AYsTIVnrbx5GgVuHF/ez4h2VTW0nWVstIoBbf3hTKimsN1FKDsT1JSSvI7jNrtz5iNy51BQl+GfBnXS2g96H5mZ+vGH4DosM38Lw8hzZK02SiK8BoXcp5EjswvYR6fUizWZM2VBkfITgwrevUjGKZz+e9w6JweS+Lprg7BNsdixGqHlFVdUoEIgptbAeV1VCdLjBdndLWYIx5m1Re93diYicJ8yH/VKrLXeNwlBqY5YBv+C5MsJL8sNmksDt1jeFoVqKzf/3rPr6e8HvQqcUUN6VCRV/3OlPS/VOGoZxAL31dKW82ec3UNqhX0v1HWJon6Fxj8OUVadUZZmcSaVCMkKj9ldUKNt89q41gFkClf3Kt8WTgTUAUjof+ezAtei9dsiO2R/DOLgKj9xhzIZck+MkL7fkwjNv4/GCMd+YBofL2uxDDXm5g/VOnFaZFxKDmsMxQoh0eUcGxAEL1D+EVXPFWzXC2gsqg49fnpY0q1FvKTYoe1UCVp+TLd0RIf9HsxtBqjReKrVJAU9uJPArMXL9YsFUx/3+2layHzkqHqmxm6z8ZgAoIHYXRiWo/BGNp36DtQ9qMoNi5FpZ37a/fLZnr3MePgrIXL/Tbx73ogFWTsxrdP00kl0z8swM/UCYOBtxx6TR3Qc07crZK1L0Aap2EHFn5UggEj/U6r1qrVH7J/Ty8s+EtX5Q+YCb9FBEgjw9gFoLchMRymkoURuLUiEXhWF0827jsvVAYnE5Hx93pZpjs30zEw+naWOez90NyfAFSCCFyty9BavIIvjsdk8ngkerQvMNmY2O7sv93ZvgKE6B+Kp+ZNrlSCNzV+rp6UpyGFAZmN5SR1XEqJSvmE24I85Tha6WGEEgOnL7jDTbpBSFNw8L86vm3Px3eqWPwleOvrYrCMdTtqnYUcdlScwnQ5WwLkwNZvlrOn4uVZGpq99AvEZth9Q1wTPIvqFb9Tblx
 AlSWjtl9
 bjI7Rro7CNCTHmvSqF0A7YcLN5VeBDD0jcRaWPXfT1SEalMMDLKtNAcfO+O+5jJWZNa9h3yGr44Eh8zW8OUiuYxbBXCfsGdLyhvo4hfY8Ln2/8ztKSISO9IeQdL0H3po+tglNl/a2Vp1AlEgJ1vR1JwxddzcDIhyWw26QHSAHyyXKwiW6hZr+l3PKYpft9ZFLfjPBF7r+OOK1j4tVSgjQf5/cJstmvJ65iHBgKv8rwGUYi3ow1iDt+YNkuBCZzoVNlF5NVjuKDgI/McFs1Fmkk3ot14fd2a2+VC/nzbcfQAGvmhUxdIWJfbZqG3TRkWfvmDiVdcetN50pjAKAsWG8AXDZLPnUp2XAEYcYhRXhgZ6SWQKYZgbdCrMAIK7O8KZOUQi48qxHldVOauVCsHIQIqjMAxXPt4B4gokT2Prwn1ayIZqoudowtWcMPYHa39wzppW3KF9B8SZvjVbOSZggqYWOI2YdQPGbMoRZJiQ7mZcQFs6lDuj9E7FK65gTHyzmwiX75YsY1TD5gtAtj0huVRc+Mg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 04 Nov 2026 11:33:17 -0500 "Zi Yan" <ziy@nvidia.com> wrote:

> On Wed Nov 4, 2026 at 4:59 AM EST, Daejun Park via B4 Relay wrote:
> > From: Daejun Park <daejun7.park@samsung.com>
> >
> > __split_folio_to_order() copies memcg_data to a new folio after
> > clear_compound_head(). Until then, memcg_data of the first tail page
> > holds the folio's _nr_pages. page_cgroup_ino() can see that page as a
> > folio in the window and take _nr_pages for an objcg pointer. Reading
> > /proc/kpagecgroup as root then oopses

OK, so it's an oopser, normally requiring root to trigger it.

> > +#ifdef CONFIG_MEMCG
> > +		/*
> > +		 * In the first tail page, memcg_data still holds
> > +		 * folio->_nr_pages. Lockless PFN walkers (page_cgroup_ino(),
> > +		 * page_owner) read memcg_data once the page is not a tail.
> > +		 */
> 
> How about? Because clear_compound_head() makes the new_folio be
> recognized as a folio by reference-free readers.
> 
> Assign memcg data before clear_compound_head(), so lockless,
> reference-free readers get the right value instead of bogus data from
> the overlaid ->_nr_pages in the first tail page.

Thanks both, I queued this -fix,  Looks suitable?

+++ a/mm/huge_memory.c
@@ -3860,9 +3860,10 @@ static void __split_folio_to_order(struc
 
 #ifdef CONFIG_MEMCG
 		/*
-		 * In the first tail page, memcg_data still holds
-		 * folio->_nr_pages. Lockless PFN walkers (page_cgroup_ino(),
-		 * page_owner) read memcg_data once the page is not a tail.
+		 * clear_compound_head() makes new_folio visible as a folio to
+		 * lockless, reference-free PFN walkers. In the first tail page,
+		 * memcg_data overlays folio->_nr_pages. Set it before clearing
+		 * compound_head so readers cannot mistake _nr_pages for an objcg.
 		 */
 		new_folio->memcg_data = folio->memcg_data;
 #endif
_


