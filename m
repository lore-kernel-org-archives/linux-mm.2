Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3D590606A32D
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:04:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=fQ0qutuu
Received: by kanga.kvack.org (Postfix)
	id E59FB6B05B2; Fri,  4 Dec 2026 22:04:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E31A46B05B3; Fri,  4 Dec 2026 22:04:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D47BF6B05B4; Fri,  4 Dec 2026 22:04:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id A7BD86B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:04:27 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 335F9120324
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:04:27 +0000 (UTC)
X-FDA: 85508436174.06.C818A72
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	by imf22.hostedemail.com (Postfix) with ESMTP id 0A5CFC0008
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:04:23 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="fQ0qut u";
	spf=pass (imf22.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com;
	dmarc=pass (policy=quarantine) header.from=surriel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796439865;
	b=B1ctfSjUmBnP67FiFkrqUySY0Jada+MIdg8iCHQCxcAXhGcOPxYZUvX/p9yHz8hAW7qJ3L
	bUgFjNYF535OGYMlXU5H3KyIStho412zlxaFsMhtPnUSFRtfr9XqSA1qbfuTQ826m2KYwp
	SWMyDWSrxWeS6BuopF+ZkmzQHC+09Zs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796439865;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gXQCsvqcCBf+KmjbBohuG8DHrT+3A7MFkgt6O2Bz6rI=;
	b=Hs15LhUpDRH5wGLQ+R2vCuP+fvlqws3H4KB/D8RwnPb9ratb6RLXf3UnSGhTMcOGSzbkdn
	efsBP45VCcoCTgJxF1LZEDx8NRjEy20sd6SaoeJYN/qzq8bNi15yeWL3KqN1m54zuuZKQr
	YsVclU5+Uuix0L9rlbIcyEYUDLiQwDk=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="fQ0qut u";
	spf=pass (imf22.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com;
	dmarc=pass (policy=quarantine) header.from=surriel.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=gXQCsvqcCBf+KmjbBohuG8DHrT+3A7MFkgt6O2Bz6rI=; b=fQ0qut
	uuGZ5yXZVm6mJqI/FxkQ5SUt0CLp4O3FqHyN9xgbO0tAecYtKVYzVXVvGbbHMmlmor/Ut0NKSnqOu
	491+G/gGLGi/R0FN/nsDH/dxFzyxo+fXvJjwlAVarHSY4hZ0G3wH7yRLI6E10x9S3FcrBflwbPT8W
	dYqw1n0q18ZT2ue7/3c+200pQZhLbfFMYaSNpMB13/otZ5yBc41GfPN+xupARruBfGh/3uuMJ1bCl
	KiPlF/2eUPOfK77Zk6qNeO/5f2eg2j5SKCHelQqcz5tjwKaFpa1y8222BrybFSmwDhch7hL7cIbSz
	80TI0FVsrM7tfA7NGxG15bQqO9XA==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xZg2I-00000002f1T-1vlR;
	Sat, 05 Dec 2026 03:02:06 +0000
Message-ID: <57c599d4b5f718579a74a8f1bad0296064e1f45c.camel@surriel.com>
Subject: Re: [PATCH v2 23/31] mm/mempolicy: check access under
 exec_update_lock
From: Rik van Riel <riel@surriel.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>, Hugh Dickins	
 <hughd@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew
 Morton	 <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Peter
 Xu	 <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau	
 <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, Davidlohr
 Bueso	 <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan
 <ziy@nvidia.com>,  "Liam R. Howlett"	 <liam@infradead.org>, Nico Pache
 <nico.pache@linux.dev>, Ryan Roberts	 <ryan.roberts@arm.com>, Dev Jain
 <dev.jain@arm.com>, Barry Song	 <baohua@kernel.org>, Lance Yang
 <lance.yang@linux.dev>, Usama Arif	 <usama.arif@linux.dev>, Lorenzo Stoakes
 <ljs@kernel.org>, Vlastimil Babka	 <vbabka@kernel.org>, Harry Yoo
 <harry@kernel.org>, Jann Horn <jannh@google.com>,  Yang Shi
 <shy828301@gmail.com>, Zach O'Keefe <zokeefe@google.com>, Song Liu
 <song@kernel.org>,  David Stevens <stevensd@chromium.org>, Kefeng Wang
 <wangkefeng.wang@huawei.com>, Alex Williamson	 <alex@shazbot.org>, Suren
 Baghdasaryan <surenb@google.com>, Dave Jiang	 <dave.jiang@intel.com>,
 Matthew Wilcox <willy@infradead.org>, Miaohe Lin	 <linmiaohe@huawei.com>,
 David Rientjes <rientjes@google.com>, Shakeel Butt	
 <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman
 <mgorman@suse.de>,  Jason Gunthorpe	 <jgg@ziepe.ca>, John Hubbard
 <jhubbard@nvidia.com>, Gerd Hoffmann	 <kraxel@redhat.com>, Vivek Kasireddy
 <vivek.kasireddy@intel.com>, Dave Airlie	 <airlied@redhat.com>, Matthew
 Brost <matthew.brost@intel.com>, Joshua Hahn	 <joshua.hahnjy@gmail.com>,
 Byungchul Park <byungchul@sk.com>, Gregory Price	 <gourry@gourry.net>, Ying
 Huang <ying.huang@linux.alibaba.com>, Alistair Popple	
 <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, James Bottomley	
 <James.Bottomley@HansenPartnership.com>, Felix Kuehling
 <Felix.Kuehling@amd.com>,  Alex Sierra <alex.sierra@amd.com>, Balbir Singh
 <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,  Qi Zheng
 <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, Yuanchu
 Xie	 <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He	
 <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, Muchun Song	
 <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim	
 <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, Christoph Lameter
 <cl@gentwo.org>,  Roman Gushchin <roman.gushchin@linux.dev>, Sebastian
 Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams	
 <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, Alexei
 Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, Chengming Zhou
 <chengming.zhou@linux.dev>,  Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, Chris Mason
	 <mason@kernel.org>, Oleg Nesterov <oleg@redhat.com>
Date: Fri, 04 Dec 2026 22:02:06 -0500
In-Reply-To: <20261204-fixes_core_3-v2-23-9aad65727632@kernel.org>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
	 <20261204-fixes_core_3-v2-23-9aad65727632@kernel.org>
Autocrypt: addr=riel@surriel.com; prefer-encrypt=mutual;
 keydata=mQENBFIt3aUBCADCK0LicyCYyMa0E1lodCDUBf6G+6C5UXKG1jEYwQu49cc/gUBTTk33A
 eo2hjn4JinVaPF3zfZprnKMEGGv4dHvEOCPWiNhlz5RtqH3SKJllq2dpeMS9RqbMvDA36rlJIIo47
 Z/nl6IA8MDhSqyqdnTY8z7LnQHqq16jAqwo7Ll9qALXz4yG1ZdSCmo80VPetBZZPw7WMjo+1hByv/
 lvdFnLfiQ52tayuuC1r9x2qZ/SYWd2M4p/f5CLmvG9UcnkbYFsKWz8bwOBWKg1PQcaYHLx06sHGdY
 dIDaeVvkIfMFwAprSo5EFU+aes2VB2ZjugOTbkkW2aPSWTRsBhPHhV6dABEBAAG0HlJpayB2YW4gU
 mllbCA8cmllbEByZWRoYXQuY29tPokBHwQwAQIACQUCW5LcVgIdIAAKCRDOed6ShMTeg05SB/986o
 gEgdq4byrtaBQKFg5LWfd8e+h+QzLOg/T8mSS3dJzFXe5JBOfvYg7Bj47xXi9I5sM+I9Lu9+1XVb/
 r2rGJrU1DwA09TnmyFtK76bgMF0sBEh1ECILYNQTEIemzNFwOWLZZlEhZFRJsZyX+mtEp/WQIygHV
 WjwuP69VJw+fPQvLOGn4j8W9QXuvhha7u1QJ7mYx4dLGHrZlHdwDsqpvWsW+3rsIqs1BBe5/Itz9o
 6y9gLNtQzwmSDioV8KhF85VmYInslhv5tUtMEppfdTLyX4SUKh8ftNIVmH9mXyRCZclSoa6IMd635
 Jq1Pj2/Lp64tOzSvN5Y9zaiCc5FucXtB9SaWsgdmFuIFJpZWwgPHJpZWxAc3VycmllbC5jb20+iQE
 +BBMBAgAoBQJSLd2lAhsjBQkSzAMABgsJCAcDAgYVCAIJCgsEFgIDAQIeAQIXgAAKCRDOed6ShMTe
 g4PpB/0ZivKYFt0LaB22ssWUrBoeNWCP1NY/lkq2QbPhR3agLB7ZXI97PF2z/5QD9Fuy/FD/jddPx
 KRTvFCtHcEzTOcFjBmf52uqgt3U40H9GM++0IM0yHusd9EzlaWsbp09vsAV2DwdqS69x9RPbvE/Ne
 fO5subhocH76okcF/aQiQ+oj2j6LJZGBJBVigOHg+4zyzdDgKM+jp0bvDI51KQ4XfxV593OhvkS3z
 3FPx0CE7l62WhWrieHyBblqvkTYgJ6dq4bsYpqxxGJOkQ47WpEUx6onH+rImWmPJbSYGhwBzTo0Mm
 G1Nb1qGPG+mTrSmJjDRxrwf1zjmYqQreWVSFEt26tBpSaWsgdmFuIFJpZWwgPHJpZWxAZmIuY29tP
 okBPgQTAQIAKAUCW5LbiAIbIwUJEswDAAYLCQgHAwIGFQgCCQoLBBYCAwECHgECF4AACgkQznneko
 TE3oOUEQgAsrGxjTC1bGtZyuvyQPcXclap11Ogib6rQywGYu6/Mnkbd6hbyY3wpdyQii/cas2S44N
 cQj8HkGv91JLVE24/Wt0gITPCH3rLVJJDGQxprHTVDs1t1RAbsbp0XTksZPCNWDGYIBo2aHDwErhI
 omYQ0Xluo1WBtH/UmHgirHvclsou1Ks9jyTxiPyUKRfae7GNOFiX99+ZlB27P3t8CjtSO831Ij0Ip
 QrfooZ21YVlUKw0Wy6Ll8EyefyrEYSh8KTm8dQj4O7xxvdg865TLeLpho5PwDRF+/mR3qi8CdGbkE
 c4pYZQO8UDXUN4S+pe0aTeTqlYw8rRHWF9TnvtpcNzZw==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Stat-Signature: 61ccohoqq5qytk8ithbwyun516j8siiq
X-Rspam-User:
X-Rspamd-Queue-Id: 0A5CFC0008
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796439863-206209
X-HE-Meta: U2FsdGVkX1/4swvCu5LUw6dhReMcGXSrdaBPa+QVLVSJ4jjHyKETCuzsmZ7i0AEbkxMcvU30gZtxNZCcfePmD0XkDtFeJBbzdDY9C5VHy23QNFHcIpVsJWrq1Xc+8spAKNL3Zz99QobduGI36oRCSMBungXp6+g+VhmOIdB/LhgYsQOeHIylqAyyobBa2VQ+AYotXhP68voSgeD98LvXk3HZb1AVEBiRaxgJSw3Bz6Rxk8xU0YtO4MbLb8xpgAIcuv01OvoreiclHsKip09YzTjt+dMGiVuV6ts+aDP7fQqlzqFX7KQq6Pv9pTQe0ocXDmwDWndsrw+Bu4Cqn6dTJF8WB3wj4ixExzDHQYTYzavHWYsPTGsT9704ZvzRogCkjrw3LAs+WKU6OSKro+1ntuwZkf1YWCQTLNqXEeMxMR2rt5BvTfkR/xoZShF7LlJ24sY1D5SKn3s8wtVJuCL6l64dgxtWjZ9QCvzZ4Nm9yiDehbrB/ddKB4A5dxy6qn2hEt4g6z7NbwGxk2PHoyBzcX/gYgjZabCErh9a9lWI3Zn6L0jTIsJ8xTPlf7b6OaYWy3tFo5eD46dT31PWVHrwfbMuI0Gmiy93jV9+W26P7cefLWKT2BF82CA2IvC5pl5q7S6KLrhObyS4k+/+GwYSQBMDOK3rjlumzaY47SzN/WV2rCqPQxPcn2/Qp/aTHumrcciAfzWuOd8B6Td90DBDZoACe6D0g/9x0WxJrY3yMyipze2Ea8h0znUATK23ogkWoEEtPAIcIUy/toHKerhcpM84NDvQHveRanE6GCGA8st06/2zZDDFZvtTO3bDniJegg15Tnt7N1IRXuY0MjxYnMYVkAn7S2WOlUUT9sye26Y26GGjHklqsWMtNbJOKqHwYr+ut2TIe72qC7X67HW/Dh485TLepO5YIiwoegCsFgx5fReB2Qe9S3GYK8W0lNs54Wy5cVUu6dD2SGSrosC
 z5FEweTp
 C+ydI/rYcsVLntV0RkAXdbVqw/FcTkvNvPO3s+copVjiSurruwp8MSIorsdZT84hP/aVAjfepDPNA4ChC3syGfaMVsMSiIVomVEk1SyKCacYlFwaS1Crg1oEeTGpq4f2cnFasx97CKkN0FydgtpXhBhduV43cMBSSS5S7SVP1Ui0QwP4a3MrTkpRzMt7wf7aABJlhm9wVUujiVttUcri8VGTwtM54ptv9QS1JYcy2cAr2FqwIArjU92sIZ2AUyczGgT/QbVCtbM3ybWBkoLRoYH0wylJfr6+QcJw8Jp4Bq46tfMIrZ5hNFKOKCho3tSFJEbXyTs8FtpHUUqDevbhUnTpyZwSNxsj8ECdcL0egNuxyZ8+HB1LjLZY2lFzTBvcxl1L+L3QTAkzIP/iOsSnv9k8Q/JhfjtYhQJKBJbNkL36tNGQoGHQ4DLo0UJnXHCPYX4YsfvDd/KsnVZf03oXACRfMyVV1mEm1nQvL+MID1wJqeHcDWU01NhU28yOrZQF8Rh6GwseKoBeVl9giUMKYTu/n2cTdfJDg8GEfIP1iICDqlBMk1C2Vu888hNt70xnVq+uRHy5PVCYft6McToj9s2dLtPJJfP1TFNHtsbn+MmjsF0URZYKXzHeSrs3q2YVY42InMFb4SRSaJIICjfjqhLA2Rx9aN8CEH0Dc+FHk1v8+RuCJn5Aw6ZUW0tOWIXg/h53njfVfGxiHn52OT1PSYunk/SlVk4xatalMcib5xYiESFTl85xnokGU/ywmnUNaeEPR33zpkY3uINDgHiD9ndlQeRvwgpyG3w1H
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 2026-12-04 at 13:50 +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
>=20
> The access check in migrate_pages() can race with concurrent
> execve(): if
> the target task execs a setuid binary, migrate_pages() can migrate
> the
> pages of the new mm, which the checks would otherwise deny. The
> impact
> is limited, but we should just handle it consistently.
>=20
> kernel_migrate_pages() calls ptrace_may_access() on the target and
> takes
> its mm with get_task_mm() later, so the credentials that the check
> sees
> have to belong to that mm. execve() replaces the mm in exec_mmap()
> and
> the credentials in commit_creds(), and holds signal->exec_update_lock
> for writing across both.
>=20
> Let's fix it by holding the target's exec_update_lock for reading
> until
> we have grabbed the mm, as move_pages() does ever since
> commit 13f77972b94c ("mm/migrate: find_mm_struct: fix race between
> security checks and suid exec").
>=20
> Regarding dropping the RCU read lock earlier, as explained by Oleg:
>=20
> =C2=A0 "kernel_migrate_pages() calls ptrace_may_access() under
> rcu_read_lock()
> =C2=A0 for no reason. This is a leftover from before the commit
> 313674661925
> =C2=A0 ("Unify migrate_pages and move_pages access checks"), where
> =C2=A0 rcu_read_lock() was needed to protect __task_cred(task).
>=20
> =C2=A0 So we can drop the RCU lock right after get_task_struct()."
>=20
> Waiting for concurrent execve() is not really relevant, and
> move_pages()
> already does the same.
>=20
> This has low urgency, as the impact is limited. No need to CC stable.
>=20
> Fixes: 313674661925 ("Unify migrate_pages and move_pages access
> checks")
> Reported-by: Oleg Nesterov <oleg@redhat.com>
> Closes: https://lore.kernel.org/r/ahMt6xyUNnacZU8-@redhat.com
> Suggested-by: Oleg Nesterov <oleg@redhat.com>
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify description and comment ]
> Acked-by: Gregory Price (Meta) <gourry@gourry.net>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>=20
Reviewed-by: Rik van Riel <riel@surriel.com>

--=20
All Rights Reversed.

