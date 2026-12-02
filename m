Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C0CBF606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 14:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANzXM5aJ
Received: by kanga.kvack.org (Postfix)
	id DEB776B062E; Wed,  2 Dec 2026 09:20:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D25D96B0630; Wed,  2 Dec 2026 09:20:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C3BC16B062E; Wed,  2 Dec 2026 09:20:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id AA9EB6B05D4
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:20:00 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id DDF53C033B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:19:59 +0000 (UTC)
X-FDA: 85499252118.22.EECE93F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 135DAA000E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:19:56 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ANzXM5aJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796221197;
	b=2H31cLHNkh+V9aUbG4oWL20oyxWQsuaFnIl6ouGppSBQqsDwYlu3fc9PvjmF1P5JMBW8xZ
	HMuWwFQu4Pb2ARSlnQY65ZLe+5IhYDhMQVo9zY8b6P4873tzN2QgZHWbAWyTf8dUGDcpGL
	06aaFCfu/Ge8sX7GJsnumG28KR6/Fvk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796221197;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2/y8sR9TAovaQdfNoy9yIC7thT6FFRFdt0aOZ4wcYtQ=;
	b=LuFTek4YjUTP18aR3YisVKkPTYYiNQkaloT4tuZgVdgqv5rsFthkO9ZYVLomWtifNVEb+w
	Fa5Ra5iaad1VkJstKNyxzI851YpKpuTkSUY4ES7uepcrrGPF4EPmBp3yrhm9ggvACZZjUo
	WE3oZYQWRnkhzYMFXFxywwcy93qFMJE=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ANzXM5aJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AA9536285C;
	Wed,  2 Dec 2026 14:19:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2C791F000C1;
	Wed,  2 Dec 2026 14:19:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796221196;
	bh=2/y8sR9TAovaQdfNoy9yIC7thT6FFRFdt0aOZ4wcYtQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ANzXM5aJufAx833ZQuqdwVVzsdcUBeNSwzeCw/ztb8H0Z2xAOslSWuZruia6Borcw
	 0WkGI54cGwnAp1VpZTeEU57l+gFOkRUZoi6eKzGNd8PGCBnfXxIbP8j+jX1tSPyCiR
	 G9riTYKBOBomnI6XDseN0gzVhVDj+4Cgj6ZizQCtDABjTXdStzTzOuBHTIZMVj+jQG
	 kJF9oDVxkW/XqplcUYNoFu85dLVA8Wvx6xsDvHBLwqqSZ46yHPx73NfomQuKJPrNN9
	 f0l4Bat3+yhD78U1me2gxg3JTxhheHRbhxo/y7BGYiAprADnXSW4mTAdY+C73D/XPQ
	 kZ5eAGzMZZDVw==
Message-ID: <sashiko-outbox-245941@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 06/10] mm/migrate: keep folios with private data off
 the batch copy
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Byrne" <daniel1.byrne@intel.com>, "Shivank Garg" <shivankg@amd.com>, "Ravi
 Jonnalagadda" <ravis.opensrc@gmail.com>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Zi
 Yan" <ziy@nvidia.com>, "Matthew Brost" <matthew.brost@intel.com>, "Joshua
 Hahn" <joshua.hahnjy@gmail.com>, "Rakie Kim" <rakie.kim@sk.com>, "Byungchul
 Park" <byungchul@sk.com>, "Gregory Price" <gourry@gourry.net>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Alistair
 Popple" <apopple@nvidia.com>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam R.
 Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Karim Manaouil" <kmanaouil.dev@gmail.com>, "Frank
 van der Linden" <fvdl@google.com>, "Teja Vojjala" <tejavojjala@google.com>, "Pravin
 Tamkhane" <pravintamkhane@google.com>, "Kinsey Ho" <kinseyho@google.com>, "Wei
 Xu" <weixugc@google.com>, "Matthew Wilcox" <willy@infradead.org>, "Davidlohr
 Bueso" <dave@stgolabs.net>, "Vinod Koul" <vkoul@kernel.org>, "Bharata B Rao" <bharata@amd.com>, "SeongJae
 Park" <sj@kernel.org>, "David Rientjes" <rientjes@google.com>, "Xuezheng
 Chu" <xuezhengchu@huawei.com>, "Yiannis Nikolakopoulos" <yiannis@zptcorp.com>, "Dave
 Hansen" <dave.hansen@intel.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "John
 Hubbard" <jhubbard@nvidia.com>, "Peter Xu" <peterx@redhat.com>, "Rik van
 Riel" <riel@surriel.com>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Tejun
 Heo" <tj@kernel.org>, "Fan Ni" <nifan.cxl@gmail.com>, "Jonathan Cameron" <jic23@kernel.org>, "Aneesh
 Kumar K.V" <aneesh.kumar@kernel.org>, "Nathan Lynch" <nathan.lynch@amd.com>, "Frank
 Li" <Frank.li@nxp.com>, "Dan Williams" <djbw@kernel.org>, linux-mm@kvack.org, "Mike
 Day" <michael.day@amd.com>, dmaengine@vger.kernel.org, "Vinicius Costa
 Gomes" <vinicius.gomes@intel.com>, "Frank Li" <Frank.Li@kernel.org>, "Dave
 Jiang" <dave.jiang@intel.com>
