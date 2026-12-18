Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D724E606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 20:09:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=ShRhd0BB
Received: by kanga.kvack.org (Postfix)
	id 7D8906B06B1; Fri, 18 Dec 2026 15:09:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7B0866B06C4; Fri, 18 Dec 2026 15:09:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6796A6B06C8; Fri, 18 Dec 2026 15:09:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3E8E56B06B1
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:09:13 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id ADEDFA8737
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:09:12 +0000 (UTC)
X-FDA: 85558192944.04.5FF767A
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	by imf17.hostedemail.com (Postfix) with ESMTP id D6E714001A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:09:10 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=debian.org header.s=smtpauto.stravinsky header.b=ShRhd0BB;
	spf=pass (imf17.hostedemail.com: domain of leitao@debian.org designates 82.195.75.108 as permitted sender) smtp.mailfrom=leitao@debian.org;
	dmarc=pass (policy=none) header.from=debian.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797624551;
	b=15NbJkJh3TUlrkW3WJwNfR4U7Huspatta1zIIPcEB+Sdp8F+NdLfe7UWUVL6i7V5s4D5Ak
	kIYB7ff7CGjinWF93TvgOfFNQdbwbsRn/ZUZmlUrm+/VzQuYIiRN3mnjlvCjOXofAPg7nl
	M1Jbt6gFgU+hvIyM+UlEEqEqLOFUFpw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797624551;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fPH6OChP+5dkmlOrA5ABNuWHAWdNZaXMFnQRiCESJQo=;
	b=mKH+06QboSUsih8eJtPu0rDvQD2cyQA2pd3QtAqh1f1Frd1zY6+CWEyoGJ8mDD+XX92+9s
	R4S5lKxXYPzJdpLALiUz8fpbPsUIs0+FHlypLtFzh+xQiUFX+VhjqY9x+0oLyY0DnDJKHB
	iMyZi2Ltru0u1cBpUl4pXWrKE6bSCO4=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=debian.org header.s=smtpauto.stravinsky header.b=ShRhd0BB;
	spf=pass (imf17.hostedemail.com: domain of leitao@debian.org designates 82.195.75.108 as permitted sender) smtp.mailfrom=leitao@debian.org;
	dmarc=pass (policy=none) header.from=debian.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=fPH6OChP+5dkmlOrA5ABNuWHAWdNZaXMFnQRiCESJQo=; b=ShRhd0BBr71pzlqqX11POnkfz2
	MSN46dyCNlp1bOzHMX+ti4oB3sFWK0HwLcbXZ0Xs72GU5s/Sdyp2HEKT4QjA+TvHrPwqDI8NAT4lc
	3Fbbv8ru9Bij7tckB+bpcFZEiR46h2Ioks9u2MynkmDnT+2EBBqlwyNtdJcMnAYuXxt2AjTixQ/ZB
	CrQsZ6Q2IJjES7nhvkz/13D4r83Nl3K7307ZodGVZoDIbTPrNyIUiuGXOSpjTSfAXMAonhb1j4fqo
	hTJwMCYWyM30pbscGzpSWpBo4yHVONBpRU6iK5HW4MyICWmnnniorelIa6pzaMamcowd3kG00BOWv
	TqE3EEtQ==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <leitao@debian.org>)
	id 1xeeFm-000kfl-3A;
	Fri, 18 Dec 2026 20:08:35 +0000
Date: Fri, 18 Dec 2026 12:08:25 -0800
From: Breno Leitao <leitao@debian.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Alistair Popple <apopple@nvidia.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Andrey Ryabinin <ryabinin.a.a@gmail.com>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, Balbir Singh <balbirs@nvidia.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Chris Mason <mason@kernel.org>, Christoph Hellwig <hch@lst.de>, 
	Christoph Lameter <cl@gentwo.org>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Davidlohr Bueso <dave@stgolabs.net>, Dennis Zhou <dennis@kernel.org>, 
	Gregory Price <gourry@gourry.net>, Harry Yoo <harry@kernel.org>, Hugh Dickins <hughd@google.com>, 
	Hui Zhu <zhuhui@kylinos.cn>, Ingo Molnar <mingo@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Josef Bacik <josef@toxicpanda.com>, 
	Kairui Song <kasong@tencent.com>, Luiz Capitulino <luiz.capitulino@linux.dev>, 
	Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>, 
	Muhammad Usama Anjum <usama.anjum@arm.com>, Oscar Salvador <osalvador@suse.de>, 
	Pedro Falcato <pfalcato@suse.de>, Peter Zijlstra <peterz@infradead.org>, 
	Rik van Riel <riel@surriel.com>, Ritesh Harjani <ritesh.list@gmail.com>, 
	Usama Arif <usama.arif@linux.dev>, Wei Yang <richard.weiyang@gmail.com>, Zi Yan <ziy@nvidia.com>, 
	Pasha Tatashin <tatashin@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Dave Hansen <daveh@kernel.org>
