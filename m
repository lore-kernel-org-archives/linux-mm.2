Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C1EDA606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 20:14:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DYAwAOCj
Received: by kanga.kvack.org (Postfix)
	id A44926B05B8; Fri, 11 Dec 2026 15:14:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9C76E6B05B9; Fri, 11 Dec 2026 15:14:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 88F496B05BA; Fri, 11 Dec 2026 15:14:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id ED3276B05B8
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:14:37 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 6846C120B62
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:14:37 +0000 (UTC)
X-FDA: 85532804994.14.580C9CD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id B512118000F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:14:35 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DYAwAOCj;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797020075;
	b=N9SUFPCutQnxuLK064WLZRullbBytBSgGmWho3y6bhJ1Aoieq/8uVJNNPWYp7hQfHqj0w5
	O1n46qRigis3vW7an4FeZpi7Rdqzxyih+LdF2bejMQ7btclMzDu5JY1GGHFQBAMvFv9u+R
	G+FrlRboHpzwa8/eHZaYdnU6/RY7EQ4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797020075;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kiU/8ycvM1OhF5A5DmJ721JZ2kcxHJcQ1I0eKPcEBlU=;
	b=zyH0AjRl8G2NZbOB4AwXjPHH6Ya+7t1G3Zy+juD82IQE95HmO+iiMXzd6r9cN4mOXKEEA4
	OYj8KTu5lDLfeFUdqP93Vc7N0m6i4P37euac22knlL2FyzQrOe1agC4Id92xeziPLyBXSB
	f8qW/mVo1sjtkRrcaa3HN+MQmWCUhZ0=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DYAwAOCj;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0A04360103;
	Fri, 11 Dec 2026 20:14:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E7B21F01562;
	Fri, 11 Dec 2026 20:14:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797020074;
	bh=kiU/8ycvM1OhF5A5DmJ721JZ2kcxHJcQ1I0eKPcEBlU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DYAwAOCj3ZQ8Fs/QGCXYSn01kLBsywj2WeAW4paVvKjhtlud7kwBumdoaTqPgGROe
	 p7ahRG9Jgj4Z6aHiCwt59dR51AUzHYKdGzHZE5hrStnHWZfy0iTmiS+A55VY9jy9VX
	 +mo37cPBXI4tmZ7KNAid8euxMZC5jHE/35d95xonP55WSVZRm1WK1Vqb6iWdMO85pI
	 Wo38zxh4D/0O0mGfNT0skfVaKw3EtcKKV87Shx+HfiZ4aR43mggYNMTMADwyXHXoF4
	 un3j4RN3lvTZITEXWlVnJqmOksMGx/chVAD2ubYcsXStdPRvZ6Ohec4mOijW1EkawE
	 M1tOsV4Jxr7qw==
