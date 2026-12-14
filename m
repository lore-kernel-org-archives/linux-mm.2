Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 47F94606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 06:37:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Ousy87vf
Received: by kanga.kvack.org (Postfix)
	id 494116B05B3; Mon, 14 Dec 2026 01:37:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 442C96B05B6; Mon, 14 Dec 2026 01:37:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 37F776B05B7; Mon, 14 Dec 2026 01:37:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CA2DA6B05B3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:37:29 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 61E991C4354
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:37:28 +0000 (UTC)
X-FDA: 85541632176.17.2D8DE23
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf18.hostedemail.com (Postfix) with ESMTP id 3829E1C0009
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:37:26 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=Ousy87vf;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf18.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797230246;
	b=26nUjpP11tUHy/XKWpyJ+MTttjk78MG5I7WZslEfeP+cfX0zI7QMvU4WMVU7kw0t+aZNgJ
	aOMYaJV67oFZ88ibY8roB57h5tigHxNWYqV8zmgw3wj0rYKdyjUSZAtVa/5xbDTgYlwFTC
	aNsq+QQQDW4n/cs9diEWlFeJKOeIh2c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797230246;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7a7QTJxcgT7By1kCoqj2uF4IUh3BqxQtXbe4tZHMsWA=;
	b=JSegO+nKmt8QCjmY9Jqiqk/i2E1J6Rc98KfYoetZYSW0kHNPnKLFJ5zPHN2QTAqo8un2Qx
	FN8Lxqt2yHcODkWfp9yRhJV6kq1c4eCXJKnLv26F8Iw8jiF8FqGQ4IukE2+2uhDi1IVfRC
	f1b6AcWmcP2bzbmmJtgIiw4fXaErzNU=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=Ousy87vf;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf18.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 519F8143D;
	Sun, 13 Dec 2026 22:37:22 -0800 (PST)
Received: from [10.164.19.72] (unknown [10.164.19.72])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 908623F86F;
	Sun, 13 Dec 2026 22:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797230245; bh=+2WsPDQx1RgmjZlnvPcvHINZUWU7NSgOdyV9G4xylws=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Ousy87vfjwWi17g1xehfKDc0rc2Gpnd2TgLdpmMLAIiMhEwwI4f6lj7yd0dgA3SdT
	 hkn+LhoymTXXn7ljgQ9NtdTJUJNnJHb1L/yzEJ593x2t0caZNL6DQg1PASSV1UbQ03
	 Wmr57Xlo68D5bcek5KRwy3xeZ97h4G4Mpiglueuk=
Message-ID: <3293b72a-fee0-4773-aa3d-acb961f92769@arm.com>
Date: Mon, 14 Dec 2026 12:07:20 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/8] mm/vmalloc: fix misleading pr_warn in
 alloc_vmap_area
To: Ye Liu <ye.liu@linux.dev>, Andrew Morton <akpm@linux-foundation.org>,
 Uladzislau Rezki <urezki@gmail.com>
Cc: linux-mm@kvack.org, Ye Liu <liuye@kylinos.cn>
References: <20261209-vmalloc_cleanup_1-v2-0-268ff3a99df7@linux.dev>
 <20261209-vmalloc_cleanup_1-v2-3-268ff3a99df7@linux.dev>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <20261209-vmalloc_cleanup_1-v2-3-268ff3a99df7@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 3829E1C0009
