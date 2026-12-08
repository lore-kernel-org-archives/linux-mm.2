Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94464606A330
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 01:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iolAfM9g
Received: by kanga.kvack.org (Postfix)
	id 660D56B05B3; Mon,  7 Dec 2026 20:40:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 638326B05B4; Mon,  7 Dec 2026 20:40:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 575216B05B5; Mon,  7 Dec 2026 20:40:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C98026B05B3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:40:03 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 4E9F9A8968
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:40:03 +0000 (UTC)
X-FDA: 85519109886.14.BC6470F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 9EB72A000E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:40:01 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iolAfM9g;
	spf=pass (imf25.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796694001;
	b=hJY/D72/fDxenkWLZjnO+aYbV12Uq2jATUMXJxVbQsOhPKVD34VyAgxaeiq4n5fbL4yBVK
	Y1EYwsCwPL9FOJz7fpS5lrB0O3cg4Q0Gd/KW8bw2y0OXHGdbrFDKVbY690zHMofC9f0AW2
	b2GJT7MMiWfEUcmQyXkDkCfAsUv0hd0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796694001;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=L6SmUbajo5IBeGOoSX2IuODKkVW6iOsvALkH2wqpT3I=;
	b=K1qoT0TxWPd0pqPle+BMyVpUG6Z2Q3h189Vkqpsb1e8SGxBlYg/hq6LfeJMqMv9hqRhAaV
	Yr/150cUEKyG16zszHxLVlr3Y4pRwHfV1nwrHv5GAY0GFUIve0YTMTjIwmJgXiW5i/VS+/
	6iayYRv+pwlGKBdoN+i3uCYUJdyho5M=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iolAfM9g;
	spf=pass (imf25.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CA1D140B73;
	Tue,  8 Dec 2026 01:40:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DA801F0092B;
	Tue,  8 Dec 2026 01:40:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796694000;
	bh=L6SmUbajo5IBeGOoSX2IuODKkVW6iOsvALkH2wqpT3I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iolAfM9g8kTmGmM/kIh8i70yg2EULlTZOf19lnAdSnBJyomY5IRfLfI0ZfLFjHI3W
	 XhgbwUHYXakg2BGQHxZrYKWLHKRAJl7sYQdTBGFqf7DmR9tquPYQLNmts6yPcjWX70
	 I6Nt3d6Nu+d99+5iqSqhpBKSGsMzQBxN69ckmyTmxQDOCWsbmftlyyLfymeEOCMFsl
	 Jl3jd7uJRiqrDa6aigFnDEoPCc33Mvu/Id+Cd/eDfluZ37daIMkiotVb6srYzn8bnf
	 Ct4jJPYPN7ZvDf4wlZ3iQ6JlroBOj/PvvGKt1+pdkpxwzu2INmomPsSovdH504oGSt
	 PO2S0bSOb1+jw==
From: SJ Park <sj@kernel.org>
To: Michal Hocko <mhocko@kernel.org>
Cc: SJ Park <sj@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Roman Gushchin <guroan@gmail.com>,
	linux-mm@kvack.org,
	LKML <linux-kernel@vger.kernel.org>,
	Michal Hocko <mhocko@suse.com>
Subject: Re: [PATCH] mm, memcg: memcg is tracking changes through a dedictated git tree
Date: Mon,  7 Dec 2026 17:39:52 -0800
Message-ID: <20261208013953.94048-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207140755.25489-1-mhocko@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 9EB72A000E
X-Stat-Signature: w79r8tgcijhfkggxjq4pi9ht7emnncjj
X-Spam-Status: No, score=-24.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796694001-550146
X-HE-Meta: U2FsdGVkX191a4uMRmP5xzYK5cBcBpx5tXdWmm3zuWZgarqNmlMn/sJd2CdbqdM87j7dwsR7Lx+1XU89A1tpjEVH/q5oM+MPGh7hRsG9ghZxdyIG2o71dReJ6EOyn1waPTr3bFXCURIUlT6OemoFL5Eh8ntApI4r+hI6kRmnf2y6WaUh+MsR6wPccEA3fJ2V3O8lhfqBmj5Qa0AjXNfzDWGu+CICW9ZYUphKSA5m0i/7WDdrSIMalNyfFTHmujVv0ZveNZCHMzzx5icpaWCGB1E2pv8noV4SE5MNC9eSzzWz+9fqTUA0ldMshwIFEou+G+uwzaqwrHU5NSnocxeAe3WWEn9+PGG4qrolVqKwb6Cx/BRHbNgr5Lp+JKr5pFkRAF3wqMZVA1dZa8LwOwtWto2s9qbaUT8JVblcj/3eAhfL+AHn3vhunOjLXv7Zgm1h4QSssJQ4tk2RJZz1B11uXSC3/0wZrGszK5Ve1mgC8DZtLtjYxEkNrdP4m0Fff8/IbfytBi7TDzSPOhq+agI1O0XwrPRnw/OwCPj0qns+UMIgs99ND5yxSoFVrdyAALw+3dMAjcU7SSjcxHmgUthyQxZIf9Z1CazVqYtDUvuB7naffokVI8d32JK1HG12t8HgUmLkBcTRtpuhtN1oPbqQK9tql3X4ho+lxz65UbftpRbbzaA2JQQT1UyT8feBfcZKtHDAe358GikCQqRPY62n8KJH0SRevRkSQKVRUcNLMyO3XM6T/C3dTvWoQRWEONFiiBfNMnZLv2B4IiI/M9QL0j4YARNtw4/4MsMzPeoW4Vq6sbJYIRHkHvj3i7BBRLXV8K5EA28ldQBU4USBSr9jLm96JzqgOTG4KEzD35bpSGFrLt+wN63vJ4BMSR5SJzNzw57Ss95Iy2Awl5Zy75Vbh92FUSw9dEPpGRnJqZ0nN7uBG3yI9NAloJFK3VqvZOevi5b+yW46eFv20JVcCt+
 cpXqQKfn
 DHS2sko+2Dz6fP6P2DPSElNJoyIAXfvxx6MFNkn1YmCNLOFEeA42Jbq/vkephflz41UHu2Ev5M5SrzgDqB4OK73UeCbcb+DHlmKF0GzZdjckoWBfPS7zKvMlqFmItxEZFPpZAlf6InMTzMrt6XG6rIBfQ6UlC3D50mIbb+4E0W908VReTANOwLcYB0OQ2LnwNu4yoENqe8IXj1YwQkGnyc8/YceAAtkiyvhwncdMc2tecBBzsRuzvblWOXJkWA7l03k+a9ZcVb9vsp6UE4UBvBSzvjxWYRFE7xp0nv1QQOXhyaCVLDaV0X9vgQD+A7NWAuFtLWCseQD8jZqJciaQyr3bKece7wtnaMgvqttshJ7ydYeWypK81gA1kPEPMK0DLqZxmJ63CfevVwOGT2PxbHgmtSUb9KYOr18yYZkh39vLTmIwtHp50XB+6/xB+U65sf/xlAXyQfl1XyUUopg8SI9VWYGKu0xxi6v331ilEnoDqihtV1tPYTGPC4Y+HGpOl9H8kM7z5Tin37wr74NT4xXR+oQBtmlU3pGIV7KYhVs4YcsOUI7PkhG7BhzLRKYg3RfrO60XrLZ+dIFs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon,  7 Dec 2026 15:07:55 +0100 Michal Hocko <mhocko@kernel.org> wrote:

> From: Michal Hocko <mhocko@suse.com>
> 
> memcg related changes (those that are covered by "CONTROL GROUP - MEMORY
> RESOURCE CONTROLLER (MEMCG)" MAINTAINERS entries) are maintained through
> a dedicated git (git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git)
> tree. PRs will then be routed through David's mm tree.
> 
> This is effective since 7.4 release cycle concludes.
> 
> Signed-off-by: Michal Hocko <mhocko@suse.com>
> ---
>  MAINTAINERS | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 9b112419e48b..87fd8c40cad4 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -6870,6 +6870,7 @@ R:	Muchun Song <muchun.song@linux.dev>
>  R:	Harry Yoo <harry@kernel.org>
>  L:	cgroups@vger.kernel.org
>  L:	linux-mm@kvack.org
> +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git

FWIW, I found most other mm component sections have branch names, too.  Would
it makes sense to add the suggested patch baseline branch here?

'''
$ git grep "\/git\/mm\/" MAINTAINERS
MAINTAINERS:T:  git git://git.kernel.org/pub/scm/linux/kernel/git/mm/memblock.git for-next
MAINTAINERS:T:  git git://git.kernel.org/pub/scm/linux/kernel/git/mm/memblock.git fixes
MAINTAINERS:T:  git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
MAINTAINERS:T:  git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
MAINTAINERS:T:  git git://git.kernel.org/pub/scm/linux/kernel/git/mm/damon.git for-next
MAINTAINERS:T:  git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
MAINTAINERS:T:  git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
MAINTAINERS:T:  git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
MAINTAINERS:T:  git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
MAINTAINERS:T:  git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
MAINTAINERS:T:  git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
MAINTAINERS:T:  git git://git.kernel.org/pub/scm/linux/kernel/git/mm/page_alloc.git page_alloc/for-next
MAINTAINERS:T:  git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
MAINTAINERS:T:  git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
MAINTAINERS:T:  git git://git.kernel.org/pub/scm/linux/kernel/git/mm/slab.git slab/for-next
MAINTAINERS:T:  git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
MAINTAINERS:T:  git git://git.kernel.org/pub/scm/linux/kernel/git/mm/vma.git for-next
'''

I don't really care that, just was curious.  Please feel free to ignore.  So,
regardless of the answer,

Acked-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]

