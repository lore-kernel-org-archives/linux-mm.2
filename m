Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5E307606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 19:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qkc3eDNM
Received: by kanga.kvack.org (Postfix)
	id 3ECF56B05B2; Thu, 31 Dec 2026 14:49:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 39BD56B05B3; Thu, 31 Dec 2026 14:49:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 28AD26B05B4; Thu, 31 Dec 2026 14:49:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0008B6B05B2
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 14:49:07 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 4A4D880D34
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 19:49:07 +0000 (UTC)
X-FDA: 85605316734.08.3118374
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 9663E140010
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 19:49:05 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Qkc3eDNM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798746545;
	b=ZXhvm5SQFEHgIbqMue+/Q8C8ewro4S99B+oJbSeoElFi0AfFKLDg+OJrgSX6TaGCjOQTfE
	g0dSjvH0P33tO1IqS/HrGcc7u7rE4HqKMIqJEU7UCdvn1gZUEvalpqsWpe8QwZ/CrrdEmw
	h4BuJ5a2ELOYCRx0nujh6iykPb2biJ0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798746545;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SU4yBuhaDGs3Dx2sWHsBhdqJ4LzOmNY/4x2pC2SmQDw=;
	b=a3tL1tvtiXrZUDEiszum2VcUDqd1LO6MfAjxoj6FOzsGkSDuzjZ6t2ZhnSxmURCETtrV7o
	Jh24qGnKNMRd1yZkuvGZuSgp/QpRoHqVqF7PFi9BxHWnDIpDNmda0VRGYaAK2nf2Z9Yi2M
	ItPz04U+C8gyR6YTHICCxf41OZoRWBg=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Qkc3eDNM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C142C43702;
	Thu, 31 Dec 2026 19:49:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A13C1F000C4;
	Thu, 31 Dec 2026 19:49:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798746544;
	bh=SU4yBuhaDGs3Dx2sWHsBhdqJ4LzOmNY/4x2pC2SmQDw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qkc3eDNMnysU8uSzVJZKbHHxatS/fJXg/3yr78QoBegyNMB74A/5gUOwePfy/P5eM
	 NjrEHewUXvJ5ekGLIX+CRYof4w7ZgvSjBltZptFPjmrX8oFbt3Hqp4ev2wDOkm1s0V
	 G3dAmZgBVWyatYY1wqkEj0wiOrGTBvPx8NwIuwta163zCjq1TTxJ8F3JtgIbtYbANM
	 9APv1xQKWgLOZReW5Dn/y8Pn+XWxHIDkjdB/O86Wg+/2wkO1aFt/M7X1zhOukv0Xlu
	 O02VKV96a0/9G9mHud3NHfXbrH0EM0a8WkqSmu5P/hZi2bDJ/cBUM4Y18Oy4htGbPv
	 1+A1sFsvFZs0A==
Message-ID: <sashiko-outbox-294189@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/39] mm/page_alloc: don't export
 __alloc_frozen_pages_noprof() to modules
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWlrZSBSYXBvcG9ydCAoTWljcm9zb2Z0KQ==?= <rppt@kernel.org>, "Alexander
 Potapenko" <glider@google.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Gregory Price" <gourry@gourry.net>, "Harry
 Yoo" <harry@kernel.org>, "Hugh Dickins" <hughd@google.com>, "Jan Kara" <jack@suse.cz>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Lorenzo Stoakes" <ljs@kernel.org>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Oscar Salvador" <osalvador@suse.de>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Vlastimil
 Babka" <vbabka@kernel.org>
Cc: "Alistair Popple" <apopple@nvidia.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Brendan
 Jackman" <brendan.jackman@linux.dev>, "Dmitry Vyukov" <dvyukov@google.com>, "Hao
 Li" <hao.li@linux.dev>, "John Hubbard" <jhubbard@nvidia.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Liam
 R. Howlett" <liam@infradead.org>, "Marco Elver" <elver@google.com>, "Matthew
 Brost" <matthew.brost@intel.com>, "Muchun Song" <muchun.song@linux.dev>, "Pedro
 Falcato" <pfalcato@suse.de>, "Rakie Kim" <rakie.kim@sk.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Zi
 Yan" <ziy@nvidia.com>, "Christoph Hellwig" <hch@lst.de>, kasan-dev@googlegroups.com, linux-cxl@vger.kernel.org, linux-mm@kvack.org, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261230-mm-drop-unused-exports-v1-1-2b0dde337b57@kernel.org>
References: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
 <20261230-mm-drop-unused-exports-v1-1-2b0dde337b57@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 19:49:02 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 9663E140010