Message-ID: <sashiko-outbox-264507@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 65/65] Documentation/mm: describe private memory
 nodes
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
In-Reply-To: <20261211-private-numa-nodes-v7-65-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-65-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 20:14:30 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: B512118000F
X-Rspamd-Server: rspam03
X-Stat-Signature: 47hh8a3a8h19zmk4dix17tqnduw4atpw
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797020075-917207
X-HE-Meta: U2FsdGVkX1+NsHDSm1TlVKyOHzEkjcUtxP/U2pQstYjote1kEcf/WbTktONm+IzVXaJN/NsRALkHg7FsKXs+YHrbcgqA7oK8Q74HbQGMNGCz+ufoKUYG6sdCuaeIv0YJChySBj9AQe36TeuUZLWGtddqRrdRgcgmXXkY8aelEq3KQEgVxJXvASmzcwt3z9UhFuKUNXRVULrorkPeL+17O3mQBDyGTOCN1Q+ztHNDD7SiR35XvhgsPlL9YZZAfyB7SfG7dHxV99Tz/ReSr39+JJEdSlwHDHJYDioAfqW65QNJ4kx9sS5dU3Q5iVZo+S9ywXYEM86lWdGA7Y2ZUPgV3DufPYQG8K7+t8Oaduotys6ViVwGVA5J+KymG093hecgy9zmQ6O3jCzYkfxrE/WBoHK0YEAkZ6EIXBVjXYnqh2ny/6r+lU1yfzJjVUOrFObkT0hAeG31NaX8ZLb0U/1mVVWEXJQU5kebL3PM00NDUV22JGT0cbwc1DptJXpc8hua0ZY67ThFRiugMozPhH7IUxUmZr9hPGqouBSbWhvmHXDim5ElJObBJlotB0IXnRjYVrXLhfSScTZlquRkU5ZGRRLTyD75+9crBWdDEHfKNg1l2ueD1e5NxLVugUveXIfUtYvTgabgYV+GPf1xu/uDqAlarex5ZDqEknoGfxfbcacx1bt1IWMb3ws8ajdNm2CKXB6BzOpMTbZ2x0iqSQzT4FjYY3Vh9y8g2M57kY+HzIX2Jmj72NqRSbpdVPLcAoqKR4jKSuN6YLCFFrY64CQAlKa3qB6f1CbL2+dclSbBAewMQ1njfNHMgtNBAVX5FfCcVL2MSuNHnmSW66mW52CuVd/q9KoTWT9QhGwzq2GPu3jEE5Xi6bqsPvuO7ZKx/uh3srqDsBKyAAI8sPu42eYQg1UzvXsEYRVJ0dWafe3HYz2ulqssWe9nwYx8dHuxfYMGkIWEN6NNKaObsog6kbo
 SM9K48cv
 amqx4q/B3AKEltGwe/6H8r0E64jZWjG18JbY1EmzcnzSCPKrXI4UdvOz9Q5KLgM2EYKgs24j0yxkpDBisf+pdPG56DkQmV2kvhmFZV4L5UCKgW6F1+MADJg+feyQhnlYM/G6wqMVhlOlLxieppDszmEWb6j/6ky2pJyKyyiZ2vXCUKK2j4c+RSfczVm+J1qT1dYdIj7I12kgdkEY0kRheCZsfHkKlj8HFSUEkhaRXlCgweMemLLpd6iuamOKm10bKyZLEyAaSYKzauhwNwQQfWStc9Z6a9V6JP5wcIazWlfxXOT2XfeaoDU3TNIPbE+BUP/j3AvthdFMIH6+JNRO5Tc13qKaJT0m1GRG3yXLihSQYy+rhSnF05nXu9eqDxn7T4HsQjtuxpVFxs9jB3QyQbG5t+D6U3CoQHlT3uaoJqrRbOgkr3HV3s09NbVgbmgC0ZZBveM1ancDB2jzx5ecjwtCxP/wbFUEkhmD7Ne1hvaRncAAObX363itHY2/WGCqiXYHc5G94NVNmJS+NtD7wecf0hSnsURg7iN8hbc/MZtyedZ4AVBpl9a9XRWRvKcVuwwvE6MSdOoqcYI66T/kZRFba4iL2qf7eKu3UM7K+0pHyNYGP2uTRRDV5PWDX8ZRU7qCMGtVFMDVB0vwQ5uzxdxL5XKNCU2QUHYiv0XWxraveNaI5MgC420IOK1zpAuzFw7zkM3OaYGbdMoeW5pbXeOPvDp7H6qoErA9RAgmEPAjnAd8XxvYxBp2763A0x8ncisY+rocsrcLHa6gNToRH50YcuO4eeBr9fEiPY3AC0wqe46FcsBt9p+m+0VmeRilxW4nxziiiMpUTHt1kxkdr/wpyp1SErbGV+hBeq05MaUZ2SLYlN8sSSOhXH5vfDpPPTkRO
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] Documentation/mm: /proc/vmstat misclassified as per-node
  statistic
--

commit 3ac8510bd66bf210eb22b0d5fa06f846dd1927c6
Author: Gregory Price (Meta) <gourry@gourry.net>

Documentation/mm: describe private memory nodes

This commit adds Documentation/mm/numa_private_nodes.rst describing how
to create, use, and manage private memory nodes, and updates the cgroup
v1 and v2 cpuset guides to document private node behavior.

> diff --git a/Documentation/mm/numa_private_nodes.rst b/Documentation/mm/n=
uma_private_nodes.rst
> new file mode 100644
> index 0000000000000..20718fcbfd417
> --- /dev/null
> +++ b/Documentation/mm/numa_private_nodes.rst

[ ... ]

> +Other ``/proc/meminfo`` fields, such as ``AnonPages`` and the LRU sizes,=
 count
> +pages on every node, private memory included. So do per-node statistics,
> +including ``nodeN/meminfo``, ``/proc/vmstat`` and ``memory.numa_stat``.

[Severity: Low]
Should /proc/vmstat be listed as nodeN/vmstat here?  /proc/vmstat
reports system-wide global counters (vmstat_start() in mm/vmstat.c),
while the per-node sysfs counterpart is nodeN/vmstat
(node_read_vmstat() in drivers/base/node.c).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D65