In-Reply-To: <20261201141259.2124188-7-daniel1.byrne@intel.com>
References: <20261201141259.2124188-1-daniel1.byrne@intel.com>
 <20261201141259.2124188-7-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 14:19:52 +0000
X-Stat-Signature: 9dqf5xycsy97r3nn9dw6a5y4mjr1x3gj
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 135DAA000E
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796221196-550139
X-HE-Meta: U2FsdGVkX18pdp3U3KqH0rtCcjEQ9V1hc5deornaGd/deQrwu29A3+uXIjFRxzaqp/fVR769O4YV5ThrMtRACvDidepBkTw5xGNY7o0d51meYHsgqWXF/HLDIofCP9NhhyLu/a2J8eQZW4xN6RIRy08Iivg8JwEilXLtW9PdcaKpUw9cSQ1d9ANszte1Z73eO6dTOL494bb1I+tfRCwAWl5oeThf9l9MNPAXIX/9O7sxGoVhDvagT4GgCt32tCMQn8zhiQPIuWflYgeBRjKQDS/3tnGjbo149nkiT5y2XygmAI9V/MU6qhIfT5ZLmcwDl4oMDbBxiL/LGHtBSK49mgjwiikV8eY2gwykw33eWXqoRr5XzdP+f+FvRKGwD/Xnuix/ObZ9nOgG9faiNSF4ho40te57J4dFrZQxl8DJM6n2t4Wn5N7+pDUKFFohxagSZCZ+taq8WU4mdWtl5bdu/ECTlWosv3Ua3l0lzZ+ksSC4aiU4m96Vh3aY4vk0Zc2T3YEELgCVPJIcbWGwbpwsPey02dqyVnKdeF+uQJGlF/6De3m/FrmOGsrh34ZI6wRB/2cCQ5sIj4thVG7felY4i+WHricfR0+bqT+22SoKBDwEnqQoe0vGo1v0wW5eU78sJqWblw4i9GRfZlFHemNIh3689Itzl6OIZPFNND1SdwVoafTe8rOQFS/BfovsrZKVh9pxrBtRCHWJnJk43br7c85V2XDzM7/ZBQO4gvL/p2+NC8iSl851p+YNQVVdVycn+g+rNfvEb3oyHIYtImbwU3CxDmDQp6RnFihKinDSaDhpWgKoUPzpvh5ffSbzv++gRG+/+M3iOQQ3c3AEuKXrYp62YRulQiEwCZRAEtXOeyUWQ5zsIbjvkvDPizRIG3Jv7RRZVm3IFs03s1j/y3kPuvebIGRU1c0UTE5z6lPIY2iJWr6H3dXvqAQ6zhqmONb4KhAMNs+24kqoa1cP2Jp
 9IQzs/ts
 vMVv+qdXzQZQp8C7hiM1kA1ENY0U4rFSLltifqUwwc/TEC9eq6DU3UGKCmjbynRdEhxJJcw7O4EuwhkEsw170ymElzj0hOyBZjlXBd9pHjxfCYMUXran+a7ew4GzM7tHrKa+nIf/l1ZY86zL708HOAgCLx8bf0ja7u3SVaIbIMIF5G84VFeirjMxcIG2YmkBBAe0HghfVongeRQccgh/HqeL70q/8DVFdRq+QQFMeCGfV9melQEQGaaYT/7L09BLOG6Xj1yoi3C/0uiPgA5KXtMhYaqSOeG5wbOW0tVDSQ93rNHBHX8ZooAxgsy6AJqDvuHYN2GEWWGbw7h2IsxN0v01D0KSYsJEXlfH7EYm8iUmvg6NWERZnvAhoMU3sIp78tQEFOotVc7bbn9Qjjiijj94bIHjieDH6Jb0cRCZsAV4GXlhsufDwB6pvxl8ICyYZzhlY8Rv91J/J02/q/uL/s9wKhaQxmixTGNP76q/5tIMiCMC5kKbc9xmuViJVduybW8yHadp3YuIPu93FxVXGi5IKRJPluZOq2tBp8Vkl1yxtlK/E564GA4VHpXML+s30rEzhXF9uAeDqSTHkUbYCvy6Eygdm80NdjdmHcUr9n/s5BsukZr7whtrVdWpIpuURp6ea/UgeeZm+B9IloJNSBCCcYnRuIcmzTZP/BhNUgfKiq8dYM6YYWzfgF/f+Xpifu2A1Ivoe9X4o02Te6Aj+GYMebWN0a1CSDn/99T6s7H+w7QIA1buD7gNhSsEMHt7j7MTmYSEXi8c+1h3OENr6k2aSLyoBXXlxiC81nRmg/2KpdBlLaEuCsPVzJjTKWO2BHXPB3DZb7gNutt8JNJEtvvS+ATDNMHnDnqsHgNKLDFJ592qDm9aoij5Xz43SmrLji5V8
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
- [Medium] mm/migrate: link failure in folio_can_batch_copy() when
  !CONFIG_BUFFER_HEAD
