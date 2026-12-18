Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 88E7A606A33B
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 11:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTeGxBF3
Received: by kanga.kvack.org (Postfix)
	id 787A06B05C3; Fri, 18 Dec 2026 06:04:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 75B856B05C4; Fri, 18 Dec 2026 06:04:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6986C6B05C6; Fri, 18 Dec 2026 06:04:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 439F16B05C3
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 06:04:16 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A86F61C3A90
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 11:04:15 +0000 (UTC)
X-FDA: 85556819670.08.C749075
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id EC58D40003
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 11:04:13 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TTeGxBF3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sumit.garg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sumit.garg@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797591854;
	b=Uu0bee4wmKoCuZoVZca5Kjc56Z0GKB2FsuRFkK/yPQZiPamNejg9rzFMUFxgoYdygtL24y
	puvs2TKikEqg/6i7fK+M/A3VegjkNKFZppiryuNv3re3iUVkOEfDpbeg+NvBjda+AlzjAD
	o4yICyekJ4NBzPDDyfALfHCZ82DxlZU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797591854;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=109W+hnh/K+Uc+v3plvvRl1NxRgQZHRETkP3C7sRNnc=;
	b=gKRk63/wD1BD341BxlS9F+UZe7sAfDNZz1UgEOsFtOEBs5XQf5GGUuDdikcVvVbNlOi6Vp
	XGcmVEOGmv9EOORGVOEgim2LX2VU/qd/3nRLML1w7SrRUGb/bJJdlwrCDd0tDAqKv8up3p
	sxadmrCUU7Cf3uhL9Zn3vLi+mKzh3fE=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TTeGxBF3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sumit.garg@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sumit.garg@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D98A34066D;
	Fri, 18 Dec 2026 11:04:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 956351F000D9;
	Fri, 18 Dec 2026 11:04:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591852;
	bh=109W+hnh/K+Uc+v3plvvRl1NxRgQZHRETkP3C7sRNnc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=TTeGxBF3Tl/Q1ZtcQapRYxAxn/IfqucuWsxAX311AhrisXGRqlI9KeYJ6ZGfUdmVA
	 Y6gmI56SxAYLrT9RcPt2V/DA58efDAMQGyTUpCAT7L1ZrAp1NOHgUU0PpfZSzKF6qd
	 bSp3NU6ec/zlXgthjl0CweHQrZCZDM9GSip6NnWyZrzS8bfn9PGPE9xNbxpndZNX9E
	 36LyGPMibnkxA2zaVpNVi80Auwjui1rJKIiAyq6AokZ8TJDLpckQOli6JGJ4znOnXC
	 XSkW293zpX3xltuG3Gf0MIRdwhK8mlqiD7WQyd3OdE503loGq+BkaquayLtDqyLu/X
	 HimamLzCUALvQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 5/9] dma-mapping: Introduce lendable-dma-pool
From: Sumit Garg <sumit.garg@kernel.org>
To: Vincent Donnefort <vdonnefort@google.com>
Cc: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, 
 akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, 
 sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, 
 thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, 
 linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
 iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261210175209.224169-6-vdonnefort@google.com>
References: <20261210175209.224169-1-vdonnefort@google.com>
 <20261210175209.224169-6-vdonnefort@google.com>
