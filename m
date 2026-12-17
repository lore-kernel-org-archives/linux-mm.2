Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1E2C6606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 13:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+DBTRs1
Received: by kanga.kvack.org (Postfix)
	id 36DA46B05B4; Thu, 17 Dec 2026 08:44:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 31E2D6B05B5; Thu, 17 Dec 2026 08:44:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 233CC6B05BB; Thu, 17 Dec 2026 08:44:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 07E2C6B05B4
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:44:19 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 761351602D6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:44:19 +0000 (UTC)
X-FDA: 85553594238.11.9A6347D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id D884B40011
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:44:17 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=G+DBTRs1;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797515058;
	b=MoVdlcsLoM3l4nUzjyyXFi5SFU/q0HZOXMGQxzD3Os5SbqfXH3fbAWTdTMALniHIS3Ystd
	Yzrz0pcmg5unGRQdJFD2oQg/G+go4VWcc4dpDvIwykW9ueOisKOovtKpXdHu6HfPZikvpZ
	liB5tY7tnxcX3tgzTG5V9ytg+pHCLZI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797515058;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jtN2Az5F1bZ8MFiT7ooPVFCtfYFL7iWKuOE9C0a9V5s=;
	b=dqE+09E5VYKAz0IKqhjBj/L5MhjHAFpx5bjcCGV3M1gJyCn6qvsK5RaWkJhWG06pvPJZ4l
	vzyB5CsMtKF6nccYIGrkusTed42zGjU/jw77xbrw0IgkuKlfyBpC8sgR+6PxuXT99a9bK9
	UGamhl5XRc9+Mtw9OSDiKxGsWILz2Eo=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=G+DBTRs1;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5357862582;
	Thu, 17 Dec 2026 13:44:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3BD31F00936;
	Thu, 17 Dec 2026 13:44:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515057;
	bh=jtN2Az5F1bZ8MFiT7ooPVFCtfYFL7iWKuOE9C0a9V5s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G+DBTRs1VYFlFuoaqOS7p5NLCtZErTJz8KIl4alEDQ6oZgr0SIgoxJ56CayEA/6+i
	 xgTOCkxjhw9ayzDFc2xwWKndx9Fx6biHX2R78FjrgDZaUHQJMF3gkiE+L4BrTYd225
	 d9zNvmdLt8eJ1qNJEvBBshnGLpPUEjkzMfTysSfXLRf9gS64JXrzbctUJaPGagySMo
	 eCVbZ+yRBUV0dZ21FZ/Msfz72jtcC181V/CFxb89nMnP/wR9oQDj/04uz0tJbMqIJ7
	 ePjNltakNMwidK5Wfz8Elq20dJLpWoM6+7snydoYc04hQzDFXi/wigjJ02XHWLbVHO
	 DmgXvrQsx5CnQ==
Date: Thu, 17 Dec 2026 15:44:08 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Mukesh Pilaniya <mpilaniy@redhat.com>, Jonathan Corbet <corbet@lwn.net>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	Pratyush Yadav <pratyush@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	kexec@lists.infradead.org, kernel-team@meta.com
Subject: Re: [PATCH] mm/memtest: don't overwrite KHO preserved memory
Message-ID: <ayPnKKOKxFps9886@kernel.org>
References: <c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name>
 <17071821-3202-4010-9e69-11786b35192e@redhat.com>
 <axmSHD658nhKrC8r@chrisdown.name>
 <6ec93cc3-c6a0-42b1-9e01-23526ee7e13a@redhat.com>
 <axxK87BxpolmhEgv@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axxK87BxpolmhEgv@chrisdown.name>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Stat-Signature: pj9mu1xwajw38tcoc9oen15gqepz7kpz
