Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C3EB1606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 13:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=myFnIgSy
Received: by kanga.kvack.org (Postfix)
	id 474086B0726; Fri, 11 Dec 2026 08:54:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 44BF66B0727; Fri, 11 Dec 2026 08:54:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 38B316B0728; Fri, 11 Dec 2026 08:54:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 062FE6B0726
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:54:52 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 8E834A87B1
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:54:52 +0000 (UTC)
X-FDA: 85531848024.01.4A25F48
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id CE358140005
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:54:50 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=myFnIgSy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796997291;
	b=LnA9jvUFWIV2ZwawckqwaX4bHUBZbD2PownECikFNvgaATqrky0WojTJWMNvm91k2djNU+
	jRASUGgVlv/A/YbbwZNR3ZQW6rMtgQ+TLOVVav9C1SImUwjEkNo8uvhPmuMnLaeSUJnU1b
	6Soef6uC+tnPZKrdlvAAJipFb+lIJo4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796997291;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PbHorRWId7DEWqGE58pYDu08Pt3XVfofISlM1bRNhaY=;
	b=fyAl4VEBzOGULQC6y1cT8PJmB1dpWdzZjlOrLI/9oyFVbMFyS1CDlnIMJWOTEyMfQLOweG
	UVKSBx2gpUDQhm7X2JXN4uzXtvoXfmZBRgEhtEl6c8nxS9CLGGDaIVjPdV+dtZTgO7Rx/n
	0/ETEhUg1CiZ5miKx0Mff9owfmiZPbk=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=myFnIgSy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EA05544952;
	Fri, 11 Dec 2026 13:54:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D48E51F0093B;
	Fri, 11 Dec 2026 13:54:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796997289;
	bh=PbHorRWId7DEWqGE58pYDu08Pt3XVfofISlM1bRNhaY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=myFnIgSyVedlbCa+b2egHAo2SYQZfNvqPfu8PJ18mPDhW+AnEuGPAjcq2JTK+dsiq
	 62MfbAgpOkV3S7KKWpMxOeKhiVlo5fnxXVwsNRd9eenQozL3aUSw2ZTTzE7cemE0Jd
	 vd5mT8KMfj+GXR16+4CcjlXXcSxLNw+VkfviCYoWBrw+mx3vIz+j/i8tJAlDrizXXi
	 SBTe5oysNrZ0Lp56ULp+CxbnO9GrR4ggRCJE9yu+jc51U0E2YlUQUbdoRwDXindIIo
	 80wHhfFLJ3OhHG3jZUlk3EOFjWkSfgWPtyTpF4gdqKEHzHipAVlM46+v6unVUmsO27
	 iZeF2Agxp4Zvg==
