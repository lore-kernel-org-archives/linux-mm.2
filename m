Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EAC2C606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 09:13:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=KCG/Sb4R
Received: by kanga.kvack.org (Postfix)
	id F3BE36B05B1; Thu, 17 Dec 2026 04:13:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EECFD6B05B2; Thu, 17 Dec 2026 04:13:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DDB946B05B3; Thu, 17 Dec 2026 04:13:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 699C36B05B1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:13:23 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 510D640259
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:13:21 +0000 (UTC)
X-FDA: 85552911402.04.FC49AF3
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	by imf14.hostedemail.com (Postfix) with ESMTP id 60D1C100012
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:13:17 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b="KCG/Sb4R";
	spf=pass (imf14.hostedemail.com: domain of fengwei_yin@linux.alibaba.com designates 115.124.30.132 as permitted sender) smtp.mailfrom=fengwei_yin@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797498799;
	b=nuoPWVdw4gdPp/uqk8OINpVIkH4adcOj4dOQrTJciNxe6JJSXI9xDr9qksKjFAyb5IEYfO
	ShqQ12MH9BYzo6e7+MUcztXTSCYX5nDHL0ROQSI+IyNylG8nykPwqYT2tizxrjHzMCrmok
	TycNE4pbKj3/Z8p8xQRHHZAVe9UIq+M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797498799;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=npDgGfoCRD7v1jThRA30oAr9yoMae2uSmiJsJiMgfhw=;
	b=u/ZHnjuwIxJJxUlMxl1bjcpZ+2wMevr+nVzE9S+BoEIRKDHC5iPqSVu+NRt7XTMS6wtIat
	rtfiDIgRn1zQrgr9LgldaLJzAVAUCaPmZrGR4I8EjTZc20Rvlq7qBIZBysEPQDrL2A89qQ
	p3rSuWGuL0/MzYtoHE6Gl6hSyDsnc8Q=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b="KCG/Sb4R";
	spf=pass (imf14.hostedemail.com: domain of fengwei_yin@linux.alibaba.com designates 115.124.30.132 as permitted sender) smtp.mailfrom=fengwei_yin@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797498794; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=npDgGfoCRD7v1jThRA30oAr9yoMae2uSmiJsJiMgfhw=;
	b=KCG/Sb4RQ7bIkVGoNmj5LlXuhhPHVuhr9lU77NjmyoLPcbQwInWCNED1A94MThdEsnui2lE2nByQDH45w7WTRXHaj1+VIhwTBWhaQyWtlVHdKIGKC/y081zMljRuneEovzZ5Gg7cDTrMsirnwxOgCu4UPCx4tYFu/sTjWmkEWQU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R691e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=fengwei_yin@linux.alibaba.com;NM=1;PH=DS;RN=87;SR=0;TI=SMTPD_---0XHbE8LX_1797498788;