X-Rspamd-Queue-Id: D884B40011
X-HE-Tag: 1797515057-862410
X-HE-Meta: U2FsdGVkX1/MfnT3oaavTNOb82rYiGv7A8sKUQLt2AbvuGMuAaiB9tbyjWCLk5fCkGu48SGKLUqed345ObH/ffZ8/E+QCNytnuLpTziUExMHi6CniRd0ZhkvN6P+XpZySlQSr03aB36uRV6okHswGzXG0YOWeV0KjFHM5Cwt9JlNkoLFux9uC1VOT0pDPjhTpb5f1obYffQnjgkvy3ozRlEpmq6Y+DzGomJFzH5v3tMV/7C5Z9w8xiJK2RlZLjzn7gR2eprIenk8CwVc5Ky0uESIOM2W2kUh82ikaU6BdCdjXATPYsD+SdYrK7seLesJVuZmul4NlhaQNxkxb/FMgp2uQ7aZBwh+FGukVY+0vVteHLVu9HY43bD76OkhPcU3c0Tduy5LUOz1F0MNKZHBwYMbT0OpTJMQco04QIhiVAxAFhgaibFiFCTUQRnSmVfI0dlfQweyFIGP10sRF3iNYbdfMnhj9h/j67As4ItBkX5Z5FILiC21HFMY0LgD2cdQtC9ymGen/RhdUq8vh8lf3lRxU5s7eaC1EIOsTzBNDsRRWDHPaIUMs1xKs7V88cOW31WLL7vQd9/1YBlWH+9wzDaW7zNjWyTikaDcbqZvhvflV8iDdGJifzqHJNhVB49JcvDRdWPg9xQG23kZiRqtqIJxaLnspE+u9cNLzVo4TM6v680OmF/ujdNUYhxwPgxI4Ewlujbi1zID6nyDO6yRotRqpIihfHdfPmAoV3vOy2NzC0bIUqpgn0Xc9y1RwD43uAIpPOU3GyeeEvdPRolToof8Ro21QfrGxaamiWzkBViiePi6Xg34hA+52z0+eVokDvXhYyK8HD+wpF1A0fkhj7tsZcfhVTrnAiyX8764lTZsqj0c38N+96V1K//d1VmesjvNAQihXJKAQv95QbU0Lutmdi8x+JRdkgOktEHHo0nw9SG6Ni2vHnzZyE1lXdYmOkBtTKNKKmOsqxdSPdq
 hHdea4BJ
 YoGRxmF523Y6ONOURwOGGwaabgEs+qUdbBpP3KedirXGrAbfbRNIxqxlKjch5GfLKIRmActkZD555LRXmS5vfNFb1mON0VRp8UZSdG0GXLM0svcnYEBNykcOjylsl3ytWcBoozuoScoCXFREKOOtZnR5y4e7/VBi7D/qLaubx0/xdqsRmCtnmfPj8A2WAgyf4waMLU9fce6xAg7czd72hKJKLamfjvhhDsJbpu+G/LPbttqp+ZBSJ5/m2YRglvSxv93LlYSHOtTTapB10gbAvrm8IuBZFCgxd/aRnpqRDhx5fSvdz6P6LvgqNIoUxMYw12wrejky6xF3WEu+VIrH/5DVe50R8n5yOZ0A6Cq0lERUgUkjgLIlDb6J8978EbgezX7zq/m2Jh/gFWxRRgQJFZ5FEQ9+yZlCh864w7frGvt7x/Y1jVNJY8W6QBba+l1qz18Eurx4Lt0+gP9Gcm6eh/oPidwrCMPYN0ZWQokVPOLU6HjfvMVJF3N3HhPinlHVfjDdfDUtGNjVaKVVjUUNYCqCokA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 02:11:47PM -0500, Chris Down wrote:
> Hi Mukesh,
> 
> Mukesh Pilaniya writes:
> >I hadn't checked your other patch at the time. Feel free to use
> >Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>
> 
> Thanks for the review!
> 
> We may also want to hold to see what people think about my other patch [0].
> It makes for_each_free_mem_range() only walk memory that memblock itself
> can allocate, so it fixes this for everything that uses the walk rather
> than only for memtest, and then memtest.c doesn't need to know about KHO at
> all.
> 
> If we go that way then this patch isn't needed, so I think it should wait
> until Mike has said which way to go.
>
> The two do behave differently for users, but not in a way that matters too
> much: with this patch memtest= is skipped on a KHO boot and with the other
> it still runs, but it only tests the KHO bootmem.

I don't think it makes sense to memtest KHO bootmem, but OTOH a KHO
condition in early_memtest goes against David's preferences.

I like the idea to have a free memory iterator that walks the same regions
as memblock uses for allocation, but I wasn't happy with the proposed
implementation [1].

Let's revisit it next year :)

And I think there are other related issues that we need to solve so that we
won't be piling fixes on fixes on fixes.

- cma_declare_contiguous_multi() is quite a hack and we need to deal with
  it so that we could abstract hugetlb_cma allocations similarly to how
  Pratyush abstracted "normal" hugetlb.

- It's not entirely clear what calc_nr_kernel_pages() should count. The
  only user of the counters it sets is alloc_large_system_hash() that's
  supposed to scale the large hashes according to system capacity. But that
  capacity does not take into account things like hugetlb or ZONE_MOVABLE
  that could significantly reduce the amount of memory available to the
  kernel. I'm looking into cleanups in that area and will post something
  after the merge window. This might eliminate memblock scan from
  calc_nr_kernel_pages() or whatever it becomes.

[1] https://lore.kernel.org/all/ax6gvorystz9ohV6@kernel.org/
 
> Thanks!
> 
> Chris
> 
> [0]: https://lore.kernel.org/r/21a9ce57421b8b8ed1989300da1bfce6cdecd994.1796965745.git.chris@chrisdown.name

-- 
Sincerely yours,
Mike.