--

commit e70a8d154bb9f1be5ae698f19221f707a0703f6b
Author: Daniel Byrne <daniel1.byrne@intel.com>

mm/migrate: keep folios with private data off the batch copy

This commit excludes folios with attached private data or non-standard
migrate_folio callbacks from the batch-copy migration path.

> diff --git a/mm/migrate.c b/mm/migrate.c
> index 79970170a53a8..e584c37766189 100644
> --- a/mm/migrate.c
> +++ b/mm/migrate.c
> @@ -1722,10 +1722,34 @@ static int migrate_hugetlbs(struct list_head *fro=
m, new_folio_t get_new_folio,
> =20
>  static bool folio_can_batch_copy(struct folio *folio)
>  {
> +	struct address_space *mapping;
> +
>  	/* movable_ops pages have a separate migration path */
>  	if (unlikely(page_has_movable_ops(&folio->page)))
>  		return false;
> =20
> +	/*
> +	 * Buffer heads are written through without a folio reference, and
> +	 * __buffer_migrate_folio() keeps such writers out only in the move
> +	 * phase, after a batched copy would already have run. Other users
> +	 * of folio->private have migrate_folio() callbacks with checks of
> +	 * their own that a copy made ahead of them would bypass as well.
> +	 */
> +	if (folio_has_attached_private(folio))
> +		return false;
> +
> +	mapping =3D folio_mapping(folio);
> +	if (mapping) {
> +		const struct address_space_operations *a_ops =3D mapping->a_ops;
> +
> +		if (a_ops->migrate_folio &&
> +		    a_ops->migrate_folio !=3D migrate_folio &&
> +		    a_ops->migrate_folio !=3D filemap_migrate_folio &&
> +		    a_ops->migrate_folio !=3D buffer_migrate_folio &&
> +		    a_ops->migrate_folio !=3D buffer_migrate_folio_norefs)
> +			return false;
> +	}

[Severity: Medium]
Does this fail to link when CONFIG_BUFFER_HEAD is disabled and
CONFIG_MIGRATION_COPY_OFFLOAD is enabled?

include/linux/buffer_head.h declares buffer_migrate_folio() and
buffer_migrate_folio_norefs() under #ifdef CONFIG_MIGRATION, while
mm/migrate.c defines them only under #ifdef CONFIG_BUFFER_HEAD.  Comparing
against them unconditionally leaves unresolved symbol references in
mm/migrate.o when CONFIG_BUFFER_HEAD=3Dn.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201141259.2124=
188-1-daniel1.byrne@intel.com?part=3D6