X-Stat-Signature: 1be77mijehw6emc5zsc5ngrw7gaixco5
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797230246-969746
X-HE-Meta: U2FsdGVkX1+IYCsFjTMuTMV3TqkfhPGMVS3UJwzfQVzRJ0hnYswCXXic8SY3PsFW8mvJqK3fDp1ecj4SyDnr/KAkv2M2v43Fk0536JbRlAQKb/VPnRaYIu2T4ZG1G+Dbv/nhVUbIdqihko9Dy5efPJC5NrJNquTCrLhaIM8uhSRzkmvhOK/kT2Xy2AUUaonYf63knGA/5Pu4zCeD9b5q/rFCQLFYRbF4c4brejO4F7UfNgfhrPfVvFVmmURaCVcfMuOZz/L9lmbxVIxawvQ/+9ggg7hclXACXPuudhLxkBfapZHlZVHNdogLRDIa9rgFl1tS3sRA49CP2t4xzvPJLEHZOw05FFdLN1TvR+ROHqkZFxiOw7YzMH9PWVZ/bUoXXvT7hIz4dxAOZBh/z6ADMPJlq2aiaxtLVUYzTv7TO1ZZiXVKBiclL7Cy8rr2Srplqc0kH48VNSK5/MQB2OA7Xxsv1IWOrrDPYnzp7rUcIy5V+s96n6A65HSAxsippV/S5GxpQdn1Qnt3bXzF9rL16QckePdYrN4082UiiwBEnlq6g4e98S4JhO4+yMAmmhvQDn0soGvrvjprGo3nsU9wvMH4PvwEjx9Afc3pv/iTz2c3JP6m997DeDugulHP5E5NxUKBH3kUJ3Eyz6hbhkvnndnAq3cQbUC0mJg83peRDZcr6P3lhZc8utnlKxbCIeIJ0gpagYWOGCL54iwicL5UrS+33liws6LZFfXDDmwW//FaFSXfIt9+B2ZLM6zbCqzkHYasu0RZY89qMPBZCdh24oSsNPM8s9wefaU/6g+lPsBzv6wI8qOZN7NB5ZAPdChZ6xc9A1Z5aKMuJbe5mke4vw5OaTAN5VAXcx5yzscs2Pi9l1RurgrJHp2FWPdao87gKDJH/sxdoG6pwG9qYDTgbapzJH8BI6CA0BwNwMVUWGnTq+rMNsXvib+85I6ZDC65HHwcuMkI4sjbPQ0iujC
 LPMNHcgy
 iniV6uGtIUd9GHO92O5drqnJhh0wULDeVXcoBdRri9rd6N+xzEfBt4fPfbeRV0/CzEfAeZJ8Kx4uT3jjCJuntvI+lRnk4PrYctQsEOK0fu9ssC+XEP7YYWsxPhpm0EFfIycBSOg/PvJ9+4WD5XO1h/1K548oZttl/Jc0P+79TJBuFoGk13bF36gYo4bieDbQL01Owhbp3CjQC5aL8jEyS7E/13lt/RuOGn+mUSRq5BhPXWnRxQDr1jPHUew+ER9roU/RxCYI9iIswOU4lr+Fb5cLJCfdvRfB/Ikbfr8jco+0Uxb4ib/RDBmsY2f1dStolHcReUlLuxNR/qgsq7px/oxIFKdvh7I64FP2+IH0LjlhEgzGyem2oUQpnLz0e/gBw+3f1WFyU/9tg7wLyiG4gPv5kEGV+AHbEj9q0ukeTIzdzHnbPZTKfvdgziS6OjNSx0InGH/64rmac29f4nEczlTfeMxMX0gutjIgiu/V3STNUzYY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 09/12/26 2:56 pm, Ye Liu wrote:
> From: Ye Liu <liuye@kylinos.cn>
> 
> The warning message referenced vmalloc_node_range but alloc_vmap_area
> is a generic allocator called from multiple paths, not just
> __vmalloc_node_range. Use __func__ and drop the inaccurate "Address
> range restricted" phrasing.
> 
> Signed-off-by: Ye Liu <liuye@kylinos.cn>
> ---

Reviewed-by: Dev Jain <dev.jain@arm.com>


>  mm/vmalloc.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> index 2af533734ac3..715752f051bf 100644
> --- a/mm/vmalloc.c
> +++ b/mm/vmalloc.c
> @@ -2211,8 +2211,8 @@ static struct vmap_area *alloc_vmap_area(unsigned long size,
>  	}
>  
>  	if (!(gfp_mask & __GFP_NOWARN) && printk_ratelimit())
> -		pr_warn("vmalloc_node_range for size %lu failed: Address range restricted to %#lx - %#lx\n",
> -				size, vstart, vend);
> +		pr_warn("%s: size %lu failed, range: [%#lx, %#lx)\n",
> +				__func__, size, vstart, vend);
>  
>  out_free_va:
>  	kmem_cache_free(vmap_area_cachep, va);
> 


