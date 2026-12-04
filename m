Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 01F7A606A32D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 16:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GbZ8pHSh
Received: by kanga.kvack.org (Postfix)
	id 089236B05C1; Fri,  4 Dec 2026 11:48:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 03AE56B05C2; Fri,  4 Dec 2026 11:48:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DF6DC6B05C3; Fri,  4 Dec 2026 11:48:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B9F756B05C1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:48:34 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3ED631204F6
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:48:34 +0000 (UTC)
X-FDA: 85506884148.16.3784DF9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 88129100013
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:48:32 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GbZ8pHSh;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796402912;
	b=flLyjgypJfstpAcxqNssiEJyjJax6wUAfmg9oO+BU8hrGIB+IwWbfEkwy17UC/Cp74hXLl
	Hkw6ub6MS3j7LuED5clqEEMPo0WtZb/aiVmUf89Qrz00Bn3p6N0rtHbRZbvGv/XixCZ31x
	S4XOYIPkzigHN7IVl9DJ3jdq8pb7VHA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796402912;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RK5TSxYjyg3jgOevoKdetNTxvtTE6+NBVuLMjG1ibVE=;
	b=JBsthsRqk+lsL+fh4mqWfuoGRMjF0Gl9tQtKPNmlBN2VETl7q+n7me2hlpO36KovpBQSrU
	oO+ceergFN/td+Rbqhays4Nt3f4G63EvDrOGVVAapYTgJP4e9FFacLkHnAI6sTVctRGwKX
	FkXaV80x6KodOfGomHe8YLiREhvhNP4=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GbZ8pHSh;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D25A244069;
	Fri,  4 Dec 2026 16:48:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7E9D1F00936;
	Fri,  4 Dec 2026 16:48:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796402911;
	bh=RK5TSxYjyg3jgOevoKdetNTxvtTE6+NBVuLMjG1ibVE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GbZ8pHShhM7I9GE09qmVnLPYikkZlM7UGEErMQFTan3q8Fist8ttV57bn8CxmkT2i
	 79AOp9X1iyQRuGUtTEfdJ1zbpuEtGmxHlYyhpmuvVHc+aK0/HVUASLLnbguaUK5IBX
	 IkY9+HVUdLhOTK4+1HraqddkGfYgDJkafdtSKmIgqFQWN5ghvcf2kaR+clqVVcC65D
	 U7iScTLgZ9g/iBy/HY7+Uv9rM6T2DSzFZqsTY1X38OaYaAJvBWC8dNcrNRgGmNgbSb
	 6mbViN6p7a117nEFOYvuhbRigL597n7/is3MxpkNkamVd5OGmwT/abordwaymz3niS
	 Ur/NaRAspqBkw==
Message-ID: <sashiko-outbox-250232@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 14/14] mm, swap: skip the overcommit probe when
 removing xswap
Reply-To: sashiko-reviews@lists.linux.dev
To: "Baoquan He" <baoquan.he@linux.dev>, linux-mm@kvack.org
Cc: akpm@linux-foundation.org, david@kernel.org, corbet@lwn.net, chrisl@kernel.org, kasong@tencent.com, urezki@gmail.com, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, baohua@kernel.org, youngjun.park@lge.com, kunwu.chan@gmail.com, klarasmodin@gmail.com, "Baoquan
 He" <hebaoquan@kylinos.cn>
In-Reply-To: <20261203164336.864691-15-baoquan.he@linux.dev>
References: <20261203164336.864691-1-baoquan.he@linux.dev>
 <20261203164336.864691-15-baoquan.he@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 16:48:30 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 88129100013