Message-ID: <sashiko-outbox-263571@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 36/65] mm/mempolicy: keep private nodes out of
 migrate_pages() destinations
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?R3JlZ29yeSBQcmljZSAoTWV0YSk=?= <gourry@gourry.net>, "Yury
 Norov" <yury.norov@gmail.com>, "Rasmus Villemoes" <linux@rasmusvillemoes.dk>, "David
 Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Oscar
 Salvador" <osalvador@suse.de>, "Johannes Weiner" <hannes@cmpxchg.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Zi
 Yan" <ziy@nvidia.com>, "Harry Yoo" <harry@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, "Danilo
 Krummrich" <dakr@kernel.org>, "Johan Hovold" <johan@kernel.org>, "Joshua
 Hahn" <joshua.hahnjy@gmail.com>, "Rakie Kim" <rakie.kim@sk.com>, "Ying
 Huang" <ying.huang@linux.alibaba.com>, "Matthew Brost" <matthew.brost@intel.com>, "Byungchul
 Park" <byungchul@sk.com>, "Alistair Popple" <apopple@nvidia.com>, "SJ Park" <sj@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Peter Zijlstra" <peterz@infradead.org>, "Juri
 Lelli" <juri.lelli@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Ben
 Segall" <bsegall@google.com>, "Mel Gorman" <mgorman@suse.de>, "Valentin
 Schneider" <vschneid@redhat.com>, "K Prateek Nayak" <kprateek.nayak@amd.com>, "Kees
 Cook" <kees@kernel.org>, "Michal Hocko" <mhocko@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Kairui Song" <kasong@tencent.com>, "Barry
 Song" <baohua@kernel.org>, "Axel Rasmussen" <axelrasmussen@google.com>, "Yuanchu
 Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "David Rientjes" <rientjes@google.com>, "Len
 Brown" <lenb@kernel.org>, "Pavel Machek" <pavel@kernel.org>, "Nico Pache" <nico.pache@linux.dev>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Dev Jain" <dev.jain@arm.com>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Kiryl Shutsemau" <kas@kernel.org>, "Xu Xin" <xu.xin@linux.dev>, "Chengming
 Zhou" <chengming.zhou@linux.dev>, "Lorenzo Stoakes" <ljs@kernel.org>, "Pedro
 Falcato" <pfalcato@suse.de>, "Jann Horn" <jannh@google.com>, "Chris Li" <chrisl@kernel.org>, "Kemeng
 Shi" <shikemeng@huaweicloud.com>, "Nhat Pham" <nphamcs@gmail.com>, "Youngjun
 Park" <youngjun.park@lge.com>, =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNs?=
 =?utf-8?b?ZSk=?= <willy@infradead.org>, "Jan Kara" <jack@suse.cz>, "Waiman
 Long" <longman@redhat.com>, "Ridong Chen" <ridong.chen@linux.dev>, "Tejun
 Heo" <tj@kernel.org>, =?utf-8?b?TWljaGFsIEtvdXRuw70=?= <mkoutny@suse.com>, "Dave
 Chinner" <david@fromorbit.com>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Muchun
 Song" <muchun.song@linux.dev>, "Dan Williams" <djbw@kernel.org>, "Vishal
 Verma" <vishal.l.verma@intel.com>, "Dave Jiang" <dave.jiang@intel.com>, "Alison
 Schofield" <alison.schofield@intel.com>, "Shuah Khan" <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, damon@lists.linux.dev, nvdimm@lists.linux.dev
