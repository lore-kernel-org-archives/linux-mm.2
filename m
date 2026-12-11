Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C0B0606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 17:19:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I484c8Gx
Received: by kanga.kvack.org (Postfix)
	id 360516B05B9; Fri, 11 Dec 2026 12:19:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 336386B05BA; Fri, 11 Dec 2026 12:19:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 24C866B05BB; Fri, 11 Dec 2026 12:19:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id EFDE56B05B9
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:19:47 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 5A104A0B17
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:19:47 +0000 (UTC)
X-FDA: 85532364414.04.41627A8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id A51C540012
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:19:45 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I484c8Gx;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797009585;
	b=2Aiq0NDmdi+6i9NZDg09eg17TE0YX3UB//cZTZ1BDhUs32T/6Hn/tIh4t4VJVHaByfHvC6
	ti4RmLEhQWl7JiEfYp9Cep1PjSsH14A0gjYKaMKd91vUGrVBG7uaOqerk9WF4Cpg/j9sU7
	j03VwFcr6LO7lU4F5N4rSrWOzz98cAk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797009585;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wlm+gPVSGMliJaOZtzA9TOrCWeuPjL3ZSLphLcL4/xY=;
	b=kQeKJGVsN6YrqNzzoW2RHktYea72iLAtwUwPw+XthBfWWhjKcO+c7avXqPDVbNclR7W8vC
	DOpGZg+Ls0QuoJUQLGSP977ttOTvTZWFZzDudYpaniYGpdbiQLX2jCzj3w55ZUcTzsew1B
	Jf022Sn8uzmCcd/cRnN8JpBFzIqD1b8=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I484c8Gx;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4151563762;
	Fri, 11 Dec 2026 17:19:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C09DC1F01562;
	Fri, 11 Dec 2026 17:19:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009584;
	bh=wlm+gPVSGMliJaOZtzA9TOrCWeuPjL3ZSLphLcL4/xY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=I484c8GxS2reZoMAIXLQgbnYeu1toJFhs0EofddsjNBBNIM9mkiLwsWZi5bUM6d/L
	 2wSMi7CC9eqYUowAxK+jaGO7JAo9HMpWzCYyOAoMng8qT1aPPRGUvcVyZ+xY5Vuj1e
	 Um/Ri0XvSc0HO7ca4MN9ZsKM566VlvHhTaHqy6Eh576w8d4UPC7ELoaDtPBJbdrDCM
	 m7lFkgyhkFXkoi1Fkmcnv/JCkDth5c3KxgbAuDtIjDRKJVBpX6HBvpFt3Yk2IJrpMM
	 epVz8kFs1ja10iB1qKMXJF6K7OCd/Q+E4MkyZdxO5MjHh2ccmymkkzjuPWwkMofB8P
	 nFWcG7eYnRzhQ==
From: David Hildenbrand <david@kernel.org>
To: david@kernel.org, hughd@google.com, ziy@nvidia.com, 
 Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: liam@infradead.org, nico.pache@linux.dev, ryan.roberts@arm.com, 
 dev.jain@arm.com, baohua@kernel.org, lance.yang@linux.dev, 
 usama.arif@linux.dev, kas@kernel.org, ljs@kernel.org, linux-mm@kvack.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <786656ca9f7d56905c1fd5c959c511fe27394d8e.1796980847.git.baolin.wang@linux.alibaba.com>
References: <786656ca9f7d56905c1fd5c959c511fe27394d8e.1796980847.git.baolin.wang@linux.alibaba.com>
Subject: Re: [PATCH v2] mm: shmem: don't expose 'deny' and 'force' via the
 kernel command line