X-Rspamd-Server: rspam03
X-Stat-Signature: 58ydm7jjsbrdks9wemh1u6iijttjx4qu
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796402912-310005
X-HE-Meta: U2FsdGVkX19df5pn8NR9PdIKUkbpMs/X1FF0VbFmWoxFpi+nOka8cii9j7dLkhnuz8Xl1Y7LqUqmwWdM5OdbfGBjbF3kNuEhPiWeW171FzcAxs65KadTesE4gfS2aZx3/QDWRgIS7nhTUhTkGfUdo2LuZjByqCNaYPOY58YWsc4Mq3pU0XJNC9pNoCxNBHUDXeZYyKTyPPHeTAxeskRABUuI5Y3ZRCzP2DaRadV3DmjLdkzQjNIkn5QhmB31G044iZaN6t8swjsjQqwvIJtE/l/eULKqhML4E6zdoXnvzMdIT7B1sByPaEuknRTkhEmeZgc1c4Ad5p7fMa+A4FHpQL1gjcKTKkU8EnfF69Q3217Ycd5DV+sg4xAK2FxlQtd1ahcDd6E2GXKl9amwDY7t5u1aSmrw4v/DeCssg7FaPuLzpcpGn9csoPYVGz6xNkr3Rdq3Q6hPrP+L7RW+oYlPKp4PCXMFEbMzQRx8b20ZM0BYrzaSFQBaC5CC1u/K4oUQOuaKmiI1P87iUbhEBInpkmunQM+xuX05orL/4YugnmcTX+PkSUbUMU3WDcwMH1zlaJ6He28a7bVNDfMl41p2jYmYoahFaoztIlWy4XbTXn5J3T3ezj3/lLm6YMEvm+yOnJ7ZKaLBbud2qeOkf6Z2wDOsnuLLiKuNGppwv5Da8uaxzlEPKgmH9Dezlkgaq28IUvnTpWKD0hIOvnu1ygWdZSbIo3tt9rugWICmAtA6z8nXKVqHwJwSfp+EzS3qBwBPluioP+HHNxDgR+PDyC502FhhKHmqGYSxfeeQpATywy2Sdis3Lh3mLm+SNfPLNlGl+Bm6fIDsqErrx3ln9tNdkRSGzpmyYikXcmJUwC39jLgZtqlnk8O6l+JcUes1RcxgBzgHUS7Jz2ySV1uAlPetFWfmtDLoDVuu7DAneICy6LMPaCK0ckgjUnLHSwffcQjafpbJo53dNYIhNVE+VuD
 JwquUYj4
 ECdXsIPa9iZH4V0u+6rSkuAeQjDfuzO+wuCGKT3xvzS+HRvKX/hUuIp7/6fJdBULGIppA4S2chGx2F5yiu7bP8cqZiSRqTuuYaOL1peCkQTl6DCe2ESbVT5ypNlzU2wVyQI1P9qmZIbUtxAL0TK2qUpxOhf66ShDln5/FnpjqKgWKvd4EgNinkI76J3P4UiBghAW5zXCWEEj6TX0gIHImyQgy7x0D/y5jkKFuZ8Zz0ftFwsruSbWAdVfmZrAKJCkEbo7aSBE9TqQUHBFNxCbVYBOu5f6XKF/rKDFbkAXZHv2G71AFoWrz/scJj+nGbKiKtvVQyhGHWRyzX4lQti0yJuIMG77Eyn8RGOpIznZAybOi7mVRn9Ssbiul+Rb+m8kl7GwGQoUrGEkVVg2PAchcxVu7ZVvrUhtH2uA44a3oghMjYdyIOWqHQ0+Ic10jbNfqromfbuBRFwYlhDmQf1TNovFo8hpeJXBvB+RJiAXxuyvgEhp52iNiS/u0UzANWMJFYLkHXQXd5UZc6XcYsPyJyQ6rf1n80BPvZcjBSAhUf6qmnXPqKHMoK2AfEbQvDmqP6Cx0NeekvuPNJtCa6V5nNl7HEBTvbG3gHMc6T0twg5a4ugYY+0dHdxnqSmibaa46jxlYN+i4IT+IbbhaKMGwEH00TY7A+uFrH40cdKavTzvpjAymo5D1y+g8tS84WLskor/CzqIp0bMpfqtOQzdQJWfnbYcsT1xEqbCE6Y07gSgKlY6QQ7GuyYQeMr1DUgMWr5QYi3/bpCsr6m2TaCKr5fC4hOF3JIHNqoT/81cIRWXv0FYSqBzPbHGmFHH94NNAsLzcbPY8akave3djf+kl6gq4FX/AU1/aXZxcDcqx/RvLaps=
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
- [High] mm: swap_info_remove() breaks OVERCOMMIT_NEVER by skipping
  xswap probe
--

commit 11c3ffbafc7523059ca6fb8d3aa9ae7249ff0268
Author: Baoquan He <hebaoquan@kylinos.cn>

mm, swap: skip the overcommit probe when removing xswap

This commit skips the security_vm_enough_memory_mm() overcommit check in
swap_info_remove() for SWP_XSWAP devices while keeping it for real swap
devices.

> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 6c1cfa0d693b5..c66b4bbc3af7f 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -3703,10 +3703,17 @@ SYSCALL_DEFINE1(swapoff, const char __user *, spe=
cialfile)
>   */
>  static int swap_info_remove(struct swap_info_struct *p)
>  {
> -	if (!security_vm_enough_memory_mm(current->mm, p->pages))
> -		vm_unacct_memory(p->pages);
> -	else
> -		return -ENOMEM;
> +	/*
> +	 * The device's pages are its address space, not backing storage.
> +	 * The commit limit it added may have been committed against, so
> +	 * skip the probe until the limit stops counting that space.
> +	 */
> +	if (!(p->flags & SWP_XSWAP)) {
> +		if (!security_vm_enough_memory_mm(current->mm, p->pages))
> +			vm_unacct_memory(p->pages);
> +		else
> +			return -ENOMEM;
> +	}
> =20
>  	spin_lock(&p->lock);
>  	del_from_avail_list(p, true);

[Severity: High]
Can skipping this probe break OVERCOMMIT_NEVER by dropping vm_commit_limit()
below vm_committed_as?

_enable_swap_info() still adds xswap's pages to total_swap_pages, which
vm_commit_limit() includes.  Once swap_info_remove() subtracts p->pages
without probing, __vm_enough_memory() rejects every later accounted
allocation system-wide with -ENOMEM, even for CAP_SYS_ADMIN processes.

This also defeats OVERCOMMIT_NEVER protection for real swap devices when
xswap is active.  Because /proc/swaps lists devices in ascending type order,
swapoff -a probes a lower-type real swap device against xswap's inflated
total_swap_pages, then removes xswap without probing.

Excluding xswap's virtual address space from vm_commit_limit() at activation
and removal would preserve OVERCOMMIT_NEVER for both xswap and real swap
devices.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203164336.8646=
91-1-baoquan.he@linux.dev?part=3D14

