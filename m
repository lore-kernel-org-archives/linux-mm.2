Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0F472606A691
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 11:33:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OK5pXsIa
Received: by kanga.kvack.org (Postfix)
	id E75346B00EF; Mon, 14 Dec 2026 06:33:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E4B666B05B3; Mon, 14 Dec 2026 06:33:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D60276B05B4; Mon, 14 Dec 2026 06:33:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 7188A6B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:33:00 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E7D76120332
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:32:59 +0000 (UTC)
X-FDA: 85542376878.14.313731D
Received: from mta1.migadu.com (out-128.mta1.migadu.com [95.215.58.128])
	by imf22.hostedemail.com (Postfix) with ESMTP id 493C3C000B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:32:56 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=OK5pXsIa;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf22.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.128 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797247978;
	b=11nm0qfj9ggarIwgRfqqUb84wHhP8PTD+egSfhw3EM2Rq4em2EHW8/YQNSp3uu94Q8Cjrc
	Q8e1u2pkyXvQrl7mgULAftIQ53ftQEWPMUBTNJ4kWeu6VLmKL3pL/ZaypY0Zg4SXQmFTCW
	oMxGxLoJ1dBJsWhuXZrXEMS58LbhkNc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797247978;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=T6yQVevPpAvg+/Z/2rJ2OPGwk8QbnKrQEssrNmUASsk=;
	b=Oi620reNar68/snoQY4I3LBCnzlxKAcxHfVrNj98eQJU8ursAu4Iu+x2p6AP9Suqafpwz+
	6KekNeoUe/ycjyXiozRPsm09hZLRMggD9CRnTGGZrm/jssWb1ZTLL0Pspqj/riGOccstXM
	/D8ZPUJvnpCQXzq2XyLt4JdE2LC1/8o=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=OK5pXsIa;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf22.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.128 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=6zNEQ5gVpB/Xni+wYt8auh5+/TxN3kL1IdiY+mSoXQI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797247973; v=1; x=1797852773;
 b=OK5pXsIaVSLWhnwbiAb9tQ7KqbaBeCAhAOWzVXSCHGwvPqJ/t26R9W5k0eZnrvj1OqJzXUGY
 zlgWfT1vnwRuNyuwa55OkH6I3DZq6faK1zue18CU3PVwvIShUMnPasNLWvV0PoKo6KbKzR0RkWv
 HBFUC8OVejLk20e2tVo/mBtw=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 198ec249696e5e7c;
	Mon, 14 Dec 2026 11:32:52 +0000
X-Mizu-Trace-ID: 198ec249696e5e7c
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] memcg: mark the CSS_DYING read in memcg_is_dying() as a
 data race
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name>
Date: Mon, 14 Dec 2026 19:32:36 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 "Harry Yoo (Meta)" <harry@kernel.org>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,
 Tejun Heo <tj@kernel.org>,
 =?utf-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Hui Zhu <hui.zhu@linux.dev>,
 kernel-team@meta.com