Received: from U-V2QX163P-2032.local(mailfrom:fengwei_yin@linux.alibaba.com fp:SMTPD_---0XHbE8LX_1797498788 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 17:13:11 +0800
Date: Thu, 17 Dec 2026 17:13:07 +0800
From: YinFengwei <fengwei_yin@linux.alibaba.com>
To: Zi Yan <ziy@nvidia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Hugh Dickins <hughd@google.com>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Alistair Popple <apopple@nvidia.com>,
	Balbir Singh <balbirs@nvidia.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Barry Song <baohua@kernel.org>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Byungchul Park <byungchul@sk.com>, Dev Jain <dev.jain@arm.com>,
	Gregory Price <gourry@gourry.net>, Harry Yoo <harry@kernel.org>,
	Jann Horn <jannh@google.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
	Kiryl Shutsemau <kas@kernel.org>, Lance Yang <lance.yang@linux.dev>,
	Matthew Brost <matthew.brost@intel.com>,
	Nico Pache <nico.pache@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
	Rakie Kim <rakie.kim@sk.com>, Rik van Riel <riel@surriel.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Usama Arif <usama.arif@linux.dev>,
	Ying Huang <ying.huang@linux.alibaba.com>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, kexec@lists.infradead.org,
	dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
	linux-btrfs@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org,
	linux-cxl@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	nvdimm@lists.linux.dev, linux-mips@vger.kernel.org,
	linux-sh@vger.kernel.org, linux-doc@vger.kernel.org,
	Phillip Lougher <phillip@squashfs.org.uk>,
	Pratyush Yadav <pratyush@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
	David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Felix Kuehling <Felix.Kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Dan Williams <djbw@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Yoshinori Sato <ysato@users.sourceforge.jp>,
	Rich Felker <dalias@libc.org>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Lyude Paul <lyude.paul@maintainer.cc>
Subject: Re: [PATCH for 7.6 00/26] Use PG_folio to identify rmappable folios
 and their pages
Message-ID: <ayOno1uFQGmStsxV@U-V2QX163P-2032.local>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 60D1C100012
X-Stat-Signature: uc8dog8eijip3ecnpwmapffbpin8zxp3
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797498797-877480
X-HE-Meta: U2FsdGVkX1/27F6Jt2IilxYC+CcGFC4+5EhDn1JxlzGiz6k0iv1ub2ZKgAPcXPR6Z5MYMuieJ61VaatrtwHmQIAhSASrXl1e+Zn1TLisYirY/YixTxIK3xrV9Kkno351GHrs1EBU71LjbqW92Q8+L5lnkDL+o1//vZ/LUWJy/40xaj6B0NToVJeibIFxvWL5XQ/iCMneeV8AybeL3jJe0fQI7fzQI5y7bO+9I82hyKhPwVeX4ajh1viSnuVgYYXsdlF+NFli0V8Wai1p9hsUJQyoT0kS+a054QR9tNkG0Kd2OgzCjiL9/pNq6jv+0gSaKzuA1Uwh5/aMq3lgoyt2CVBo8XT/iRwwqqykan7FROFxGLwN0Ug9ygDo+NtwSkC8DLzcJJgBzNzfiGd4X8ewWl3ov8Qocap4eTsWJ0BQ3JWcdg2Cgl5yD7qXI7X/us4DkVi2eNjT6RUjNb03a9/Fz/qAX5/ezslmjnuy7kjtf+mDG2VOzZKHXIMbcgshs6rwqC2HZhi9btE/WG5KdqfBiML6rppQBFUfus70YuwJ1rIfQsuWwoR6vynUjdDvmq3a+xa5zEXVjLY1WbY+0Y3T3lk0KLL2cG/GvcPZVUaWf3rNBhMOF1883YnhNiD9e4KkzoLPFFpGOSPEgxAqdlY1oRStT+GiN/6QuIufG+1bOJ1t3E+mNEDUcjZW7xxal9KlEf9bdw0RLSjZUrm1axHnJfKz5biGkOlx7FzMlS5pYp+DitymwWvvr7TkVFMSIsewyG/EOrKc6FfyW82UGISG+qv4SLgHC7y9zQM31N+e5qoAbShndsj+n/hcAXYY8FUE2g1cxKL+MeciVGB1h1hQxOYNC1qWkDaoFTI2GTkPvf8tJZPhuu8Q5xCC7hqnFf/h7r3xcM2iWhMQLEyaH70C0/w6cEGAVZmfaugomXyhvhr+RaVodXuSKDzqxn4MaaRuxCqZSSvRbOjpXw/StM8
 hakGAkqi
 Bhd9BzCzglUkLi17RdPb6Iu5t5PdqG56xt6aErcpRovBYJzKd1hdpPLoU7pT9jSojHOqF6/s4sFwqnZkX6ugOUOq4UIBf9xXdHRhKvxOGldzQac2HZk5L4U6AoqFH4RwIUH03IyKJfUKfGeQos6UMolxdiDXZ65TOYzavKWCBD0n+SmrbcMx07X7oVHU1b3VYgry1dtR1gJITfdNbSPYVgTssSyG7c2Cd7bkfUWpzw6h3qyDIrA6CaXTfbdrx89bncM0bSjrR1OCSHLc7rqz10ImFOQ7jyoMCkH0Tear7sIU+XCy98nOMnUhTkvRBgps6Mvm2tmVG55Tji3IXzUNFTC8CPjHNYJ7fgfqS5QhAJQStcb+xpsVU1ykS6XiJeWub4/OCbDlzb2qy3PAaqX8NeIKJUgCyIRuZmFUJ23WOFENyFRSYEAjXInIa574NRj/jctkt86aHQv+5u3bwtM8PTkoJ+r/Hg9MDq31R8GChZDMhhm2A+mgNgSPn0O4mzfY3MI+8WD3/36rXzB/wxH5mUyEvK1ej6Fy/JIBEwsFXFqImP0oF4JA8I+9KIwgl7dmO0+t+XE5lBYT2DmU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Wed, Dec 16, 2026 at 03:02:51PM -0500, Zi Yan wrote:
> This series uses the PG_folio page flag (reserved by commit b26c65bedbff4
> "mm/page-flags: remove PG_private") to identify pages belonging to
> non-hugetlb rmappable folios, and stops calling into rmap for user-mapped
> non-folio pages (e.g., driver buffers mapped via vm_insert*(),
> remap_vmalloc_range*(), or driver ->fault(), and vDSO).

For pages inserted via vm_insert_page(), memory_failure() can locate the mapping
task through rmap. Why are these pages being filtered out here? Thanks.

Regards
Yin, Fengwei


