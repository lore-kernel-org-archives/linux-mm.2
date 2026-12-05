Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5C37A606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 17:33:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ixQ6QspR
Received: by kanga.kvack.org (Postfix)
	id 1B98D6B05B8; Sat,  5 Dec 2026 12:33:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 16A0B6B05BB; Sat,  5 Dec 2026 12:33:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0A6ED6B05BC; Sat,  5 Dec 2026 12:33:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id DFC056B05B8
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:33:10 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 635D712037F
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:33:10 +0000 (UTC)
X-FDA: 85510625340.18.A33D694
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id C0648140007
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:33:08 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ixQ6QspR;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796491988;
	b=LdkzjQ/wWc84q/Nd3ZJzIWZ2KpwzgSk6dM4QR6Cc2kbrUmd80Mk1OEPvoXcoiIwwau2ErW
	MtM5z6gpc5eAR3aDTu/T6kVwDtOijvpcvuO1LecUqYkg44rW5sE+oGn4Lftjnal0mcuwy0
	jN47+prD8FznUIcMsCiV/j8dz45AZSM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796491988;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lgQ4W9rL8ujHoKLEaV/VN+B7JrW3NghcKy+U8yCNdPQ=;
	b=AAmpRe5xcTUGDSXNVpW5JmJgI2bTcX+4i2oxjhIWCw/GHaD9eDRjE3RdxszN59qTIZjvS1
	AYMErDnqrbrOKOA/ZrzNGNLroCi1rOfDVtIjFibvPwsXLCVYf5wzirW+DVBlqokP9SNJxl
	OdGPulrcIfp16BBT31M3C3QwayGpOpg=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ixQ6QspR;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E7B6B4120F;
	Sat,  5 Dec 2026 17:33:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42C991F0092B;
	Sat,  5 Dec 2026 17:33:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796491987;
	bh=lgQ4W9rL8ujHoKLEaV/VN+B7JrW3NghcKy+U8yCNdPQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ixQ6QspRY/SznSoY+RoJC+++skC+aUh9o1NPhp0Fdt8yaNFRtp8Gpn09c9PdAftg6
	 jRvM1gEbeCxriNFGG33DK/GaMZlz3Svc/+XO2Y7A7ipTprSWYcQbva1rB9sERNxxu/
	 huML2COM+Xba+YNjDWDzOiOM0mkCE50IBuc6dJ6Zmjh9YM/1BDdRLtClyG+VcUipik
	 EmYvjs15d6Qiaz4pA+eND8XbrBnhpnC6OapIPBhpoFCxw8x/KigCFG0mOomuH9O5BB
	 hC1XOd643CxqIsOZZWkSliznmBSXWGfgf7yEe/1//w8FG2vAs76yxS3S3M5sy7cxBH
	 I+j2cbvCSv9hg==
Message-ID: <sashiko-outbox-251769@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] selftests/mm: don't wait for a hugetlb reservation
 that is expected to fail
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kurt Lin" <lylin1023@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Shuah Khan" <shuah@kernel.org>, "Mina Almasry" <almasrymina@google.com>, "Sayali
 Patil" <sayalip@linux.ibm.com>, "Zi Yan" <ziy@nvidia.com>, "Song Hu" <husong@kylinos.cn>, linux-mm@kvack.org, "Li
 Wang" <li.wang@linux.dev>
In-Reply-To: <20261205-hugetlb-charge-multi-cgroup-v1-1-e88105afc12a@gmail.com>
References: <20261205-hugetlb-charge-multi-cgroup-v1-0-e88105afc12a@gmail.com>
 <20261205-hugetlb-charge-multi-cgroup-v1-1-e88105afc12a@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 17:33:06 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: C0648140007
