Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17245606A31F
	for <linux-mm@archiver.kernel.org>; Fri,  1 Jan 2027 11:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bj2L0oM2
Received: by kanga.kvack.org (Postfix)
	id 255B06B05B2; Fri,  1 Jan 2027 06:05:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 22D716B05B3; Fri,  1 Jan 2027 06:05:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 143C86B05B4; Fri,  1 Jan 2027 06:05:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EC9336B05B2
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 06:05:34 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 7857D160774
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 11:05:34 +0000 (UTC)
X-FDA: 85607626188.09.7472552
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id DEF6A8000D
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 11:05:32 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Bj2L0oM2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798801533;
	b=w+xdNe/npessm+XbwPogVEb1nOANVv4f5d75o8W2MFnPmWZxApuDbm+Xu6dFHDG3vx4WBc
	b7AmW0LIcvndzBwlLa/HKRAgQe8M7/XCK3knnIJ4iy76ohnONBGLU9eHA80xc5dBmj1Bjs
	AouV9QW4m7ukkXCtt0SGvxvhTB7PzdA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798801533;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mEIDO1KLI25RMGtkBfvEsqqkjfzfEDRKggCEWve0wRk=;
	b=41rgr8/1Pi2PPZyfzFw1vPMUnD9Cmk5cqhGZLksnmKmt6tuQbBRZAun26fd8zn03FeLc9/
	yRi4yD2hxKxb1g2RUmg1DrJa1f2QfKCdW1ocHgLtcAhm7j9NcB5fcAB+oUPhcdrM0Jb6nf
	VZqSkkvvTbgxkM+EYi9exLHOyX0lPVc=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Bj2L0oM2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4AA8460D53;
	Fri,  1 Jan 2027 11:05:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCE091F000CA;
	Fri,  1 Jan 2027 11:05:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798801532;
	bh=mEIDO1KLI25RMGtkBfvEsqqkjfzfEDRKggCEWve0wRk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Bj2L0oM29nAXPdMTOy9dc8DbJGQfda3NAecpDxzwu1E2vsLEG3cEBlvfZc03+iJj8
	 oRk+q8yikM5+IDWPTKRg+rwGcNeqEZsZDiEK7fhLHoBVAryDIyJl5A5nWEiDxJiVE9
	 16MLW7ZhGWrEe3D78qDg13FzCEtAUon+9gaojWqHLJL+qGmYDXfKXlRZzwVP3tuSMH
	 /D8VJAUIL2Sib/fjCcHu+20vr3WAAl89w+ZakxQgW31jXkgNuaLDvafqdOyMtk6Ezb
	 SEd6z6Kuk5CPRl2b2GsOHzkmawgYQ2uzaulP3z6Mxz/LwcQELvhGYQovqgl4dczky3
	 c5Y5WjF9l0eyQ==
Date: Fri, 1 Jan 2027 13:05:20 +0200
From: Mike Rapoport <rppt@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Alexander Potapenko <glider@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Gregory Price <gourry@gourry.net>, Harry Yoo <harry@kernel.org>,
	Hugh Dickins <hughd@google.com>, Jan Kara <jack@suse.cz>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Michal Hocko <mhocko@kernel.org>,
	Oscar Salvador <osalvador@suse.de>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Vlastimil Babka <vbabka@kernel.org>,
	Alistair Popple <apopple@nvidia.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Dmitry Vyukov <dvyukov@google.com>, Hao Li <hao.li@linux.dev>,
	John Hubbard <jhubbard@nvidia.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Marco Elver <elver@google.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Muchun Song <muchun.song@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>, Rakie Kim <rakie.kim@sk.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>,
	Christoph Hellwig <hch@lst.de>, kasan-dev@googlegroups.com,
	linux-cxl@vger.kernel.org, linux-mm@kvack.org, tj@kernel.org,
	mkoutny@suse.com
Subject: Re: [PATCH 29/39] mempool: don't export mempool_free_bulk() to
 modules
Message-ID: <azeIcL1wEkZbQ7wH@kernel.org>
References: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
 <20261230-mm-drop-unused-exports-v1-29-2b0dde337b57@kernel.org>
 <sashiko-outbox-294217@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-294217@kernel.org>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 5kmz5a93e1mtwstzak8aa5ett49gf7jy