In-Reply-To: <20261211-private-numa-nodes-v7-36-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-36-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 13:54:44 +0000
X-Stat-Signature: jops1btmotu8i758yo8aqcp1oiw7ts8h
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: CE358140005
X-Rspamd-Server: rspam07
X-HE-Tag: 1796997290-695000
X-HE-Meta: U2FsdGVkX1+9b9Sx3GD7d7PBT5qhwkGeZY1MGgsuMRVQWv4+1tS4/GbbedAjiFRklpmOr8fQJyPMfw9S4N0oyVO+4O+aj12Au0wn46jRe+gBtpuuPE92dqCcQu8lAzXUZVoN1Oi+5sYuB/gDagdgvcp2CKSwcP9dcLFpyMnfqJSPXjUlggc2cRuhgvSBRRctRsWEesKwpnCghfLo2rticLHWacxZ7VGumXY8n4Lt/tkK2nsXTsH/CK+0l0hp1DRHykInWzY9G2oD78hM3VUcQH0gWYuuXH0+DabBt2io0xNuB8vyLknV4zkrRXFYNk/EYAlta7gyHrjrCZWIfaLOTfrexZ7sGPmLry2435MQ4uzPsrGZ5h+M6eVgYdJgRYnRAtQAwebzd87khHOhK+FJP71FmpYOyodphg/nScQ/o/j2USXdf/HM+Jr0eFcnw2RPW16W2sbjOWrCFuB4/CQJvl9byJ+MY9cytuWjKHxsvXn1uRTwtDjK3wuKefyXO+u4mL2KP21O8gqMdwIuDRLJuMI7w+UNO/M7TvFFovph/600qnKQ3zXinkutJ6X44ybFZ5F7GJ24PNYcfrfGkmis80LAXrUHVHDz5tZEEcIiJppOrztQz/8XBtyZyG2rF97exuiQB55fR6HoeYqPdXFnFQFhBpGc/GeOPSJnEXxipDJXPcphb7A9ldsBT69FJ4JVMi18zt2sRKqAheHdQU7xly+3wgaQVcV1I1iSDpSmiVtw2QHGC3mGSTFA0tz23Z3NUOlPaUPjMyI8IX/FA37H/QeWNNvU/b5jY5bkwXibyEMljpPs0yOSWa2DWE9fPUUlWXsDtfBiTzC3rAvY6aBoP/U1mAhQMVNK7bNJGHAfFaJoX3WBS0Z6ojevPHgrvLyHK7WiZlsojCMaAwMI+tf3OTFOFzFvQYVid4TUZtPhQcAfjWqtTc1YxPRuorqwhVOMr/uyNGN2RNZ+vWEWUf2
 h6AnJLj+
 s+KVSiEpFTI1NrxzBGz8rLB9uf33id8rwyoEx6gFuMu6//X3jzgOXgR6lBPX+u/5Hiy+6B7CB5wOSVNOBv5cMe0+3Jw7lJY/NZYMQgayjJ7wxoS0fcgMtSDTdg05nO4ZN8ElUVgvQ8EIBepAlVFei12d6TaKR5lFXWcevgFfdEt6EqBpmyVAN/FGLUkMqMUKjmn065LuwI2pigvCnuc7axkgcYPz/ePQPk5srO+l4lqc9G4XwLXRouJgxi6BpUZ8jD0gw3S/POLoZpgG7SaGzdQLkWiJAFRBldbGcreBfmjzB7oIw3ZUNWcRnBXAUF84tzvdsgT+aGEybhHOFqqu4U3TGqum8xiVSKoxSuMqRjKQZ9OP5NCyTWaNFaulIrW2cF6QTlaoDTmmaBwevvdJteSWkIIQjdOPOBj+jKwu/8ZdNB1j9p2vvEZ45SwN6B+w/Rsj7jk00ktBmPI2TmE17EL3kPYRuWDtwWxnP/C6bQn8l04FwAGZAq40JRecUCDlH3mTLP5JsHAn2XX9KLwDzzBuIAgekG2uU80qhJNU0LIcxg5dwe4NKlx/Ss4P8ZFP5CfpihKwNOkeVENNG82EmV3CcuFWc0QPBYI5wagvaU/YPpCeQP/GHz3d2LBisY7EkGTCbAUJNXA8CAuIo4aus9ISw/eRqvEeryCZiAzHYO6wtQH12HLKKFhHZgdPEClN9k9GEkJKM1ObNtqgvh2sAwe5DmgWOaGI7Hmt42ycIEI/jIngKT3NdKVJ2yuT14KD1J0WDvt7xL7/jYZj+cBGvHGuIxaAsEJaBciYFxsEeG3m5/5NvgH2HsZ2SzxGdmSMI0SNFqyRktUIV86nGOPE8kr+Q0gTswDljbEhiEnj2k/X0/TvIcC+V/RLikoUX01NJkehLNYiNNXelUiUoJVoSPHeWDCesL52zsoJdSVcgSJxdd9g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/mempolicy: kernel_migrate_pages() leaves private nodes in
  old mask
--

commit a077a3a6522e40b20e10dfdf9b54058a9042cc7c
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/mempolicy: keep private nodes out of migrate_pages() destinations

This commit removes private memory nodes from the destination nodemask in
kernel_migrate_pages() before calling do_migrate_pages(), returning -EINVAL
if no destination nodes remain.

> diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> index bc8c07bf540ce..1e3a39e2cced4 100644
> --- a/mm/mempolicy.c
> +++ b/mm/mempolicy.c
> @@ -1962,6 +1962,8 @@ static int kernel_migrate_pages(pid_t pid, unsigned=
 long maxnode,
>  	}
> =20
>  	task_nodes =3D cpuset_mems_allowed(current);
> +	/* Private memory is not a migration destination. */
> +	nodes_andnot(task_nodes, task_nodes, node_states[N_MEMORY_PRIVATE]);
>  	if (!nodes_and(*new, *new, task_nodes))
>  		goto out_put;

[Severity: Medium]
Should private nodes also be stripped from *old before calling
do_migrate_pages()?

Leaving N_MEMORY_PRIVATE in *old while stripping it from *new shifts node
weights and ordinal positions in node_remap().  With private node 1 and
common nodes 0, 2, 3, migrating {0,1,2} to {0,1,3} trims *new to {0,3} and
remaps node 2 to node 0 instead of node 3, leaving node 3 empty.

Each private node left in *old also causes a wasted full-mm page-table walk
in migrate_to_node() -> queue_pages_range(), since queue_folios_pmd() and
queue_folios_pte_range() skip non-common folios.  cpuset_migrate_mm()
strips N_MEMORY_PRIVATE from both from and to to avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D36