Content-Transfer-Encoding: 7bit
Message-Id: <1F3CA818-1503-41CC-A85F-61298CAA0AA8@linux.dev>
References: <801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name>
To: Chris Down <chris@chrisdown.name>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: menttjiukpdb9brmoo3wbofr6nw88f8u
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 493C3C000B
X-HE-Tag: 1797247976-902551
X-HE-Meta: U2FsdGVkX1/YHyfUIzIqxwCr/p4jT22iiu/hCVLtk5ELl7oqHe8crCIpEHzZPUX1GyUtICXVynG8O6WHhBl+Q5fCEZ3iP+I2hkJP6ypCPJPDARF8XrI3wW14USO8bOZaqszYtrCZALQMJP/749blSOuYcjcmL4NykcESpMJnauqcu6T6vtDYBz5lXwlD13It/rJ0cRoTe+/b6fFYSQvjbHpPPw53Foa7bDMhZ/9YDJVw/CZ+9rQhtznhzSeWyxJEwwuyFTMhTTjEjwoDK0FjbpTPJkGrRoN1s+nLplM+iVmOL46zIVq1wkj+ByrVwycy1k1LYxgiiu8aaCutM5b5f57XIkknBHXuquNICpskjGWmz3Cq4KqT9pIZ81Qk9+SnoFRBGWuKv+XxcmJt3Xl0Cz8Bdj99nfDWq8azpw/5PLFy/EgafdY2qyPeKPBsDHk4Cj7fMBknHOGe8UdXw5GZzLGrXPkbvlDNKW+jXAwdxg6oa2A1tFYDDo7WP7+cy4vjDZtOb+NgTKyLcQFQslLk+bqDiu6Tn4vEl9/2rxrK3Jyc2hJGhiwt3gQhc9gteK/hsbJKDBti7lVgge1JKYHXR1hXFfyXER6U9uykpw5qLRqwYsNcVhMUBbjOP4q81Ddk3mPJ/frLrbPxsmaW2CPGAAuSLVMn40sxa43L00sO4UQoXsbbknPHxajvU2b2u2GstH7QDaK9m4fbuFu/lWypKe2Dtc/fNKzhK/lLKYq/Gntg263CaSyMhAPWtGiOox6RXGXbTV2p6n1rzhUlYOWPDpwb8iixFHhpTsE+1diKmCDA32Cws2PVPiXdFI3fjLNbZul5Uor1fwDwysZz0khtIya9uTiDHLO+c715SNWRMhOyDZ9XoIemsui4XyRKbjw6lB1wl6jjSKR8E5g772cUfqGpB6Lys9nk06NSlvMn9bEyQOfcVUhyxSx6YhE9c2wvmginaXG7AriRJvqcC05
 rQOwBXyU
 y5JFaGCHaOMuPrTwscvVUfTRgUW3CC2MwyExfJn9N6FolQpYZxZ1Dk0dcMKtVJtLiEeXa+IGMGj8euGaemtAjfYu9hG5KeqZaLCA5Lt15F7VFnlv1D1pl4u/grKi9uHmMmYqC+KFCcwe0vl4/ySwqnLS9W/Nwbyziwwfro2kHw5b6YiNV3yktrG4JgMqHG8GrZBgi1RyRhuX+X+Iwe9295LXJuLn/ifKKP09PoLdwpAso5lC1eHORFRlbKNFAvENB2yxsfgH+1pNtOi3VWQV0lZFOw32HDnMcrcvgvUsky+iyhMoCbRkdqIWSq8lddmGJLtD2CiXbn00atecas+QwkJtK/9jdfWNd2Fs5b9cM8g+WG3jnSh66rraNuco7L+TmqCWA/1S9dbsjkfTDu534mGq+fdXCWOzKWNfeMLJkUbb/dhVtggGzUV2CwtbHoP6rn7HGAGspJUm+RNMCpml0bNHRc8mSRvWP641Tj9ld8wveWfjvPBhl8No4eKHWza4rF4e8g87G4W4vixyiRthrsxq7Fgxj5evXtHPbEx6b5j22bX7PQzPHaiYDbZVONS9YqphkeHByORmFBA9cAgnu5jlsXau5hNTy7KDN4o2k9EHqsDs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 14, 2026, at 03:26, Chris Down <chris@chrisdown.name> wrote:
> 
> While working on another patch series I found that freeing memory
> charged to a memcg while it goes offline can
> 
>    BUG: KCSAN: data-race in css_killed_work_fn / mod_memcg_state.part.0
> 
>    write to 0xffff8ab1c029df4c of 4 bytes by task 87 on cpu 0:
>     css_killed_work_fn+0x76/0x320
>     process_one_work+0x59c/0xc50
> 
>    read to 0xffff8ab1c029df4c of 4 bytes by task 161 on cpu 1:
>     mod_memcg_state.part.0+0x66/0x460
>     uncharge_batch+0x17d/0x2d0
>     __mem_cgroup_uncharge+0x64/0x90
>     __folio_put+0x12f/0x220
>     anon_pipe_put_page+0x15e/0x170
>     anon_pipe_read+0x2b6/0x6c0
> 
>    value changed: 0x00000012 -> 0x00000014
> 
> get_non_dying_memcg_start() and __lruvec_get_live() check it under
> rcu_read_lock(), and CSS_DYING is set at least a grace period before the
> memcg is reparented, so that doesn't matter.
> 
> Other callers only use it to stop retrying a limit write, reclaim, etc
> once the cgroup is being removed so it doesn't matter.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