Message-Id: <179700958044.2955.8014845645226816767.b4-ty@b4>
Date: Fri, 11 Dec 2026 18:19:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Rspam-User:
X-Rspamd-Queue-Id: A51C540012
X-Rspamd-Server: rspam03
X-Stat-Signature: 8csa9tjmkczf434ssbxm1898xgxdk5ar
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797009585-455196
X-HE-Meta: U2FsdGVkX19FBdSCOMjmEAOp7Ub/SO0COPPyeQXValJ3EaVehvsVtOXOVq5Gf1cGjwQOTHQ4baHasqZSbNA9Xh3CD4zXumYDj+eTG775fLiOg+RJCPEpbtfe8vX6y9bL4trcUgY4YCmt6AfjP1j+OTsLABU5wFy4NKhnEQEA0EXesjdBfp3i7/7hDlTZtWewQdQbfgRJSnA/AOyFFPoQTo4NRNYsbM3jxzqlATwr3x0oB7JMRdFAXn8uoVlVkn/vM0ZgEK+Z/oOgTpvqUjjV506Q9UGakOCl6GgQER7iSs1FTjt8QLoPabZQx1s5vfpMl5+MDhjZAHwEUqlFt6/+fHxUgMKkjzorbLAKJlbvJFVjkMDIlBOr8l/XOouHHBGN7DWJxlwx3Tb0dOQl9cvGkmrJH3Cj0bG+L/zQ27tKzaGHM6DSGEuzd77xt+1f655PpqGidI9MBPqIvf7EitbkoUNr8Y0Ol1SQ9sjsHRq2K8M2xizs3JFAeZjIzbW9Yq27VREbO1+neDXqiwAS+vIrZo/5+gpQtN+47FV9ZN4gwMQn6FPH4TkEfMTmjjwdvJrDZRkA+37/6ijT2h/k6O7xfIeuNxbp5+sA3/Wmjvams9R8qDRq5h6b7mWRmBs80iQpE2oO4s+Ydjeg6k2uuo2w5Q7Ur0D9XUkwnM+sRsoivO3rZ4oozcQUzokddm6KRs1qOQ74+vA9pDfxckwyG1eBP6Wg9Qr7N+VIiyeCtEq+ix0J4brUP+DBYw1OoYMy9nTeRQsiTQjA6b0y3wu4ZmxK2JG6kETPvqaKusfQfQq5KCo78LEL20pQCkzyGgFNRWXJgHmfYtaCSFdwedqKhrwIAmIr9gRJBCBxE2nDcBeE97KuIB4Ftw5Kds/11Ufiu3iqqZ9pM3NkE3xBxQvlaANpC0STlRV+0Z8HK4nl90r2rSZelUBEScJflAMZDI2/PFJk2YfrloLy5o18pZrFKZU
 D4PubGbv
 WrdFpoUqcIC2NRCxhiQsbAh/PQ1KkXQv1sAscZ6cpVDDvXBhYLlX/n5Oby6qj1t4h4hJ6e69oBM2bcUC3eAd00PTSnmdliU3DvwlLvuaaepDtz1SJWBoRCRNTahFPB40Fn7cFnvCfqwx+DvJgwx8Gm2sgdoJC2UMdFrw2Flb20AeRme4qcznc7/yW7592UHN7dXpdVPyxhBnwWbWGvDq2QUDxm/MlH68ueCe0s6Av9v3di6J9bjFX9J63V7TQiODzmlz5A1xV7oNC59rB8npj7sp9aTkx5RP7UrS8Q7RRGjdMoMNdWW22YW5drFdr7epDjOfCOCoYK+Y59V+PVpxZd7P6JbNykpdzrQp5UxAUuR0086JfvMl0bLxKngKqH6PF8fTbnZ1caBR7uZlImp4gJjQ1vPXSAUJUf16KU0iuKI1Emn85rZaf7MUw1zuj0hML/VCni1Yt7uE19Utf5GwWf4R8jQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 17:24:07 +0800, Baolin Wang wrote:
> Based on the previous discussion with Lorenzo[1], the 'deny' and 'force'
> options are testing-only configurations and shouldn't be exposed via the
> shmem kernel command line.
> 
> Additionally, these boot-time settings were already broken: 'deny' was
> reset to 'never' by shmem_init(), while 'force' normally failed validation
> because huge_shmem_orders_inherit had not yet been initialized.
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: shmem-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/1] mm: shmem: don't expose 'deny' and 'force' via the kernel command line
      https://git.kernel.org/mm/core/c/f3fa1ec1

-- 
Cheers,

David