X-Rspam-User:
X-Stat-Signature: osd4mq7f1cyqrw8hezgukqtk1wmoa3g6
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796491988-459142
X-HE-Meta: U2FsdGVkX1+lr4ZfZJFVv5wXBqlWekalvBukkM5mff+0vkP9PN2QaYr/yJ6OLCPLY7aX7dYRTescDP5z8XS4AiwdCe8K+wdCio0pPjrM7iw9wyprElG3AfFYu+WgZTbzxDxS4Hc6haqOyPqDIUY7ocYGmDMOfZ9lqM1/49jDkWDGBIapSvJG6R6YKbZXGI1XN1iFZTjPC8HTKk6cfxQTiLlh7b5QUovcr1XC26G8s60z7zeRmZYLxy+mf9Cnsv31SuxM+Lpi9TtXXnQv0oXB/8ctQK0N19r/t1y2XyUeyiZPFoy+JZOm5rdssQE3+dfxkzbOFFWsDjCuqR7cUbViWfLmMed4ovoLOhV/oJPoJxY2A3k5hfcREu9DEhC0kfMSK6kIF+jT5SQafJcrs9Y4is+o898ELkk9HWQQ/vfuPUegUUCcucbaMSwl19e6nx6w4NLXeIiz08wNt4Jor9nwHCjgdOt7vWabu4cdxJ1E9f820bCLV+Ywcs3KnrMIFkM91FUNs2NXPIwsntFvdUgKCGOI6i4fWqDdd19PSMCZPelLJLrrIU3WjaLqFYCwMehF5yh3vgoGeRH75qutxCTEnUavSgBlmoRSRHjzq7zMC1dXITiNAILkRgR483YkH7NAAGQ20slIOGTIP8I+EekJ9hd6wuUQ309meVqIEHrjQ0zcgOqD41XgHBfXmWtMLm4hMfljx3yf1TjLBbq7EQOd4kERp/Y3EjvFVE2GFq1+8R1yK3cWyrWOFzQOUX8uPs7zP5eLIqqddUs6BO+Cn6L8owr76dn7zm5IUOMPYtPqCdosNN/z+o4fpYMCgdUBnPevM+G5Nm7A51k0Efy561WJHKHqtZcHcdECnVNqIRND6URIYlU8hNeFxGRPGj5rcZpvXAXVhgdni8jS100Sa0y4a1fKC3IhdxfY9NF1igTqY40uIXfTd1kUwzDBFM3ZzDhXQlvWTs8dCHtKOwzRqMR
 Wp3NVqao
 0Li/d+MqYijGuxRtCXDPwOvz7rMPNWI3F7yv6y+xQMPXclhlFSIHhGlbBkhXScbjid+9DGcf3FLj8DvTdtrWT/ehzLIgo05f0DvCGUxc8IC80OERzcDTy4PytwnyJoaLieFnazo43XNt7uhB1qeTgtho1eAm/qHJ8p6SYxE+IKGR02btLA5V14lIKZ8xWTRiUg/hJPSovKlYnJZ4yCG92dfchkR8mlbLrjv+gVJIV4K9fjEteKG0+/rv2nJuVFpsbxJxNruKGs5Yhzl0ctosOSk8PorQxWFLx+jfBVKJhmt2mmu/e42+69+v3LZmOwVfdJh0xUvpi3a84hbMn4cCET18T8xWDfRd0vUN3oF6JSKHSOkj0FklGnv6bLvlCCfh5WNpETgzzOFCr+LS2pCQEAbs267HWuLmk1zY3urRIjw4TfYCsildRo73cS0QIccNIumCQLfE6nQPkRuAQfy4eL21E+q+O8AcOFDHE9m+f4WvhBqWxp2uqUF5JLvk7V9wwFzRHMRZVcAog1ajE2wusykLDBqYaBskSnM5hyuRF5QNsiVca0h6W5ATBpRUScNjbSPGtj6ud9wJN8VMRKJjxa8DaNT9XR0CnEi8jr0Tw1gpfLc+pQgDQV1qQJfQp3orwa26LE2paxkuM2ZF4yLK8Lg9vy/rvzHKX2QD9I9puO+en3E+Af+xwhKaTuw5ke+NlQmuArsCqTwo91YFIUkErpnJAwZeODVn53Ne2EVOvegHZF7jbRGMEQuINP4eMRSwUe2kLP2SSPKIEX6JtxqRbjRkN2+W0RHal7+UjoW+94IHkzOn0j89Ma5jTDZO916Hmb8gvbpbQjB8c+ndtw6z/6E5gxQ==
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
- [Low] selftests/mm: missing Fixes trailer for commit 29750f71a9b4
--

commit 8b7420b3b5ad93181fc08ff6684f7e1e5f109900
Author: Kurt Lin <lylin1023@gmail.com>

> selftests/mm: don't wait for a hugetlb reservation that is expected to fa=
il
>
> After a synchronous write, write_hugetlbfs_and_get_usage() waits for
> the reservation usage to reach the requested size, even when the
> reservation is expected to fail. That wait then times out after 60
> seconds.
>
> The "more than reservation" and "more than cgroup limit" cases, hidden
> by a stray 'continue' today, take this path. When they were restored,
> the hugetlb category of the linux-mm CI hit its 300 second timeout
> after three such waits.
>
> Only wait when the reservation is expected to succeed.
>
> Signed-off-by: Kurt Lin <lylin1023@gmail.com>

[Severity: Low]
This fixes a bug in write_hugetlbfs_and_get_usage() originally introduced
when the reservation tests were added.  Should this include:

  Fixes: 29750f71a9b4 ("hugetlb_cgroup: add hugetlb_cgroup reservation test=
s")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-hugetlb-ch=
arge-multi-cgroup-v1-0-e88105afc12a@gmail.com?part=3D1