Subject: Re: [PATCH] mailmap: map old mail addresses of active MM contributors
Message-ID: <ayWSp-uxTvcJZwR1@gmail.com>
References: <20261212-b4-mailmap_mm-v1-1-b055c6e0c1c3@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212-b4-mailmap_mm-v1-1-b055c6e0c1c3@kernel.org>
X-Debian-User: leitao
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: D6E714001A
X-Rspam-User:
X-Stat-Signature: y8g4pz9mp34k8aop7bsoox411186t5ma
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797624550-483564
X-HE-Meta: U2FsdGVkX1/DrF3v+JO7YYpavGjA9yfteySigylMzvZcYVUBh0ux/vAqWBZkiK9hjTv+7xRYfANhW0YIirSipKeW5Ft+7VwHhCyZkO/0DYEVUUQ/IDzCxI2UNFcJDoiFxbYM4Ilv+xj4qtuYoatEpMqdYRhvKTEi5mRQpWxwtb5V9rgiCqg86i5qm3imBnFuRsvx37ANiH0sNi8YtomVt2Xrr8TF9TdqBh5A9w2yqgVpvE/LPduWypf3rxTOf2NWP3Qt7dfP9NSQqbgxlAMXh6QmWZ+g9ILuzfIo/q2lTqcZ0OUYtclYK7NjHJPXkLGfKdUlZCLXCbRi7SAKObNGVxkNC9ublJmsnb+n9VSUj+e/zOUUhTGzScVDubIHnPI+jyNpunjWjbvXBfgHaExCe+IUCthBlMhASuXWG7SKGXSyC7ejonjkiFD3z/2fRvXLE6S7bUohSJ5ai+Kwu0eQFDiZrxlCXBcA2gTXt9zgaI62L2QQwuyunrbsvuZcBopoiMt9JgIcIsrVuesXL297cOsCYq6w4kkqIx8ATZp5u4B4bdaxSHYGLXPeAbNIDmFrkLc7nQC+nfSwb4zXp0wAjUv7UjTUZ2EugL8JRKf5VXNeqNHDXyUF6Ew/lmeWlh4NG974FXVf5HFkTpOxhpunW++AdhQGQsI3XVYxxIkXiwKIkmtrv3RQ9534uqn/z3zPll5FXShJ0SN16PDsMsBwdW3akGvP40Wl14VaHf8rQAMc3wkpQpcGDRujSAQTcu2bCk9mH7A0i16bvl3Vcd9jq1GRmQfBlnT+g/+DmCove//486vXsozxKvAVnB4abJOz2aLacAbu1y6Gm71vK02KJliKQafT1LF0vbU0ZrX55cXu5oEQjSF2EMmexkXh8hB7E7TCwc8geaFmP5BfhcrWRjVjEWdCDq2G/3OqQHvqd20H4qlzDkAN4HPY7UJooSg8t1NoerrxzXA38wQ48/f
 wHbtlvtA
 7FfnYN5ykSbr7KUFP9USHx24jf0rI0izeDKfbifUOhOR+OSTkbK/3MjXXBYwY4fstSigIx4E97+IM/jVTLxAxZRXzf1AxIl41ZBwrOHhQ/OFOdCYOFYtbJBp+QkoJhoQnSiKNhhsWP6n9Swsoof8ojj3ugsGAKIHnlFY28XC3+1IS7Nfll0awps52mXEZOBZ6qart6iHGOuHR5bV+n4gqa3px6zqkNYRYIpE4KINUvuPj1NjJAOa3Cgtn2qBRCZxL7F6/dcJA3AThjdTrQkSvShUu70x/54FNQzjOG/Kzv8C1r8h2hZOWre0OHx0yZIgyJef6VFUwZtDrpERsJnc304QsvMy18/FA0C44R2MMoNwCQfuzkZEKR6rx5UFEs+h/jjhTTa5UJkgH2UJrdAuVkLaql5QLwW7qudyJ3VrVa/yvFZ98X0ZI4CKeUeziq8Z1YQrwNSfla6OCuqa+AMgwjl5nTfTYc8RK2Hj9Aur+O6OHJ4GPcUsJxbHFGVODzOaen7Tyg5NmAkU8pDQEzJMLjnE8MTfmPbVmU/bsTvyeCue5l1hZdhJszD2/ZVcyYVbYnUxRNn28giOQL2bCwkdT6+YpZFj3BxuqNLD2vWvdUPA7fuo+QyFiVXdbjYkCfltebX/R
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 06:47:43PM +0100, David Hildenbrand (Arm) wrote:
> We are missing a bunch of old mail addresses from active MM
> contributors. So people get "surprises" when just using "b4 prep
> --auto-to-cc"/get_maintainer.pl to get the initial set of people to CC.
> 
> This seems to be especially relevant when fixing decade old bugs ;)
> 
> So let's try to improve things and add some more translations.
> 
> While at it, fix up one of Harry's entries, which still maps to the old
> Oracle address.
> 
> Acked-by: Dave Hansen <daveh@kernel.org>
> Acked-by: Balbir Singh <balbirs@nvidia.com>
> Acked-by: Alistair Popple <apopple@nvidia.com>
> Acked-by: Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev>
> Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>
> Acked-by: Usama Arif <usama.arif@linux.dev>
> Acked-by: Harry Yoo (Meta) <harry@kernel.org>
> Reviewed-by: Hui Zhu <zhuhui@kylinos.cn>
> Reviewed-by: Pedro Falcato <pfalcato@suse.de>
> Reviewed-by: Ritesh Harjani <ritesh.list@gmail.com>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Breno Leitao <leitao@debian.org>