Date: Fri, 18 Dec 2026 16:33:54 +0530
Message-Id: <179759183488.13118.5897968737301215369.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=901; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=4eJJtElWIAMRkN49ncJRlwtKMemcfJqA3PhLvLaQuFI=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVheXOnFEVjj638kiBbsrGAgm2X4cZzTuFAlPF7M1eX
 y8/tJ67o5SFQYyLQVZMkSX167dp24T+1YZaneCBmcPKBDKEgYtTACZiMIPhn1GFW7XYwgcWk/2X
 Ji3QmHwzb4ZVlSrvuu0vVh4+u2JvZwHD//z32QqJzT+d56wwnrzw3otFf9/1PauaeHd59YHTh1Y
 +EGQBAA==
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-Rspamd-Queue-Id: EC58D40003
X-Stat-Signature: bfd51n9ws8s59xu3quxwdusoq4ui7z5m
X-Rspam-User:
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797591853-829567
X-HE-Meta: U2FsdGVkX19NLwJfE0zki0HD+cGgjPi1y/RgLGIu0lz9MzhwQv3WbNM+afXWu7ateNvFKDpmpXqnBaWkEusO+ncR7l/27FupiNmxu0hr1ubUdB6AQGNW7UbhGkHZvIxPK3CEDCHBKyNcw51qv+bnsPRt9VuYRRBXb8UwAJzk0PExR0QVO5tCr+cWwJJetr3w8yZEolz//DP5Apb8klxwRAVjXfZKd50U311WczlFus2nSzRATIjkZJawg/2Z/lrT8jGyT+J7DAkHcu2M6s2i7yjzxvSolQbW7YU2TsD1bz+mFkG6/vDLQdyxUzFH+BeziSJ2cGLAiwLp8dqr9RmCWPM4XB8QMPAmdL5Or4iyB4he3K+CI12zCZ0oPu1QvpDUJF8G2XsGSpJHKosQkSpQfovwNxWl2ohC13jHtExwem54Q+b1X1A3Q5y4lVsdKBeMTaeDFt4DdMTcNSx//gYOTLHcT8FJlxDX/hWZFmFUnUeQf6zYY5/oUkwGiUZNSLeuQQD6cI6IasPJgpNN2C6wtnw0vHI0kzb5AMn5pgDf0NL0HK2O5/sBhAEIfX4yscZT7GSag6pAKlut+ee/YnMdUQ82LT4oXQ4QBmfuWHrayysMHZNu3OsdeeM0Va3Wy6zPVk+DqCiXPs9UMNl55+4M3MOoONylhknKDaKnRQVnCJ4wc/1433Z7eX7o1izKb/eCNGO+dzw/J6dU9BlS0/0QJnaY24Xye+en2JtmoRQH5AVxPtBciJGbkISgmWZRIUU1xZQP0IQKSzIJ3+mYIDD8GCgb37mYO0+SEZyr92gVl5fWpVAX7tmMjQvJJAobXra7GWKSHqfva9LsU0sx4vaOGx4AZoeyny4VENtFzoAGG4QsESoZbcTMoFnvvH7w5w0tDhFMqE7J6jl9p9hSx1Lq8kGPGCwwfd0l7wTt9zrR+E6+DVaBLD//xTjdKTT0XWhwo9/CB4NiEFwP9PxiUT9
 N5yxGhYo
 wNOJx7rjf7/enn62ax5fapjHWLZDU8K98bQ4eTyF0eflO5mV99UZeKofZwJBEG0iQZL13rw07tiDmZjH52OZb4MaIT1KNkGUzNP5xkgMmUJHCoV1aKVE0dotMGaZnUrtLsL65y2E5gcg6xvRxz73NxDrorD44I+m4bXKfexDHFDuum+6RgrTa2Btl4LK6Z1ICQKZ3WEFyN79iLygDCxmuOJsjIXKjaM0+aT8p9AZQ3WnVg2y5wCO773JDxX24a5lHuPu4AJCpFAFLQsGAQWaH8kqufJHGF8dszsj74pdkYgGCnjH96iaPKkG+y2wJA/sS+olPKrhA7Zk/MgLJoNojuEtOBfKmVwCTaQh4cmOirv/YchZ2AaqSu15PM/BIywZJdEXuh2iIG1vK2RM4YZYvudLZ1TO0JLEP0KJnO6AvlrjXPD8urXmBT8so5eLnbNZzsfaEp2BJqvYRsCe1CY2YAh9VGAs6jfl1NbXi5zxpLktiX+vebc2TUzg1RYvgf376ysD7HstTYAOFE4A8e4Yu9U3G/l2bYFwdjQ5w8L0Jv78IXs/OlTaO++JBCZcbR8l5OwT6AaJjUdnKTIQkYh3l6WVRjZy4WgLVUQO+XYS8lpMjfxHMCRyC3E5qQw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> On arm64, when memory is lent to secure world (e.g. via Arm FF-A), fatal
> CPU speculative reads can still occur while it retains a cacheable
> direct mapping. Introduce the "lendable-dma-pool" reserved-memory CMA
> pool to force PTE-level mappings with MEMBLOCK_PTEMAP in a specific
> region instead of having to split the entire direct map to PTE-level.
> 
> Devices may use the pool via "memory-region" or "linux,cma-default":
> 
>   reserved-memory {
>       #address-cells = <0x2>;
>       #size-cells = <0x2>;
>       ranges;
> 
>       linux,cma {
>           compatible = "lendable-dma-pool";
>           reusable;
>           linux,cma-default;
>           size = <0x0 0x4000000>;
>       };
>   };
> 
> Signed-off-by: Vincent Donnefort <vdonnefort@google.com>

Acked-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>