X-Rspamd-Queue-Id: DEF6A8000D
X-HE-Tag: 1798801532-512738
X-HE-Meta: U2FsdGVkX1+jpy54kpI76LwMtbhThyfyuj5mOIUfr8NLP3zODTDcfRwOWdoJvC0Sq7HNC4mnCLmFy5McQXFqvdVEhGKguFhvneREH7WsPIAYwPJvylk4/AkN9XCmNwxR67qeNi4QvnRpXTqjwDSH25ErULCFFQoopFRQ82diMu/5vDsOE8TKH7xFzUz1br7qFUZuBElZ1JYyVt2muhxGQMgAK2geoU2XCR1VooeOZ4vNIFaT0oQXPmgJNRoWMze3Qj897g8qqFDJShro3vn7ro5pCvJePKY525GquXHjMx5Rh6kDUFukJer2mScgpTSTQ95Up47numkW3n7JqzTZ+TGhTRYIDnd9CXSu3U1RsfdtCnu1Vz7JyLZlFjGJi7WlDe7rTdqe0yjIdUCMUNIbNOoX33bRNAqayAUF7yH22tYq+TqlIJFqPUfG/iQREhiZnxZR1wMyH+7RoM6Y/lKAkgdt0ufcbLD2cRbUuc5tYxILyZZN1ixFmCjPbX+mrYD4dfb4AnTu+6eHdYFAz5yDTvzSaAWhzPtMG0H2VerpJ9PAPNSpxbBH9LVIfiP52X0Afgsvkopne69qA1Vw/gQmPQFNlB5JkloiZgKNRbWKWZAlH8msCpnYqK/ZV8ErrWMXVclF53T8nevUfTsTXecDWayWvJZgjrRMaJw+Zu3EYYZrj5N0W3G9aP8taJuoYPvdhk4oE8O/PPNvw5c6Q7piGwwWnufHzUlMSRuLNl2mghWbv0+HKtFfMkcIG7cTgF3AockfX53lZcC78F25c0ko11fZmnVY2UTHAVcVIwabh0FeUFgidzqJ+oIebCD+V+/FGgTeAfm2OAalqEyxcrvDo8EvOGiF6OspRjdPz8Iq+mI0Al3/ZFyg5EB3XZ+YKjW+rgQ1Mcf3z7Lmg7pztoQst8MypQXXZDwxzTxnUIxdvviRXB1OfhImrAXNUHRlSsrA1CQISaJG8EBU9zwxBMr
 9pLtazhH
 j5k8zht1d3NCP+swpuxv3uyMtXDqBx1Sx7pms698xfubPrcEVPzNA40wFEQhASWqDAFHtxGDFQk7qnzLN6nqxE/t3yn3DH3AwbVf7ldu7u4gnTD7PqTsud6JLAX17PD9c8pe3Nz6KkDEun/Grwx2Y/31BlDswlMSk2hcK59uWLeIGVyApPqJhCc1e6isxykLg6Gq0tcB4fy/QWMKMqKRT259eZZezRDTWEGttf6nHUBoFv+LtRi9bNVKHHFQMx3HWIn3gc3E7LBR4fwZLTzjFieQ2oTcfCE35I7c+R/LyIiehQAa7XLq9l9JNJIWSySCRjGXUZAwi/7AVRHkpOQUrlIapvYa15vq+8rwXkVKy/8WJok0YpvTJw/ejyI7gsygWiso+C1wd9BWV7UiZ8ajCZryeFj8z9iVwaQ0/TzQIck8OhRAb4jzPY3sYjLSP1fp6ZtyCxErayh1750wz+S0506CuveCgliZbySrCTKXRug1plSnO0JGpuAGLvy3zWTQYKFn22hsihvVRtRfaU4U/VLZ5xj0vumzLhR7IuLQ9UML0xEAk/GyzRDiPD5Cj+pBEJ28VA7vlb/5FgmKIAX6qKC+jr5/yM35BVJXTcdQFl19Q4/DNyB8T0JbD0/WGYGHf72cbgFqi0aVNY9EhQ4EMG2Ewa99ySavuL/WTOBYiWBM2FnxTT3UvLsGejA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 31, 2026 at 07:49:04PM +0000, sashiko-bot@kernel.org wrote:
>
> > diff --git a/mm/mempool.c b/mm/mempool.c
> > index 6c9f89c3f48ed..0709bb227a91f 100644
> > --- a/mm/mempool.c
> > +++ b/mm/mempool.c
> > @@ -702,7 +702,6 @@ unsigned int mempool_free_bulk(struct mempool *pool, void **elems,
> >  
> >  	return freed;
> >  }
> > -EXPORT_SYMBOL_GPL(mempool_free_bulk);
> 
> [Severity: Low]
> Should EXPORT_SYMBOL_GPL(mempool_alloc_bulk_noprof) be removed as well?

Yep.

-- 
Sincerely yours,
Mike.