X-Stat-Signature: fm9wehytjeu4nknfpxm9hxs6jpriw673
X-Spam-Status: No, score=-6.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798746545-294965
X-HE-Meta: U2FsdGVkX1/FyZHKmaqXdVl5NfV50GIPS+NGQfiXGrKjUhNtKLzoLxuO0NXXnKMg3ySa8EdclyTiDI4o2WmZBSjdC+aIUFgkpH1UIheUdHWrdATrGg8FKWcRZmmrUtimy5wWYEv+hJeMfbrSn2HzWWW4AcEvxYO5bahhZ0r4FZuJFiHM9XV9CQNnR6osjPieHAot6KP/hs+vnXS1z1LPVLn1pcaI1mS/VEZzhhHceqo9DvArc70+lnyPEFj/NJH+sE2cavACowaEzUw3yUnvGWnEzOuasfPqM2WYzl2W3VCug4XFsQ/kMUlT4RpXIoamMiukDPJ6MkddJJp5+gilmNhizWRUvZQDZ8671SdzHQr9DhY5T8vMaE9pvwUC5VRGxTSLNTBduIVQFMoqIjsBodr4NDdUlIChzWGEd90XzGyX5ZsOdbiUjLohIDAjeGC4v3dmhIKFvlRtANG02S/nQBVHZOdWPK7tCyiqwVg8e9y90ZXOlSAPh9UhB+G++K8IYYuQoe1sUtq9DTkF/oJRZW8EHvbI09x2nizIgfjrtvWsSddujdR5BvqgIim+lkHCAhw864sojlEGldbkOAbEAyy9RTETmqJ+LOICL2d99vYZdzF6E+wiPr20OY9293JfJkN6/cueLK4wsdA96juS8fSJKhG24sJUccRt75VfYnL9IUOGntpnv36zbCKTMUosrkKe8b1gybTWWPRyjlstBnD0LKzlqZt5ngeM/udccC4vfJnf1aqRuV/Oc5Z+QPk8DeaSh/qkID7rviHlC66/I3gt9ZjY2M8Xtx+ALeu+7QQ4mk5FoBMuvOfJD5wz7ahjquy0d07yhGwLJEoqR1wGh5soa5pEBFfMP0UDqgpJDsg7BlSyJjsgMmPzwk2oiKa+fmeUhQPu4z58453tcRva+z4MhF8uzoZX81Q4UMkSwTZVOzxUTcJOWaXhx3CxSZGhi9NmvbBlTDN20MQ2Dyd
 UsHrMP83
 bbMzDT6AGgcDSEL3N0Xg6QPv44QFI0wWHEHFF1KrgXj6FXTvswO4yzYNWV0MI9JnRxdC6fNwy0a0rhbi06u/eA6CXwqn2m97/N2ey4UMkVMcm3/Yzbfdj6C4MQXs8K0nCx2+kQwat96OOEvgrCjLxV+E2rfUtvddo5l4bfZL9y62i+4yZbvx6Tdd1FNMOTGYhmS9KKDReMM889bwka/pEGcBAsoLujSXAXs13ZAMDSwnSZZTh6XDTxCPdjiA/Xz5gnNA8g5EaTasaqdXxAF3E9mwAvgvhSE5DE5BsrRDIpjAnPslH8u2tUstB6dbd3IG97Fh2pxaZnVYjnqZ98PW5jR1tE7f1VlJFwmExw4B+N6epmtnZGn31oHc+4WAAR/09OZ8kYnU96fJ30yUTsTuQ1SZsfaoyJtpFG41eXdVtFDmdqInp83S8OxXvyDTnvwq/YJcJVGFr/VykJ1M5zriCJzrb/ke0LcJrRDab98tBS/GzSsSoYtTTm4r2jPt6yAuRV6eOOAEkgVQYXvu2VIGgxfGzqO4wAA9oBSj+7wOMI9qo4tPnEb48IL6pKC6Ta+djx4EO+mKFHKBjXs5KHpr4Qf5oQ+zSFGqbup1YFLJhEZUgFNJTZk6b/YQLgvjfhX3pt+SNwCaBeRCJK50oVOyKjIP4q+uYPb30yFU5odwYvTsC70YbHLU6Uo9aOROi/Z6rLenkfQSvX2dy+UXhUWHwqZAhEThAAg89x70uzg9idlPcFdqJSR9vUgE5dk3ZH4rDThGAB1vBcBs0pd4Cui/oKYOhp8BGPbJAbFuZI0KAgD6t5nSSj7r5aP89BRak3XHST/P4niPA7v7k3bPwi09MDRwW34qkqIAoP+OBXyYtbJruAvBdIBNbWhXobxi0FYN2g3m+N5uN/C8TYXK0KsSxf8kcD+RiJeVJ/HgrToldMUOfP4JuJe6PE2TpBA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/page_alloc: commit log wrongly states __alloc_pages_noprof()
  is exported
--

commit 3d829eae5de5d28d42d9a0c93be00003913ce655
Author: Mike Rapoport (Microsoft) <rppt@kernel.org>

mm/page_alloc: don't export __alloc_frozen_pages_noprof() to modules

This commit removes EXPORT_SYMBOL(__alloc_frozen_pages_noprof) from
mm/page_alloc.c.

> Modules use the exported __alloc_pages_noprof() wrapper.

[Severity: Low]
Is this accurate?  __alloc_pages_noprof() is not exported either and is
only declared in the internal mm/page_alloc.h header.  Modules instead
use public exported wrappers such as alloc_pages_node_noprof(),
alloc_pages_noprof(), and __folio_alloc_noprof().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-mm-drop-un=
used-exports-v1-0-2b0dde337b57@kernel.org?part=3D1

