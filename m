Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5D4D5606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 16:28:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vnRwDalx
Received: by kanga.kvack.org (Postfix)
	id 5856E6B05B3; Sun,  6 Dec 2026 11:28:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 536586B05B4; Sun,  6 Dec 2026 11:28:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 44C686B05B5; Sun,  6 Dec 2026 11:28:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 206CE6B05B3
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 11:28:47 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id EE6811207CD
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 16:28:45 +0000 (UTC)
X-FDA: 85514091810.02.8E963AA
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf18.hostedemail.com (Postfix) with ESMTP id C6A371C0012
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 16:28:43 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=vnRwDalx;
	spf=pass (imf18.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796574524;
	b=cPB/i9xN/EGNk6VsC7JNSKFw2GxSAchsvJ8x0LHwoJCYzI2mMlDbyrAPZ18cqpDipDe36T
	pViDPZ3eO1nHfK0dRPi/5xCbYljRCv9CbGCBPaNJHG3TXUMLLiiDy+ovEnVRal3+qW9a0z
	2G9PirHMRXbWfthJGMlts20v2pzxJ7c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796574524;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Fa/mGRCBfZvYbMD8UT8XXvqhJ1ZpJTcb9w44uzBBjtc=;
	b=KYmjMx4taOfHSqotfK1POWqj3gaSLRiBHU2AAsPObyHUiSAJcKKtJl3sFLwJ963n3uRQ+i
	WxsjKbSl5+vITObmPoPSb6vB5XT0mddLEapkCuXgbM+6kMZKv/mlcE6E/pGjR9gjwEZN0F
	pIHRneGQR22cHu+tL9huhqQ4doK6qcA=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=vnRwDalx;
	spf=pass (imf18.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C480B1477;
	Sun,  6 Dec 2026 08:28:39 -0800 (PST)
Received: from [10.163.177.211] (unknown [10.163.177.211])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 232F83F7B4;
	Sun,  6 Dec 2026 08:28:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796574522; bh=Y4/IIPXbEBnAOZh20phbTRMg4IZYCFEZD4kU34kGHIM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=vnRwDalxEZeNDMe+qf/JkhXZnzhONySjrq9EAPpXoyOaddWfch9b/7C/+iyFjDj8m
	 hJfNs5HhE//JPkmTyHYIbbW548aSumMQtQnCqHerdDorFCUXpuS5qw3SFky01f8eEz
	 bk9zsgCQmQhxe+i915RX61lyORsLwnvEBhxGNyeo=
Message-ID: <b6db2834-dcc1-4e02-a9ba-68a2c411e5ff@arm.com>
Date: Sun, 6 Dec 2026 21:58:35 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] MAINTAINERS: add myself as reviewer for the page
 allocator
To: "Harry Yoo (Meta)" <harry@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Muchun Song <muchun.song@linux.dev>, linux-mm@kvack.org,
 cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, kernel-team@meta.com
References: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-0-afaab853ab3a@kernel.org>
 <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-1-afaab853ab3a@kernel.org>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-1-afaab853ab3a@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: C6A371C0012
X-Stat-Signature: 7dzaswtqpciepkujy6ki6oibdeq9iiqh
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796574523-711161
X-HE-Meta: U2FsdGVkX1/xMM79n4SVR6nrm471bDYvkVGyxTjEyg97+DPNjtf7k6N0MYU62bo4h7ULGrnxje5HdtG07PS+5SZRua0e4oQpjABbULyzSQd9+D9ht+TOIlh4E3epgiael4FQ8WgPYk1WnANn2CQX02X6U9qsAkPIN+j1pCPois4ju40asyefe1QvuE2UHunViqBpDMXP/0+6MwMZTmUjwwY/ifdXJs5x5hEgwpBJdhBQv9hX5zSarAZTYnINVxml8DbDmr/43DHwzt90bKxZPt040BlRXjg8pIuA9yezdp/jVRFXdD0j4mkMUBIniQccampAsLuHPEhwv+dnnMuc4PI6ji9k6fyYIotHejQ8jXAB4+bHO+dzKXs27uD5NOinc+7bX2K1TL6Tcp3Gfh/RpHp20rEvdWn5gnMtIeDAQtTqB5RBdObAoh6xIYd5Mulvkokir6DLDUMQwynCyqoC9/92mA33WMWxMfXlzJFoXO7S1qWevxoJ0dVD6vF2hE5zLBoOsQpf/MituARPqqFVvdDgrPZjogh7mo1ykzVgngL5izLzDloUuSJi0Cb3iaDlRydgr7x5SMFHZCBgS3BlKXKdhpWB1fojRM6Lz123lY6zb2jLizS9cF1C2+ypkciI6tZPNnsbEHgeMzapO/Be6BrMSHTxH27fEtQWnYo7hNG+r4a0E8vlHJ5YjPJD608+1ygM1M1pxD63uQ7Nw8f/fl/3Qybuv0iQmk7gYkJ1zsrEZWVBZGOLEGIs2GUNgTwGTk5oEBhNnQkVMpBFjiqvB4SB+a1oBddrGTSgGOnarHjWxmLTGRlS0K3xBYgdSM7//jUTXvZAmmNZKVe8OJVU56UkosJ97SZJScUeoy6P8iIl+G7tqydB0L8KVE/HElWIavSxqBbEqrVmBBwRCN92pAdXaIJkCTY/QESGocrdbz0QQlciK7bJz/egCuQQCRj4xgiyPRtG+Y4X0YvqReB
 32IPG3tS
 bSczWVUzR5meP/qfU168AQkVSDhsvPKsmVmbybjTj9dtoAQKvPvME5xUfMna3cUHhwkZaaP0fLKr89FADmFsH8Ssoqv1uqG3KZ1mxmRd+t0ZFLuVH1Rj6m2QK39czyp91OxhKOuBqzEbFdU6mxgcIGydhfxL7jWAlVMokD6vlTasPsELD8SO4K5vKR53Ab//2ZxVA2IujWQ6SHNLuFmPYCeKyGXODXiTersdv4dwBbgA9a88L74XjZJW6LYipp/hrkbtwrOzOZDyExzHEm5ONQvAiQjRcAAhKaWGmTyaFgkn9JVZX2zhm3qmm4tCA5YZUMjrh+JpLPUU/c7V9YNIJoeJ8FiFeI8AY0XC62928KfkXgBUMbxhHSJiTd2J3gyoon3KB2GaFnZkVt1TNiZaXos4idjOt4h/yHw4kFouZBWodZTnMoQzoI2bsrNmEFwc9ZjODu2kyhHYfkDzqepz6yjllmsU3eQ7DYUaxs6T0z+fS+d4Qf2GDiYCvMC/EoOiGIvu31Zd8Wz4MtDyGrfoEVAUvB+xmYc4/ZqvNKOvJUBRiHzhyJ27fZ0xCN+DJWVi5e1hA62gTvvj6yk4ZRA7qY2u5Vpss1cDZZB+o6ef+H6I16b4n8NZ8dsVnitS2towdxbwvTMEZE/A2A8rZrJ9l0Lweymcv1ZGyMbn2X1X/VZIfzNJrJnHH+Kvk5Jm3TC56X+2oSDm93ytn56Q=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 01/12/26 9:34 pm, Harry Yoo (Meta) wrote:
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---

Acked-by: Dev Jain <dev.jain@arm.com>


>  MAINTAINERS | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 895c33a99acb..4eb8aebad2ce 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17767,6 +17767,7 @@ R:	Suren Baghdasaryan <surenb@google.com>
>  R:	Michal Hocko <mhocko@suse.com>
>  R:	Brendan Jackman <brendan.jackman@linux.dev>
>  R:	Zi Yan <ziy@nvidia.com>
> +R:	Harry Yoo <harry@kernel.org>
>  L:	linux-mm@kvack.org
>  S:	Maintained
>  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/page_alloc.git page_alloc/for-next
> 


